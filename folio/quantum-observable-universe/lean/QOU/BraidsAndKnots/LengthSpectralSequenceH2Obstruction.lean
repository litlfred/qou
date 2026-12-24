import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic

/-!
# The length spectral sequence of `H₂(q)` has `d₂ ≠ 0` (exact, generic ring)

LaTeX label: `prop:gb-spectral-sequence` (Example; beans `qou-533j`, `qou-6qbv`).

**Setting.** `prop:gb-spectral-sequence` filters the Hochschild cochains of
`H_n(R, q)` by Coxeter length: an elementary cochain
`T_{w₁} ⊗ ⋯ ⊗ T_{w_k} ↦ T_v` has weight `Σ ℓ(wᵢ) − ℓ(v)`. Its `E₁` page is
the Hochschild cohomology of the nil-Coxeter algebra `gr_L H_n`. In cochain
degree `1` and weight `0` the nil-Coxeter algebra has the **length
derivation** `T_w ↦ ℓ(w) T_w`. A class of `E₁^{0,1}` survives to `E_∞` only
if it lifts to an honest derivation of `H_n(R, q)` whose weight-`0` part is
the given one; every correction has weight `≥ 1`.

For `n = 2` the algebra is `H₂ = R[T]/(T² − hT − 1)`, `h = q − q⁻¹`, the
length derivation is `T ↦ T`, and a weight-`≥ 1` correction of `D T` lies in
`L₀ = R·1`. The theorem below shows that `D T = a·T + c·1` forces
`a·(h² + 4) = 0`. Over `ℚ(q)` one has `h² + 4 = (q + q⁻¹)² ≠ 0`, so no
nonzero multiple of the length derivation lifts, and since `HH¹(H₂) = 0`
for split semisimple `H₂` the class must be killed by a differential. Its
only target is the weight-`2` class `T ⊗ T ↦ 1` of `E₁^{2,2}`, so it is
`d₂`. Hence the length spectral sequence of `H₂` already fails to collapse
at `E₂`. The `n = 3, 4` pages (`d₂, d₄ ≠ 0` at `n = 3`; `d₂, d₆ ≠ 0` at
`n = 4`) are computed exactly in
`computations/probes/gb_spectral_sequence_generic_exact_probe.py`;
this file formalises only the `n = 2` obstruction.

Everything is over a generic commutative ring; no `decide`, no measured
value.
-/

namespace QOU.BraidKnot.LengthSpectralSequence

open Polynomial

/-- **Length derivation does not lift (abstract form).** Let `A` be a
commutative `R`-algebra containing `T` with `T² = h T + 1` and `1, T`
linearly independent. If a derivation `D` satisfies `D T = a • T + c • 1`,
then `a (h² + 4) = 0`. -/
-- Ref: [weibel1994] §9.1 (derivations and HH¹); [geckpfeiffer2000] §4.4 (H₂ relation)
theorem derivation_lift_forces {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    (h a c : R) (T : A)
    (hT : T * T = algebraMap R A h * T + 1)
    (hind : LinearIndependent R ![(1 : A), T])
    (D : Derivation R A A) (hD : D T = algebraMap R A a * T + algebraMap R A c) :
    a * (h ^ 2 + 4) = 0 := by
  have key : D (T * T) = D (algebraMap R A h * T + 1) := by rw [hT]
  rw [Derivation.leibniz, map_add, Derivation.map_one_eq_zero, add_zero,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, D.map_smul, hD] at key
  rw [LinearIndependent.pair_iff] at hind
  have hc := hind (2 * a - h * c) (a * h + 2 * c) (by
    simp only [Algebra.smul_def, map_sub, map_mul, map_add, map_ofNat, mul_one,
      Algebra.algebraMap_self, RingHom.id_apply] at key ⊢
    linear_combination key - 2 * (algebraMap R A a) * hT)
  linear_combination h * hc.2 + 2 * hc.1

/-- The defining polynomial of `H₂(R, q)` in the generator `T = T_s`:
`X² − hX − 1`, `h = q − q⁻¹`. -/
noncomputable def heckePoly {R : Type*} [CommRing R] (h : R) : R[X] := X ^ 2 - C h * X - 1

/-- `H₂(R, q) = R[T]/(T² − hT − 1)`. -/
abbrev Hecke2 {R : Type*} [CommRing R] (h : R) := AdjoinRoot (heckePoly h)

theorem heckePoly_monic {R : Type*} [CommRing R] [Nontrivial R] (h : R) :
    (heckePoly h).Monic := by
  unfold heckePoly
  have : (X ^ 2 - C h * X - 1 : R[X]) = X ^ 2 + (-(C h * X) - 1) := by ring
  rw [this]
  apply Monic.add_of_left (monic_X_pow 2)
  compute_degree!

theorem heckePoly_natDegree {R : Type*} [CommRing R] [Nontrivial R] (h : R) :
    (heckePoly h).natDegree = 2 := by
  unfold heckePoly; compute_degree!

/-- The Hecke quadratic relation `T² = hT + 1` in `Hecke2 h`. -/
theorem root_mul_root {R : Type*} [CommRing R] (h : R) :
    AdjoinRoot.root (heckePoly h) * AdjoinRoot.root (heckePoly h)
      = algebraMap R (Hecke2 h) h * AdjoinRoot.root (heckePoly h) + 1 := by
  set r := AdjoinRoot.root (heckePoly h) with hr
  have h2 : aeval r (heckePoly h) = 0 := by
    rw [hr, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  have h3 : aeval r (X ^ 2 - C h * X - 1 : R[X]) = 0 := h2
  simp only [map_sub, map_mul, aeval_X, aeval_C, map_pow, map_one] at h3
  linear_combination h3

/-- `{1, T}` is linearly independent in `Hecke2 h` (standard basis of `H₂`). -/
theorem one_root_linearIndependent {R : Type*} [CommRing R] [Nontrivial R] (h : R) :
    LinearIndependent R ![(1 : Hecke2 h), AdjoinRoot.root (heckePoly h)] := by
  rw [LinearIndependent.pair_iff]
  intro s t hst
  have hmk : AdjoinRoot.mk (heckePoly h) (C s + C t * X) = 0 := by
    rw [map_add, map_mul, AdjoinRoot.mk_C, AdjoinRoot.mk_C, AdjoinRoot.mk_X]
    rw [Algebra.smul_def, Algebra.smul_def, mul_one] at hst
    simpa [AdjoinRoot.algebraMap_eq] using hst
  rw [AdjoinRoot.mk_eq_zero] at hmk
  have hp : C s + C t * X = (0 : R[X]) := by
    by_contra hne
    refine (heckePoly_monic h).not_dvd_of_natDegree_lt hne ?_ hmk
    rw [heckePoly_natDegree]
    have : (C s + C t * X : R[X]).natDegree ≤ 1 := by compute_degree
    omega
  have h0 := congrArg (fun p => Polynomial.coeff p 0) hp
  have h1 := congrArg (fun p => Polynomial.coeff p 1) hp
  simp at h0 h1
  exact ⟨h0, h1⟩

/-- **`d₂ ≠ 0` for `H₂` (obstruction form).** In `H₂(R, q)` every derivation
whose value on `T` is `a·T` plus a weight-`≥ 1` correction `c·1` satisfies
`a (h² + 4) = 0`. -/
-- Ref: [weibel1994] §5.4–5.5 (spectral sequence of a filtered complex)
theorem hecke2_lengthDerivation_obstruction {R : Type*} [CommRing R] [Nontrivial R]
    (h a c : R) (D : Derivation R (Hecke2 h) (Hecke2 h))
    (hD : D (AdjoinRoot.root (heckePoly h))
      = algebraMap R _ a * AdjoinRoot.root (heckePoly h) + algebraMap R _ c) :
    a * (h ^ 2 + 4) = 0 :=
  derivation_lift_forces h a c _ (root_mul_root h) (one_root_linearIndependent h) D hD

/-- Over a domain with `h² + 4 ≠ 0` (for `h = q − q⁻¹` this is `q + q⁻¹ ≠ 0`),
the length derivation class of `E₁^{0,1}` has no lift: `a = 0`. -/
theorem hecke2_lengthDerivation_no_lift {R : Type*} [CommRing R] [IsDomain R]
    (h a c : R) (hh : h ^ 2 + 4 ≠ 0) (D : Derivation R (Hecke2 h) (Hecke2 h))
    (hD : D (AdjoinRoot.root (heckePoly h))
      = algebraMap R _ a * AdjoinRoot.root (heckePoly h) + algebraMap R _ c) :
    a = 0 := by
  have := hecke2_lengthDerivation_obstruction h a c D hD
  rcases mul_eq_zero.mp this with h1 | h1
  · exact h1
  · exact absurd h1 hh

end QOU.BraidKnot.LengthSpectralSequence
