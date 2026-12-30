import BraidKnotOctonion.SeminormalIrreducibles
import BraidKnotOctonion.OcneanuRingTransfer
import BraidKnotOctonion.SchenstedPartitionShape
import HeckeTemperleyLieb.HeckeSymmetricAlgebra
import HeckeTemperleyLieb.NumSYTPos

/-!
# QOU.SchurWeyl.HeckeCharacterRing — the irreducible Hecke characters over a commutative ring

Let `R` be a commutative ring, `q · qi = 1`, and suppose that every `1 − q^m` with `m ≠ 0` is a unit
(`GenericUnits q`). For `λ ⊢ m + 1`, the character `χ_λ = tr ∘ ρ_λ` of the seminormal module
`V_λ = (SYT λ → R)` is a linear form on `H_{m+1}(q)`, defined over `R` (`heckeCharOf`). This file proves the following.

* `heckeCharOf_cyclic`: every `χ_λ` is a trace.
* `heckeCharOf_linearIndependent`: the `χ_λ` are linearly independent. The hypothesis is the block
  separation `hsep` of `heckeProductEndOf_bijective`. When the block product is onto, each
  `χ_μ` takes the value `1` on a preimage of a rank-one projection of block `μ`, and every other
  `χ_λ` takes the value `0` there.
* `markovTrace_eq_sum_heckeCharOf`: every Markov trace with parameter `z` is
  `Σ_λ w_λ(q, z) χ_λ`, with `w_λ` the Ocneanu weight.
* `markovTrace_existsUnique_heckeCharOf`: with `hsep`, the family of coefficients is unique.
* `symTrace_eq_sum_heckeCharOf`: the symmetrising trace is `Σ_λ w_λ(q, 0) χ_λ` (Schur-element
  decomposition, with the Molien weight `w_λ(q, 0)` as coefficient, so no division).

Over a field of characteristic `0` with `q ≠ 0` not a root of unity, these are the field statements
of `HeckeSchurOrthogonality` and `HeckeCharacterTableInvertible`, at `qi = q⁻¹`. The character
table itself is invertible over `R` by `CharTableRing.isUnit_charTable`.

LaTeX label: `prop:hecke-characters-ring`
-/

namespace QOU.SchurWeyl

open Finset Hecke HeckeCoset
open QOU.Mathlib (StandardYoungTableau partitionShape partitionShapeEquiv)
open QOU.SchurWeyl.OcneanuRingTransfer QOU.SchurWeyl.WenzlRingTransfer.SeminormalRep
open SeminormalRep

section HeckeCharacterRing

variable {R : Type*} [CommRing R]

/-- **The irreducible character** `χ_λ(x) = tr(x | V_λ)` over a commutative ring. -/
noncomputable def heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (lam : Nat.Partition (m + 1)) :
    Hecke R q qi m →ₗ[R] R :=
  LinearMap.trace R (StandardYoungTableau (partitionShape lam) → R) ∘ₗ
    (seminormalRepEndOf q qi hqi hq2 m (partitionShape_card_succ lam)).toLinearMap

theorem heckeCharOf_apply (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (lam : Nat.Partition (m + 1))
    (x : Hecke R q qi m) :
    heckeCharOf q qi hqi hq2 m lam x
      = LinearMap.trace R _ (heckeProductEndOf q qi hqi hq2 m x lam) := rfl

/-- The character of the module form is the trace of the entry table `seminormalRepOf`. -/
theorem heckeCharOf_eq_trace (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (lam : Nat.Partition (m + 1))
    (x : Hecke R q qi m) :
    heckeCharOf q qi hqi hq2 m lam x
      = (seminormalRepOf q qi hqi hq2 m (partitionShape_card_succ lam) x).trace := by
  rw [heckeCharOf_apply, LinearMap.trace_eq_matrix_trace R (Pi.basisFun R _),
    LinearMap.toMatrix_eq_toMatrix']
  congr 1
  exact LinearMap.toMatrixAlgEquiv'.apply_symm_apply _

/-- Every irreducible character is a trace. -/
theorem heckeCharOf_cyclic (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (lam : Nat.Partition (m + 1))
    (x y : Hecke R q qi m) :
    heckeCharOf q qi hqi hq2 m lam (x * y) = heckeCharOf q qi hqi hq2 m lam (y * x) := by
  rw [heckeCharOf_apply, heckeCharOf_apply, map_mul, map_mul, Pi.mul_apply, Pi.mul_apply,
    Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.trace_comp_comm']

/-- The rank-one projection onto the coordinate `a` has trace `1`. -/
theorem trace_single_comp_proj {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι) :
    LinearMap.trace R (ι → R) (LinearMap.single R (fun _ => R) a ∘ₗ LinearMap.proj a) = 1 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  · rw [LinearMap.trace_comp_comm', LinearMap.proj_comp_single_same, LinearMap.trace_id,
      Module.finrank_self, Nat.cast_one]

/-- On a preimage of a rank-one projection of block `μ`, `χ_λ` is `1` at `λ = μ` and `0`
elsewhere. -/
theorem heckeCharOf_of_single (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (mu : Nat.Partition (m + 1))
    [DecidableEq (StandardYoungTableau (partitionShape mu))]
    (a : StandardYoungTableau (partitionShape mu)) (x : Hecke R q qi m)
    (hx : heckeProductEndOf q qi hqi hq2 m x = Pi.single (M := fun nu : Nat.Partition (m + 1) =>
      Module.End R (StandardYoungTableau (partitionShape nu) → R)) mu
        (LinearMap.single R (fun _ => R) a ∘ₗ LinearMap.proj a))
    (lam : Nat.Partition (m + 1)) :
    heckeCharOf q qi hqi hq2 m lam x = if lam = mu then 1 else 0 := by
  rw [heckeCharOf_apply, hx]
  by_cases h : lam = mu
  · subst h
    rw [Pi.single_eq_same, trace_single_comp_proj, if_pos rfl]
  · rw [Pi.single_eq_of_ne h, map_zero, if_neg h]

/-- **The irreducible characters are linearly independent**, over a commutative ring, when the
block product is onto (the block separation hypothesis of `heckeProductEndOf_bijective`). -/
theorem heckeCharOf_linearIndependent (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    LinearIndependent R (heckeCharOf q qi hqi hq2 m) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg mu
  haveI : DecidableEq (StandardYoungTableau (partitionShape mu)) :=
    QOU.Mathlib.StandardYoungTableau.encode_injective.decidableEq
  have hne : Nonempty (StandardYoungTableau (partitionShape mu)) := by
    rw [← Fintype.card_pos_iff, ← Nat.card_eq_fintype_card,
      ← QOU.Mathlib.numStandardYoungTableaux_eq_natCard]
    exact QOU.Mathlib.numStandardYoungTableaux_pos _
  obtain ⟨a⟩ := hne
  obtain ⟨x, hx⟩ := (heckeProductEndOf_bijective q qi hqi hq2 m hsep).2
    (Pi.single (M := fun nu : Nat.Partition (m + 1) =>
      Module.End R (StandardYoungTableau (partitionShape nu) → R)) mu
        (LinearMap.single R (fun _ => R) a ∘ₗ LinearMap.proj a))
  have h0 := LinearMap.congr_fun hg x
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, LinearMap.zero_apply,
    heckeCharOf_of_single q qi hqi hq2 m mu a x hx, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true] at h0
  exact h0

/-- The weighted seminormal trace, re-indexed by partitions: `Σ_λ w(λ) χ_λ`. -/
theorem wtraceWOf_eq_sum_heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (w : YoungDiagram → R) (m : ℕ) :
    wtraceWOf q qi hqi hq2 w m
      = ∑ lam : Nat.Partition (m + 1), w (partitionShape lam) • heckeCharOf q qi hqi hq2 m lam := by
  refine LinearMap.ext fun x => ?_
  rw [wtraceWOf_apply, LinearMap.sum_apply]
  refine (Fintype.sum_equiv (partitionShapeEquiv (m + 1)) _ _ (fun lam => ?_)).symm
  rw [LinearMap.smul_apply, smul_eq_mul, heckeCharOf_eq_trace]
  rfl

/-- **Every Markov trace is a combination of the irreducible characters**, with the Ocneanu
weights as coefficients, over a commutative ring. -/
theorem markovTrace_eq_sum_heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {z : R} (T : MarkovTraceFamily R q qi z) (m : ℕ) :
    T.tr m = ∑ lam : Nat.Partition (m + 1),
      ocneanuWeight q z (partitionShape lam) • heckeCharOf q qi hqi hq2 m lam := by
  rw [← wtraceWOf_eq_sum_heckeCharOf]
  exact LinearMap.ext fun x => eq_ocneanuWtraceOf_of_markov q qi hqi hq2 T m x

/-- **The coefficients are unique** when the block product is onto. -/
theorem markovTrace_existsUnique_heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {z : R} (T : MarkovTraceFamily R q qi z) (m : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (m + 1), lam ≠ lam' →
      ∃ k : ℕ, IsUnit (contentPowSumR q lam k - contentPowSumR q lam' k)) :
    ∃! y : Nat.Partition (m + 1) → R,
      T.tr m = ∑ lam, y lam • heckeCharOf q qi hqi hq2 m lam := by
  refine ⟨fun lam => ocneanuWeight q z (partitionShape lam),
    markovTrace_eq_sum_heckeCharOf q qi hqi hq2 T m, fun y hy => ?_⟩
  have hli := heckeCharOf_linearIndependent q qi hqi hq2 m hsep
  have h0 : ∑ lam, (y lam - ocneanuWeight q z (partitionShape lam))
      • heckeCharOf q qi hqi hq2 m lam = 0 := by
    have e := fun lam => sub_smul (y lam) (ocneanuWeight q z (partitionShape lam))
      (heckeCharOf q qi hqi hq2 m lam)
    simp only [e]
    rw [Finset.sum_sub_distrib, ← hy, ← markovTrace_eq_sum_heckeCharOf q qi hqi hq2 T m, sub_self]
  funext lam
  exact sub_eq_zero.mp (Fintype.linearIndependent_iff.mp hli _ h0 lam)

/-- **Schur-element decomposition over a commutative ring**: the symmetrising trace is
`τ = Σ_λ w_λ(q, 0) χ_λ`, with the Molien weight `w_λ(q, 0)` as coefficient. Over a field this is
`τ = Σ_λ χ_λ / c_λ` (`symTrace_eq_sum_schur_partition`), since `c_λ = w_λ(q, 0)⁻¹`. -/
theorem symTrace_eq_sum_heckeCharOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) :
    symTrace q qi m = ∑ lam : Nat.Partition (m + 1),
      ocneanuWeight q 0 (partitionShape lam) • heckeCharOf q qi hqi hq2 m lam := by
  rw [← MarkovTraceFamily.tr_eq_symTrace q qi (ocneanuMarkovTraceOf q qi hqi hq2 0) m]
  exact markovTrace_eq_sum_heckeCharOf q qi hqi hq2 _ m

end HeckeCharacterRing

end QOU.SchurWeyl
