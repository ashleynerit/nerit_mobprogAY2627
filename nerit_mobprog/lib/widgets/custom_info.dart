import 'package:nerit_mobprog/widgets/custom_text.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
    this.imageUrl,
    this.icon,
    this.postPrefix = 'Posted: ',
  });

  final String name;
  final String post;
  final String description;
  final String? profileImage;
  final String? imageUrl;
  final Icon? icon;
  final String postPrefix;

  ImageProvider<Object>? _imageProvider() {
    final path = imageUrl ?? profileImage;
    if (path == null) return null;

    final uri = Uri.tryParse(path);
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = _imageProvider();

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundColor: imageProvider == null ? Colors.grey[300] : null,
            backgroundImage: imageProvider,
            child:
                icon ??
                (imageProvider == null ? const Icon(Icons.person) : null),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: '$postPrefix$post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
