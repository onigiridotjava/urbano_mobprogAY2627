# urbano_mobprog
# Urbano, Katelyn Laurin
# 2024-1003245
# INF241

Laboratory 0: Discussion

Laboratory 1: Discuss how you integrate the Image to the newsfeed_card.dart and make it 
dynamic whether it has image or not. 
 
First, i had to look for pictures i wanted to put. Once i had chosen i carefully renamed my file, and uploaded 
it inside assets > img  folder. Then, i used “Image.asset” to show it on the card, i also had to set the size so 
that it’s not edge to edge with the card. Lastly, inside the card it has a yes(true) boolean to show picture and 
no(false) to show a tiny empty space, so the post has no unnecessary gap. 

Laboratory 2: Laboratory Discussion: Discuss how you manage to do the posts and the notification efficiently. Also, how you’ve accomplished the enhancement states the challenges and how you address them.

On my first try I did everything manually, copy and pasting the code for post and when I came to notification I realized 20 is too much work for manual coding, then I went and put both post and notification on list and ListView, primarily I got a “Bottom overflowed by 946 pixels, but when I transferred it to list it is now scrollable. 

Laboratory 3: Discuss how you integrate the widgets to another screen. What are the challenges that you’ve encountered and how you addressed it.

I imported the reusable widgets like postcard and custominformation to other screen and called it out whenever I am coding a new post or layout. My main challenge was trying to make the logos on the about page to show up instead of the default icon. I had to add parameters with is-else fallback check so I could call from my images/avatars folder I also has to integrate it to pubsec.yaml

Laboratory 4: Discuss the difference of implementation between the namedRoutes, and Navigation using Material App. In addition, discuss the named and default constructor and how to pass values using it.

In my activity, I experienced passing values from one screen to another, particularly from the PostCard to the DetailScreen. For example, the post image and number of likes were passed to the DetailScreen through its constructor.

I also encountered some errors while implementing the enhancements. One example was the image error because the DetailScreen was treating a local asset image as a network image. I had to modify the code so it could identify whether the image was from a URL or a local asset.

Lastly, I worked on making the like button increment the number of likes when clicked. This helped me understand how values and data are used within widgets and how Flutter updates the screen when something changes.
