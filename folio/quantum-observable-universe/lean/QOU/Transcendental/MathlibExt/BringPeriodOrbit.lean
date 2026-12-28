/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.BringPeriodStabilizer
import QOU.Transcendental.MathlibExt.BringPeriodUnique
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvOfRange

/-!
# All Riemann matrices of Bring's curve in Bring's half-plane

The Riemann matrices of a curve are the orbit of one of them under `Sp(8, ℤ)`: another symplectic
basis of the homology changes the matrix by an element of this group. Let `τ₀ P` have the values
`j(τ₀) = -5 · 29³ / 2⁵` and `j(5 τ₀) = -25/2`, as the period matrix of Bring's curve. Then all
matrices `τ₁ P` in its orbit have the same two values, and each element of `Sp(8, ℤ)` that maps such
a matrix into Bring's half-plane stabilizes the half-plane.

Archimedean step: T2 `riemann_matrix_values`
-/

set_option autoImplicit false

open Complex (I)

open scoped ComplexOrder

open SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine BringLineStabilizer

open MathlibExt.SingularModuli (jInv)

open MathlibExt.ModularInvariantOrbits

namespace MathlibExt.BringPeriodStabilizer

/-- **The modular invariant is invariant under `SL₂(ℤ)`.** -/
theorem jInv_moebius {τ τ' : ℂ} (h : 0 < τ.im) (h' : 0 < τ'.im) {a b c d : ℤ}
    (hdet : a * d - b * c = 1) (e : τ' * (c * τ + d) = a * τ + b) : jInv τ' = jInv τ := by
  have hd : (a : ℂ) * d - b * c = 1 := by exact_mod_cast hdet
  have hβ : (c * τ + d : ℂ) ≠ 0 := fun h0 => by
    rw [h0, mul_zero] at e
    have h1 : τ = 0 := by linear_combination -d * e - b * h0 - τ * hd
    rw [h1] at h
    exact lt_irrefl _ h
  rw [eq_div_of_mul_eq hβ e] at h' ⊢
  refine jInv_eq_of_range h one_ne_zero hβ h' fun z => ?_
  constructor
  · rintro ⟨v, rfl⟩
    refine ⟨v 0 * d - v 1 * c, v 1 * a - v 0 * b, ?_⟩
    show 1 * (v 0 * τ + v 1 : ℂ) = _
    push_cast
    linear_combination (-(v 0 * τ + v 1 : ℂ)) * hd
  · rintro ⟨m, n, rfl⟩
    refine ⟨![m * a + n * c, m * b + n * d], ?_⟩
    show 1 * (((![m * a + n * c, m * b + n * d] : Fin 2 → ℤ) 0 : ℂ) * τ +
      ((![m * a + n * c, m * b + n * d] : Fin 2 → ℤ) 1 : ℂ)) = _
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    push_cast
    ring

/-- The points with the two values of `j` are one orbit of `Γ₀(5)`. -/
theorem gamma_iff {τ₀ τ : ℂ} (h0 : 0 < τ₀.im) (hj : jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5)
    (hj5 : jInv (5 * τ₀) = -25 / 2) (h : 0 < τ.im) :
    (∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ₀ + d) = a * τ₀ + b) ↔
      jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ) = -25 / 2 := by
  constructor
  · rintro ⟨a, b, c, d, hdet, e⟩
    have im5 : ∀ {t : ℂ}, 0 < t.im → 0 < (5 * t).im := fun {t} ht => by simp; exact ht
    constructor
    · rw [← hj]
      exact jInv_moebius h0 h (a := a) (b := b) (c := 5 * c) (d := d) (by linear_combination hdet)
        (by push_cast; exact e)
    · rw [← hj5]
      exact jInv_moebius (im5 h0) (im5 h) (a := a) (b := 5 * b) (c := c) (d := d)
        (by linear_combination hdet) (by push_cast; linear_combination 5 * e)
  · rintro ⟨h1, h2⟩
    exact BringPeriodUnique.period_unique h h0 h1 hj h2 hj5

theorem smul_polEnd_mem_halfPlane_iff {τ : ℂ} : τ • polEnd ∈ halfPlane I ↔ 0 < τ.im := by
  constructor
  · intro hτ
    have h1 := (smul_polEnd_mem_siegelSet_iff I τ).1 hτ.1 eOne fun e => by
      have := congrFun e 0
      simp [eOne] at this
    have h2 : stdH (eOne : Fin 4 → ℂ) (polEnd eOne) = 4 := by
      simp [stdH, dot4, polEnd, polC, eOne]; norm_num
    rw [h2, Complex.lt_def] at h1
    have h3 := h1.1
    simp at h3
    linarith
  · intro h
    refine (mem_halfPlane_iff I _).2 ⟨τ, rfl, (smul_polEnd_mem_siegelSet_iff I τ).2 fun v hv => ?_⟩
    have hs : ∀ z : ℂ, star z * z = ((Complex.normSq z : ℝ) : ℂ) := fun z =>
      Complex.normSq_eq_conj_mul_self.symm
    obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
      by_contra h2
      push_neg at h2
      exact hv (funext h2)
    have h3 := Complex.normSq_pos.2 hi
    have h4 : ∃ r : ℝ, 0 < r ∧ stdH v (polEnd v) = (r : ℂ) := by
      rw [stdH_polC_self]
      simp only [hs]
      refine ⟨Complex.normSq (v 0) + Complex.normSq (v 1) + Complex.normSq (v 2) +
          Complex.normSq (v 3) +
        (Complex.normSq (v 0 + v 1) + Complex.normSq (v 0 + v 2) + Complex.normSq (v 0 - v 3) +
          Complex.normSq (v 1 - v 2) + Complex.normSq (v 1 + v 3) + Complex.normSq (v 2 + v 3)), ?_,
        by push_cast; rfl⟩
      have n := fun z => Complex.normSq_nonneg z
      have n0 := n (v 0)
      have n1 := n (v 1)
      have n2 := n (v 2)
      have n3 := n (v 3)
      have hsum : 0 < Complex.normSq (v 0) + Complex.normSq (v 1) + Complex.normSq (v 2) +
          Complex.normSq (v 3) := by
        fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at h3 <;> linarith
      linarith [n (v 0 + v 1), n (v 0 + v 2), n (v 0 - v 3), n (v 1 - v 2), n (v 1 + v 3),
          n (v 2 + v 3)]
    obtain ⟨r, hr, e⟩ := h4
    have h5 : I * ((star τ - τ) * stdH v (polEnd v)) = ((2 * τ.im * r : ℝ) : ℂ) := by
      rw [e]
      refine Complex.ext ?_ ?_ <;> simp
      ring
    rw [h5]
    exact Complex.zero_lt_real.2 (by positivity)

/-- **All Riemann matrices of Bring's curve in Bring's half-plane** have the same two values of `j`,
and Theorem 1 of Riera and Rodríguez holds for each of them. -/
theorem riemann_matrix_values {τ₀ τ₁ : ℂ} (h0 : 0 < τ₀.im) (hj : jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5)
    (hj5 : jInv (5 * τ₀) = -25 / 2) {N : Blocks E} (hN : IsSymplecticFor stdS N)
    (e : act (bc N) (τ₀ • polEnd) = τ₁ • (polEnd : Module.End ℂ (Fin 4 → ℂ))) (h1 : 0 < τ₁.im) :
    jInv τ₁ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ₁) = -25 / 2 ∧
      ∀ M : Blocks E, IsSymplecticFor stdS M → act (bc M) (τ₁ • polEnd) ∈ halfPlane I →
        (∃ (σ : Equiv.Perm (Fin 5)) (a b c d : ℤ), a * d - 5 * b * c = 1 ∧ M = sE σ * gE a b c d) ∧
          ∀ Z ∈ halfPlane I, act (bc M) Z ∈ halfPlane I := by
  have h2 := smul_polEnd_mem_halfPlane_iff.2 h0
  obtain ⟨⟨σ, a, b, c, d, hdet, rfl⟩, -⟩ := mem_of_act_period h2 hj hN
    (e ▸ smul_polEnd_mem_halfPlane_iff.2 h1)
  have hdet' : (a : ℂ) * d - 5 * b * c = 1 := by exact_mod_cast hdet
  have hu : (5 * c * τ₀ + d : ℂ) ≠ 0 := fun h3 => by
    have h4 := congrArg Complex.im h3
    simp at h4
    rcases h4 with h4 | h4
    · subst h4
      simp at h3
      rw [h3] at hdet
      simp at hdet
    · exact h0.ne' h4
  rw [act_line σ a b c d τ₀ hu.isUnit, Ring.inverse_eq_inv'] at e
  have h5 : (a * τ₀ + b) * (5 * c * τ₀ + d : ℂ)⁻¹ = τ₁ := by
    have h6 := congrFun (LinearMap.congr_fun e eOne) 0
    have h7 : (polEnd (eOne : Fin 4 → ℂ)) 0 = 1 := by
      simp [polEnd, polC, eOne]; norm_num
    simpa [h7] using h6
  have h6 : τ₁ * (5 * c * τ₀ + d) = a * τ₀ + b := by rw [← h5, inv_mul_cancel_right₀ hu]
  obtain ⟨k1, k2⟩ := (gamma_iff h0 hj hj5 h1).1 ⟨a, b, c, d, hdet, h6⟩
  exact ⟨k1, k2, fun M hM hZ => mem_of_act_period (smul_polEnd_mem_halfPlane_iff.2 h1) k1 hM hZ⟩

end MathlibExt.BringPeriodStabilizer
