
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomOtpField extends StatefulWidget {
  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onCompleted;

  const CustomOtpField({
    super.key,
    required this.controller,
    this.length = 6,
    this.onCompleted,
  });

  @override
  State<CustomOtpField> createState() => _CustomOtpFieldState();
}

class _CustomOtpFieldState extends State<CustomOtpField> {
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    focusNode = FocusNode();
    widget.controller.addListener(_update);
  }

  void _update() {
    if (mounted) {
      setState(() {});
    }

    if (widget.controller.text.length == widget.length) {
      widget.onCompleted?.call(widget.controller.text);
    }
  }

  @override
  void didUpdateWidget(covariant CustomOtpField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_update);
      widget.controller.addListener(_update);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_update);
    focusNode.dispose();
    super.dispose();
  }

  Widget _buildDigit(int index) {
    final text = widget.controller.text;
    final hasValue = index < text.length;

    return Expanded(
      child: SizedBox(
        height: 34,
        child: Center(
          child: Text(
            hasValue ? text[index] : '',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGroup(int startIndex) {
    return Expanded(
      child: Container(
        height: 38.2,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: List.generate(3, (i) {
            return Expanded(
              child: Row(
                children: [
                  if (i > 0)
                    Container(
                      width: 1,
                      height: 34,
                      color: const Color(0xFFEAEAEA),
                    ),
                  _buildDigit(startIndex + i),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => focusNode.requestFocus(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            children: [
              _buildGroup(0),
              const SizedBox(width: 8),
              Container(
                width: 18,
                height: 2,
                color: Colors.black,
              ),
              const SizedBox(width: 8),
              _buildGroup(3),
            ],
          ),

          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: widget.controller,
                focusNode: focusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                maxLength: widget.length,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
