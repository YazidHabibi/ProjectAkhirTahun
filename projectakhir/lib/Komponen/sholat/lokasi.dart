import 'package:flutter/material.dart';

class SearchLocationWidget extends StatefulWidget {
  final Function(String city) onSearch;
  final TextEditingController? controller;
  final String hintText;

  const SearchLocationWidget({
    Key? key,
    required this.onSearch,
    this.controller,
    this.hintText = 'Cari kota...',
  }) : super(key: key);

  @override
  State<SearchLocationWidget> createState() => _SearchLocationWidgetState();
}

class _SearchLocationWidgetState extends State<SearchLocationWidget> {
  late TextEditingController _controller;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  void _handleSearch() {
    final city = _controller.text.trim();

    setState(() {
      _isLoading = true;
    });

    widget.onSearch(city);
  }

  void _handleClear() {
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    const primaryThemeColor = Color(0xFF005BC4);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // --- 1. FIELD PENCARIAN (Gaya Minimalis Bersih) ---
          TextField(
            controller: _controller,
            enabled: !_isLoading,
            onSubmitted: (_) => _handleSearch(),
            onChanged: (value) {
              setState(() {});
            },
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(
                color: Colors.grey.withOpacity(0.9),
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.location_on_rounded,
                color: Color.fromARGB(255, 68, 148, 239),
                size: 22,
              ),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Colors.grey,
                        size: 20,
                      ),
                      onPressed: _handleClear,
                    )
                  : null,
              filled: true,
              fillColor: const Color(
                0xFFF4F7FC,
              ), // Warna latar belakang field yang lembut
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              // Border melengkung halus tanpa garis tepi hitam/abu-abu pekat
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: primaryThemeColor,
                  width: 1.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // --- 2. TOMBOL CARI (Gaya Floating Premium) ---
          SizedBox(
            width: double.infinity,
            height: 48, // Tinggi tombol yang pas dan kokoh
            child: ElevatedButton.icon(
              onPressed: _isLoading ? null : _handleSearch,
              icon: _isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.search_rounded, size: 20),
              label: Text(
                _isLoading ? 'Mencari...' : 'Cari Kota',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF32456D),
                foregroundColor: Colors.white,
                elevation: 0,
                // Memberikan shadow halus di bawah tombol melalui parameter shadowColor bawaan
                shadowColor: primaryThemeColor.withOpacity(0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }
}
