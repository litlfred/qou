# Results, round 2 (bean qou-djv9)

See `probe.out.json`. Verdicts as preregistered; nothing added afterwards.

* **R1 harmonic bond:** minimiser d = 3a, by construction (least squares = mean). Its normal equation is the
  mean-separation equation, so R1 is a second Reading, not a derivation: the corpus states no harmonic bond
  law in the separation. Lean: `SpacingIsHarmonicRestLength` (no instance) and
  `spacing_eq_three_range_of_harmonic` in `QOU/Nuclear/SpacingRoundTwo.lean`.
* **R2 self-consistency:** f(D) − D = a·e^{−x}(4(eˣ − 1) − x)/x, x = D/a; positive for every x > 0, limit 3a
  at x → 0 and 0 at x → ∞. No solution (scope b, invariant eˣ ≥ 1 + x; Lean
  `mean_separation_excess_pos`). The Reading d = ⟨r⟩₂ is the separation of two nucleons smeared about ONE
  point (f(0) = 3a), not about sites d apart.
* **R3 entropy volume:** (d/a)³ = 8√2·π·e³, d ≈ 8.94a. Excluded by the exact bound 8√2πe³ > 27 (Lean
  `entropy_cell_ne_three`).

Outcome: no candidate derives d = 3a from corpus premises. Scope (a) for this list; d = 3a stays a Reading.
