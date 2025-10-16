@extends('app.app.app')

@section('content')
    <div class="min-h-screen py-12 flex items-center justify-center px-4 sm:px-6 lg:px-8">
        <div class="max-w-6xl w-full overflow-hidden">
            <div class="flex flex-col md:flex-row">
                <!-- Left column: Image -->
                <div class="md:w-1/2 p-8 flex flex-col items-center justify-center">
                    <img src="{{ URL('upload-img/bg-auth.png') }}" class="max-w-full h-auto" alt="Login image">
                    <p class="mt-4 text-gray-600 text-center">Chúng tôi giúp bạn mua sắm sản phẩm mình yêu thích.</p>
                </div>

                <!-- Right column: Login Form -->
                <div class="md:w-1/2 p-8 flex flex-col">
                    <h2 class="text-3xl font-bold text-center text-gray-900 mb-8">Đăng nhập</h2>

                    <form class="space-y-6" method="POST" action="{{ route('app.dashboard') }}">
                        @csrf

                        @if (Session::get('thatbai'))
                        <div class="p-4 mb-4 bg-red-50 border-l-4 border-red-500 rounded-md">
                            <div class="flex">
                                <div class="flex-shrink-0">
                                    <svg class="h-5 w-5 text-red-500" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
                                    </svg>
                                </div>
                                <div class="ml-3">
                                    <p class="text-sm text-red-700">{{ Session::get('thatbai') }}</p>
                                </div>
                            </div>
                        </div>
                        @endif

                        @if (Session::get('success'))
                        <div class="p-4 mb-4 bg-green-50 border-l-4 border-green-500 rounded-md">
                            <div class="flex">
                                <div class="flex-shrink-0">
                                    <svg class="h-5 w-5 text-green-500" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                                    </svg>
                                </div>
                                <div class="ml-3">
                                    <p class="text-sm text-green-700">{{ Session::get('success') }}</p>
                                </div>
                            </div>
                        </div>
                        @endif

                        <div>
                            <label for="auth" class="block text-sm font-medium text-gray-700">Tên đăng nhập hoặc email</label>
                            <div class="mt-1">
                                <input id="auth" name="ten_dang_nhap" type="text" value="{{ old('ten_dang_nhap') }}" required autofocus
                                    class="appearance-none block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm placeholder-gray-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                            </div>
                        </div>

                        <div>
                            <label for="password" class="block text-sm font-medium text-gray-700">Mật khẩu</label>
                            <div class="mt-1">
                                <input id="password" name="password" type="password" required autocomplete="current-password"
                                    class="appearance-none block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm placeholder-gray-400 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                            </div>
                        </div>

                        <div class="flex items-center">
                            <input id="remember_me" name="remember" type="checkbox" class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                            <label for="remember_me" class="ml-2 block text-sm text-gray-900">Ghi nhớ tài khoản</label>
                        </div>

                        <div>
                            <button type="submit" class="w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                                Đăng nhập
                            </button>
                            <div class="text-center mt-3">
                                <a href="#" class="text-sm text-blue-600 hover:text-blue-500">Quên mật khẩu?</a>
                            </div>
                        </div>

                        <div class="text-center mt-6">
                            <p class="text-sm text-gray-600">Chưa có tài khoản?
                                <a href="{{ route('auth.register') }}" class="font-medium text-blue-600 hover:text-blue-500">
                                    Đăng ký
                                </a>
                            </p>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
<script src="https://unpkg.com/alpinejs@3.x.x/dist/cdn.min.js"></script>
@endsection