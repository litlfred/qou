/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Congruence
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.AdjoinRoot

/-!
# Ohtsuki's invariants and the loop corrections of the trivial connection

Rozansky's Proposition 1.1: for a rational homology sphere, Ohtsuki's invariants `λ_n` and the loop
corrections `S_n` of the trivial connection determine each other, by
`∑ λ_n x ^ n = exp (∑ (S_n - S_n(S³)) h ^ n)` with `x = e^{2h} - 1` and `h = iπ/K`.

The manifold is given by integral surgery on an algebraically split link, as in the proof of the
source. Two inputs are used as in the source. The expansion of the coloured Jones polynomial in
powers of `h` (Proposition 1.2 there, from earlier work) is part of the structure `ColouredJones`.
The formula (1.27) for the loop corrections is their definition, which the source allows.

* `ohtsuki_eq_loop_corrections`: the proposition.
* `IsOhtsuki.unique`: the congruences (1.14) determine the invariants.
* `exists_ohtsuki_and_loop_corrections`: the invariants and the loop corrections exist.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- **Ohtsuki's invariants**, by the property (1.14) of the source: `lam` is a sequence of rational
numbers such that for every odd prime `K` not dividing `|H| = ∏ |f_j|`, and for every polynomial
`g` with integer coefficients whose value at `x = ζ - 1` is the invariant `z = Z'(M; k)`, the
number `lam n` is `K`-integral and congruent modulo `K` to `(|H| / K) |H|` times the coefficient
of `x ^ n` in `g`, for `n ≤ (K - 1) / 2`. -/
def IsOhtsuki (L : ColouredJones ι) (f : ι → ℤ) (lam : ℕ → ℚ) : Prop :=
  ∀ (K : ℕ) [Fact K.Prime], K ≠ 2 → (∀ j, ¬ (K : ℤ) ∣ f j) →
    ∀ (R : Type) [CommRing R] [IsDomain R] [Algebra ℚ R] (ζ : R) (hζ : IsPrimitiveRoot ζ K)
      (z : R), IsSurgeryInvariant hζ L f z →
    ∀ g : Polynomial ℤ, Polynomial.aeval (ζ - 1) g = z → ∀ n, 2 * n + 1 ≤ K →
      ¬ K ∣ (lam n).den ∧ (lam n : ZMod K) = ((∏ j, |f j| : ℤ) : ZMod K) *
        (quadraticChar (ZMod K) ((∏ j, |f j| : ℤ) : ZMod K) : ZMod K) * (g.coeff n : ZMod K)

/-- The coefficients of the formal Gaussian integral in powers of `x = q - 1` have the property
that characterises Ohtsuki's invariants. -/
theorem isOhtsuki_coeff (L : ColouredJones ι) (f : ι → ℤ) :
    IsOhtsuki L f fun n => coeff n (toX (loopSeries L f)) :=
  fun _ _ h2 hf _ _ _ _ _ hζ _ hz _ hg _ hn => coeff_congr hζ h2 L hf hz hg hn

/-- A domain over the rational numbers with a primitive root of unity of prime order. -/
theorem exists_root (K : ℕ) [hK : Fact K.Prime] :
    ∃ (R : Type) (_ : CommRing R) (_ : IsDomain R) (_ : Algebra ℚ R) (ζ : R),
      IsPrimitiveRoot ζ K := by
  have hirr : Fact (Irreducible (Polynomial.cyclotomic K ℚ)) :=
    ⟨Polynomial.cyclotomic.irreducible_rat hK.out.pos⟩
  refine ⟨AdjoinRoot (Polynomial.cyclotomic K ℚ), inferInstance, inferInstance, inferInstance,
    AdjoinRoot.root _, ?_⟩
  have h0 : CharZero (AdjoinRoot (Polynomial.cyclotomic K ℚ)) := algebraRat.charZero _
  have h1 : NeZero ((K : ℕ) : AdjoinRoot (Polynomial.cyclotomic K ℚ)) :=
    ⟨Nat.cast_ne_zero.2 hK.out.ne_zero⟩
  rw [← Polynomial.isRoot_cyclotomic_iff, Polynomial.IsRoot.def,
    ← Polynomial.map_cyclotomic K (AdjoinRoot.of (Polynomial.cyclotomic K ℚ)), Polynomial.eval_map]
  exact AdjoinRoot.eval₂_root _

/-- **Ohtsuki's invariants are unique.** -/
theorem IsOhtsuki.unique {L : ColouredJones ι} {f : ι → ℤ} (hf : ∀ j, f j ≠ 0) {a b : ℕ → ℚ}
    (ha : IsOhtsuki L f a) (hb : IsOhtsuki L f b) : a = b := by
  funext n
  obtain ⟨K, hK, hKp⟩ := Nat.exists_infinite_primes
    (2 * n + 3 + ∑ j, (f j).natAbs + (a n - b n).num.natAbs)
  have : Fact K.Prime := ⟨hKp⟩
  have hfK : ∀ j, ¬ (K : ℤ) ∣ f j := fun j h => by
    have h1 := Nat.le_of_dvd (Int.natAbs_pos.2 (hf j)) (Int.natCast_dvd.1 h)
    have h2 := single_le_sum (f := fun j => (f j).natAbs) (fun _ _ => Nat.zero_le _) (mem_univ j)
    simp only at h2
    omega
  obtain ⟨R, _, _, _, ζ, hζ⟩ := exists_root K
  have h2 : K ≠ 2 := by omega
  obtain ⟨z, hz, -⟩ := existsUnique_invariant hζ h2 L hfK
  obtain ⟨g, hg⟩ := exists_integral hζ h2 L hfK hz
  obtain ⟨h3, h4⟩ := ha K h2 hfK R ζ hζ z hz g hg n (by omega)
  obtain ⟨h5, h6⟩ := hb K h2 hfK R ζ hζ z hz g hg n (by omega)
  have ha' : a n ∈ ratAt K := h3
  have hb' : b n ∈ ratAt K := h5
  have h7 : red K (⟨a n, ha'⟩ - ⟨b n, hb'⟩) = 0 := by
    rw [map_sub, red_apply, red_apply, h4, h6, sub_self]
  obtain ⟨s, hs, e⟩ := (cast_eq_zero_iff (Subring.sub_mem _ ha' hb')).1 h7
  by_contra hne
  have hnum : (a n - b n).num.natAbs ≠ 0 :=
    Int.natAbs_ne_zero.2 (Rat.num_ne_zero.2 (sub_ne_zero.2 hne))
  have h8 : (K : ℤ) ∣ (a n - b n).num := by
    have h9 : (a n - b n).num * s.den = K * s.num * (a n - b n).den := by
      have h10 : ((a n - b n).num : ℚ) = (a n - b n) * (a n - b n).den :=
        (Rat.mul_den_eq_num _).symm
      have h11 : (s.num : ℚ) = s * s.den := (Rat.mul_den_eq_num _).symm
      have : (((a n - b n).num * s.den : ℤ) : ℚ) = ((K * s.num * (a n - b n).den : ℤ) : ℚ) := by
        push_cast
        rw [h10, h11]
        linear_combination ((a n - b n).den * s.den : ℚ) * e
      exact_mod_cast this
    have h12 : (K : ℤ) ∣ (a n - b n).num * s.den := ⟨s.num * (a n - b n).den, by rw [h9]; ring⟩
    exact ((Nat.prime_iff_prime_int.1 hKp).dvd_or_dvd h12).resolve_right fun h =>
      hs (Int.natCast_dvd_natCast.1 h)
  have := Nat.le_of_dvd (Nat.pos_of_ne_zero hnum) (Int.natCast_dvd.1 h8)
  omega

/-- The series `∑_{n ≥ 1} S_n h ^ n`. -/
noncomputable def tailSeries (S : ℕ → ℚ) : ℚ⟦X⟧ := X * PowerSeries.mk fun n => S (n + 1)

/-- The exponential of `∑_{n ≥ 1} S_n h ^ n`. -/
noncomputable def expSeries (S : ℕ → ℚ) : ℚ⟦X⟧ := QuantumDilog.ev (tailSeries S) (exp ℚ)

/-- The series of `sinh h`, which is `i sin (π / K)` for `h = i π / K`. -/
noncomputable def sinhSeries : ℚ⟦X⟧ := C (1 / 2 : ℚ) * (exp ℚ - rescale (-1) (exp ℚ))

theorem ord_tailSeries (S : ℕ → ℚ) : QuantumDilog.Ord 1 (tailSeries S) := fun m hm => by
  obtain rfl : m = 0 := by omega
  rw [tailSeries, coeff_zero_X_mul]

theorem coeff_zero_mul (a b : ℚ⟦X⟧) : coeff 0 (a * b) = coeff 0 a * coeff 0 b := by
  simp only [coeff_zero_eq_constantCoeff_apply, map_mul]

omit [Fintype ι] [DecidableEq ι] in
theorem coeff_zero_prod (s : Finset ι) (a : ι → ℚ⟦X⟧) :
    coeff 0 (∏ j ∈ s, a j) = ∏ j ∈ s, coeff 0 (a j) := by
  simp only [coeff_zero_eq_constantCoeff_apply, map_prod]

theorem exp_ev_add {a b : ℚ⟦X⟧} (ha : QuantumDilog.Ord 1 a) (hb : QuantumDilog.Ord 1 b) :
    QuantumDilog.ev (a + b) (exp ℚ) = QuantumDilog.ev a (exp ℚ) * QuantumDilog.ev b (exp ℚ) := by
  have h0 : ∀ c : ℚ⟦X⟧, coeff 0 (QuantumDilog.ev c (exp ℚ)) = 1 := fun c => by
    rw [QuantumDilog.ev, coeff_mk, zero_add, sum_range_one, pow_zero, coeff_smul, coeff_exp]; simp
  rw [← sub_eq_zero]
  refine QuantumDilog.eq_zero_of_derivative_eq (M := d⁄dX ℚ a + d⁄dX ℚ b) ?_ ?_
  · rw [map_sub, h0, coeff_zero_mul, h0, h0]; norm_num
  · rw [map_sub, Derivation.leibniz, QuantumDilog.derivative_ev (ha.add hb),
      QuantumDilog.derivative_ev ha, QuantumDilog.derivative_ev hb, QuantumDilog.derivative_exp',
      map_add]
    simp only [smul_eq_mul]
    ring

theorem expSeries_sub (S S' : ℕ → ℚ) :
    expSeries (fun n => S n - S' n) * expSeries S' = expSeries S := by
  rw [expSeries, expSeries, expSeries, ← exp_ev_add (ord_tailSeries _) (ord_tailSeries _)]
  congr 1
  rw [tailSeries, tailSeries, tailSeries, ← mul_add]
  congr 1
  ext n
  rw [map_add, coeff_mk, coeff_mk, coeff_mk, sub_add_cancel]

/-- The loop corrections of the trivial connection, for the sphere (`S₀`) and for the manifold
given by surgery with framings `f` on the link (`S`). For the sphere, (1.18) with
`Z(S³; k) = √(2/K) sin (π/K)` says that `h exp (∑ S₀_n h ^ n) = sinh h`. For the manifold, (1.27)
is the definition, as the source allows. -/
structure LoopCorrections (L : ColouredJones ι) (f : ι → ℤ) (S₀ S : ℕ → ℚ) : Prop where
  sphere : X * expSeries S₀ = sinhSeries
  manifold : expSeries (fun n => S n - S₀ n) = loopSeries L f

/-- **Rozansky's Proposition 1.1.** Ohtsuki's invariants `λ_n` and the loop corrections `S_n` of the
trivial connection determine each other: with `h = iπ/K`,
`∑ λ_n x ^ n = exp (∑ (S_n - S_n(S³)) h ^ n)`, and this is `h / sinh h · exp (∑ S_n h ^ n)`, after
substituting `x = e^{2h} - 1` or `h = log (1 + x) / 2`.

Cited result: arxiv-q-alg-9504015v2#proposition:1.1 -/
theorem ohtsuki_eq_loop_corrections {L : ColouredJones ι} {f : ι → ℤ} (hf : ∀ j, f j ≠ 0)
    {lam S₀ S : ℕ → ℚ} (hlam : IsOhtsuki L f lam) (hS : LoopCorrections L f S₀ S) :
    QuantumDilog.ev expSubOne (PowerSeries.mk lam) = expSeries (fun n => S n - S₀ n) ∧
    sinhSeries * QuantumDilog.ev expSubOne (PowerSeries.mk lam) = X * expSeries S ∧
    PowerSeries.mk lam = QuantumDilog.ev halfLog (expSeries fun n => S n - S₀ n) := by
  have h1 : PowerSeries.mk lam = QuantumDilog.ev halfLog (loopSeries L f) := by
    rw [hlam.unique hf (isOhtsuki_coeff L f)]
    ext n; rw [coeff_mk]; rfl
  have h2 : QuantumDilog.ev expSubOne (PowerSeries.mk lam) = loopSeries L f := by
    rw [h1, ← QuantumDilog.ev_ev ord_expSubOne (ord_halfLog 0 one_pos), ev_expSubOne_halfLog,
      QuantumDilog.ev_X_left]
  refine ⟨by rw [h2, hS.manifold], ?_, by rw [h1, hS.manifold]⟩
  rw [h2, ← hS.manifold, ← hS.sphere, mul_assoc, mul_comm (expSeries S₀), expSeries_sub]

theorem exists_expSeries {g : ℚ⟦X⟧} (hg : coeff 0 g = 1) : ∃ S : ℕ → ℚ, expSeries S = g := by
  have h0 : QuantumDilog.Ord 1 (QuantumDilog.log g) :=
    QuantumDilog.ord_ev _ (QuantumDilog.coeff_zero_logOneAdd ℚ)
  refine ⟨fun n => coeff n (QuantumDilog.log g), ?_⟩
  have : tailSeries (fun n => coeff n (QuantumDilog.log g)) = QuantumDilog.log g := by
    ext n
    cases n with
    | zero => rw [ord_tailSeries _ 0 one_pos, h0 0 one_pos]
    | succ n => rw [tailSeries, coeff_succ_X_mul, coeff_mk]
  rw [expSeries, this, QuantumDilog.exp_log hg]

theorem coeff_zero_gaussianIntegral (L : ColouredJones ι) (f : ι → ℤ) :
    coeff 0 (gaussianIntegral L f) = ∏ j, (f j : ℚ)⁻¹ := by
  have h1 : (Fintype.piFinset fun _ : ι => range (0 + 1)) = {0} := by
    ext m; simp [funext_iff]
  have h2 : ∀ j, coeff 0 (shiftedMoment (f j) 0) = (f j : ℚ)⁻¹ := fun j => by
    simp [shiftedMoment]
  rw [gaussianIntegral, coeff_mk, h1, sum_singleton, coeff_zero_mul, coeff_mk, coeff_zero_prod]
  simp only [Pi.zero_apply, sum_const_zero, add_zero, h2]
  rw [show L.D 0 0 = 1 from L.norm, one_mul]

theorem coeff_zero_loopSeries (L : ColouredJones ι) {f : ι → ℤ} (hf : ∀ j, f j ≠ 0) :
    coeff 0 (loopSeries L f) = 1 := by
  rw [loopSeries, coeff_zero_mul, coeff_zero_prod, coeff_zero_gaussianIntegral, ← prod_mul_distrib]
  refine prod_eq_one fun j _ => ?_
  rw [coeff_zero_mul, coeff_rescale, coeff_exp]
  have : (f j : ℚ) ≠ 0 := Int.cast_ne_zero.2 (hf j)
  simpa using mul_inv_cancel₀ this

/-- **The numbers in the proposition exist**: Ohtsuki's invariants and the loop corrections. -/
theorem exists_ohtsuki_and_loop_corrections (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, f j ≠ 0) :
    (∃! lam : ℕ → ℚ, IsOhtsuki L f lam) ∧ ∃ S₀ S : ℕ → ℚ, LoopCorrections L f S₀ S := by
  refine ⟨⟨_, isOhtsuki_coeff L f, fun _ h => h.unique hf (isOhtsuki_coeff L f)⟩, ?_⟩
  obtain ⟨S₀, h1⟩ := exists_expSeries (g := PowerSeries.mk fun n => coeff (n + 1) sinhSeries)
    (by rw [coeff_mk, sinhSeries, coeff_C_mul, map_sub, coeff_rescale, coeff_exp]; norm_num)
  obtain ⟨T, h2⟩ := exists_expSeries (g := loopSeries L f) (coeff_zero_loopSeries L hf)
  refine ⟨S₀, fun n => T n + S₀ n, ?_, by simpa using h2⟩
  rw [h1]
  ext n
  cases n with
  | zero => rw [coeff_zero_X_mul, sinhSeries, coeff_C_mul, map_sub, coeff_rescale]; simp
  | succ n => rw [coeff_succ_X_mul, coeff_mk]

end BraidKnotOctonion.RozanskyOhtsuki
