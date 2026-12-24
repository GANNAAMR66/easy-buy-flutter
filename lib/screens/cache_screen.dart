import 'package:flutter/material.dart';
import '../theme/kova_colors.dart';

class CacheScreen extends StatefulWidget {
  const CacheScreen({super.key});

  @override
  State<CacheScreen> createState() => _CacheScreenState();
}

class _CacheScreenState extends State<CacheScreen> {
  double _imageCacheMb = 18.4;
  double _tempCacheMb = 6.2;

  double get _totalCache => _imageCacheMb + _tempCacheMb;

  void _cleanCache() {
    // مسح كاش الصور الفعلي في فلاتر
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();

    setState(() {
      _imageCacheMb = 0.0;
      _tempCacheMb = 0.0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cache cleaned successfully! (0.0 MB)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cache & Storage')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.cleaning_services_outlined, size: 64, color: KovaColors.primary),
            const SizedBox(height: 12),
            Text(
              '${_totalCache.toStringAsFixed(1)} MB',
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            const Text('Total cached data', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            ListTile(
              title: const Text('Images Cache'),
              trailing: Text('${_imageCacheMb.toStringAsFixed(1)} MB'),
            ),
            const Divider(height: 1),
            ListTile(
              title: const Text('Temporary Data'),
              trailing: Text('${_tempCacheMb.toStringAsFixed(1)} MB'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _totalCache > 0 ? _cleanCache : null,
                icon: const Icon(Icons.delete_sweep_outlined),
                label: const Text('Clean Cache'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: KovaColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
