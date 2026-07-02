<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Hydraulophone

Status: V5 L1 concept packet; not fabrication-ready.

Private V5 concept packet for a hydraulophone: a water-jet acoustic organ where
pressurized water flows through finger-hole or key-controlled jets and the
player shapes sound by interrupting or redirecting the water stream.

## Concept Boundary

This packet is a design study only. It does not contain fabricated dimensions,
DXF coordinates, jet diameters, pressure values, bore geometry, hole spacing,
tuning targets, reservoir design, pump specifications, valve geometry, or
fabrication instructions. All acoustic, hydraulic, ergonomic, and safety values
are `pending_measurement`.

## Core Mechanism

- A water supply feeds controlled jets or apertures.
- Player fingers or a future key mechanism interact with water jets rather than
  dry air columns.
- Sound production depends on water-jet interruption, flow modulation, resonant
  cavities, and hydraulic/acoustic coupling.
- The engineering focus is safe water handling, repeatable jet behavior,
  non-slip playability, drainage, sanitation, and keeping electronics away from
  wet zones unless separately reviewed.

## Packet Map

- `design.md` - mechanism concept, subsystem boundaries, and measurement gates.
- `bom.csv` - estimated parts classes only.
- `decision-record.md` - decisions, open questions, and promotion gates.
- `visual-output-register.csv` - V5 authority register; every row is
  `concept_only` or `pending_measurement`.
- `cad/mcp-session-log.md` - QMD and provenance stub; no MCP/CAD session run.
- `sourcing.csv`, `cut-list.csv`, `validation.csv`, `risks.md`,
  `drawing-brief.md` - V5 baseline scaffolds; every row/section is TBD or
  `pending_measurement` pending a selected reference architecture.
- `evolution/` - evolution-pipeline Stage 0 intake: master manifest,
  design-intent, and revision register (Gate A not applicable yet).

## Readiness

L1 means the repo captures intent, mechanism boundaries, risks, and missing
evidence. Promotion to L2 requires measured or selected hydraulic/acoustic
reference targets, a reviewed water-loop safety plan, a testable jet/cavity
coupon plan, and an authority register for any future visual, CAD, Wolfram, or
fabrication artifacts.
