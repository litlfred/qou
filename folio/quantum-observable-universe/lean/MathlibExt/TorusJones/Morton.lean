import MathlibExt.TorusJones.Exponents
import Mathlib.RingTheory.AdjoinRoot

/-!
# Coloured Jones polynomials of torus knots: the formula of Morton

`torusJones s t N` is the coloured Jones polynomial of the torus knot `T(s,t)`, with value `1` on
    the
unknot, as a Laurent polynomial over `ℤ`. It is defined by the formula of Rosso-Jones and Morton;
    the
division by `q^N - 1` in that formula is exact (`Good.sub_one_mul_torusJones`). The dual numbers
    give
the value at a root of unity as a sum of squares over a period (`Good.torusJones_root`), over any
commutative ring in which `x = -x` implies `x = 0`.

-- Ref: [rosso-jones1993]; H. R. Morton, *The coloured Jones function and Alexander polynomial for
torus
-- knots*, Math. Proc. Cambridge Philos. Soc. 117 (1995), 129-135.
-/

set_option autoImplicit false

open Finset MathlibExt.PartialTheta Polynomial LaurentPolynomial

namespace MathlibExt.TorusJones

/-- `X ^ N - 1` divides `P` over `ℤ` when it divides `2 P`. -/
theorem dvd_of_dvd_two_mul {N : ℕ} (hN : 0 < N) {P : ℤ[X]} (h : X ^ N - 1 ∣ 2 * P) :
    X ^ N - 1 ∣ P := by
  obtain ⟨Q, hQ⟩ := h
  have hN' := hN.ne'
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h1 : Q.map (Int.castRingHom (ZMod 2)) = 0 := by
    have h2 := congrArg (Polynomial.map (Int.castRingHom (ZMod 2))) hQ
    rw [Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_ofNat,
      show (2 : (ZMod 2)[X]) = 0 by
        rw [show (2 : (ZMod 2)[X]) = Polynomial.C (2 : ZMod 2) from (map_ofNat Polynomial.C 2).symm,
          show (2 : ZMod 2) = 0 from rfl, Polynomial.C_0], zero_mul] at h2
    refine (mul_eq_zero.1 h2.symm).resolve_left ?_
    have : (X ^ N - Polynomial.C 1 : (ZMod 2)[X]) ≠ 0 := X_pow_sub_C_ne_zero hN 1
    simpa using this
  have h3 : Polynomial.C (2 : ℤ) ∣ Q := by
    rw [C_dvd_iff_dvd_coeff]
    intro i
    have := congrArg (fun p => Polynomial.coeff p i) h1
    simp only [Polynomial.coeff_map, Polynomial.coeff_zero, eq_intCast] at this
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 this
  obtain ⟨Q', rfl⟩ := h3
  refine ⟨Q', ?_⟩
  have h4 : (2 : ℤ[X]) ≠ 0 := two_ne_zero
  refine mul_left_cancel₀ h4 ?_
  rw [hQ, show (Polynomial.C (2 : ℤ)) = 2 from map_ofNat Polynomial.C 2]; ring

variable (s t : ℕ)

/-- A shift which makes the exponents of Morton's formula non-negative. -/
def shift (N : ℕ) : ℕ := s * t * N ^ 2 + 2 * s * t * N

/-- The numerator of Morton's formula, as a polynomial. -/
noncomputable def mortonPoly (N : ℕ) : ℤ[X] := ∑ j ∈ range N,
  (X ^ (exp₁ s t N j + shift s t N).toNat - X ^ (exp₂ s t N j + shift s t N).toNat)

/-- **The coloured Jones polynomial of the torus knot `T(s,t)`** in the `N`-dimensional colour,
with value `1` at the unknot, by the formula of Rosso-Jones and Morton. The division is exact:
see `Good.sub_one_mul_torusJones`. -/
noncomputable def torusJones (N : ℕ) : ℤ[T;T⁻¹] :=
  T (-(shift s t N : ℤ)) * toLaurent (mortonPoly s t N /ₘ (X ^ N - 1))

variable {s t}
namespace Good
variable (h : Good s t)
include h

theorem shift_nonneg {N j : ℕ} (hj : j < N) :
    0 ≤ exp₁ s t N j + shift s t N ∧ 0 ≤ exp₂ s t N j + shift s t N := by
  have h1 := h.one_lt
  have h2 := h.lt
  have h3 := h.genus_cast
  have hs : (2 : ℤ) ≤ s := by exact_mod_cast h1
  have ht : (s + 1 : ℤ) ≤ t := by exact_mod_cast h2
  have hj' : (j + 1 : ℤ) ≤ N := by exact_mod_cast hj
  have hj0 : (0 : ℤ) ≤ j := by positivity
  have hg : (0 : ℤ) ≤ genus s t := by positivity
  have hst : (0 : ℤ) ≤ s * t := by positivity
  have hgs : (genus s t + s : ℤ) ≤ 2 * (s * t) := by nlinarith
  have a1 : 0 ≤ (s * t : ℤ) * (j ^ 2 - N * j + N ^ 2) := mul_nonneg hst (by nlinarith)
  have a2 : 0 ≤ (s * t - s - t : ℤ) * j := mul_nonneg (by nlinarith) hj0
  have a3 : 0 ≤ (s * t + s - t : ℤ) * j := mul_nonneg (by nlinarith) hj0
  have a4 : 0 ≤ (2 * (s * t) - (genus s t + s) : ℤ) * N := mul_nonneg (by linarith) (by linarith)
  have a5 : 0 ≤ (s : ℤ) * N := mul_nonneg (by linarith) (by linarith)
  constructor <;> rw [shift] <;> push_cast
  · rw [exp₁]; nlinarith
  · rw [exp₂]; nlinarith

theorem dvd_mortonPoly {N : ℕ} (hN : 0 < N) : X ^ N - 1 ∣ mortonPoly s t N := by
  have hm : ∀ P : ℤ[X], AdjoinRoot.mk (X ^ N - 1) P = 0 ↔ X ^ N - 1 ∣ P :=
    fun P => AdjoinRoot.mk_eq_zero
  have hx : AdjoinRoot.mk (X ^ N - 1 : ℤ[X]) X ^ N = 1 := by
    rw [← map_pow, ← sub_eq_zero, ← map_one (AdjoinRoot.mk (X ^ N - 1 : ℤ[X])), ← map_sub, hm]
  set x : (AdjoinRoot (X ^ N - 1 : ℤ[X]))ˣ := Units.ofPowEqOne _ N hx hN.ne' with hxd
  have hxv : (x : AdjoinRoot (X ^ N - 1 : ℤ[X])) = AdjoinRoot.mk _ X := rfl
  have hxN : x ^ N = 1 := Units.ext (by rw [Units.val_pow_eq_pow_val, hxv, hx, Units.val_one])
  rw [← hm, mortonPoly, map_sum]
  have h1 := h.sum_exp_eq_zero (R := AdjoinRoot (X ^ N - 1 : ℤ[X])) (fun y => ?_) hN hxN
  · have h2 : ∀ e : ℤ, 0 ≤ e + shift s t N → AdjoinRoot.mk (X ^ N - 1 : ℤ[X])
        (X ^ (e + shift s t N).toNat) = ((x ^ shift s t N : (AdjoinRoot (X ^ N - 1 : ℤ[X]))ˣ) :
            AdjoinRoot (X ^ N - 1 : ℤ[X])) *
          ((x ^ e : (AdjoinRoot (X ^ N - 1 : ℤ[X]))ˣ) : AdjoinRoot (X ^ N - 1 : ℤ[X])) :=
      fun e he => by
        rw [map_pow, ← hxv, ← Units.val_pow_eq_pow_val, ← zpow_natCast, Int.toNat_of_nonneg he,
          zpow_add, Units.val_mul, zpow_natCast, mul_comm]
    rw [sum_congr rfl fun j hj => by
      rw [map_sub, h2 _ (h.shift_nonneg (mem_range.1 hj)).1,
        h2 _ (h.shift_nonneg (mem_range.1 hj)).2, ← mul_sub], ← mul_sum, h1, mul_zero]
  · obtain ⟨P, rfl⟩ := AdjoinRoot.mk_surjective y
    intro hy
    rw [hm]
    refine dvd_of_dvd_two_mul hN ((hm _).1 ?_)
    rw [two_mul, map_add]; nth_rw 1 [hy]; exact neg_add_cancel _

/-- **Morton's formula**, with an exact division: `(q^N - 1) J_N` is the sum of signed powers. -/
theorem sub_one_mul_torusJones {N : ℕ} (hN : 0 < N) :
    (T (N : ℤ) - 1) * torusJones s t N =
      ∑ j ∈ range N, ((T (exp₁ s t N j) : ℤ[T;T⁻¹]) - T (exp₂ s t N j)) := by
  have hmon : (X ^ N - 1 : ℤ[X]).Monic := by simpa using monic_X_pow_sub_C (1 : ℤ) hN.ne'
  have h1 : (X ^ N - 1) * (mortonPoly s t N /ₘ (X ^ N - 1)) = mortonPoly s t N := by
    have := modByMonic_add_div (mortonPoly s t N) (X ^ N - 1)
    rwa [(modByMonic_eq_zero_iff_dvd hmon).2 (h.dvd_mortonPoly hN), zero_add] at this
  have h2 := congrArg toLaurent h1
  rw [map_mul, map_sub, map_one, toLaurent_X_pow] at h2
  rw [torusJones, mul_left_comm, h2, mortonPoly, map_sum, mul_sum]
  refine sum_congr rfl fun j hj => ?_
  obtain ⟨a, b⟩ := h.shift_nonneg (mem_range.1 hj)
  rw [map_sub, toLaurent_X_pow, toLaurent_X_pow, Int.toNat_of_nonneg a, Int.toNat_of_nonneg b,
    mul_sub, ← T_add, ← T_add, neg_add_cancel_comm_assoc, neg_add_cancel_comm_assoc]

end Good

/-- The value of a Laurent polynomial with integer coefficients at a unit. -/
noncomputable def lev {R : Type*} [CommRing R] (x : Rˣ) : ℤ[T;T⁻¹] →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) x

variable {R S : Type*} [CommRing R] [CommRing S]

@[simp] theorem lev_T (x : Rˣ) (n : ℤ) : lev x (T n) = ((x ^ n : Rˣ) : R) := eval₂_T _ _ _

theorem ringHom_ext' {f g : ℤ[T;T⁻¹] →+* R} (h : f (T 1) = g (T 1)) : f = g := by
  refine IsLocalization.ringHom_ext (Submonoid.powers (X : ℤ[X])) (Polynomial.ringHom_ext' ?_ ?_)
  · exact RingHom.ext_int _ _
  · simpa [algebraMap_eq_toLaurent] using h

theorem map_lev (f : R →+* S) (x : Rˣ) (P : ℤ[T;T⁻¹]) : f (lev x P) = lev (Units.map f x) P := by
  refine DFunLike.congr_fun (f := f.comp (lev x)) (ringHom_ext' ?_) P
  simp

theorem zpow_dual {D : Type*} [CommRing D] {e : D} (he : e * e = 0) (u : Dˣ) (hu : (u : D) = 1 + e)
    (n : ℤ) : ((u ^ n : Dˣ) : D) = 1 + n * e := by
  have hi : ((u⁻¹ : Dˣ) : D) = 1 - e := by
    refine Units.inv_eq_of_mul_eq_one_right ?_
    rw [hu]; linear_combination -he
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, Units.val_mul, ih, hu]; push_cast; linear_combination (n : D) * he
  | pred n ih =>
    rw [zpow_sub_one, Units.val_mul, ih, hi]; push_cast; linear_combination (n : D) * he

theorem zpow_dual_mul {D : Type*} [CommRing D] {e : D} (he : e * e = 0) (u : Dˣ)
    (hu : (u : D) = 1 + e) (i : R →+* D) (x : Rˣ) (n : ℤ) :
    (((Units.map (i : R →* D) x * u) ^ n : Dˣ) : D) = i ((x ^ n : Rˣ) : R) * (1 + n * e) := by
  rw [mul_zpow, Units.val_mul, zpow_dual he u hu, ← map_zpow]; rfl

/-- **The value of `J_N` at a root of unity**: `N J_N(x) = Σ_j (e₁ x^{e₁} - e₂ x^{e₂})`. -/
theorem Good.torusJones_root (h : Good s t) {N : ℕ} (hN : 0 < N) {x : Rˣ} (hx : x ^ N = 1) :
    N * lev x (torusJones s t N) = ∑ j ∈ range N, (exp₁ s t N j * ((x ^ exp₁ s t N j : Rˣ) : R) -
      exp₂ s t N j * ((x ^ exp₂ s t N j : Rˣ) : R)) := by
  have he : (DualNumber.eps : DualNumber R) * DualNumber.eps = 0 := DualNumber.eps_mul_eps
  set i : R →+* DualNumber R := TrivSqZeroExt.inlHom R R with hi
  set u : (DualNumber R)ˣ := ⟨1 + DualNumber.eps, 1 - DualNumber.eps,
    by linear_combination -he, by linear_combination -he⟩ with hu
  set y : (DualNumber R)ˣ := Units.map i x * u with hy
  have hyn : ∀ n : ℤ, ((y ^ n : (DualNumber R)ˣ) : DualNumber R) =
      i ((x ^ n : Rˣ) : R) * (1 + (n : DualNumber R) * DualNumber.eps) :=
    fun n => zpow_dual_mul he u rfl i x n
  have h1 := congrArg (lev y) (h.sub_one_mul_torusJones hN)
  have h2 : (lev y (torusJones s t N)).fst = lev x (torusJones s t N) := by
    have := map_lev (TrivSqZeroExt.fstHom R R R : DualNumber R →+* R) y (torusJones s t N)
    refine this.trans ?_
    congr 2
    ext
    simp [hy, hu, hi]
  have hint : ∀ n : ℤ, (n : DualNumber R) = i n := fun n => (map_intCast i n).symm
  have h3 := congrArg TrivSqZeroExt.snd h1
  have hyN : lev y (T (N : ℤ)) = 1 + i ((N : ℤ) : R) * DualNumber.eps := by
    rw [lev_T, hyn, zpow_natCast, hx, Units.val_one, map_one, one_mul, hint]
  rw [map_mul, map_sub, map_one, map_sum, hyN, add_sub_cancel_left] at h3
  simp only [map_sub, lev_T, hyn, hint] at h3
  simp [hi, TrivSqZeroExt.snd_sum, h2, DualNumber.snd_eps, DualNumber.fst_eps] at h3
  rw [h3, ← sum_sub_distrib]
  exact sum_congr rfl fun j _ => by ring

end MathlibExt.TorusJones
