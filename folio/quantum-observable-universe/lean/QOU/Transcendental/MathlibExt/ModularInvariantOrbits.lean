import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Homothety.ExistsHomothety

/-!
# The modular invariant separates the orbits of `SL₂(ℤ)`

If `j(τ) = j(τ')` for two points of the upper half-plane, then `τ = (a τ' + b) / (c τ' + d)` with
integers `a, b, c, d` and `a d - b c = 1`: `exists_smul_of_jInv_eq`.

## The proof

* A lattice is determined by its sums `G₄` and `G₆` (`IsLattice.range_subset`). The Weierstrass
  function satisfies `℘'' = 6 ℘² - 30 G₄` (`IsLattice.deriv_deriv_eq`). If two lattices have the
  same `G₄` and `G₆`, the difference of the two functions vanishes at `0` to an order `m ≥ 5`,
  and the equation gives `m (m - 1) = 12` unless the difference is zero. So the functions agree,
  and so do their poles.
* For the lattice `ℤ τ + ℤ`, `G₄` is a multiple of `E = θ₂⁸ + θ₃⁸ + θ₄⁸`, and `G₆²` is a
  combination of `E³` and `D = (θ₂ θ₃ θ₄)⁸` (`eis_four`, `eis_six_sq`): a form of weight 12 that
  vanishes at the cusp is a multiple of `D`, because its quotient by `D` is invariant and bounded.
* `j = 32 E³ / D`. If `j(τ) = j(τ')`, a number `l` satisfies `G₄(τ) = l⁴ G₄(τ')` and
  `G₆(τ) = l⁶ G₆(τ')` (`exists_homothety`). Then the lattice of `τ` is `l⁻¹` times the lattice of
  `τ'`, and a comparison of the two bases gives the integers.

`Gamma0.lean` applies this to the pair of values `j(τ)`, `j(N τ)`.

Source: T. M. Apostol, *Modular functions and Dirichlet series in number theory*, Chapters 1 and 2.

Archimedean step: T3 `exists_smul_of_jInv_eq`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The modular invariant separates the orbits of `SL₂(ℤ)`.** -/
theorem exists_smul_of_jInv_eq {τ τ' : ℂ} (h : 0 < τ.im) (h' : 0 < τ'.im)
    (hj : jInv τ = jInv τ') :
    ∃ a b c d : ℤ, a * d - b * c = 1 ∧ τ * (c * τ' + d) = a * τ' + b := by
  obtain ⟨l, hl, h4, h6⟩ := exists_homothety h h' hj
  have hli := inv_ne_zero hl
  have L := isLattice_per h
  have L' := isLattice_smul (isLattice_per h') hli
  have e4 : eis (per τ) 4 = eis ((AddMonoidHom.mulLeft l⁻¹).comp (per τ')) 4 := by
    rw [eis_smul, h4, inv_pow, inv_inv]
  have e6 : eis (per τ) 6 = eis ((AddMonoidHom.mulLeft l⁻¹).comp (per τ')) 6 := by
    rw [eis_smul, h6, inv_pow, inv_inv]
  have r1 := L.range_subset L' e4 e6
  have r2 := L'.range_subset L e4.symm e6.symm
  obtain ⟨v, hv⟩ := r1 ⟨![1, 0], rfl⟩
  obtain ⟨w, hw⟩ := r1 ⟨![0, 1], rfl⟩
  obtain ⟨p, hp⟩ := r2 ⟨![1, 0], rfl⟩
  obtain ⟨q, hq⟩ := r2 ⟨![0, 1], rfl⟩
  simp only [AddMonoidHom.comp_apply, AddMonoidHom.coe_mulLeft, per_pair, Int.cast_one,
    Int.cast_zero, one_mul, zero_mul, zero_add, add_zero, mul_one] at hv hw hp hq
  rw [inv_mul_eq_iff_eq_mul₀ hl, per_apply] at hv hw
  rw [eq_inv_mul_iff_mul_eq₀ hl, per_apply] at hp
  replace hq : (q 0 * τ + q 1) * l = 1 := by rw [← per_apply, hq, inv_mul_cancel₀ hl]
  rw [mul_one] at hw
  have key : ∀ m n : ℤ, (m : ℂ) * τ' + n = 0 → m = 0 ∧ n = 0 := fun m n hmn => by
    have h1 : (![m, n] : Fin 2 → ℤ) = 0 :=
      (isLattice_per h').inj ((per_pair τ' m n).trans (hmn.trans (map_zero _).symm))
    exact ⟨congrFun h1 0, congrFun h1 1⟩
  obtain ⟨k1, k2⟩ := key (p 0 * v 0 + p 1 * w 0 - 1) (p 0 * v 1 + p 1 * w 1) (by
    push_cast; linear_combination hp + (p 0 : ℂ) * hv + (p 1 : ℂ) * hw)
  obtain ⟨k3, k4⟩ := key (q 0 * v 0 + q 1 * w 0) (q 0 * v 1 + q 1 * w 1 - 1) (by
    push_cast; linear_combination hq + (q 0 : ℂ) * hv + (q 1 : ℂ) * hw)
  have hdet : (p 0 * q 1 - p 1 * q 0) * (v 0 * w 1 - v 1 * w 0) = 1 := by
    linear_combination (q 0 * v 1 + q 1 * w 1) * k1 + k4 - (q 0 * v 0 + q 1 * w 0) * k2
  have he : τ * (w 0 * τ' + w 1) = v 0 * τ' + v 1 := by rw [hw, hv]; ring
  have hpos : (0 : ℝ) < (v 0 * w 1 - v 1 * w 0 : ℤ) := by
    have h1 := congrArg Complex.re he
    have h2 := congrArg Complex.im he
    simp only [mul_re, mul_im, add_re, add_im, intCast_re, intCast_im, zero_mul, sub_zero,
      add_zero] at h1 h2
    have h3 : τ.im * ((w 0 * τ'.re + w 1) ^ 2 + (w 0 * τ'.im) ^ 2) =
        τ'.im * (v 0 * w 1 - v 1 * w 0 : ℤ) := by
      push_cast
      linear_combination (w 0 * τ'.re + w 1 : ℝ) * h2 - (w 0 * τ'.im : ℝ) * h1
    have h4 : (0 : ℝ) < (w 0 * τ'.re + w 1) ^ 2 + (w 0 * τ'.im) ^ 2 := by
      rcases (show 0 ≤ ((w 0 : ℝ) * τ'.re + w 1) ^ 2 + (w 0 * τ'.im) ^ 2 by positivity).lt_or_eq
        with h5 | h5
      · exact h5
      · exfalso
        have a1 : (w 0 : ℝ) * τ'.im = 0 := by nlinarith [sq_nonneg ((w 0 : ℝ) * τ'.re + w 1)]
        have a2 : (w 0 : ℝ) = 0 := (mul_eq_zero.1 a1).resolve_right h'.ne'
        rw [a2] at h5
        have a3 : (w 1 : ℝ) = 0 := by nlinarith
        refine hl ?_
        rw [← hw]
        have a2' : w 0 = 0 := by exact_mod_cast a2
        have a3' : w 1 = 0 := by exact_mod_cast a3
        simp [a2', a3']
    exact (mul_pos_iff_of_pos_left h').1 (h3 ▸ mul_pos h h4)
  have hone : v 0 * w 1 - v 1 * w 0 = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one' hdet with e | e
    · exact e.2
    · have : 0 < v 0 * w 1 - v 1 * w 0 := by exact_mod_cast hpos
      omega
  exact ⟨v 0, v 1, w 0, w 1, hone, he⟩

end

end MathlibExt.ModularInvariantOrbits
