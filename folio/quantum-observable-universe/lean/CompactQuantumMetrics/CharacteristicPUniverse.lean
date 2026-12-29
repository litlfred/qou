import CompactQuantumMetrics.HaarIntegralExistence
import CompactQuantumMetrics.OqSU2ObservableUniverse
import Mathlib.Algebra.CharP.Algebra
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.RingTheory.Algebraic.Integral

/-!
# The model of a quantum observable universe in characteristic `p`

Let `K` be a field of characteristic `p` and `q ∈ Kˣ`.

* `root_iff_algebraic`: `q` is a root of unity exactly when it is algebraic over the prime field.
* `exists_haar_iff`: `O_q(SU(2))` over `K` has a normalised two-sided integral exactly when `q` is
  transcendental over the prime field. So there is none over a finite field, or over any algebraic
  extension of it.
* `model`: if `s` is transcendental over the prime field, the comodules of `O_q(SU(2))`, `q = s²`,
  satisfy the axioms of an observable universe. The smallest such field is `F_p(t)`.

The proof of the first item. If `q` is algebraic, `F_p[q]` is a finite ring, so two powers of `q`
agree. If `q^n = 1`, then `q` is a root of `Xⁿ − 1`.
-/

set_option autoImplicit false

open DualQuasiBialgebra QOU.Core.FunctorialModels

namespace QOU.AlgebraicSubstrate.CharacteristicP

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.Transmutation
open QOU.AlgebraicSubstrate.OqSU2.HaarRootOfUnity QOU.AlgebraicSubstrate.OqSU2.HaarQuantumIntegers
open QOU.AlgebraicSubstrate.HaarIntegral QOU.FluidDynamics.HaarCoproductInvariance
open QOU.FluidDynamics.HaarFieldInvarianceFull
open MathlibExt.CosemisimpleIntegral

section Prime

variable (p : ℕ) [Fact p.Prime] {K : Type*} [CommRing K] [Algebra (ZMod p) K]

/-- A unit of a ring of characteristic `p` is a root of unity exactly when it is algebraic over
the prime field. -/
theorem root_iff_algebraic (q : Kˣ) : (∃ n : ℕ, 0 < n ∧ (q : K) ^ n = 1) ↔ IsAlgebraic (ZMod p) (q : K) := by
  constructor
  · rintro ⟨n, hn, h⟩
    refine ⟨Polynomial.X ^ n - 1, Polynomial.X_pow_sub_C_ne_zero hn 1, ?_⟩
    simp [h]
  · intro h
    have hi : IsIntegral (ZMod p) (q : K) := h.isIntegral
    haveI : Module.Finite (ZMod p) (Algebra.adjoin (ZMod p) {(q : K)}) :=
      Module.Finite.iff_fg.2 hi.fg_adjoin_singleton
    haveI : Finite (Algebra.adjoin (ZMod p) {(q : K)}) := Module.finite_of_finite (ZMod p)
    let x : Algebra.adjoin (ZMod p) {(q : K)} := ⟨q, Algebra.self_mem_adjoin_singleton _ _⟩
    obtain ⟨m, n, hmn, e⟩ := Finite.exists_ne_map_eq_of_infinite fun k : ℕ => x ^ k
    have e' : ∀ {m n : ℕ}, m < n → (q : K) ^ m = (q : K) ^ n → ∃ k : ℕ, 0 < k ∧ (q : K) ^ k = 1 := by
      intro m n hlt h
      refine ⟨n - m, Nat.sub_pos_of_lt hlt, ?_⟩
      refine (q.isUnit.pow m).mul_left_cancel ?_
      rw [← pow_add, Nat.add_sub_cancel' hlt.le, _root_.mul_one, h]
    have h' : (q : K) ^ m = (q : K) ^ n := congrArg Subtype.val e
    rcases lt_or_gt_of_ne hmn with h1 | h1
    · exact e' h1 h'
    · exact e' h1 h'.symm

theorem units_of_transcendental (hK : IsField K) {q : Kˣ} (h : Transcendental (ZMod p) (q : K)) (n : ℕ)
    (hn : 0 < n) : IsUnit ((q : K) ^ n - 1) := by
  have h0 : (q : K) ^ n - 1 ≠ 0 := fun e => h ((root_iff_algebraic p q).1 ⟨n, hn, sub_eq_zero.1 e⟩)
  obtain ⟨b, hb⟩ := hK.mul_inv_cancel h0
  exact isUnit_iff_exists_inv.2 ⟨b, hb⟩

variable [IsDomain K]

/-- At a root of unity some quantum integer vanishes. -/
theorem exists_qSqNum_zero {q : Kˣ} (h : IsAlgebraic (ZMod p) (q : K)) : ∃ N, qSqNum q N = 0 := by
  obtain ⟨n, hn, e⟩ := (root_iff_algebraic p q).2 h
  by_cases h2 : (q : K) ^ 2 = 1
  · haveI : CharP K p := charP_of_injective_algebraMap (algebraMap (ZMod p) K).injective p
    refine ⟨p - 1, ?_⟩
    simp [qSqNum, pow_mul, h2, Nat.sub_add_cancel (Fact.out : p.Prime).one_le]
  · refine ⟨n - 1, qSqNum_eq_zero_of_root q (N := n - 1) ?_ h2⟩
    rw [Nat.sub_add_cancel hn, mul_comm, pow_mul, e, one_pow]

theorem exists_haar_iff (hK : IsField K) (q : Kˣ) :
    (∃ h : OqSU2 K q →ₗ[K] K, IsIntegral₂ h ∧ h 1 = 1) ↔ Transcendental (ZMod p) (q : K) := by
  constructor
  · rintro ⟨h, hi, h1⟩ ha
    obtain ⟨N, hN⟩ := exists_qSqNum_zero p ha
    exact (not_integral q hN h (by rw [h1]; exact one_ne_zero)).1 hi.1
  · intro h
    have hu := qSqNum_isUnit_of_not_root q (units_of_transcendental p hK h)
    exact ⟨_, isIntegral₂_haarState_of_units q hu, haarState_one q⟩

end Prime

/-- **Every statement of the example on characteristic `p`.** Let `K` be a field that contains the
prime field `F_p`.

1. An element `q ≠ 0` of `K` is a root of unity exactly when it is algebraic over `F_p`.
2. `O_q(SU(2))` over `K` has a normalised two-sided invariant functional exactly when `q` is
   transcendental over `F_p`; and it is a direct sum of simple subcoalgebras in the same case.
3. If `s` is transcendental over `F_p`, then every `(s²)ⁿ − 1`, `n > 0`, is a unit, and the comodules
   of `O_q(SU(2))`, `q = s²`, form an observable universe, with the Haar state as Haar integral, the
   comodule `K²` as fundamental object and the twist `s³`.
4. The field `F_p(t)` contains such an element, `s = t`. -/
theorem characteristic_p_every_item (p : ℕ) [Fact p.Prime] :
    (∀ (K : Type*) [CommRing K] [IsDomain K] [Algebra (ZMod p) K], IsField K → ∀ q : Kˣ,
      ((∃ n : ℕ, 0 < n ∧ (q : K) ^ n = 1) ↔ IsAlgebraic (ZMod p) (q : K)) ∧
      ((∃ h : OqSU2 K q →ₗ[K] K, IsIntegral₂ h ∧ h 1 = 1) ↔ Transcendental (ZMod p) (q : K)) ∧
      (IsCosemisimple K (OqSU2 K q) ↔ Transcendental (ZMod p) (q : K))) ∧
    (∀ (K : Type*) [CommRing K] [IsDomain K] [IsNoetherianRing K] [Algebra (ZMod p) K], IsField K →
      ∀ s : Kˣ, Transcendental (ZMod p) (s : K) →
        ∃ hq : ∀ n : ℕ, 0 < n → IsUnit (((s ^ 2 : Kˣ) : K) ^ n - 1),
          (qouModel hq).toQUModel = quModel (isHaar_haarState hq) ∧
            (qouModel hq).fundamentalSource = vObj s ∧ (qouModel hq).exteriorSquareProj = capC s ∧
            (qouModel hq).twistScalar = (s : K) ^ 3) ∧
    ∃ s : (RatFunc (ZMod p))ˣ, (s : RatFunc (ZMod p)) = RatFunc.X ∧
      Transcendental (ZMod p) (s : RatFunc (ZMod p)) := by
  refine ⟨fun K _ _ _ hK q => ⟨root_iff_algebraic p q, exists_haar_iff p hK q,
    (cosemisimple_iff hK).symm.trans (exists_haar_iff p hK q)⟩, fun K _ _ _ _ hK s hs => ?_, ?_⟩
  · have hs2 : Transcendental (ZMod p) ((s ^ 2 : Kˣ) : K) := by
      rw [Units.val_pow_eq_pow_val]
      exact hs.pow (by norm_num)
    exact ⟨units_of_transcendental p hK hs2, rfl, rfl, rfl, rfl⟩
  · refine ⟨Units.mk0 RatFunc.X RatFunc.X_ne_zero, rfl, ?_⟩
    change Transcendental (ZMod p) (RatFunc.X : RatFunc (ZMod p))
    rw [← RatFunc.algebraMap_X]
    exact (transcendental_algebraMap_iff (RatFunc.algebraMap_injective (ZMod p))).2
      (Polynomial.transcendental_X (ZMod p))

end QOU.AlgebraicSubstrate.CharacteristicP
