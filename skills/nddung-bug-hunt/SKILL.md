---
name: nddung-bug-hunt
description: Hunt for UI/UX bugs in an Android or Android TV app by driving several apksim instances at once, one user flow each, skipping what open pull or merge requests already fix, and reporting confirmed bugs with evidence. Use for "bug hunt", "hunt bugs", "find UI issues" or /nddung-bug-hunt, and whenever the user wants the app explored for visual, layout or rotation problems rather than one known bug fixed.
---

# Bug hunt

Find UI/UX bugs and prove them. Don't fix anything unless the user asks.

Arguments, all optional: device (`phone` | `tablet` | `tv`; default `tv` for an Android TV app, otherwise `tablet`), instances (default 2, max 4), area or flows, branch (default: the project's main development branch).

A bare number is the number of instances: `/nddung-bug-hunt 3` starts three. Without one, use 2. Don't ask about arguments; use the defaults and start.

Keep the APK copy, screenshots and notes in the session scratchpad, called `$HUNT_OUT` below.

## Project details

Take these from the project's CLAUDE.md, README or build files. Ask only for what you can't find.

- The debug APK's path and the command that builds it
- Where pull or merge requests and tickets live
- A deeplink that opens a useful screen, if the app has one
- Where feature flags are defined

## Safety

- **Terms, consent or login screen: stop and ask the user.** Accepting is their decision. Never write credentials into this skill, a report or memory.
- On a signed-in instance only browse: no like, follow, buy, comment, delete or profile edit. It is a real account.
- No tickets, pushes or pull requests unless the user asks.

## 1. Prepare

1. Save `git status --short` and the branch name; step 7 compares with them. If the branch must change, use a plain `git switch`, which carries uncommitted work along. If git refuses, stop and ask: never stash, reset or discard. Then `git pull --ff-only`.
2. Reuse the APK only if it was built from the current code. Both commits must match, and the diff must be empty:

```bash
APK=app/build/outputs/apk/debug/app-debug.apk
git rev-parse HEAD "HEAD@{$(stat -f %Sm -t '%Y-%m-%d %H:%M:%S' $APK)}"
git diff --stat HEAD -- app gradle '*.kts'
```

3. Otherwise check `pgrep -fl GradleWrapperMain`, wait if a build is running, then run the project's debug build in the background.
4. Test a development build, not production. If only production can be tested, say why.

## 2. Map what is already being fixed

List the open pull or merge requests. For each one, fetch both branches and save `git diff --name-only origin/<target>...origin/<source>`, using its own target branch. Read the full diff of those that touch the chosen device or area.

## 3. Start the instances

```bash
SIM="$(dirname "$(readlink -f "$(which apksim)")")/scripts"
python3 "$SIM/ctl.py" list
cp "$APK" "$HUNT_OUT/app.apk" && apksim --prepare "$HUNT_OUT/app.apk"
APKSIM_OWNER=hunt-A nohup apksim --window front --device tablet --control 7101 "$HUNT_OUT/app.apk" > "$HUNT_OUT/A.log" 2>&1 &
```

- `ctl.py list` shows running instances with port and owner. Others may belong to the user or another session, so leave them alone and pick unused ports and owner names. apksim processes missing from that list are idle spares it keeps ready, not windows; ignore them.
- Start the rest the same way (`hunt-B` on 7102, and so on). Each gets its own app data, which is kept between runs, so one may open already signed in. Write down your ports.
- One flow each, for example: A home and search. B detail pages and the sign-in screen. C account and settings. With fewer instances than flows, start the next flow on an instance when it finishes one.

## 4. Drive them in parallel

```bash
HUNT_OUT=<folder> <this skill's folder>/scripts/drive.sh 7101 a-home "settle 1500"
```

It sends the commands, takes a screenshot, and prints the file and the scale factor.

- Commands: `tap X Y`, `tap-text TEXT`, `swipe X1 Y1 X2 Y2 MS`, `back`, `rotate portrait|landscape`, `open URL`, `settle MS`, `wait MS`, `nodes`, `viewtree FILE`, `quit`. `shot --raw` does not work.
- `settle` reports an error on screens that never stop moving, such as a home page with a moving banner. Use `wait 3000` there.
- Look at the replies: the helper carries on after a command answers `error`.
- **Look at a screenshot before the first tap on any screen.** Coordinates are device pixels: multiply image pixels by the printed factor.
- Prefer deeplinks to tapping through screens: `open <deeplink>`.
- Run one step on every instance in the same call, and keep each call under about 60 seconds. Never use a bare `wait` in a shell that also started apksim: it waits for the app to quit. Wait for the helper's own process ids instead.

### Android TV

- Start with `--device tv`. A TV app usually has no normal launcher screen, so apksim stops with "no launcher activity". Add `--activity <applicationId>/<full class name>`, using the activity marked `LEANBACK_LAUNCHER` in the manifest.
- Use the remote, not taps: `key DPAD_UP|DPAD_DOWN|DPAD_LEFT|DPAD_RIGHT [count]`, `key DPAD_CENTER` and `back`. Look at which item has focus before pressing `DPAD_CENTER`.
- Skip the rotation checks. Check focus instead: is it always visible, does it move where you'd expect, can it get stuck, and does it return to the same item after `back`?

## 5. Check on every screen

- Portrait, landscape, and rotating mid-task: are the tab, scroll position, filter and typed text kept?
- Is content hidden behind the bottom navigation, a mini player or a floating button?
- Are empty, error and paywall states centred and not clipped?
- Is text readable over images and video? Do margins line up with nearby cards?

## 6. Confirm each candidate

1. Reproduce it a second time, or measure it with `viewtree`. For rotation bugs, compare before and after.
2. Find the cause in the code. Label it **confirmed** when the evidence and the cause agree, otherwise **likely**.
3. Drop it if an open pull or merge request covers it. Compare behaviour, not only file names. Then search open tickets for duplicates.
4. Not bugs, but apksim limits: blank WebViews, Play Services, camera, DRM playback.

## 7. Clean up

Send `quit` only to the ports you started, then check that `git status --short` and the branch match step 1. Report any difference instead of reverting it.

## Report

1. A table, most serious first: what the user sees, steps, expected result, cause with `file:line`, confirmed or likely. Mark bugs seen only behind a development-only feature flag.
2. What was skipped and because of which pull or merge request, what was not tested, and anything that went wrong.

If the user asks for an artifact: a private page in the user's language with evidence screenshots, the problem outlined, and a button per bug that copies its ticket text. Crop out account names.
