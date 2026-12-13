<img width="1280" height="300" alt="banner bg pattern" src="https://github.com/user-attachments/assets/e7e24e10-c08c-44a5-aed2-35707f8a1a3b" />

<h1 align="center">GMRoomLoader v3.2.0 </h1>
<p align="center">
  Runtime room loading for <a href="https://releases.gamemaker.io/release-notes/2026/1"> GameMaker LTS 2026.1</a>
</p>

<br/>

GMRoomLoader is an [award-winning](#gamemaker-awards), [Free and Open Source](https://en.wikipedia.org/wiki/Free_and_open-source_software) GameMaker library that turns rooms into reusable building blocks by loading their contents into the current room at runtime.

Design levels across multiple rooms and combine them seamlessly during gameplay. Build procedural dungeons, chunked open worlds, endless runners, and more.

```js
// Load a room at the mouse position
RoomLoader.Load(rmLevel, mouse_x, mouse_y);

// Load a random dungeon chunk, centered and mirrored at random. Store the payload to clean up later
var _chunk = script_execute_ext(choose, tag_get_asset_ids("DungeonChunk", asset_room));
payload = RoomLoader.MiddleCenter().Mirror(choose(true, false)).Load(_chunk, x, y);

// Screenshot the boss room's tilemaps and sprites into a sprite for a level select menu
bossPreview = RoomLoader.Tilemaps().Sprites().ScreenshotSprite(rmBoss);
```

- ℹ️ Download the `.yymps` local package from the [latest release](https://github.com/glebtsereteli/GMRoomLoader/releases/latest/) page.
- ℹ️ Refer to the [Documentation](https://glebtsereteli.github.io/GMRoomLoader/) for installation instructions, usage examples, and full API reference.
- ℹ️ See the [Getting Started](https://glebtsereteli.github.io/GMRoomLoader/pages/home/gettingStarted/gettingStarted#getting-started) page to load your first room.

<img width="1100" height="900" alt="generation" src="https://github.com/user-attachments/assets/a60fb03b-cdd3-477c-b848-1d10bd39f7c6" />

# Use Cases

- **Procedural Generation**. Design hand-crafted room templates and assemble them at runtime to create unique levels on every run. Build modular worlds, dungeons, endless runners, or anything else that needs multiple rooms loaded into one.
- **Chunking**. Split your world into chunks and load or unload them dynamically as the player moves. Everything happens inside a single room, with no room transitions or loading screens.
- **Stamp Pools**. Design multiple layouts for enemy encounters, NPC placements, or collectible layouts. Load from the pool at random to keep repetitive areas feeling varied.
- **Screenshotting**. Capture screenshots of any room without ever visiting it, and use them for level select menus, building previews, or transition effects between rooms.

<img width="800" height="800" alt="base" src="https://github.com/user-attachments/assets/1a2f8e25-b404-492d-8729-5317d3bba75a" />

# Features
- **Flexible Loading**. Load [Full Rooms](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#load), [Instances](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadinstances) or [Tilemaps](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/loading#loadtilemap) at any position in the current room - all with optional origin, scaling, mirroring, flipping and rotation.
- **Screenshotting**. Capture room [Screenshots](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/screenshotting) from anywhere, without ever visiting target rooms - with optional part definition, scaling and filtering.
- **Full Lifecycle Control**. Manage loaded contents with [Payload](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/overview) tracking - [Fetch IDs](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/getters) and [Destroy](https://glebtsereteli.github.io/GMRoomLoader/pages/api/payload/cleanup) loaded elements.
- **Filtering Options**. Filter elements by [Asset Type](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/assetTypeFiltering) and/or layers by [Layer Name](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/layerNameFiltering).
- **Fluent [State](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/state) Builder**. Configure optional arguments before loading or screenshotting in a simple, English-like flow.
- **Easy Data Handling**. Initialize and remove data in multiple ways: [Single or Multiple](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainit), [Array](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitarray), [Prefix](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitprefix), [Tag](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainittag), or [All](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#datainitall). Retrieve core room info with [Getters](https://glebtsereteli.github.io/GMRoomLoader/pages/api/roomLoader/data#status-getters).
- **Quick Debug Loading**. Load any room in the project at the mouse position with fully configurable parameters via the [Debug View](https://glebtsereteli.github.io/GMRoomLoader/pages/api/debugView/debugView) interface. Perfect for quick testing - no code required!

<table align="center"><tr>
<td><img src="https://github.com/user-attachments/assets/94fd173a-dc61-482d-bf14-3e7382e64fc5" height="300"></td>
<td><img src="https://github.com/user-attachments/assets/6b422a9f-2e01-42b3-9c81-aaaae227d93f" height="300"></td>
</tr></table>

# GameMaker Awards!

GMRoomLoader [won in the Best Tool category](https://gamemaker.io/en/blog/gamemaker-awards-2025) at the GameMaker Awards after being nominated two years in a row in both [2024](https://gamemaker.io/en/blog/gamemaker-awards-2024-winners) and [2025](https://gamemaker.io/en/blog/gamemaker-awards-2025)!
<table align="center"><tr>
<td><a href="https://github.com/user-attachments/assets/9b2dee65-a891-4d88-8025-3dffb4549213"><img src="https://github.com/user-attachments/assets/9b2dee65-a891-4d88-8025-3dffb4549213" height="300"></a></td>
<td><a href="https://github.com/user-attachments/assets/751e1808-4738-4233-86ba-8d9a373ab2a8"><img src="https://github.com/user-attachments/assets/751e1808-4738-4233-86ba-8d9a373ab2a8" height="300"></a></td>
<td><a href="https://github.com/user-attachments/assets/faea3207-85af-419b-b0fa-03e8f833dd57"><img src="https://github.com/user-attachments/assets/faea3207-85af-419b-b0fa-03e8f833dd57" height="300"></a></td>
</tr></table>

# Tutorials
- [Procedural Level Generation in GameMaker](https://www.youtube.com/watch?v=gUlcha0e7Hg) by [PixelatedPope](https://www.youtube.com/@PixelatedPope/), on the official [GameMaker](https://www.youtube.com/@GameMakerOfficial) YouTube channel. Jon builds a Spelunky-style procedural dungeon, carving a path of hand-crafted rooms loaded at runtime with GMRoomLoader.
- [GMRoomLoader: Simultaneous Room Loading in GameMaker](https://www.youtube.com/watch?v=mZegvOC47dw) by [DragoniteSpam](https://dragonite.itch.io/). Michael introduces GMRoomLoader basics and goes over a few interesting edge cases.

# Games Using GMRoomLoader
- [Juju Adams](https://www.jujuadams.com/)' undisclosed [commercial games](https://www.reddit.com/r/gamemaker/comments/1nn84b9/comment/nfjy5v4/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button).
- [Golem Gourmet](https://store.steampowered.com/app/4209800/Golem_Gourmet/) by [Joe Baxter-Webb](https://bsky.app/profile/indiegameclinic.bsky.social) (AKA [Indie Game Clinic](https://indiegameclinic.com/) & [KRANKENHAUS](https://krankenhaus-uk.itch.io/)).
- [Horizonite](https://store.steampowered.com/app/2151140/Horizonite/) by [Phablix](https://linktr.ee/phablix).
- [Flashes of Chaos](https://store.steampowered.com/app/3399100/Flashes_of_Chaos/) by [Brainburn Studio](https://x.com/BrainburnStudio).
- [Dungeon Misfits](https://store.steampowered.com/app/2320070/Dungeon_Misfits/) by [Devin](https://x.com/DevinBreakfast).
- [Desukupet](https://www.twitch.tv/grogdev) by [GrogDev](https://grog.dev/) and [PixelatedPope](https://www.pixelatedpope.com/).
- [Canon](https://canonrpg.tumblr.com/) by [sonyPlaytation](https://sonyplaytation.neocities.org/).
- [Goober Launch](https://x.com/GamedevGeoff/status/1867928068767261170) by [Geoff Moore](https://geoffmoore.co.uk/).
- [BloodVeil](https://www.youtube.com/watch?v=VHemNttUmyk) by [Christian de Mander](https://www.youtube.com/@christiandemander4256).
- [Back To Basics](https://taselist.itch.io/back-to-basics) by [Taselist](https://taselist.itch.io/).
- Project Reality: Shattered by BrewerTheGreater.

And more to come! If you've built something with GMRoomLoader and would like it listed here, feel free to share it with me! 🙂

# Credits
- Created and maintained by [Gleb Tsereteli](https://twitter.com/glebtsereteli).
- Logo by [neerikiffu](https://bsky.app/profile/neerikiffu.bsky.social).
- Additional art and demo rooms designed by my wife [Kate](https://www.linkedin.com/in/kate-ivanova22/) ❣️
- Originally motivated by and made for [TabularElf](https://tabelf.link/)'s [Cookbook Jam #1](https://itch.io/jam/cookbook-jam-1).
- Thank you to [YellowAfterlife](https://yal.cc/) for inspiring this library with his OG [GMRoomPack](https://yellowafterlife.itch.io/gmroompack), various help and ideas.
- Thank you to [Topher Anselmo](https://topheranselmo.com/) for inspiration and help with [VitePress](https://vitepress.dev/)-based documentation.
- Demo art by [Kenney](https://kenney.nl) the ✨*Asset Jesus*✨.
