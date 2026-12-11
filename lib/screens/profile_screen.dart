import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<String> _galleryImages = [
    'assets/fonts/icons/images/lebbb.jpg',
    'assets/fonts/icons/images/lebron.webp',
    'assets/fonts/icons/images/bronny.jpg',
    'assets/fonts/icons/images/lebron.webp',
    'assets/fonts/icons/images/bronny.jpg',
    'assets/fonts/icons/images/lebbb.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _buildProfileHeader(context)),
        ],
        body: Column(
          children: [
            const TabBar(
              labelColor: Color(0xFF6750A4),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFF6750A4),
              tabs: [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildPostsTab(),
                  _buildAboutTab(),
                  _buildPhotosTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 150.h,
          width: double.infinity,
          color: const Color(0xFF6750A4),
          child: const Icon(Icons.camera_alt, color: Colors.white, size: 35),
        ),
        Transform.translate(
          offset: Offset(0, -45.h),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/fonts/icons/images/lebbb.jpg',
                    width: 110.w,
                    height: 110.h,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 110.w,
                      height: 110.h,
                      color: Colors.grey.shade300,
                      alignment: Alignment.center,
                      child: const Icon(Icons.person, size: 60),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Kerby Penamante',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                '@kerbypenamante',
                style: TextStyle(fontSize: 13.sp, color: Colors.grey),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'IT Student | Future Multimedia Specialist\n'
                  'Creating memories and sharing experiences.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStat('10', 'Posts'),
                  SizedBox(width: 35.w),
                  _buildStat('1.2K', 'Followers'),
                  SizedBox(width: 35.w),
                  _buildStat('386', 'Following'),
                ],
              ),
              SizedBox(height: 16.h),
              CustomButton(
                buttonName: 'Edit Profile',
                width: 200.w,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Edit Profile selected')),
                  );
                },
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPostsTab() {
    return ListView(
      padding: EdgeInsets.only(top: 8.h),
      children: const [
        PostCard(
          userName: 'Kerby Penamante',
          postContent: 'Creating and sharing new memories.',
          numOfLikes: 999,
          hasImage: true,
          postImage: 'assets/fonts/icons/images/lebron.webp',
          date: 'December 1',
          profileImage: 'assets/fonts/icons/images/lebbb.jpg',
        ),
        PostCard(
          userName: 'Kerby Penamante',
          postContent: 'A great day for learning Flutter!',
          numOfLikes: 326,
          date: 'November 27',
          profileImage: 'assets/fonts/icons/images/lebbb.jpg',
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: const [
        ListTile(
          leading: Icon(Icons.school, color: Color(0xFF6750A4)),
          title: Text('Studies Information Technology'),
        ),
        ListTile(
          leading: Icon(Icons.location_on, color: Color(0xFF6750A4)),
          title: Text('Lives in the Libatons heart'),
        ),
        ListTile(
          leading: Icon(Icons.favorite, color: Color(0xFF6750A4)),
          title: Text('In a Relationship with Jerico Libaton'),
        ),
        ListTile(
          leading: Icon(Icons.info_outline, color: Color(0xFF6750A4)),
          title: Text('About'),
          subtitle: Text(
            'I am Kerby Penamante, an IT student focused on multimedia design, Flutter development, and creating meaningful digital experiences.',
          ),
        ),
      ],
    );
  }

  Widget _buildPhotosTab() {
    return GridView.builder(
      padding: EdgeInsets.all(5.w),
      itemCount: _galleryImages.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.w,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Image.asset(
            _galleryImages[index],
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: Colors.grey.shade300,
              alignment: Alignment.center,
              child: const Icon(Icons.broken_image),
            ),
          ),
        );
      },
    );
  }

  // Statistics Widget
  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}
