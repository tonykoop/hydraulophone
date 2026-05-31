<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# MCP Session Log

V5 provenance stub for the hydraulophone L1 packet.

## Step 0 QMD

| Date | Command | Result | Notes |
| --- | --- | --- | --- |
| 2026-05-30 | `qmd search "hydraulophone water jet acoustic organ pressurized water finger holes" -c instrument-builds` | unavailable | Search failed locally because sqlite-vec was unavailable: unable to open database file. No QMD output was used as fabrication, CAD, dimension, pressure, flow, tuning, or safety authority. |
| 2026-05-30 | Wolfram source authored by hand | completed | Added `hydraulophone-starter.wl` and `wolfram/hydraulophone-wolfram-model.wl`. No MCP, Wolfram Desktop, Wolfram Cloud, hydraulic simulation, CAD, or CAM session was run; source is reference_only and not fabrication authority. |

## External Tool Sessions

| session_id | tool | input_authority | outputs | role | authority_result | review_status | notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| none-2026-05-30 | none | User prompt concept: water-jet acoustic organ with pressurized water through finger-holes driving sound. | `README.md`, `design.md`, `bom.csv`, `decision-record.md`, `visual-output-register.csv`, `cad/mcp-session-log.md` | l1_concept_packet | concept_only | self_checked | No MCP, CAD, image, audio, Wolfram, hydraulic simulation, acoustic model, or CAM tool generated artifacts. |

## Authority Notes

- No fabricated dimensions, DXF coordinates, jet geometry, pressure values,
  flow rates, bore geometry, finger-hole layout, pump specifications, tuning
  values, resonator geometry, or acoustic response data were created.
- All future CAD, drawings, templates, pressure/flow tables, pump choices,
  acoustic models, and safety notes must trace to measured references, reviewed
  design tables, or explicit prototype tests before promotion beyond L1.
