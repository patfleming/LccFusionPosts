# LCC Fusion: Building a Through Route with Logic

Private two-person podcast draft, 2026-10-06. Suggested series: PCB-to-Layout. Intended episode folder: `LccFusionPosts/podcasts/pcb-to-layout-series/through-interlocking-progressive/`, source under `src/`, illustrations under `png/`. This is a script and production plan, not a generated presentation or video. Planned duration: about 6-8 minutes, adjusted after narration preview.

Teaching purpose: Show how a model railroader can build larger event-driven automation from smaller interlocking examples, using existing requests and named logic results. Demonstrate route coordination without claiming this example implements locomotive driving. Use the catch phrase `LCC Fusion: Modern Layout Automation` on the opening slide.

## Slide 1 - One request, two interlockings

Purpose: Start with the layout problem. Caption: `One journey. Two protected locations.` Visual: Pat's combined AnyRail PNG, the A-to-B crossover path highlighted, continuing straight through the single turnout. Source: `Through-Interlocking-Progressive.md` and the new Configurator example.

(voice: Nelson)

Suppose a mainline train needs to pass through two interlockings. Normally, an operator might select the route at each location. Could one request start that whole sequence?

(pause: 0.4)

(voice: Harrison)

That's the idea behind Through Interlocking - Progressive - One Direction. A request starts a journey along the mainline. Logic requests the first route, checks whether that route is permitted, and requests the next route when the train reaches its approach.

This is LCC Fusion: Modern Layout Automation. We're showing how events and logic can coordinate a layout movement. This example handles route requests and permission checks. Controlling the locomotive's speed is a separate part of a complete autonomous system.

## Slide 2 - Start with two familiar examples

Purpose: Establish reuse. Caption: `Keep the local protection rules.` Visual: The two original track PNGs side by side, titled exactly `Crossover Interlocking - Single - One Direction` and `Single-Turnout Interlocking - One Direction`. Source: The two existing Configurator examples.

(voice: Nelson)

So we don't have to start over with the turnout protection and signals?

(voice: Harrison)

Right. The crossover already checks its protected area, its destination, and both turnout positions. The single-turnout example already checks its mainline path and confirms its turnout before displaying the appropriate signal.

Our new example builds on those local rules. It keeps the crossover routes and uses the Main route from the single-turnout example. The added logic coordinates the requests. Each interlocking still protects its own movement.

(voice: Nelson)

That makes the larger example easier to follow. I can understand each location first.

## Slide 3 - Why logic, rather than a timed sequence?

Purpose: Explain the conditional requirement. Caption: `A request is not permission.` Visual: A short flow diagram: Request -> Check clearance and points -> Permit, or Wait. Source: Scheduler firmware and Through permission calculations.

(voice: Harrison)

Fusion also has an Event Scheduler. One start event can produce a sequence of events with delays. That works when the sequence should follow time.

Here, a delay can't tell us whether a turnout has reached its position or whether the track ahead is clear. We need logic because the next action depends on actual conditions.

(voice: Nelson)

If the route isn't available, we wait for the conditions to change instead of assuming that a few seconds was enough.

(voice: Harrison)

Exactly. Sending a request and receiving permission are two different things.

## Slide 4 - Request the crossover

Purpose: Show how an event replaces operator button presses. Caption: `Request the crossover destination.` Visual: Configurator screenshot of ThroughActive, StartEdge, and SendCross, with the open overview comment. Source: New example's coordinator.

(voice: Nelson)

Let's follow the train from Main A across to Main B. What starts the crossover request?

(voice: Harrison)

A Through request activates the journey. It could be an event from a button or a badge setup that produces the configured event. SendCross sends the existing Main B destination request to the fully configured crossover. Its entrance is fixed on Main A.

That destination request selects the crossover from Main A to Main B. This small add-on contains ten coordinating statements. The complete crossover and single-turnout examples are configured separately first, and keep all their routes. Since both entrances are fixed, neither needs a separate entrance request.

The request pulses also prevent an unrelated detection update from repeatedly sending the same request.

## Slide 5 - Read a named result

Purpose: Explain composition through Reference IDs. Caption: `Calculate once. Use the result.` Visual: Screenshot of CrossLive, CrossApproved, and CrossPermitted. Highlight the Reference ID source fields, not raw Event IDs. Source: Earlier crossover assignments and coordinator.

(voice: Nelson)

This looks a little like calling a function and checking whether it returned true.

(voice: Harrison)

That's a helpful comparison. Here, the named results are local logic calculations. CrossLive references the crossover's CrossRequested and CrossReady results. CrossApproved references that result and CrossPoints. CrossReady and CrossPoints are names on existing local statements, so the add-on does not repeat their protection or point checks.

The Through logic can read those results by their Logic Reference IDs. It doesn't treat a signal command as proof that the track is safe. It checks the conditions that support the requested route.

There's no special approval message invented for this example. The permission comes from the named calculations already available in the combined configuration.

## Slide 6 - Progress to the next interlocking

Purpose: Distinguish remembered progress from current permission. Caption: `The next approach triggers the next request.` Visual: Combined PNG with the train at the single-turnout B1 approach; then screenshot of CrossPassed, NextDue, and SendMain. Source: Coordinator and single-turnout source example.

(voice: Nelson)

Now the train has permission at the crossover. Does it need both routes cleared before it starts?

(voice: Harrison)

For this progressive example, it requests the next route when the train reaches the next approach. The layout needs room for the train to stop before that next interlocking if permission isn't available.

CrossPassed remembers that the first step received permission. It doesn't say the crossover is still clear, and it doesn't prove that the train has physically passed it. Train detection at the next approach provides the progression trigger. The crossover's local protection continues working as the train occupies it.

At the single turnout, the entrance is already implied by the one-direction example. So we send its existing Main destination request. We don't add an extra entrance event that the local example doesn't use.

## Slide 7 - Permission at the single turnout

Purpose: Show a second application of the pattern. Caption: `Request Main. Check the path and points.` Visual: Screenshot of NextDue, NextEdge and SendMain beside the complete single-turnout Main and Siding groups. Source: New example.

(voice: Nelson)

Then it's the same kind of check at a different track arrangement.

(voice: Harrison)

Yes. SendMain uses the existing Main destination request. The complete single-turnout configuration supplies its MainSelected, MainClear and MainPoints checks and sets its own signal. Its Siding route also remains available. The Through add-on sends no turnout, relay or signal commands.

The local signal remains the authority for entering the second interlocking. We do not use a remembered earlier approval as current permission, and the Through coordinator does not drive locomotive speed.

Each interlocking continues to decide its own signal and protection. The Through example connects their request and checking steps into one journey.

## Slide 8 - Change the destination, keep the pattern

Purpose: Teach extension without promising one-field configuration. Caption: `Different exit. Matching permission check.` Visual: Crossover PNG with the straight Main A path highlighted; close-up of the overview's alternate-route comment. Source: Existing crossover Main A destination and its route checks.

(voice: Nelson)

What if I want the train to stay on the first mainline instead?

(voice: Harrison)

Use the crossover's Main A destination request and reference the selection, clearance and point results for that straight path. This example uses the Main B destination and the existing crossover results. The next approach must connect to the selected exit.

The coordinating pattern remains the same. The route-specific request and check change together. And the next approach detector must be on the path the train will actually take.

(voice: Nelson)

So it's a pattern I can follow, not a claim that changing one event automatically fits every layout.

## Slide 9 - Build a journey from local examples

Purpose: Reinforce the practical benefit and show comments. Caption: `Start small. Connect the next protected location.` Visual: Example Library showing the two source examples and the Through example; the open coordinator comment. Source: `src/example-info.json` and the new example.

(voice: Harrison)

That's the useful part of the Visual Configurator. We can explain a local movement, name the results we need, and use them in the next layer of logic. The comments make the purpose and the sequence visible beside the blocks.

For another layout, identify the route request at each location, the conditions that permit that route, and the detector that tells you when to request the next one. Keep the local protection rules in charge of each movement.

This configuration demonstrates one journey at a time. A Journey End event resets its coordinator before the next run; it doesn't cancel or release the local routes. Multiple trains and locomotive driving need their own established controls.

(voice: Nelson)

Two local examples become the building blocks for one larger automation example. That's a practical way to see what Fusion logic can do.

## Production notes

- Narration is sequential Nelson/Harrison dialogue. Keep normal voice speed; preview pronunciation of LCC, NX, and Logic Reference ID before production. Do not read the raw Event IDs aloud.
- Capture screenshots from the maintained Configurator after refreshing its Example Library and inserting a fresh copy. Use close-ups with large text; do not put the 10 coordinating statements on one slide.
- On-screen titles use the actual library filenames. Explain CrossPassed as remembered permission, never as physical traversal detection.
- Script technical claims describe source implementation and simulation. Before presenting it as a hardware demonstration, validate the actual route configuration, detectors, relays, stopping room, and train controls.
- No new Visual Installer example is needed. Do not show an invented combined hardware assembly as an implemented Installer example.
- Add a verified documentation/video link and the established AI-assisted narration notice when producing the public article. Keep this draft private; no publication or generated-media readiness is implied.

## Diagram and screenshot checklist for Pat

| Asset | What to show |
| --- | --- |
| Combined AnyRail PNG | Single crossover, then single turnout; left-to-right A-to-B crossover, then Main through the single turnout; next B1 approach and stopping point; distinguish local duplicate B/T/S labels |
| Existing crossover PNG | A-to-B crossover route, with a second highlighted version for straight Main A |
| Existing single-turnout PNG | Main route, local B1-B5, T1, and entrance signal |
| Request/permission diagram | Request -> local route check -> permitted or wait; separate detection arrow leading to next request |
| Request screenshots | Through request, SendCross destination request, SendMain destination request, and the open explanatory comment |
| Permission screenshots | CrossLive/CrossApproved and their local Reference ID sources; the complete single-turnout Main and Siding groups |
| Progress screenshot | CrossPassed, NextDue, NextEdge, SendMain; caption states remembered step, not continuing authority |
| Library screenshot | Both source examples and Through Interlocking - Progressive - One Direction |

Suggested media names under the episode `png/`: `through-interlocking-progressive-one-direction.png`, `crossover-main-a.png`, `crossover-a-to-b.png`, `single-turnout-main.png`, `request-and-permission.png`, `through-requests.png`, `through-permission.png`, `through-progress.png`, and `example-library.png`. These are planned filenames, not claims that assets exist.
