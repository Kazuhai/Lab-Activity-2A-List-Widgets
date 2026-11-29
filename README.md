# Facebook - Flutter Newsfeed

## Laboratory Discussion

### Managing posts and notifications

To keep the newsfeed easy to manage, I put the post details in a list and used `ListView.builder` to display them. Each item uses the same reusable `NewsfeedCard`, so I can add or update a post by changing its information instead of rebuilding the layout each time.

I used the same idea for notifications. Their details are stored in a list and displayed with the reusable `NotificationWidget`. This keeps the notifications consistent, and the total shown in the title updates based on how many items are in the list.

### Enhancements, challenges, and solutions

I added profile photos, post images, like/comment/share actions, and a comment field to make the feed feel more complete. I also made the comment field show the current user's profile photo.

One challenge was handling posts that do not all have the same kind of image. Some posts have a photo, some need a placeholder, and others should not have an image area at all. I handled this by making the image optional and letting each post specify whether it should show an image or a placeholder.

Another challenge was keeping the post cards and notifications consistent while still showing different information in each one. Reusable widgets helped me keep the layouts the same, while the lists provide the individual names, text, images, and activity details. Using the notification list length for the total also means I do not have to update the count separately when the list changes.

## Running the application

```bash
flutter pub get
flutter run
```
