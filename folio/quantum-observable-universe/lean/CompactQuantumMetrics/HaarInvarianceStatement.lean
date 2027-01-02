import QOU.FluidDynamics.q_ns_haar_coproduct_invariance

/-!
# Invariance and uniqueness of the Haar functional of `O_q(SU(2))` in one statement

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.FluidDynamics.HaarCoproductInvariance

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.HaarFieldInvariance QOU.FluidDynamics.HaarFieldInvarianceFull

/-- **Invariance and uniqueness of the Haar functional.** `leftInvOp q g x` is `(id ⊗ g)Δ(x)` and
`leftConv q g x` is `(g ⊗ id)Δ(x)`. The first part describes the three fields. If `q^n - 1` is a unit for
every `n ≥ 1`: (i) the Haar functional is killed by the fields, (ii) it is invariant on both sides, and
(iii) each of the two conditions determines a functional up to its value at `1`. (iv) Over a domain with
`q^{2(N+1)} = 1` and `q^2 ≠ 1` a functional with `g(1) ≠ 0` satisfies neither condition. -/
theorem haar_bi_invariance {K : Type*} [CommRing K] (q : Kˣ) :
    ((∀ s0 sp sm x y, field q s0 sp sm (x * y) =
        field q s0 sp sm x * torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ y + x * field (R := K) q s0 sp sm y) ∧
      (fieldPlus (R := K) q (α q) = 0 ∧ fieldPlus (R := K) q (β q) = α q ∧
        fieldPlus (R := K) q (γ q) = 0 ∧ fieldPlus (R := K) q (δ q) = γ q) ∧
      (fieldMinus (R := K) q (α q) = β q ∧ fieldMinus (R := K) q (β q) = 0 ∧
        fieldMinus (R := K) q (γ q) = δ q ∧ fieldMinus (R := K) q (δ q) = 0) ∧
      ∀ x : OqSU2 K q, (1 - ((q⁻¹ : Kˣ) : K)) • fieldZero q x = x - torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ x) ∧
    ((∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) →
      (∀ x, haarState q (fieldPlus q x) = 0 ∧ haarState q (fieldMinus q x) = 0 ∧
        haarState q (fieldZero q x) = 0) ∧
      (∀ x : OqSU2 K q, leftInvOp q (haarState q) x = haarState q x • 1 ∧
        leftConv q (haarState q) x = haarState q x • 1) ∧
      (∀ g : OqSU2 K q →ₗ[K] K, ((∀ x, g (fieldPlus q x) = 0) ∧ (∀ x, g (fieldMinus q x) = 0) ∧
          ∀ x, g (fieldZero q x) = 0) → g = g 1 • haarState q) ∧
      ∀ g : OqSU2 K q →ₗ[K] K, (∀ x, leftConv q g x = g x • 1) → g = g 1 • haarState q) ∧
    (IsDomain K → ∀ N : ℕ, (q : K) ^ (2 * (N + 1)) = 1 → (q : K) ^ 2 ≠ 1 →
      ∀ g : OqSU2 K q →ₗ[K] K, g 1 ≠ 0 →
        (∃ x, g (fieldPlus q x) ≠ 0) ∧ ¬ ∀ x, leftConv q g x = g x • 1) :=
  ⟨⟨fun s0 sp sm x y => field_leibniz q s0 sp sm x y, fieldPlus_generators q, fieldMinus_generators q,
      fieldZero_eq q⟩,
    fun hq => ⟨fun x => ⟨haarState_fieldPlus_eq_zero q hq x, haarState_fieldMinus_eq_zero q hq x,
        haarState_fieldZero_eq_zero q hq x⟩,
      fun x => ⟨haarState_leftInvOp q hq x, haarState_leftConv q hq x⟩,
      fun g h => eq_smul_haarState q hq g h.1 h.2.1 h.2.2, fun g h => eq_smul_haarState_of_leftConv q hq g h⟩,
    fun _ _ h h2 g h1 => ⟨exists_fieldPlus_ne_zero_of_root q h h2 g h1, not_leftConv_invariant_of_root q h h2 g h1⟩⟩

end QOU.FluidDynamics.HaarCoproductInvariance
