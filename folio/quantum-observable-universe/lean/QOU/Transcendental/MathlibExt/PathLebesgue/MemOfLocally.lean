import QOU.Transcendental.MathlibExt.PathLebesgue
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# `PathLebesgue`, step 2 of 2: `mem_of_locally`

Split from `QOU.Transcendental.MathlibExt.PathLebesgue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_of_locally
-/

set_option autoImplicit false


namespace MathlibExt

open CategoryTheory Set unitInterval Metric
variable {X : Type*} [TopologicalSpace X]

namespace Subgroupoid


/-- **Lebesgue lemma for subgroupoids.** -/
theorem mem_of_locally (S : Subgroupoid (FundamentalGroupoid X)) {ι : Sort*} (R : ι → Set X)
    (hR : ∀ i, IsOpen (R i))
    (hloc : ∀ i {x y : X} (p : Path x y), (∀ t, p t ∈ R i) →
      (⟦p⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈ S.arrows _ _)
    {x y : X} (γ : Path x y) (hγ : ∀ t, ∃ i, γ t ∈ R i) :
    (⟦γ⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈ S.arrows _ _ := by
  set f : C(I, X) := γ.toContinuousMap with hf
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (s := (univ : Set I)) isCompact_univ
    (c := fun i => f ⁻¹' R i) (fun i => (hR i).preimage f.continuous)
    (fun t _ => mem_iUnion.2 (hγ t))
  have hlocal : ∀ s t : I, dist s t < δ →
      pathHom (subPath f s t) ∈
        S.arrows _ _ := by
    intro s t hst
    obtain ⟨i, hi⟩ := hball s (mem_univ _)
    refine hloc i _ fun u => hi ?_
    rw [mem_ball, Subtype.dist_eq, Real.dist_eq, segI_apply]
    rw [Subtype.dist_eq, Real.dist_eq] at hst
    have h1 : (1 - (u : ℝ)) * s + u * t - s = u * (t - s) := by ring
    rw [h1, abs_mul, abs_of_nonneg u.2.1, abs_sub_comm]
    calc (u : ℝ) * |(s : ℝ) - t| ≤ 1 * |(s : ℝ) - t| :=
          mul_le_mul_of_nonneg_right u.2.2 (abs_nonneg _)
      _ < δ := by rw [one_mul]; exact hst
  have hind : ∀ k : ℕ, ∀ t : I, (t : ℝ) ≤ k * (δ / 2) →
      pathHom (subPath f 0 t) ∈
        S.arrows _ _ := by
    intro k
    induction k with
    | zero =>
      intro t ht
      refine hlocal 0 t ?_
      rw [Subtype.dist_eq, Real.dist_eq]
      simp only [Nat.cast_zero, zero_mul] at ht
      have := t.2.1
      simp only [Icc.coe_zero, zero_sub, abs_neg]
      rw [abs_of_nonneg this]; linarith
    | succ k ih =>
      intro t ht
      set s : I := ⟨max ((t : ℝ) - δ / 2) 0, le_max_right _ _,
        max_le (by linarith [t.2.2]) zero_le_one⟩ with hs
      have hs1 : (s : ℝ) ≤ k * (δ / 2) := by
        show max ((t : ℝ) - δ / 2) 0 ≤ k * (δ / 2)
        refine max_le ?_ (by positivity)
        push_cast at ht; linarith
      have hst : dist s t < δ := by
        rw [Subtype.dist_eq, Real.dist_eq]
        show |max ((t : ℝ) - δ / 2) 0 - t| < δ
        rw [abs_lt]; constructor
        · linarith [le_max_left ((t : ℝ) - δ / 2) 0]
        · have := t.2.1
          rcases le_total ((t : ℝ) - δ / 2) 0 with h | h
          · rw [max_eq_right h]; linarith
          · rw [max_eq_left h]; linarith
      have heq : pathHom (subPath f 0 s) ≫
            pathHom (subPath f s t) =
          pathHom (subPath f 0 t) := by
        simp only [pathHom]
        rw [FundamentalGroupoid.comp_eq, ← Path.Homotopic.comp_lift]
        exact Quotient.sound (subPath_trans f 0 s t)
      rw [← heq]
      exact S.mul (ih s hs1) (hlocal s t hst)
  obtain ⟨k, hk⟩ := exists_nat_ge (2 / δ)
  have h1 : ((1 : I) : ℝ) ≤ k * (δ / 2) := by
    rw [Icc.coe_one]
    calc (1 : ℝ) = 2 / δ * (δ / 2) := by field_simp
      _ ≤ k * (δ / 2) := mul_le_mul_of_nonneg_right hk (by positivity)
  refine mem_of_coe_eq S _ γ γ.source γ.target ?_ (hind k 1 h1)
  funext u
  show γ (segI 0 1 u) = γ u
  congr 1; ext; simp [segI_apply]


end Subgroupoid
end MathlibExt
