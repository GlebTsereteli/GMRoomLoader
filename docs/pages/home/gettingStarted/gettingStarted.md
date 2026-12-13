# Getting Started

## Welcome!

This page walks you through installing and setting up GMRoomLoader in your GameMaker project for the first time.

We'll begin by importing the `.yymps` package. Then in the [First Setup](#first-setup) section, we'll go through core library operations with [Initialization](#_1-initialize), [Loading](#_2-load), and [Cleanup](#_3-clean-up). By the end, you'll have a simple working example that lets you load and unload rooms in real time.

Let's get started!

:::tip ℹ️ SEE IT IN ACTION
For a hands-on look at GMRoomLoader in a real game scenario, check out [Pixelated Pope](https://www.youtube.com/c/PixelatedPope)'s procedural Spelunky dungeon tutorial on the official GameMaker YouTube channel.

<div style="position:relative;width:100%;padding-top:56.25%;">
  <iframe src="https://www.youtube.com/embed/gUlcha0e7Hg" style="position:absolute;top:0;left:0;width:100%;height:100%;" title="YouTube video player" frameborder="0" allow="accelerated-encoding; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
</div>
:::

## Requirements

* GameMaker version [LTS 2026.1](https://releases.gamemaker.io/release-notes/2026/1).
* Basic familiarity with GameMaker and GML, including:
    * Asset types (rooms, objects, scripts, sprites, tilemaps, etc).
    * Working with objects and events.
    * Structs, functions/methods and macros.

## Installation
1. Download the `.yymps` local package from the latest [Release](https://github.com/glebtsereteli/GMRoomLoader/releases/latest).
2. Import the package into your project.
    * Navigate to __Tools__ in the top toolbar and click __Import Local Package__, or just drag and drop the file into GameMaker.
    ![](import01.png)
    * Locate and select the downloaded `.yymps` local package in Explorer/Finder.
    * Click __Add All__.
    ![](import02.png)
    * Click __Import__.
    ![](import03.png)
        > The whole library lives inside the `GMRoomLoader` folder, and the only file under `Included Files` is the [MIT license](/pages/help/faq/#how-is-gmroomloader-licensed-can-i-use-it-in-commercial-projects).
3. You're good to go! Next, check out the [First Setup](#first-setup) section below to load your first room.

:::tip UPDATING
If you already have GMRoomLoader installed and want to update to the latest version, check the [Updating](/pages/help/faq/#updating) FAQ entry for instructions.
:::
## First Setup
While GMRoomLoader offers many tools for handling room data, loading rooms and working with created elements, the following :Initialization:, :Loading: and :Cleanup: methods are all you need to get things working and load your first room!

We'll go over each step first and then bring them all together in a simple, complete example.

---
### 1. Initialize
[Initialize](/pages/api/roomLoader/data/#initialization) the data for the room you want to load.
```js
RoomLoader.DataInit(rmExample);
```
It's best to do this at the very start of your game in some "initialization" or "master" manager object. For this simple example, feel free to do it in the Create event of the object you'd like to handle your room loading.

::: tip ℹ️ THIS IS OPTIONAL
Data initialization is optional and happens automatically when needed. Skipping explicit initialization is perfectly fine for many simple use cases where performance isn't a concern.

**However**, when it comes to larger rooms or dealing with many rooms at the same time, **it is still recommended to initialize data beforehand**. See the :Initialization: page to learn about best performance practices.
:::

---
### 2. Load
[Load](/pages/api/roomLoader/loading/#load) the room at the mouse position and store the returned :Payload: instance in a variable to clean up later.
```js
payload = RoomLoader.Load(rmExample, mouse_x, mouse_y);
```
This can be called right after initialization in the Create event, or on a key press to see the room load in real time.

---
### 3. Clean Up
[Clean Up](/pages/api/payload/cleanup) the loaded room when needed by destroying all loaded layers and elements. Often called "unloading" or "destroying" the loaded room.
```js
payload.Cleanup();
```

---
### 4. All Together
Now that we know the required steps, let's put it all together in a simple working example. We'll do this in our object responsible for loading rooms.

* First, we'll initialize the data in the Create event.
* Then in the Step event, we'll load the room centered at the mouse position when we press 1, and unload the room when we press 2.
:::code-group
```js [Create Event]
rm = rmExample; // The room we'll load
payload = undefined; // The variable to hold our Payload after loading

RoomLoader.DataInit(rm); // Initialize the data for our room [!code highlight]

Cleanup = function() { // The method we'll use to unload the loaded room
    if (payload != undefined) { // Only do this when a Payload exists
        payload.Cleanup(); // Destroy all loaded layers and their elements [!code highlight]
        delete payload; // We're done here, dereference the Payload so it can be picked up by the Garbage Collector
    }
};
```
```js [Step Event]
if (keyboard_check_pressed(ord("1"))) {
    Cleanup(); // Clean up the loaded room

    // Load the room centered at the mouse position
    payload = RoomLoader.MiddleCenter().Load(rm, mouse_x, mouse_y); // [!code highlight]
}
if (keyboard_check_pressed(ord("2"))) {
    Cleanup(); // Clean up the loaded room
}
```
:::

<div style="width: 100%; max-width: 100%;">
  <video style="width: 100%; height: auto;" controls>
    <source src="/pages/home/gettingStarted/firstSetup.mp4" type="video/mp4">
    Your browser does not support the video tag.
  </video>
</div>

> ℹ️ Download the [GMRoomLoader First Setup.yyz](https://github.com/glebtsereteli/GMRoomLoader/releases/latest/download/GMRoomLoader.v3.2.0.First.Setup.yyz) example project to see this in action.

## Something Not Working?
If you loaded a room in your own project but <u>**can't see it**</u>, or the screen <u>**turns black**</u>, check the [Troubleshooting](/pages/help/troubleshooting) page. Both issues are super common and really quick to fix.

Still stuck, or have a question Troubleshooting doesn't answer? Check the [FAQ](/pages/help/faq), then head to [Contact & Support](/pages/help/contactSupport) to ask directly or report a bug.

## What's Next?

That's it for the basic setup! To learn more, check out:
* The [Demos & Tutorials](/pages/home/demosTutorials/demosTutorials) page for video tutorials and demo projects covering the library in practice.
* The [API](/pages/api/overview) section to explore all available methods.
