#!/usr/bin/env python3
"""4 Dec 2026: ReaCat.odt gets the plug-in side: section 5.5 (ReaSpace takes curves from the catalogue and sends curves to it), and a sentence in 2.4 about
the files that are not curves. Run from doc/manual_src/; refuses to run twice (the text it looks for is changed by the first run). Backup: ReaCat.odt.bak-4dec-reaspace."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from odt_edit import Odt

odt = Odt(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "ReaCat.odt"), "4dec-reaspace")

odt.replace("until you empty that folder yourself.</text:p>",
            "until you empty that folder yourself. A few other files may sit in it: <text:span text:style-name=\"B\">_selected.txt</text:span> (the curve you clicked last in the window, for plug-ins, 5.5) and <text:span text:style-name=\"B\">_ping.txt</text:span> (a plug-in writes it when it sends a curve, so that the open window notices). They are not curves and the window ignores them.</text:p>")

odt.replace('<text:p text:style-name="Toc2">5.4 Original range</text:p>',
            '<text:p text:style-name="Toc2">5.4 Original range</text:p><text:p text:style-name="Toc2">5.5 A plug-in: ReaSpace</text:p>')

odt.replace("ReaMaskM and ReaShapeM do not offer it, because a curve always covers the whole envelope there.</text:p>",
 "ReaMaskM and ReaShapeM do not offer it, because a curve always covers the whole envelope there.</text:p>"
 '<text:h text:style-name="H2" text:outline-level="2">5.5 A plug-in: ReaSpace</text:h>'
 '<text:p text:style-name="Body">A plug-in cannot call ReaCat, so ReaSpace, a plug-in that moves a sound in distance and direction, reads and writes the files of the catalogue itself. Its curves (the level of the sound, its colour, the level of its send to an effect on another track, and the pre-delay of that send) are drawn on the page <text:span text:style-name="B">Curves</text:span> of its window, and the button <text:span text:style-name="B">Default</text:span> of each plot opens a menu. <text:span text:style-name="B">Latest</text:span> takes the newest curve of the catalogue, whichever tool sent it. <text:span text:style-name="B">From ReaCat</text:span> takes the curve that is selected in this window, the last one you clicked. <text:span text:style-name="B">Send to ReaCat and the world</text:span> writes the curve into the catalogue as a new curve with the tool name ReaSpace; the same curve again is not stored twice, it only becomes the newest.</text:p>'
 '<text:p text:style-name="Body">A curve in ReaSpace holds up to 128 points, joined by a smooth line. A step in a curve from ReaCat becomes a steep edge, so that a square wave from an LFO still comes through as a square wave; the curve is thinned to the 128 points that matter, and the corners stay. Two small things in this window serve it: it writes the name of the curve you clicked into the file <text:span text:style-name="B">_selected.txt</text:span>, and once a second it looks at the folder, so that a curve that a plug-in has just sent shows in the list by itself.</text:p>'
 '<text:p text:style-name="Body">ReaSpace finds the catalogue in the standard folder (2.4). For a REAPER that lives elsewhere, put the path of the folder in the first line of a file <text:span text:style-name="B">reaspace/reacat_dir</text:span> in your settings folder (on Linux ~/.config/reaspace/reacat_dir), or in the environment variable REASPACE_REACAT_DIR. A curve that ReaSpace takes is not marked in red: a plug-in cannot write the record of the project. It does not need to: the curves live in the plug-in\'s own settings, so they are saved with the project.</text:p>')
print("\n".join(odt.save()))
