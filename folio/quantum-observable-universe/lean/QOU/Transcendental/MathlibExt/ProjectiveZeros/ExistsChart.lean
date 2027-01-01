/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsParam
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

set_option autoImplicit false

/-!
# Charts of a smooth projective curve: `exists_chart`

Archimedean step: T3 `exists_chart`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- The tangent space at `v` of the common zeros of the polynomials `P j` in the affine space. -/
def tangent {ι : Type*} {n : ℕ} (P : ι → MvPolynomial (Fin n) ℂ) (v : Fin n → ℂ) : Submodule ℂ (Fin n → ℂ) where
  carrier := {w | ∀ j, ∑ a, eval v (pderiv a (P j)) * w a = 0}
  zero_mem' j := by simp
  add_mem' {w w'} h h' j := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib, h j, h' j, add_zero]
  smul_mem' c w h j := by
    simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c]
    rw [← Finset.mul_sum, h j, mul_zero]

/-- **A chart at a smooth point of a projective curve.** -/
theorem exists_chart {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2) (x₀ : zeros (Set.range P)) :
    ∃ (l i : Fin (m + 2)) (e : OpenPartialHomeomorph (zeros (Set.range P)) ℂ) (g : ℂ → Fin (m + 2) → ℂ), x₀ ∈ e.source ∧
      (∀ x ∈ e.source, x.1 l l ≠ 0 ∧ e x = aff l x i ∧ g (e x) = aff l x) ∧ AnalyticOnNhd ℂ g e.target ∧
      ∀ z ∈ e.target, g z l = 1 ∧ g z i = z := by
  have exists_coord : ∀ {T : Submodule ℂ (Fin (m + 2) → ℂ)} {v : Fin (m + 2) → ℂ} {l : Fin (m + 2)}, Module.finrank ℂ T ≤ 2 → v ∈ T →
      v l ≠ 0 → ∃ i, ∀ w ∈ T, w l = 0 → w i = 0 → w = 0 := by
    intro T v l hT hv hl
    set K := T ⊓ LinearMap.ker (LinearMap.proj (R := ℂ) (φ := fun _ : Fin (m + 2) => ℂ) l)
    have hlt : K < T := lt_of_le_of_ne inf_le_left fun h => hl (h.ge hv).2
    have h1 : Module.finrank ℂ K ≤ 1 := Nat.lt_succ_iff.1 ((Submodule.finrank_lt_finrank_of_lt hlt).trans_le hT)
    obtain ⟨⟨w₀, h₀⟩, hw⟩ := finrank_le_one_iff.1 h1
    by_cases h0 : w₀ = 0
    · refine ⟨l, fun w hw1 hw2 _ => ?_⟩
      obtain ⟨c, hc⟩ := hw ⟨w, hw1, hw2⟩
      have := congrArg Subtype.val hc
      simp only [Submodule.coe_smul_of_tower, h0, smul_zero] at this
      exact this.symm
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 h0
      refine ⟨i, fun w hw1 hw2 hw3 => ?_⟩
      obtain ⟨c, hc⟩ := hw ⟨w, hw1, hw2⟩
      have h2 : c • w₀ = w := congrArg Subtype.val hc
      have h3 : c * w₀ i = 0 := (congrFun h2 i).trans hw3
      rw [← h2, (mul_eq_zero.1 h3).resolve_right hi, zero_smul]
  have hI : ∀ p ∈ Set.range P, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 hP
  obtain ⟨l, hl⟩ := exists_ne_zero x₀
  have hz : ∀ {x : zeros (Set.range P)}, x.1 l l ≠ 0 → ∀ j, eval (aff l x) (P j) = 0 := fun hx j => (aff_spec hI hx).1 _ ⟨j, rfl⟩
  obtain ⟨i, hi⟩ := exists_coord (hs _ (aff_ne_zero hl) (hz hl)) (euler_eq_zero hP (hz hl)) (by rw [aff_self hl]; exact one_ne_zero)
  obtain ⟨U, T, g, hU, hvU, hT, hg, h1, h2⟩ := exists_param P (v := aff l x₀) (l := l) (i := i) fun w hw => hi w hw
  have hne : ∀ z ∈ T, g z ≠ 0 := fun z h0 h => one_ne_zero ((h2 z h0).2.2.1.symm.trans (congrFun h l))
  have hex : ∀ z, ∃ x : zeros (Set.range P), z ∈ T → x.1 = proj (g z) := fun z => by
    by_cases h0 : z ∈ T
    · obtain ⟨x, hx⟩ := exists_point (hne z h0) (Set.forall_mem_range.2 (h2 z h0).2.1)
      exact ⟨x, fun _ => hx⟩
    · exact ⟨x₀, fun h => absurd h h0⟩
  choose q hq using hex
  have hql : ∀ z ∈ T, (q z).1 l l ≠ 0 := fun z h0 => by
    rw [hq z h0]
    exact (proj_diag (hne z h0) l).2 (by rw [(h2 z h0).2.2.1]; exact one_ne_zero)
  have hqa : ∀ z ∈ T, aff l (q z) = g z := fun z h0 => funext fun a => by
    rw [aff, hq z h0, proj_div (hne z h0) (by rw [(h2 z h0).2.2.1]; exact one_ne_zero), (h2 z h0).2.2.1, div_one]
  have hcont := continuousOn_aff (I := Set.range P) l
  refine ⟨l, i, ⟨⟨⟨fun x => aff l x i, q, {x | x.1 l l ≠ 0} ∩ aff l ⁻¹' U, T, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩, ?_, hT⟩, g, ⟨hl, hvU⟩, ?_, hg, ?_⟩
  · exact fun x hx => (h1 _ hx.2 (hz hx.1) (aff_self hx.1)).1
  · exact fun z h0 => ⟨hql z h0, by rw [Set.mem_preimage, hqa z h0]; exact (h2 z h0).1⟩
  · intro x hx
    have h3 := h1 _ hx.2 (hz hx.1) (aff_self hx.1)
    exact eq_of_aff hI (hql _ h3.1) hx.1 ((hqa _ h3.1).trans h3.2)
  · intro z h0
    change aff l (q z) i = z
    rw [hqa z h0]
    exact (h2 z h0).2.2.2
  · exact ((continuous_apply i).comp_continuousOn hcont).mono fun x hx => hx.1
  · refine Topology.IsInducing.subtypeVal.continuousOn_iff.2 ?_
    exact (continuousOn_proj.comp hg.continuousOn hne).congr hq
  · exact hcont.isOpen_inter_preimage (isOpen_coord l) hU
  · exact fun x hx => ⟨hx.1, rfl, (h1 _ hx.2 (hz hx.1) (aff_self hx.1)).2⟩
  · exact fun z h0 => (h2 z h0).2.2

end ProjectiveZeros
