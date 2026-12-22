import QOU.BraidsAndKnots.GLnResidues
import MathlibExt.KZHolonomy.ClusterResidueCommute
import MathlibExt.KZHolonomy.SwapSumSpectrum

/-!
# The collision of clusters is non-resonant at every irrational coupling

For a permutation action `ρ` of the strands `ι` in any algebra over an algebraically closed field of
characteristic `0`, and any clustering `b`, the residue `κ Σ_{x ≠ y, b x = b y} (ρ(x y) − c)` is
non-resonant for every `κ ∉ ℚ` and every scalar `c` (`nonResonant_clusterSum`): the sum of the
transpositions has integer eigenvalues (`SwapSum.exists_int_roots`), and the scalars do not change
the commutator.
-/

set_option autoImplicit false

namespace QOU.KZ.ClusterNonResonant

open Finset Polynomial QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues KZHolonomy

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A]

/-- Adding a scalar does not change non-resonance. -/
theorem nonResonant_add_algebraMap {T : A} (hT : NonResonant T) (z : K) :
    NonResonant (T + algebraMap K A z) := fun k hk => by
  have e : indicial (T + algebraMap K A z) k = indicial T k := by
    funext X
    simp only [indicial, ad, add_mul, mul_add, Algebra.commutes z X]
    abel
  rw [e]; exact hT k hk

variable [IsAlgClosed K] [CharZero K] {ι : Type*} [Fintype ι] [DecidableEq ι] {β : Type*}
  [DecidableEq β]

/-- **Irrational coupling is non-resonant for every collision of clusters.** -/
theorem nonResonant_clusterSum (ρ : Equiv.Perm ι →* A) (b : ι → β) (c κ : K)
    (hκ : ∀ r : ℚ, (r : K) ≠ κ) :
    NonResonant (κ • General.clusterSum b
      (fun x y => ρ (Equiv.swap x y) - algebraMap K A c)) := by
  obtain ⟨n, m, h⟩ := SwapSum.exists_int_roots (K := K) ρ b
  set S := ∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0 with hS
  have hNR : NonResonant (κ • S) :=
    nonResonant_of_int_roots m κ hκ _ (aeval_smul_of_roots _ κ S h)
  set N : K := ∑ x : ι, ∑ y : ι, if b x = b y ∧ x ≠ y then c else 0
  have e : General.clusterSum b (fun x y => ρ (Equiv.swap x y) - algebraMap K A c) =
      S - algebraMap K A N := by
    simp only [General.clusterSum, hS, N, map_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    split_ifs <;> simp
  have e2 : κ • (S - algebraMap K A N) = κ • S + algebraMap K A (-(κ * N)) := by
    rw [smul_sub, map_neg, map_mul, ← Algebra.smul_def, sub_eq_add_neg]
  rw [e, e2]
  exact nonResonant_add_algebraMap hNR _

end QOU.KZ.ClusterNonResonant
