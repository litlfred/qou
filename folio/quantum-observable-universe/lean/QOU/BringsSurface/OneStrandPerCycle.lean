import Mathlib.LinearAlgebra.Trace
import QOU.BringsSurface.RieraRodriguezHomologyAction
import QOU.QuantumGroup.HaarConsecutiveDegrees

set_option autoImplicit false

/-!
# "One strand per cycle" of Bring's surface does not give the indices 9 and 10

The Haar form of the coupling (`HaarConsecutiveDegrees`) needs coefficients of degrees 8 and 9. The
first homology of Bring's surface has rank 8. This file tests the rule "one strand for each cycle".

* `trace_eq_card_fixed`: if an endomorphism `g` of odd order permutes a basis up to sign, then its
  trace is the number of basis vectors that it fixes.
* `no_symmetric_cycle_basis`: over a commutative ring of characteristic zero, no basis of
  `H₁(Bring)` is permuted up to sign by the order-5 automorphism, because its trace is `-2`. So a
  choice of eight cycles, one per strand, breaks the symmetry of the surface.
* `eight_strands_each`: with eight strands for each of the two genus-4 knots, the two Haar weights
  multiply to `1/[9]²`, not to `q⁻¹/([9][10])`.
-/

namespace QOU.BringsSurface.OneStrandPerCycle

open Finset

section Trace

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι]

/-- **An endomorphism of odd order that permutes a basis up to sign has as trace the number of
basis vectors it fixes.** Any commutative ring in which `2 ≠ 0`. -/
theorem trace_eq_card_fixed (h2 : (2 : R) ≠ 0) (b : Module.Basis ι R M) (g : Module.End R M)
    {k : ℕ} (hk : Odd k) (hg : g ^ k = 1) (hb : ∀ i, ∃ j, g (b i) = b j ∨ g (b i) = -b j) :
    ∃ s : Finset ι, (∀ i, i ∈ s ↔ g (b i) = b i) ∧ LinearMap.trace R M g = (s.card : R) := by
  classical
  refine ⟨univ.filter fun i => g (b i) = b i, by simp, ?_⟩
  have hneg : ∀ i, g (b i) ≠ -b i := by
    intro i hi
    have hp : ∀ n : ℕ, (g ^ n) (b i) = (-1 : R) ^ n • b i := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, hi, pow_succ]; simp
    have h := hp k
    rw [hg, hk.neg_one_pow, Module.End.one_apply] at h
    have h' := congrArg (fun x => b.repr x i) h
    simp only [map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
      smul_eq_mul, mul_one] at h'
    exact h2 (by linear_combination h')
  rw [LinearMap.trace_eq_matrix_trace R b, Matrix.trace, card_filter, Nat.cast_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [Matrix.diag_apply, LinearMap.toMatrix_apply]
  by_cases hi : g (b i) = b i
  · simp [hi]
  · obtain ⟨j, hj | hj⟩ := hb i
    · have hij : j ≠ i := fun e => hi (e ▸ hj)
      rw [if_neg hi, hj]; simp [hij]
    · have hij : j ≠ i := fun e => hneg i (e ▸ hj)
      rw [if_neg hi, hj]; simp [hij]

end Trace

open RieraRodriguez in
/-- **No basis of `H₁(Bring)` is permuted up to sign by the order-5 automorphism.** Coefficients in
any commutative ring of characteristic zero. -/
theorem no_symmetric_cycle_basis {R ι : Type*} [CommRing R] [CharZero R] [Fintype ι]
    (b : Module.Basis ι R (Fin 8 → R)) :
    ¬ ∀ i, ∃ j, Matrix.toLin' (A.map (Int.castRingHom R)) (b i) = b j ∨
      Matrix.toLin' (A.map (Int.castRingHom R)) (b i) = -b j := by
  intro hb
  have hg : Matrix.toLin' (A.map (Int.castRingHom R)) ^ 5 = 1 := by
    have e : A.map (Int.castRingHom R) ^ 5 = 1 := by
      have := congrArg (Int.castRingHom R).mapMatrix A_pow_five
      rwa [map_pow, map_one, RingHom.mapMatrix_apply] at this
    rw [← Matrix.toLin'_pow, e, Matrix.toLin'_one]
    rfl
  obtain ⟨s, -, hs⟩ := trace_eq_card_fixed (OfNat.ofNat_ne_zero 2) b _ (by decide) hg hb
  have ht : A.trace = -2 := by decide
  have h : (((s.card : ℤ) + 2 : ℤ) : R) = 0 := by
    have e : Matrix.trace (A.map (Int.castRingHom R)) = ((A.trace : ℤ) : R) :=
      (AddMonoidHom.map_trace (Int.castRingHom R) A).symm
    rw [Matrix.trace_toLin'_eq, e, ht] at hs
    push_cast at hs ⊢
    linear_combination -hs
  have : (s.card : ℤ) + 2 = 0 := by exact_mod_cast h
  omega

section Haar

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum QOU.QuantumGroup.QuantumPlaneSchurOrthogonality
open QOU.QuantumGroup.QuantumPlaneSchurPairing QOU.QuantumGroup.HaarConsecutiveDegrees

/-- **Eight strands for both knots give `1/[9]²`.** -/
theorem eight_strands_each {R : Type*} [CommRing R] (q : Rˣ) {h : OqSU2 R q → R}
    (hh : IsInvariant q h) (hmom : ∀ m, qSqNum q m * h (zetaB q ^ m) = (-(q : R)) ^ m)
    (hu : IsUnit (qsqFact q 8)) (hs : IsUnit (symFact q 8)) :
    sym (q : R) ((q⁻¹ : Rˣ) : R) 9 ^ 2 *
      (h (δ q ^ 8 * α q ^ 8) * h (α q ^ 8 * δ q ^ 8)) = 1 := by
  have a := haar_backward q hh hmom hu hs
  have b := haar_forward q hh hmom hu
  calc _ = (sym (q : R) ((q⁻¹ : Rˣ) : R) (8 + 1) * h (δ q ^ 8 * α q ^ 8)) *
        (sym (q : R) ((q⁻¹ : Rˣ) : R) (8 + 1) * h (α q ^ 8 * δ q ^ 8)) := by ring
    _ = 1 := by rw [a, b, pow_mul_qi_pow]

end Haar

end QOU.BringsSurface.OneStrandPerCycle
