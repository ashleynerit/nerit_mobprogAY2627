# Nerit, Ashley Nicole G. 
### 2024-1004350
#### INF241 

## Discussions
### Laboratory 0: 

Some of the errors I encountered and resolved:
- To see the diagnostics of the Flutter application, I used "flutter doctor -v". By this command, it will display all the information needed to see 
- Since the version is outdated and the "upgrade" command isn't working, I used the "forced upgrade" command.
- I needed to access the visual code studio in administrative mode due to security matters
- Commands when running flutter like the "r" command in which it somehow represents "save" to automatically update the layout in the emulator


Reflection:
Setting up Flutter was quite easy to follow since I already have knowledge with some softwares used like the setup for a device emulator in Android studio and the directories. I was new with the setup of enviroment variables but managed to do it eventually. I was quite challenged with the Github setup since I only used it before without the commands. But now that we've done the initial setup, it's easy to understand and do the pushing commands from terminal to the Github repository.

### Laboratory 1: 

Some of the errors I encountered and resolved:
- After reinstalling Flutter and moving the SDK from C: to D:, Gradle kept looking for the old Flutter path on C:\Users\ashley\Documents\flutter in which I mistakenly placed. to fix it, I updated the Windows Path environment variable to point to the new D: drive flutter\bin folder, ran flutter clean and flutter pub get, and updated flutter.sdk inside android/local.properties to the D: path.

- Flutter flagged version compatibility warnings because the project was using AGP 9.1.1 and Kotlin 2.4.10 instead of the newer required versions. To fix it, I updated the plugin versions in android/settings.gradle.kts (com.android.application to 9.3.1 and org.jetbrains.kotlin.android to 2.4.20) to match the reinstalled Flutter SDK.

- The build failed during compilation (Target kernel_snapshot_program failed) due to a missing comma, an unclosed TextButton.icon( parenthesis, and a stray semicolon statement (hasImage == true;) inside a widget children list. To fix it, idded the missing comma before size:, closed the TextButton.icon parentheses, and changed hasImage == true; into a proper if (hasImage) collection condition.

- Flutter couldn't locate assets/fonts/FrutigerLTStd-Roman.otf declared in pubspec.yaml. To fix it, I checked the pubspec.yaml file and instead of FrutigerLTStd-Roman (which is in my fonts folder), FrutigerLTStd-Bold displayed.


Reflection:
Setting up Flutter turned out to be the hardest part of the whole process—even tougher than writing the actual UI code. Reinstalling the SDK and moving it from my C: drive to D: caused a chain reaction of configuration issues, mostly because of version differences between the newly installed Flutter SDK, Gradle, and Kotlin. Even small mismatches in settings.gradle.kts or leftover cached paths from the old installation were enough to break the build before the app could even launch.

On top of the version headaches, running a virtual Android emulator put too much strain on my system and slowed everything down while compiling. Switching to an external physical Android phone made a huge difference—it lessened the load on my machine, sped up build and testing times, and let me focus on actually fixing code bugs instead of waiting on a heavy emulator to respond. Overall, troubleshooting all these setup errors taught me how important it is to keep SDK paths, Gradle dependencies, and pubspec.yaml configurations aligned before diving into development.

### Laboratory 2: 

Some of the errors I encountered and resolved:
- When I made new posts, it has a default image of which I set as and became the default photo of a post. But since I want to have different pictures every post of every user, I changed the postImage from Boolean to String so that I could set different value than just relying on its boolean state where if it's true, it will display the default photo. And by that, if I want to add a different photo every post, I will just change the postImage directory in the newsfeed_screen where the photo will be its own.
- In the notification screen, I was able to change AppBar from Wanderdust to Notifications but setting a logic in which it reads if the notificationScreen is being shown, the name changes to Notifications and the color became black. I also added a photo to each notification of who the user is and made it a ListView is it could be scrollable.

Reflection:
Today’s Flutter activity went smoothly with very few problems. I rebranded the app title from Facebook to Wanderdust and updated the color scheme to shades of purple and pink. To let each post have its own picture instead of showing one default image, I changed postImage from a Boolean to a String so I can pass different image paths directly in newsfeed_screen. On the notification screen, I added logic to switch the AppBar title to "Notifications" in black whenever notificationScreen is active, added user photos to each item, and wrapped everything in a ListView to make it scrollable. I also added another Bar Navigation Item which is the Profile icon. Overall, it was a quick and easy session.


### Laboratory 3:

Some of the errors I've encountered and fixed:
- When I was adding new posts in my profile, I encountered the RenderFlex overflow where the Column contains widgets whose combined height exceeds the available space. What i did is I made the content scrollable using SingleChildScrollView where the column is inside it and the widgets are inside the column.

- But when I tried to navigate it like scrolling, I had a hard time to scroll back because the posts are using SingleChildScrollView and the profile card is static, so it does not scroll along. To fix it, I changed it into ListView to see if it will work.

- BUTTT IT STILL DON'T SO I ASKED FOR HELP TO CHATGPT AND IT HELPED ME FIXED IT! I encountered a layout issue where the profile tabs disappeared while scrolling and the content caused a RenderFlex overflow. I fixed it I also used SliverPersistentHeaderDelegate to keep the tabs visible at the top while scrolling, allowing the profile header to move away without hiding the navigation tabs and SliverPersistentHeaderDelegate to keep the tabs visible at the top while scrolling, allowing the profile header to move away without hiding the navigation tabs. 

Reflection:
For today, I learned how to reuse existing Post widgets to display posts on both the main feed and the profile page, making my code more organized and efficient. I also fixed the scrolling issue in my profile by using NestedScrollView and SliverPersistentHeaderDelegate to keep the tabs visible while scrolling. This helped me better understand widget reusability and Flutter's layout and scrolling behavior.I didn't had much technical problems since I already know how to handle them on my previous activities. I only encountered more on the syntax itself.

### Laboratory 4:

For this laboratory activity, I didn't had any errors. I finished it on time and was able to do all the enhancement.

