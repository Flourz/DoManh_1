<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DonHang;

class VNPayController extends Controller
{
    /**
     * Tạo yêu cầu thanh toán và chuyển hướng đến cổng thanh toán VNPAY
     */
    public function createPayment(Request $request)
    {
        $vnp_TmnCode = env('VNPAY_TMN_CODE'); // Mã website tại VNPAY
        $vnp_HashSecret = env('VNPAY_HASH_SECRET'); // Chuỗi bí mật
        $vnp_Url = env('VNPAY_URL'); // URL thanh toán
        $vnp_Returnurl = url('/thanh-toan/vnpay-return'); // URL callback khi thanh toán xong

        // Thông tin đơn hàng tạm thời
        $orderInfo = json_encode([
            'id_user' => session('DangNhap'),
            'ten_nguoi_nhan' => $request->input('ten_nguoi_nhan'),
            'sdt' => $request->input('sdt'),
            'dia_chi_nhan' => $request->input('dia_chi_nhan'),
            'ghi_chu' => $request->input('ghi_chu'),
            'tong_tien' => $request->input('tong_tien'),
            'hoa_don' => $request->input('thanh_toans'),
            'hinh_thuc_thanh_toan' => 'VNPay',
        ]);
        
        // Lưu thông tin đơn hàng vào session để sử dụng sau khi thanh toán
        session()->put('order_info', $orderInfo);
        
        // Thông tin khác
        $inputData = array(
            "vnp_Version" => "2.1.0",
            "vnp_TmnCode" => $vnp_TmnCode,
            "vnp_Amount" => str_replace(',', '', $request->input('tong_tien')) * 100, // Nhân với 100 vì VNPay tính theo xu
            "vnp_Command" => "pay",
            "vnp_CreateDate" => date('YmdHis'),
            "vnp_CurrCode" => "VND",
            "vnp_IpAddr" => request()->ip(),
            "vnp_Locale" => "vn",
            "vnp_OrderInfo" => "Thanh toan don hang Toàn Thắng",
            "vnp_OrderType" => "billpayment",
            "vnp_ReturnUrl" => $vnp_Returnurl,
            "vnp_TxnRef" => date('YmdHis') . rand(1000, 9999), // Mã đơn hàng
        );

        ksort($inputData);
        $query = "";
        $i = 0;
        $hashdata = "";
        foreach ($inputData as $key => $value) {
            if ($i == 1) {
                $hashdata .= '&' . urlencode($key) . "=" . urlencode($value);
            } else {
                $hashdata .= urlencode($key) . "=" . urlencode($value);
                $i = 1;
            }
            $query .= urlencode($key) . "=" . urlencode($value) . '&';
        }

        $vnp_Url = $vnp_Url . "?" . $query;
        if (isset($vnp_HashSecret)) {
            $vnpSecureHash =   hash_hmac('sha512', $hashdata, $vnp_HashSecret);
            $vnp_Url .= 'vnp_SecureHash=' . $vnpSecureHash;
        }

        // Chuyển hướng người dùng đến cổng thanh toán VNPAY
        return redirect($vnp_Url);
    }

    /**
     * Xử lý phản hồi từ VNPAY sau khi thanh toán
     */
    public function vnpayReturn(Request $request)
    {
        $vnp_HashSecret = env('VNPAY_HASH_SECRET'); // Chuỗi bí mật
        $inputData = array();
        foreach ($request->all() as $key => $value) {
            if (substr($key, 0, 4) == "vnp_") {
                $inputData[$key] = $value;
            }
        }

        $vnp_SecureHash = $inputData['vnp_SecureHash'];
        unset($inputData['vnp_SecureHash']);
        ksort($inputData);
        $i = 0;
        $hashData = "";
        foreach ($inputData as $key => $value) {
            if ($i == 1) {
                $hashData = $hashData . '&' . urlencode($key) . "=" . urlencode($value);
            } else {
                $hashData = $hashData . urlencode($key) . "=" . urlencode($value);
                $i = 1;
            }
        }
        
        $secureHash = hash_hmac('sha512', $hashData, $vnp_HashSecret);
        $orderInfo = json_decode(session('order_info'), true);
        
        // Kiểm tra chữ ký và trạng thái thanh toán
        if ($secureHash == $vnp_SecureHash) {
            if ($inputData['vnp_ResponseCode'] == '00') {
                // Thanh toán thành công
                // Lấy thông tin đơn hàng từ session
                if ($orderInfo) {
                    // Tạo đơn hàng mới với thông tin từ session
                    $donhang = DonHang::create([
                        'id_user' => $orderInfo['id_user'],
                        'ten_nguoi_nhan' => $orderInfo['ten_nguoi_nhan'],
                        'sdt' => $orderInfo['sdt'],
                        'dia_chi_nhan' => $orderInfo['dia_chi_nhan'],
                        'ghi_chu' => $orderInfo['ghi_chu'],
                        'tong_tien' => $orderInfo['tong_tien'],
                        'hoa_don' => $orderInfo['hoa_don'],
                        'hinh_thuc_thanh_toan' => 'VNPay',
                        'props' => json_encode([
                            'vnpay_transaction_id' => $inputData['vnp_TransactionNo'],
                            'vnpay_payment_time' => $inputData['vnp_PayDate'],
                            'vnpay_bank_code' => $inputData['vnp_BankCode'] ?? null
                        ]),
                    ]);
                    
                    // Xử lý giỏ hàng sau khi thanh toán thành công
                    $giohangs = session()->get('gio_hang');
                    $danh_gias = session()->get('danh_gias');
                    if (!$danh_gias) {
                        $danh_gias = array();
                    }
                    
                    $oks = unserialize($orderInfo['hoa_don']);
                    foreach ($oks as $id => $ok) {
                        $danh_gias[$id] = $ok;
                    }
                    session()->put('danh_gias', $danh_gias);
                    
                    foreach ($danh_gias as $iddg => $danh_gia) {
                        foreach ($giohangs as $idgh => $giohang) {
                            if ($idgh == $iddg) {
                                unset($giohangs[$idgh]);
                            }
                        }
                    }
                    
                    session()->put('gio_hang', $giohangs);
                    session()->forget('order_info');
                    
                    return redirect('/lich-su')->with('success', 'Thanh toán thành công! Đơn hàng của bạn đã được xác nhận. Cảm ơn bạn đã mua sắm tại Toàn Thắng.');
                }
            } else {
                // Thanh toán thất bại
                session()->forget('order_info');
                return redirect('/thanh-toan')->with('error', 'Thanh toán không thành công. Mã lỗi: ' . $inputData['vnp_ResponseCode']);
            }
        } else {
            // Chữ ký không hợp lệ
            session()->forget('order_info');
            return redirect('/thanh-toan')->with('error', 'Chữ ký không hợp lệ!');
        }
        
        // Xử lý trường hợp lỗi khác
        session()->forget('order_info');
        return redirect('/thanh-toan')->with('error', 'Có lỗi xảy ra trong quá trình thanh toán!');
    }
}
