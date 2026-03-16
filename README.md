Instagram Clone Challenge Submission

Hey! Thanks for taking the time to review my code. This is my submission for the Instagram Feed Flutter challenge. I tried to focus heavily on visuals looks like mirror copy and getting the interactions to feel just right.

## What's included

- Pixel-Perfect UI: I spent a lot of time matching the padding, typography, and the overall look of the real Instagram feed, including the horizontal Stories tray at the top.
- Pinch-to-Zoom: You can pinch any image in the feed to zoom in seamlessly. It scales out over the UI using a custom overlay and smoothly snaps back to its original position when you let go.
- Media Carousels: Posts with multiple images have smooth horizontal scrolling alongside the classic IG dot indicators that sync perfectly.
- Infinite Scrolling: As you scroll down, when you get about 2 posts away from the bottom, it automatically fetches the next "page" of posts.
- Shimmer Loading States: I added a simulated 1.5-second network delay to the mock data service. When you start the app, or pull to refresh, you'll see the skeleton loading cards before the content pops in.
- Local State Toggles: The Like (heart) and Save (bookmark) buttons toggle state instantly without causing jittery or full-page rebuilds.
- Edge Cases: Unimplemented buttons (Share, Comment) pop up a clean custom Snackbar, and broken network images gracefully fall back to an error icon.

## Architecture & State Management

I decided to go with Riverpod (flutter_riverpod v3) for state management. 

Why Riverpod? 
I chose it because it provides a really clean separation of concerns and type-safety without the massive boilerplate that something like Bloc requires for a single-page feature mapping. 

The feed state is driven by a single Riverpod NotifierProvider. This makes it incredibly easy to handle pagination on the fly and manage local interactions. When you like a post, it simply updates that specific post instance within the list state, causing only the necessary widgets to reactively rebuild.

My folder structure is broken into clear layers:
- models/ - pure immutable data classes
- services/ - where the mock data generation and latency simulation happen
- repositories/ - abstracts the data fetching layer
- providers/ - Riverpod Notifiers that hold and mutate state
- views/ and widgets/ - the presentation layer, broken down into granular, reusable pieces like PostHeader, PostMediaCarousel, PostFooter, etc.

I also used cached_network_image to handle image disk/memory caching gracefully, which keeps the scrolling buttery smooth.

## How to run it

Assuming you have the Flutter SDK set up:

1. Clone or download this repository.
2. Open a terminal in the project root.
3. Run flutter pub get to snag the dependencies.
4. Run flutter run on your simulator or a physical device.

(Note: The app fetches high-quality placeholders from Unsplash, so an active internet connection is required).

Looking forward to diving into the code with you during the interview! Let me know if you have any issues running it.
