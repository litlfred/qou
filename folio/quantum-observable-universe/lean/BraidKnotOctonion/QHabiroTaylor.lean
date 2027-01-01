import MathlibExt.TorusJones.Morton
import BraidKnotOctonion.QHabiroCompletion
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand
import Mathlib.Algebra.Group.ForwardDiff

/-!
# The Taylor series at `q = 1` of an element of the Habiro ring

`jet x` is the image in `ℤ⟦q - 1⟧` of an element `x` of the Habiro ring. If the values of `q^e x` at
the roots of unity of order `N` are those of Laurent polynomials `J N`, and the Taylor coefficients
    of
the `J N` are polynomials in `N`, then `jet x` is given by these polynomials at `N = 0`
(`jet_eq_of_values`). The proof uses that `Φ_{p^r}` is a power of `q - 1` modulo `p`, and that an
integer valued polynomial takes values at `p^r` which tend `p`-adically to the value at `0`.

-- Ref: [habiro2004cyclotomic] K. Habiro, *Cyclotomic completions of polynomial rings*, Publ. RIMS
40 (2004).
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones

namespace QOU.BraidKnot.QHabiro

/-- The unit `1 + T` of the ring of formal power series. -/
noncomputable def oneAdd (A : Type*) [CommRing A] : (PowerSeries A)ˣ where
  val := 1 + PowerSeries.X
  inv := PowerSeries.invOfUnit (1 + PowerSeries.X) 1
  val_inv := PowerSeries.mul_invOfUnit _ _ (by simp)
  inv_val := by rw [mul_comm]; exact PowerSeries.mul_invOfUnit _ _ (by simp)

/-- The Taylor expansion at `q = 1` of a polynomial in `q`. -/
noncomputable def taylorOne : Polynomial ℤ →+* PowerSeries ℤ :=
  Polynomial.eval₂RingHom (Int.castRingHom _) (1 + PowerSeries.X)

theorem taylorOne_X : taylorOne Polynomial.X = 1 + PowerSeries.X := by simp [taylorOne]

theorem X_pow_dvd_taylorOne (n : ℕ) : (PowerSeries.X ^ n : PowerSeries ℤ) ∣ taylorOne (qPoch n) :=
    by
  rw [qPoch, map_prod]
  have h : ∀ k ∈ range n, (PowerSeries.X : PowerSeries ℤ) ∣ taylorOne (1 - Polynomial.X ^ (k + 1))
      :=
    fun k _ => by
      rw [map_sub, map_one, map_pow, taylorOne_X, PowerSeries.X_dvd_iff]; simp
  simpa using prod_dvd_prod_of_dvd _ _ h

theorem coeff_taylorOne_eq_zero {n j : ℕ} (hj : j < n) {P : Polynomial ℤ} (hP : P ∈ qPochIdeal n) :
    PowerSeries.coeff j (taylorOne P) = 0 := by
  obtain ⟨Q, rfl⟩ := Ideal.mem_span_singleton.1 hP
  rw [map_mul]
  exact PowerSeries.X_pow_dvd_iff.1 ((X_pow_dvd_taylorOne n).mul_right _) j hj

/-- **The Taylor series at `q = 1` of an element of the Habiro ring**, in the variable `q - 1`. -/
noncomputable def jet (x : Habiro) : PowerSeries ℤ := PowerSeries.mk fun j =>
  QuotientAddGroup.lift (qPochIdeal (j + 1)).toAddSubgroup
    ((PowerSeries.coeff j).toAddMonoidHom.comp taylorOne.toAddMonoidHom)
    (fun _ hP => coeff_taylorOne_eq_zero (Nat.lt_succ_self j) hP)
    ((x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) (j + 1))

theorem coeff_jet (x : Habiro) {n j : ℕ} (hj : j < n) {P : Polynomial ℤ}
    (hP : (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) n = Ideal.Quotient.mk _ P) :
    PowerSeries.coeff j (jet x) = PowerSeries.coeff j (taylorOne P) := by
  have h1 : (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) (j + 1) = Ideal.Quotient.mk _ P := by
    rw [← x.2 (j + 1) n hj, hP, bond, Ideal.Quotient.factor_mk]
  rw [jet, PowerSeries.coeff_mk, h1]
  rfl

theorem X_pow_dvd_jet_sub (x : Habiro) {n : ℕ} {P : Polynomial ℤ}
    (hP : (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) n = Ideal.Quotient.mk _ P) :
    (PowerSeries.X ^ n : PowerSeries ℤ) ∣ jet x - taylorOne P := by
  rw [PowerSeries.X_pow_dvd_iff]
  intro j hj
  rw [map_sub, coeff_jet x hj hP, sub_self]

theorem lev_toLaurent (P : Polynomial ℤ) :
    lev (oneAdd ℤ) (Polynomial.toLaurent P) = taylorOne P := by
  rw [lev, LaurentPolynomial.eval₂_toLaurent]; rfl

theorem taylorOne_cyclotomic (p : ℕ) [hp : Fact p.Prime] {r : ℕ} (hr : 0 < r) :
    PowerSeries.map (Int.castRingHom (ZMod p)) (taylorOne (Polynomial.cyclotomic (p ^ r) ℤ)) =
      PowerSeries.X ^ (p ^ r - p ^ (r - 1)) := by
  have h1 : (PowerSeries.map (Int.castRingHom (ZMod p))).comp taylorOne =
      (Polynomial.eval₂RingHom (algebraMap (ZMod p) (PowerSeries (ZMod p)))
        (1 + PowerSeries.X)).comp (Polynomial.mapRingHom (Int.castRingHom (ZMod p))) := by
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp [taylorOne]
  have h2 := DFunLike.congr_fun h1 (Polynomial.cyclotomic (p ^ r) ℤ)
  rw [RingHom.comp_apply, RingHom.comp_apply, Polynomial.coe_mapRingHom, Polynomial.map_cyclotomic]
    at h2
  have h3 := Polynomial.cyclotomic_mul_prime_pow_eq (ZMod p) (p := p) (m := 1)
    (fun h => hp.out.one_lt.ne' (Nat.dvd_one.1 h)) hr
  rw [mul_one, Polynomial.cyclotomic_one] at h3
  rw [h2, h3, map_pow, map_sub, map_one]
  simp

/-- An integer-valued polynomial: the value at `0` is an integer, and it is the value at `p ^ r`
modulo `p`, when `p ^ r` is larger than the degree. -/
theorem integer_valued (c : Polynomial ℚ) (a : ℕ → ℤ) (h : ∀ N : ℕ, 0 < N → c.eval (N : ℚ) = a N) :
    ∃ z : ℤ, c.eval 0 = z ∧ ∀ p r : ℕ, p.Prime → c.natDegree < p ^ r → (p : ℤ) ∣ a (p ^ r) - z := by
  set f : ℚ → ℚ := fun x => c.eval x with hf
  set d := c.natDegree with hd
  have hz : (fwdDiff (1 : ℚ))^[d + 1] f = 0 := Polynomial.fwdDiff_iter_eq_zero_of_degree_lt (by
      omega)
  have hzk : ∀ k, d < k → (fwdDiff (1 : ℚ))^[k] f = 0 := fun k hk =>
    Polynomial.fwdDiff_iter_eq_zero_of_degree_lt hk
  let S : Subring ℚ := (Int.castRingHom ℚ).range
  have hS : ∀ n : ℤ, (n : ℚ) ∈ S := fun n => ⟨n, rfl⟩
  have h1 : ∀ N : ℕ, 0 < N → f N ∈ S := fun N hN => by rw [hf]; beta_reduce; rw [h N hN]; exact hS _
  have h0 : f 0 ∈ S := by
    have h2 := congrFun hz 0
    rw [fwdDiff_iter_eq_sum_shift, sum_range_succ'] at h2
    simp only [zero_add, nsmul_eq_mul, mul_one, Nat.cast_zero, Nat.sub_zero, Nat.choose_zero_right,
      Pi.zero_apply] at h2
    have h3 : f 0 = -((-1) ^ (d + 1) * ∑ k ∈ range (d + 1), ((-1 : ℤ) ^ (d + 1 - (k + 1)) *
        ((d + 1).choose (k + 1) : ℤ)) • f ((k + 1 : ℕ) : ℚ)) := by
      have h4 : ((-1 : ℚ) ^ (d + 1)) * (-1) ^ (d + 1) = 1 := by rw [← mul_pow]; simp
      simp only [zsmul_eq_mul, Int.cast_mul, Int.cast_pow, Int.cast_neg, Int.cast_one,
        Int.cast_natCast] at h2 ⊢
      linear_combination (-1 : ℚ) ^ (d + 1) * h2 - f 0 * h4
    rw [h3]
    refine S.neg_mem (S.mul_mem (S.pow_mem (S.neg_mem S.one_mem) _) (S.sum_mem fun k _ => ?_))
    exact S.zsmul_mem (h1 _ (Nat.succ_pos k)) _
  have hall : ∀ N : ℕ, f N ∈ S := fun N => by
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simpa using h0
    · exact h1 N hN
  have hD : ∀ k : ℕ, (fwdDiff (1 : ℚ))^[k] f 0 ∈ S := fun k => by
    rw [fwdDiff_iter_eq_sum_shift]
    refine S.sum_mem fun i _ => S.zsmul_mem ?_ _
    simpa using hall i
  obtain ⟨z, hz0⟩ := h0
  refine ⟨z, hz0.symm, fun p r hp hr => ?_⟩
  have h5 := shift_eq_sum_fwdDiff_iter (1 : ℚ) f (p ^ r) 0
  have hpr : 0 < p ^ r := pow_pos hp.pos _
  rw [zero_add, nsmul_eq_mul, mul_one, sum_range_succ'] at h5
  choose w hw using hD
  have h6 : (a (p ^ r) - z : ℚ) = ((∑ k ∈ range (p ^ r), (((p ^ r).choose (k + 1) : ℕ) : ℤ) *
      w (k + 1) : ℤ) : ℚ) := by
    have : f ((p ^ r : ℕ) : ℚ) = a (p ^ r) := h _ hpr
    rw [← this, h5]
    push_cast
    have h7 : ∀ k, (w k : ℚ) = (fwdDiff (1 : ℚ))^[k] f 0 := hw
    have h8 : (z : ℚ) = f 0 := hz0
    simp [h7, h8]
  have h9 : a (p ^ r) - z = ∑ k ∈ range (p ^ r), (((p ^ r).choose (k + 1) : ℕ) : ℤ) * w (k + 1) :=
      by
    exact_mod_cast h6
  rw [h9]
  refine dvd_sum fun k hk => ?_
  rcases lt_or_ge (k + 1) (p ^ r) with h10 | h10
  · exact Dvd.dvd.mul_right (by exact_mod_cast hp.dvd_choose_pow (Nat.succ_ne_zero k) h10.ne) _
  · have h11 : w (k + 1) = 0 := by
      have h12 : (w (k + 1) : ℚ) = 0 := by
        have := hw (k + 1)
        rwa [hzk (k + 1) (by omega)] at this
      exact_mod_cast h12
    rw [h11, mul_zero]; exact dvd_zero _

/-- **The Taylor series of an element of the Habiro ring from its values at roots of unity.** Let
`J N` be Laurent polynomials whose Taylor coefficients at `q = 1` are polynomials `c j` in `N`. If
`q ^ e x = J N` modulo the cyclotomic polynomial of `N`, for every `N`, then the Taylor coefficients
of `q ^ e x` are the numbers `c j (0)`. -/
theorem jet_eq_of_values (x : Habiro) (e : ℤ) (J : ℕ → LaurentPolynomial ℤ) (c : ℕ → Polynomial ℚ)
    (hc : ∀ N : ℕ, 0 < N → ∀ j, (c j).eval (N : ℚ) = PowerSeries.coeff j (lev (oneAdd ℤ) (J N)))
    (hx : ∀ N : ℕ, 0 < N → ∀ P : Polynomial ℤ,
      (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = Ideal.Quotient.mk _ P →
      Polynomial.toLaurent (Polynomial.cyclotomic N ℤ) ∣
        LaurentPolynomial.T e * Polynomial.toLaurent P - J N) (j : ℕ) :
    (c j).eval 0 = PowerSeries.coeff j (((oneAdd ℤ ^ e : (PowerSeries ℤ)ˣ) : PowerSeries ℤ) *
      jet x) := by
  obtain ⟨z, hz, hp⟩ := integer_valued (c j) (fun N => PowerSeries.coeff j (lev (oneAdd ℤ) (J N)))
    fun N hN => hc N hN j
  rw [hz]
  set t := PowerSeries.coeff j (((oneAdd ℤ ^ e : (PowerSeries ℤ)ˣ) : PowerSeries ℤ) * jet x) with ht
  suffices h : ∀ p : ℕ, p.Prime → (p : ℤ) ∣ t - z by
    have h0 : t - z = 0 := by
      by_contra hne
      obtain ⟨p, hp1, hp2⟩ := Nat.exists_infinite_primes ((t - z).natAbs + 1)
      have := Int.natAbs_dvd_natAbs.2 (h p hp2)
      have := Nat.le_of_dvd (Int.natAbs_pos.2 hne) this
      simp at this; omega
    exact_mod_cast (sub_eq_zero.1 h0).symm
  intro p hpp
  have : Fact p.Prime := ⟨hpp⟩
  set m := max j (c j).natDegree with hm
  have h1 : m < p ^ m := Nat.lt_pow_self hpp.one_lt
  have h2 : p ^ m * 2 ≤ p ^ (m + 1) := by rw [pow_succ]; exact Nat.mul_le_mul_left _ hpp.two_le
  have hj : j ≤ m := le_max_left _ _
  have hd : (c j).natDegree ≤ m := le_max_right _ _
  have h3 := hp p (m + 1) hpp (by omega)
  suffices h : (p : ℤ) ∣ t - PowerSeries.coeff j (lev (oneAdd ℤ) (J (p ^ (m + 1)))) by
    have := dvd_add h h3
    simpa using this
  have hN : 0 < p ^ (m + 1) := by omega
  obtain ⟨P, hP⟩ := Ideal.Quotient.mk_surjective ((x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) (p ^ (m +
      1)))
  obtain ⟨K, hK⟩ := hx _ hN P hP.symm
  obtain ⟨L, hL⟩ := X_pow_dvd_jet_sub x hP.symm
  have h4 := congrArg (lev (oneAdd ℤ)) hK
  rw [map_sub, map_mul, map_mul, lev_T, lev_toLaurent, lev_toLaurent] at h4
  rw [ht, ← map_sub, show ((oneAdd ℤ ^ e : (PowerSeries ℤ)ˣ) : PowerSeries ℤ) * jet x -
    lev (oneAdd ℤ) (J (p ^ (m + 1))) = ((oneAdd ℤ ^ e : (PowerSeries ℤ)ˣ) : PowerSeries ℤ) *
      (PowerSeries.X ^ p ^ (m + 1) * L) + taylorOne (Polynomial.cyclotomic (p ^ (m + 1)) ℤ) *
        lev (oneAdd ℤ) K by rw [← hL, ← h4]; ring]
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ← eq_intCast (Int.castRingHom (ZMod p)),
    ← PowerSeries.coeff_map, map_add, map_mul, map_mul, map_mul, map_pow, PowerSeries.map_X,
    taylorOne_cyclotomic p (Nat.succ_pos m), map_add]
  have h5 : ∀ (n : ℕ) (A B : PowerSeries (ZMod p)), j < n →
      PowerSeries.coeff j (A * (PowerSeries.X ^ n * B)) = 0 := fun n A B hn =>
    PowerSeries.X_pow_dvd_iff.1 (Dvd.dvd.mul_left (dvd_mul_right _ _) _) j hn
  rw [h5 _ _ _ (by omega), zero_add]
  have := h5 (p ^ (m + 1) - p ^ m) 1
    (PowerSeries.map (Int.castRingHom (ZMod p)) (lev (oneAdd ℤ) K)) (by omega)
  rwa [one_mul] at this

end QOU.BraidKnot.QHabiro
