import BraidKnotOctonion.MarkovBlockWeights
import BraidKnotOctonion.SchurTwoBranching

/-!
# The Wedderburn trace identity, with the weights over a commutative ring

`prop:wedderburn-trace-identity`, over a commutative ring `R` in which `q` is a unit:

1. on a split Hecke algebra every trace function with value `1` at `1` is `Σ y_i χ_i`, `Σ d_i y_i = 1`;
2. if `q + q⁻¹` and `[2], …, [n+1]` are units, the Hecke algebra on `n` generators splits into the blocks
   of the partitions `λ` of `n + 1`, of rank `f^λ` (the number of standard tableaux), and the Markov trace at
   `z = q³/(q²+1)` has the weights `s_λ(q, q⁻¹)/(q+q⁻¹)^{n+1}` (`MarkovBlockWeights.markov_trace_blocks`);
3. these numbers satisfy `Σ f^λ y_λ = 1` as soon as `q + q⁻¹` is a unit.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovWeights

open YoungDiagram Finset QOU.Mathlib QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HeckeCoset

theorem wedderburn_trace_identity_ring {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) :
    (∀ {ι : Type} [Fintype ι] [DecidableEq ι] {d : ι → ℕ}
      (E : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n ≃ₐ[R] ∀ i, Module.End R (Fin (d i) → R))
      (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₗ[R] R), (∀ x y, τ (x * y) = τ (y * x)) → τ 1 = 1 →
      ∃ y : ι → R, (∀ x, τ x = ∑ i, y i * LinearMap.trace R _ (E x i)) ∧
        ∑ i, (d i : R) * y i = 1) ∧
    (∀ h : QIntUnits q (n + 1), IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)) →
      (∃ E : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
          Module.End R (QOU.BraidKnot.SeminormalGeneral.SYT (partitionShape lam) (n + 1) → R),
        ∀ x lam, E x lam = rep h (partitionShape lam) x) ∧
      (∀ lam : Nat.Partition (n + 1),
        Fintype.card (QOU.BraidKnot.SeminormalGeneral.SYT (partitionShape lam) (n + 1))
          = numStandardYoungTableaux (partitionShape lam)) ∧
      ∀ (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)))
        (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n),
        T.tr n x = ∑ lam : Nat.Partition (n + 1),
          schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
              * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1))
            * LinearMap.trace R _ (rep h (partitionShape lam) x)) ∧
    (IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)) → ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (numStandardYoungTableaux ν.1 : R)
          * (schurTwo (q : R) ((q⁻¹ : Rˣ) : R) ν.1
            * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1))) = 1) := by
  refine ⟨fun E τ hτ h1 => ⟨_, SplitTraceWeights.hecke_trace_weights E τ hτ h1⟩,
    fun h h2 => ⟨⟨splitting h, fun x lam => rfl⟩, fun lam => ?_, fun T x => ?_⟩,
    fun h2 => sum_numSYT_mul_weight_eq_one _ _ h2 (n + 1)⟩
  · rw [numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]
    exact (Fintype.card_congr (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam))).symm
  · refine MarkovBlockWeights.markov_trace_blocks h ?_ T x
    have e1 : (q : R) ^ 2 + 1 = (q : R) * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
      linear_combination -q.mul_inv
    have h3 : IsUnit ((q : R) ^ 2 + 1) := e1 ▸ q.isUnit.mul h2
    linear_combination (q : R) ^ 2 * Ring.mul_inverse_cancel _ h3
      - (q : R) ^ 2 * Ring.inverse ((q : R) ^ 2 + 1) * e1

end QOU.SchurWeyl.MarkovWeights
