/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braided
import BraidKnotOctonion.Topology.PL.RegularProjection
import BraidKnotOctonion.Topology.PL.TriangleParam

set_option autoImplicit false

/-!
# The algebra of throwing an edge across the axis

Alexander's braiding step replaces an edge `[a, b]` that turns negatively about the vertical
axis by `[a, c] ∪ [c, b]`, where `c` lies over the point `-(a + b)` of the plane, on the far side
of the axis, at a large height `t`: the point `throwPt a b t`. This file holds the ring
identities behind that step; the limit `t → ±∞` is taken in
`QOU.Transcendental.BraidKnotOctonion.Braiding`.

## Coordinates on the triangle

Fix `a, b` and a point `c₀`, and let `D = det (b - a, c₀ - a)` in the plane. For a point `z` of
space put (all scaled by `D`, so that no division appears)

* `thrS z = D · det (z - a, c₀ - a)` and `thrU z = D · det (b - a, z - a)`: in the plane,
  `D² (z - a) = thrS z · (b - a) + thrU z · (c₀ - a)`;
* `thrW σ z = D · σ · (D (z₂ - a₂) - det (z - a, c₀ - a) (b₂ - a₂) - det (b - a, z - a) (c₀₂ - a₂))`,
  the height of `z` above the plane through `a, b, c₀`, measured in the direction `σ`.

If `c` lies over `c₀` at height `c₀₂ + σ t` (`σ = ±1`) and `z` lies in the triangle
`conv {a, b, c}`, then `thrS z, thrU z ≥ 0`, `thrS z + thrU z ≤ D²` and `thrW σ z = thrU z · t`
(`thr_coords`). The three functions are linear along a ray from `a` (`thrS_ray`, `thrU_ray`,
`thrW_ray`).

## What is a THEOREM here

* `turn_lerp` — two points of one segment turn by the turn of its ends, times the difference of
  their parameters.
* `turn_throwPt_left`, `turn_throwPt_right` — **the two new edges turn positively** when `[a, b]`
  turns negatively: `turn a c = turn c b = - turn a b`.
* `thrD_throwPt` — `D = 3 turn a b` for `c₀ = throwPt a b t`, so the triangle is not flat in the
  plane.
* `det_throwPt_of_mem_line` — the same for any two points `a, b` of a line `y x`.
* `eq_of_mem_segment_of_coll` — a point of `[a, c]` whose image lies on the line of `y x`, with
  `a` on that line and `c` off it, is `a`.
* `thr_coords`, `thrS_ray`, `thrU_ray`, `thrW_ray` — the coordinates above.
* `thr_clear` (over `ℝ`) — a point with `thrU z = 0` and `0 ≤ thrS z ≤ D²` sits over a point `r`
  of `[a, b]`, and `thrW σ z = D² σ (z₂ - r₂)`.

Ring arithmetic and the order only (and one division over `ℝ` in `thr_clear`). No `sorry`, no
axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

section Ring

variable {𝕜 : Type*} [CommRing 𝕜]

/-- Two points of a segment `y x` turn by the turn of `y, x` times the difference of their
parameters. -/
lemma turn_lerp (y x : Fin 3 → 𝕜) (s t : 𝕜) :
    turn (y + s • (x - y)) (y + t • (x - y)) = (t - s) * turn y x := by
  simp only [turn, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring

/-- **The far point.** Over the point `-(a + b)` of the plane, at height `t`. -/
def throwPt (a b : Fin 3 → 𝕜) (t : 𝕜) : Fin 3 → 𝕜 := ![-(a 0 + b 0), -(a 1 + b 1), t]

@[simp] lemma throwPt_zero (a b : Fin 3 → 𝕜) (t : 𝕜) : throwPt a b t 0 = -(a 0 + b 0) := rfl
@[simp] lemma throwPt_one (a b : Fin 3 → 𝕜) (t : 𝕜) : throwPt a b t 1 = -(a 1 + b 1) := rfl
@[simp] lemma throwPt_two (a b : Fin 3 → 𝕜) (t : 𝕜) : throwPt a b t 2 = t := rfl

lemma throwPt_comm (a b : Fin 3 → 𝕜) (t : 𝕜) : throwPt b a t = throwPt a b t := by
  unfold throwPt; rw [add_comm (b 0), add_comm (b 1)]

lemma turn_throwPt_left (a b : Fin 3 → 𝕜) (t : 𝕜) : turn a (throwPt a b t) = - turn a b := by
  simp only [turn, throwPt_zero, throwPt_one]; ring

lemma turn_throwPt_right (a b : Fin 3 → 𝕜) (t : 𝕜) : turn (throwPt a b t) b = - turn a b := by
  simp only [turn, throwPt_zero, throwPt_one]; ring

/-- The planar determinant of the throw triangle `a, b, c₀`. -/
noncomputable def thrD (a b c₀ : Fin 3 → 𝕜) : 𝕜 := det2 (pr b - pr a) (pr c₀ - pr a)

lemma thrD_throwPt (a b : Fin 3 → 𝕜) (t : 𝕜) : thrD a b (throwPt a b t) = 3 * turn a b := by
  simp only [thrD, det2, turn, pr_apply, Prod.fst_sub, Prod.snd_sub, throwPt_zero, throwPt_one]
  ring

/-- For two points `a, b` of the line `y x`, the far point is off the line, at signed distance
`3 turn y x`. -/
lemma det_throwPt_of_mem_line (y x : Fin 3 → 𝕜) (α β t : 𝕜) :
    det2 (pr x - pr y)
      (pr (throwPt (y + α • (x - y)) (y + β • (x - y)) t) - pr y) = 3 * turn y x := by
  simp only [det2, turn, pr_apply, Prod.fst_sub, Prod.snd_sub, throwPt_zero, throwPt_one,
    Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  ring

/-- `D · det (z - a, c₀ - a)`: the scaled coordinate of `z` along `b - a`. -/
noncomputable def thrS (a b c₀ z : Fin 3 → 𝕜) : 𝕜 := thrD a b c₀ * det2 (pr z - pr a) (pr c₀ - pr a)

/-- `D · det (b - a, z - a)`: the scaled coordinate of `z` along `c₀ - a`. -/
noncomputable def thrU (a b c₀ z : Fin 3 → 𝕜) : 𝕜 := thrD a b c₀ * det2 (pr b - pr a) (pr z - pr a)

/-- The scaled height of `z` above the plane through `a, b, c₀`, in the direction `σ`. -/
noncomputable def thrW (σ : 𝕜) (a b c₀ z : Fin 3 → 𝕜) : 𝕜 :=
  thrD a b c₀ * (σ * (thrD a b c₀ * (z 2 - a 2) - det2 (pr z - pr a) (pr c₀ - pr a) * (b 2 - a 2) -
    det2 (pr b - pr a) (pr z - pr a) * (c₀ 2 - a 2)))

lemma thrS_ray (a b c₀ q : Fin 3 → 𝕜) (s : 𝕜) :
    thrS a b c₀ (a + s • (q - a)) = s * thrS a b c₀ q := by
  simp only [thrS, det2, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply, Pi.smul_apply,
    Pi.sub_apply, smul_eq_mul]
  ring

lemma thrU_ray (a b c₀ q : Fin 3 → 𝕜) (s : 𝕜) :
    thrU a b c₀ (a + s • (q - a)) = s * thrU a b c₀ q := by
  simp only [thrU, det2, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply, Pi.smul_apply,
    Pi.sub_apply, smul_eq_mul]
  ring

lemma thrW_ray (σ : 𝕜) (a b c₀ q : Fin 3 → 𝕜) (s : 𝕜) :
    thrW σ a b c₀ (a + s • (q - a)) = s * thrW σ a b c₀ q := by
  simp only [thrW, det2, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply, Pi.smul_apply,
    Pi.sub_apply, smul_eq_mul]
  ring

/-- Swapping `a` and `b` changes the sign of `D`. -/
lemma thrD_swap (a b c₀ : Fin 3 → 𝕜) : thrD b a c₀ = - thrD a b c₀ := by
  simp only [thrD, det2, pr_apply, Prod.fst_sub, Prod.snd_sub]; ring

end Ring

section Ordered

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- **A new edge meets the line of the old one only at its end.** If `a` lies on `[y, x]`, the
image of `c` is off the line of `y x`, and `z ∈ [a, c]` has its image on that line, then
`z = a`. -/
lemma eq_of_mem_segment_of_coll {y x a c z : Fin 3 → 𝕜}
    (hc : det2 (pr x - pr y) (pr c - pr y) ≠ 0) (ha : a ∈ segment 𝕜 y x)
    (hz : z ∈ segment 𝕜 a c) (hcol : det2 (pr x - pr y) (pr z - pr y) = 0) : z = a := by
  rw [segment_eq_image'] at ha hz
  obtain ⟨α, -, rfl⟩ := ha
  obtain ⟨θ, -, rfl⟩ := hz
  have key : θ * det2 (pr x - pr y) (pr c - pr y) = 0 := by
    rw [← hcol]
    simp only [det2, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply, Pi.smul_apply,
      Pi.sub_apply, smul_eq_mul]
    ring
  rcases mul_eq_zero.mp key with h | h
  · simp only [h, zero_smul, add_zero]
  · exact absurd h hc

/-- **Coordinates on the throw triangle.** If `c` lies over `c₀` at height `c₀₂ + σ t` with
`σ² = 1`, every point of `conv {a, b, c}` has `thrS, thrU ≥ 0`, `thrS + thrU ≤ D²` and
`thrW σ = thrU · t`. -/
theorem thr_coords {σ t : 𝕜} (hσ : σ * σ = 1) {a b c₀ c z : Fin 3 → 𝕜} (hc0 : c 0 = c₀ 0)
    (hc1 : c 1 = c₀ 1) (hc2 : c 2 = c₀ 2 + σ * t) (hz : z ∈ convexHull 𝕜 {a, b, c}) :
    0 ≤ thrS a b c₀ z ∧ 0 ≤ thrU a b c₀ z ∧ thrS a b c₀ z + thrU a b c₀ z ≤ thrD a b c₀ ^ 2 ∧
      thrW σ a b c₀ z = thrU a b c₀ z * t := by
  obtain ⟨⟨μ, ν⟩, ⟨hμ, hν, hμν⟩, rfl⟩ := convexHull_triple_subset_image a b c hz
  have hS : thrS a b c₀ (triPt a b c (μ, ν)) = μ * thrD a b c₀ ^ 2 := by
    simp only [thrS, thrD, det2, triPt, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply,
      Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hc0, hc1]
    ring
  have hU : thrU a b c₀ (triPt a b c (μ, ν)) = ν * thrD a b c₀ ^ 2 := by
    simp only [thrU, thrD, det2, triPt, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply,
      Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hc0, hc1]
    ring
  have hD2 : 0 ≤ thrD a b c₀ ^ 2 := sq_nonneg _
  refine ⟨hS ▸ mul_nonneg hμ hD2, hU ▸ mul_nonneg hν hD2, ?_, ?_⟩
  · rw [hS, hU, ← add_mul]
    exact mul_le_of_le_one_left hD2 hμν
  · rw [hU]
    simp only [thrW, thrD, det2, triPt, pr_apply, Prod.fst_sub, Prod.snd_sub, Pi.add_apply,
      Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hc0, hc1, hc2]
    linear_combination (ν * t * ((b 0 - a 0) * (c₀ 1 - a 1) - (b 1 - a 1) * (c₀ 0 - a 0)) ^ 2) * hσ

end Ordered

section Real

/-- **A point on the base side of the triangle.** If `thrU z = 0` and `0 ≤ thrS z ≤ D²`, then `z`
lies over a point `r` of `[a, b]`, and `thrW σ z = D² σ (z₂ - r₂)`. -/
theorem thr_clear (σ : ℝ) {a b c₀ z : Fin 3 → ℝ} (hD : thrD a b c₀ ≠ 0)
    (hu : thrU a b c₀ z = 0) (hs0 : 0 ≤ thrS a b c₀ z) (hs1 : thrS a b c₀ z ≤ thrD a b c₀ ^ 2) :
    ∃ r ∈ segment ℝ a b, pr r = pr z ∧
      thrW σ a b c₀ z = thrD a b c₀ ^ 2 * (σ * (z 2 - r 2)) := by
  set D := thrD a b c₀ with hDdef
  set S := det2 (pr z - pr a) (pr c₀ - pr a) with hSdef
  set U := det2 (pr b - pr a) (pr z - pr a) with hUdef
  have hU : U = 0 := by
    rcases mul_eq_zero.mp (show D * U = 0 from hu) with h | h
    · exact absurd h hD
    · exact h
  set μ := S / D with hμ
  have hDμ : D * μ = S := mul_div_cancel₀ S hD
  have hD2 : 0 < D ^ 2 := by positivity
  have hS' : thrS a b c₀ z = D ^ 2 * μ := by
    show D * S = D ^ 2 * μ
    rw [← hDμ]; ring
  have hμ0 : 0 ≤ μ := by
    rw [hS'] at hs0
    exact nonneg_of_mul_nonneg_right (by linarith) hD2
  have hμ1 : μ ≤ 1 := by
    rw [hS'] at hs1
    by_contra h
    push_neg at h
    nlinarith
  -- Cramer's rule in the plane
  have hcr : ∀ i : Fin 3, i = 0 ∨ i = 1 →
      D * (z i - a i) = S * (b i - a i) + U * (c₀ i - a i) := by
    rintro i (rfl | rfl) <;>
    · simp only [hDdef, hSdef, hUdef, thrD, det2, pr_apply, Prod.fst_sub, Prod.snd_sub]
      ring
  have hz : ∀ i : Fin 3, i = 0 ∨ i = 1 → z i = a i + μ * (b i - a i) := by
    intro i hi
    have := hcr i hi
    rw [hU, zero_mul, add_zero, ← hDμ] at this
    have h2 : D * (z i - a i - μ * (b i - a i)) = 0 := by linear_combination this
    rcases mul_eq_zero.mp h2 with h | h
    · exact absurd h hD
    · linarith
  refine ⟨a + μ • (b - a), ?_, ?_, ?_⟩
  · rw [segment_eq_image']
    exact ⟨μ, ⟨hμ0, hμ1⟩, rfl⟩
  · simp only [pr_apply, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul,
      hz 0 (Or.inl rfl), hz 1 (Or.inr rfl)]
  · show D * (σ * (D * (z 2 - a 2) - S * (b 2 - a 2) - U * (c₀ 2 - a 2))) = _
    rw [hU, ← hDμ]
    simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring

end Real

end QOU.MathlibExt.PL
