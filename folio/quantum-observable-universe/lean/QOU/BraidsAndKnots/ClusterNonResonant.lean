import QOU.BraidsAndKnots.GLnResidues
import MathlibExt.KZHolonomy.ClusterResidueCommute
import MathlibExt.KZHolonomy.SwapSumSpectrum

/-!
# The collision of clusters is non-resonant

For a permutation action `ρ` of the strands `ι` in any algebra over a commutative ring `R`, any
clustering `b` and every scalar `c`, the residue `κ Σ_{x ≠ y, b x = b y} (ρ(x y) − c)` is non-resonant as
soon as `k − n κ` is a unit of `R` for all integers `k ≥ 1` and `n` (`nonResonant_clusterSum`): the sum of
the transpositions is killed by a polynomial with integer roots (`SwapSum.exists_int_roots`), and
the scalars do not change the commutator. Over a field of characteristic `0` the condition says
`κ ∉ ℚ`.
-/

set_option autoImplicit false

namespace QOU.KZ.ClusterNonResonant

open Finset Polynomial QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues KZHolonomy

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Adding a scalar does not change non-resonance. -/
theorem nonResonant_add_algebraMap {T : A} (hT : NonResonant T) (z : R) :
    NonResonant (T + algebraMap R A z) := fun k hk => by
  have e : indicial (T + algebraMap R A z) k = indicial T k := by
    funext X
    simp only [indicial, ad, add_mul, mul_add, Algebra.commutes z X]
    abel
  rw [e]; exact hT k hk

/-- **The collision of any clusters is non-resonant** when `k − n κ` is a unit for `k ≥ 1`. -/
theorem nonResonant_clusterSum {ι : Type*} [Fintype ι] [DecidableEq ι] {β : Type*} [DecidableEq β]
    (ρ : Equiv.Perm ι →* A) (b : ι → β) (c κ : R)
    (hκ : ∀ (k : ℕ) (n : ℤ), 0 < k → IsUnit ((k : R) - n * κ)) :
    NonResonant (κ • General.clusterSum b
      (fun x y => ρ (Equiv.swap x y) - algebraMap R A c)) := by
  obtain ⟨n, m, h⟩ := SwapSum.exists_int_roots (R := R) ρ b
  set S := ∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0 with hS
  have hNR : NonResonant (κ • S) :=
    nonResonant_of_int_roots_of_isUnit m κ hκ _ (aeval_smul_of_roots _ κ S h)
  set N : R := ∑ x : ι, ∑ y : ι, if b x = b y ∧ x ≠ y then c else 0
  have e : General.clusterSum b (fun x y => ρ (Equiv.swap x y) - algebraMap R A c) =
      S - algebraMap R A N := by
    simp only [General.clusterSum, hS, N, map_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    split_ifs <;> simp
  have e2 : κ • (S - algebraMap R A N) = κ • S + algebraMap R A (-(κ * N)) := by
    rw [smul_sub, map_neg, map_mul, ← Algebra.smul_def, sub_eq_add_neg]
  rw [e, e2]
  exact nonResonant_add_algebraMap hNR _

end QOU.KZ.ClusterNonResonant
