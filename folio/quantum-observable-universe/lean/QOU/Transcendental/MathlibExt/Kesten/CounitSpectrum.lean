import QOU.Transcendental.MathlibExt.Kesten.RegularRepresentation
import MathlibExt.CompactQuantum.DirectSum

/-!
# A bounded counit puts the dimension in the spectrum of the character

If the counit `ε` is bounded by a multiple of the reduced norm, then the dimension `n` of each
unitary corepresentation `u` is in the spectrum of `Re χ(u)` in the reduced C*-algebra.

*Why.* `c = n - Re χ(u)` has `ε(c) = 0`. If `b c = 1` in `A_red`, approximate `b` by `a` in `A`:
then `1 = ε(1 - a c) ≤ C ‖1 - a c‖ → 0`.

Archimedean step: T3 card_mem_spectrum

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1
-- Ref: [kyed2008-l2-betti-coamenable] Theorem 4.4
-/

set_option autoImplicit false

open Finset Coalgebra

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- If the counit is bounded for the reduced norm, the dimension of `u` is in the spectrum of `Re
χ(u)`. -/
theorem card_mem_spectrum (V : G.GNS) {C : ℝ} (h : ∀ a, ‖counit (R := ℂ) a‖ ≤ C * ‖V.lam a‖)
    {ι : Type w} [Fintype ι] [DecidableEq ι] (u : UnitaryCorep ℂ A ι) :
    (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep)) := by
  haveI := G.faithful
  set T := reChar u.toCorep with hT
  intro hz
  obtain ⟨b, hb⟩ := hz.exists_left_inv
  have hb' : (b : V.H →L[ℂ] V.H) * V.lam (algebraMap ℂ A (Fintype.card ι) - T) = 1 := by
    have := congrArg (Subtype.val) hb
    rw [map_sub, AlgHomClass.commutes]
    exact this
  set c := algebraMap ℂ A (Fintype.card ι) - T
  have hc : counit (R := ℂ) c = 0 := by
    simp only [c, hT, reChar, map_sub, map_smul, map_add, G.counit_star_all, u.counit_character,
      Bialgebra.counit_algebraMap, star_natCast, smul_eq_mul]
    ring
  have hC : 0 ≤ C := by
    by_contra hC
    have h1 := h 1
    rw [Bialgebra.counit_one, norm_one] at h1
    nlinarith [norm_nonneg (V.lam (1 : A))]
  set D := C * ‖V.lam c‖
  have hD : 0 ≤ D := by positivity
  obtain ⟨y, hy, hyb⟩ := Metric.mem_closure_iff.1 b.2 (1 / (D + 1)) (by positivity)
  obtain ⟨a, rfl⟩ := hy
  have h1 := h (1 - a * c)
  rw [map_sub, Bialgebra.counit_mul, hc, mul_zero, sub_zero, Bialgebra.counit_one,
    norm_one, map_sub,
    map_one, map_mul, ← hb', ← sub_mul] at h1
  have h2 := h1.trans (mul_le_mul_of_nonneg_left (norm_mul_le _ _) hC)
  rw [dist_eq_norm] at hyb
  have h4 : C * (‖(b : V.H →L[ℂ] V.H) - V.lam a‖ * ‖V.lam c‖) ≤ 1 / (D + 1) * D := by
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_right hyb.le hD
  have h5 : 1 / (D + 1) * D < 1 := by
    rw [one_div_mul_eq_div, div_lt_one (by positivity)]; linarith
  exact absurd (h2.trans h4) (not_le.2 h5)

end MathlibExt.CompactQuantumGroup
