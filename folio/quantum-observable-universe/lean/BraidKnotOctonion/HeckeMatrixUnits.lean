import BraidKnotOctonion.HeckeWedderburnAnyChar
import MathlibExt.GlueMatrixUnits

/-!
# Matrix units of the Hecke algebra

`q` is not a root of unity in the field `K`. The Hecke algebra `H_{n+1}(q)` is spanned by matrix units: one block for each partition `λ` of `n+1`, with the
standard tableaux of `λ` as indices.

*Proof.* The matrix units of the product of matrix algebras, under the Wedderburn isomorphism `heckeWedderburnF`. ∎

Base ring: a field. The seminormal form divides by the numbers `[c]_{q²} − [d]_{q²}`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.AnyChar

open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

open Classical in
/-- The matrix unit at `(S, T)` in the block `λ`. -/
noncomputable def heckeUnit (l : Nat.Partition (n + 1)) (S T : StandardYoungTableau (partitionShape l)) : Hecke K q q⁻¹ n :=
  (heckeWedderburnF q hq0 hq2 n).symm (Pi.single l fun S' T' => if S' = S ∧ T' = T then 1 else 0)

theorem heckeUnits : MatrixUnitsGlue.Units (R := K) (heckeUnit q hq0 hq2 n) := by
  classical
  have hm : ∀ {l : Nat.Partition (n + 1)} (S T S' T' : StandardYoungTableau (partitionShape l)),
      heckeUnit q hq0 hq2 n l S T * heckeUnit q hq0 hq2 n l S' T' = if T = S' then heckeUnit q hq0 hq2 n l S T' else 0 := fun {l} S T S' T' => by
    rw [heckeUnit, heckeUnit, ← map_mul, ← Pi.single_mul]
    have h : ∀ A B, (∑ C : StandardYoungTableau (partitionShape l), (if A = S ∧ C = T then (1 : K) else 0) * (if C = S' ∧ B = T' then 1 else 0)) =
        if T = S' then (if A = S ∧ B = T' then 1 else 0) else 0 := fun A B => by
      rw [Finset.sum_eq_single T (fun C _ hC => by rw [if_neg fun h => hC h.2, zero_mul]) fun h => absurd (Finset.mem_univ T) h]
      by_cases h1 : A = S <;> by_cases h2 : T = S' <;> simp [h1, h2]
    by_cases hT : T = S'
    · rw [if_pos hT, heckeUnit]
      exact congrArg (fun M => (heckeWedderburnF q hq0 hq2 n).symm (Pi.single l M)) (funext fun A => funext fun B => (h A B).trans (if_pos hT))
    · rw [if_neg hT, ← map_zero (heckeWedderburnF q hq0 hq2 n).symm, ← Pi.single_zero l]
      exact congrArg (fun M => (heckeWedderburnF q hq0 hq2 n).symm (Pi.single l M)) (funext fun A => funext fun B => (h A B).trans (if_neg hT))
  have hsum : ∀ {l : Nat.Partition (n + 1)} (s : Finset (StandardYoungTableau (partitionShape l)))
      (f : StandardYoungTableau (partitionShape l) → Matrix (StandardYoungTableau (partitionShape l)) (StandardYoungTableau (partitionShape l)) K) (A B),
      (∑ S ∈ s, f S) A B = ∑ S ∈ s, f S A B := fun s f A B => (congrFun (Finset.sum_apply A s f) B).trans (Finset.sum_apply B s fun S => f S A)
  refine ⟨fun l i j k => (hm i j j k).trans (if_pos rfl), fun l i j j' k h => (hm i j j' k).trans (if_neg h), fun l l' i j i' j' h => ?_, ?_, ?_⟩
  · rw [heckeUnit, heckeUnit, ← map_mul, ← map_zero (heckeWedderburnF q hq0 hq2 n).symm]
    refine congrArg _ (funext fun l'' => ?_)
    rw [Pi.mul_apply]
    by_cases h1 : l'' = l
    · subst h1; rw [Pi.single_eq_of_ne h, mul_zero]; rfl
    · rw [Pi.single_eq_of_ne h1, zero_mul]; rfl
  · simp only [heckeUnit, ← map_sum]
    rw [← map_one (heckeWedderburnF q hq0 hq2 n).symm]
    refine congrArg _ (funext fun l => ?_)
    rw [Finset.sum_apply, Finset.sum_eq_single l (fun l' _ h => by
        rw [Finset.sum_apply]; exact Finset.sum_eq_zero fun S _ => Pi.single_eq_of_ne (Ne.symm h) _) fun h => absurd (Finset.mem_univ l) h, Finset.sum_apply]
    simp only [Pi.single_eq_same]
    funext A B
    rw [hsum]
    change _ = if A = B then (1 : K) else 0
    by_cases hAB : A = B
    · subst hAB
      rw [if_pos rfl, Finset.sum_eq_single A (fun S _ h => if_neg fun h' => h h'.1.symm) fun h => absurd (Finset.mem_univ A) h, if_pos ⟨rfl, rfl⟩]
    · rw [if_neg hAB]
      exact Finset.sum_eq_zero fun S _ => if_neg fun h => hAB (h.1.trans h.2.symm)
  · refine eq_top_iff.2 fun x _ => ?_
    have hx : x = ∑ l, ∑ S, ∑ T, (heckeWedderburnF q hq0 hq2 n x l S T) • heckeUnit q hq0 hq2 n l S T := by
      simp only [heckeUnit, ← map_smul, ← map_sum]
      refine ((heckeWedderburnF q hq0 hq2 n).symm_apply_apply x).symm.trans (congrArg _ (funext fun l => ?_))
      rw [Finset.sum_apply, Finset.sum_eq_single l (fun l' _ h => by
        rw [Finset.sum_apply]; refine Finset.sum_eq_zero fun S _ => ?_
        rw [Finset.sum_apply]; refine Finset.sum_eq_zero fun T _ => ?_
        rw [Pi.smul_apply, Pi.single_eq_of_ne (Ne.symm h), smul_zero]) fun h => absurd (Finset.mem_univ l) h, Finset.sum_apply]
      simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_eq_same]
      funext A B
      rw [hsum, Finset.sum_eq_single A (fun S _ h => by
        rw [hsum]; refine Finset.sum_eq_zero fun T _ => ?_
        change _ * (if A = S ∧ B = T then (1 : K) else 0) = 0
        rw [if_neg fun h' => h h'.1.symm, mul_zero]) fun h => absurd (Finset.mem_univ A) h, hsum, Finset.sum_eq_single B (fun T _ h => by
        change _ * (if A = A ∧ B = T then (1 : K) else 0) = 0
        rw [if_neg fun h' => h h'.2.symm, mul_zero]) fun h => absurd (Finset.mem_univ B) h]
      change _ = _ * (if A = A ∧ B = B then (1 : K) else 0)
      rw [if_pos ⟨rfl, rfl⟩, mul_one]
    rw [hx]
    exact Submodule.sum_mem _ fun l _ => Submodule.sum_mem _ fun S _ => Submodule.sum_mem _ fun T _ =>
      Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨l, S, T⟩, rfl⟩)

end QOU.SchurWeyl.AnyChar
