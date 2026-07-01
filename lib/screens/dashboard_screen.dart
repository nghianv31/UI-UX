import 'package:flutter/material.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Học tập & Thống kê'),
          // PATTERN: TabBar đặt ngay dưới AppBar, hỗ trợ vuốt ngang (Swipe)
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.menu_book), text: 'Từ vựng của tôi'),
              Tab(icon: Icon(Icons.analytics), text: 'Tiến độ'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Danh sách dạng Grid/Card
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => _showDetailsBottomSheet(context, index),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                              child: Text('${index + 1}', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Chủ đề số ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const Text('24 từ vựng • IELTS', style: TextStyle(color: Colors.grey, fontSize: 12)),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Tab 2: Tiến độ trống
            const Center(child: Text('Biểu đồ tiến độ học tập (Chưa có dữ liệu)')),
          ],
        ),
      ),
    );
  }

  // PATTERN: Modal BottomSheet - Xem chi tiết không mất bối cảnh nền
  void _showDetailsBottomSheet(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.4,
          maxChildSize: 0.6,
          minChildSize: 0.3,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 24.0,
                  top: 24.0,
                  right: 24.0,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Thanh kéo nhỏ (Drag Handle) báo hiệu có thể vuốt xuống để đóng
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text('Chi tiết Chủ đề ${index + 1}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Text(
                      'Đây là phần nội dung được mở rộng thông qua BottomSheet. Người dùng có thể đọc thông tin chi tiết nhanh ở đây hoặc thực hiện các hành động phụ mà không cần phải chuyển hẳn sang một màn hình mới, giúp giữ mạch trải nghiệm cực tốt.',
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        ),
                        child: const Text('Bắt đầu học ngay'),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
