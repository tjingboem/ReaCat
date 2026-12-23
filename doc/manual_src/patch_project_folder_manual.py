#!/usr/bin/env python3
"""23 Dec 2026: ReaCat.odt gets section 6.5, the project's own ReaCat folder (the shapes with a red border, kept as files next to the project),
its line in the contents, and a pointer from 6.4. Run from doc/manual_src/; refuses to run twice. Backup: ReaCat.odt.bak-23dec-projectfolder."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from odt_edit import Odt

odt = Odt(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "ReaCat.odt"), "23dec-projectfolder")

odt.replace('<text:p text:style-name="Toc2">6.4 Saved with the project</text:p>',
            '<text:p text:style-name="Toc2">6.4 Saved with the project</text:p><text:p text:style-name="Toc2">6.5 The ReaCat folder of the project</text:p>')

odt.replace("On a computer where the catalogue is empty, nothing shows red until the curves are back (7.2).</text:p>",
            "On a computer where the catalogue is empty, nothing shows red until the curves are back (6.5, 7.2).</text:p>"
 '<text:h text:style-name="H2" text:outline-level="2">6.5 The ReaCat folder of the project</text:h>'
 '<text:p text:style-name="Body">The curves that the project uses, the ones with a red border, are also kept as files next to the project: in a folder <text:span text:style-name="B">ReaCat</text:span> in the project\'s folder, one file per curve, an exact copy of its file in the catalogue. Copy the project\'s folder to another computer and its curves go with it, without a ReaSnap snapshot.</text:p>'
 '<text:list text:style-name="LBul">'
 '<text:list-item><text:p text:style-name="ListText"><text:span text:style-name="B">When it is written.</text:span> At once when a tool marks a curve as used, and by this window when it opens and each time you save the project. A curve that is no longer used leaves the folder; a curve that you change (a tag, a note) is copied again. Other files that you put in the folder are left alone.</text:p></text:list-item>'
 '<text:list-item><text:p text:style-name="ListText"><text:span text:style-name="B">Only a saved project.</text:span> A project that has never been saved has no folder, so nothing is written. When you save it for the first time while this window is closed, the folder appears at the next curve you take, or when you open this window.</text:p></text:list-item>'
 '<text:list-item><text:p text:style-name="ListText"><text:span text:style-name="B">On the other computer.</text:span> When this window opens, or when you switch to another project, the curves in the project\'s folder that the catalogue does not have are added to it, and the line at the bottom of the window says how many came in. The red marks then show as before. A curve that you deleted on purpose (it is in the catalogue\'s _trash folder) is not brought back.</text:p></text:list-item>'
 '</text:list>')
print("\n".join(odt.save()))
