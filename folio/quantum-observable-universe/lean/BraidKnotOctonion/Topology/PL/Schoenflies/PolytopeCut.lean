/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Combination
import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# Cutting a polytope by half-spaces, and linear bounds on polytopes

Over any strict ordered field `𝕜`, a *polytope* is the convex hull of a finite set.

* `exists_finset_convexHull_inter_halfspace` — a polytope cut by a half-space is a polytope.
* `exists_finset_convexHull_inter` — the same for finitely many half-spaces.
* `exists_linear_bound` — if `0 ≤ f` on a polytope and `g ≤ 0` wherever `f = 0`, then
  `g ≤ K f` for some `K > 0`. This replaces the compactness arguments of the topological
  category, so no completeness of the field is used.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- An affine function commutes with weighted sums of total weight one. -/
lemma affine_sum {κ : Type*} (f : E →ᵃ[𝕜] 𝕜) (s : Finset κ) (w : κ → 𝕜) (z : κ → E)
    (h : ∑ i ∈ s, w i = 1) : f (∑ i ∈ s, w i • z i) = ∑ i ∈ s, w i * f (z i) := by
  have e : ∀ x, f x = f.linear x + f 0 := fun x => by simpa using f.map_vadd 0 x
  rw [e, map_sum]
  simp_rw [e (z _), mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, h, one_mul, map_smul,
    smul_eq_mul]

/-- **A polytope cut by a half-space is a polytope.** -/
theorem exists_finset_convexHull_inter_halfspace [DecidableEq E] (V : Finset E) (f : E →ᵃ[𝕜] 𝕜) :
    ∃ W : Finset E, convexHull 𝕜 (V : Set E) ∩ {x | 0 ≤ f x} = convexHull 𝕜 (W : Set E) := by
  set P := V.filter fun v => 0 ≤ f v with hP
  set N := V.filter fun v => ¬ 0 ≤ f v with hN
  -- the point of the segment from `u` to `n` at which `f` vanishes
  set c : E × E → E := fun p => (f p.1 - f p.2)⁻¹ • ((-f p.2) • p.1 + f p.1 • p.2) with hc
  have hPm : ∀ u ∈ P, u ∈ V ∧ 0 ≤ f u := fun u hu => by simpa [hP] using hu
  have hNm : ∀ n ∈ N, n ∈ V ∧ f n < 0 := fun n hn => by simpa [hN] using hn
  have hconv : Convex 𝕜 {x | 0 ≤ f x} := (convex_Ici (0 : 𝕜)).affine_preimage f
  refine ⟨P ∪ (P ×ˢ N).image c, Subset.antisymm ?_ ?_⟩
  · rintro x ⟨hx, hfx⟩
    obtain ⟨w, hw0, hw1, rfl⟩ := Finset.mem_convexHull'.mp hx
    have hfs := affine_sum f V w id hw1
    simp only [id] at hfs
    rw [mem_setOf_eq, hfs] at hfx
    set C := convexHull 𝕜 ((P ∪ (P ×ˢ N).image c : Finset E) : Set E) with hC
    have hPC : ∀ u ∈ P, u ∈ C := fun u hu =>
      subset_convexHull 𝕜 _ (by simp only [Finset.coe_union]; exact Or.inl hu)
    have hcC : ∀ p ∈ P ×ˢ N, c p ∈ C := fun p hp =>
      subset_convexHull 𝕜 _ (by
        simp only [Finset.coe_union]; exact Or.inr (Finset.mem_image_of_mem c hp))
    have hsplit : ∀ {M : Type _} [AddCommMonoid M] (g : E → M),
        ∑ v ∈ V, g v = ∑ u ∈ P, g u + ∑ n ∈ N, g n := fun g =>
      (Finset.sum_filter_add_sum_filter_not V _ g).symm
    set a := ∑ u ∈ P, w u * f u with ha
    set b := ∑ n ∈ N, w n * (-f n) with hb
    have hab : b ≤ a := by
      rw [Finset.sum_filter_add_sum_filter_not V (fun v => 0 ≤ f v) _ |>.symm] at hfx
      simp only [hb, mul_neg, Finset.sum_neg_distrib]
      linarith
    have hb0 : ∀ n ∈ N, 0 ≤ w n * (-f n) := fun n hn =>
      mul_nonneg (hw0 n (hNm n hn).1) (by linarith [(hNm n hn).2])
    rcases (Finset.sum_nonneg hb0).eq_or_lt with hbz | hbpos
    · -- all the negative weights vanish
      have hz : ∀ n ∈ N, w n = 0 := fun n hn => by
        have := (Finset.sum_eq_zero_iff_of_nonneg hb0).mp hbz.symm n hn
        rcases mul_eq_zero.mp this with h | h
        · exact h
        · linarith [(hNm n hn).2]
      have h1 : ∑ v ∈ V, w v • v = ∑ u ∈ P, w u • u := by
        rw [← Finset.sum_filter_add_sum_filter_not V (fun v => 0 ≤ f v),
          Finset.sum_eq_zero (s := V.filter fun v => ¬ 0 ≤ f v)
            (fun n hn => by rw [hz n hn, zero_smul]), add_zero]
      have h2 : ∑ u ∈ P, w u = 1 := by
        rw [← hw1, ← Finset.sum_filter_add_sum_filter_not V (fun v => 0 ≤ f v),
          Finset.sum_eq_zero (s := V.filter fun v => ¬ 0 ≤ f v) (fun n hn => hz n hn), add_zero]
      rw [h1]
      exact (convex_convexHull 𝕜 _).sum_mem (fun u hu => hw0 u (hPm u hu).1) h2 hPC
    · have ha0 : 0 < a := lt_of_lt_of_le hbpos hab
      set ω : E ⊕ E × E → 𝕜 := Sum.elim (fun u => w u * (1 - b / a))
        (fun p => w p.1 * w p.2 * (f p.1 - f p.2) / a) with hω
      set z : E ⊕ E × E → E := Sum.elim (fun u => u) c with hz
      have hd : ∀ p ∈ P ×ˢ N, 0 < f p.1 - f p.2 := fun p hp => by
        obtain ⟨h1, h2⟩ := Finset.mem_product.mp hp
        linarith [(hPm _ h1).2, (hNm _ h2).2]
      have key : ∑ i ∈ P.disjSum (P ×ˢ N), ω i • z i = ∑ v ∈ V, w v • v := by
        rw [Finset.sum_disjSum]
        simp only [hω, hz, Sum.elim_inl, Sum.elim_inr]
        have e : ∀ p ∈ P ×ˢ N, (w p.1 * w p.2 * (f p.1 - f p.2) / a) • c p =
            (w p.2 * (-f p.2)) • ((w p.1 / a) • p.1) + (w p.1 * f p.1) • ((w p.2 / a) • p.2) := by
          intro p hp
          have hi := mul_inv_cancel₀ (hd p hp).ne'
          simp only [hc, smul_smul, smul_add]
          congr 2
          · linear_combination (w p.1 * w p.2 / a * (-f p.2)) * hi
          · linear_combination (w p.1 * w p.2 / a * f p.1) * hi
        rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_product,
          Finset.sum_product]
        simp_rw [← Finset.sum_smul]
        rw [← hb, Finset.sum_comm]
        simp_rw [← Finset.sum_smul]
        rw [← ha, ← Finset.sum_filter_add_sum_filter_not V (fun v => 0 ≤ f v)
          (fun v => w v • v), ← add_assoc, ← Finset.sum_add_distrib]
        congr 1
        · refine Finset.sum_congr rfl fun u _ => ?_
          rw [smul_smul, ← add_smul]
          congr 1
          ring
        · refine Finset.sum_congr rfl fun u _ => ?_
          rw [smul_smul]
          congr 1
          linear_combination w u * mul_inv_cancel₀ ha0.ne'
      have hone : ∑ i ∈ P.disjSum (P ×ˢ N), ω i = 1 := by
        rw [Finset.sum_disjSum]
        simp only [hω, Sum.elim_inl, Sum.elim_inr]
        have e : ∀ p ∈ P ×ˢ N, w p.1 * w p.2 * (f p.1 - f p.2) / a =
            (w p.2 * (-f p.2)) * (w p.1 / a) + (w p.1 * f p.1) * (w p.2 / a) := by
          intro p _
          ring
        rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_product,
          Finset.sum_product]
        simp_rw [← Finset.sum_mul]
        rw [← hb, Finset.sum_comm]
        simp_rw [← Finset.sum_mul]
        have e1 : (∑ u ∈ P, w u) * (1 - b / a) + ∑ u ∈ P, b * (w u / a) = ∑ u ∈ P, w u := by
          rw [Finset.sum_mul, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun u _ => ?_
          ring
        have e2 : ∑ n ∈ N, a * (w n / a) = ∑ n ∈ N, w n :=
          Finset.sum_congr rfl fun u _ => by
            linear_combination w u * mul_inv_cancel₀ ha0.ne'
        rw [← ha, ← add_assoc, e1, e2, ← hsplit w, hw1]
      rw [← key]
      refine (convex_convexHull 𝕜 _).sum_mem ?_ hone ?_
      · rintro (u | p) hi
        · have hu : u ∈ P := by simpa using hi
          exact mul_nonneg (hw0 u (hPm u hu).1) (by rw [sub_nonneg, div_le_one ha0]; exact hab)
        · have hp : p ∈ P ×ˢ N := by simpa using hi
          obtain ⟨h1, h2⟩ := Finset.mem_product.mp hp
          exact div_nonneg (mul_nonneg (mul_nonneg (hw0 _ (hPm _ h1).1) (hw0 _ (hNm _ h2).1))
            (hd p hp).le) ha0.le
      · rintro (u | p) hi
        · exact hPC u (by simpa using hi)
        · exact hcC p (by simpa using hi)
  · refine convexHull_min ?_ ((convex_convexHull 𝕜 _).inter hconv)
    intro x hx
    simp only [Finset.coe_union, Finset.coe_image, mem_union, Finset.mem_coe, mem_image] at hx
    rcases hx with hx | ⟨p, hp, rfl⟩
    · exact ⟨subset_convexHull 𝕜 _ (hPm x hx).1, (hPm x hx).2⟩
    · obtain ⟨h1, h2⟩ := Finset.mem_product.mp hp
      obtain ⟨h1V, h1f⟩ := hPm _ h1
      obtain ⟨h2V, h2f⟩ := hNm _ h2
      have hd : 0 < f p.1 - f p.2 := by linarith
      have hcp : c p = ((f p.1 - f p.2)⁻¹ * (-f p.2)) • p.1 +
          ((f p.1 - f p.2)⁻¹ * f p.1) • p.2 := by
        simp only [hc, smul_add, smul_smul]
      have hs : (f p.1 - f p.2)⁻¹ * (-f p.2) + (f p.1 - f p.2)⁻¹ * f p.1 = 1 := by
        linear_combination mul_inv_cancel₀ hd.ne'
      refine ⟨?_, ?_⟩
      · rw [hcp]
        exact convex_convexHull 𝕜 _ (subset_convexHull 𝕜 _ h1V) (subset_convexHull 𝕜 _ h2V)
          (mul_nonneg (inv_nonneg.mpr hd.le) (by linarith))
          (mul_nonneg (inv_nonneg.mpr hd.le) h1f) hs
      · have h := affine_sum f Finset.univ
          ![(f p.1 - f p.2)⁻¹ * (-f p.2), (f p.1 - f p.2)⁻¹ * f p.1] ![p.1, p.2] (by simpa using hs)
        simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at h
        rw [mem_setOf_eq, hcp, h]
        apply le_of_eq
        ring

/-- **A polytope cut by finitely many half-spaces is a polytope.** -/
theorem exists_finset_convexHull_inter [DecidableEq E] {ι : Type*} (s : Finset ι) (V : Finset E)
    (f : ι → E →ᵃ[𝕜] 𝕜) : ∃ W : Finset E,
      convexHull 𝕜 (V : Set E) ∩ {x | ∀ i ∈ s, 0 ≤ f i x} = convexHull 𝕜 (W : Set E) := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨V, by simp⟩
  | cons i s _ ih =>
    obtain ⟨W, hW⟩ := ih
    obtain ⟨W', hW'⟩ := exists_finset_convexHull_inter_halfspace W (f i)
    refine ⟨W', ?_⟩
    rw [← hW', ← hW]
    ext x
    simp only [Finset.forall_mem_cons, mem_inter_iff, mem_setOf_eq]
    tauto

/-- **Linear bound on a polytope.** If `0 ≤ f` on a polytope and `g ≤ 0` wherever `f` vanishes
there, then `g ≤ K f` on the polytope for some `K > 0`. -/
theorem exists_linear_bound (V : Finset E) (f g : E →ᵃ[𝕜] 𝕜)
    (hf : ∀ x ∈ convexHull 𝕜 (V : Set E), 0 ≤ f x)
    (hg : ∀ x ∈ convexHull 𝕜 (V : Set E), f x = 0 → g x ≤ 0) :
    ∃ K : 𝕜, 0 < K ∧ ∀ x ∈ convexHull 𝕜 (V : Set E), g x ≤ K * f x := by
  have hV : ∀ v ∈ V, v ∈ convexHull 𝕜 (V : Set E) := fun v hv => subset_convexHull 𝕜 _ hv
  refine ⟨1 + ∑ v ∈ V, |g v| / f v, ?_, ?_⟩
  · have : 0 ≤ ∑ v ∈ V, |g v| / f v :=
      Finset.sum_nonneg fun v hv => div_nonneg (abs_nonneg _) (hf v (hV v hv))
    linarith
  · set K := 1 + ∑ v ∈ V, |g v| / f v with hK
    have hvert : ∀ v ∈ V, g v ≤ K * f v := by
      intro v hv
      rcases (hf v (hV v hv)).eq_or_lt with h | h
      · rw [← h, mul_zero]
        exact hg v (hV v hv) h.symm
      · have h1 : |g v| / f v ≤ ∑ v ∈ V, |g v| / f v :=
          Finset.single_le_sum (f := fun v => |g v| / f v)
            (fun v hv => div_nonneg (abs_nonneg _) (hf v (hV v hv))) hv
        have h2 : |g v| = |g v| / f v * f v := (div_mul_cancel₀ _ h.ne').symm
        calc g v ≤ |g v| := le_abs_self _
          _ = |g v| / f v * f v := h2
          _ ≤ K * f v := mul_le_mul_of_nonneg_right (by linarith) h.le
    intro x hx
    obtain ⟨w, hw0, hw1, rfl⟩ := Finset.mem_convexHull'.mp hx
    have e1 := affine_sum f V w id hw1
    have e2 := affine_sum g V w id hw1
    simp only [id] at e1 e2
    rw [e1, e2, Finset.mul_sum]
    refine Finset.sum_le_sum fun v hv => ?_
    calc w v * g v ≤ w v * (K * f v) := mul_le_mul_of_nonneg_left (hvert v hv) (hw0 v hv)
      _ = K * (w v * f v) := by ring

end QOU.MathlibExt.PL
