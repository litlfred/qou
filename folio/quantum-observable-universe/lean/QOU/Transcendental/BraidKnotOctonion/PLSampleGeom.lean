/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.PLSampleTimes
import QOU.Core.PLSampleGeneric
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip.IsSimpleExistsParamSep
import BraidKnotOctonion.PLInscribed

set_option autoImplicit false

/-!
# Geometry of a sampled polygon (issue #8902, C¹ bridge)

Sample a simple polygon `Q` at increasing times `σ 0 < σ 1 < … < σ m` in `[0, 1)` that include
every vertex time, with consecutive gaps (cyclically) between `γ` and `Γ`. The sampled polygon
`Q.sampled hm σ` has vertices `Q.param (σ k)`. This file proves the fine data that
`Polygon.isSimple_image` asks for: short edges, separated non-adjacent edges, and a uniform
angle bound at every vertex.

## What is a DEFINITION here

* `Polygon.sampled` — the polygon with vertices `Q.param (σ k)`.
* `Polygon.snext` — the time of the next sample, lifted past `1` at the last vertex.
* `Polygon.IsSample` — the sampling hypotheses.

## What is a THEOREM here

* `IsSample.piece` — each sampled edge lies on one edge of `Q`.
* `IsSample.edge_param` — points of a sampled edge are `Q.param` of the matching times.
* `IsSample.edge_len` — `‖edge‖ ≤ (n + 1) · Lm · gap`.
* `IsSample.injective` — the sampled vertices are distinct.
* `IsSample.sep` — non-adjacent sampled edges are `c γ` apart.
* `IsSample.angle` — a uniform angle bound `c / ((n + 1) Lm)` at every sampled vertex.

Archimedean step: T3 `edge_len`. The remaining 2 statement(s) of this file are one per module in the `PLSampleGeom/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom.Angle` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set QOU.Core.PLParamGeneric

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace Polygon

/-- The polygon whose vertices are `Q.param (σ k)`. -/
noncomputable abbrev sampled (Q : Polygon ℝ E) {m : ℕ} (hm : 2 ≤ m) (σ : Fin (m + 1) → ℝ) :
    Polygon ℝ E := sampledG Q hm σ

/-- The sampling hypotheses (the generic `IsSampleN`, at the polygon's vertex count). -/
abbrev IsSample (Q : Polygon ℝ E) {m : ℕ} (σ : Fin (m + 1) → ℝ) (γ Γ : ℝ) : Prop :=
  IsSampleN Q.n σ γ Γ

namespace IsSample

variable {Q : Polygon ℝ E} {m : ℕ} {σ : Fin (m + 1) → ℝ} {γ Γ : ℝ} (hS : Q.IsSample σ γ Γ)
include hS

/-- **Sampled edges are short.** -/
lemma edge_len (hm : 2 ≤ m) {Lm : ℝ} (hL : ∀ i, ‖Q.v (Q.next i) - Q.v i‖ ≤ Lm)
    (k : Fin (m + 1)) :
    ‖(Q.sampled hm σ).v ((Q.sampled hm σ).next k) - (Q.sampled hm σ).v k‖ ≤
      (Q.n + 1) * Lm * (snext σ k - σ k) := by
  obtain ⟨i, a, b, ha0, hab, hb1, hk, hk'⟩ := hS.piece k
  have hN : (0 : ℝ) < Q.n + 1 := by positivity
  have hvk : (Q.sampled hm σ).v k = Q.v i + a • (Q.v (Q.next i) - Q.v i) := by
    show Q.param (σ k) = _; rw [hk]; exact paramG_local Q i ha0 (hab.trans hb1)
  have hvk' : (Q.sampled hm σ).v ((Q.sampled hm σ).next k) =
      Q.v i + b • (Q.v (Q.next i) - Q.v i) := by
    show paramG Q (σ (finRotate (m + 1) k)) = _
    rw [← param_snext Q σ k, hk']
    exact paramG_local Q i (ha0.trans hab) hb1
  have hg : snext σ k - σ k = (b - a) * invN Q.n := by rw [hk, hk']; ring
  rw [hvk, hvk', show Q.v i + b • (Q.v (Q.next i) - Q.v i) - (Q.v i + a • (Q.v (Q.next i) - Q.v i))
    = (b - a) • (Q.v (Q.next i) - Q.v i) by module, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg (sub_nonneg.mpr hab), hg]
  calc (b - a) * ‖Q.v (Q.next i) - Q.v i‖ ≤ (b - a) * Lm :=
        mul_le_mul_of_nonneg_left (hL i) (sub_nonneg.mpr hab)
    _ = (Q.n + 1) * Lm * ((b - a) * invN Q.n) := by
        linear_combination (-(b - a) * Lm) * mul_invN (𝕜 := ℝ) Q.n

/-- **The sampled vertices are distinct.** -/
lemma injective (hQ : Q.IsSimple) (hm : 2 ≤ m) : Function.Injective (Q.sampled hm σ).v := by
  obtain ⟨c, hc0, hc⟩ := hQ.exists_param_lower
  intro k l hkl
  have h : Q.param (σ k) = Q.param (σ l) := hkl
  have hk := hS.mem k
  have hl := hS.mem l
  have h1 := hc (σ k) (σ l) hk.1 hk.2.le hl.1 hl.2.le
  rw [h, sub_self, norm_zero] at h1
  have hlt : |σ k - σ l| < 1 := by rw [abs_lt]; constructor <;> linarith
  have hmin : min |σ k - σ l| (1 - |σ k - σ l|) ≤ 0 := by
    by_contra hne
    push_neg at hne
    have := mul_pos hc0 hne
    linarith
  have h0 : |σ k - σ l| ≤ 0 := by
    rcases min_le_iff.mp hmin with h | h
    · exact h
    · linarith
  exact hS.mono.injective (sub_eq_zero.mp (abs_nonpos_iff.mp h0))

lemma mem_edge_time (hm : 2 ≤ m) {k : Fin (m + 1)} {a : E} (ha : a ∈ (Q.sampled hm σ).edge k) :
    ∃ x, σ k ≤ x ∧ x ≤ snext σ k ∧ a = Q.param x :=
  QOU.Core.PLParamGeneric.mem_edge_time Q hS hm ha


end IsSample
end Polygon
end QOU.MathlibExt.PL
