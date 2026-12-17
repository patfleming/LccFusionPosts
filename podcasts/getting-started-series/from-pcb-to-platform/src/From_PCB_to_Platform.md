---
background: ukulele-1 0.5 fade-in fade-out
voice: Jack
voice-speed: 1.10
voice-volume: normalized
size: 720p
transition: crossfade 0.1
target: online

subtitles:
  mode: overlay
  position: bottom
  break: 100
  scale: 0.8
---

<!--
YOUTUBE DESCRIPTION

LCC Fusion is much more than a collection of circuit boards.

In this host-led conversation, the Fusion project author explains how
Fusion has grown into an integrated ecosystem of modular hardware, ESP32
firmware, visual tools, web interfaces, 3D-printable parts, configuration
workflows, and detailed educational material.

The conversation also explores how AI helps one developer work across
the many roles needed to create and maintain a project of this scope,
while the author retains ownership of the architecture, engineering
decisions, testing, and release approval.

Related video - LCC Fusion Hardware Architecture:
[Add YouTube URL]

Related article - From PCB to Platform:
[Add article URL]

LCC Fusion Project Documentation:
https://tinyurl.com/LccFusionDoc

AI-Assisted Production Notice:
This video uses AI-generated host and author narration based on the
author's guidance, experience, and technical material.
This approach ensures the information is clear, consistent, and easy to
update as the LCC Fusion Project evolves.
All technical content and project decisions are fully human-authored.
-->

<!-- Draft status: content draft only. Visual review and publishing links remain open. -->

<!-- ===================================================== -->
<!-- Scene: More Than a PCB -->
<!-- Visual review: Use a wide view combining PCBs, tools, documentation, and 3D parts. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/01-ecosystem.png)

```md
# From PCB to Platform
* Hardware
* Firmware
* Tools
* Education
* One connected Fusion ecosystem
```

> LCC Fusion is much more than a collection of circuit boards

<!-- Host -->
(voice: Sarah)

When people first encounter LCC Fusion, the circuit boards are usually
the most visible part. They can be photographed, assembled, and installed.
Is Fusion primarily a family of boards for Layout Command Control?

<!-- Project author -->
(voice: Jack)

The boards are the physical foundation, but they are only one layer.
Fusion is not simply another collection of PCBs for LCC.

LCC, or Layout Command Control, provides the event-based network that
lets layout devices communicate. Fusion builds a complete working
environment around that foundation.

<!-- Host -->
(voice: Sarah)

What turns that hardware foundation into a platform?

<!-- Project author -->
(voice: Jack)

Firmware, visual tools, configuration, installation workflows,
3D-printable parts, web interfaces, and education are all connected to
the boards and to one another. The goal is not merely to provide a
circuit. It is to provide a documented path from a layout problem to a
working and maintainable solution.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: One Complete User Journey -->
<!-- Visual review: Show a left-to-right plan, build, install, configure, operate flow. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/02-user-journey.png)

```md
# One Complete User Journey
* Plan the solution
* Build the hardware
* Install and wire it
* Configure LCC Events
* Test and operate
* Expand when needed
```

> The goal is a usable path, not an isolated board

<!-- Host -->
(voice: Sarah)

What does that path look like for a model railroader who has a particular
job to accomplish?

<!-- Project author -->
(voice: Jack)

The journey begins with a practical layout function: block detection,
turnout control, signaling, sound, lighting, or a control panel. Fusion
connects that need to specific hardware, firmware options, wiring, LCC
Event IDs, configuration steps, testing procedures, and troubleshooting
guidance.

(pause: 0.6)

<!-- Host -->
(voice: Sarah)

Does every user need to begin by learning the configuration tools?

<!-- Project author -->
(voice: Jack)

No. A ready-to-run Fusion firmware variant can contain the controls and
predefined CDI configuration for a siding, signals, or a grade crossing.
The firmware is loaded onto the processor directly from a browser. The
user connects the documented devices and can begin using the solution
without performing additional CDI configuration.

The CDI tools remain available when the user is ready to inspect,
customize, or expand that starting solution.

Quickstarts support the first successful result, while detailed
documentation answers the questions that come later. That complete
journey is what changes Fusion from a PCB collection into a platform.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Practical On-Ramps -->
<!-- Visual review: Show three paths: one Node Card, a two-PCB CTC panel, and a four-PCB signaling cluster. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/03-practical-on-ramps-placeholder.svg)

```md
# Practical Ways to Start
* One Node Card: 16 device I/O lines
* CTC panel: 2 PCBs plus 3D-printed parts
* Signaling: 4 modular PCBs
* Order boards or learn to assemble them
* Add more Fusion PCBs when needed
```

> Start with one useful function and expand when ready

<!-- Host -->
(voice: Sarah)

The complete ecosystem sounds broad. What are some realistic ways to
begin without adopting everything?

<!-- Project author -->
(voice: Jack)

The smallest on-ramp is one Node Card. It interoperates with other LCC
products and provides sixteen I/O lines for layout devices. A user can
begin there and add more Fusion PCBs only when the layout needs them.

A compact CTC panel is another approachable example. It can be built
from 3D-printed parts and only two PCBs: a Node Card and a Digital 64 I/O
Board. That provides a practical path from a physical panel to LCC events
without requiring a large collection of boards.

For signaling, a useful starting cluster has four modular PCBs: a Node
Card, a Node Bus Hub, an I/O controller, and a turnout controller. Each
board has a clear role, and the cluster can expand as more signals,
sensors, or turnouts are added.

(pause: 0.6)

<!-- Host -->
(voice: Sarah)

Are the boards intended only for experienced electronics builders?

<!-- Project author -->
(voice: Jack)

No. The PCBs can be ordered for a documented build path. People
interested in soldering can also assemble their own while learning new
techniques through the Fusion assembly, testing, and troubleshooting
documentation.

These examples are on-ramps, not fixed endpoints. Begin with the amount
of Fusion that solves today's problem and add more only when it becomes
useful.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Hardware Depth -->
<!-- Visual review: Use a collage representing Cards, Boards, and Breakout Boards. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/04-hardware-ecosystem-temporary.jpg)

```md
# A Modular Hardware Ecosystem
* More than 20 Card PCB projects
* More than 20 Breakout Board projects
* More than 25 Board projects
* More than 75 Fritzing PCB sources
```

> Different devices need different practical interfaces

<!-- Host -->
(voice: Sarah)

The slide shows a large hardware catalog. Why provide so many designs
instead of one universal board?

<!-- Project author -->
(voice: Jack)

Different layout devices need different practical electrical interfaces.
Fusion avoids forcing every installer to turn one generic board into a
custom design.

There are four types of Node Cards using different combinations of
memory and capabilities. Users can choose one, swap or mix Node Card
types, or install additional Node Cards and Hubs as the layout grows.

The Node Card provides the LCC connection and common services. I/O Cards
provide reusable electrical functions. Specialized Boards and Breakout
Boards adapt those functions to the devices found on a model railroad.

Each layer has a clear responsibility. That makes it easier to explain
what to buy, how to wire it, how to configure it, and how to test it.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Firmware and Code -->
<!-- Visual review: Show the Arduino board menus beside representative firmware source. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/05-firmware.png)

```md
# Firmware That Adapts to the Layout
* Nearly 10 firmware source sketches
* Nearly 10 defined release variants
* More than 50 guard-bearing board menus
* More than 60 compile-time definitions
* More than 100,000 code lines
```

> Compile only the capabilities a node needs

<!-- Host -->
(voice: Sarah)

The firmware slide contains some large numbers. Does a user have to
understand source code and dozens of compile-time choices?

<!-- Project author -->
(voice: Jack)

No. Those figures describe the development machinery, not the user
experience. Board-menu selections allow each firmware build to include
the communication services, device families, monitoring tools, and card
counts needed for a particular Node Card.

That matters on an ESP32, where memory and flash capacity must be managed
carefully. It also allows Fusion to distribute meaningful firmware
variants instead of expecting every user to become a firmware developer.

(pause: 0.6)

The source code, guards, and build options exist behind the scenes to
provide tested firmware, ready-to-run solutions, clear documentation,
and dependable long-term support.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Visual and Web Tools -->
<!-- Visual review: Use a grid of current tool screenshots and clearly mark planned surfaces. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/06-tools-placeholder.svg)

```md
# Tools Around the Hardware
* Visual Installer
* Visual Configuration and Automation
* Visual Programming
* CDI configuration tools
* Node Card Web UI
* Wireless Displays
* Fusion Studio - planned
```

> Users should not need to think like firmware developers

<!-- Host -->
(voice: Sarah)

What tools help people work with Fusion without editing firmware?

<!-- Project author -->
(voice: Jack)

The Visual Installer models hardware and installation relationships.
Visual Configuration and Automation uses Blockly to describe devices,
events, and behavior. Visual Programming extends that same visual
approach.

(pause: 0.6)

CDI configuration is supported by a LibreOffice Assistant, a Windows
desktop tool, and an evolving browser-based tool.

The Node Card Web UI provides a menu, Quickstart material, status
information, administration paths, WebSerial, and firmware update
access. Wireless Display firmware adds remote text and button frames in
three screen formats.

Fusion Studio is the planned public resource hub that will bring the
major documentation, tools, firmware, and learning paths together.

<!-- Host -->
(voice: Sarah)

So the tools are not separate demonstrations. They are different
interfaces into the same Fusion system.

<!-- Project author -->
(voice: Jack)

Exactly. Each tool addresses a different part of planning, installation,
configuration, operation, or support.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Printable Physical System -->
<!-- Visual review: Show representative rack, enclosure, CTC panel, and accessory renders. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/07-physical-installation-placeholder.svg)

```md
# The Physical Installation Layer
* More than 10 manifest-driven 3D projects
* More than 300 part definitions
* More than 300 generated STL files
* More than 50 generated 3MF files
* Shared OpenSCAD design code
```

> Electronics also need mounting, protection, and presentation

<!-- Host -->
(voice: Sarah)

Why does a project centered on electronics include such an extensive
collection of 3D-printable parts?

<!-- Project author -->
(voice: Jack)

A working layout project does not end when the electronics operate on a
workbench. Boards need enclosures. Cards need racks. Cables need routing.
Displays, sensors, signals, and control panels need practical mounting
parts.

The OpenSCAD projects share common Fusion code so repeated features can
be maintained in one place rather than recreated in every model.

That fabrication layer carries a design from electronics into a clean,
serviceable layout installation. The detailed part counts can stay on
the screen; what matters to a builder is that the physical installation
has been considered along with the circuit.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Education Is Part of the Product -->
<!-- Visual review: Show the role-based documentation navigation, Quickstarts, and podcast examples. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/08-education.png)

```md
# Education Is Part of Fusion
* More than 250 public Markdown documents
* More than 350,000 public-documentation words
* More than 700 single-spaced pages
* More than 400 Markdown files project-wide
* Quickstarts, guides, labs, posts, and videos
```

> A design is not approachable until people can learn it

<!-- Host -->
(voice: Sarah)

The documentation figures are also substantial. How is a new user
supposed to navigate that much information?

<!-- Project author -->
(voice: Jack)

Documentation is not an afterthought in Fusion. It is part of the
product, but users are not expected to read it from beginning to end.

The end-user material is organized by role: understanding, planning,
building, installation, configuration, and problem-solving. Those roles
can be shared by a team of model railroaders in a club or handled by one
individual wearing several hats.

Quickstarts, videos, and articles provide the shorter learning path. The
written guides remain the detailed reference for values, tables, wiring,
procedures, and troubleshooting when a user needs them.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: AI as a Development Multiplier -->
<!-- Visual review: Show the AI-assisted role groups around the project owner. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/09-ai-development.png)

```md
# AI as a Development Multiplier
* More than 30 AI-assisted roles
* Product and system planning
* Firmware, software, and web development
* Hardware and 3D review
* Documentation and training
* Testing and release support
* Cross-project consistency
```

> One developer can work with the reach of a larger team

<!-- Host -->
(voice: Sarah)

Fusion is not unusually complex because of one program or one circuit
board. The challenge is keeping electronics, firmware, configuration
tools, printable parts, web interfaces, documentation, and release
workflows aligned. That sounds closer to a small engineering ecosystem
than a typical single-purpose hobby project. How can one developer
manage it?

<!-- Project author -->
(voice: Jack)

That breadth is why AI has become important to the way I develop and
maintain Fusion. I now use OpenAI Codex exclusively for AI-assisted work
across the project.

Codex helps compare files, draft code and documentation, find
inconsistencies, trace changes, and turn decisions into repeatable
workflows. It also understands how a change in one area can affect
hardware, firmware, tools, documentation, and packaging elsewhere.

Codex and the Sites plugin provide an end-to-end web development
workflow covering page design, content, functionality, consistency,
validation, and hosting. Because the work is informed by the wider
Fusion ecosystem, the resulting pages can function sensibly with the
project's hardware, firmware, tools, and established workflows.

<!-- Host -->
(voice: Sarah)

You have also described AI diagnosing crashes. What does that mean in
practice?

<!-- Project author -->
(voice: Jack)

AI also helps with the work that begins after code crashes. I can provide
an ESP32 exception dump or backtrace, and AI can trace the failure to the
relevant source line, explain why it failed, apply a correction, recompile
the firmware, and automatically run the available tests.

That can be a game changer for development efficiency. Conventional
debugging through Arduino tools can be difficult, depends on specific
microcontrollers and debugging hardware, and can take longer than
analyzing the crash evidence directly.

That does not eliminate engineering judgment, but it can shorten the
distance from a failure report to corrected and tested firmware.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Development Toolbox -->
<!-- Visual review: Show the tool groups around Codex as the connecting knowledge layer. -->
<!-- ===================================================== -->

(font-size: 18)

![contain](../images/10-toolbox.png)

```md
# A Broad Development Toolbox
* AI and orchestration: Codex, Sites, Fusion Build
* Firmware: Arduino, ESP32, OpenMRN
* Web: Sites, Blockly, Node.js, Vite, Jekyll
* PCB: Fritzing and the JLCPCB workflow
* 3D and fabrication: OpenSCAD, BOSL2, Blender, slicers, Inkscape, LightBurn
* Configuration and automation: LibreOffice, Python, PowerShell, batch
* Documentation and publishing: GitHub, Doxygen, Pandoc, Mermaid, Narakeet
* More than 70 file types; more than 3,200 build-system code lines
* More than 500 build, test, run, and navigation actions
```

> AI provides working knowledge across the complete toolchain

<!-- Host -->
(voice: Sarah)

The development toolbox on screen spans firmware, web development, PCB
design, fabrication, documentation, and publishing. How do you prevent
that from becoming an unmanageable collection of procedures?

<!-- Project author -->
(voice: Jack)

The custom LCC Fusion Build system connects those tools through
repeatable build, test, run, and navigation actions. AI designed and
generated that system under my direction.

Codex understands how the tools and their file formats fit into Fusion.
That makes AI a working knowledge layer across the toolchain rather than
one more isolated tool.

The point is not complexity for its own sake. Projects become difficult
to sustain when procedures and tool knowledge exist only in the author's
memory. Fusion combines author direction, AI-held project context,
documentation, and repeatable automation so the project can be
maintained, extended, and supported for the long term.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Shareable Fusion AI Skills -->
<!-- Visual review: Show one current Fusion skill expanding into planned planning, building, configuration, and developer skills. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/11-ai-skills.png)

```md
# Shareable Fusion AI Skills
* Fusion-specific knowledge for Codex
* One user-facing skill pack in Beta
* Ask questions using established Fusion patterns
* Develop hardware and software extensions
* Share repeatable guidance with other users
* More AI-developed skills planned as deliverables
```

> AI knowledge can become a reusable part of the ecosystem

<!-- Host -->
(voice: Sarah)

Can any of that Fusion-specific AI knowledge help other people extend
the ecosystem?

<!-- Project author -->
(voice: Jack)

That is the purpose of shareable Codex skills. A skill packages project
knowledge, rules, and repeatable workflows so another Codex user can ask
questions or develop an extension using established Fusion patterns.

The first user-facing skill is in Beta and helps advanced developers
extend Node Card firmware. More skills are planned for people who want
AI assistance with planning, building, configuration, and development.
Over time, those skills can become another type of Fusion deliverable.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Human Ownership -->
<!-- Visual review: Use a simple ownership checklist with the project owner at the center. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/12-human-owned.png)

```md
# AI-Assisted, Human-Owned
* Architecture and priorities
* Engineering judgment
* Hardware testing
* Safety decisions
* Release approval
* Public claims
```

> AI expands my reach without replacing project ownership

<!-- Host -->
(voice: Sarah)

Where does responsibility remain when AI participates in so many parts
of development?

<!-- Project author -->
(voice: Jack)

AI acts like a cross-functional development partner, but Fusion remains
human-directed and human-owned. I decide the architecture, priorities,
and whether proposed work belongs in the project.

Hardware still has to be built and tested. Safety decisions, firmware
releases, compatibility statements, and public claims still require my
review and approval.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Closing -->
<!-- Visual review: Finish with the Fusion logo and a compact ecosystem diagram. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/13-closing-placeholder.svg)

```md
# LCC Fusion: Modern Layout Automation
* Start with one useful layout function
* Follow a ready-to-run path
* Expand only when useful
* AI-assisted and human-owned
```

> From PCB to platform

<!-- Host -->
(voice: Sarah)

We have covered a broad ecosystem: modular hardware, configurable
firmware, visual and web tools, printable parts, documentation, build
automation, and AI-assisted development. What should a model railroader
remember after seeing all of that?

<!-- Project author -->
(voice: Jack)

Start with one useful layout problem.

LCC Fusion is rooted in practical, affordable hardware, but its real
scope is the connected system around that hardware. A new user does not
need to understand or adopt everything at once.

Choose one useful function, follow its documented firmware and
Quickstart path, and connect the listed hardware. Deeper configuration
and development tools remain optional.

The same event-based architecture makes it possible to add detection,
turnouts, signals, sound, lighting, displays, control panels, and
automation as the layout grows.

(pause: 0.6)

<!-- Host -->
(voice: Sarah)

So the message is not that everyone needs all of Fusion.

<!-- Project author -->
(voice: Jack)

Exactly. The project metrics show the depth available behind the user
experience, and AI helps me maintain that depth across many technical
and educational disciplines.

The detailed Fusion documentation is the place to explore individual
hardware, tools, and Quickstart paths. Begin with the part that solves
today's problem, and use the wider ecosystem when you are ready to
expand.
