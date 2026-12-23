/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Tangle
import Mathlib.Analysis.Convex.Join

set_option autoImplicit false

/-!
# A triangle with a corner at `a`: coordinates, a functional, and the shear along the far side

* `mem_triangle` : the points of the triangle `a, b, c` are `a + r (b - a) + s (c - a)`.
* `exists_lam` : when the triangle is not flat, a linear functional has value `1` on both `b - a`
  and `c - a`.
* `shear lam a w k` : the map `x ↦ x + k λ(x - a) w`. For `λ w = 0` it is injective and carries a
  plane to a plane, keeping its sides (`shear_plane`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

lemma mem_triangle {a b c x : E} : x ∈ convexHull ℝ {a, b, c} ↔
    ∃ r s : ℝ, 0 ≤ r ∧ 0 ≤ s ∧ r + s ≤ 1 ∧ x = a + r • (b - a) + s • (c - a) := by
  rw [convexHull_insert (by simp), convexHull_pair]
  simp only [mem_convexJoin, mem_singleton_iff, exists_eq_left]
  constructor
  · rintro ⟨y, ⟨u, v, hu, hv, huv, rfl⟩, ⟨k, l, hk, hl, hkl, rfl⟩⟩
    refine ⟨l * u, l * v, by positivity, by positivity, by rw [← mul_add, huv]; linarith, ?_⟩
    obtain rfl : k = 1 - l := by linarith
    obtain rfl : u = 1 - v := by linarith
    module
  · rintro ⟨r, s, hr, hs, hrs, rfl⟩
    rcases eq_or_lt_of_le (add_nonneg hr hs) with h0 | h0
    · obtain rfl : r = 0 := by linarith
      obtain rfl : s = 0 := by linarith
      exact ⟨b, left_mem_segment ℝ _ _, by simpa using left_mem_segment ℝ a b⟩
    · refine ⟨(r / (r + s)) • b + (s / (r + s)) • c,
        ⟨_, _, by positivity, by positivity, by rw [← add_div, div_self h0.ne'], rfl⟩,
        ⟨1 - (r + s), r + s, by linarith, h0.le, by ring, ?_⟩⟩
      rw [smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ h0.ne', mul_div_cancel₀ _ h0.ne']
      module

/-- For a triangle that is not flat there is a functional with value `1` on both sides at `a`. -/
lemma exists_lam {a b c : E} (hab : a ≠ b) (hflat : ∀ τ : ℝ, c ≠ lineMap a b τ) :
    ∃ lam : E →ₗ[ℝ] ℝ, lam (b - a) = 1 ∧ lam (c - a) = 1 := by
  have hn : b - a ∉ Submodule.span ℝ {c - b} := by
    rw [Submodule.mem_span_singleton]
    rintro ⟨k, hk⟩
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [zero_smul] at hk
      exact hab (sub_eq_zero.1 hk.symm).symm
    refine hflat (1 + k⁻¹) ?_
    have h1 : c - b = k⁻¹ • (b - a) := by rw [← hk, smul_smul, inv_mul_cancel₀ hk0, one_smul]
    rw [lineMap_apply_module', add_smul, one_smul, ← h1]; abel
  obtain ⟨f, hf, hker⟩ := Submodule.exists_le_ker_of_notMem hn
  have h1 : f (c - b) = 0 := hker (Submodule.mem_span_singleton_self _)
  have h2 : f (c - a) = f (b - a) := by
    rw [show c - a = (c - b) + (b - a) by abel, map_add, h1, zero_add]
  refine ⟨(f (b - a))⁻¹ • f, ?_, ?_⟩
  · exact inv_mul_cancel₀ hf
  · show (f (b - a))⁻¹ * f (c - a) = 1
    rw [h2, inv_mul_cancel₀ hf]

/-! ## The shear -/

/-- The map `x ↦ x + k λ(x - a) w`. -/
def shear (lam : E →ₗ[ℝ] ℝ) (a w : E) (k : ℝ) : E →ᵃ[ℝ] E where
  toFun x := x + (k * lam (x - a)) • w
  linear := LinearMap.id + k • lam.smulRight w
  map_vadd' x v := by
    simp only [vadd_eq_add, LinearMap.add_apply, LinearMap.id_apply, LinearMap.smul_apply,
      LinearMap.smulRight_apply, add_sub_assoc, map_add]
    module

variable {lam : E →ₗ[ℝ] ℝ} {a w : E} {k : ℝ}

lemma shear_apply (x : E) : shear lam a w k x = x + (k * lam (x - a)) • w := rfl

lemma lam_shear (hw : lam w = 0) (x : E) : lam (shear lam a w k x) = lam x := by
  rw [shear_apply, map_add, map_smul, hw, smul_zero, add_zero]

lemma shear_injective (hw : lam w = 0) : Function.Injective (shear lam a w k) := by
  intro x y e
  have h1 := congrArg lam e
  rw [lam_shear hw, lam_shear hw] at h1
  have h2 : lam (x - a) = lam (y - a) := by rw [map_sub, map_sub, h1]
  rw [shear_apply, shear_apply, h2] at e
  exact add_right_cancel e

/-- The shear carries a plane to a plane, keeping its sides. -/
lemma shear_plane (hw : lam w = 0) (φ : E →ₗ[ℝ] ℝ) (c : ℝ) :
    ∃ (ψ : E →ₗ[ℝ] ℝ) (d r : ℝ), 0 < r ∧ ∀ x, ψ (shear lam a w k x) - d = r * (φ x - c) := by
  refine ⟨φ - (k * φ w) • lam, c - k * φ w * lam a, 1, one_pos, fun x => ?_⟩
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, lam_shear hw, smul_eq_mul]
  rw [shear_apply, map_add, map_smul, map_sub lam x a, smul_eq_mul]; ring

/-- A half-space is convex. -/
lemma convex_ge (lam : E →ₗ[ℝ] ℝ) (a : E) (r : ℝ) : Convex ℝ {x : E | r ≤ lam (x - a)} := by
  have : {x : E | r ≤ lam (x - a)} = {x | r + lam a ≤ lam x} := by
    ext x; simp only [mem_setOf_eq, map_sub]; constructor <;> intro h <;> linarith
  rw [this]
  exact convex_halfSpace_ge lam.isLinear _

end QOU.MathlibExt.PL
