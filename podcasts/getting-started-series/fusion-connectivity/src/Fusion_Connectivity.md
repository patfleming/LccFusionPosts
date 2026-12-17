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

How should a model railroad connect its LCC Fusion Nodes, computers, I/O hardware, and wireless devices?

In this short Fusion Connectivity overview, we compare the wired and wireless choices available to a layout planner. The episode explains CAN Network, USB Serial, Node Bus, Bluetooth, Wi-Fi, ESP-NOW, and Fusion LinkNow without turning the discussion into an installation manual.

You will learn which connections are best for permanent layout hardware, mobile configuration, remote I/O, browser tools, and wireless displays. We also compare initial setup, long-term dependencies, and local-access considerations.

Wired Connectivity Planning Guide:
[Add guide URL]

Wireless Connectivity Planning Guide:
[Add guide URL]

Related video - LCC Fusion Hardware Architecture:
[Add YouTube URL]

LCC Fusion Project Documentation:
https://tinyurl.com/LccFusionDoc

AI-Assisted Production Notice:
This video uses AI-generated host and author narration based on the author's guidance, experience, and technical material.
This approach ensures the information is clear, consistent, and easy to update as the LCC Fusion Project evolves.
All technical content and project decisions are fully human-authored.
-->

<!-- Draft status: content draft only. Diagram rendering, visual review, publishing links, and MP4 generation remain open. -->

<!-- ===================================================== -->
<!-- Scene: Choosing a Connection -->
<!-- Visual plan: Title slide with wired and wireless paths meeting at one Fusion Node. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/01-fusion-connectivity.png)

```md
# Fusion Connectivity
* Wired where cables are practical
* Wireless where mobility or distance matters
* One layout can use both
```

> Start with the layout need, not the technology

<!-- Host -->
(voice: Sarah)

Fusion supports CAN cables, USB, Bluetooth, Wi-Fi, ESP-NOW, and several local card connections. Does a layout planner need to become a communications expert before choosing among them?

<!-- Project author -->
(voice: Jack)

No. As I organized the Fusion connectivity choices, I wanted the planning decision to begin with a familiar layout problem. Is the equipment permanently installed? Would a cable be easy to route? Does a computer need to move around the layout? Is the connection reaching another LCC Node, a local I/O card, or a wireless display?

Once that need is clear, the connection choice becomes much simpler.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Wired or Wireless -->
<!-- Visual plan: Reuse a combined summary based on the opening tables from both planning guides. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/02-wired-or-wireless.png)

```md
# Start with the Layout Need
* Permanent and easy to cable: wired
* Difficult cable route: wireless
* Mobile computer or display: wireless
* Local card groups: wired Node Bus
* Mix choices where each one fits
```

> Wireless adds choices; it does not replace wired Fusion

<!-- Host -->
(voice: Sarah)

What is the basic rule for choosing between wired and wireless?

<!-- Project author -->
(voice: Jack)

Use wired communications when the hardware is permanent and the cable route is practical. Wired connections are predictable, easy to trace, and independent of radio range.

Use wireless when a data cable would cross an aisle, finished scenery, or a long distance, or when a laptop, phone, tablet, or display needs to move around the layout.

A layout does not make one choice for everything. Wired and wireless connections can be selected independently for each job.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Wired Fusion Connections -->
<!-- Visual plan: Adapt the CAN Network and local Node Bus Mermaid diagrams from the Wired Connectivity Planning Guide. -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../images/03-wired-connections.png)

```md
# Wired Fusion Connections
* CAN Network: between LCC Nodes
* CAN adapter: computer to CAN
* USB Serial: computer to one Node
* Node Bus: Node Card to local I/O
* Breakout cables: I/O to devices
```

> Similar connectors can carry very different signals

<!-- Host -->
(voice: Sarah)

Why does Fusion use several different wired connections instead of one universal cable?

<!-- Project author -->
(voice: Jack)

Each connection has a different responsibility. The CAN Network carries standard LCC communications between Nodes. A CAN or SLCAN adapter connects a configuration computer to that network. USB Serial provides administrative messages and commands for one Fusion Node, but USB Serial alone is not a CAN connection.

Inside a Fusion hardware group, the Node Bus connects the Node Card to nearby I/O cards and hubs. Breakout Board CAT Cables and local device wires continue from those I/O cards to buttons, sensors, lights, motors, and other layout devices.

CAT5 or CAT6 cable and RJ45-style connectors may appear in several of these paths, but CAN BUS Cables, Node Bus Cables, and Breakout Board CAT Cables are purpose-specific and are not interchangeable Ethernet connections.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Wired Reliability and Termination -->
<!-- Visual plan: Adapt the three-node CAN Mermaid diagram and emphasize the two physical ends. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/04-can-network.png)

```md
# Plan the CAN Network
* One continuous wired bus
* Two physical ends
* One 120-ohm termination at each end
* Fusion and non-Fusion Nodes can share the bus
* Supported Fusion Node Cards terminate automatically
```

> Exactly two CAN terminations: one at each end

<!-- Host -->
(voice: Sarah)

What must a planner remember about the wired CAN Network?

<!-- Project author -->
(voice: Jack)

Plan it as one continuous bus with two physical ends. A 120-ohm termination belongs at each end and only at those ends. Supported Fusion Node Cards provide automatic termination. If a non-Fusion LCC device is at an end, use the termination method supplied for that device.

The passive Node Bus Hub connects cards and signals, but it is not the device that decides CAN termination. Keeping that responsibility clear prevents a common planning mistake.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Wireless Fusion Connections -->
<!-- Visual plan: Combine the Bluetooth, Wi-Fi, ESP-NOW, Node Bus Bridge, and Wireless Display diagrams from the Wireless Connectivity Planning Guide. -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../images/05-wireless-connections.png)

```md
# Wireless Fusion Connections
* BLE: CDI and CAN access from Windows
* Bluetooth Serial: Node messages and commands
* Wi-Fi: browser tools or LCC Node links
* ESP-NOW: direct Fusion-device links
* No Internet connection is required
```

> Different wireless technologies solve different problems

<!-- Host -->
(voice: Sarah)

What changes when the planner chooses wireless?

<!-- Project author -->
(voice: Jack)

The planner must consider both the job and the setup method. BLE lets the Fusion CDI Configuration Tool Desktop select a nearby supported Node for CDI and CAN access. Bluetooth Serial carries administrative messages and commands to a computer, phone, or tablet.

Wi-Fi can connect browser tools directly to a Fusion Node, connect through a local router, or carry LCC traffic between compatible Nodes. ESP-NOW creates direct connections between supported Fusion devices without depending on a router.

These are local model-railroad connections. Internet access and cloud services are not required.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Setup and Long-Term Dependencies -->
<!-- Visual plan: Render the setup, dependency, and local-access comparison table from the Wireless Connectivity Planning Guide. -->
<!-- ===================================================== -->

(font-size: 18)

![contain](../images/06-wireless-dependencies.png)

```md
# Plan Beyond the First Connection
* BLE: select the intended Node in the app
* Wi-Fi AP: select the Node's local network
* Router Wi-Fi: maintain SSID and password
* ESP-NOW bridge: configure Node IDs in CDI
* LinkNow: start linking on both devices
```

> Setup effort and long-term dependencies are different decisions

<!-- Host -->
(voice: Sarah)

Is initial setup the only wireless planning concern?

<!-- Project author -->
(voice: Jack)

No. The planner should also ask what must remain available over time. BLE needs a compatible app and a nearby supported device, but no router. A Fusion Node in Wi-Fi Access Point mode creates its own local network, so the planner does not have to maintain household-router credentials in that Node.

Wi-Fi through a router creates a continuing dependency on that router, its network name, and its password. If those credentials change, the affected Fusion Nodes must be updated.

ESP-NOW also avoids a router, but replacement devices may need their identifiers updated or their LinkNow relationship repeated. These are manageable requirements, but they belong in the plan rather than being discovered later.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Fusion LinkNow -->
<!-- Visual plan: Create a simple LinkNow diagram showing a Fusion Node linking to a Node Bus Bridge and Wireless Display. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/07-linknow.png)

```md
# Fusion LinkNow
* Fusion-specific ESP-NOW pairing
* Start LinkNow on both intended devices
* Pairing completes automatically
* No GUI, Wi-Fi name, password, PIN, or confirmation
* Used by supported remote Fusion devices
```

> Similar simplicity to Bluetooth pairing, without a shared screen

<!-- Host -->
(voice: Sarah)

LinkNow is unique to Fusion. What problem does it solve?

<!-- Project author -->
(voice: Jack)

Some Fusion devices, such as a Node Bus Bridge or Wireless Display, do not share a configuration screen where a user can choose the other device. Fusion LinkNow solves that constraint.

Start LinkNow on both intended devices within 30 seconds. They discover and link automatically without a Wi-Fi name, password, PIN, device-selection screen, or additional confirmation. After linking, ESP-NOW carries their normal messages.

Node-to-node ESP-NOW CAN bridging is different. That relationship is part of the planned LCC network, so its bridge Node IDs are configured through CDI rather than LinkNow.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: One Mixed Layout -->
<!-- Visual plan: Create one layout diagram combining wired CAN, a wired Node Bus, router-independent BLE, ESP-NOW remote I/O, and a Wireless Display. -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../images/08-mixed-layout.png)

```md
# One Layout Can Mix Connections
* Wired CAN backbone
* Wired Node Bus between each Node and its Cards
* BLE for mobile CDI configuration
* Wi-Fi for browser administration
* ESP-NOW for remote I/O and display
```

> Choose each connection where it provides the clearest benefit

<!-- Host -->
(voice: Sarah)

What might a practical mixed layout look like?

<!-- Project author -->
(voice: Jack)

It might use a wired CAN backbone through the permanent equipment areas. Each area could use short wired Node Bus connections between its Node Card and I/O cards. A Windows laptop could use BLE for portable CDI configuration, while a browser reaches a Node through its local Wi-Fi interface.

A Node Bus Bridge could place remote I/O hardware near a distant yard, and a Wireless Display could provide movable status and buttons. Both could use ESP-NOW and LinkNow without depending on the household router.

That is the central planning idea: use each connection where it gives a clear practical benefit.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Closing -->
<!-- Visual plan: Show both planning-guide covers or title panels beside the Fusion logo. -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../images/09-connectivity-guides.png)

```md
# LCC Fusion: Modern Layout Automation
* Start with the layout need
* Keep connection types distinct
* Plan setup and long-term dependencies
* Mix wired and wireless where useful
* Use the detailed guides as the reference
```

> Plan the connection that fits each job

<!-- Host -->
(voice: Sarah)

What should a planner remember after this overview?

<!-- Project author -->
(voice: Jack)

Start with the layout need, not the acronym. Use wired communications for permanent hardware with practical cable routes. Use wireless where mobility, distance, or difficult construction makes it valuable. Keep CAN, USB Serial, Node Bus, Bluetooth, Wi-Fi, and ESP-NOW roles distinct.

Then plan the continuing dependency. Decide whether the connection relies on a router, a password, a supported app, a CDI identifier, or a LinkNow relationship.

The Wired Connectivity Planning Guide and Wireless Connectivity Planning Guide provide the detailed tables, diagrams, examples, and links needed to turn these choices into an installation plan.

<!-- Host -->
(voice: Sarah)

One layout, several practical connection choices, and no requirement to use the same method everywhere.

<!-- Project author -->
(voice: Jack)

Exactly. Choose the connection that makes each part of the railroad easier to build, configure, operate, and maintain.

