import 'package:flutter/material.dart';

class CustomTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight!;
    final double trackLeft = offset.dx;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}

Widget buildProgressSlider(
    BuildContext context,
    double progress,
    Color color,
    ValueChanged<double> onChanged,
    ) {
  return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 10,
        tickMarkShape: SliderTickMarkShape.noTickMark,
        trackShape: CustomTrackShape(),
        activeTrackColor: color,
        thumbColor: color,
      ),
      child: Row(
        children: [
          Expanded(
            child: Slider(
              value: progress,
              min: 0,
              max: 100,
              divisions: 10,
              onChanged: onChanged,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              '${progress.round()}%',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      )
  );
}