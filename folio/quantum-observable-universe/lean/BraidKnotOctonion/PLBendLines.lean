/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLMaps
import Mathlib.Data.Fintype.Sigma

/-!
# The bend lines of a PL map of the plane (issue #8902, PL isotopy to Δ-moves, step 2b)

Step 2 of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. A PL map `f` of the plane is affine
on finitely many polyhedra, each cut out by half-planes `u * t + v * s ≤ r`. Their boundary lines
are the **bend lines** of `f`. At a fixed time `t` a non-vertical bend line meets the slice in the
point `s = (r - u * t) / v`, and a vertical one (`v = 0`) does not depend on `s` at all.

## What is a THEOREM here

* `IsPL.exists_bendLines` — there are finitely many bend lines `(u, v, r)` and finitely many affine
  maps `A` such that, on every open slice segment `{t} × (s₁, s₂)` that no non-vertical bend line
  crosses, `f` agrees with one of the `A`.

With the crossing times of `PLCrossTimes.lean` this gives the cells of step 2: between crossing
times the slice is affine between consecutive bend points. Over any ordered field.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {F : Type*} [AddCommGroup F] [Module 𝕜 F]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- A linear functional on the plane in coordinates. -/
theorem linear_plane_apply (φ : 𝕜 × 𝕜 →ₗ[𝕜] 𝕜) (t s : 𝕜) :
    φ (t, s) = φ (1, 0) * t + φ (0, 1) * s := by
  have : ((t, s) : 𝕜 × 𝕜) = t • ((1 : 𝕜), (0 : 𝕜)) + s • ((0 : 𝕜), (1 : 𝕜)) := by
    ext <;> simp
  rw [this, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm t, mul_comm s]

/-- A half-plane `u t + v s ≤ r` that holds at one point of an open slice segment holds on all of it,
when the segment does not contain the bend point. -/
theorem halfplane_slice {u v r t s₀ s₁ s₂ : 𝕜} (h0 : u * t + v * s₀ ≤ r)
    (hs₀ : s₀ ∈ Ioo s₁ s₂) (hb : v ≠ 0 → (r - u * t) / v ∉ Ioo s₁ s₂) {s : 𝕜}
    (hs : s ∈ Ioo s₁ s₂) : u * t + v * s ≤ r := by
  by_cases hv : v = 0
  · subst hv; simpa using h0
  have hb := hb hv
  set b := (r - u * t) / v with hbdef
  have key : ∀ x, u * t + v * x - r = v * (x - b) := by
    intro x; rw [hbdef]; field_simp; ring
  have k0 := key s₀
  have ks := key s
  simp only [mem_Ioo, not_and_or, not_lt] at hb hs₀ hs
  -- `s₀` and `s` are on the same side of `b`
  have hne : s₀ ≠ b := by
    intro he; rcases hb with hb | hb <;> [linarith [hs₀.1]; linarith [hs₀.2]]
  have side : (0 < s₀ - b ∧ 0 < s - b) ∨ (s₀ - b < 0 ∧ s - b < 0) := by
    rcases hb with hb | hb
    · left; constructor <;> linarith [hs₀.1, hs.1]
    · right; constructor <;> linarith [hs₀.2, hs.2]
  have hle0 : v * (s₀ - b) ≤ 0 := by linarith
  have hlt0 : v * (s₀ - b) < 0 := by
    rcases lt_or_eq_of_le hle0 with h | h
    · exact h
    · exact absurd (sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left hv)) hne
  rcases side with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have hvneg : v < 0 := by
      by_contra hc; push_neg at hc; nlinarith [mul_nonneg hc h1.le]
    nlinarith [mul_neg_of_neg_of_pos hvneg h2]
  · have hvpos : 0 < v := by
      by_contra hc; push_neg at hc; nlinarith [mul_nonneg_of_nonpos_of_nonpos hc h1.le]
    nlinarith [mul_neg_of_pos_of_neg hvpos h2]

/-- **The bend lines of a PL map of the plane.** There are finitely many bend lines `(u k, v k, r k)`
and finitely many affine maps `A i` such that `f` agrees with some `A i` on every open slice segment
`{t} × (s₁, s₂)` that contains no bend point `(r k - u k * t) / v k` of a non-vertical bend line. -/
theorem IsPL.exists_bendLines {f : 𝕜 × 𝕜 → F} (hf : IsPL 𝕜 f) :
    ∃ (κ : Type) (_ : Fintype κ) (u v r : κ → 𝕜) (n : Type) (_ : Fintype n)
      (A : n → 𝕜 × 𝕜 →ᵃ[𝕜] F),
      ∀ t s₁ s₂ s₀ : 𝕜, s₀ ∈ Ioo s₁ s₂ →
        (∀ k, v k ≠ 0 → (r k - u k * t) / v k ∉ Ioo s₁ s₂) →
        ∃ i, ∀ s ∈ Ioo s₁ s₂, f (t, s) = A i (t, s) := by
  classical
  obtain ⟨ι, hι, K, A, hK, hcov, heq⟩ := hf
  choose κ hκ φ r hKe using hK
  refine ⟨Σ i, κ i, inferInstance, fun k => φ k.1 k.2 (1, 0), fun k => φ k.1 k.2 (0, 1),
    fun k => r k.1 k.2, ι, hι, A, ?_⟩
  intro t s₁ s₂ s₀ hs₀ hb
  have hmem : (t, s₀) ∈ ⋃ i, K i := by rw [hcov]; trivial
  obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
  refine ⟨i, fun s hs => heq i ?_⟩
  rw [hKe i] at hi ⊢
  intro k
  have h0 := hi k
  rw [linear_plane_apply] at h0 ⊢
  exact halfplane_slice h0 hs₀ (hb ⟨i, k⟩) hs

end QOU.MathlibExt.PL
