# loreto_mobprogg

# Facebook Mobile App (Flutter)

## Laboratory Discussion

### How did you manage to do the posts and the notifications efficiently?
For the posts, I made one reusable `NewsfeedCard` widget that takes the name, content, date, likes, and image, so I only had to write the design once and just changed the values for each of the 10 posts. For the notifications, I made a `NotificationWidget` and used a `ListView.separated` with a list of data, so adding the 20 notifications only needed one line per item.

### Enhancement 1: Dynamic post
I added `numOfLikes`, `date`, and `hasPlaceholder` parameters to `NewsfeedCard` so every post can have its own values. The challenge was making the image optional, so I used `if` conditions to show a `Placeholder`, a real image, or nothing at all.

### Enhancement 2: Dynamic AppBar title
I made a list of titles and used the selected tab index so the AppBar changes between "Facebook", "Notifications", and "Profile". At first the title did not change when swiping the pages, so I updated the index inside `onPageChanged` using `setState`.

### Enhancement 3: More BottomNavigationBarItem
I added a Profile tab and a simple `ProfileScreen` to the `PageView`. The challenge was that the bar did not display properly with 3 items, so I set the type to `BottomNavigationBarType.fixed`.

### Enhancement 4: Change the app name
I created an `appName` constant in `constants.dart` and used it in the AppBar, the `MaterialApp` title, and the web files. This way I only needed to change the name in one place.

### Enhancement 5: Change the color palette
I changed the color values in `constants.dart` to the colors used on the Facebook website, like Facebook Blue (`#1877F2`). I kept the same constant names, so I did not need to edit the other files that use them.


## Lab Discussion 

Lab Activity 3: Discussion
How did you integrate the widgets to another screen?

I built the profile screen using the reusable widgets I already had: PostCard for the Posts tab, CustomInfo for the About tab, and the new CustomButton for the Follow and Message buttons. I also used a GridView for the Photos tab, and I renamed newsfeed_card to post_card and notification_widget to custom_info and fixed all the imports.

What are the challenges you encountered and how did you address them?

The first challenge was putting a TabBarView inside a SingleChildScrollView, which needs a fixed height, so I wrapped it in a SizedBox. The second challenge was handling both asset and network images, so I checked if the path starts with http and added a fallback to default_pic when the value is empty or fails to load.
