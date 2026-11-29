# Facebook - Flutter Newsfeed

## Laboratory Discussion

### Managing posts and notifications efficiently

I store the newsfeed posts and notifications as lists of data and build their interface from those lists. The newsfeed uses a `ListView` builder to create a reusable `NewsfeedCard` for each post. Each post keeps its own author, date, text, reactions, and image settings, so I can add or edit a post by changing its data instead of duplicating the card layout.

Notifications follow the same approach: a list of notification entries is displayed using the reusable `NotificationWidget`. Each entry supplies the person's name, profile image, related post, and activity description, such as liking, commenting on, or sharing a post. The notification title uses the list's length to show the current total, keeping the displayed count in sync with the entries.

### Enhancements, challenges, and solutions

I enhanced the feed with individual post images, image placeholders where needed, profile pictures, like/comment/share actions, and a comment field. I also updated the app name to Facebook and made the comment field use the current user's profile picture rather than the post author's picture.

One challenge was supporting posts that have different image states. Showing an empty image area for every post would make posts without pictures look incorrect. I addressed this by making the image URL optional and using a separate placeholder setting; a post can show its chosen image, show a placeholder, or omit the image area entirely.

Another challenge was keeping repeated cards consistent while allowing different post and notification content. Reusable widgets and data-driven lists let each entry have distinct content without repeating layout code. I also varied notification activity descriptions and display the count from the notification list, so the activity labels and total are easier to maintain accurately.

### Run the application

```bash
flutter pub get
flutter run
```
