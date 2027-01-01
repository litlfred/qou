import CompactQuantumMetrics.OqSLCrossingBasis
import BraidKnotOctonion.HeckeSplitQuantumIntegers

/-!
# The strands split into channels when the quantum integers are units

`V` is the strand of `O_q(SL_n)` over a commutative ring `R` with a unit `q`. Suppose that `1 + q² + ⋯ + q^(2(m-1))` is a unit of
`R` for every `m` up to the number `M + 1` of strands. `R` need not be a field.

* `exists_channels`: there is a complete family of orthogonal idempotents `E λ s s` in the algebra of crossings, one for each
  standard tableau `s` of a shape `λ` with `M + 1` cells, and `V^{⊗(M+1)}` is the direct sum of their images, the channels. An
  endomorphism of `V^{⊗(M+1)}` maps a channel to one of a different shape by zero. Between two channels of the same shape it is a
  multiple of one fixed isomorphism `E λ s t`, and from a channel to itself it is a scalar.

The vanishing of channels is not read off these labels: the crossing acts on two equal letters by `-q⁻¹`, not by `q`. In
`OqSLShapeChannels` the channels are labelled so that, over a nonzero ring, a channel is zero exactly when its shape has more than `n` rows.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function SchurWeyl SchurWeyl.HeckeSplit
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {n M : ℕ} {R : Type*} [CommRing R]

section Units

variable {ι : Type*} [DecidableEq ι] {j : ι → Type*} [∀ l, DecidableEq (j l)]

/-- The matrix unit of a product of endomorphism algebras. -/
def mu (R : Type*) [CommRing R] (l : ι) (s t : j l) : ∀ l, Module.End R (j l → R) :=
  Pi.single l ((LinearMap.single R (fun _ => R) s).comp (LinearMap.proj t))

theorem mu_same (l : ι) (s t : j l) : mu R l s t l = (LinearMap.single R (fun _ => R) s).comp (LinearMap.proj t) := Pi.single_eq_same _ _

theorem mu_ne {l m : ι} (h : m ≠ l) (s t : j l) : mu R l s t m = 0 := Pi.single_eq_of_ne h _

theorem mu_mul_mul (x : ∀ l, Module.End R (j l → R)) (l : ι) (s t s' t' : j l) :
    mu R l s t * x * mu R l s' t' = x l (Pi.single s' 1) t • mu R l s t' := by
  funext m
  by_cases h : m = l
  · subst h
    rw [Pi.mul_apply, Pi.mul_apply, Pi.smul_apply, mu_same, mu_same, mu_same]
    refine LinearMap.ext fun f => ?_
    change Pi.single s (x m (Pi.single s' (f t')) t) = x m (Pi.single s' 1) t • (Pi.single s (f t') : j m → R)
    have h1 : (Pi.single s' (f t') : j m → R) = f t' • Pi.single s' 1 := by rw [← Pi.single_smul, smul_eq_mul, mul_one]
    rw [h1, map_smul, Pi.smul_apply, ← Pi.single_smul, smul_eq_mul, smul_eq_mul, mul_comm]
  · rw [Pi.mul_apply, Pi.mul_apply, Pi.smul_apply, mu_ne h, mu_ne h, mu_ne h, mul_zero, smul_zero]

theorem mu_mul_mul_ne (x : ∀ l, Module.End R (j l → R)) {l m : ι} (h : l ≠ m) (s t : j l) (s' t' : j m) :
    mu R l s t * x * mu R m s' t' = 0 := by
  funext k
  rw [Pi.mul_apply, Pi.mul_apply, Pi.zero_apply]
  by_cases h1 : k = l
  · rw [mu_ne (fun e => h (h1.symm.trans e)) s' t', mul_zero]
  · rw [mu_ne h1, zero_mul, zero_mul]

theorem sum_mu [Fintype ι] [∀ l, Fintype (j l)] : ∑ l, ∑ s : j l, mu R l s s = 1 := by
  funext m
  rw [Finset.sum_apply, sum_eq_single m, Finset.sum_apply]
  · simp only [mu_same]
    refine LinearMap.ext fun f => ?_
    rw [LinearMap.sum_apply]
    exact Finset.univ_sum_single f
  · intro l _ h; rw [Finset.sum_apply]; exact sum_eq_zero fun s _ => mu_ne h.symm s s
  · exact fun h => absurd (mem_univ _) h

end Units

/-- **The channels over a commutative ring in which the quantum integers up to the number of strands are units.** -/
theorem exists_channels (n : ℕ) {q : Rˣ} (h : ∀ m, 1 ≤ m → m ≤ M + 1 → IsUnit (∑ i ∈ range m, (q : R) ^ (2 * i))) :
    ∃ E : ∀ lam : Nat.Partition (M + 1), StandardYoungTableau (partitionShape lam) → StandardYoungTableau (partitionShape lam) →
        Op R n (M + 1),
      (∀ l s t, E l s t ∈ BB n q (M + 1)) ∧ (∑ l, ∑ s, E l s s = 1) ∧ (∀ l s t r, E l s t * E l t r = E l s r) ∧
      (∀ X ∈ BB n q (M + 1), (∀ l s t, ∃ r : R, E l s s * X * E l t t = r • E l s t) ∧
        ∀ l m, l ≠ m → ∀ s t, E l s s * X * E m t t = 0) ∧
      ∀ l s t, s ≠ t → E l s s * E l t t = 0 := by
  obtain ⟨e, -⟩ := exists_split_quantum_integers (q : R) ((q⁻¹ : Rˣ) : R) q.mul_inv M h
  let φ : (∀ lam : Nat.Partition (M + 1), Module.End R (StandardYoungTableau (partitionShape lam) → R)) →ₐ[R] Op R n (M + 1) :=
    (rho n q (le_refl M)).comp e.symm.toAlgHom
  have hφ : ∀ X ∈ BB n q (M + 1), ∃ x, φ x = X := fun X hX => by
    have hX' : X ∈ (rho n q (le_refl M)).range := by rw [range_rho]; exact hX
    obtain ⟨a, rfl⟩ := hX'
    exact ⟨e a, congrArg (rho n q (le_refl M)) (e.symm_apply_apply a)⟩
  refine ⟨fun l s t => φ (mu R l s t), fun l s t => rho_mem q (le_refl M) _, ?_, fun l s t r => ?_, fun X hX => ?_, fun l s t hst => ?_⟩
  · simp only [← map_sum, sum_mu, map_one]
  · have h1 := mu_mul_mul (R := R) (j := fun lam : Nat.Partition (M + 1) => StandardYoungTableau (partitionShape lam)) 1 l s t t r
    rw [mul_one, Pi.one_apply, Module.End.one_apply, Pi.single_eq_same, one_smul] at h1
    rw [← map_mul, h1]
  · obtain ⟨x, rfl⟩ := hφ X hX
    refine ⟨fun l s t => ⟨x l (Pi.single t 1) s, ?_⟩, fun l m hlm s t => ?_⟩
    · rw [← map_mul, ← map_mul, mu_mul_mul, map_smul]
    · rw [← map_mul, ← map_mul, mu_mul_mul_ne x hlm, map_zero]
  · have h1 := mu_mul_mul (R := R) (j := fun lam : Nat.Partition (M + 1) => StandardYoungTableau (partitionShape lam)) 1 l s s t t
    rw [mul_one, Pi.one_apply, Module.End.one_apply, Pi.single_eq_of_ne hst, zero_smul] at h1
    rw [← map_mul, h1, map_zero]

end QOU.AlgebraicSubstrate.OqMat.WordTower
