import 'package:flutter/material.dart';


class InteractionScreen extends StatefulWidget {
  const InteractionScreen({super.key});

  @override
  State<InteractionScreen> createState() => _InteractionScreenState();
}

class _InteractionScreenState extends State<InteractionScreen> {
  // Trạng thái hiện tại của màn hình: 'loading', 'empty', 'error', 'success'
  String _currentState = 'loading';

  @override
  void initState() {
    super.initState();
    _simulateFetchData();
  }

  void _simulateFetchData() async {
    setState(() => _currentState = 'loading');
    await Future.delayed(const Duration(seconds: 2)); // Giả lập mạng trễ
    if (mounted) {
      setState(() => _currentState = 'success');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data States UX'),
        actions: [
          // Menu nhanh giúp bạn test chuyển đổi qua lại giữa các State UI
          PopupMenuButton<String>(
            icon: const Icon(Icons.bug_report),
            tooltip: 'Giả lập các trạng thái UI',
            onSelected: (state) => setState(() => _currentState = state),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'loading', child: Text('State: Loading (Shimmer)')),
              const PopupMenuItem(value: 'empty', child: Text('State: Empty (Trống)')),
              const PopupMenuItem(value: 'error', child: Text('State: Error (Lỗi)')),
              const PopupMenuItem(value: 'success', child: Text('State: Success (Thành công)')),
            ],
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300), // Hiệu ứng chuyển cảnh mượt
        child: _buildStateWidget(),
      ),
    );
  }

  Widget _buildStateWidget() {
    switch (_currentState) {
      
      case 'loading':
        return ListView.builder(
          key: const ValueKey('loading_state'),
          padding: const EdgeInsets.all(16),
          itemCount: 5,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Row(
              children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 140, height: 16, color: Colors.grey[300]),
                      const SizedBox(height: 8),
                      Container(width: 200, height: 12, color: Colors.grey[300]),
                    ],
                  ),
                )
              ],
            ),
          ),
        );

      
      case 'empty':
        return Center(
          key: const ValueKey('empty_state'),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.folder_open_outlined, size: 80, color: Colors.grey[400]),
                const SizedBox(height: 16),
                const Text('Hộp thư trống trơn', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text(
                  'Bạn chưa có thông báo hoặc tài liệu nào ở đây cả. Hãy nhấn tạo mới để bắt đầu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => setState(() => _currentState = 'success'),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Tải lại dữ liệu'),
                ),
              ],
            ),
          ),
        );

      
      case 'error':
        return Center(
          key: const ValueKey('error_state'),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off_rounded, size: 80, color: Colors.redAccent),
                const SizedBox(height: 16),
                const Text('Mất kết nối Internet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                const SizedBox(height: 8),
                const Text(
                  'Không thể tải dữ liệu do thiết bị của bạn đang ngoại tuyến hoặc server gặp sự cố. Vui lòng kiểm tra lại mạng.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                // Nút hành động sửa lỗi bắt buộc phải có để tránh ngõ cụt UX
                OutlinedButton.icon(
                  onPressed: _simulateFetchData,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Thử lại ngay'),
                  style: OutlinedButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.primary),
                ),
              ],
            ),
          ),
        );

    
      case 'success':
      default:
        return ListView.builder(
          key: const ValueKey('success_state'),
          padding: const EdgeInsets.all(16),
          itemCount: 8,
          itemBuilder: (context, index) => Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Icon(Icons.check, color: Theme.of(context).colorScheme.primary),
              ),
              title: Text('Dữ liệu phần tử thứ ${index + 1}'),
              subtitle: const Text('Đã đồng bộ từ hệ thống RESTful API'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),
        );
    }
  }
}
