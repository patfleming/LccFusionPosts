---
background: ukulele-1 0.5 fade-in fade-out
voice: Harrison
voice-speed: 1.05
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

The LCC Fusion Basic-Node Starter Kit is a practical first step into modern layout automation.

In this short episode, we introduce the ESP32-powered Basic-Node Card, the connection hardware included with the kit, the layout devices it can support, and the ready-made configuration that helps a new user get started. We also explain standalone operation, Fusion administration and configuration tools, open-source building choices, and the ways the same Node can grow into a larger LCC Fusion system.

The episode also explains how additional Fusion CDI Configuration Restore Files can give the same Starter Kit a different ready-made purpose without replacing its firmware.

Basic-Node Starter Kit:
[Add product landing-page URL]

Fusion Starter Kits FAQ:
[Add FAQ URL]

What Is Fusion?:
[Add documentation URL]

LCC Fusion Project Documentation:
https://tinyurl.com/LccFusionDoc

AI-Assisted Production Notice:
This video uses AI-generated host and author narration based on the author's guidance, experience, and technical material.
This approach ensures the information is clear, consistent, and easy to update as the LCC Fusion Project evolves.
All technical content and project decisions are fully human-authored.
-->

<!-- Draft status: conversational script revised. Audio preview, visuals, publishing post, final links, and video production remain open. -->

<!-- ===================================================== -->
<!-- Scene: A Practical First Step -->
<!-- Visual plan: Show the complete Basic-Node Starter Kit beside the Fusion logo. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# The Basic-Node Starter Kit
* One ESP32-powered LCC Node
* Ready-made configuration
* Direct connections for layout devices
* Standalone today, expandable tomorrow
```

> A complete first step in modern layout automation

<!-- Nelson: practical host -->
(voice: Nelson)

LCC Fusion includes Node Cards, I/O Cards, breakout boards, software tools, and many possible layout solutions. For someone encountering Fusion for the first time, where is the simplest place to begin?

<!-- Harrison: technical explainer -->
(voice: Harrison)

That is exactly where the Basic-Node Starter Kit fits. It provides one complete ESP32-powered LCC Node, the connection hardware for its I/O, and a ready-made configuration that works before you design a larger system.

You can plug it in, choose a ready-made solution, and customize it as your layout grows. It is small enough for a first automation project, but it uses the same LCC Events, software, and expansion approach as the larger Fusion system.

(voice: Nelson)

So I can begin with one useful job and learn the larger system as I need it.

(voice: Harrison)

Exactly. You do not have to design the final layout on day one.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Why a Complete Starter Kit -->
<!-- Visual plan: Contrast a loose controller board with the complete Starter Kit contents. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# Why Make a Starter Kit?
* Begin with a layout job
* Avoid missing connection pieces
* Firmware is already loaded
* Configuration is ready to customize
```

> Start with a solution, not a loose circuit board

<!-- Nelson: practical host -->
(voice: Nelson)

Why package this as a Starter Kit instead of offering only the Basic-Node Card?

<!-- Harrison: technical explainer -->
(voice: Harrison)

A layout project rarely ends with a controller board. The user also needs a processor, firmware, cables, a practical way to connect field wiring, configuration guidance, and a clear explanation of which devices are supported.

The Starter Kit brings those pieces together. It lets the user begin with a familiar job such as connecting fascia buttons, reading a sensor, operating an LED indicator, or controlling a compatible relay module. The goal is to remove the uncertainty between buying a board and achieving the first useful result.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: What Comes in the Kit -->
<!-- Visual plan: Label every included Board, Network Cable, controller, USB cable, and enclosure part. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# What Is Included
* Basic-Node Card
* Preloaded ESP32 DevKitC-V4 Module
* Input and output testing Boards
* Two breakout Boards and Network Cables
* USB cable and black enclosure
* Ready-made CDI configuration
```

> The connection hardware is part of the starting point

<!-- Nelson: practical host -->
(voice: Nelson)

What does the kit include beyond the Basic-Node Card itself?

<!-- Harrison: technical explainer -->
(voice: Harrison)

It includes the ESP32 DevKitC-V4 Module with Fusion firmware and a preconfigured CDI configuration already loaded. It also includes the Card Input Control Board, Card Output Monitor Board, two RJ45 Socket Breakout Boards, two Network Cables, a data-capable USB cable, and a black enclosure with a mounting-ear bottom.

The testing Boards provide the first visible result. The breakout Boards then let the Node Card remain neatly mounted while the Network Cables carry its I/O to convenient individual wire terminals near the layout devices.

Power can be simple. A typical source can be a compatible computer-style DC power supply, a Layout Accessory Bus, or any suitable two-wire fourteen-to-twenty-eight-volt DC supply connected to the board with the correct polarity. A powered LCC network is not required for standalone startup.

The buyer also supplies the buttons, sensors, indicators, relay modules, and wiring appropriate to the project. Those choices depend on what the layout is being automated.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: What It Can Control -->
<!-- Visual plan: Show representative buttons, switches, sensors, LEDs, and a digital relay module around the Node. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# Connect Familiar Layout Devices
* Buttons and switches
* Contact and powered sensors
* Analog sensors
* LED indicators
* Compatible digital relay modules
* Up to 16 configurable I/O lines
```

> Use the I/O lines for the devices your solution needs

<!-- Nelson: practical host -->
(voice: Nelson)

Once that first test works, what kinds of layout devices can replace the testing Boards?

<!-- Harrison: technical explainer -->
(voice: Harrison)

The sixteen configurable I/O lines can support common buttons and switches, contact sensors, compatible digital and analog sensors, low-current LED indicators, and compatible digital relay modules.

The exact capacity depends on the device and how the lines are assigned. Some devices need power and a common ground in addition to their signal connection. The product landing page provides the supported-device table and explains those limits without requiring the buyer to study the Node Card circuitry.

This is direct, general-purpose I/O. A user can start with one device type or mix inputs and outputs to create a small working automation solution.

(voice: Nelson)

So the same Node could read fascia buttons, watch a sensor, and operate a few indicators.

(voice: Harrison)

Yes. The CDI configuration determines what each line does and which LCC Events connect those actions.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: More Than Hardware -->
<!-- Visual plan: Show LCC Fusion Desktop, the Node-hosted Web App, and the Visual Configuration tool around the Basic-Node Card. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# Fusion Software Is Included
* Shipped default CDI configuration
* Optional ready-made configurations
* Windows administration and configuration
* Node-hosted Web App
* Visual configuration and automation tools
* LCC Event monitoring
* Standalone operation
```

> Configure with a computer, then let the Node run independently

<!-- Nelson: practical host -->
(voice: Nelson)

Does the user need to write software or leave a computer connected to operate the layout?

<!-- Harrison: technical explainer -->
(voice: Harrison)

No. The ESP32 DevKitC-V4 Module arrives with Fusion firmware and a working CDI configuration. The user can change the Node ID, names, I/O behavior, LCC Event IDs, timing, logic, clocks, alarms, and other included features through Fusion configuration tools.

The shipped default configuration can provide the first input-and-output exercise with the included testing Boards. We can also provide compatible Fusion CDI Configuration Restore Files for other useful starting points. For example, one could prepare the Node for buttons and LED indicators, while another could prepare it for sensors and compatible digital relay modules.

LCC Fusion Desktop lets the user select one of those restore files, review the changes, and write the configuration to the Node. The firmware does not have to be replaced, and every restored configuration remains customizable through CDI.

LCC Fusion Desktop on Windows provides wireless administration, configuration, status, and event monitoring. The Node also hosts a Fusion Web App, and the visual tools help users plan hardware and build configuration and automation flows.

Once configured, the Node operates independently. A computer is useful for setup, administration, and monitoring, but it does not need to remain connected during normal operation.

(voice: Nelson)

Configure it with the computer, then let the Node run the layout.

(voice: Harrison)

That is the idea.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Choose How to Start -->
<!-- Visual plan: Show the three kit assembly levels and the open-source build path. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# Choose Your Starting Point
* Assembled and tested
* Partially soldered
* Unassembled kit
* Build independently from open files
```

> Kits make starting easier; they do not close the system

<!-- Nelson: practical host -->
(voice: Nelson)

Does every buyer have to approach the hardware in the same way?

<!-- Harrison: technical explainer -->
(voice: Harrison)

No. The planned purchasing choices are assembled and tested, partially soldered, and unassembled. That lets a user choose between getting to the layout quickly and doing more of the electronics assembly personally.

Buying a kit is also optional. Fusion publishes its hardware designs, Gerber files, firmware, software, and builder documentation. A builder can order a PCB, source components, assemble the hardware, modify the designs, or build additional boards later under the applicable open-source licenses.

The product is there to make the first step convenient. If someone enjoys Fusion and wants to build more of it independently, the project is designed to support that choice.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Start Small and Grow -->
<!-- Visual plan: Expand one Basic-Node into several peer Nodes, an LCC CAN network, and a Node Bus Hub with Expansion Kits. -->
<!-- ===================================================== -->

(font-size: 20)

```md
# Start Small and Grow
* Run one Node standalone
* Add another Starter Kit
* Join an LCC CAN network
* Add a Node Bus Hub and Expansion Kits
* Keep the original Node useful
```

> Begin with today's problem and expand when useful

<!-- Nelson: practical host -->
(voice: Nelson)

Where does this Starter Kit fit when the layout needs more automation later?

<!-- Harrison: technical explainer -->
(voice: Harrison)

The Basic-Node does not become obsolete when the system grows. Another Starter Kit can be added as a peer LCC Node. The Nodes can exchange standard LCC Events over an LCC CAN Network or supported wireless connections while each one continues to manage its own local devices.

A Fusion Node Bus Hub and compatible Expansion Kits can add specialized I/O when direct connections are no longer enough. That creates a progression from one useful automation to a larger distributed layout without requiring the user to replace the original hardware.

<!-- Nelson: practical host -->
(voice: Nelson)

So the Basic-Node Starter Kit is both a complete small system and the first part of a larger one.

<!-- Harrison: technical explainer -->
(voice: Harrison)

Exactly. Plug it in, choose a ready-made solution, and customize it as your layout grows. The product landing page provides the full device-support details, dependencies, documentation, and next steps.
