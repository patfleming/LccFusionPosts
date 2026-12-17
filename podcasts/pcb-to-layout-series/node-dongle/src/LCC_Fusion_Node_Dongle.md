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

An LCC Fusion Node Dongle is a quick, inexpensive way to progress from a first LCC device to a working layout automation system. Fusion provides an ESP32-S3-GEEK hardware option and a removable ESP32-P4 hardware option for the same Node Dongle role.

In this PCB-to-Layout episode, I follow that complete path. The selected solution firmware supplies a preconfigured CDI and software Button Groups. LCC Fusion Desktop provides the Administrative Console, CDI Configuration, and software buttons. A Fusion Node Bus Bridge then connects the dongle wirelessly to remote I/O Cards.

You will learn how to confirm startup, understand the ready-made sample, operate it with software buttons, and expand it into a functional layout system with minimal initial hardware, time, and expense.

Node Dongle Installation Guide:
[Add guide URL]

LCC Fusion Desktop Guide:
[Add guide URL]

Related video - Fusion Connectivity:
[Add YouTube URL]

LCC Fusion Project Documentation:
https://tinyurl.com/LccFusionDoc

AI-Assisted Production Notice:
This video uses AI-generated host and author narration based on the author's guidance, experience, and technical material.
This approach ensures the information is clear, consistent, and easy to update as the LCC Fusion Project evolves.
All technical content and project decisions are fully human-authored.
-->

<!-- Draft status: content draft only. Visual review, publishing links, and MP4 generation remain open. -->

<!-- ===================================================== -->
<!-- Scene: A Quick Way To Start -->
<!-- ===================================================== -->

(font-size: 20)

```md
# From One Dongle To A Working Layout
* Install a solution firmware variant
* Open its preconfigured CDI
* Operate it with software buttons
* Add remote I/O through a Node Bus Bridge
* Finish with working LCC automation
```

> A simple on-ramp to LCC and automation

<!-- Host -->
(voice: Sarah)

Can someone begin with one small LCC device and finish with a useful layout automation system, without first buying and wiring a complete cabinet of hardware?

<!-- Project author -->
(voice: Jack)

The LCC Fusion Node Dongle is designed for exactly that purpose. Start with an inexpensive dongle and install a solution firmware variant. The firmware includes a preconfigured CDI with Button Groups matched to the sample, so the first experience begins with something understandable and operable instead of an empty configuration.

LCC Fusion Desktop then provides three main functions. The Administrative Console explains what the Node is doing. CDI Configuration shows how the solution is set up. Software buttons operate the sample and start its configured automation. Add a Node Bus Bridge and remote I/O Cards, and that small starting point becomes a functional layout system.

This episode follows that whole story, from first power to working LCC automation, with minimal initial effort, time, and expense.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Three Desktop Functions -->
<!-- ===================================================== -->

(font-size: 20)

![contain](../png/lcc-fusion-desktop-three-functions.png)

```md
# Three Functions, One Easy On-Ramp
* Administrative Console
* CDI Configuration
* Software Buttons
```

> Configure. Administer. Operate.

<!-- Host -->
(voice: Sarah)

Why are these three Desktop functions so important to someone just getting started?

<!-- Project author -->
(voice: Jack)

Because together they remove three common first-day obstacles. The Administrative Console replaces guesswork with clear startup, setup, test, and troubleshooting messages. CDI Configuration presents the complete solution in editable groups and fields. Software Button Groups provide immediate controls for signals, turnouts, lights, sounds, and automation through their configured LCC Event IDs.

The solution firmware ties all three together. Its CDI already describes the sample, and its Button Groups already contain useful names, labels, and Event IDs. A new user can first see that the Node is healthy, then understand its configuration, and then operate it. That quick success creates a much easier on-ramp to both LCC and layout automation.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Two Dongle Options -->
<!-- ===================================================== -->

(font-size: 19)

```md
# Two Node Dongle Options
* ESP32-S3-GEEK
* Small USB-A device with built-in LCD
* P4-Node Dongle: Waveshare ESP32-P4-WIFI6
* USB-C to USB-A adapter and small case
* Move the P4 module into a P4-Node Card
```

> Start with a dongle; reuse the P4 module later

<!-- Host -->
(voice: Sarah)

Is the ESP32-S3-GEEK the only Node Dongle option?

<!-- Project author -->
(voice: Jack)

Fusion has two Node Dongle choices. The ESP32-S3-GEEK is a compact USB-A device with a built-in LCD. Its screen provides the Node and BLE readiness workflow shown in this episode.

The second option is the P4-Node Dongle based on the Waveshare ESP32-P4-WIFI6 module. With a USB-C to USB-A adapter and a small 3D-printed case, that module serves as a higher-capability dongle. Later, the user can remove it from the case and install the same controller module in Fusion's P4-Node Card.

That creates a useful upgrade path. A user can get started with Fusion before purchasing or assembling the P4-Node Card, then reuse the main controller instead of replacing it. Both dongles provide the same quick-start concept, while the ESP32-S3-GEEK supplies the built-in status display demonstrated here.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Power And Status -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../png/lcc-fusion-node-dongle-status-display.png)

```md
# Power It And Check Two Services
* Computer USB port or USB power supply
* Fusion Node: Started
* BLE SLCAN: Ready
* Run LCC Fusion Desktop
```

> Two green readiness messages mean continue

<!-- Host -->
(voice: Sarah)

What does someone need to do before opening the Desktop tool?

<!-- Project author -->
(voice: Jack)

Plug the dongle into a computer USB port when you want power and a direct Administrative Console connection. Or use any suitable USB power port when you want wireless placement.

Then check the small four-line display. The first line identifies the LCC Fusion Node Dongle. The two middle lines are the service checks. Fusion Node: Started means the Node firmware reached its ready state. BLE SLCAN: Ready means the wireless LCC connection is available. The final line gives the next step: Run LCC Fusion Desktop.

If either service did not start, the display changes to Node: Not Ready or BLE SLCAN: Not Ready. The small screen reports the result. The Desktop Administrative Console explains the cause.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Test Configurations In The Desktop -->
<!-- ===================================================== -->

(font-size: 19)

```md
# Start Testing Fusion Configurations
* Select the BLE SLCAN Adapter
* Discover the Node Dongle
* Load its solution-focused CDI
* Try its preconfigured Button Groups
* Review Administrative Console messages
```

> Understand and operate a complete sample first

<!-- Host -->
(voice: Sarah)

Why is the dongle especially useful during the first stages of a Fusion project?

<!-- Project author -->
(voice: Jack)

It gives us a working Node and a complete sample before layout hardware is installed. Open LCC Fusion Desktop and choose the BLE SLCAN Adapter in the CDI Configuration Tool. The Desktop discovers the dongle directly, without Windows Bluetooth pairing or a Bluetooth COM port.

After selecting the dongle's Node ID, we can load its solution-focused CDI and explore the features already configured for the example. Its named Button Groups provide software buttons aligned with that sample. Those buttons send their configured Event IDs to operate layout functions or start and stop automation.

The Administrative Console shows startup messages and provides the normal Fusion Serial I/O commands and Node Card menu. It can connect through USB or through the dongle's supported BLE administrative connection. This creates a useful test bench with only the dongle and the Desktop application, while the same configuration and buttons remain useful as the system expands.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: One Useful Mode Button -->
<!-- ===================================================== -->

(font-size: 20)

```md
# One Button, Three Actions
* Short press: rotate the display
* Hold 5 seconds: start LinkNow
* Hold 10 seconds: reset saved CDI
* Restart after a CDI reset
```

> Rotate, link, or reset

<!-- Host -->
(voice: Sarah)

What does the Mode button add to this small device?

<!-- Project author -->
(voice: Jack)

A short press rotates the display text 180 degrees. That keeps it readable whether the dongle is plugged into the left or right side of a computer.

Hold the button for five seconds to start Fusion LinkNow. A ten-second hold clears the saved CDI configuration. Restart the dongle afterward so it rebuilds the configuration from the firmware defaults.

The ten-second action passes the five-second LinkNow point first. When a reset is intended, continue holding until the reset completes.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Expand Through Fusion Wireless -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../png/05-wireless-connections.png)

```md
# Start Small, Then Expand Wirelessly
* BLE connects LCC Fusion Desktop
* ESP-NOW reaches a Node Bus Bridge
* Remote Node Bus Hubs hold I/O Cards
* Wireless Displays provide status and buttons
```

> The dongle is an on-ramp, not a dead end

<!-- Host -->
(voice: Sarah)

Does either dongle direction remain only a configuration test device?

<!-- Project author -->
(voice: Jack)

No. This is where the overall Fusion wireless design becomes important. Both Node Dongles connect to LCC Fusion Desktop for portable administration and configuration. ESP-NOW connects the Fusion Node to a Node Bus Bridge. The bridge plugs into a powered remote Node Bus Hub beside supported Fusion I/O Cards.

The dongle continues to own the LCC Node, CDI configuration, Event IDs, and layout behavior. The Node Bus Bridge carries card commands and responses wirelessly. A Wireless Display can also become part of the system for portable status and layout-control buttons.

This episode focuses on the simple progression from first power to a useful Node. The separate Fusion Connectivity episode explains the broader BLE, Wi-Fi, ESP-NOW, LinkNow, CAN, and Node Bus choices in detail.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Link Remote Devices -->
<!-- ===================================================== -->

(font-size: 19)

![contain](../png/07-linknow.png)

```md
# Add A Node Bus Bridge
* Start LinkNow on both devices
* Use the 30-second pairing window
* Configure remote card bus and address
* Enter the Remote I/O LinkNow ID
* Test each I/O Card normally
```

> Remote I/O without a Node Bus cable back to the dongle

<!-- Host -->
(voice: Sarah)

How does the first configuration test grow into control of real layout devices?

<!-- Project author -->
(voice: Jack)

Install a Node Bus Bridge and supported I/O Cards in a powered remote Node Bus Hub. Start LinkNow on the dongle and the bridge within thirty seconds so they can find each other.

Then use the dongle CDI to configure each remote card's Card Communications Bus, Card Communications Address, and Remote I/O LinkNow ID. Restart after changing the remote card communication settings, then use the normal card-specific test procedure.

The result is a full Fusion Node that began as a small configuration test device and expanded wirelessly to real inputs and outputs around the layout.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Troubleshoot From The Console -->
<!-- ===================================================== -->

(font-size: 19)

```md
# If A Service Is Not Ready
* Open the Administrative Console
* Prefer USB if BLE did not start
* Restart while the console is connected
* Read messages from the beginning
* Correct the first reported error
```

> The LCD reports status; the console explains the cause

<!-- Host -->
(voice: Sarah)

What should someone do if one of the readiness messages reports Not Ready?

<!-- Project author -->
(voice: Jack)

Use the LCC Fusion Desktop Administrative Console to review the detailed startup messages. If BLE did not start, connect the dongle through a data-capable USB connection because wireless administration may also be unavailable.

Connect the console first, then restart the dongle. That captures the complete startup sequence. Begin with the first reported error, correct it, restart again, and confirm that both display messages now report ready.

(pause: 0.8)

---

<!-- ===================================================== -->
<!-- Scene: Closing -->
<!-- ===================================================== -->

(font-size: 20)

```md
# LCC Fusion: Modern Layout Automation
* Choose the S3 or P4 path
* Begin with a preconfigured solution CDI
* Configure, administer, and operate in the Desktop
* Use software buttons for layout automation
* Expand to remote devices wirelessly
* Learn the full design in Fusion Connectivity
```

> A quick start that can grow into a layout Node

<!-- Host -->
(voice: Sarah)

What should a new Fusion user remember about the Node Dongle?

<!-- Project author -->
(voice: Jack)

It is a quick way to get started. With the ESP32-S3-GEEK hardware option, power it, confirm the Node and BLE readiness messages, and run LCC Fusion Desktop. You can immediately review the Administrative Console, load a preconfigured solution CDI, and operate its sample through software Button Groups.

The P4-Node Dongle extends that idea with a controller that can later move into the P4-Node Card. Both paths support the same principle: start with a small, approachable Fusion Node, then expand or reuse the hardware as the layout grows.

When you are ready to expand, Fusion wireless options connect the same Node to a Node Bus Bridge, remote I/O Cards, and a Wireless Display. The Node Dongle Installation Guide provides the detailed steps. The Fusion Connectivity episode explains how all of those wired and wireless connections fit together.

<!-- Host -->
(voice: Sarah)

Start with one small working Node, use its ready-made solution to learn Fusion, operate it from the Desktop, and add remote layout hardware when you are ready.

<!-- Project author -->
(voice: Jack)

Exactly. The Node Dongle makes the first step simple, and the Desktop turns that first step into configuration, administration, layout operation, and automation.
