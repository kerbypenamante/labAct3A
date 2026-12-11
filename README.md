# flutter_application_1

Discuss how you manage to do the posts and the notification efficiently. Also, how you’ve accomplished the enhancement states the challenges and how you address them. 

In this activity, I improved my Flutter social media application by creating a notification screen using reusable widgets and dynamic lists. I added 10 posts and 20 notifications with different details and dates. I also updated the AppBar, BottomNavigationBar, application name, and color palette. One challenge was organizing and displaying multiple posts and notifications. I addressed this by separating the components into Dart files and testing the application. Overall, this activity improved my understanding of Flutter widgets, dynamic lists, and UI customization.

## Lab Activity 3A: Layout Widgets

I redesigned the profile screen using reusable layout widgets and a tabbed interface. The profile header displays my name, username, customized follower and following counts, a reusable `CustomButton`, and a profile picture with an asset fallback. I reused the former news feed card as `PostCard` for profile posts and renamed the notification widget to `CustomInfo`.

The Posts, About, and Photos sections are integrated into `ProfileScreen` through `DefaultTabController`, `TabBar`, `TabBarView`, and `NestedScrollView`. The About tab contains information about me, while the Photos tab uses `GridView.builder` to display gallery images. News feed and notification images support both asset and network sources, with empty and invalid values falling back to a visible placeholder.

The main challenge was keeping the reusable widgets consistent across multiple screens while supporting asset and network images. I addressed this by centralizing image rendering inside the cards and using `errorBuilder` fallbacks for missing or invalid images.
