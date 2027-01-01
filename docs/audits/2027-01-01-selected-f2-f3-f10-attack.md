# Attack on named choices F2, F3 and F10 (January 1, 2027)

Carl (2027-01-01 20:01Z): "keep working. make sure some one is queued to attack all". This note covers the three
named choices given to the thread "Derive why flavour picks conductor 7": the seesaw exponent 14 (F2), the neutrino
mass ratio rule k = −1 (F3) and the neutrino mixing version (F10). For each, the aim is to derive it, prove it
independent with two models that differ only there, or cut it to a smaller choice. No alternative is chosen by its
miss, nothing is adopted, and no label changes here.

## F2, the seesaw rung k_R = 14: independent, and cut to one premise field (new, Lean)

`F2F6SeesawCeilingAndMultipletPremise` fixes k_R = 14 (`f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone`).
New file `QOU/StandardModel/F2SeesawRungIndependence.lean`:

- `rung_free_without_maximality`: from any instance of the premise, for every j ≤ 7 the data
  (A_R w^{7−j}, M_R w^{14−2j}) at rung 2j satisfy every field except `maximal_even_termination`, and that field holds
  at rung 2j exactly when j = 7. The Majorana bilinear forces the rung to be even and the Bring pole bound forces it
  to be at most 14; nothing else in the premise mentions the rung.
- `two_models_rung_twelve_and_fourteen`: hence two models, at rung 12 and at rung 14, that differ only in the rung
  and the masses tied to it.
- `model_premise`, `model_two_rungs`: the premise is not vacuous. Over ℚ at the rational test point q = 11099/10000
  (inside the Bring window (q² − 1)q¹⁴ < 1 < (q² − 1)q¹⁵; a test point only, not the pinned q₀) the full premise
  holds, so both models exist concretely.

So F2 is exactly the rule "take the largest even pole-safe rung", the field `maximal_even_termination`. The other
premises leave k_R ∈ {0, 2, …, 14}. Route (d) for everything but that field: it does not follow from them. Axioms
propext, Classical.choice, Quot.sound; compiles on Lean v4.35.

## F3, the ratio rule k = −1: already cut in Lean to a well-posedness premise

`F3BringDoubletMeanSelection` (now in MathlibContrib, `MathlibContrib.Algebra.Order.F3BringDoubletMeanSelection`)
proves, over the whole family r_k = 4u((4 + u)/4)^k with u = h², k ∈ ℤ: k = −1 is the only member that is strictly
increasing and bounded on u > 0 (`f3_well_posedness_iff_k_neg_one`: `F3LadderWellPosednessPremise R k` holds iff
k = −1; the premise has no global instance). Every k ≥ 0 is unbounded, and every k ≤ −2 fails monotonicity. So F3 is already cut to that premise,
which is a rule stated without data. The selected-rows map and ACCURACY footnote [76] still describe F3 as "adopted
after three candidates were compared with data"; that describes how it was first picked, not the present cut. At
the single value q₀ every k is consistent with the other premises (the module says so), so the premise is not
derivable from them: it is a statement about the whole q-family, which one q₀ cannot test.

## F10, the mixing version: four parameters already proved free; the octant pair is the remaining choice

`F10ChargeRuleFreedom` (MathlibContrib) proves, under the single-step ℤ/5 rule, that rephasing, generation reversal
and CP single out only real relative phases, that the main F10 point has a non-real one, and that all four real
parameters of (z₁₂, z₂₃) are physical. So the rule fixes only the shape: the four parameters are free (route (d)).
The octant dichotomy (`pmns3_atmospheric_octant_dichotomy`: upper octant iff |z₁₂|² < 2 Re z₂₃) and the 2–3 flip
identity (`f10_skew_cayley_23_octant_flip_identity`: z₂₃ → −z₂₃ flips the sign across sin²θ₂₃ = 1/2) give the two
branches as two models that differ only in the sign of Re z₂₃; which one is shown was decided by the reactor angle.
That choice remains open: no premise fixes the sign. The flip z₂₃ → −z₂₃ is the diagonal rephasing diag(1, 1, −1) of the
charged leptons, which preserves the single-step support rule, so both signs are models of the rule. It also moves the
reactor angle (`pmns3_reactor_transfer_exact`: |u_e3|² = 4|z₁₂|²((1 + Re z₂₃)² + (Im z₂₃)²)), which is why matching the
reactor angle picked a branch; that is a choice by data, so both branches should be shown until a rule stated without
data fixes the sign.

## Net effect on the count

No choice is removed. F2 is now proved independent of the other premises and reduced to one field; F3 and F10 are
already reduced in Lean, and the map's "open" entries for them should point to those reductions.
