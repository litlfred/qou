import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Int.Order.Units
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The two-hydrogen-bond factor: what follows and what stays free

The latent heat of water is modelled as `2 · (q − q⁻¹)² · E`, with `E` the O–H bond energy.
This file separates the parts of the factor `2 (q − q⁻¹)²`.

* **The count.** If every molecule donates `d` bonds, a finite network of `n` molecules has `d n`
  bonds, so the bond energy per molecule is `d e` (`bond_energy_sum`). Water has `d = 2`.
* **The power.** An integer Laurent polynomial `f(q)` with `f(q⁻¹) = f(q)` and `f(1) = 0` is
  `(q + q⁻¹ − 2) g(q)` with `g(q⁻¹) = g(q)`; if also `f(−1) = 0`, it is `(q − q⁻¹)² g(q)`
  (`factor_of_vanish_one`, `factor_of_vanish_both`). Without higher powers than `q^{±2}` only the
  integer multiples of `(q − q⁻¹)²` are left (`low_degree_multiple`).
* **What stays free.** Every `c (q − q⁻¹)^{2(n+1)}`, `c ≥ 1`, meets the same conditions, and the
  latent heats for different `c` differ (`hydrogen_bond_factor_free`).
* **Cooperativity.** The symmetric factors equal to `1` at `q = 1` are `1 + (q + q⁻¹ − 2) g(q)`
  (`cooperativity_iff`), so both `1` and `q + q⁻¹ − 1` are allowed.

The Laurent polynomials have integer coefficients; values are taken in any commutative ring, and
in any ordered one where a sign is used. The case `ε = 1` of `exists_symmetric_quotient`, without
the symmetry of the quotient, is `QOU.Mass.InvolutionStatisticGeneral.sq_dvd_of_invert`.
-/

set_option autoImplicit false

namespace QOU.Molecular.HydrogenBondFactorFree

open LaurentPolynomial Finset

/-! ## The count -/

/-- If every molecule donates `d` bonds of energy `e`, the bonds together carry `d · e` per
molecule. -/
theorem bond_energy_sum {B M A : Type*} [Fintype B] [Fintype M] [DecidableEq M]
    [AddCommMonoid A] (donor : B → M) (d : ℕ)
    (hd : ∀ m, #{b | donor b = m} = d) (e : A) :
    Fintype.card B = d * Fintype.card M ∧ ∑ _b : B, e = Fintype.card M • (d • e) := by
  have h : Fintype.card B = d * Fintype.card M := by
    rw [← card_univ, card_eq_sum_card_fiberwise (f := donor) (t := univ) (by simp)]
    simp [hd, mul_comm]
  refine ⟨h, ?_⟩
  rw [sum_const, card_univ, h, mul_comm, mul_smul]

/-! ## The power -/

/-- The value of an integer Laurent polynomial at a unit. -/
noncomputable def ev {R : Type*} [CommRing R] (q : Rˣ) : ℤ[T;T⁻¹] →+* R :=
  eval₂ (Int.castRingHom R) q

/-- The symmetric element `q + q⁻¹`. -/
noncomputable def loop : ℤ[T;T⁻¹] := T 1 + T (-1)

/-- The crossing difference `q − q⁻¹`. -/
noncomputable def skein : ℤ[T;T⁻¹] := T 1 - T (-1)

theorem ev_T {R : Type*} [CommRing R] (q : Rˣ) (n : ℤ) : ev q (T n) = ((q ^ n : Rˣ) : R) := by
  simp [ev, eval₂_T]

theorem T_neg_mul : (T (-1) : ℤ[T;T⁻¹]) * T 1 = 1 := by rw [← T_add]; simp

theorem ev_sign_invert (ε : ℤˣ) (f : ℤ[T;T⁻¹]) : ev ε (invert f) = ev ε f := by
  induction f using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
  | C_mul_T n a =>
    rw [map_mul, invert_T, invert_C, map_mul, map_mul, ev_T, ev_T, zpow_neg, Int.units_inv_eq_self]

theorem dvd_of_ev_sign (ε : ℤˣ) (f : ℤ[T;T⁻¹]) (hf : ev ε f = 0) :
    (T 1 - C (ε : ℤ) : ℤ[T;T⁻¹]) ∣ f := by
  obtain ⟨n, p, hp⟩ := exists_T_pow f
  have hroot : p.IsRoot (ε : ℤ) := by
    have h := congrArg (ev ε) hp
    rw [map_mul, hf, zero_mul, ev, eval₂_toLaurent] at h
    rw [Polynomial.IsRoot, Polynomial.eval, ← h,
      show Int.castRingHom ℤ = RingHom.id ℤ from RingHom.ext_int _ _]
  obtain ⟨g, hg⟩ := Polynomial.dvd_iff_isRoot.2 hroot
  refine ⟨Polynomial.toLaurent g * T (-(n : ℤ)), ?_⟩
  have hT : (T (n : ℤ) : ℤ[T;T⁻¹]) * T (-(n : ℤ)) = 1 := by rw [← T_add]; simp
  calc f = f * T n * T (-(n : ℤ)) := by rw [mul_assoc, hT, mul_one]
    _ = _ := by
      rw [← hp, hg, map_mul, map_sub, Polynomial.toLaurent_X, Polynomial.toLaurent_C]
      ring

theorem sq_sign (ε : ℤˣ) : (C (ε : ℤ) : ℤ[T;T⁻¹]) * C (ε : ℤ) = 1 := by
  rw [← map_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one, map_one]

theorem T_sub_sign_ne_zero (ε : ℤˣ) : (T 1 - C (ε : ℤ) : ℤ[T;T⁻¹]) ≠ 0 := by
  intro h
  have h1 := congrArg (ev (-ε)) h
  rcases Int.units_eq_one_or ε with rfl | rfl <;> simp [ev, eval₂_T] at h1

/-- A symmetric Laurent polynomial that vanishes at `ε = ±1` is `(q + q⁻¹ − 2ε)` times a
symmetric one. -/
theorem exists_symmetric_quotient (ε : ℤˣ) (f : ℤ[T;T⁻¹]) (hs : invert f = f)
    (hf : ev ε f = 0) : ∃ g, invert g = g ∧ f = (loop - 2 * C (ε : ℤ)) * g := by
  obtain ⟨g, rfl⟩ := dvd_of_ev_sign ε f hf
  have hT := T_neg_mul
  have he := sq_sign ε
  have hbar : invert (T 1 - C (ε : ℤ) : ℤ[T;T⁻¹]) =
      -(C (ε : ℤ) * T (-1)) * (T 1 - C (ε : ℤ)) := by
    rw [map_sub, invert_T, invert_C]
    linear_combination C (ε : ℤ) * hT - T (-1) * he
  have hg : g = -(C (ε : ℤ) * T (-1)) * invert g := by
    rw [map_mul, hbar] at hs
    refine mul_left_cancel₀ (T_sub_sign_ne_zero ε) ?_
    linear_combination -hs
  have h0 : ev ε g = 0 := by
    have h := congrArg (ev ε) hg
    rw [map_mul, ev_sign_invert, map_neg, map_mul, ev_T] at h
    have h1 : ev ε (C (ε : ℤ)) * ((ε ^ (-1 : ℤ) : ℤˣ) : ℤ) = 1 := by
      rcases Int.units_eq_one_or ε with rfl | rfl <;> simp [ev]
    rw [h1] at h
    omega
  obtain ⟨k, rfl⟩ := dvd_of_ev_sign ε g h0
  have hk : (T 1 - C (ε : ℤ)) * ((T 1 - C (ε : ℤ)) * k) =
      (loop - 2 * C (ε : ℤ)) * (T 1 * k) := by
    rw [loop]
    linear_combination k * he - k * hT
  have hl : (loop - 2 * C (ε : ℤ) : ℤ[T;T⁻¹]) ≠ 0 := by
    intro h
    have h1 : (T 1 - C (ε : ℤ) : ℤ[T;T⁻¹]) * (T 1 - C (ε : ℤ)) = 0 := by
      rw [loop] at h
      linear_combination T 1 * h + he - hT
    exact T_sub_sign_ne_zero ε (mul_self_eq_zero.1 h1)
  have hli : invert (loop - 2 * C (ε : ℤ)) = loop - 2 * C (ε : ℤ) := by
    rw [loop, map_sub, map_add, invert_T, invert_T, map_mul, invert_C, neg_neg, map_ofNat]
    ring
  refine ⟨T 1 * k, mul_left_cancel₀ hl ?_, hk⟩
  rw [hk, map_mul, hli] at hs
  exact hs

theorem loop_invert : invert loop = loop := by
  rw [loop, map_add, invert_T, invert_T, neg_neg, add_comm]

theorem skein_sq : skein ^ 2 = (loop - 2) * (loop + 2) := by
  rw [skein, loop]
  linear_combination -4 * T_neg_mul

/-- A symmetric factor vanishes at `q = 1` exactly when it is `(q + q⁻¹ − 2) g` with `g`
symmetric: it is at least of second order in `q − 1`. -/
theorem factor_of_vanish_one (f : ℤ[T;T⁻¹]) :
    (invert f = f ∧ ev (1 : ℤˣ) f = 0) ↔ ∃ g, invert g = g ∧ f = (loop - 2) * g := by
  constructor
  · rintro ⟨hs, h1⟩
    simpa using exists_symmetric_quotient 1 f hs h1
  · rintro ⟨g, hg, rfl⟩
    refine ⟨by rw [map_mul, map_sub, loop_invert, hg, map_ofNat], ?_⟩
    rw [map_mul, map_sub, loop, map_add, ev_T, ev_T, map_ofNat]
    simp

/-- A symmetric factor vanishes at `q = 1` and at `q = −1` exactly when it is `(q − q⁻¹)² g` with
`g` symmetric. -/
theorem factor_of_vanish_both (f : ℤ[T;T⁻¹]) :
    (invert f = f ∧ ev (1 : ℤˣ) f = 0 ∧ ev (-1 : ℤˣ) f = 0) ↔
      ∃ g, invert g = g ∧ f = skein ^ 2 * g := by
  constructor
  · rintro ⟨hs, h1, h2⟩
    obtain ⟨g, hg, rfl⟩ := (factor_of_vanish_one f).1 ⟨hs, h1⟩
    have h3 : ev (-1 : ℤˣ) g = 0 := by
      rw [map_mul, map_sub, loop, map_add, ev_T, ev_T, map_ofNat] at h2
      simpa using h2
    obtain ⟨k, hk, rfl⟩ := exists_symmetric_quotient (-1) g hg h3
    refine ⟨k, hk, ?_⟩
    rw [skein_sq, Units.val_neg, Units.val_one, map_neg, map_one]
    ring
  · rintro ⟨g, hg, rfl⟩
    rw [skein_sq]
    refine ⟨by rw [map_mul, map_mul, map_sub, map_add, loop_invert, hg, map_ofNat], ?_, ?_⟩ <;>
    · rw [map_mul, map_mul, map_sub, map_add, loop, map_add, ev_T, ev_T, map_ofNat]
      simp

/-- The step `1 − q⁻¹` is not symmetric, so its square is not an allowed factor; the step times its
mirror image is `−(q + q⁻¹ − 2)`. -/
theorem step_not_symmetric :
    invert ((1 - T (-1) : ℤ[T;T⁻¹]) ^ 2) ≠ (1 - T (-1)) ^ 2 ∧
      (1 - T (-1) : ℤ[T;T⁻¹]) * invert (1 - T (-1)) = -(loop - 2) := by
  have hi : invert (1 - T (-1) : ℤ[T;T⁻¹]) = 1 - T 1 := by
    rw [map_sub, map_one, invert_T, neg_neg]
  refine ⟨fun h => ?_, ?_⟩
  · rw [map_pow, hi] at h
    have h1 := congrArg (ev (Units.mk0 (2 : ℚ) two_ne_zero)) h
    norm_num [ev_T] at h1
  · rw [hi, loop]
    linear_combination T_neg_mul

/-- With no power beyond `q^{±2}`, the two vanishing conditions leave the integer multiples of
`(q − q⁻¹)²`. -/
theorem low_degree_multiple (a b d : ℤ)
    (h1 : ev (1 : ℤˣ) (C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d) = 0)
    (h2 : ev (-1 : ℤˣ) (C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d) = 0) :
    C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d = C a * skein ^ 2 := by
  simp only [map_add, map_mul, ev_T] at h1 h2
  simp [ev] at h1 h2
  obtain rfl : b = 0 := by omega
  obtain rfl : d = -2 * a := by omega
  have h3 : (T 2 : ℤ[T;T⁻¹]) = T 1 * T 1 := by rw [← T_add]; norm_num
  have h4 : (T (-2) : ℤ[T;T⁻¹]) = T (-1) * T (-1) := by rw [← T_add]; norm_num
  rw [skein, h3, h4, map_zero, map_mul, map_neg, map_ofNat]
  linear_combination 2 * C a * T_neg_mul

/-! ## What stays free -/

/-- The factor with multiple `c` and power `2(n+1)`. -/
noncomputable def trial (c n : ℕ) : ℤ[T;T⁻¹] := (c : ℤ[T;T⁻¹]) * skein ^ (2 * (n + 1))

theorem ev_trial {R : Type*} [CommRing R] (q : Rˣ) (c n : ℕ) :
    ev q (trial c n) = (c : R) * ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ (2 * (n + 1)) := by
  rw [trial, skein, map_mul, map_natCast, map_pow, map_sub, ev_T, ev_T, zpow_one, zpow_neg_one]

/-- Every `c (q − q⁻¹)^{2(n+1)}` is symmetric and vanishes at `q = ±1`. For `q > 0`, `q ≠ 1` in an
ordered commutative ring and a bond energy `E > 0`, the latent heat `2 f(q) E` is positive for
`c ≥ 1`, and strictly increasing in `c`. -/
theorem hydrogen_bond_factor_free {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q : Rˣ) (hq : 0 < (q : R)) (hq1 : (q : R) ≠ 1) (E : R) (hE : 0 < E)
    (n : ℕ) :
    (∀ c, invert (trial c n) = trial c n ∧ ev (1 : ℤˣ) (trial c n) = 0 ∧
      ev (-1 : ℤˣ) (trial c n) = 0) ∧
    (∀ c, 1 ≤ c → 0 < 2 * ev q (trial c n) * E) ∧
    StrictMono fun c => 2 * ev q (trial c n) * E := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hne : (q : R) - ((q⁻¹ : Rˣ) : R) ≠ 0 := by
    intro h
    have h1 : ((q : R) - 1) * (q + 1) = 0 := by linear_combination (q : R) * h + hqi
    rcases mul_eq_zero.1 h1 with h2 | h2
    · exact hq1 (sub_eq_zero.1 h2)
    · linarith
  have hpos : 0 < ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ (2 * (n + 1)) := by
    rw [pow_mul]; exact pow_pos (sq_pos_of_ne_zero hne) _
  have hmono : StrictMono fun c => 2 * ev q (trial c n) * E := by
    intro a b hab
    have h : (a : R) < b := Nat.cast_lt.2 hab
    simp only [ev_trial]
    have := mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right h hpos) hE
    linarith
  refine ⟨fun c => ?_, fun c hc => ?_, hmono⟩
  · refine (factor_of_vanish_both _).2 ⟨(c : ℤ[T;T⁻¹]) * skein ^ (2 * n), ?_, ?_⟩
    · rw [pow_mul, skein_sq, map_mul, map_natCast, map_pow, map_mul, map_sub, map_add,
        loop_invert, map_ofNat]
    · rw [trial]; ring
  · have h := hmono (show 0 < c by omega)
    simpa [ev_trial] using h

/-! ## Cooperativity -/

/-- A symmetric factor equal to `1` at `q = 1` is `1 + (q + q⁻¹ − 2) g` with `g` symmetric. The
choices `g = 0` and `g = 1` give `1` and `q + q⁻¹ − 1`. -/
theorem cooperativity_iff (f : ℤ[T;T⁻¹]) :
    (invert f = f ∧ ev (1 : ℤˣ) f = 1) ↔ ∃ g, invert g = g ∧ f = 1 + (loop - 2) * g := by
  have h := factor_of_vanish_one (f - 1)
  rw [map_sub, map_sub, map_one, map_one, sub_left_inj, sub_eq_zero] at h
  rw [h]
  exact exists_congr fun g => and_congr_right fun _ => sub_eq_iff_eq_add'

/-! ## Together -/

/-- **What the count and the symmetry say about the two-hydrogen-bond factor, and what they leave
free.** The bond count; the two factor theorems; the step `1 − q⁻¹` excluded; the multiples of
`(q − q⁻¹)²` in low degree; the free multiple; the cooperativity factor. -/
theorem two_hydrogen_bond_factor {B M R : Type*} [Fintype B] [Fintype M] [DecidableEq M]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (donor : B → M) (d : ℕ)
    (hd : ∀ m, #{b | donor b = m} = d) (e : R)
    (q : Rˣ) (hq : 0 < (q : R)) (hq1 : (q : R) ≠ 1) (E : R) (hE : 0 < E) :
    (Fintype.card B = d * Fintype.card M ∧ ∑ _b : B, e = Fintype.card M • (d • e)) ∧
    (∀ f : ℤ[T;T⁻¹], (invert f = f ∧ ev (1 : ℤˣ) f = 0) ↔
      ∃ g, invert g = g ∧ f = (loop - 2) * g) ∧
    (∀ f : ℤ[T;T⁻¹], (invert f = f ∧ ev (1 : ℤˣ) f = 0 ∧ ev (-1 : ℤˣ) f = 0) ↔
      ∃ g, invert g = g ∧ f = skein ^ 2 * g) ∧
    (invert ((1 - T (-1) : ℤ[T;T⁻¹]) ^ 2) ≠ (1 - T (-1)) ^ 2 ∧
      (1 - T (-1) : ℤ[T;T⁻¹]) * invert (1 - T (-1)) = -(loop - 2)) ∧
    (∀ a b d : ℤ, ev (1 : ℤˣ) (C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d) = 0 →
      ev (-1 : ℤˣ) (C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d) = 0 →
      C a * (T 2 + T (-2)) + C b * (T 1 + T (-1)) + C d = C a * skein ^ 2) ∧
    (∀ n, (∀ c, invert (trial c n) = trial c n ∧ ev (1 : ℤˣ) (trial c n) = 0 ∧
        ev (-1 : ℤˣ) (trial c n) = 0) ∧
      (∀ c, 1 ≤ c → 0 < 2 * ev q (trial c n) * E) ∧
      StrictMono fun c => 2 * ev q (trial c n) * E) ∧
    (∀ f : ℤ[T;T⁻¹], (invert f = f ∧ ev (1 : ℤˣ) f = 1) ↔
      ∃ g, invert g = g ∧ f = 1 + (loop - 2) * g) :=
  ⟨bond_energy_sum donor d hd e, factor_of_vanish_one, factor_of_vanish_both, step_not_symmetric,
    low_degree_multiple, hydrogen_bond_factor_free q hq hq1 E hE, cooperativity_iff⟩

end QOU.Molecular.HydrogenBondFactorFree
