# Fusion Connectivity Production TODO

The narration, scene sequence, and initial visual set are drafted. Complete these production tasks before generating an MP4:

- Review the nine rendered diagrams in Typora and approve the visual content and presentation.
- Confirm every image remains readable with Narakeet's subtitle overlay during a preview.
- Replace the Wired and Wireless Connectivity Planning Guide URL placeholders after the revised pages are published.
- Add the related Hardware Architecture YouTube URL.
- Rerun the video-project validator after any script or image-path changes.
- Review narration timing and target a concise introductory episode.
- Generate an MP4 only after the content and visual review are approved.

## Planned Images

| File | Source or purpose |
| --- | --- |
| `01-fusion-connectivity.png` | Episode title and wired/wireless overview |
| `02-wired-or-wireless.png` | Combined opening decision tables from both planning guides |
| `03-wired-connections.png` | Wired connection roles from the Wired Connectivity Planning Guide |
| `04-can-network.png` | Wired CAN Network Mermaid diagram |
| `05-wireless-connections.png` | Wireless use-case diagrams from the Wireless Connectivity Planning Guide |
| `06-wireless-dependencies.png` | Wireless setup, dependency, and access comparison table |
| `07-linknow.png` | Fusion Node linking to a Node Bus Bridge and Wireless Display |
| `08-mixed-layout.png` | Example layout mixing wired CAN, Node Bus, BLE, Wi-Fi, and ESP-NOW |
| `09-connectivity-guides.png` | Closing slide with both planning guides and Fusion branding |

Editable SVG versions of all nine images are stored beside the PNG files. Run `generate_connectivity_images.ps1` from the episode's `src` directory after changing the generator.
