import Mathlib.NumberTheory.JacobiSum.Basic
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic

/-!
# The Hasse–Davenport product formula for `m = 2`

For a finite field `F` of odd characteristic, a quadratic character `ρ` of `F` and any
multiplicative character `χ` with `χ ≠ 1`, `χρ ≠ 1`, and a primitive additive character `ψ`,

  `g(χ) g(χρ) = χ(2)⁻² g(χ²) g(ρ)`.

This is the `m = 2` case of the Hasse–Davenport product formula, and the finite-field twin of
Legendre's duplication formula `Γ(a) Γ(a + 1/2) = 2^{1 - 2a} √π Γ(2a)`.

The proof is the classical one through Jacobi sums:
* `jacobiSum_self_eq`: `J(χ, χ) = χ(4⁻¹) J(χ, ρ)`, by the change of variables
  `x = (1 + y)/2` and the count `#{y : y² = s} = 1 + ρ(s)` (`sum_sq_eq`);
* then `g(χ)² = J(χ,χ) g(χ²)` and `g(χ) g(ρ) = J(χ,ρ) g(χρ)` give the formula after cancelling
  `g(χ) ≠ 0`.

The quadratic character in a domain `R` is unique (`eq_of_sq_eq_one`), since `Fˣ` is cyclic.

Sorry-free. The statements live over a finite integral domain `F`, which is a field
(`Finite.isField_of_domain`; the field structure is derived here, not assumed), and any
commutative domain `R` for the values.
-/

namespace HasseDavenport

open Finset

variable {F R : Type*} [CommRing F] [IsDomain F] [Fintype F] [CommRing R] [IsDomain R]

/-- A finite integral domain is a field. -/
noncomputable local instance instFieldOfFiniteTwo : Field F := (Finite.isField_of_domain F).toField

/-- A nontrivial character with square one sends a generator of `Fˣ` to `-1`. -/
lemma apply_generator_eq_neg_one {g : Fˣ} (hg : ∀ y : Fˣ, y ∈ Submonoid.powers g)
    {φ : MulChar F R} (h1 : φ ≠ 1) (h2 : φ ^ 2 = 1) : φ (g : F) = -1 := by
  have hsq : φ (g : F) ^ 2 = 1 := by
    rw [← MulChar.pow_apply_coe, h2, MulChar.one_apply_coe]
  have hne : φ (g : F) ≠ 1 := by
    intro h
    apply h1
    refine MulChar.ext fun a => ?_
    obtain ⟨n, rfl⟩ := Submonoid.mem_powers_iff _ _ |>.mp (hg a)
    rw [Units.val_pow_eq_pow_val, map_pow, h, one_pow, ← Units.val_pow_eq_pow_val,
      MulChar.one_apply_coe]
  have : (φ (g : F) - 1) * (φ (g : F) + 1) = 0 := by
    linear_combination hsq
  rcases mul_eq_zero.mp this with h | h
  · exact absurd (sub_eq_zero.mp h) hne
  · exact eq_neg_of_add_eq_zero_left h

/-- **Uniqueness of the quadratic character.** Two nontrivial characters of a finite field with
values in a domain, both with square one, are equal. -/
theorem eq_of_sq_eq_one {χ ρ : MulChar F R} (hχ : χ ≠ 1) (hρ : ρ ≠ 1) (hχ2 : χ ^ 2 = 1)
    (hρ2 : ρ ^ 2 = 1) : χ = ρ := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := Fˣ)
  refine MulChar.ext fun a => ?_
  obtain ⟨n, rfl⟩ := Submonoid.mem_powers_iff _ _ |>.mp (hg a)
  rw [Units.val_pow_eq_pow_val, map_pow, map_pow, apply_generator_eq_neg_one hg hχ hχ2,
    apply_generator_eq_neg_one hg hρ hρ2]

/-- A nontrivial character with square one forces `-1 ≠ 1` in the value ring. -/
lemma neg_one_ne_one_of_sq_eq_one {ρ : MulChar F R} (hρ : ρ ≠ 1) (hρ2 : ρ ^ 2 = 1) :
    (-1 : R) ≠ 1 := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := Fˣ)
  intro h
  apply hρ
  refine MulChar.ext fun a => ?_
  obtain ⟨n, rfl⟩ := Submonoid.mem_powers_iff _ _ |>.mp (hg a)
  rw [Units.val_pow_eq_pow_val, map_pow, apply_generator_eq_neg_one hg hρ hρ2, h, one_pow,
    ← Units.val_pow_eq_pow_val, MulChar.one_apply_coe]

variable [DecidableEq F]

variable (F R) in
/-- The quadratic character of `F` with values in `R`. -/
noncomputable def quadR : MulChar F R := (quadraticChar F).ringHomComp (Int.castRingHom R)

omit [IsDomain R] in
lemma quadR_apply (a : F) : quadR F R a = ((quadraticChar F a : ℤ) : R) := rfl

omit [IsDomain R] in
lemma quadR_sq : quadR F R ^ 2 = 1 := by
  rw [quadR, MulChar.ringHomComp_pow, (quadraticChar_isQuadratic F).sq_eq_one,
    MulChar.ringHomComp_one]

omit [IsDomain R] in
lemma quadR_ne_one (hF : ringChar F ≠ 2) (hR : (-1 : R) ≠ 1) : quadR F R ≠ 1 := by
  obtain ⟨a, ha⟩ := quadraticChar_exists_neg_one hF
  intro h
  have ha0 : a ≠ 0 := by
    rintro rfl
    simp at ha
  have := congrArg (fun φ : MulChar F R => φ a) h
  simp only [quadR_apply, ha, MulChar.one_apply (Ne.isUnit ha0)] at this
  exact hR (by exact_mod_cast this)

omit [IsDomain R] in
/-- **Counting square roots.** `∑_y f(y²) = ∑_s f(s) (1 + ρ(s))` for the quadratic character. -/
theorem sum_sq_eq (hF : ringChar F ≠ 2) (f : F → R) :
    ∑ y : F, f (y ^ 2) = ∑ s : F, f s * (1 + quadR F R s) := by
  rw [← Finset.sum_fiberwise Finset.univ (fun y : F => y ^ 2) (fun y => f (y ^ 2))]
  refine Finset.sum_congr rfl fun s _ => ?_
  have hc : (({x : F | x ^ 2 = s}.toFinset.card : ℤ) : R) = 1 + quadR F R s := by
    rw [quadraticChar_card_sqrts hF s, quadR_apply]
    push_cast
    ring
  rw [Finset.sum_congr rfl (g := fun _ => f s) (fun y hy => by
      rw [(Finset.mem_filter.mp hy).2]), Finset.sum_const, nsmul_eq_mul, mul_comm]
  congr 1
  rw [← hc, Set.toFinset_setOf]
  push_cast
  rfl

/-- **The Jacobi-sum identity behind duplication**: `J(χ, χ) = χ(4⁻¹) J(χ, ρ)` for `χ ≠ 1`. -/
theorem jacobiSum_self_eq (hF : ringChar F ≠ 2) {χ : MulChar F R} (hχ : χ ≠ 1) :
    jacobiSum χ χ = χ (4⁻¹) * jacobiSum χ (quadR F R) := by
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  -- `J(χ, χ) = ∑_x χ(x (1 - x))`, then substitute `x = (1 + y)/2`.
  have e1 : jacobiSum χ χ = ∑ y : F, χ (4⁻¹) * χ (1 - y ^ 2) := by
    rw [jacobiSum]
    let e : F ≃ F := (Equiv.addLeft 1).trans (Equiv.mulRight₀ (2⁻¹ : F) (inv_ne_zero h2))
    rw [← e.sum_comp]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [← map_mul, ← map_mul]
    congr 1
    show (1 + y) * 2⁻¹ * (1 - (1 + y) * 2⁻¹) = 4⁻¹ * (1 - y ^ 2)
    rw [show (4 : F)⁻¹ = 2⁻¹ * 2⁻¹ by rw [← mul_inv]; norm_num]
    linear_combination (-(1 + y) * 2⁻¹) * mul_inv_cancel₀ h2
  -- Count square roots.
  have e2 : ∑ y : F, χ (1 - y ^ 2) = ∑ s : F, χ (1 - s) * (1 + quadR F R s) :=
    sum_sq_eq hF (fun s => χ (1 - s))
  have e3 : ∑ s : F, χ (1 - s) = 0 := by
    rw [← (Equiv.subLeft (1 : F)).sum_comp]
    simpa using MulChar.sum_eq_zero_of_ne_one hχ
  rw [e1, ← Finset.mul_sum, e2]
  congr 1
  simp only [mul_add, mul_one, Finset.sum_add_distrib, e3, zero_add]
  rw [jacobiSum_comm, jacobiSum]
  exact Finset.sum_congr rfl fun s _ => mul_comm _ _

/-- **Hasse–Davenport for `m = 2`, with the quadratic character `quadR`.** -/
theorem gaussSum_mul_gaussSum_quadR (hF : ringChar F ≠ 2) {χ : MulChar F R} (hχ2 : χ ^ 2 ≠ 1)
    (hχη : χ * quadR F R ≠ 1) {ψ : AddChar F R} (hψ : ψ.IsPrimitive)
    (hq : (Fintype.card F : R) ≠ 0) :
    gaussSum χ ψ * gaussSum (χ * quadR F R) ψ =
      χ (4⁻¹) * gaussSum (χ ^ 2) ψ * gaussSum (quadR F R) ψ := by
  have hχ : χ ≠ 1 := by rintro rfl; exact hχ2 (one_pow 2)
  have hg : gaussSum χ ψ ≠ 0 := by
    intro h
    have := gaussSum_mul_gaussSum_eq_card hχ hψ
    rw [h, zero_mul] at this
    exact hq this.symm
  have hsq : χ * χ ≠ 1 := by rwa [← sq]
  have j1 := jacobiSum_mul_nontrivial hsq ψ
  have j2 := jacobiSum_mul_nontrivial hχη ψ
  rw [jacobiSum_self_eq hF hχ, ← sq] at j1
  apply mul_left_cancel₀ hg
  linear_combination (-gaussSum (χ * quadR F R) ψ) * j1 + (χ (4⁻¹) * gaussSum (χ ^ 2) ψ) * j2

/-- **Hasse–Davenport for `m = 2`** for any character `ρ` of order two: if `χ ≠ 1`, `χρ ≠ 1`
and `ψ` is primitive, then `g(χ) g(χρ) = χ⁻¹(2)² g(χ²) g(ρ)`. -/
theorem gaussSum_mul_gaussSum_of_orderOf_eq_two {ρ χ : MulChar F R} (hρ : orderOf ρ = 2)
    (hχ : χ ≠ 1) (hχρ : χ * ρ ≠ 1) {ψ : AddChar F R} (hψ : ψ.IsPrimitive)
    (hq : (Fintype.card F : R) ≠ 0) :
    gaussSum χ ψ * gaussSum (χ * ρ) ψ = χ⁻¹ 2 ^ 2 * gaussSum (χ ^ 2) ψ * gaussSum ρ ψ := by
  have hρ1 : ρ ≠ 1 := by rintro rfl; simp at hρ
  have hρ2 : ρ ^ 2 = 1 := by rw [← hρ]; exact pow_orderOf_eq_one ρ
  have hF : ringChar F ≠ 2 := by
    intro h
    have hd := MulChar.orderOf_dvd_card_sub_one (χ := ρ)
    rw [hρ] at hd
    have he := FiniteField.even_card_iff_char_two.mp h
    have hc : 1 < Fintype.card F := Fintype.one_lt_card
    omega
  have hR := neg_one_ne_one_of_sq_eq_one hρ1 hρ2
  have hρη : ρ = quadR F R := eq_of_sq_eq_one hρ1 (quadR_ne_one hF hR) hρ2 quadR_sq
  have hχ2 : χ ^ 2 ≠ 1 := by
    intro h
    exact hχρ (by rw [eq_of_sq_eq_one hχ hρ1 h hρ2, ← sq, hρ2])
  subst hρη
  rw [gaussSum_mul_gaussSum_quadR hF hχ2 hχρ hψ hq, MulChar.inv_apply', ← map_pow]
  congr 3
  rw [inv_pow]; norm_num

end HasseDavenport
