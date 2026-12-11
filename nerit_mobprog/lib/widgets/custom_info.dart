import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nerit_mobprog/widgets/custom_text.dart';

import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.profileImage,
    this.profileImageUrl,
    this.imageUrl,
    this.icon,
    this.postPrefix = 'Posted: ',
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String? profileImage;
  final String? profileImageUrl;
  final String? imageUrl;
  final Icon? icon;
  final String postPrefix;
  final String date;
  final int numOfLikes;
  final bool atProfile;

  ImageProvider<Object>? _imageProvider() {
    final path = profileImageUrl ?? profileImage;
    if (path == null || path.isEmpty) return null;

    final uri = Uri.tryParse(path);
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = _imageProvider();

    return Material(
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: InkWell(
          onTap: atProfile
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => DetailScreen(
                        userName: name,
                        postContent: post,
                        date: date,
                        numOfLikes: numOfLikes,
                        imageUrl: imageUrl ?? '',
                        profileImageUrl: profileImageUrl ?? profileImage ?? '',
                      ),
                    ),
                  );
                },
          child: Row(
            children: [
              CircleAvatar(
                radius: ScreenUtil().setSp(25),
                backgroundColor: imageProvider == null
                    ? Colors.grey[300]
                    : null,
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
                    if (date.isNotEmpty) ...[
                      SizedBox(height: ScreenUtil().setHeight(5)),
                      CustomText(
                        text: date,
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: ScreenUtil().setWidth(8)),
              const Icon(Icons.more_horiz),
            ],
          ),
        ),
      ),
    );
  }
}
