import BraidKnotOctonion.QHabiroTaylor
import MathlibExt.TorusJones.MelvinMorton

/-!
# Habiro elements with the values of a torus knot

`atRoot` is the value of an element of the Habiro ring at a root of unity. An element with the
    values
of the coloured Jones polynomials of `T(s,t)` has the Taylor series at `q = 1` given by the
Melvin-Morton expansion at `N = 0` (`toExp_jet_torus`).
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones

namespace QOU.BraidKnot.QHabiro

theorem toExp_lev (P : LaurentPolynomial ℤ) : toExp (lev (oneAdd ℤ) P) = lev expU P := by
  rw [map_lev]
  congr 2
  exact Units.ext toExp_one_add

/-- The value of an element of the Habiro ring at a root of unity. -/
noncomputable def atRoot {R : Type*} [CommRing R] (x : Habiro) {N : ℕ} (hN : 0 < N) {z : R}
    (hz : z ^ N = 1) : R :=
  Ideal.Quotient.lift (qPochIdeal N) (Polynomial.eval₂RingHom (Int.castRingHom R) z)
    (fun P hP => by
      obtain ⟨Q, rfl⟩ := Ideal.mem_span_singleton.1 hP
      obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
      rw [map_mul, qPoch_succ, map_mul, map_sub, map_one, map_pow]
      simp [hz]) ((x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N)

theorem atRoot_eq {R : Type*} [CommRing R] (x : Habiro) {N : ℕ} (hN : 0 < N) {z : R}
    (hz : z ^ N = 1) {P : Polynomial ℤ}
    (hP : (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = Ideal.Quotient.mk _ P) :
    atRoot x hN hz = Polynomial.eval₂ (Int.castRingHom R) z P := by
  rw [atRoot, hP, Ideal.Quotient.lift_mk]; rfl

/-- **The expansion of the Kashaev invariant of a torus knot at `q = 1`.** An element of the Habiro
ring which has the values of the coloured Jones polynomials `J_N` of `T(s,t)`, up to a power of `q`,
expands at `q = e^h` as the Melvin-Morton series at the colour `N = 0`. -/
theorem toExp_jet_torus {s t : ℕ} (h : Good s t) (x : Habiro) (e : ℤ)
    (hx : ∀ N : ℕ, 0 < N → ∀ P : Polynomial ℤ,
      (x : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = Ideal.Quotient.mk _ P →
      Polynomial.toLaurent (Polynomial.cyclotomic N ℤ) ∣
        LaurentPolynomial.T e * Polynomial.toLaurent P - torusJones s t N) :
    expc e * toExp (jet x) = spec 0 (jonesSeries s t) := by
  set c : ℕ → Polynomial ℚ := triSolve (fun i k => Polynomial.C (expCoeff i k))
    (fun i => PowerSeries.coeff i (jonesSeries s t)) with hc
  have h1 : ∀ i, Polynomial.C (expCoeff i i) = 1 := fun i => by rw [expCoeff_self, map_one]
  have h2 : ∀ (a : ℚ) (i : ℕ), PowerSeries.coeff i (spec a (jonesSeries s t)) =
      ∑ k ∈ range (i + 1), expCoeff i k * (c k).eval a := fun a i => by
    rw [spec, PowerSeries.coeff_map, triSolve_spec (a := fun i k => Polynomial.C (expCoeff i k)) h1
        (fun i => PowerSeries.coeff i
      (jonesSeries s t)) i, map_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [map_mul, Polynomial.coe_evalRingHom, Polynomial.eval_C]
  have h3 := jet_eq_of_values x e (torusJones s t) c (fun N hN j => ?_) hx
  · have h4 : expc e * toExp (jet x) =
        toExp (((oneAdd ℤ ^ e : (PowerSeries ℤ)ˣ) : PowerSeries ℤ) * jet x) := by
      rw [map_mul, ← lev_T, toExp_lev, lev_T, expU_zpow]
    rw [h4]
    ext i
    rw [h2, coeff_toExp]
    exact sum_congr rfl fun k _ => by rw [h3]
  · refine tri_unique (a := expCoeff) expCoeff_self (x := fun j => (c j).eval (N : ℚ))
      (y := fun j => ((PowerSeries.coeff j (lev (oneAdd ℤ) (torusJones s t N)) : ℤ) : ℚ))
      (fun i => ?_) j
    rw [← h2, h.spec_jonesSeries hN, ← toExp_lev, coeff_toExp]

/-- `Φ` is the Kashaev invariant of the torus knot `T(s,t)`, up to the power `q ^ e`: at every
primitive root of unity `z` of order `N` in `K`, the value of `q ^ e Φ` is the value of the coloured
Jones polynomial `J_N` of `T(s,t)`. -/
def IsKashaevInvariant (K : Type*) [CommRing K] (s t : ℕ) (Φ : Habiro) (e : ℤ) : Prop :=
  ∀ (N : ℕ) (hN : 0 < N) (z : Kˣ) (hz : IsPrimitiveRoot (z : K) N),
    ((z ^ e : Kˣ) : K) * atRoot Φ hN hz.pow_eq_one = lev z (torusJones s t N)

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

theorem cyclotomic_dvd_of_root {N : ℕ} (hN : 0 < N) {z : Kˣ} (hz : IsPrimitiveRoot (z : K) N)
    {Q : LaurentPolynomial ℤ} (hQ : lev z Q = 0) :
    Polynomial.toLaurent (Polynomial.cyclotomic N ℤ) ∣ Q := by
  obtain ⟨n, q, hq⟩ := Q.exists_T_pow
  have h1 : Polynomial.aeval (z : K) q = 0 := by
    have := congrArg (lev z) hq
    rw [map_mul, hQ, zero_mul, lev, LaurentPolynomial.eval₂_toLaurent] at this
    exact this
  have h2 : Polynomial.cyclotomic N ℤ ∣ q := by
    have hj : Function.Injective (algebraMap K (FractionRing K)) := IsFractionRing.injective _ _
    have hz' : IsPrimitiveRoot (algebraMap K (FractionRing K) z) N := hz.map_of_injective hj
    have : CharZero (FractionRing K) := charZero_of_injective_algebraMap hj
    letI : Algebra ℤ (FractionRing K) := Ring.toIntAlgebra _
    have h1' : Polynomial.aeval (algebraMap K (FractionRing K) z) q = 0 := by
      have h := congrArg (algebraMap K (FractionRing K)) h1
      rw [Polynomial.aeval_def, Polynomial.hom_eval₂, map_zero] at h
      rwa [Polynomial.aeval_def, Subsingleton.elim (algebraMap ℤ (FractionRing K))
        ((algebraMap K (FractionRing K)).comp (algebraMap ℤ K))]
    rw [Polynomial.cyclotomic_eq_minpoly hz' hN]
    exact minpoly.isIntegrallyClosed_dvd (hz'.isIntegral hN) h1'
  have h3 := map_dvd Polynomial.toLaurent h2
  rw [hq] at h3
  have h4 := h3.mul_right (LaurentPolynomial.T (-(n : ℤ)))
  rwa [mul_assoc, ← LaurentPolynomial.T_add, add_neg_cancel, LaurentPolynomial.T_zero,
    mul_one] at h4

theorem IsKashaevInvariant.dvd {s t : ℕ} {Φ : Habiro} {e : ℤ} (hΦ : IsKashaevInvariant K s t Φ e)
    {N : ℕ} (hN : 0 < N) {z : Kˣ} (hz : IsPrimitiveRoot (z : K) N) {P : Polynomial ℤ}
    (hP : (Φ : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = Ideal.Quotient.mk _ P) :
    Polynomial.toLaurent (Polynomial.cyclotomic N ℤ) ∣
      LaurentPolynomial.T e * Polynomial.toLaurent P - torusJones s t N := by
  refine cyclotomic_dvd_of_root (K := K) hN hz ?_
  rw [map_sub, map_mul, lev_T, ← hΦ N hN _ hz, atRoot_eq Φ hN _ hP, lev,
    LaurentPolynomial.eval₂_toLaurent, sub_self]

end QOU.BraidKnot.QHabiro
