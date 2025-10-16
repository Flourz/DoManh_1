@extends('admin.index')

@section('admin_content')
    <div class="py-6">
        <div class="max-w-7xl mx-auto px-4">
            <div class="bg-white shadow-sm rounded-lg overflow-hidden pt-6">
                <div class="px-4 py-5">
                    <div class="flex justify-between items-center mb-6">
                        <div>
                            <h2 class="text-2xl font-bold text-gray-900">
                                <i class="fas fa-eye mr-2"></i>
                                Chi tiết đơn hàng #{{ $id_don_hang }}
                            </h2>
                            <p class="mt-1 text-sm text-gray-500">
                                Đặt hàng ngày {{ $donhang->created_at }}
                            </p>
                        </div>
                        <div class="flex space-x-3">
                            @if ($trang_thai == 'Đang xử lý')
                                <a href="/admin/donhang/duyet/id={{ $id_don_hang }}"
                                    class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 transition-colors duration-200">
                                    <i class="fas fa-check mr-2"></i>
                                    Duyệt đơn hàng
                                </a>
                                <a href="/admin/donhang/xoa/id={{ $id_don_hang }}"
                                    onclick="return confirm('Bạn có thật sự muốn hủy đơn hàng này?');"
                                    class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-red-500 hover:bg-red-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-400 transition-colors duration-200">
                                    <i class="fas fa-ban mr-2"></i>
                                    Hủy đơn hàng
                                </a>
                            @endif
                            @if ($trang_thai == 'Đã xác nhận')
                                <a href="/admin/donhang/hoanthanh/id={{ $id_don_hang }}"
                                    class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 transition-colors duration-200">
                                    <i class="fas fa-check-double mr-2"></i>
                                    Hoàn thành đơn hàng
                                </a>
                                <a href="/admin/donhang/xoa/id={{ $id_don_hang }}"
                                    onclick="return confirm('Bạn có thật sự muốn hủy đơn hàng này?');"
                                    class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-red-500 hover:bg-red-600 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-400 transition-colors duration-200">
                                    <i class="fas fa-ban mr-2"></i>
                                    Hủy đơn hàng
                                </a>
                            @endif
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-gray-200">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Sản phẩm</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Hình thức thanh toán</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Đơn giá</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Số lượng</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Thành tiền</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Ghi chú</th>
                                </tr>
                            </thead>
                            <tbody class="bg-white divide-y divide-gray-200">
                                @php
                                    $donhangs = unserialize($donhang->hoa_don);
                                @endphp

                                @foreach ($donhangs as $item)
                                    <tr class="hover:bg-gray-50 transition-colors duration-200">
                                        <td class="px-6 py-4 whitespace-nowrap">
                                            <div class="flex items-center">
                                                @if (isset($item['hinh_anh_1']))
                                                    <div class="flex-shrink-0 h-10 w-10">
                                                        <img class="h-10 w-10 rounded-full object-cover"
                                                            src="{{ URL('product-img/' . $item['hinh_anh_1']) }}"
                                                            alt="">
                                                    </div>
                                                @endif
                                                <div class="ml-4">
                                                    <div class="text-sm font-medium text-gray-900">
                                                        {{ $item['ten_san_pham'] }}
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['hinh_thuc_thanh_toan'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            @php
                                                $donGiaSauKM = (float) $item['don_gia'] - (float) $item['don_gia'] * ((isset($item['khuyen_mai']) ? (float) $item['khuyen_mai'] : 0) * 0.01);
                                            @endphp
                                            @if(isset($item['khuyen_mai']) && (float) $item['khuyen_mai'] > 0)
                                                <span class="line-through text-gray-400 mr-2">{{ number_format((float) $item['don_gia']) }}đ</span>
                                                <span class="text-green-600">{{ number_format($donGiaSauKM) }}đ</span>
                                                <span class="text-red-500 text-xs ml-1">(-{{ $item['khuyen_mai'] }}%)</span>
                                            @else
                                                {{ number_format((float) $item['don_gia']) }}đ
                                            @endif
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $item['so_luong'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            @php
                                                $thanhTien = $donGiaSauKM * (int) $item['so_luong'];
                                            @endphp
                                            {{ number_format($thanhTien) }}đ
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['ghi_chu'] }}
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                            <tfoot class="bg-gray-50">
                                <tr>
                                    <td colspan="4" class="px-6 py-4 text-right text-sm font-medium text-gray-500">
                                        Tổng cộng:
                                    </td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                        @php
                                            // Lấy giá trị số từ chuỗi tổng tiền
                                            $tongTienValue = preg_replace('/[^0-9]/', '', $donhang->tong_tien);
                                        @endphp
                                        {{ number_format((int) $tongTienValue) }}đ
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
