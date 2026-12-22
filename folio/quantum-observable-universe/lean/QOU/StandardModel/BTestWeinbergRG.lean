/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# B-Test: Unified-Coupling-Free and Scale-Free Projective Weinberg Identities

Pre-fibre `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` division, `0` `[Field]`, `0` `ℝ`).
No measured value enters any statement or proof: every coupling, slope and log is an arbitrary
ring element.

Notation. `u1 u2 u3` are the GUT-normalised inverse couplings at `M_Z`. `D := 5 u1 + 3 u2` (`= 3 α_EM⁻¹`)
and `N := 3 u2`, so `sin² θ_W = N / D`. One-loop running is `u_i = u_U + Σ_s b_i^{(s)} L_s`.

* §1. Single stage. Eliminating `u_U` **and** `L` gives the B-relation
  `(b2-b1)(u3-u2) = (b3-b2)(u2-u1)` and the cleared projective law
  `(5 Δ21 + 8 Δ32) N = 15 Δ21 u3 + 3 Δ32 D`. So `sin²θ_W` is fixed by `(α_EM, α_s)` and the content's
  `B = Δ32/Δ21`. No unification scale and no unified coupling enter.
* §2. Multi-stage. With top-stage slopes `e` (over `L_U`) and lower stages `f, g` (over `L_f, L_g`),
  eliminating `u_U` and `L_U` gives
  `(5 e21 + 8 e32) N = 15 e21 u3 + 3 e32 D + 15 det(e,f) L_f + 15 det(e,g) L_g`,
  with `det(e,f) := e32 f21 - e21 f32`. Only the intermediate logs remain.
* §3. Concrete `30×`-cleared instances, with `t := L/30`:
  SM `N_H = 1`: `402 u2 = 218 u3 + 69 uEM` (this is the existing `sm1Triangle`).
  SM `N_H = 2`: `17 u2 = 9 u3 + 3 uEM`.
  Mohapatra–Senjanović triplet LR over SM `N_H = 2`: `12 u2 = 4 u3 + 3 uEM - 600 t_R`.
  With `ℓ_R := ln(M_R/M_Z)/2π = 30 t_R` this reads `sin² θ_W = 1/4 + (α_s⁻¹ - 5 ℓ_R)/(3 α_EM⁻¹)`
  (`btest_triplet_lr_sin2_reading`, divisions as explicit inverses of `4` and `3 uEM`).

The single-stage law is the classical B-test of grand unification; the multi-stage form with
the unification scale eliminated is its intermediate-scale analogue.

-- Ref: [giveon-hall-sarid1991] Phys. Lett. B 271 (1991) 138–144
-- Ref: [langacker-polonsky1993] Phys. Rev. D 47 (1993) 4028–4045
-- Ref: [georgi-quinn-weinberg1974] Phys. Rev. Lett. 33 (1974) 451–454
-/

namespace QOU.StandardModel.BTestWeinbergRG

section SingleStage

/-- **Single-stage B-relation.** Eliminating `u_U` and `L` from `u_i = u_U + b_i L`. -/
theorem btest_single_stage_relation {R : Type*} [CommRing R] (uU L b1 b2 b3 : R) :
    let u1 := uU + b1 * L
    let u2 := uU + b2 * L
    let u3 := uU + b3 * L
    (b2 - b1) * (u3 - u2) = (b3 - b2) * (u2 - u1) := by
  dsimp only
  ring

/-- **Single-stage cleared projective B-test law.** The unification scale and coupling are both
absent. With `N = 3 u2`, `D = 5 u1 + 3 u2 = 3 uEM`:
`(5 (b2-b1) + 8 (b3-b2)) N = 15 (b2-b1) u3 + 3 (b3-b2) D`. -/
theorem btest_single_stage_projective {R : Type*} [CommRing R] (uU L b1 b2 b3 : R) :
    let u1 := uU + b1 * L
    let u2 := uU + b2 * L
    let u3 := uU + b3 * L
    (5 * (b2 - b1) + 8 * (b3 - b2)) * (3 * u2) =
      15 * (b2 - b1) * u3 + 3 * (b3 - b2) * (5 * u1 + 3 * u2) := by
  dsimp only
  ring

/-- Hypothesis form: from the B-relation and the definition of `uEM`, derive the projective law. -/
theorem btest_single_stage_from_relation {R : Type*} [CommRing R]
    (u1 u2 u3 uEM d21 d32 : R)
    (hB : d21 * (u3 - u2) = d32 * (u2 - u1))
    (hEM : 3 * uEM = 5 * u1 + 3 * u2) :
    (5 * d21 + 8 * d32) * (3 * u2) = 15 * d21 * u3 + 3 * d32 * (3 * uEM) := by
  linear_combination (-15 : R) * hB - 3 * d32 * hEM

end SingleStage

section MultiStage

/-- **Two-stage B-test law (unification scale eliminated).** UV slopes `e` over `L_U`, IR slopes `f`
over `L_R`:
`(5 e21 + 8 e32) N = 15 e21 u3 + 3 e32 D + 15 (e32 f21 - e21 f32) L_R`. The terms in `u_U` and `L_U` cancel. -/
theorem btest_two_stage_projective {R : Type*} [CommRing R]
    (uU LU LR e1 e2 e3 f1 f2 f3 : R) :
    let u1 := uU + e1 * LU + f1 * LR
    let u2 := uU + e2 * LU + f2 * LR
    let u3 := uU + e3 * LU + f3 * LR
    (5 * (e2 - e1) + 8 * (e3 - e2)) * (3 * u2) =
      15 * (e2 - e1) * u3 + 3 * (e3 - e2) * (5 * u1 + 3 * u2) +
        15 * ((e3 - e2) * (f2 - f1) - (e2 - e1) * (f3 - f2)) * LR := by
  dsimp only
  ring

/-- **Two-stage predicted UV log.** `(e3 - e2) L_U = (u3 - u2) - (f3 - f2) L_R`, so `M_U` is an output. -/
theorem btest_two_stage_uv_log {R : Type*} [CommRing R]
    (uU LU LR e2 e3 f2 f3 : R) :
    let u2 := uU + e2 * LU + f2 * LR
    let u3 := uU + e3 * LU + f3 * LR
    (e3 - e2) * LU = (u3 - u2) - (f3 - f2) * LR := by
  dsimp only
  ring

/-- **Three-stage B-test law.** Each lower stage `s` contributes `15 det(e, f^{(s)}) L_s`. -/
theorem btest_three_stage_projective {R : Type*} [CommRing R]
    (uU LU Lf Lg e1 e2 e3 f1 f2 f3 g1 g2 g3 : R) :
    let u1 := uU + e1 * LU + f1 * Lf + g1 * Lg
    let u2 := uU + e2 * LU + f2 * Lf + g2 * Lg
    let u3 := uU + e3 * LU + f3 * Lf + g3 * Lg
    (5 * (e2 - e1) + 8 * (e3 - e2)) * (3 * u2) =
      15 * (e2 - e1) * u3 + 3 * (e3 - e2) * (5 * u1 + 3 * u2) +
        15 * ((e3 - e2) * (f2 - f1) - (e2 - e1) * (f3 - f2)) * Lf +
        15 * ((e3 - e2) * (g2 - g1) - (e2 - e1) * (g3 - g2)) * Lg := by
  dsimp only
  ring

end MultiStage

section ClearedInstances

/-- SM `N_H = 1` (`30×` slopes `(123, -95, -210)`, step `t`): `402 u2 = 218 u3 + 69 uEM`, where
`3 uEM = 5 u1 + 3 u2`. This coincides with the existing `sm1Triangle`/`hrel` relation. -/
theorem btest_sm_nh1 {R : Type*} [CommRing R] (uU t uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 123 * t) + 3 * (uU - 95 * t)) :
    402 * (uU - 95 * t) = 218 * (uU - 210 * t) + 69 * uEM := by
  linear_combination (-23 : R) * hEM

/-- SM `N_H = 2` (`30×` slopes `(126, -90, -210)`): `17 u2 = 9 u3 + 3 uEM`. -/
theorem btest_sm_nh2 {R : Type*} [CommRing R] (uU t uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 126 * t) + 3 * (uU - 90 * t)) :
    17 * (uU - 90 * t) = 9 * (uU - 210 * t) + 3 * uEM := by
  linear_combination (-1 : R) * hEM

/-- Mohapatra–Senjanović triplet-seesaw LR (`30×` UV slopes `(42, -70, -210)` over `tU`) above SM
`N_H = 2` (`(126, -90, -210)` over `tR`): `12 u2 = 4 u3 + 3 uEM - 600 tR`. Here `tU` and `uU` cancel. -/
theorem btest_triplet_lr_over_sm_nh2 {R : Type*} [CommRing R] (uU tU tR uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 42 * tU + 126 * tR) + 3 * (uU - 70 * tU - 90 * tR)) :
    12 * (uU - 70 * tU - 90 * tR) = 4 * (uU - 210 * tU - 210 * tR) + 3 * uEM - 600 * tR := by
  linear_combination (-1 : R) * hEM

/-- **The `sin² θ_W` reading** of `btest_triplet_lr_over_sm_nh2`, with the divisions made explicit
as inverses in a commutative ring. `c` is an inverse of `4` (so `2` is invertible), `d` an inverse
of `3 uEM` (so `3` and `uEM` are invertible), and `30 tR = lR` relates `tR` to the log
`lR = ln(M_R/M_Z)/2π`. Then
`N_W · (3 uEM)⁻¹ = 1/4 + (u3 - 5 lR) · (3 uEM)⁻¹`, i.e.
`sin² θ_W = 1/4 + (α_s⁻¹ - 5 ℓ_R)/(3 α_EM⁻¹)`. -/
theorem btest_triplet_lr_sin2_reading {R : Type*} [CommRing R] (uU tU tR lR uEM c d : R)
    (hEM : 3 * uEM = 5 * (uU + 42 * tU + 126 * tR) + 3 * (uU - 70 * tU - 90 * tR))
    (hc : 4 * c = 1) (hd : 3 * uEM * d = 1) (hR : 30 * tR = lR) :
    3 * (uU - 70 * tU - 90 * tR) * d = c + ((uU - 210 * tU - 210 * tR) - 5 * lR) * d := by
  have h3 := btest_triplet_lr_over_sm_nh2 uU tU tR uEM hEM
  linear_combination (c * d) * h3
    - (3 * (uU - 70 * tU - 90 * tR) * d - (uU - 210 * tU - 210 * tR) * d + 150 * tR * d) * hc
    + c * hd - 5 * d * hR

/-- Triplet LR over SM `N_H = 1`: `12 u2 = 4 u3 + 3 uEM - 630 tR`. -/
theorem btest_triplet_lr_over_sm_nh1 {R : Type*} [CommRing R] (uU tU tR uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 42 * tU + 123 * tR) + 3 * (uU - 70 * tU - 95 * tR)) :
    12 * (uU - 70 * tU - 95 * tR) = 4 * (uU - 210 * tU - 210 * tR) + 3 * uEM - 630 * tR := by
  linear_combination (-1 : R) * hEM

/-- Doublet LR (`(3, -85, -210)`) over SM `N_H = 1`: `288 u2 = 88 u3 + 75 uEM - 17130 tR`. -/
theorem btest_doublet_lr_over_sm_nh1 {R : Type*} [CommRing R] (uU tU tR uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 3 * tU + 123 * tR) + 3 * (uU - 85 * tU - 95 * tR)) :
    288 * (uU - 85 * tU - 95 * tR) = 88 * (uU - 210 * tU - 210 * tR) + 75 * uEM - 17130 * tR := by
  linear_combination (-25 : R) * hEM

end ClearedInstances

section Package

/-- **Bundled B-test package** for `prop:btest-weinberg-unification-scale-free`: (1) the two-stage
law with the unification scale and coupling eliminated, (2) the unification log as an output, and
(3) the cleared triplet-seesaw Left–Right instance over SM `N_H = 2`. -/
theorem btest_weinberg_package {R : Type*} [CommRing R]
    (uU LU LR e1 e2 e3 f1 f2 f3 tU tR uEM : R)
    (hEM : 3 * uEM = 5 * (uU + 42 * tU + 126 * tR) + 3 * (uU - 70 * tU - 90 * tR)) :
    ((5 * (e2 - e1) + 8 * (e3 - e2)) * (3 * (uU + e2 * LU + f2 * LR)) =
      15 * (e2 - e1) * (uU + e3 * LU + f3 * LR) +
        3 * (e3 - e2) * (5 * (uU + e1 * LU + f1 * LR) + 3 * (uU + e2 * LU + f2 * LR)) +
        15 * ((e3 - e2) * (f2 - f1) - (e2 - e1) * (f3 - f2)) * LR) ∧
    ((e3 - e2) * LU = ((uU + e3 * LU + f3 * LR) - (uU + e2 * LU + f2 * LR)) - (f3 - f2) * LR) ∧
    (12 * (uU - 70 * tU - 90 * tR) = 4 * (uU - 210 * tU - 210 * tR) + 3 * uEM - 600 * tR) :=
  ⟨btest_two_stage_projective uU LU LR e1 e2 e3 f1 f2 f3,
   btest_two_stage_uv_log uU LU LR e2 e3 f2 f3,
   btest_triplet_lr_over_sm_nh2 uU tU tR uEM hEM⟩

end Package

end QOU.StandardModel.BTestWeinbergRG
