@extends('app.app.app')

@section('content')
    <div class="min-h-screen py-12 px-4 sm:px-6 lg:px-8">
        <div class="max-w-7xl mx-auto">
            <div class="flex mb-8">
                <nav class="flex" aria-label="Breadcrumb">
                    <ol class="inline-flex items-center space-x-2">
                        <li>
                            <a href="/trang-chu" class="text-gray-500 hover:text-blue-600 transition-colors duration-200">
                                <i class="fas fa-home mr-1"></i>
                                Trang chủ
                            </a>
                        </li>
                        <li class="flex items-center">
                            <i class="fas fa-chevron-right text-gray-400 mx-2"></i>
                            <span class="text-gray-700">Giới thiệu</span>
                        </li>
                    </ol>
                </nav>
            </div>

            <div class="flex flex-col md:flex-row">
                <div class="md:w-1/2 p-8 flex flex-col items-center justify-center">
                    <img src="{{ URL('upload-img/gioithieu.png') }}" class="max-w-full h-auto rounded-lg shadow-md"
                        alt="Giới thiệu">
                    <p class="mt-4 text-gray-600 text-center">Chúng tôi giúp bạn mua sắm sản phẩm mình yêu thích.</p>
                </div>

                <div class="md:w-1/2 p-8">
                    <h2 class="text-3xl font-bold text-gray-900 mb-6">Toàn Thắng - Sự lựa chọn đúng đắn</h2>

                    <div class="prose prose-lg text-gray-600 space-y-4">
                        <p>Website bán thời trang quần áo được xây dựng nhằm mang đến cho khách hàng trải nghiệm mua sắm
                            hiện đại, tiện lợi và nhanh chóng. Với giao diện thân thiện, người dùng có thể dễ dàng tìm kiếm,
                            lựa chọn sản phẩm phù hợp với phong cách cá nhân chỉ bằng vài thao tác đơn giản.</p>

                        <p>Hệ thống cung cấp đa dạng các mặt hàng thời trang từ quần áo, phù hợp giới trẻ, đảm bảo cập
                            nhật xu hướng mới nhất. Khách hàng có thể xem chi tiết sản phẩm, hình ảnh trực quan và đánh giá
                            từ người dùng khác, từ đó đưa ra quyết định mua sắm chính xác hơn.</p>

                        <p>Bên cạnh đó, website còn hỗ trợ nhiều hình thức thanh toán an toàn và tiện lợi, cùng chính sách
                            giao hàng nhanh chóng, đổi trả linh hoạt. Nhờ đó, khách hàng không chỉ được thỏa mãn nhu cầu mua
                            sắm mà còn cảm nhận được sự chuyên nghiệp và tận tâm từ dịch vụ.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
