<div class="container mx-auto px-4 py-8">
    <div class="bg-white rounded-lg shadow-lg p-6 mb-12">
        <h3 class="text-2xl font-bold text-center text-gray-800 uppercase tracking-wider mb-8">Các sản phẩm mới nhất</h3>

        <div class="relative px-4" x-data="{ newProductPage: 0 }">
            @php
                $newProductsChunks = collect($sanphammoinhats)->chunk(4);
                $totalNewProductPages = $newProductsChunks->count();
            @endphp

            <div class="overflow-hidden">
                @foreach ($newProductsChunks as $index => $chunk)
                    <div x-show="newProductPage === {{ $index }}"
                        x-transition:enter="transition ease-out duration-500"
                        x-transition:enter-start="opacity-0 transform translate-y-4"
                        x-transition:enter-end="opacity-100 transform translate-y-0"
                        class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-8 justify-items-center">
                        @foreach ($chunk as $sanphammoinhat)
                            <div
                                class="bg-white rounded-lg shadow-md overflow-hidden transform transition-all duration-300 hover:shadow-xl hover:-translate-y-2 w-full max-w-xs">
                                <a href="/cua-hang/san-pham={{ $sanphammoinhat->id_san_pham }}" class="block">
                                    <div class="relative overflow-hidden h-60">
                                        <img src="/product-img/{{ $sanphammoinhat->hinh_anh_1 }}"
                                            class="w-full h-full object-cover transform transition-transform duration-700 hover:scale-110"
                                            alt="{{ $sanphammoinhat->ten_san_pham }}">
                                        <div
                                            class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent opacity-0 hover:opacity-100 transition-opacity duration-300 flex items-end">
                                            <div class="p-4 w-full text-white">
                                                <span
                                                    class="bg-green-600 text-white text-xs px-2 py-1 rounded-full">Mới nhất</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="p-4">
                                        <h4 class="text-lg font-semibold text-gray-800 mb-2 truncate">
                                            {{ $sanphammoinhat->ten_san_pham }}</h4>
                                        <div class="flex items-center justify-between">
                                            @php
                                                $km = 0;
                                                foreach ($khuyenmais as $khuyenmai) {
                                                    if (
                                                        $khuyenmai['ten_khuyen_mai'] == $sanphammoinhat->ten_khuyen_mai
                                                    ) {
                                                        $km = sprintf(
                                                            '%d',
                                                            $sanphammoinhat->don_gia *
                                                                0.01 *
                                                                $khuyenmai['gia_tri_khuyen_mai'],
                                                        );
                                                    }
                                                }
                                            @endphp
                                            <span class="text-lg font-bold text-blue-600">
                                                {{ number_format($sanphammoinhat->don_gia - $km, 0, ',', ',') }} VNĐ
                                            </span>
                                            <span class="text-sm text-gray-500 line-through">
                                                {{ number_format($sanphammoinhat->don_gia, 0, ',', ',') }} VNĐ
                                            </span>
                                        </div>
                                        @if ($km > 0)
                                            <div class="mt-2">
                                                <span class="bg-red-500 text-white text-xs px-2 py-1 rounded-full">Giảm
                                                    {{ number_format($km, 0, ',', ',') }} VNĐ</span>
                                            </div>
                                        @endif
                                    </div>
                                </a>
                            </div>
                        @endforeach
                    </div>
                @endforeach
            </div>

            @if ($totalNewProductPages > 1)
                <div class="mt-8 flex justify-center">
                    <nav class="isolate inline-flex -space-x-px rounded-md shadow-sm" aria-label="Pagination">
                        <button @click="newProductPage = Math.max(0, newProductPage-1)"
                            :class="{ 'opacity-50 cursor-not-allowed': newProductPage === 0 }"
                            class="relative inline-flex items-center rounded-l-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0">
                            <span class="sr-only">Previous</span>
                            <svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                                <path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" />
                            </svg>
                        </button>
                        
                        @for ($i = 0; $i < $totalNewProductPages; $i++)
                            <button @click="newProductPage = {{ $i }}"
                                :class="{
                                    'relative z-10 inline-flex items-center bg-green-600 px-4 py-2 text-sm font-semibold text-white focus:z-20 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-green-600': newProductPage === {{ $i }},
                                    'relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-900 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0': newProductPage !== {{ $i }}
                                }"
                                aria-current="page">
                                {{ $i + 1 }}
                            </button>
                        @endfor
                        
                        <button @click="newProductPage = Math.min({{ $totalNewProductPages - 1 }}, newProductPage+1)"
                            :class="{ 'opacity-50 cursor-not-allowed': newProductPage === {{ $totalNewProductPages - 1 }} }"
                            class="relative inline-flex items-center rounded-r-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0">
                            <span class="sr-only">Next</span>
                            <svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                                <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" />
                            </svg>
                        </button>
                    </nav>
                </div>
            @endif
        </div>
    </div>

    <div class="bg-white rounded-lg shadow-lg p-6 mb-12">
        <h3 class="text-2xl font-bold text-center text-gray-800 uppercase tracking-wider mb-8">Các sản phẩm bán chạy nhất</h3>

        <div class="relative px-4" x-data="{ featuredPage: 0 }">
            @php
                $featuredProductsChunks = collect($sanphamnoibats)->chunk(4);
                $totalFeaturedPages = $featuredProductsChunks->count();
            @endphp

            <div class="overflow-hidden">
                @foreach ($featuredProductsChunks as $index => $chunk)
                    <div x-show="featuredPage === {{ $index }}"
                        x-transition:enter="transition ease-out duration-500"
                        x-transition:enter-start="opacity-0 transform translate-y-4"
                        x-transition:enter-end="opacity-100 transform translate-y-0"
                        class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-8 justify-items-center">
                        @foreach ($chunk as $sanphamnoibat)
                            <div
                                class="bg-white rounded-lg shadow-md overflow-hidden transform transition-all duration-300 hover:shadow-xl hover:-translate-y-2 w-full max-w-xs">
                                <a href="/cua-hang/san-pham={{ $sanphamnoibat->id_san_pham }}" class="block">
                                    <div class="relative overflow-hidden h-60">
                                        <img src="/product-img/{{ $sanphamnoibat->hinh_anh_1 }}"
                                            class="w-full h-full object-cover transform transition-transform duration-700 hover:scale-110"
                                            alt="{{ $sanphamnoibat->ten_san_pham }}">
                                        <div
                                            class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent opacity-0 hover:opacity-100 transition-opacity duration-300 flex items-end">
                                            <div class="p-4 w-full text-white">
                                                <span
                                                    class="bg-purple-600 text-white text-xs px-2 py-1 rounded-full">Bán chạy</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="p-4">
                                        <h4 class="text-lg font-semibold text-gray-800 mb-2 truncate">
                                            {{ $sanphamnoibat->ten_san_pham }}</h4>
                                        <div class="flex items-center justify-between">
                                            @php
                                                $km = 0;
                                                foreach ($khuyenmais as $khuyenmai) {
                                                    if (
                                                        $khuyenmai['ten_khuyen_mai'] == $sanphamnoibat->ten_khuyen_mai
                                                    ) {
                                                        $km = sprintf(
                                                            '%d',
                                                            $sanphamnoibat->don_gia *
                                                                0.01 *
                                                                $khuyenmai['gia_tri_khuyen_mai'],
                                                        );
                                                    }
                                                }
                                            @endphp
                                            <span class="text-lg font-bold text-blue-600">
                                                {{ number_format($sanphamnoibat->don_gia - $km, 0, ',', ',') }} VNĐ
                                            </span>
                                            <span class="text-sm text-gray-500 line-through">
                                                {{ number_format($sanphamnoibat->don_gia, 0, ',', ',') }} VNĐ
                                            </span>
                                        </div>
                                        @if ($km > 0)
                                            <div class="mt-2">
                                                <span class="bg-red-500 text-white text-xs px-2 py-1 rounded-full">Giảm
                                                    {{ number_format($km, 0, ',', ',') }} VNĐ</span>
                                            </div>
                                        @endif
                                    </div>
                                </a>
                            </div>
                        @endforeach
                    </div>
                @endforeach
            </div>

            @if ($totalFeaturedPages > 1)
                <div class="mt-8 flex justify-center">
                    <nav class="isolate inline-flex -space-x-px rounded-md shadow-sm" aria-label="Pagination">
                        <button @click="featuredPage = Math.max(0, featuredPage-1)"
                            :class="{ 'opacity-50 cursor-not-allowed': featuredPage === 0 }"
                            class="relative inline-flex items-center rounded-l-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0">
                            <span class="sr-only">Previous</span>
                            <svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                                <path fill-rule="evenodd" d="M12.79 5.23a.75.75 0 01-.02 1.06L8.832 10l3.938 3.71a.75.75 0 11-1.04 1.08l-4.5-4.25a.75.75 0 010-1.08l4.5-4.25a.75.75 0 011.06.02z" clip-rule="evenodd" />
                            </svg>
                        </button>
                        
                        @for ($i = 0; $i < $totalFeaturedPages; $i++)
                            <button @click="featuredPage = {{ $i }}"
                                :class="{
                                    'relative z-10 inline-flex items-center bg-blue-600 px-4 py-2 text-sm font-semibold text-white focus:z-20 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-blue-600': featuredPage === {{ $i }},
                                    'relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-900 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0': featuredPage !== {{ $i }}
                                }"
                                aria-current="page">
                                {{ $i + 1 }}
                            </button>
                        @endfor
                        
                        <button @click="featuredPage = Math.min({{ $totalFeaturedPages - 1 }}, featuredPage+1)"
                            :class="{ 'opacity-50 cursor-not-allowed': featuredPage === {{ $totalFeaturedPages - 1 }} }"
                            class="relative inline-flex items-center rounded-r-md px-2 py-2 text-gray-400 ring-1 ring-inset ring-gray-300 hover:bg-gray-50 focus:z-20 focus:outline-offset-0">
                            <span class="sr-only">Next</span>
                            <svg class="h-5 w-5" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                                <path fill-rule="evenodd" d="M7.21 14.77a.75.75 0 01.02-1.06L11.168 10 7.23 6.29a.75.75 0 111.04-1.08l4.5 4.25a.75.75 0 010 1.08l-4.5 4.25a.75.75 0 01-1.06-.02z" clip-rule="evenodd" />
                            </svg>
                        </button>
                    </nav>
                </div>
            @endif
        </div>
    </div>
</div>

<script src="https://unpkg.com/alpinejs@3.x.x/dist/cdn.min.js" defer></script>
