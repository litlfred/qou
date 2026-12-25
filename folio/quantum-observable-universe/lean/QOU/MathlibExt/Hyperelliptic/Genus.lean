import QOU.MathlibExt.Hyperelliptic.Equation
import QOU.MathlibExt.FunctionFieldGenus.KummerFormula

/-!
# The genus of `y² = f(x)`

For `f` squarefree, `F = k(x)(y)`, `y² = f`, and `2 ≠ 0`:
`genus F = ⌈deg f / 2⌉ - 1`, by the Kummer formula with `n = 2`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial UniqueFactorizationMonoid

namespace RiemannRoch

variable {k : Type*} [Field k] [DecidableEq k]

theorem kummerFun_factors {f : k[X]} (hf : f ≠ 0) :
    kummerFun f.leadingCoeff (fun j : (normalizedFactors f).toFinset => (j : k[X])) (fun _ => 1) =
      algebraMap k[X] (RatFunc k) (C f.leadingCoeff *
        ∏ j : (normalizedFactors f).toFinset, (j : k[X])) := by
  simp only [kummerFun, zpow_one, map_mul, map_prod]
  rw [RatFunc.algebraMap_C]

theorem prod_factors {f : k[X]} (hsf : Squarefree f) (hf : f ≠ 0) :
    C f.leadingCoeff * ∏ j : (normalizedFactors f).toFinset, (j : k[X]) = f := by
  rw [Finset.prod_coe_sort (normalizedFactors f).toFinset (fun j => j),
    Finset.prod_eq_multiset_prod, Multiset.toFinset_val,
    Multiset.dedup_eq_self.2 ((squarefree_iff_nodup_normalizedFactors hf).1 hsf),
    Multiset.map_id', leadingCoeff_mul_prod_normalizedFactors]

theorem sum_degree_factors {f : k[X]} (hsf : Squarefree f) (hf : f ≠ 0) :
    ∑ j : (normalizedFactors f).toFinset, (j : k[X]).natDegree = f.natDegree := by
  conv_rhs => rw [← prod_factors hsf hf]
  rw [natDegree_C_mul (leadingCoeff_ne_zero.2 hf), natDegree_prod]
  intro j _
  exact (irreducible_of_normalized_factor _ (Multiset.mem_toFinset.1 j.2)).ne_zero

variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The genus of `y² = f(x)`**, `f` squarefree: `⌈deg f / 2⌉ - 1`; the constants are `k`
once `deg f ≥ 1`. -/
theorem genus_hyperelliptic (h2 : (2 : k) ≠ 0) {f : k[X]} (hf : f ≠ 0) (hsf : Squarefree f)
    {y : F} (hy : y ^ 2 = algebraMap k[X] F f)
    (pb : PowerBasis (RatFunc k) F) (hgen : pb.gen = y) (hdim : pb.dim = 2) :
    genus k F = (f.natDegree + 1) / 2 - 1 ∧
      (0 < f.natDegree → constDeg k F = 1) := by
  have hζ : IsPrimitiveRoot (-1 : k) 2 := by
    refine (IsPrimitiveRoot.iff_def _ _).2 ⟨by norm_num, fun l hl => ?_⟩
    rcases Nat.even_or_odd l with he | ho
    · exact even_iff_two_dvd.1 he
    · rw [ho.neg_one_pow] at hl
      exact absurd (by linear_combination -hl) h2
  have hn : ((2 : ℕ) : k) ≠ 0 := by exact_mod_cast h2
  have hc : f.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.2 hf
  have hp : ∀ j : (normalizedFactors f).toFinset, Irreducible (j : k[X]) := fun j =>
    irreducible_of_normalized_factor _ (Multiset.mem_toFinset.1 j.2)
  have hm : ∀ j : (normalizedFactors f).toFinset, (j : k[X]).Monic := fun j =>
    ((Polynomial.mem_normalizedFactors_iff hf).1 (Multiset.mem_toFinset.1 j.2)).2.1
  have hinj : Function.Injective (fun j : (normalizedFactors f).toFinset => (j : k[X])) :=
    Subtype.val_injective
  have hF : pb.gen ^ 2 = algebraMap (RatFunc k) F
      (kummerFun f.leadingCoeff (fun j : (normalizedFactors f).toFinset => (j : k[X]))
        (fun _ => 1)) := by
    rw [kummerFun_factors hf, prod_factors hsf hf, hgen, hy,
      IsScalarTower.algebraMap_apply k[X] (RatFunc k) F]
  have hD := sum_degree_factors hsf hf
  have hsum : ∀ i : Fin 2, kummerDeg 2 (fun _ : (normalizedFactors f).toFinset => (1 : ℤ))
      (fun j => (j : k[X]).natDegree) i = -((i : ℕ) * (f.natDegree : ℤ)) / 2 := by
    intro i
    fin_cases i
    · simp [kummerDeg]
    · simp only [kummerDeg, Fin.mk_one, Fin.isValue, Fin.val_one, Nat.cast_one, one_mul, mul_one,
        Int.reduceDiv, mul_zero, Finset.sum_const_zero, zero_add]
      rw [← hD]; push_cast; simp
  refine ⟨?_, fun hpos => ?_⟩
  · rw [genus_kummer hζ hn hc hp hm hinj pb hdim hF, Fin.sum_univ_two, hsum, hsum]
    simp only [Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one, zero_mul, one_mul]
    omega
  · rw [constDeg_kummer hζ hn hc hp hm hinj pb hdim hF, Fin.sum_univ_two, hsum, hsum]
    simp only [Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one, zero_mul, one_mul]
    omega

end RiemannRoch
