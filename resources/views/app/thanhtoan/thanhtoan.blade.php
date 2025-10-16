<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Toàn Thắng | Thanh toán</title>
    <link rel="shortcut icon" type="image/x-icon" href="{{ URL('upload-img/logo.png') }}">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700&display=swap" rel="stylesheet" />
    <link href="{{ asset('css/app.css') }}" rel="stylesheet">
</head>

<body class="bg-gray-100">
    <div class="min-h-screen py-12 px-4 sm:px-6 lg:px-8">
        <div class="max-w-7xl mx-auto">
            <nav class="flex mb-8" aria-label="Breadcrumb">
                <ol class="inline-flex items-center space-x-2">
                    <li>
                        <a href="/trang-chu" class="text-gray-500 hover:text-blue-600 transition-colors duration-200">
                            <i class="fas fa-home mr-1"></i>
                            Trang chủ
                        </a>
                    </li>
                    <li class="flex items-center">
                        <i class="fas fa-chevron-right text-gray-400 mx-2"></i>
                        <span class="text-gray-700">Thanh toán</span>
                    </li>
                </ol>
            </nav>

            @php
                $tongtien = 0;
            @endphp

            @foreach ($giohangs as $giohang)
                @php
                    $tongtien +=
                        $giohang['so_luong'] * $giohang['don_gia'] -
                        $giohang['so_luong'] * $giohang['don_gia'] * $giohang['khuyen_mai'] * 0.01;
                @endphp
            @endforeach

            <div class="flex flex-col lg:flex-row gap-8">
                <div class="lg:w-1/2">
                    <div class="bg-white rounded-lg shadow-lg overflow-hidden">
                        <form action="/thanh-toan/hoadon" method="POST">
                            @csrf
                            <div class="border-b border-gray-200 p-4">
                                <h5 class="text-xl font-semibold text-gray-800">Thông tin giao hàng</h5>
                            </div>

                            @if (session('error'))
                                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative m-4"
                                    role="alert">
                                    <div class="text-center">
                                        <i class="fas fa-times-circle text-red-500 text-4xl mb-2"></i>
                                        <h3 class="font-bold text-lg mb-2">Thanh toán thất bại</h3>
                                        <span class="block">{{ session('error') }}</span>
                                        <p class="mt-2">Vui lòng thử lại hoặc chọn phương thức thanh toán khác</p>
                                    </div>
                                </div>
                            @endif

                            <div class="p-6 space-y-6">
                                <div>
                                    <label for="hinh_thuc_thanh_toan" class="block text-sm font-medium text-gray-700">
                                        Hình thức thanh toán
                                    </label>
                                    <select name="hinh_thuc_thanh_toan" id="hinh_thuc_thanh_toan" onchange="togglePaymentMethod(this.value)"
                                        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                                        <option value="Sau khi nhận hàng">Thanh toán khi nhận hàng</option>
                                        <option value="VNPay">Thanh toán qua VNPAY</option>
                                    </select>
                                </div>

                                <div>
                                    <label for="ten_nguoi_nhan" class="block text-sm font-medium text-gray-700">
                                        Tên người nhận
                                    </label>
                                    <input type="text" id="ten_nguoi_nhan" name="ten_nguoi_nhan"
                                        value="{{ $data['ten_nguoi_dung'] }}" required
                                        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm" />
                                </div>

                                <div>
                                    <label for="sdt" class="block text-sm font-medium text-gray-700">
                                        Số điện thoại
                                    </label>
                                    <input type="text" id="sdt" name="sdt" value="{{ $data['sdt'] }}"
                                        required
                                        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm" />
                                </div>

                                <div>
                                    <label for="dia_chi_nhan" class="block text-sm font-medium text-gray-700">
                                        Địa chỉ nhận
                                    </label>
                                    <input type="text" id="dia_chi_nhan" name="dia_chi_nhan" required
                                        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm" />
                                </div>

                                <div>
                                    <label for="ghi_chu" class="block text-sm font-medium text-gray-700">
                                        Ghi chú
                                    </label>
                                    <textarea id="ghi_chu" name="ghi_chu" rows="4"
                                        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"></textarea>
                                </div>

                                <input type="hidden" name="tong_tien" value="{{ number_format($tongtien) }}" />
                                <input type="hidden" name="thanh_toans" value="{{ serialize($giohangs) }}" />

                                <div id="cod-payment" class="payment-method active">
                                    <button type="submit"
                                        class="w-full bg-green-500 hover:bg-green-600 text-white py-3 rounded-lg transition-colors duration-200 flex items-center justify-center">
                                        <i class="fas fa-money-bill-wave mr-2"></i>
                                        Thanh Toán Khi Nhận Hàng
                                    </button>
                                </div>
                            </div>
                        </form>

                        <form action="{{ route('vnpay.payment') }}" method="POST" id="vnpay-form" class="payment-method">
                            @csrf
                            <div class="p-6">
                                <input type="hidden" name="ten_nguoi_nhan" id="vnpay_ten_nguoi_nhan" />
                                <input type="hidden" name="sdt" id="vnpay_sdt" />
                                <input type="hidden" name="dia_chi_nhan" id="vnpay_dia_chi_nhan" />
                                <input type="hidden" name="ghi_chu" id="vnpay_ghi_chu" />
                                <input type="hidden" name="tong_tien" value="{{ number_format($tongtien) }}" />
                                <input type="hidden" name="thanh_toans" value="{{ serialize($giohangs) }}" />
                                
                                <button type="submit" id="vnpay-button"
                                    class="w-full bg-blue-600 hover:bg-blue-700 text-white py-3 rounded-lg transition-colors duration-200 flex items-center justify-center">
                                    <i class="fas fa-credit-card mr-2"></i>
                                    Thanh Toán Bằng VNPAY
                                </button>
                            </div>
                        </form>
                    </div>
                    <div class="bg-white rounded-lg shadow-lg overflow-hidden">
                        <div class="border-b border-gray-200 p-4">
                            <h5 class="text-xl font-semibold text-gray-800">Thông tin hóa đơn</h5>
                        </div>
                        <div class="p-6">
                            <table class="min-w-full divide-y divide-gray-200">
                                <thead>
                                    <tr>
                                        <th
                                            class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                                            Sản phẩm
                                        </th>
                                        <th
                                            class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                                            Đơn giá
                                        </th>
                                    </tr>
                                </thead>
                                <tbody class="divide-y divide-gray-200">
                                    @foreach ($giohangs as $giohang)
                                        <tr>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                                                {{ $giohang['ten_san_pham'] }}
                                            </td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900 text-right">
                                                {{ $giohang['don_gia'] * (1 - $giohang['khuyen_mai'] * 0.01) }}
                                            </td>
                                        </tr>
                                    @endforeach

                                    <tr>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                                            Phí vận chuyển
                                        </td>
                                        <td
                                            class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900 text-right">
                                            Miễn phí
                                        </td>
                                    </tr>

                                    <tr class="bg-green-50">
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-bold text-green-700">
                                            Tổng giá
                                        </td>
                                        <td
                                            class="px-6 py-4 whitespace-nowrap text-sm font-bold text-green-700 text-right">
                                            {{ number_format($tongtien) }}
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Khởi tạo khi trang load
            togglePaymentMethod('Sau khi nhận hàng');

            // Set up event listeners cho các trường thông tin
            document.getElementById('ten_nguoi_nhan').addEventListener('input', function() {
                document.getElementById('vnpay_ten_nguoi_nhan').value = this.value;
            });
            document.getElementById('sdt').addEventListener('input', function() {
                document.getElementById('vnpay_sdt').value = this.value;
            });
            document.getElementById('dia_chi_nhan').addEventListener('input', function() {
                document.getElementById('vnpay_dia_chi_nhan').value = this.value;
            });
            document.getElementById('ghi_chu').addEventListener('input', function() {
                document.getElementById('vnpay_ghi_chu').value = this.value;
            });

            // Khởi tạo giá trị
            document.getElementById('vnpay_ten_nguoi_nhan').value = document.getElementById('ten_nguoi_nhan').value;
            document.getElementById('vnpay_sdt').value = document.getElementById('sdt').value;
            document.getElementById('vnpay_dia_chi_nhan').value = document.getElementById('dia_chi_nhan').value;
        });

        function togglePaymentMethod(method) {
            const codPayment = document.getElementById('cod-payment');
            const vnpayForm = document.getElementById('vnpay-form');
            
            if (method === 'VNPay') {
                codPayment.style.display = 'none';
                vnpayForm.style.display = 'block';
            } else {
                codPayment.style.display = 'block';
                vnpayForm.style.display = 'none';
            }
        }
    </script>

    <style>
        .payment-method {
            display: none;
        }
        .payment-method.active {
            display: block;
        }
    </style>
</body>

</html>
