import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            image: const DecorationImage(
                              image: AssetImage('assets/images/coverphoto.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -50,
                          left: ScreenUtil().setWidth(20),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const CircleAvatar(
                                radius: 50,
                                backgroundImage: AssetImage(
                                  'assets/images/ashley.jpg',
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.grey[300],
                                  child: const Icon(
                                    Icons.camera_alt,
                                    size: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: ScreenUtil().setHeight(55)),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Ashley Nicole Nerit',
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenUtil().setSp(20),
                            color: Colors.black,
                          ),

                          SizedBox(height: ScreenUtil().setHeight(5)),

                          Row(
                            children: [
                              CustomText(
                                text: '879',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(10)),
                              CustomText(
                                text: 'followers',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(5)),
                              Icon(
                                Icons.circle,
                                size: ScreenUtil().setSp(5),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(5)),
                              CustomText(
                                text: '800',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(10)),
                              CustomText(
                                text: 'following',
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                                fontWeight: FontWeight.w500,
                              ),
                            ],
                          ),

                          SizedBox(height: ScreenUtil().setHeight(10)),

                          Row(
                            children: [
                              CustomButton(
                                buttonName: 'Follow',
                                onPressed: () {},
                              ),
                              SizedBox(width: ScreenUtil().setWidth(10)),
                              CustomButton(
                                buttonName: 'Message',
                                onPressed: () {},
                                buttonType: 'outlined',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: ScreenUtil().setHeight(10)),
                  ],
                ),
              ),
            ),

            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                TabBar(
                  indicatorColor: WD_DARK_PRIMARY,
                  tabs: [
                    Tab(
                      child: CustomText(
                        text: 'Posts',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomText(
                        text: 'About',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                    Tab(
                      child: CustomText(
                        text: 'Photos',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },

        body: Container(
          color: Colors.white,
          child: TabBarView(children: [_posts(), _about(), _photos()]),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      children: [
        PostCard(
          userName: 'Ashley Nicole Nerit',
          postContent: 'Hi, guys like4like mga ropa ko jan ',
          numOfLikes: 10,
          date: 'November 19',
          profileImageUrl: 'assets/images/ashley.jpg',
        ),
        PostCard(
          userName: 'Ashley Nicole Nerit',
          postContent: 'Mga nak tayo kau jan,, hahahah',
          numOfLikes: 269,
          date: 'December 2',
          imageUrl: 'assets/images/post1.jpg',
          profileImageUrl: 'assets/images/ashley.jpg',
        ),
        PostCard(
          userName: 'Ashley Nicole Nerit',
          postContent: 'Happee b kau sa nu disneyland??',
          numOfLikes: 741,
          date: 'December 4',
          imageUrl: 'assets/images/post2.jpg',
          profileImageUrl: 'assets/images/ashley.jpg',
        ),
        PostCard(
          userName: 'Ashley Nicole Nerit',
          postContent: 'Happy birthday macouiezi!!!',
          numOfLikes: 340,
          date: 'December 6',
          imageUrl: 'assets/images/post3.jpg',
          profileImageUrl: 'assets/images/ashley.jpg',
        ),
        PostCard(
          userName: 'Ashley Nicole Nerit',
          postContent: 'Manliligaw n rw sia :D kay gehlee',
          numOfLikes: 523,
          date: 'December 7',
          imageUrl: 'assets/images/post4.jpg',
          profileImageUrl: 'assets/images/ashley.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Taste of Hans',
          description: 'Cafe Manager',
          profileImage: 'assets/images/worklogo.png',
          postPrefix: '',
          atProfile: true,
        ),
        CustomInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          profileImage: 'assets/images/nulogo.png',
          postPrefix: '',
          atProfile: true,
        ),
        CustomInformation(
          name: 'Widowed',
          post: 'Nueva Ecija',
          description: 'since 2026',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
          postPrefix: '',
          atProfile: true,
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo1.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/post1.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo5.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo2.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo6.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo4.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/post2.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/photo3.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/post3.jpg', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: WD_LIGHT_PRIMARY,
          child: Image.asset('assets/images/post4.jpg', fit: BoxFit.cover),
        ),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}
