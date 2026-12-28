import QOU.MassTheory.YoungTL6
import QOU.Core.CyclicFunctional
import QOU.MassTheory.PairOddWindow

/-!
# Pair characters in the Hecke block `(4,2)`, computed on `TL₆` — `[CommRing K]` Rational Layer

`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`, `0` `Real.logb`, `0 sorry`!

Transports the `TL₆` 2-defect pair traces (`PairCharsTL6`, `PairOddBound`, `PairOddWindow`) to
Young's rational seminormal model `young42Field` of the `H₆(q)` irreducible `(4,2)` over **any
commutative ring `K`** with `q · qi = 1` and the Young / Temperley–Lieb scalars `dY q`, `dT q`
units (over a field: `dY q ≠ 0`, `dT q ≠ 0`), using the `[CommRing R]` polynomial intertwiners
`intertwineP_1..5`, `tl42Iso_mul_adj`, `tl42Iso_adj_mul` from `YoungTL6`:

* `young42Field_quadratic`: `young42Field k q * youngInvField k q qi = 1`.
* `pair_trace_eq_field`: `tr(heckePrefixField q qi * heckeBondField q qi ^ m) = tr(pairPrefix q qi * kop (bondS6D2 q qi) ^ m)`.
* `hecke_pair_trace_one_field`, `hecke_pair_trace_two_field`, `hecke_pair_trace_three_field`.
* Over a strict ordered commutative ring with a unit `q > 1`: `hecke_pair_odd_fail_field`
  (Archimedean), `hecke_pair_odd_fail_rat_explicit_field` (explicit rational threshold), and
  `hecke_pair_all_odd_fail_ordField` (`2 · 3⁻¹ ≤ (q - q⁻¹)²`).

Hoefsmit's `Real.sqrt`-rescaled orthogonal basis `orth42` and the `Real.logb`/`Real.sqrt` window
wrappers live behind `QOU/Transcendental/MassTheory/HeckePairTracesReal.lean`.
-/

namespace QOU.Mass.HeckePairTraces

open QOU.Mass.BondCubicTL6 QOU.Mass.YoungTL6 QOU.Mass.PairCharsTL6 QOU.KernelOperator

/-! ### Transport along an intertwiner -/

section Transport

variable {n : Type*} [Fintype n] [DecidableEq n] {K : Type*} [CommRing K]

/-- An intertwiner with a two-sided inverse up to a unit scalar preserves traces. -/
theorem trace_eq_of_intertwine {T S A B : Module.End K (n → K)} {c : K} (hc : IsUnit c)
    (hTS : T * S = c • 1) (hST : S * T = c • 1) (h : T * A = B * T) :
    LinearMap.trace K _ A = LinearMap.trace K _ B := by
  exact QOU.Core.CyclicFunctional.eq_of_intertwine (LinearMap.trace K _)
    (LinearMap.trace_mul_comm K) (fun a x => by simp) (fun x y => hc.mul_left_cancel) hTS hST h

theorem intertwine_mul {M : Type*} [Monoid M] {T A B A' B' : M} (hA : T * A = A' * T) (hB : T * B = B' * T) :
    T * (A * B) = A' * B' * T := by
  rw [← mul_assoc, hA, mul_assoc, hB, mul_assoc]

theorem intertwine_pow {M : Type*} [Monoid M] {T A A' : M} (hA : T * A = A' * T) (m : ℕ) :
    T * A ^ m = A' ^ m * T := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, pow_succ, intertwine_mul ih hA]

end Transport

/-! ### Young Seminormal `(4,2)` Generators & Pair Words over a Commutative Ring -/

/-- Young's rational seminormal `σ_{k+1}` on `(4,2)` over any commutative ring `K`
(`(dY q)⁻¹` as `Ring.inverse`). -/
noncomputable def young42Field {K : Type*} [CommRing K] (k : Fin 5) (q : K) :
    Module.End K (Fin 9 → K) :=
  Ring.inverse (dY q) • ![youngP_1 q, youngP_2 q, youngP_3 q, youngP_4 q, youngP_5 q] k

/-- `σ_{k+1}⁻¹ = σ_{k+1} − (q − qi)` (`qi = q⁻¹`). -/
noncomputable def youngInvField {K : Type*} [CommRing K] (k : Fin 5) (q qi : K) :
    Module.End K (Fin 9 → K) :=
  young42Field k q - (q - qi) • 1

/-- Two-nucleon prefix `(σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³` on `(4,2)`. -/
noncomputable def heckePrefixField {K : Type*} [CommRing K] (q qi : K) :
    Module.End K (Fin 9 → K) :=
  (young42Field 0 q * youngInvField 1 q qi) ^ 3 * (young42Field 3 q * youngInvField 4 q qi) ^ 3

/-- Bond word `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `(4,2)`. -/
noncomputable def heckeBondField {K : Type*} [CommRing K] (q qi : K) :
    Module.End K (Fin 9 → K) :=
  young42Field 2 q * youngInvField 3 q qi * young42Field 1 q * youngInvField 2 q qi

/-- Temperley–Lieb generator `E_{k+1}` on the 2-defect module. -/
def tlEField {K : Type*} [CommRing K] (k : Fin 5) (q qi : K) : Module.End K (Fin 9 → K) :=
  kop (![tlE1S6D2 q qi, tlE2S6D2 q qi, tlE3S6D2 q qi, tlE4S6D2 q qi, tlE5S6D2 q qi] k)

set_option maxHeartbeats 4000000 in
/-- `E² = (q + qi)·E` on the 2-defect module over any `[CommRing R]`. -/
theorem tlE_sq' {R : Type*} [CommRing R] (q qi : R) :
    kop (tlE1S6D2 q qi) * kop (tlE1S6D2 q qi) = (q + qi) • kop (tlE1S6D2 q qi) ∧
    kop (tlE2S6D2 q qi) * kop (tlE2S6D2 q qi) = (q + qi) • kop (tlE2S6D2 q qi) ∧
    kop (tlE3S6D2 q qi) * kop (tlE3S6D2 q qi) = (q + qi) • kop (tlE3S6D2 q qi) ∧
    kop (tlE4S6D2 q qi) * kop (tlE4S6D2 q qi) = (q + qi) • kop (tlE4S6D2 q qi) ∧
    kop (tlE5S6D2 q qi) * kop (tlE5S6D2 q qi) = (q + qi) • kop (tlE5S6D2 q qi) := by
  have ek (M : Matrix (Fin 9) (Fin 9) R) (i j : Fin 9) : ent (kop M) i j = M i j := ent_kop M i j
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> refine ext_ent fun a b => ?_ <;>
    simp only [ent_mul, ent_smul, ek] <;> fin_cases a <;> fin_cases b <;>
    simp [tlE1S6D2, tlE2S6D2, tlE3S6D2, tlE4S6D2, tlE5S6D2, Fin.sum_univ_succ]

theorem tlEField_sq {K : Type*} [CommRing K] (q qi : K) (k : Fin 5) :
    tlEField k q qi * tlEField k q qi = (q + qi) • tlEField k q qi := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := tlE_sq' q qi
  fin_cases k
  exacts [h1, h2, h3, h4, h5]

section Units

variable {K : Type*} [CommRing K]
variable (q qi : K) (hqq : q * qi = 1) (hdY : IsUnit (dY q))
include hqq hdY

theorem intertwineField_sigma (k : Fin 5) :
    tl42Iso q * (q • 1 - tlEField k q qi) = young42Field k q * tl42Iso q := by
  have e : Ring.inverse (dY q) * dY q = 1 := Ring.inverse_mul_cancel _ hdY
  fin_cases k
  · change tl42Iso q * (q • 1 - kop (tlE1S6D2 q qi)) = Ring.inverse (dY q) • youngP_1 q * tl42Iso q
    have h := intertwineP_1 q qi hqq
    rw [mul_smul_comm] at h
    rw [smul_mul_assoc, ← h, smul_smul, e, one_smul]
  · change tl42Iso q * (q • 1 - kop (tlE2S6D2 q qi)) = Ring.inverse (dY q) • youngP_2 q * tl42Iso q
    have h := intertwineP_2 q qi hqq
    rw [mul_smul_comm] at h
    rw [smul_mul_assoc, ← h, smul_smul, e, one_smul]
  · change tl42Iso q * (q • 1 - kop (tlE3S6D2 q qi)) = Ring.inverse (dY q) • youngP_3 q * tl42Iso q
    have h := intertwineP_3 q qi hqq
    rw [mul_smul_comm] at h
    rw [smul_mul_assoc, ← h, smul_smul, e, one_smul]
  · change tl42Iso q * (q • 1 - kop (tlE4S6D2 q qi)) = Ring.inverse (dY q) • youngP_4 q * tl42Iso q
    have h := intertwineP_4 q qi hqq
    rw [mul_smul_comm] at h
    rw [smul_mul_assoc, ← h, smul_smul, e, one_smul]
  · change tl42Iso q * (q • 1 - kop (tlE5S6D2 q qi)) = Ring.inverse (dY q) • youngP_5 q * tl42Iso q
    have h := intertwineP_5 q qi hqq
    rw [mul_smul_comm] at h
    rw [smul_mul_assoc, ← h, smul_smul, e, one_smul]

theorem intertwineField_sigmaInv (k : Fin 5) :
    tl42Iso q * (qi • 1 - tlEField k q qi) = youngInvField k q qi * tl42Iso q := by
  have hsplit : qi • (1 : Module.End K (Fin 9 → K)) - tlEField k q qi =
      (q • 1 - tlEField k q qi) - (q - qi) • 1 := by
    module
  rw [hsplit, mul_sub, intertwineField_sigma q qi hqq hdY k, youngInvField, sub_mul,
    mul_smul_comm, smul_mul_assoc, mul_one, one_mul]

variable (hdT : IsUnit (dT q))
include hdT

/-- Quadratic relation `young42Field k q * youngInvField k q qi = 1` (`q · qi = 1`, `dY q`, `dT q`
units). -/
theorem young42Field_quadratic (k : Fin 5) : young42Field k q * youngInvField k q qi = 1 := by
  have hE : (q • 1 - tlEField k q qi) * (qi • 1 - tlEField k q qi) = 1 := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      tlEField_sq q qi k]
    rw [smul_sub, smul_smul, mul_comm qi q, hqq]
    module
  have h := congrArg (tl42Iso q * ·) hE
  simp only [mul_one] at h
  rw [← mul_assoc, intertwineField_sigma q qi hqq hdY k, mul_assoc,
    intertwineField_sigmaInv q qi hqq hdY k, ← mul_assoc] at h
  have h2 := congrArg (· * tl42IsoAdj q) h
  simp only [mul_assoc, tl42Iso_mul_adj, mul_smul_comm, mul_one] at h2
  have h3 := congrArg (Ring.inverse (dT q) • ·) h2
  simp only [smul_smul, Ring.inverse_mul_cancel _ hdT, one_smul] at h3
  exact h3

/-- Every pair word `P · B^m` has the same trace in Young's `(4,2)` model and on `TL₆`
(`q · qi = 1`, `dY q`, `dT q` units). -/
theorem pair_trace_eq_field (m : ℕ) :
    LinearMap.trace K _ (heckePrefixField q qi * heckeBondField q qi ^ m) =
      LinearMap.trace K _ (pairPrefix q qi * kop (bondS6D2 q qi) ^ m) := by
  have s := intertwineField_sigma q qi hqq hdY
  have si := intertwineField_sigmaInv q qi hqq hdY
  have hA : tl42Iso q * vtxA q qi = (young42Field 0 q * youngInvField 1 q qi) * tl42Iso q :=
    intertwine_mul (s 0) (si 1)
  have hB : tl42Iso q * vtxB q qi = (young42Field 3 q * youngInvField 4 q qi) * tl42Iso q :=
    intertwine_mul (s 3) (si 4)
  have hP : tl42Iso q * pairPrefix q qi = heckePrefixField q qi * tl42Iso q :=
    intertwine_mul (intertwine_pow hA 3) (intertwine_pow hB 3)
  have hbond : kop (bondS6D2 q qi) = (q • 1 - tlEField 2 q qi) * (qi • 1 - tlEField 3 q qi) *
      (q • 1 - tlEField 1 q qi) * (qi • 1 - tlEField 2 q qi) := by
    have e : ∀ A : Matrix (Fin 9) (Fin 9) K, kop A = LinearMap.toMatrixAlgEquiv'.symm A :=
      kop_eq_symm
    rw [e, bondS6D2]
    simp only [map_mul, map_sub, map_smul, map_one]
    rfl
  have hBd : tl42Iso q * kop (bondS6D2 q qi) = heckeBondField q qi * tl42Iso q :=
    hbond ▸ intertwine_mul (intertwine_mul (intertwine_mul (s 2) (si 3)) (s 1)) (si 2)
  exact (trace_eq_of_intertwine hdT (tl42Iso_mul_adj q) (tl42Iso_adj_mul q)
    (intertwine_mul hP (intertwine_pow hBd m))).symm

theorem hecke_pair_trace_one_field :
    LinearMap.trace K _ (heckePrefixField q qi * heckeBondField q qi ^ 1) =
      QOU.Mass.PairOddFails.chi42_1 ((q - qi) ^ 2) := by
  rw [pair_trace_eq_field q qi hqq hdY hdT]; exact pair42_trace_one q qi hqq

theorem hecke_pair_trace_two_field :
    LinearMap.trace K _ (heckePrefixField q qi * heckeBondField q qi ^ 2) =
      QOU.Mass.PairOddFails.chi42_2 ((q - qi) ^ 2) := by
  rw [pair_trace_eq_field q qi hqq hdY hdT]; exact pair42_trace_two q qi hqq

theorem hecke_pair_trace_three_field :
    LinearMap.trace K _ (heckePrefixField q qi * heckeBondField q qi ^ 3) =
      QOU.Mass.PairOddFails.chi42_3 ((q - qi) ^ 2) := by
  rw [pair_trace_eq_field q qi hqq hdY hdT]; exact pair42_trace_three q qi hqq

end Units

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable (q : Kˣ) (hq : 1 < (q : K)) (hdY : IsUnit (dY (q : K))) (hdT : IsUnit (dT (q : K)))
include hq hdY hdT

/-- Explicit rational threshold for `χ_{(4,2)}` over any strict ordered commutative ring `K`. -/
theorem hecke_pair_odd_fail_rat_explicit_field {k : ℕ} (he : Even k)
    (hD : IsUnit (QOU.Mass.PairOddFails.chi42_1 (((q : K) - ↑q⁻¹) ^ 2) -
      QOU.Mass.PairOddFails.chi42_3 (((q : K) - ↑q⁻¹) ^ 2)))
    (hk : 2 * QOU.Mass.PairOddBound.ratPairThreshold (((q : K) - ↑q⁻¹) ^ 2) < (k : K)) :
    LinearMap.trace K _ (heckePrefixField (q : K) ↑q⁻¹ * heckeBondField (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  rw [pair_trace_eq_field (q : K) ↑q⁻¹ q.mul_inv hdY hdT]
  exact QOU.Mass.PairOddBound.pair42_odd_fail_rat_explicit q hq he hD hk

omit hq in
/-- Every odd pair fails on `2 · 3⁻¹ ≤ (q - q⁻¹)²` for `χ_{(4,2)}` (`3` a unit; over a field:
`2/3 ≤ (q - q⁻¹)²`). -/
theorem hecke_pair_all_odd_fail_ordField (h3 : IsUnit (3 : K))
    (hlo : 2 * Ring.inverse 3 ≤ ((q : K) - ↑q⁻¹) ^ 2) {k : ℕ} (he : Even k) :
    LinearMap.trace K _ (heckePrefixField (q : K) ↑q⁻¹ * heckeBondField (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  rw [pair_trace_eq_field (q : K) ↑q⁻¹ q.mul_inv hdY hdT]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_ordField h3 q hlo he

/-- Odd pairs eventually fail for `χ_{(4,2)}` over any Archimedean strict ordered commutative
ring `K`. -/
theorem hecke_pair_odd_fail_field [Archimedean K]
    (hD : IsUnit (QOU.Mass.PairOddFails.chi42_1 (((q : K) - ↑q⁻¹) ^ 2) -
      QOU.Mass.PairOddFails.chi42_3 (((q : K) - ↑q⁻¹) ^ 2))) :
    ∃ N : ℕ, ∀ k ≥ N, Even k →
      LinearMap.trace K _ (heckePrefixField (q : K) ↑q⁻¹ * heckeBondField (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  obtain ⟨N, hN⟩ :=
    exists_nat_gt (2 * QOU.Mass.PairOddBound.ratPairThreshold (((q : K) - ↑q⁻¹) ^ 2))
  refine ⟨N, fun k hk he => hecke_pair_odd_fail_rat_explicit_field q hq hdY hdT he hD ?_⟩
  exact lt_of_lt_of_le hN (Nat.cast_le.mpr hk)

end OrderedRing

end QOU.Mass.HeckePairTraces
