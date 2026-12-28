---
# qou-bh2a
$schema: bean/1.0.0
title: 'Formalise in Lean the cited result prop:bring-harmonic-area-ratio (provedIn martelli2016)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
parent: qou-pcit
created_at: 2026-12-28T01:15:00Z
updated_at: 2026-12-28T01:15:00Z
targets:
    - 'prop:bring-harmonic-area-ratio'
---

Block `prop:bring-harmonic-area-ratio` (folio/quantum-observable-universe/predicted-spectra/bring-harmonic-area-ratio.ts, PR #20785) is provedIn `martelli2016` (Prop. 6.1.6 and Prop. 6.2.13), with Hodge's theorem as in `farkas-kra1992` Sec. III.2. Owner card 2026-12-28 01:04Z, "Cite a textbook".

Its earlier Lean reference `QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq` defines `betti1 g := 2*g` and `areaP p g := 4*p*(g-1)`, so it restates its definitions and proves no geometry.

## Done when

A Lean theorem (no `sorryAx`) proves, for a closed hyperbolic surface of genus g >= 2, that the first Betti number is 2g and the area is -2 pi chi, without taking either as a definition, and the block points its `lean.ref` at it with a passing `proof-narrative-lean-equiv` attestation. Check first whether `QOU/Core/Cech/TriSurface.lean` (discrete Gauss-Bonnet) can be reused.
