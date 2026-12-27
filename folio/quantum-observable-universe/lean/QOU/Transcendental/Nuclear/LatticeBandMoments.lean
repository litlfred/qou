import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Nuclear.LatticeBandFermiLevel

/-!
# `QOU.Transcendental.Nuclear.LatticeBandMoments` — the two moments on a finite periodic lattice

Bean `qou-v0gn`. `G` is a finite abelian group (a lattice modulo a period), `S` its set of
neighbours: twelve elements, closed under negation, without `0`. The eigenvalues of the neighbour
sum are `λ_χ = Σ_{s ∈ S} χ(s)`, one for each character `χ`. They are real, their sum is `0` and the
sum of their squares is `12·|G|`, so `LatticeBandFermiLevel.gas_not_fermi_level` applies.
Complex numbers enter through the characters only.
-/

namespace QOU.Transcendental.Nuclear.LatticeBandMoments

open Finset QOU.Nuclear.LatticeBandFermiLevel

variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

/-- On a finite periodic lattice with twelve neighbours, filled to a quarter, the gas value
`y³ = 36·π⁴·t³` lies above the Fermi level. -/
theorem gas_not_fermi_level_periodic (S : Finset G) (h0 : (0 : G) ∉ S) (hneg : ∀ s ∈ S, -s ∈ S)
    (h12 : #S = 12) {t y : ℝ} (ht : 0 < t) (hy : y ^ 3 = 36 * Real.pi ^ 4 * t ^ 3) :
    Fintype.card G < 4 * #{χ : AddChar G ℂ | t * (12 - (∑ s ∈ S, χ s).re) < y} := by
  have hreal : ∀ χ : AddChar G ℂ, (((∑ s ∈ S, χ s).re : ℝ) : ℂ) = ∑ s ∈ S, χ s := by
    intro χ
    rw [← Complex.conj_eq_iff_re, map_sum]
    refine sum_nbij' (fun s => -s) (fun s => -s) hneg hneg (by simp) (by simp) ?_
    intro s _
    rw [AddChar.map_neg_eq_conj]
  have hch : ∀ a : G, ∑ χ : AddChar G ℂ, χ a = if a = 0 then (Fintype.card G : ℂ) else 0 :=
    fun a => AddChar.sum_apply_eq_ite a
  have hc : Fintype.card (AddChar G ℂ) = Fintype.card G := AddChar.card_eq
  have m1 : ∑ χ : AddChar G ℂ, (∑ s ∈ S, χ s).re = 0 := by
    have : ((∑ χ : AddChar G ℂ, (∑ s ∈ S, χ s).re : ℝ) : ℂ) = 0 := by
      push_cast
      simp only [hreal]
      rw [sum_comm]
      refine sum_eq_zero fun s hs => ?_
      rw [hch, if_neg (ne_of_mem_of_not_mem hs h0)]
    exact_mod_cast this
  have m2 : ∑ χ : AddChar G ℂ, (∑ s ∈ S, χ s).re ^ 2
      = 12 * (Fintype.card (AddChar G ℂ) : ℝ) := by
    have : ((∑ χ : AddChar G ℂ, (∑ s ∈ S, χ s).re ^ 2 : ℝ) : ℂ)
        = 12 * (Fintype.card (AddChar G ℂ) : ℂ) := by
      push_cast
      simp only [hreal, sq, sum_mul_sum, ← AddChar.map_add_eq_mul]
      rw [sum_comm]
      have : ∀ s ∈ S, ∑ χ : AddChar G ℂ, ∑ r ∈ S, χ (s + r) = (Fintype.card G : ℂ) := by
        intro s hs
        rw [sum_comm]
        simp only [hch, add_eq_zero_iff_neg_eq]
        rw [sum_ite_eq, if_pos (hneg s hs)]
      rw [sum_congr rfl this, sum_const, h12, hc]
      simp
    exact_mod_cast this
  have := gas_not_fermi_level (fun χ : AddChar G ℂ => (∑ s ∈ S, χ s).re) ht Real.pi_gt_three.le
    m1 m2 hy
  rwa [hc] at this

end QOU.Transcendental.Nuclear.LatticeBandMoments
