# ReaCat

## Contents

- What ReaCat is
- Getting started
  - What you need
  - Trying it with sample curves
  - Where the catalogue is kept
- The window
  - The parts of the window
  - The colours at a glance
  - Searching
  - Tags
  - What the clicks do
  - Notes, keeping and cleaning up
- Sending curves
  - From ReaNvelopes
  - From the ReaAC modules
  - From ReaMaskM and ReaShapeM
  - What a tool writes into the project
  - Sending twice
  - From your project: the cat button in ReaSnap
- Taking curves
  - Latest and ReaCat...
  - MinervaCL
  - ReaMaskM and ReaShapeM
  - Original range
  - A plug-in: ReaSpace
- Used in this project
  - The red mark
  - Where it is used
  - On the item
  - Saved with the project
  - The ReaCat folder of the project
- ReaSnap
  - The Launcher
  - Capture and Restore of the curves
  - S: the shapes that the project uses
- Messages and questions
  - Messages
  - Questions
- Credits and licence

## What ReaCat is

ReaCat is a catalogue of curves. Many of the author's tools make curves: ReaNvelopes makes random shapes, polygon LFOs and drawn lines, and the modules of ReaAC make the path of an attractor, the density of a cellular automaton, a random walk and more. Other tools need a curve: MinervaCL steers its parameters with curves, and ReaMaskM and ReaShapeM take a curve as an envelope. ReaCat sits between them.

A tool that makes a curve sends it to ReaCat. A tool that needs a curve takes one from ReaCat. The two do not have to know each other, and a tool that does not exist yet can use the same catalogue.

- **Send.** In a tool that makes curves, the Output target **Send to ReaCat and the world** puts its curves in the catalogue. Nothing is written into your project.
- **Capture.** A shape that is already in your project can be filed too: the cat button in ReaSnap files a selected automation item, or a lane of MIDI CC, as a curve (section "From your project: the cat button in ReaSnap").
- **Keep.** The catalogue keeps every curve with its date, the tool it came from, tags that you can add, and a small picture of its shape.
- **Take.** A tool that needs a curve has two buttons: **Latest** takes the newest curve, and **ReaCat...** opens the catalogue as small pictures, so that you can choose.
- **Remember.** A curve that a tool took or wrote into your project is marked red in ReaCat, and ReaSnap can bring the curves of a project back on another computer.

> ReaCat only keeps copies. It does not change what a tool has already written into your project, and a curve in the catalogue never changes after it was sent.

## Getting started

### What you need

| What | Why |
|---|---|
| REAPER | ReaCat is a script that runs inside REAPER. |
| ReaImGui | The window is drawn with it. Install it with ReaPack (Extensions, ReaPack, Browse packages). |
| ReaSnap (optional) | Gives ReaCat a button in the Launcher, a numbered window title, Close All, and the capture and restore of a project's curves. ReaCat works without it. |

### Trying it with sample curves

The script **tools/seed_samples.lua** puts ten sample curves in the catalogue, all tagged **sample**: a sine, ramps, a triangle, a staircase, a gate, a swell, a bounce, a random walk and a curved S. Load and run it once from the action list. Search **tag:sample** to find them again, and delete them when you are done. Running it twice adds nothing new.

### Where the catalogue is kept

The catalogue is a folder, **Data/ReaCat** inside REAPER's resource folder (Options, Show REAPER resource path in explorer/finder). Each curve is one small text file, so the catalogue is plain, readable and easy to back up: copy the folder. A curve that you delete waits in the folder **_trash** inside it, until you empty that folder yourself. A few other files may sit in it: **_selected.txt** (the curve you clicked last in the window, for plug-ins, section "A plug-in: ReaSpace") and **_ping.txt** (a plug-in writes it when it sends a curve, so that the open window notices). They are not curves and the window ignores them.

## The window

![The ReaCat window: the search box, the Where and When buttons, the tags in two lines (amber project tags, then your own tags in green), the pictures, and a selected curve with its own tag, its note and the Send buttons.](images/window.png)

### The parts of the window

| Part | What it does |
|---|---|
| Search box | Type words to find curves. It understands AND, OR, NOT, brackets, quotes and field searches (section "Searching"). A search that cannot be read is shown in red under the box and does not filter the list. |
| Where and when | Two groups of buttons under the search box choose which curves the list shows. **All projects**, **Made here** (curves sent or filed while this project was open) or **Used here** (the curves with a red border, section "Used in this project"). **Always**, **This month** (the last 30 days), **This week** (the last 7 days) or **Today**. The date is the day the curve was last sent. |
| Sort | Newest first, oldest first, or by tool. |
| Tags | Every tag in the catalogue, with how many curves have it, in two lines that scroll sideways: turn the mouse wheel over them, and press Home to go back to the start. The tags with the name of a project come first and are amber, then the others, the most used first. A click adds the tag to the search, another click takes it out. |
| Pictures | Each curve drawn small, without a name under it: hover a picture, or select it, and the information panel says what it is. A star in the corner marks a curve that you keep. |
| Information | Hover a picture, or select it, to see the large picture, the dates, the number of points, the range of the curve, its tags and note, and where it is used. |
| Bottom line | The cleanup limit, Undo delete, messages, and the setting for item names (section "On the item"). |

### The colours at a glance

| Where | Colour | What it means |
|---|---|---|
| Border of a picture | white | the pointer is on it (this wins over the other colours while the pointer is there) |
| Border of a picture | orange | one of several curves selected with Ctrl+click |
| Border of a picture | green | the curve you are looking at: its information is in the panel below |
| Border of a picture | red | used in the open project (section "Used in this project") |
| Border of a picture | grey | none of the above |
| Corner of a picture | yellow star | kept: a cleanup never proposes it |
| Tag | amber | the name of a project (brighter when it is in the search) |
| Tag | green | one of your own tags (brighter when it is in the search) |
| Tag | blue | a tag a tool gave; lighter blue when it is in the search |
| Where and When buttons | lighter blue | the choice that is on |
| Under the large picture | green buttons | Send To Script, Send To Automation Item, Send To MIDI CC |
| Text | red | under the search box: a search that cannot be read. Next to the count: how many curves the project uses. In the information: used in this project, and a place that is gone. At the bottom: more entries than max entries |
| Text | green | at the bottom: what the last action did |
| Text | grey | facts and hints: dates, the number of points, the range |
| The cat in ReaSnap | green, for a second | a curve was filed |
| The cat in ReaSnap | red, for a second | nothing was filed; the bottom line of the Browser says why |
| File in ReaCat window (Shift-click on the cat) | green tag | chosen: the curve gets it |

### Searching

The search looks at the name, the tool, the tags and the project of every curve. A word matches part of a word, and capitals do not matter. The note is left out: a note is for reading when you have found a curve, a tag is the word to find it by. To search the notes all the same, write note: before the word.

| You write | It finds |
|---|---|
| lorenz | curves with lorenz in the name, tool, tags or project |
| lorenz smooth | both words (a space means AND) |
| lorenz OR rossler | either one. AND, OR and NOT are written in capitals. |
| NOT step  or  -step | curves without step |
| (lorenz OR rossler) AND smooth | brackets group; without brackets NOT comes first, then AND, then OR |
| "random walk" | the words together, in that order |
| tag:smooth | only the tags, and the whole tag: tag:smooth does not find a tag smoothed. Use quotes for a tag of several words: tag:"my tag" |
| source:Sieve   name:x   note:bridge | only that field (the tool, the name, the note). note: is the only way to search the notes. |
| project:song | only the project name |
| used: | curves that are used in the open project (chapter "Used in this project"). NOT used: finds the others. |

The Where and When buttons are joined to the search with AND: **Used here** with tag:filter shows the curves you marked for a filter that this project uses. **Clear** takes the search away and sets the buttons back to All projects and Always.

### Tags

Every curve gets tags when it is sent: the tool, the name of the curve, and one word for its shape: **straight**, **smooth** or **step**. A curve that a tool wrote into your project also gets **written**. A curve that was captured from your project with the cat button gets **automation-item** or **midi-cc**, and its tool (source) is Automation Item or MIDI CC.

The **project** is a tag too, shown in amber: the name of the REAPER project when the curve was sent, without .RPP, or **Unsaved Project** when the project had no file yet. It stays as it was written. It cannot be removed, and it is found by tag:"name", by project: and by a plain word.

**Your own tags.** A tag that you give a curve yourself is your own tag. It is kept apart from the tags the tools give: in the list of tags your own tags come right after the amber project tags, in green, and on a selected curve they stand first, in green too. Keep them few and meaningful, words that say what you want a curve for, such as filter or pitch bend: then a click on one of them shows exactly the curves you put aside for it.

To add one, select a curve and type in the field **add a tag** (Enter). While you type, tags that already exist and begin the same way are offered as small buttons, your own tags green. A tag added here is always your own tag. You can also give a tag while filing with the cat (section "From your project: the cat button in ReaSnap"). A click on a tag in the list of a selected curve (it carries a small x) removes it. Tags can be added or removed at any time, also long after the curve was sent. With several curves selected (section "What the clicks do") one tag goes to all of them, and the field says so.

### What the clicks do

| Click | In the ReaCat window | In a tool's picker |
|---|---|---|
| Click | Selects the curve and shows its information, with the fields to edit its tags and note. | Takes the curve. |
| Shift+click | (nothing extra) | Shows the information and the fields to edit tags and note, without taking it. |
| Ctrl+click | Adds the curve to the selection, or takes it out. Selected curves have an orange border. | (nothing extra) |
| Double-click | Sends the curve again: it becomes the newest one, so Latest takes it. The line at the bottom says so. | (nothing extra) |
| Right-click | Deletes the curve (all selected curves if it is one of them). It goes to the trash, and Undo delete at the bottom brings the last deletion back. | (nothing extra) |

The same as a double-click is the green button **Send To Script** under the large picture in the information of a selected curve. It makes the curve the newest one, so that **Latest** in ReaMaskM, ReaShapeM, MinervaCL and every other tool takes exactly that curve: you find the shape you need here, press Send To Script, and in the tool you press Latest, with no second search. The bottom line says what was sent. (A curve that you send moves to the front of the list, because the list is ordered by the day a curve was last sent.)

**Send To Automation Item.** The green button under Send To Script writes the selected curve straight into an automation item. Select one or more automation items in REAPER (click them on the timeline), select the curve in ReaCat, and press the button. The points of the automation item are replaced by the curve. It is stretched over the length of the item and scaled to the range of the envelope the item sits on, so the bottom of the curve is the lowest value of the envelope and the top is the highest. The Resolution below is used, so a curve of 259 points can go in as 26. Everything is one step in REAPER's undo list. The automation item is then marked as a place where the curve is used: the curve gets the red border (section "The red mark"), and its information has a select button for the item. If the item is pooled with copies, REAPER changes the copies as well. If no automation item is selected, the status line says so and nothing is changed.

**Send To MIDI CC.** The green button under Send To Automation Item writes the selected curve into a lane of MIDI CC. Open the MIDI item in REAPER's MIDI editor and click the lane that you want (a CC, pitch bend or channel pressure lane): ReaCat uses the lane that you clicked last, and the channel that the editor uses for new notes. Select the curve in ReaCat and press the button. The curve goes over the time selection when there is one, and over the whole item when there is none; what lies outside the item is left out. The events of that lane and channel inside that part are replaced, events of other lanes and channels are not touched. The curve is scaled to 0 to 127 (or to the whole range of pitch bend). A step becomes a square event and a line a linear one, and the Resolution below is used, so a curve of 259 points can go in as 26 events. It is one step in REAPER's undo list. The item is marked as a place where the curve is used: the curve gets the red border (section "The red mark") and its information has a select button for the item. If no MIDI editor is open, or the lane kind is not supported (the lanes of velocity, program change, text and 14-bit CC), the status line says so and nothing is changed.

**Resolution.** Under the button Send To Script there is a slider, **Resolution**, that shows a number of points. The catalogue always keeps every point of a curve. Resolution only decides the most points a tool is handed when it takes the curve (with Latest, with ReaCat..., or after Send To Script). At the right end of the slider a tool gets all the points of the curve. Lower the number, and the points that matter least to the shape are left out first. The big picture shows what a tool will get, and the slider shows how many points that is. The setting is a number of points, so it is the same for every curve you select, and for every tool. A curve that has fewer points than the number is taken whole. The setting is kept when you close REAPER. A smooth curve of 259 points keeps its shape to within a hundredth of its height with 65 points, and to within a few hundredths of its height with 26 points. With fewer than about 13 points the straight pieces begin to show. A curve that has steps or curved segments is not reduced: it is taken as it is, and the panel says so.

### Notes, keeping and cleaning up

A selected curve has a **note** field (one line, kept when you leave the field; the search only looks in it with note:) and a box **keep**: a curve that is kept is never proposed by the cleanup.

The catalogue can grow. The box at the bottom, **max entries**, holds your limit: when the catalogue grows beyond it a cleanup is suggested. It is 2000 to begin with, any number you type, and 0 means never. When the catalogue holds more, the bottom line shows the number in red with the button **Clean up...**. That window lists the oldest curves first: first those that are not used in the open project, and only after them the used ones. Curves that you keep are never in the list. Untick what you want to keep, and press **Move to the trash**. Nothing is deleted without that press, and Undo delete brings it back.

## Sending curves

### From ReaNvelopes

In the OUTPUT section of RAND, OSC or DRAW choose the target **Send to ReaCat and the world**. The button reads **SEND TO REACAT**. The curve goes as the preview shows it, with Flip X and Flip Y applied, with only as many points as its shape needs. It is named ReaNvelopes, then RAND, OSC or DRAW. No time selection, lane or item is needed.

### From the ReaAC modules

Every module of ReaAC that has an Output section has the Target **Send to ReaCat and the world**. With it **Insert to Project** sends all the curves of the module, each as its own curve, named after the module and the curve: the Lorenz module sends Lorenz Attractor x, y and z, Discrete Map sends x and y, Cellular Automata sends Density and Position, and so on. The values are between 0 and 1, as every curve in the catalogue is. Rules, the athenaCL text that some modules and MinervaCL know, are not sent: ReaCat holds shapes only, and a module's athenaCL text stays in the module.

### From ReaMaskM and ReaShapeM

The dropdown **ReaCat** of ReaMaskM and ReaShapeM also sends: **Send to ReaCat and the world** puts the selected envelope in the catalogue as a curve, named ReaMaskM or ReaShapeM and the envelope, for example Pitch: Min Pitch or Time: Warp, and tagged with its group. The envelope fills the whole width and the whole height of the curve, as in the window. In ReaShapeM the time runs over the notes that you selected. An envelope with curved segments or Bezier points is sent in small steps, so that it keeps its shape. So a shape that you made in one of these tools can be used in MinervaCL, in the other of the two, or in any tool that takes curves.

### What a tool writes into the project

When a tool writes a curve into your project, as an automation item, as MIDI CC or pitch bend, or as note values, it also files a copy in the catalogue, tagged **written**, and marks it as used by the item or the automation item it went to (chapter "Used in this project"). So everything that reached your project is in the catalogue too, ready to be used somewhere else, for example to open a filter or to make a note structure. If filing the copy fails, the write itself is not affected.

### Sending twice

The same curve from the same tool and the same name is stored once. Sending it again only makes it the newest. A curve that differs, because you changed a slider and sent again, is a new curve, and the catalogue keeps both. A tool that takes a curve with a link (MinervaCL's Linked) follows the newest one.

### From your project: the cat button in ReaSnap

The other ways of sending (sections "From ReaNvelopes" to "From ReaMaskM and ReaShapeM") make a new curve. The **cat button** files a shape that is already in your project. It is the small cat face in front of **ReaCat** on the Launcher tab of the ReaSnap Browser. Nothing is watched and nothing is picked up in the background: you select, you click the cat, and ReaCat keeps a copy, and the curve is marked as used in this project (section "The red mark"). Your tracks and items are not changed.

**An automation item.** Select one or more automation items and click the cat. Each one becomes a curve, named after the envelope and the length of the item (for example Cutoff 4 s), with the source Automation Item and the tag automation-item. Only the **shape** is kept, never the settings: an item that has its own LFO is filed as the curve it looks like, not as the speed, strength and phase of the LFO. The values are scaled to 0 to 1 over the range of the envelope, and that range is kept, so that **Original range** (section "Original range") can scale the curve back.

**A lane of MIDI CC.** Click the cat when no automation item is selected, with a MIDI editor open: it files the lane that you clicked last in that editor, over the **time selection**. So: open the item in the MIDI editor, click the lane (a CC, pitch bend or channel pressure), make a time selection over the part that you mean in the arrange view or in the editor, and click the cat. The curve is named after the lane and the length (for example CC 1 4 s), with the source MIDI CC and the tag midi-cc.

**Why the time selection.** A lane of CC mostly has no event exactly at the start and the end of the part that you mean. So the curve takes its value at those two moments from the lane itself: the value the lane holds there, or, when a ramp is running, the value on that ramp. When there is no event before the selection, the curve starts flat at the first event inside it. The events in between keep their place and their shape. The values go from 0 to 1 over the whole range of the lane (0 to 127 for a CC, the whole bend for pitch bend), and that range is kept.

- **Lanes that work:** CC 0 to 127, pitch bend and channel pressure. Other lanes (CC of 14 bits, velocity, program change, text) answer that they are not supported.
- **Shapes:** step, line, slow, fast start and fast end are kept as they are. A Bezier segment is filed as a straight line.
- **Several MIDI channels:** the channel with most events inside the selection is used, and its number is added to the name.

**With a tag and a note: Shift-click.** Hold Shift and click the cat. A small window opens before anything is filed. **Tag**: your own tags as buttons; click the ones that fit (a green one is chosen), or type a new word and press Enter. **Note**: one line of at most 100 letters, for what you have in mind, for example try this later for a filter. **File in ReaCat** (or Enter in the note) files the shape with the tag and the note; **Cancel** or Escape files nothing. With several automation items selected they all get the same tag and note. A shape that is already in the catalogue is not filed twice: it gets the tag, and the new note is added after the old one.

**What the button tells you.** After a click the cat turns **green** for about a second when a curve was filed, and **red** when nothing was filed. The line at the bottom of the Browser window says what happened, for example 1 shape filed in ReaCat, or make a time selection first. If neither an automation item is selected nor a MIDI editor is open, it says so.

**Red border.** A shape that you file with the cat comes out of the open project, so ReaCat marks it as **used in this project** at once: it gets the red border (section "The red mark"), and its information names the place, the automation item or the MIDI item. This record is saved with the project, so that you can see in ReaCat which curves belong to the project you are working in.

The curve is now in the catalogue like any other. Press **Send To Script** on it (section "What the clicks do") and it is the newest curve, so that **Latest** in ReaMaskM, ReaShapeM or MinervaCL takes it.

## Taking curves

### Latest and ReaCat...

Every tool that takes curves offers the same two ways: two buttons, or, in ReaMaskM and ReaShapeM, two entries of one dropdown (section "ReaMaskM and ReaShapeM").

- **Latest** takes the newest curve that the tool can use, from any tool. Use it when you have just sent a curve and want it at once, or after you pressed Send To Script on a curve in the ReaCat window (section "What the clicks do"). The tool shows what it took, for example: took Lorenz Attractor x (Night Piece).
- **ReaCat...** opens the catalogue as pictures, with search, tags and dates, in a window of its own or under the buttons. A click on a picture takes that curve, also when a newer one with the same name exists.

### MinervaCL

In the MinervaCL module the **Import** button of every parameter, and of the Rhythm tab, opens a window with **Points**, **Low** and **High**, the choice **As Draw** or **As Choose**, the box **Linked**, and the two buttons. A curve becomes a Draw or a Choose of the parameter, scaled between Low and High (they start at the limits of the parameter). The details are in the MinervaCL chapter of the ReaAC manual (Import).

### ReaMaskM and ReaShapeM

In ReaMaskM and ReaShapeM the old button Take Curve from ReaNvelopes has become one dropdown, **ReaCat**. In ReaMaskM it stands under the preset name and the Save button, in the style of the BPM Grid dropdown. In ReaShapeM it stands in the bottom left corner, on the row of the steps. Its entries are **Latest**, **Open ReaCat** (the catalogue in a small window) and **Send to ReaCat and the world** (section "From ReaMaskM and ReaShapeM"). Choose the envelope that should receive the curve first. The curve replaces that envelope. It covers its whole width and its whole height: the bottom of the envelope is 0 and the top is 1, exactly as the curve is in the catalogue. What the values mean is up to you. A short message beside or under the dropdown says what happened.

### Original range

A curve in the catalogue is always between 0 and 1. Some tools also say what 0 and 1 stood for where the curve was made, for example the lowest and the highest pitch of a random walk. When you pick such a curve in MinervaCL, the box **Original range** appears: ticked, Low and High become that range instead of the limits of the parameter. ReaMaskM and ReaShapeM do not offer it, because a curve always covers the whole envelope there.

### A plug-in: ReaSpace

A plug-in cannot call ReaCat, so ReaSpace, a plug-in that moves a sound in distance and direction, reads and writes the files of the catalogue itself. Its curves (the level of the sound, its colour, the level of its send to an effect on another track, and the pre-delay of that send) are drawn on the page **Curves** of its window, and the button **Default** of each plot opens a menu. **Latest** takes the newest curve of the catalogue, whichever tool sent it. **From ReaCat** takes the curve that is selected in this window, the last one you clicked. **Send to ReaCat and the world** writes the curve into the catalogue as a new curve with the tool name ReaSpace; the same curve again is not stored twice, it only becomes the newest.

A curve in ReaSpace holds up to 128 points, joined by a smooth line. A step in a curve from ReaCat becomes a steep edge, so that a square wave from an LFO still comes through as a square wave; the curve is thinned to the 128 points that matter, and the corners stay. Two small things in this window serve it: it writes the name of the curve you clicked into the file **_selected.txt**, and once a second it looks at the folder, so that a curve that a plug-in has just sent shows in the list by itself.

ReaSpace finds the catalogue in the standard folder (section "Where the catalogue is kept"). For a REAPER that lives elsewhere, put the path of the folder in the first line of a file **reaspace/reacat_dir** in your settings folder (on Linux ~/.config/reaspace/reacat_dir), or in the environment variable REASPACE_REACAT_DIR. A curve that ReaSpace takes is not marked in red: a plug-in cannot write the record of the project. It does not need to: the curves live in the plug-in's own settings, so they are saved with the project.

## Used in this project

### The red mark

A curve that is used in the open project has a **red border** around its picture. The line above the pictures says how many curves are used. Search **used:** to list them. A tool marks a curve as used when it takes it into a parameter, an item or an envelope, writes it into the project, or sends it from its own window (ReaMaskM, ReaShapeM, ReaNvelopes and the modules of ReaAC: what comes out of this project is used in it). A curve that you file from the project with the cat button is marked too, and so is every shape that the S button of ReaSnap finds in the project (section "S: the shapes that the project uses").

> While a used curve is selected (green or orange border) or under the pointer (white border), the border shows that colour and not red. The information then still says used in this project.

> The mark follows the content of the curve. If two curves in the catalogue are exactly the same line under different names, both are red when one of them is used.

### Where it is used

Select a curve that is red: the information shows **used in this project** and a line for every place, with the tool and the time. For an item or an automation item the button **select** selects it in REAPER and moves the edit cursor to its start. A parameter inside a tool, for example a parameter of MinervaCL, cannot be selected from here, and the line says which tool it is in. A curve that a tool only sent, for example ReaMaskM or ReaShapeM, shows "in ReaMaskM" until you press Generate (or Apply in ReaShapeM): the line then becomes the item that was made, with the button select. A place that no longer exists, because you deleted the item, is shown in red as gone; **Forget the places that are gone** removes those lines.

### On the item

When a tool uses a curve on a MIDI item, the item's **notes** get one line: ReaCat: Lorenz Attractor x, taken 2026-11-23 10:15, project Night Piece. Open the item's notes in REAPER to read it. A newer take of the same curve replaces its own line and nothing else in your notes. An automation item has no notes, so for it the information is only in ReaCat.

If you want the name of the curve in the name of the item too, tick the box at the bottom of the ReaCat window: **Curve name on item** (the name is added when a tool uses a curve on an item). The name then ends with + ReaCat: Lorenz Attractor x. It is off to begin with, so your own item names stay as they are.

### Saved with the project

This record is kept inside the project file. When you take a curve, REAPER sees the project as changed and asks to save it when you close, so the red marks come back when you open the project again. The marks need the curves themselves to be in the catalogue. On a computer where the catalogue is empty, nothing shows red until the curves are back (section "The ReaCat folder of the project", section "Capture and Restore of the curves").

### The ReaCat folder of the project

The curves that the project uses, the ones with a red border, are also kept as files next to the project: in a folder **ReaCat** in the project's folder, one file per curve, an exact copy of its file in the catalogue. Copy the project's folder to another computer and its curves go with it, without a ReaSnap snapshot.

- **When it is written.** At once when a tool marks a curve as used, and by this window when it opens and each time you save the project. A curve that is no longer used leaves the folder; a curve that you change (a tag, a note) is copied again. Other files that you put in the folder are left alone.
- **Only a saved project.** A project that has never been saved has no folder, so nothing is written. When you save it for the first time while this window is closed, the folder appears at the next curve you take, or when you open this window.
- **On the other computer.** When this window opens, or when you switch to another project, the curves in the project's folder that the catalogue does not have are added to it, and the line at the bottom of the window says how many came in. The red marks then show as before. A curve that you deleted on purpose (it is in the catalogue's _trash folder) is not brought back.

## ReaSnap

### The Launcher

ReaCat has a row in the ReaSnap Launcher, with a cat face next to the Launch button. A window that ReaSnap starts is numbered in its title, for example ReaCat #2, and **Close All** closes it with the other windows of the project. There is only ever one ReaCat window: if you press Launch while it is open, or start the script again, the open window comes to the front and the second start ends. (REAPER asks whether to terminate the running script or start a new instance when you run a script that is already running: answer new instance, and tick remember.)

ReaCat does not belong to an item, so it has no settings that a snapshot could bring back in the window. A Restore does not open it by itself. The S button of its row has another job, described in section "S: the shapes that the project uses".

### Capture and Restore of the curves

A **Capture** keeps the curves that this project needs inside the project: the curves that were sent while this project was open, and the curves that the project uses even if another project sent them. Each curve is kept once, not once for every snapshot. A **Restore**, **Restore and Replace** or **Return** puts the missing ones back into the catalogue of the computer you are on, as they were, with their tags, notes and dates. A curve that is already there is not added twice. A curve that you deleted on purpose, which is in the trash, stays gone.

So you can move a project to another computer: capture a snapshot, save the project, open it there and restore the snapshot. The red marks and the curves are back.

### S: the shapes that the project uses

The **S** button in the ReaCat row of the ReaSnap Launcher scans the open project. It reads the shape of every automation item, compares it with the curves that are already in the catalogue, and marks every curve that it finds as used in this project: the red border (section "The red mark"), and the automation item as the place (with the button select). It files nothing: no automation item becomes a new curve in the catalogue, whatever its shape. Only the cat button (section "From your project: the cat button in ReaSnap") does that, for the items that you select.

Use it on a project that you open, or on one that holds shapes that were made before the catalogue knew them, to see at once which of your curves are in it. The button turns green for about a second when it found curves, and amber when it found none; the line at the bottom of the Browser says how many curves were found, in how many places, and how many of those places are new. A second press finds the same and adds nothing.

- **Only a shape that matches.** The two shapes are compared at 64 places, and a difference of up to 3% of the height is allowed, so an item that REAPER stretched still matches. A shape that you changed by hand is a different shape and stays plain.
- **Automation items only.** A lane of MIDI CC cannot be scanned: a curve was taken from one part of the lane, chosen with a time selection, and the scan cannot know which. Only the cat button marks those.
- **The project remembers.** The marks are saved in the project, so REAPER asks to save it when you close it after the first scan that found something.

## Messages and questions

### Messages

| Message | What it means |
|---|---|
| nothing to take yet | The catalogue holds no curve of the kind this place can take. Send one first. |
| a bracket is never closed (red, under the search box) | The search cannot be read. The list is not filtered until you fix it. The same goes for a quote that is never closed and for AND or OR at the end. |
| sent again: ... (now the newest) | You double-clicked a curve. Latest will now take it. |
| that item is gone | The item that used the curve was deleted. Use Forget the places that are gone. |
| this place is inside ..., there is nothing to select | The curve is used in a parameter of a tool, not in an item or envelope. |
| could not write the catalogue | The folder Data/ReaCat cannot be written, for example because the disk is full. The tool that sent the curve shows the message. |

### Questions

**A curve that I deleted came back.** A Restore does not bring back curves that are in the trash. If the file was removed some other way, outside ReaCat, a Restore puts it back, because the project still keeps its own copy.

**Where are the curves of another project?** In the same catalogue. All projects share it. The amber project tag tells you where a curve came from. Search project:name to see them.

**Does the catalogue grow for ever?** It grows with what you send and write. The cleanup limit and the Clean up window are there for that, and the folder can also be emptied by hand: nothing in a project depends on it, because every tool keeps its own values in the project.

**Why do several curves of mine have the tag written?** Every curve that a tool wrote into the project is filed with that tag. Search tag:written to see what has reached your projects.

## Credits and licence

ReaCat is written by tjingboem productions as part of a family of tools that share curves, settings and windows with each other: ReaNvelopes, ReaAC, ReaMaskM, ReaShapeM and ReaSnap. It contains no code from other people. The window is drawn with ReaImGui (Christian Fillion, LGPL version 3 or later; Dear ImGui inside it is MIT licensed). The licence of ReaCat itself has not been decided yet.
