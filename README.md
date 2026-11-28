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