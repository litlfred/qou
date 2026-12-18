/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.GeodesicHermitianForm
import QOU.Core.QuaternionPoincareExtension

/-!
# QOU.Core.GeodesicHermitianMobius — `SL(2, ℂ)` carries geodesic half-spaces to half-spaces

`QOU.Core.GeodesicHermitianForm` proves, ring-first, that the linear fractional map
`w ↦ (a w + b)(c w + d)⁻¹` pulls the geodesic-plane function `F_H` back to `F_{g*Hg}`
times `N(c w + d)`. This file applies it to the Poincaré extension `poincareExt g` of
`g ∈ SL(2, ℂ)` on upper half-space `H³ = {p | 0 < p 2}`:

* `emb_poincareExt_mul_den`: the image `w'` of `w = emb p` satisfies
  `w' (c w + d) = a w + b`, and `N(c w + d) > 0`;
* `pos_eval_poincareExt_iff`, `neg_eval_poincareExt_iff`, `eval_poincareExt_eq_zero_iff`:
  `poincareExt g p` lies in the open half-space `F_H > 0` (resp. `< 0`, resp. on the plane
  `F_H = 0`) exactly when `p` lies in `F_{g*Hg} > 0` (resp. `< 0`, `= 0`).

This is the face step's algebra: a face pairing `g` carries the geodesic plane of a face,
and each of its two sides, to the geodesic plane `g*Hg`-pulled and the matching side.

-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space; spheres and planes)
-- Ref: [beardon1983] §4.1–4.3 (the Poincaré extension; Hermitian matrices and circles)
-/

namespace QOU.Core.GeodesicHermitianMobius

open Quaternion QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing
open QOU.Core.GeodesicHermitianForm

/-- The pull-back `g* H g` of a geodesic-plane form by `g ∈ SL(2, ℂ)`. -/
def pullSL (H : HermForm ℝ) (g : SL2C) : HermForm ℝ :=
  H.pull (cq (g 0 0)) (cq (g 0 1)) (cq (g 1 0)) (cq (g 1 1))

theorem horiz_cq (z : ℂ) : Horiz (cq z) := ⟨rfl, rfl⟩

/-- The pulled-back form is again a geodesic-plane form (horizontal `β`). -/
theorem horiz_pullSL_β (H : HermForm ℝ) (hβ : Horiz H.β) (g : SL2C) :
    Horiz (pullSL H g).β :=
  H.horiz_pull_β (horiz_cq _) (horiz_cq _) (horiz_cq _) (horiz_cq _) hβ

/-- **The Poincaré extension clears its denominator**: on `H³`, the image
`w' = emb (poincareExt g p)` of `w = emb p` satisfies `w' (c w + d) = a w + b`, and
`N(c w + d) > 0`. -/
theorem emb_poincareExt_mul_den (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    emb (poincareExt g p) * (cq (g 1 0) * emb p + cq (g 1 1)) =
      cq (g 0 0) * emb p + cq (g 0 1) ∧
    0 < normSq (cq (g 1 0) * emb p + cq (g 1 1)) := by
  have hdet := g.2
  have hw := emb_mem_slice hp
  have hu : IsUnit (den (g.1.map cq) (emb p)) := cqEmb.isUnit_den real_pos_isUnit hdet hw
  have hs : mob (g.1.map cq) (emb p) ∈ QuaternionPoincare.slice :=
    cqEmb.preservesSlice real_pos_isUnit complex_eq_zero_or_isUnit hdet _ hw
  have hden : den (g.1.map cq) (emb p) = cq (g 1 0) * emb p + cq (g 1 1) := rfl
  have hnum : num (g.1.map cq) (emb p) = cq (g 0 0) * emb p + cq (g 0 1) := rfl
  refine ⟨?_, ?_⟩
  · show emb (coords (mob (g.1.map cq) (emb p))) * _ = _
    rw [emb_coords hs.1, mob, mul_assoc, ← hden, Ring.inverse_mul_cancel _ hu, mul_one, hnum]
  · rw [← hden]
    exact lt_of_le_of_ne normSq_nonneg
      (Ne.symm (mt normSq_eq_zero.mp (cqEmb.den_ne_zero hdet hw)))

/-- **`SL(2, ℂ)` carries open geodesic half-spaces to open half-spaces**: for `p ∈ H³`,
`F_H(g · p) > 0` exactly when `F_{g*Hg}(p) > 0`. -/
theorem pos_eval_poincareExt_iff (H : HermForm ℝ) (hβ : Horiz H.β) (g : SL2C)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    0 < H.eval (emb (poincareExt g p)) ↔ 0 < (pullSL H g).eval (emb p) :=
  H.pos_eval_mobius_iff (horiz_cq _) (horiz_cq _) (horiz_cq _) (horiz_cq _) hβ rfl
    (emb_poincareExt_mul_den g hp).1 (emb_poincareExt_mul_den g hp).2

/-- The same for the negative half-space. -/
theorem neg_eval_poincareExt_iff (H : HermForm ℝ) (hβ : Horiz H.β) (g : SL2C)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    H.eval (emb (poincareExt g p)) < 0 ↔ (pullSL H g).eval (emb p) < 0 :=
  H.neg_eval_mobius_iff (horiz_cq _) (horiz_cq _) (horiz_cq _) (horiz_cq _) hβ rfl
    (emb_poincareExt_mul_den g hp).1 (emb_poincareExt_mul_den g hp).2

/-- **`SL(2, ℂ)` carries geodesic planes to geodesic planes**: for `p ∈ H³`,
`F_H(g · p) = 0` exactly when `F_{g*Hg}(p) = 0`. -/
theorem eval_poincareExt_eq_zero_iff (H : HermForm ℝ) (hβ : Horiz H.β) (g : SL2C)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    H.eval (emb (poincareExt g p)) = 0 ↔ (pullSL H g).eval (emb p) = 0 :=
  H.eval_mobius_eq_zero_iff (horiz_cq _) (horiz_cq _) (horiz_cq _) (horiz_cq _) hβ rfl
    (emb_poincareExt_mul_den g hp).1 (emb_poincareExt_mul_den g hp).2

/-! ## The image of an intersection of open half-spaces -/

section Image

attribute [local instance] mobiusAction

theorem poincareExt_inv_apply (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    poincareExt (g⁻¹ : SL2C) (poincareExt g p) = p := by
  have h := inv_smul_smul g p
  rwa [smul_def, smul_def, mobiusSMul_of_mem hp,
    mobiusSMul_of_mem (poincareExt_mapsTo g.2 hp)] at h

theorem poincareExt_apply_inv (g : SL2C) {q : Fin 3 → ℝ} (hq : q ∈ upperHalf) :
    poincareExt g (poincareExt (g⁻¹ : SL2C) q) = q := by
  have h := smul_inv_smul g q
  rwa [smul_def, smul_def, mobiusSMul_of_mem hq,
    mobiusSMul_of_mem (poincareExt_mapsTo (g⁻¹).2 hq)] at h

/-- The region of `H³` cut out by a family of open geodesic half-spaces `F_{H k} > 0`. -/
def halfSpaces {R : Type*} [CommRing R] [LinearOrder R] {ι : Type*} (H : ι → HermForm R) :
    Set (Fin 3 → R) :=
  {p | p ∈ upperHalf ∧ ∀ k, 0 < (H k).eval (emb p)}

/-- **`SL(2, ℂ)` carries an intersection of open geodesic half-spaces to one**: the image
under `g` of the region `F_{H k} > 0` (all `k`) is the region cut out by the pulled-back
forms `(g⁻¹)* H k g⁻¹`. -/
theorem image_halfSpaces (g : SL2C) {ι : Type*} (H : ι → HermForm ℝ)
    (hβ : ∀ k, Horiz (H k).β) :
    poincareExt g '' halfSpaces H = halfSpaces (fun k => pullSL (H k) g⁻¹) := by
  ext q
  constructor
  · rintro ⟨p, ⟨hp, hk⟩, rfl⟩
    have hq := poincareExt_mapsTo g.2 hp
    refine ⟨hq, fun k => ?_⟩
    rw [← pos_eval_poincareExt_iff (H k) (hβ k) g⁻¹ hq, poincareExt_inv_apply g hp]
    exact hk k
  · rintro ⟨hq, hk⟩
    refine ⟨poincareExt (g⁻¹ : SL2C) q, ⟨poincareExt_mapsTo (g⁻¹).2 hq, fun k => ?_⟩,
      poincareExt_apply_inv g hq⟩
    exact (pos_eval_poincareExt_iff (H k) (hβ k) g⁻¹ hq).mpr (hk k)

end Image

end QOU.Core.GeodesicHermitianMobius
