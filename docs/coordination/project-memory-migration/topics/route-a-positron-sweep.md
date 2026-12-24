---
name: route-a-positron-sweep
description: Route A sweep (bean qou-nt10, PR 11768): positron = dual-weight word, mirror = T; open Lean follow-up
metadata:
  type: project
---
- PR 11774 (Route A + sweep) MERGED 2026-12-05 09:54Z. Owner ruled 09:52Z "Whole weight (T3, B, Y)": the dual flips T₃, B, Y together; ruling row in PR 11787.
- Old: PR 11768 was stacked on 11720. It rewrites about 30 blocks: the positron is σ₀σ₁σ₀ with dual weights, and the mirror word is the time-reversed electron e⁻_T. Thread cmsg_011bkBLBMGfXd4kzKFRJBWKuAiyMbSjPi3TTnr1pxcZy38.
- Finding: the dual must act on the WHOLE strand weight (T₃, B, Y). If only T₃ is dualised, the positron gets charge 0 and anti-up gets −1/3. Probe: computations/probes/named-choices/route_a_dual_weight_charges.py. def:antiparticle now says "whole weight"; owner to confirm.
- Open follow-ups:
  - DONE: PR 11788 merged 10:33Z (Lean `antiparticle` = weighted dual map, `timeReversal`, `electronTimeReversed`). PR 11798 merged 10:33Z (user tap "Reword both blocks"): prop:antiparticle-crossing-reversal retitled "Crossing reversal is time reversal", electroweak-triplet block reads crossing reversal as T. Still keyed to crossing sign: `Composites.Meson.positive` (π⁻/K⁻); user said leave it alone.
  - DONE: conj:p-from-braid-mirror reworded (PR 11826 merged 10:38Z, issue 11821): mirror = time reversal, not parity; bar = P·C·T withdrawn. Open tension recorded in the block: prop:t-from-trace-cyclicity also names word reversal T.
  - RESOLVED (owner card 10:49Z, option A; PR 11835, issue 11834): T = braid inversion β↦β⁻¹. Crossing reversal (Lean `crossingReversal`, the mirror) and word reversal (`orientationReversal`, block prop:t-from-trace-cyclicity retitled, label kept) are commuting factors of it; crossing reversal = T on every Markov trace and on palindromes (electron). Lean QOU/BraidsAndKnots/TwoTimeReversals.lean.
  - The quark rows still keyed to crossing sign are outside this bean.
- Audit: docs/audits/2026-12-05-route-a-positron-mirror-sweep.md. Related: [[chirality-markers]]
