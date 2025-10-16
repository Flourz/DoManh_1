@extends('admin.index')

@section('admin_content')
    <div class="py-6">
        <div class="max-w-7xl mx-auto px-4">
            <div class="bg-white shadow-sm rounded-lg overflow-hidden pt-6">
                <div class="px-4 py-5">
                    <div class="flex justify-between items-center mb-6">
                        <h2 class="text-2xl font-bold text-gray-900">
                            <i class="fas fa-list-check mr-2"></i>
                            Quản lý đơn hàng
                        </h2>
                        <div class="flex space-x-3">
                            <div class="relative">
                                <input type="text" id="searchInput" placeholder="Tìm kiếm..."
                                    class="pl-10 pr-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-colors duration-200">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-search text-gray-400"></i>
                                </div>
                            </div>
                            <div>
                                <select id="orderFilter"
                                    class="block w-full pl-3 pr-10 py-2 text-base border border-gray-300 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm rounded-md">
                                    <option value="all">Tất cả đơn hàng</option>
                                    <option value="active">Đơn hàng đang xử lý</option>
                                    <option value="completed">Đơn hàng đã hoàn thành</option>
                                    <option value="cancelled">Đơn hàng đã hủy</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-gray-200">
                            <thead class="bg-gray-50">
                                <tr>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        ID</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Khách hàng</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Địa chỉ</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        SĐT</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Thời gian đặt</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Trạng thái</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Thanh toán</th>
                                    <th scope="col"
                                        class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                        Thao tác</th>
                                </tr>
                            </thead>
                            <tbody class="bg-white divide-y divide-gray-200" id="orderTableBody">
                                @foreach ($donhangs as $donhang)
                                    <tr
                                        class="hover:bg-gray-50 transition-colors duration-200 order-row 
                                        {{ $donhang['trang_thai'] === 'Đã hoàn thành'
                                            ? 'completed-order'
                                            : ($donhang['trang_thai'] === 'Đã hủy'
                                                ? 'cancelled-order'
                                                : 'active-order') }}">
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                            #{{ $donhang['id_don_hang'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['ten_nguoi_nhan'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['dia_chi_nhan'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['sdt'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ $donhang['created_at'] }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap">
                                            <span
                                                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full 
                                            {{ $donhang['trang_thai'] === 'Đã hoàn thành'
                                                ? 'bg-green-100 text-green-800'
                                                : ($donhang['trang_thai'] === 'Đang xử lý'
                                                    ? 'bg-yellow-100 text-yellow-800'
                                                    : 'bg-red-100 text-red-800') }}">
                                                {{ $donhang['trang_thai'] }}
                                            </span>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            {{ str_replace(',', '.', $donhang->tong_tien) }}
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            <div class="flex space-x-2">
                                                <a href="/admin/donhang/xem/id={{ $donhang['id_don_hang'] }}"
                                                    class="text-blue-600 hover:text-blue-900 transition-colors duration-200">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                @if ($donhang['trang_thai'] != 'Đã hoàn thành' && $donhang['trang_thai'] != 'Đã hủy')
                                                    <a href="/admin/donhang/hoanthanh/id={{ $donhang['id_don_hang'] }}"
                                                        class="text-green-600 hover:text-green-900 transition-colors duration-200">
                                                        <i class="fas fa-check"></i>
                                                    </a>
                                                    <a href="/admin/donhang/xoa/id={{ $donhang['id_don_hang'] }}"
                                                        onclick="return confirm('Bạn có thật sự muốn xóa ?');"
                                                        class="text-red-600 hover:text-red-900 transition-colors duration-200">
                                                        <i class="fas fa-trash"></i>
                                                    </a>
                                                @endif
                                            </div>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>

                    <div class="mt-4">
                        {{ $donhangs->links('admin.components.pagination') }}
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const searchInput = document.getElementById('searchInput');
            const orderFilter = document.getElementById('orderFilter');
            const orderRows = document.querySelectorAll('.order-row');

            // Tìm kiếm theo tên, địa chỉ, SĐT, ID,...
            searchInput.addEventListener('keyup', function() {
                const searchValue = this.value.toLowerCase();

                orderRows.forEach(row => {
                    const text = row.textContent.toLowerCase();
                    if (text.includes(searchValue)) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            });

            // Lọc theo trạng thái đơn hàng
            orderFilter.addEventListener('change', function() {
                const filterValue = this.value;

                orderRows.forEach(row => {
                    if (filterValue === 'all') {
                        row.style.display = '';
                    } else if (filterValue === 'active' && row.classList.contains('active-order')) {
                        row.style.display = '';
                    } else if (filterValue === 'completed' && row.classList.contains(
                            'completed-order')) {
                        row.style.display = '';
                    } else if (filterValue === 'cancelled' && row.classList.contains(
                            'cancelled-order')) {
                        row.style.display = '';
                    } else {
                        row.style.display = 'none';
                    }
                });
            });
        });
    </script>
@endsection
