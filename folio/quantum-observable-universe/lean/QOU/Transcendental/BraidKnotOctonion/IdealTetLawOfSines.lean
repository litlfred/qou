/-
  The law of sines for an ideal tetrahedron: `‖z‖ = sin θ₂ / sin θ₃`.

  Bean `qou-kmmr`, third increment — the crux of the **radial reduction** that
  takes Kummer's identity from `|z| = 1` to general `z`.

  ═══ WHY THIS IS THE KEY LEMMA ═══

  Kummer for general `z` looks like it needs a genuine two-variable argument
  (`dD = log|z| d arg(1−z) − log|1−z| d arg z` against
  `dΛ(θ) = −log|2 sin θ| dθ`).  It does not — it reduces to **one** variable, by
  fixing `arg z` and varying `|z|` along a ray.  Along such a ray:

  * `θ₁ = arg z` is **constant**, so `Λ(θ₁)` contributes nothing;
  * `θ₁ + θ₂ + θ₃ = π` (`tetAngles_sum_eq_pi`) then forces `dθ₃ = −dθ₂`;
  * so `d/dr (Λ(θ₂) + Λ(θ₃)) = log(sin θ₃ / sin θ₂) · dθ₂/dr`;
  * and on the dilogarithm side `d/dr D = −log r · dθ₂/dr`.

  Those two agree **iff** `r = sin θ₂ / sin θ₃`, which is exactly this file.  The
  basepoint `r = 1` is then supplied by `KummerDilogHalf.kummer_unit_circle`,
  already proved.  So this lemma is what converts a two-variable problem into the
  same "same derivative, pin the constant" shape the rest of this lane uses.

  **That programme is now carried out**: `QOU/Knot/KummerRadial.lean` proves
  Kummer for general `z` (`kummer`), and this lemma is the step that makes the
  two sides' derivatives agree.

  ═══ THE PROOF ═══

  Entirely elementary, via `Complex.sin_arg : sin (arg x) = x.im / ‖x‖` — which
  is *unconditional* in Mathlib, so no `x ≠ 0` bookkeeping is needed for the sine
  computations themselves:

      sin θ₂ = z.im / ‖1 − z‖,        sin θ₃ = z.im / (‖z‖ · ‖1 − z‖)

  and the ratio is `‖z‖` on the nose.  Note both sines are **positive** on the
  upper half plane, which is what makes the division safe.

  Numerically checked at five shapes including the 5₂ shape `y₁` before being
  stated: `‖y₁‖ = 1.524702579929852 = sin θ₂ / sin θ₃` exactly.

  -- Ref: [thurston1978], [neumann-zagier1985]
-/
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!

This file is split into a chain under `IdealTetLawOfSines/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Knot.IdealTet

open Real Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open _root_.BlochWignerLobachevsky

variable {z : ℂ}

/-- On the upper half plane, `1 − z ≠ 0`. -/
theorem one_sub_ne_zero (hz : 0 < z.im) : (1 : ℂ) - z ≠ 0 := by
  intro h
  have : z = 1 := by linear_combination -h
  rw [this] at hz; simp at hz

/-- On the upper half plane, `z ≠ 0`. -/
theorem ne_zero_of_im_pos (hz : 0 < z.im) : z ≠ 0 := by
  intro h; rw [h] at hz; simp at hz
end QOU.Knot.IdealTet
