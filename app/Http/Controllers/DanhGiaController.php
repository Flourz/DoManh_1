<?php

namespace App\Http\Controllers;

use App\Models\DanhGia;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class DanhGiaController extends Controller
{
    public function store($id, Request $request)
    {
        // Validation dữ liệu đầu vào
        $request->validate([
            'ten_danh_gia' => 'required|string|max:255',
            'danh_gia_binh_luan' => 'required|string',
            'danh_gia' => 'required|numeric|min:0|max:5',
            'id_don_hang' => 'required|numeric',
        ], [
            'ten_danh_gia.required' => 'Vui lòng nhập tên người đánh giá',
            'danh_gia_binh_luan.required' => 'Vui lòng nhập nội dung đánh giá',
            'danh_gia.required' => 'Vui lòng chọn số sao đánh giá',
            'id_don_hang.required' => 'Thiếu thông tin đơn hàng',
        ]);

        // Kiểm tra xem người dùng đã đánh giá sản phẩm trong đơn hàng cụ thể này chưa
        $check = DanhGia::where('id_user', $request->input('id_user'))
                      ->where('id_san_pham', $request->input('id_san_pham'))
                      ->where('id_don_hang', $request->input('id_don_hang'))
                      ->exists();

        if ($check) {
            // Nếu người dùng đã đánh giá sản phẩm trong đơn hàng này, không cho phép đánh giá lại
            return redirect('/cua-hang/san-pham=' . $id)->with('error_rating', 'Bạn đã đánh giá sản phẩm này cho đơn hàng này.');
        } else {
            DanhGia::create([
                'danh_gia' => $request->input('danh_gia'),
                'id_user' => $request->input('id_user'),
                'ten_danh_gia' => $request->input('ten_danh_gia'),
                'danh_gia_binh_luan' => $request->input('danh_gia_binh_luan'),
                'id_san_pham' => $id,
                'id_don_hang' => $request->input('id_don_hang'), // Thêm id đơn hàng vào đánh giá
            ]);
            
            return redirect('/cua-hang/san-pham=' . $id)->with('success_rating', 'Đánh giá sản phẩm thành công!');
        }
    }
}
