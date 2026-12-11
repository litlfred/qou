# F15d addendum pre-registration: the resistance drop as the mechanism (both drives, barrier)

Owner, verbatim (relayed by the lead, ~09:53Z): *"can only lower the effective resistance.---> dont
we need that -- to give the energy needed to jump out of local minimal, was corpus discussion
abiut on brings vs/ surface..."*. Nothing is adopted (#10604); existing text is cited (#10637).

**Disclosure.** A short exploratory scan of the voltage-drive ratio (one- and two-component
Stieltjes resistances, mpmath) ran BEFORE this file was written. It suggested `Δ_A/Δ_2 ≤ A − 1`.
Hypothesis V3 below states that bound, so it is not blind. It is decided by the Lean proof, not by
the scan.

## The corpus discussion cited

- **Collision barriers.** `docs/audits/2026-11-28-collision-tunnelling-landscape.md` with
  `ToricConicOpt/CollisionBarrier.lean`: a transition is allowed iff `E ≥ gap`
  (`allowed_iff_gap_le`), and more energy never forbids a transition (`allowed_mono`).
- **"brings vs/ surface".** Read as Bring's curve Σ₄ versus a planar surface (the lead's correction, 13:58Z); the corpus discussion is
  `docs/audits/2026-11-29-bring-icosahedral-volume-options.md`. It quotes the owner: *"go up and
  down to lower levels of q... Expanding outward at the same time as we refine inward"*. The
  lead's alternative, the aether brane (bulk versus surface energy, `qou-model-rulings`), is
  recorded as a second reading. Which one the owner meant is a question for a card.

## Hypotheses

- **C1 (current drive, derived positivity).** The energy released on joining is
  `I²(R_sep − R_joined) ≥ 0` for both the one-port and the two-port reading, and it is
  nondecreasing in the coupling. Pass = Lean.
- **V2 (voltage drive, opposite sign).** `V²(1/R_joined − 1/R_sep) ≥ 0`: the absorbed power
  rises on joining. Pass = Lean.
- **V3 (voltage ratio).** For a rank-one coupler (a single-site glue), Sherman–Morrison gives
  `R(y) = R0 − yα/(1 + yβ)` with `α ≤ R0β` (Cauchy–Schwarz). Then the one-port voltage binding
  satisfies `Δ_A ≤ (A − 1)Δ_2`. Pass = Lean: the Sherman–Morrison bridge, Cauchy–Schwarz and the
  scalar bound.
- **M (chart mapping, structural).** The stretch / S chart rules that binding raises the bound
  resistance. Rayleigh forces the cushion's `R_eff` down on joining (`cushion_kappa_le_one`). So if
  the chart's `R̂` were the cushion's `R_eff`, the stretch sign could never hold. The cushion
  matches the opposite orientation, the D-type sign. Stated, not adopted.
- **B (barrier reading).** With the released energy `E_rel(c)` as the collision energy, more
  coupling never forbids a transition (monotonicity together with `allowed_mono`). The observable
  is a transition threshold or allowedness, not the binding energy. Bridging the real-valued
  `E_rel` to the integer heights of `CollisionBarrier` needs a unit, which is a choice. No
  observable is derived.
- **Size.** Every ratio bound (current drive: ≤ 2 and 3; voltage drive: ≤ A − 1) is far below
  the AME `12.72`. So no unit can reach ⁴He at 28.3 MeV while ²H stays at 2.22 MeV (comparison
  only).
