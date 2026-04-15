import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 可复制文本组件 - 长按复制文字内容
class CopyableText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final String? copyLabel;

  const CopyableText(
    this.text, {
    Key? key,
    this.style,
    this.maxLines = 100,
    this.overflow,
    this.textAlign,
    this.copyLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(copyLabel ?? '已复制到剪贴板'),
              ],
            ),
            duration: Duration(seconds: 2),
            backgroundColor: Color(0xFF8B2252),
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
      },
      child: Text(
        text,
        style: style,
        maxLines: maxLines,
        overflow: overflow,
        textAlign: textAlign,
      ),
    );
  }
}

/// 可复制信息行组件
class CopyableInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;

  const CopyableInfoRow({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: '$label：$value'));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('已复制：$label $value'),
              ],
            ),
            duration: Duration(seconds: 2),
            backgroundColor: Color(0xFF8B2252),
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor ?? Color(0xFF8B2252)),
            SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
            ),
            Spacer(),
            Flexible(
              child: Text(
                value,
                style: TextStyle(fontSize: 14),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 可复制列表项组件
class CopyableListItem extends StatelessWidget {
  final String text;
  final Color? bulletColor;
  final TextStyle? textStyle;

  const CopyableListItem({
    Key? key,
    required this.text,
    this.bulletColor,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Flexible(child: Text('已复制', maxLines: 2, overflow: TextOverflow.ellipsis)),
              ],
            ),
            duration: Duration(seconds: 2),
            backgroundColor: Color(0xFF8B2252),
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.only(top: 4),
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: bulletColor ?? Color(0xFF8B2252),
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(text, style: textStyle ?? TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}

/// 全部复制按钮
class CopyAllButton extends StatelessWidget {
  final String title;
  final List<String> items;

  const CopyAllButton({
    Key? key,
    required this.title,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        final text = items.join('\n');
        Clipboard.setData(ClipboardData(text: text));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('已复制$title全部内容'),
              ],
            ),
            duration: Duration(seconds: 2),
            backgroundColor: Color(0xFF8B2252),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      icon: Icon(Icons.copy, size: 16),
      label: Text('复制全部', style: TextStyle(fontSize: 12)),
      style: TextButton.styleFrom(
        foregroundColor: Color(0xFF8B2252),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
    );
  }
}
