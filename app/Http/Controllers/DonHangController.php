<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\SanPham;
use App\Models\LoaiSanPham;
use App\Models\ThuongHieu;
use App\Models\KhuyenMai;
use App\Models\PhanQuyen;
use App\Models\DonHang;
use Carbon\Carbon;
use Illuminate\Support\Facades\DB;

class DonHangController extends Controller
{
    public function index()
    {
        if (session()->get('check') == 0) {
            return view('auth.login');
        } else {
            $data = User::where('id', session('DangNhap'))->first();
            $thuonghieus = ThuongHieu::all();
            $loaisanphams = LoaiSanPham::all();
            $sanphams = SanPham::all();
            $users = User::all();
            $phanquyens = PhanQuyen::all();
            $khuyenmais = KhuyenMai::all();

            $giohangs = session()->get('gio_hang');
            if (!$giohangs) {
                $giohangs = array();
            }

            return view('index')->with('route', 'thanh-toan')
                ->with('data', $data)
                ->with('thuonghieus', $thuonghieus)
                ->with('loaisanphams', $loaisanphams)
                ->with('sanphams', $sanphams)
                ->with('users', $users)
                ->with('phanquyens', $phanquyens)
                ->with('khuyenmais', $khuyenmais)
                ->with('giohangs', $giohangs)
            ;
        }
    }

    public function thanhtoan(Request $request)
    {
        $giohangs = session()->get('gio_hang');
        if (!$giohangs) {
            $giohangs = array();
        }

        $thanhtoans = array();

        $check_gio_hangs = $request->input('check-gio-hang');
        foreach ($check_gio_hangs as $check_gio_hang) {
            foreach ($giohangs as $id => $giohang) {
                if ($check_gio_hang == $id) {
                    $thanhtoans[$id] = $giohang;
                }
            }
        }

        if (session()->get('check') == 0) {
            return view('auth.login');
        } else {
            $data = User::where('id', session('DangNhap'))->first();
            $thuonghieus = ThuongHieu::all();
            $loaisanphams = LoaiSanPham::all();
            $sanphams = SanPham::all();
            $users = User::all();
            $phanquyens = PhanQuyen::all();
            $khuyenmais = KhuyenMai::all();

            return view('index')->with('route', 'thanh-toan')
                ->with('data', $data)
                ->with('thuonghieus', $thuonghieus)
                ->with('loaisanphams', $loaisanphams)
                ->with('sanphams', $sanphams)
                ->with('users', $users)
                ->with('phanquyens', $phanquyens)
                ->with('khuyenmais', $khuyenmais)
                ->with('giohangs', $thanhtoans)
            ;
        }
    }

    public function store(Request $request)
    {
        $giohangs = session()->get('gio_hang');
        $amount = 0;
        foreach ($giohangs as $giohang) {
            $amount += $giohang['so_luong'] * $giohang['don_gia'] - $giohang['so_luong'] * $giohang['don_gia'] * $giohang['khuyen_mai'] * 0.01;
        }
        $hinh_thuc_thanh_toan = $request->input('hinh_thuc_thanh_toan');
        $tong_tien = $request->input('tong_tien');

        $props = [];

        $donhang = DonHang::create([
            'id_user' => session('DangNhap'),
            'ten_nguoi_nhan' => $request->input('ten_nguoi_nhan'),
            'sdt' => $request->input('sdt'),
            'dia_chi_nhan' => $request->input('dia_chi_nhan'),
            'ghi_chu' => $request->input('ghi_chu'),
            'tong_tien' => $tong_tien,
            'hoa_don' => $request->input('thanh_toans'),
            'hinh_thuc_thanh_toan' => $hinh_thuc_thanh_toan,
            'props' => json_encode($props),
        ]);

        $danh_gias = session()->get('danh_gias');
        if (!$danh_gias) {
            $danh_gias = array();
        }
        
        $oks = unserialize($request->input('thanh_toans'));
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
        
        // Chuyển hướng đến trang lịch sử đơn hàng kèm thông báo thành công
        return redirect('/lich-su')->with('success', 'Đặt hàng thành công! Cảm ơn bạn đã mua sắm tại Toàn Thắng.');
    }

    public function show($id)
    {
        $data = User::where('id', session('DangNhap'))->first();
        $thuonghieus = ThuongHieu::all();
        $loaisanphams = LoaiSanPham::all();
        $sanphams = SanPham::all();
        $users = User::all();
        $phanquyens = PhanQuyen::all();
        $khuyenmais = KhuyenMai::all();
        $donhang = DonHang::find($id);

        $id_don_hang = $id;
        $trang_thai = $donhang['trang_thai'];
        $giohangs = session()->get('gio_hang');

        return view('admin.donhang.xem')
            ->with('data', $data)
            ->with('thuonghieus', $thuonghieus)
            ->with('loaisanphams', $loaisanphams)
            ->with('sanphams', $sanphams)
            ->with('users', $users)
            ->with('phanquyens', $phanquyens)
            ->with('khuyenmais', $khuyenmais)
            ->with('donhang', $donhang)
            ->with('id_don_hang', $id_don_hang)
            ->with('trang_thai', $trang_thai)
        ;
    }

    public function edit($id)
    {
        $donhang = DonHang::find($id);
        $donhang->trang_thai = 'Đã hoàn thành';
        $donhang->save();
        
        // Cập nhật số lượng sản phẩm đã mua khi đơn hàng hoàn thành
        if ($donhang->trang_thai == 'Đã hoàn thành') {
            $hoaDon = unserialize($donhang->hoa_don);
            
            // Duyệt qua từng sản phẩm trong hóa đơn
            foreach ($hoaDon as $id_sanpham => $item) {
                $sanpham = SanPham::find($id_sanpham);
                if ($sanpham && isset($item['so_luong'])) {
                    // Cập nhật số lượng đã mua theo số lượng thực tế trong đơn hàng
                    $sanpham->so_luong_mua += intval($item['so_luong']);
                    $sanpham->save();
                }
            }
        }
        
        return Redirect('/admin/donhang');
    }

    public function update(Request $request, $id)
    {
        $data = DonHang::find($id);
        $data->trang_thai = 'Đã xác nhận';
        $data->save();
        return Redirect('/admin/donhang');
    }

    public function destroy($id)
    {
        $data = DonHang::find($id);
        $data->trang_thai = 'Đã hủy';
        $data->save();
        return Redirect('/admin/donhang');
    }
    
    public function doanhThuChart()
    {
        if (session()->get('check') == 1) {
            $data = User::where('id', session('DangNhap'))->first();
            
            return view("admin.trangchu.doanhthu")
                ->with('data', $data)
                ->with('route', 'ThongKeDoanhThu');
        } else {
            return Redirect('/trang-chu');
        }
    }
    
    public function getDoanhThuData(Request $request)
    {
        if (session()->get('check') == 1) {
            $start_date = $request->input('start_date', Carbon::now()->startOfMonth()->toDateString());
            $end_date = $request->input('end_date', Carbon::now()->endOfMonth()->toDateString());
            $group_by = $request->input('group_by', 'daily');
            
            $orders = DonHang::where('trang_thai', 'Đã hoàn thành')
                ->whereDate('updated_at', '>=', $start_date)
                ->whereDate('updated_at', '<=', $end_date);
                
            switch ($group_by) {
                case 'daily':
                    $orders = $orders->select(
                        DB::raw('DATE(updated_at) as date'),
                        DB::raw('SUM(CAST(REGEXP_REPLACE(tong_tien, "[^0-9]", "") AS UNSIGNED)) as total')
                    )
                    ->groupBy(DB::raw('DATE(updated_at)'))
                    ->orderBy(DB::raw('DATE(updated_at)'));
                    break;
                    
                case 'weekly':
                    $orders = $orders->select(
                        DB::raw('YEAR(updated_at) as year'),
                        DB::raw('WEEK(updated_at) as week'),
                        DB::raw('MIN(DATE(updated_at)) as start_of_week'),
                        DB::raw('SUM(CAST(REGEXP_REPLACE(tong_tien, "[^0-9]", "") AS UNSIGNED)) as total')
                    )
                    ->groupBy(DB::raw('YEAR(updated_at)'), DB::raw('WEEK(updated_at)'))
                    ->orderBy(DB::raw('YEAR(updated_at)'))
                    ->orderBy(DB::raw('WEEK(updated_at)'));
                    break;
                    
                case 'monthly':
                    $orders = $orders->select(
                        DB::raw('YEAR(updated_at) as year'),
                        DB::raw('MONTH(updated_at) as month'),
                        DB::raw('SUM(CAST(REGEXP_REPLACE(tong_tien, "[^0-9]", "") AS UNSIGNED)) as total')
                    )
                    ->groupBy(DB::raw('YEAR(updated_at)'), DB::raw('MONTH(updated_at)'))
                    ->orderBy(DB::raw('YEAR(updated_at)'))
                    ->orderBy(DB::raw('MONTH(updated_at)'));
                    break;
                    
                case 'yearly':
                    $orders = $orders->select(
                        DB::raw('YEAR(updated_at) as year'),
                        DB::raw('SUM(CAST(REGEXP_REPLACE(tong_tien, "[^0-9]", "") AS UNSIGNED)) as total')
                    )
                    ->groupBy(DB::raw('YEAR(updated_at)'))
                    ->orderBy(DB::raw('YEAR(updated_at)'));
                    break;
            }
            
            $result = $orders->get();
            
            $chartData = [
                'labels' => [],
                'data' => [],
            ];
            
            foreach ($result as $item) {
                switch ($group_by) {
                    case 'daily':
                        $chartData['labels'][] = Carbon::parse($item->date)->format('d/m/Y');
                        break;
                        
                    case 'weekly':
                        $chartData['labels'][] = 'Tuần ' . $item->week . ' (' . Carbon::parse($item->start_of_week)->format('d/m/Y') . ')';
                        break;
                        
                    case 'monthly':
                        $chartData['labels'][] = Carbon::createFromDate($item->year, $item->month, 1)->format('m/Y');
                        break;
                        
                    case 'yearly':
                        $chartData['labels'][] = $item->year;
                        break;
                }
                
                // Nhân với 1000 để khôi phục 3 số 0 bị thiếu
                $chartData['data'][] = (int)$item->total;
            }
            
            return response()->json($chartData);
        } else {
            return response()->json(['error' => 'Unauthorized'], 401);
        }
    }
}
