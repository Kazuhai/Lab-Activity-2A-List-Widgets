# Facebook Newsfeed App

## Lab Activity 4A: Interactive Widgets

### Post detail screen and reusable widgets

The Comment action on each newsfeed post opens a detail screen with the post
image, author information, and Like, Comment, and Share actions. It reuses the
`ProfileAvatar`, `PostImage`, and `FeedActionButton` widgets used elsewhere in
the app. Like toggles the reaction, and the comment composer updates the
comment count.

The `ProfileAvatar` widget is also shared between the post and comment areas.

## Lab Activity 3: Discussion

### How I reused the widgets

I used the same `PostCard` on the Home feed and on Mitya's profile. I pass the post details to it, so both places use the same post layout and Like, Comment, and Share buttons. I also reused `ProfileAvatar` for profile pictures and `CustomInfo` to show each notification.

### Challenges I faced

One challenge was dealing with images. Some are online links, while others can be app assets, and sometimes an image link is empty or does not load. I added shared image handling and fallback icons/placeholders so the screen still looks okay when that happens. The profile cover is saved as an app asset so it loads reliably.

Another challenge was putting tabs inside a scrollable profile screen. I gave the tab content its own height so the Posts list and Photos grid can scroll without taking over the whole page.

### Enhancements I added

- Changed the profile name to Mitya and updated the follower and following counts.
- Added the cover image, About details, and six photos.
- Reused the feed post widget for Mitya's profile post.
- Kept a placeholder available if a post or notification image is missing.

## Run the app

```bash
flutter pub get
flutter run
```
