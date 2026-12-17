import 'package:flutter/material.dart';
import '../data/coloring_templates_data.dart';
import '../models/coloring_template.dart';
import '../models/drawn_point.dart';
import '../theme/app_theme.dart';
import '../widgets/drawing_canvas_painter.dart';
import '../widgets/template_outline_painter.dart';

class ColoringScreen extends StatefulWidget {
  const ColoringScreen({super.key});

  @override
  State<ColoringScreen> createState() => _ColoringScreenState();
}

class _ColoringScreenState extends State<ColoringScreen> {
  static const Color _canvasColor = Colors.white;

  final List<Color> _paletteColors = const [
    Color(0xFFE63946),
    Color(0xFFF77F00),
    Color(0xFFFFB703),
    Color(0xFF2A9D8F),
    Color(0xFF1D9BF0),
    Color(0xFF8338EC),
    Color(0xFFFF5D8F),
    Color(0xFF795548),
    Color(0xFF1F2937),
  ];

  final List<double> _brushSizes = const [6.0, 13.0, 22.0];

  final List<DrawnPoint?> _points = [];
  ColoringTemplateType _selectedTemplate = ColoringTemplateType.apple;
  Color _selectedColor = const Color(0xFFE63946);
  double _selectedStrokeWidth = 13.0;
  bool _isEraser = false;
  int _earnedStars = 0;
  bool _rewardedForCurrentDrawing = false;

  Color get _activeColor => _isEraser ? _canvasColor : _selectedColor;

  void _selectTemplate(ColoringTemplateType type) {
    setState(() {
      _selectedTemplate = type;
      _points.clear();
      _rewardedForCurrentDrawing = false;
    });
  }

  void _addPoint(Offset localPosition, Size canvasSize) {
    if (localPosition.dx < 0 ||
        localPosition.dy < 0 ||
        localPosition.dx > canvasSize.width ||
        localPosition.dy > canvasSize.height) {
      return;
    }

    setState(() {
      if (!_rewardedForCurrentDrawing) {
        _earnedStars += 1;
        _rewardedForCurrentDrawing = true;
      }
      _points.add(
        DrawnPoint(
          offset: localPosition,
          color: _activeColor,
          strokeWidth: _selectedStrokeWidth,
        ),
      );
    });
  }

  void _endStroke() {
    if (_points.isNotEmpty && _points.last != null) {
      setState(() {
        _points.add(null);
      });
    }
  }

  void _clearCanvas() {
    setState(() {
      _points.clear();
      _rewardedForCurrentDrawing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFFFEDD5),
          title: const Text('لوحة التلوين والرسم', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            Row(
              children: [
                const Icon(Icons.star_rounded, color: AppTheme.starGold, size: 28),
                const SizedBox(width: 4),
                Text('$_earnedStars', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              ],
            ),
            IconButton(
              tooltip: 'مسح اللوحة',
              onPressed: _clearCanvas,
              icon: const Icon(Icons.delete_outline_rounded, size: 28),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 56,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 4),
                  itemCount: coloringTemplates.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final template = coloringTemplates[index];
                    final isSelected = _selectedTemplate == template.type;
                    return GestureDetector(
                      onTap: () => _selectTemplate(template.type),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? template.chipColor : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? const Color(0xFFEA580C) : Colors.grey.shade300,
                            width: isSelected ? 2.5 : 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(template.emoji, style: const TextStyle(fontSize: 18)),
                            const SizedBox(width: 6),
                            Text(template.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 6, 14, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Text('الفرشاة:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                        const SizedBox(width: 8),
                        ...List.generate(_brushSizes.length, (index) {
                          final size = _brushSizes[index];
                          final isSelected = !_isEraser && _selectedStrokeWidth == size;
                          return Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isEraser = false;
                                  _selectedStrokeWidth = size;
                                });
                              },
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isSelected ? _selectedColor.withValues(alpha: 0.16) : Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected ? _selectedColor : Colors.grey.shade300,
                                    width: isSelected ? 3 : 1.5,
                                  ),
                                ),
                                child: Center(
                                  child: Container(
                                    width: (index + 1) * 6.0,
                                    height: (index + 1) * 6.0,
                                    decoration: BoxDecoration(
                                      color: isSelected ? _selectedColor : AppTheme.textDark,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _isEraser = !_isEraser),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: _isEraser ? const Color(0xFFFFD6E0) : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: _isEraser ? const Color(0xFFE05780) : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.auto_fix_normal_rounded, size: 20),
                            SizedBox(width: 4),
                            Text('ممحاة', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final canvasSize = Size(constraints.maxWidth, constraints.maxHeight);
                      return Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: _canvasColor,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFFEA580C), width: 2.5),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: GestureDetector(
                            onPanStart: (details) => _addPoint(details.localPosition, canvasSize),
                            onPanUpdate: (details) => _addPoint(details.localPosition, canvasSize),
                            onPanEnd: (_) => _endStroke(),
                            onPanCancel: _endStroke,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CustomPaint(
                                  size: canvasSize,
                                  painter: DrawingCanvasPainter(points: _points),
                                ),
                                IgnorePointer(
                                  child: CustomPaint(
                                    size: canvasSize,
                                    painter: TemplateOutlinePainter(templateType: _selectedTemplate),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 68,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  itemCount: _paletteColors.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final color = _paletteColors[index];
                    final isSelected = !_isEraser && _selectedColor == color;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _isEraser = false;
                          _selectedColor = color;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: isSelected ? 46 : 40,
                        height: isSelected ? 46 : 40,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? AppTheme.textDark : Colors.white,
                            width: isSelected ? 3.5 : 2,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
