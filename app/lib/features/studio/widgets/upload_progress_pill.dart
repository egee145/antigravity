import 'package:flutter/material.dart';

class UploadProgressPill extends StatefulWidget {
  final Stream<double>? progressStream;
  
  const UploadProgressPill({super.key, this.progressStream});

  @override
  State<UploadProgressPill> createState() => _UploadProgressPillState();
}

class _UploadProgressPillState extends State<UploadProgressPill> {
  double _currentProgress = 0.0;
  bool _isVisible = false;
  bool _isCompleted = false;

  @override
  void didUpdateWidget(covariant UploadProgressPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.progressStream != oldWidget.progressStream && widget.progressStream != null) {
      _startListening();
    }
  }

  void _startListening() {
    setState(() {
      _isVisible = true;
      _currentProgress = 0.0;
      _isCompleted = false;
    });

    widget.progressStream!.listen(
      (progress) {
        if (!mounted) return;
        setState(() {
          _currentProgress = progress;
        });

        if (progress >= 1.0 && !_isCompleted) {
          _isCompleted = true;
          // Hold the full bar for a moment, then fade out
          Future.delayed(const Duration(milliseconds: 1500), () {
            if (mounted) {
              setState(() { _isVisible = false; });
            }
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutExpo, // Yay tabanlı uçuş efekti
      top: _isVisible ? 16.0 : -80.0, // Gizliyken ekran dışına çıkar
      left: 24,
      right: 24,
      child: AnimatedOpacity(
        opacity: _isVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 400),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF151515).withOpacity(0.9), // Camımsı transparan siyah
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 0.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ]
          ),
          // Blur efekti eklenebilir (BackdropFilter) ancak OLED siyahında sade kalması daha şık.
          child: Row(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _isCompleted 
                    ? const Icon(Icons.check_circle, color: Colors.white, size: 20, key: ValueKey('done'))
                    : const Icon(Icons.cloud_upload_outlined, color: Colors.white70, size: 20, key: ValueKey('upload')),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Lossless Studio', 
                          style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500, letterSpacing: -0.2),
                        ),
                        Text(
                          _isCompleted ? 'Yüklendi' : '%${(_currentProgress * 100).toInt()}',
                          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Progress Bar
                    Stack(
                      children: [
                        Container(
                          height: 2, 
                          width: double.infinity, 
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(1),
                          )
                        ),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: _currentProgress),
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOutQuint, // Spring physics benzeri akıcılık
                          builder: (context, value, child) {
                            return FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: value.clamp(0.0, 1.0),
                              child: Container(
                                height: 2,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(1),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white.withOpacity(0.8), 
                                      blurRadius: 6,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
