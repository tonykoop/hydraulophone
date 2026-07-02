# Design Intent — hydraulophone rev A

- Master CAD: none yet (L1 concept packet; scad is optional at this level). Governing document: `design.md` (sha256: 5fe8a922a9c60cd05f1f691b78dc0b17e7d3aa78ad8f6512329e415c327e7607). No design-table workbook exists for this repo.
- Function: A water-driven acoustic instrument — pressurized water exits playable jets/apertures; the player covers, uncovers, interrupts, or redirects jets to change the hydraulic state and sound. Acoustic mechanism is `pending_measurement` (candidates: flow interruption, water/air cavity excitation, edge interaction, turbulence noise, coupled resonators — none validated). Not a dry pipe organ or generic fountain.
- Environment: wet, pressurized-water system; requires supply/relief/shutoff/filter/drain, splash containment, sanitation, and electrical isolation from any pumps/sensors/lights before public interaction.
- Target qty: TBD (no prototype architecture selected). Deadline: TBD. Budget/unit ceiling: TBD.

## Critical dimensions (carry tolerances)

| Feature | Nominal | Tolerance | Why critical | Source |
| --- | --- | --- | --- | --- |
| Water supply/pressure | pending_measurement | design review before any live test | safety (spray/leak/unstable handling) | design.md Water Supply And Pressure Control (measurement_required) |
| Jet/aperture geometry | pending_measurement | single-jet coupon before family claims | acoustic response, playability | design.md Jet And Finger-Hole Interface (measurement_required) |
| Resonator/acoustic coupling | pending_measurement | acoustic coupon separating water-noise from resonance | tone vs. noise | design.md Acoustic Coupling (measurement_required) |
| Drain capacity/route | pending_measurement | maintenance review | prevents splash/flooding | design.md Drainage And Splash Control (measurement_required) |
| Frame service access | pending_measurement | inspection/cleaning/drying without destructive disassembly | maintainability | design.md Frame And Service Access (measurement_required) |

All rows are `pending_measurement`; none has a nominal value yet — this table exists to name the gates, not to claim dimensions (per honesty rules, no dimension may be invented).

## Incidental (free for DFM)

- Aesthetic/mood styling of concept imagery, decorative frame finish — none of which may become a source for jet geometry, pressure, flow, or resonator geometry (design.md Authority Boundary).

## Must-nots (DFM may never violate)

- Do not infer jet geometry, pressure, flow rate, bore, hole spacing, tuning target, or resonator geometry from concept images, prose, memory, or external examples (design.md Authority Boundary).
- Do not introduce electronics, pumps, sensors, or lights near water without a separate electrical-isolation safety review (design.md Risks).
- Do not treat any future concept image as CAD/DXF, pressure, flow, or fabrication authority.
- Do not promote past L1 until a safe water-loop plan, single-jet coupon, player-interface test, acoustic coupon, maintenance review, and safety review all exist (design.md Measurement Gates).

## Material intent

- Not yet specified — no reference architecture selected (decision-record.md Open Questions). bom.csv carries estimate-class-only item rows (water supply, pump, relief, filter, jets, resonator, drain, splash guards, frame, sanitation supplies), all `pending_measurement`.

## Stage status

Stage 0 intake complete 2026-07-01. Gate A (Alpha shop compile) NOT applicable — this repo has no CAD master or design table to compile; it remains a design study per design.md and decision-record.md.
