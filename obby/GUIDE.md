# Build Your First Obby — Step-by-Step Guide

This guide walks you through building a simple obstacle course ("obby") in
Roblox Studio using the two scripts in this folder. Total time: about an hour
for your first pass. No prior experience needed.

**What you'll end up with:** a multi-stage obstacle course with kill bricks,
checkpoints that save your progress, collectible coins, a win pad at the end,
and a leaderboard showing everyone's Stage and Coins.

---

## Part 1: Set up the place

1. Open **Roblox Studio** and create a new place from the **Baseplate** template.
2. In the **Explorer** panel (View tab → Explorer if it's hidden), right-click
   **Workspace** → **Insert Object** → **Folder**. Do this three times and name
   the folders exactly:
   - `KillBricks`
   - `Checkpoints`
   - `Coins`

   The names matter — the script finds parts by these folder names.

## Part 2: Build the course

Use the **Part** button (Home tab) to create blocks, then move/scale/rotate
them into a course. A good first layout:

1. A **starting platform** near the spawn.
2. A series of **jumps** — platforms with gaps between them. Start easy
   (small gaps) and get harder. Roblox characters can jump about 7 studs
   forward and 7 studs up.
3. Group the course into 3–4 "stages" with a bigger platform between each
   stage where the checkpoint will go.

**IMPORTANT:** Select every part you build and check **Anchored** in the
Properties panel (or press the Anchor button in the Home tab). Unanchored
parts fall when the game starts.

Tips:
- Hold **Ctrl+D** (Cmd+D on Mac) to duplicate a selected part — much faster
  than making each one from scratch.
- Use the **Color** and **Material** buttons to make different part types
  visually distinct (players learn "red = danger" fast).

## Part 3: Add the danger, checkpoints, and coins

1. **Kill bricks**: make some parts red (Neon material looks great), place
   them as obstacles, and drag them into the `KillBricks` folder in the
   Explorer. Touching one resets the player.
2. **Checkpoints**: make a flat pad at the start of each stage, drag each one
   into the `Checkpoints` folder, and rename them `1`, `2`, `3`, ... in course
   order. (Part `1` should be at the very start — players respawn there
   first.) Touching a checkpoint saves progress; dying sends you back to your
   latest one.
3. **Coins**: make small yellow parts (try the cylinder shape, rotated
   upright), scatter them around the course — especially in risky spots — and
   drag them into the `Coins` folder. Touching one collects it.

## Part 4: Add the scripts

1. In the Explorer, right-click **ServerScriptService** → **Insert Object** →
   **Script**. Delete the default line and paste in the entire contents of
   [`ObbyManager.server.lua`](./ObbyManager.server.lua). Rename the script
   `ObbyManager`.
2. Build one final platform at the end of the course with a big flashy part
   on it — the win pad. Right-click that part → **Insert Object** → **Script**,
   and paste in the contents of [`WinPad.server.lua`](./WinPad.server.lua).

## Part 5: Test it

Press **Play** (F5). Check that:

- [ ] Your leaderboard appears in the top-right with Stage and Coins.
- [ ] Touching a red brick kills you.
- [ ] After touching checkpoint `2`, dying respawns you at checkpoint `2`
      (not the start).
- [ ] Coins disappear when touched and your Coins count goes up.
- [ ] The win pad flashes green and gives you +25 coins.

Press **Stop** (Shift+F5) to exit. To test multiplayer, use the **Test** tab →
**Clients and Servers** → start with 2 players.

**Gotcha to know:** the scripts wire up parts when the game starts, so if you
add new kill bricks or coins, they only work after you stop and press Play
again — which happens automatically each test, so you usually won't notice.

## Part 6: Publish

**File → Publish to Roblox**, give it a name and description, and it's live!
Find it under **Create** on the Roblox website, set it to Public, and send the
link to a friend.

---

## Where to go next

Rough order of good next features, each one a small learning step:

1. **Harder obstacles** — spinning beams, disappearing platforms, conveyor
   parts (look up `TweenService` for moving parts).
2. **Save progress between sessions** — right now Stage resets when a player
   leaves. Look up **DataStoreService** in the
   [Roblox docs](https://create.roblox.com/docs/cloud-services/data-stores).
3. **A shop** — spend coins on trails or speed boosts (this teaches UI and
   RemoteEvents, the two biggest concepts after the basics).
4. **Sounds and effects** — a coin "ding", background music, particle effects
   on the win pad.

If you get stuck, the [Roblox Creator Docs](https://create.roblox.com/docs)
and the [DevForum](https://devforum.roblox.com) cover nearly everything.
