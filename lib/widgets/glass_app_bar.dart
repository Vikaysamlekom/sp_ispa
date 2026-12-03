import 'package:flutter/material.dart';
import 'package:sp_ispa/core/theme.dart';

/// App bar kaca dengan tombol kembali opsional.
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({
    super.key,
    this.title,
    this.showBack = false,
    this.actions,
  });

  final String? title;
  final bool showBack;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title == null ? null : Text(title!, style: AppText.title),
      centerTitle: false,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading: showBack
          ? Semantics(
              button: true,
              label: 'Kembali',
              child: Tooltip(
                message: 'Kembali',
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.ink),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
            )
          : null,
      actions: actions,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          color: AppColors.glass,
          border: Border(
            bottom: BorderSide(color: AppColors.glassBorder, width: 1),
          ),
        ),
      ),
    );
  }
}
