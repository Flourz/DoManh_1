@extends('admin.index')

@section('admin_content')
<div class="py-6">
    <div class="max-w-7xl mx-auto px-4">
        <!-- Flash Message Alert -->
        <div id="alertMessage" class="mb-6 hidden">
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative" role="alert">
                <strong class="font-bold">Thông báo!</strong>
                <span id="alertText" class="block sm:inline">Không có dữ liệu doanh thu trong khoảng thời gian bạn đã chọn.</span>
                <span class="absolute top-0 bottom-0 right-0 px-4 py-3">
                    <svg onclick="document.getElementById('alertMessage').classList.add('hidden')" class="fill-current h-6 w-6 text-red-500" role="button" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                        <title>Đóng</title>
                        <path d="M14.348 14.849a1.2 1.2 0 0 1-1.697 0L10 11.819l-2.651 3.029a1.2 1.2 0 1 1-1.697-1.697l2.758-3.15-2.759-3.152a1.2 1.2 0 1 1 1.697-1.697L10 8.183l2.651-3.031a1.2 1.2 0 1 1 1.697 1.697l-2.758 3.152 2.758 3.15a1.2 1.2 0 0 1 0 1.698z"/>
                    </svg>
                </span>
            </div>
        </div>

        <div class="bg-white shadow-sm rounded-lg overflow-hidden pt-6">
            <div class="px-4 py-5">
                <div class="flex justify-between items-center mb-8">
                    <h2 class="text-3xl font-extrabold text-gray-900 flex items-center">
                        <i class="fas fa-chart-line mr-4 text-blue-600"></i> Thống kê doanh thu
                    </h2>
                </div>

                <!-- Filter form -->
                <div class="bg-gray-100 p-6 rounded-lg mb-8">
                    <form id="revenueFilterForm" class="grid grid-cols-1 md:grid-cols-4 gap-6">
                        <div>
                            <label for="start_date" class="block text-sm font-medium text-gray-700 mb-1">Từ ngày</label>
                            <input type="date" id="start_date" name="start_date" class="shadow-sm focus:ring-blue-500 focus:border-blue-500 block w-full sm:text-sm border-gray-300 rounded-md">
                        </div>
                        <div>
                            <label for="end_date" class="block text-sm font-medium text-gray-700 mb-1">Đến ngày</label>
                            <input type="date" id="end_date" name="end_date" class="shadow-sm focus:ring-blue-500 focus:border-blue-500 block w-full sm:text-sm border-gray-300 rounded-md">
                        </div>
                        <div>
                            <label for="group_by" class="block text-sm font-medium text-gray-700 mb-1">Nhóm theo</label>
                            <select id="group_by" name="group_by" class="shadow-sm focus:ring-blue-500 focus:border-blue-500 block w-full sm:text-sm border-gray-300 rounded-md">
                                <option value="daily">Theo ngày</option>
                                <option value="weekly">Theo tuần</option>
                                <option value="monthly">Theo tháng</option>
                                <option value="yearly">Theo năm</option>
                            </select>
                        </div>
                        <div class="flex items-end">
                            <button type="submit" class="w-full inline-flex justify-center py-2 px-4 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                                <i class="fas fa-filter mr-2"></i> Lọc dữ liệu
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Chart Container -->
                <div class="bg-white p-6 rounded-lg shadow">
                    <div class="flex justify-between items-center mb-4">
                        <h3 class="text-lg font-medium text-gray-900" id="chart-title">Biểu đồ doanh thu</h3>
                        <div class="flex space-x-2">
                            <button id="downloadPDF" class="inline-flex items-center px-3 py-1.5 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                                <i class="fas fa-file-pdf mr-2 text-red-500"></i> PDF
                            </button>
                            <button id="downloadImage" class="inline-flex items-center px-3 py-1.5 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                                <i class="fas fa-image mr-2 text-green-500"></i> PNG
                            </button>
                        </div>
                    </div>
                    <div class="relative h-96">
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>

                <!-- Revenue Summary -->
                <div class="mt-8 grid grid-cols-1 gap-6 sm:grid-cols-2">
                    <div class="bg-white overflow-hidden shadow rounded-lg">
                        <div class="px-4 py-5 sm:p-6">
                            <div class="flex items-center">
                                <div class="flex-shrink-0 bg-green-500 rounded-md p-3">
                                    <i class="fas fa-money-bill-wave text-white"></i>
                                </div>
                                <div class="ml-2 w-0 flex-1">
                                    <dl>
                                        <dt class="text-sm font-medium text-gray-500 truncate">Tổng doanh thu</dt>
                                        <dd class="flex items-baseline">
                                            <div class="text-2xl font-semibold text-gray-900" id="totalRevenue">0 VNĐ</div>
                                        </dd>
                                    </dl>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="bg-white overflow-hidden shadow rounded-lg">
                        <div class="px-4 py-5 sm:p-6">
                            <div class="flex items-center">
                                <div class="flex-shrink-0 bg-blue-500 rounded-md p-3">
                                    <i class="fas fa-calculator text-white"></i>
                                </div>
                                <div class="ml-2 w-0 flex-1">
                                    <dl>
                                        <dt class="text-sm font-medium text-gray-500 truncate">Doanh thu trung bình</dt>
                                        <dd class="flex items-baseline">
                                            <div class="text-2xl font-semibold text-gray-900" id="averageRevenue">0 VNĐ</div>
                                        </dd>
                                    </dl>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Load Chart.js library -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.0.0"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const ctx = document.getElementById('revenueChart').getContext('2d');
        let revenueChart = null;
        
        // Set default dates (current month)
        const today = new Date();
        const firstDayOfMonth = new Date(today.getFullYear(), today.getMonth(), 1);
        const lastDayOfMonth = new Date(today.getFullYear(), today.getMonth() + 1, 0);
        
        document.getElementById('start_date').valueAsDate = firstDayOfMonth;
        document.getElementById('end_date').valueAsDate = lastDayOfMonth;
        
        // Function to format currency
        function formatCurrency(value) {
            return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(value);
        }
        
        // Function to show alert message
        function showAlert(message) {
            document.getElementById('alertText').textContent = message;
            document.getElementById('alertMessage').classList.remove('hidden');
            
            // Auto-hide after 5 seconds
            setTimeout(() => {
                document.getElementById('alertMessage').classList.add('hidden');
            }, 5000);
        }
        
        // Function to load chart data
        function loadChartData() {
            const form = document.getElementById('revenueFilterForm');
            const formData = new FormData(form);
            
            fetch('/admin/trangchu/doanhthu/data', {
                method: 'POST',
                body: formData,
                headers: {
                    'X-CSRF-TOKEN': '{{ csrf_token() }}'
                }
            })
            .then(response => response.json())
            .then(data => {
                // Update chart title based on group by
                const groupBy = document.getElementById('group_by').value;
                let titleText = 'Biểu đồ doanh thu ';
                
                switch(groupBy) {
                    case 'daily':
                        titleText += 'theo ngày';
                        break;
                    case 'weekly':
                        titleText += 'theo tuần';
                        break;
                    case 'monthly':
                        titleText += 'theo tháng';
                        break;
                    case 'yearly':
                        titleText += 'theo năm';
                        break;
                }
                
                document.getElementById('chart-title').textContent = titleText;
                
                // Show alert message if there's no data
                if (data.labels.length === 0) {
                    const startDate = document.getElementById('start_date').value;
                    const endDate = document.getElementById('end_date').value;
                    
                    showAlert(`Không có dữ liệu doanh thu từ ngày ${startDate} đến ngày ${endDate}`);
                    
                    document.getElementById('totalRevenue').textContent = '0 VNĐ';
                    document.getElementById('averageRevenue').textContent = '0 VNĐ';
                    
                    // Create empty chart
                    if (revenueChart) {
                        revenueChart.destroy();
                    }
                    
                    revenueChart = new Chart(ctx, {
                        type: 'bar',
                        data: {
                            labels: ['Không có dữ liệu'],
                            datasets: [{
                                label: 'Doanh thu',
                                data: [0],
                                backgroundColor: 'rgba(59, 130, 246, 0.5)',
                                borderColor: 'rgb(59, 130, 246)',
                                borderWidth: 1
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    ticks: {
                                        callback: function(value) {
                                            return formatCurrency(value);
                                        }
                                    }
                                }
                            }
                        }
                    });
                    
                    return;
                }
                
                // Calculate total and average
                const total = data.data.reduce((sum, value) => sum + value, 0);
                const average = total / data.data.length;
                
                document.getElementById('totalRevenue').textContent = formatCurrency(total);
                document.getElementById('averageRevenue').textContent = formatCurrency(average);
                
                // Create or update chart
                if (revenueChart) {
                    revenueChart.destroy();
                }
                
                revenueChart = new Chart(ctx, {
                    type: 'bar',
                    data: {
                        labels: data.labels,
                        datasets: [{
                            label: 'Doanh thu',
                            data: data.data,
                            backgroundColor: 'rgba(59, 130, 246, 0.5)',
                            borderColor: 'rgb(59, 130, 246)',
                            borderWidth: 1
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        return 'Doanh thu: ' + formatCurrency(context.raw);
                                    }
                                }
                            }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                max: 2000000,
                                ticks: {
                                    callback: function(value) {
                                        return formatCurrency(value);
                                    }
                                }
                            }
                        }
                    }
                });
            })
            .catch(error => {
                console.error('Error:', error);
                showAlert('Đã xảy ra lỗi khi tải dữ liệu. Vui lòng thử lại sau.');
            });
        }
        
        // Load chart on page load
        loadChartData();
        
        // Form submit event
        document.getElementById('revenueFilterForm').addEventListener('submit', function(e) {
            e.preventDefault();
            loadChartData();
        });
        
        // Download as PNG
        document.getElementById('downloadImage').addEventListener('click', function() {
            if (!revenueChart) return;
            
            const link = document.createElement('a');
            link.download = 'bieu-do-doanh-thu.png';
            link.href = revenueChart.toBase64Image();
            link.click();
        });
        
        // Download as PDF
        document.getElementById('downloadPDF').addEventListener('click', function() {
            if (!revenueChart) return;
            
            const { jsPDF } = window.jspdf;
            // Tạo PDF với hỗ trợ font tiếng Việt
            const pdf = new jsPDF('landscape', 'mm', 'a4');
            
            // Thêm font cho tiếng Việt
            pdf.addFont('helvetica', 'normal');
            
            const canvas = document.getElementById('revenueChart');
            const canvasImage = canvas.toDataURL('image/jpeg', 1.0);
            
            const startDate = document.getElementById('start_date').value;
            const endDate = document.getElementById('end_date').value;
            const title = document.getElementById('chart-title').textContent;
            
            // Sử dụng các tiêu đề tiếng Anh thay thế để tránh lỗi font
            pdf.setFontSize(18);
            pdf.text('Toàn Thắng', 14, 22);
            
            pdf.setFontSize(14);
            // Chuyển đổi tiêu đề sang không dấu
            const titleNoDiacritics = title.replace(/Biểu đồ doanh thu/g, 'Bieu do doanh thu')
                                          .replace(/theo ngày/g, 'theo ngay')
                                          .replace(/theo tuần/g, 'theo tuan')
                                          .replace(/theo tháng/g, 'theo thang')
                                          .replace(/theo năm/g, 'theo nam');
            pdf.text(titleNoDiacritics, 14, 30);
            
            pdf.setFontSize(12);
            pdf.text(`Tu ngay: ${startDate} - Den ngay: ${endDate}`, 14, 38);
            
            const total = document.getElementById('totalRevenue').textContent;
            const average = document.getElementById('averageRevenue').textContent;
            
            pdf.text(`Tong doanh thu: ${total}`, 14, 46);
            pdf.text(`Doanh thu trung binh: ${average}`, 14, 54);
            
            pdf.addImage(canvasImage, 'JPEG', 14, 60, 270, 135);
            
            pdf.setFontSize(10);
            const today = new Date();
            const dateString = `${today.getDate()}/${today.getMonth() + 1}/${today.getFullYear()}`;
            pdf.text(`Ngay xuat bao cao: ${dateString}`, 14, 200);
            
            pdf.save('bao-cao-doanh-thu.pdf');
        });
    });
</script>
@endsection
