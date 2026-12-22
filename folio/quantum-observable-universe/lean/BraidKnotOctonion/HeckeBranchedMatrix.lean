import BraidKnotOctonion.HeckeBranchedBasis

/-!
# The branching rule in matrix form: Halverson–Ram, Theorem 2.4, for every split

`HeckeBranchedBasis.branchedEquiv` is the restriction of the seminormal module `V_ν` of
`H_{M+1}(q)`, `M + 1 = (m + 1) + (m' + 1)`, to `H_{m+1}(q) ⊗ H_{m'+1}(q)`:
`V_ν ≅ Π_{μ, μ'} V_μ ⊗ V_{μ'} ⊗ M_{μμ'}`, with `dim M_{μμ'} = c^ν_{μμ'}`.

This file chooses a basis of each multiplicity space `M_{μμ'}` and reads that isomorphism in
coordinates. The coordinates are indexed by `Σ p, SYT μ_p × SYT μ'_p`, where `p` runs over the
triples `(μ, μ', k)` with `k < c^ν_{μμ'}`. In them

* a braid `x` on the left block acts by the block-diagonal matrix with blocks `ρ_μ(x) ⊗ 1`
  (`toMatrix_left`), and
* a braid `y` on the right block by the block-diagonal matrix with blocks `1 ⊗ ρ_{μ'}(y)`
  (`toMatrix_right`).

This is the branching rule of Halverson and Ram (Theorem 2.4) for a second factor with any
number of strands, in the form the trace decomposition
`prop:hecke-branching-trace-decomposition` takes as its hypotheses.

Over any field, `q ≠ 0` not a root of unity.

-- Ref: [halverson_ram_1998] Halverson–Ram, Theorem 2.4
-/

namespace QOU.SchurWeyl.HeckeBranched

open Finset Hecke QOU.Mathlib Module.CommutingUnits Matrix
open scoped Kronecker
open QOU.SchurWeyl.QuantumGL (baseTab)
open QOU.SchurWeyl.SeminormalRep (seminormalRep)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
variable (m m' : ℕ) (nu : Nat.Partition (m + 1 + m' + 1))

/-- The multiplicity space of `V_μ ⊠ V_{μ'}` in `V_ν`. -/
noncomputable abbrev Mult (μ : Nat.Partition (m + 1)) (μ' : Nat.Partition (m' + 1)) : Submodule K
    (StandardYoungTableau (partitionShape nu) → K) :=
  M (units q hq hq2 (leftRep q hq hq2 m m' nu)) (units q hq hq2 (rightRep q hq hq2 m m' nu))
    (fun μ => baseTab m μ) (fun μ' => baseTab m' μ') μ μ'

/-- The blocks: a pair `(μ, μ')` and an index `k < dim M_{μμ'}`. -/
abbrev Block := Σ pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1),
  Fin (Module.finrank K (Mult q hq hq2 m m' nu pp.1 pp.2))

/-- The left tableaux of a block. -/
abbrev TL (p : Block q hq hq2 m m' nu) := StandardYoungTableau (partitionShape p.1.1)
/-- The right tableaux of a block. -/
abbrev TR (p : Block q hq hq2 m m' nu) := StandardYoungTableau (partitionShape p.1.2)

/-- A basis of each multiplicity space. -/
noncomputable def multBasis (μ : Nat.Partition (m + 1)) (μ' : Nat.Partition (m' + 1)) :
    Module.Basis (Fin (Module.finrank K (Mult q hq hq2 m m' nu μ μ'))) K (Mult q hq hq2 m m' nu μ μ') :=
  Module.finBasisOfFinrankEq K _ rfl

/-- Coordinates on the multiplicity spaces. -/
noncomputable def coordEquiv :
    ((Σ p : Block q hq hq2 m m' nu, TL q hq hq2 m m' nu p × TR q hq hq2 m m' nu p) → K)
      ≃ₗ[K] (Π μ μ', StandardYoungTableau (partitionShape μ) →
        StandardYoungTableau (partitionShape μ') → Mult q hq hq2 m m' nu μ μ') where
  toFun f μ μ' s t := (multBasis q hq hq2 m m' nu μ μ').equivFun.symm
    fun k => f ⟨⟨(μ, μ'), k⟩, (s, t)⟩
  invFun g x := (multBasis q hq hq2 m m' nu x.1.1.1 x.1.1.2).equivFun
    (g x.1.1.1 x.1.1.2 x.2.1 x.2.2) x.1.2
  map_add' f g := by
    funext μ μ' s t
    simp only [Pi.add_apply]
    rw [← map_add]; rfl
  map_smul' r f := by
    funext μ μ' s t
    simp only [Pi.smul_apply, RingHom.id_apply]
    rw [← map_smul]; rfl
  left_inv f := by
    funext ⟨⟨⟨μ, μ'⟩, k⟩, ⟨s, t⟩⟩
    simp only [LinearEquiv.apply_symm_apply]
  right_inv g := by
    funext μ μ' s t
    simp only
    exact (multBasis q hq hq2 m m' nu μ μ').equivFun.symm_apply_apply _

/-- **The branched coordinates** on `V_ν`. -/
noncomputable def branchedCoord :
    ((Σ p : Block q hq hq2 m m' nu, TL q hq hq2 m m' nu p × TR q hq hq2 m m' nu p) → K)
      ≃ₗ[K] (StandardYoungTableau (partitionShape nu) → K) :=
  (coordEquiv q hq hq2 m m' nu).trans
    (branchedEquiv q hq hq2 m m' nu (fun μ => baseTab m μ) (fun μ' => baseTab m' μ'))

theorem coordEquiv_apply (f) (μ μ' s t) :
    coordEquiv q hq hq2 m m' nu f μ μ' s t = (multBasis q hq hq2 m m' nu μ μ').equivFun.symm
      fun k => f ⟨⟨(μ, μ'), k⟩, (s, t)⟩ := rfl

/-- The entries of a block-diagonal Kronecker matrix applied to a vector. -/
theorem blockDiagonal'_kron_mulVec {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A B : ι → Type*} [∀ p, Fintype (A p)] [∀ p, DecidableEq (A p)]
    [∀ p, Fintype (B p)] [∀ p, DecidableEq (B p)]
    (X : ∀ p, Matrix (A p) (A p) K) (Y : ∀ p, Matrix (B p) (B p) K)
    (f : (Σ p, A p × B p) → K) (p : ι) (s : A p) (t : B p) :
    (blockDiagonal' (fun p => X p ⊗ₖ Y p) *ᵥ f) ⟨p, (s, t)⟩
      = ∑ s', ∑ t', X p s s' * Y p t t' * f ⟨p, (s', t')⟩ := by
  simp only [mulVec, dotProduct, Fintype.sum_sigma]
  rw [Finset.sum_eq_single p]
  · rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun s' _ => Finset.sum_congr rfl fun t' _ => ?_
    rw [blockDiagonal'_apply_eq, kroneckerMap_apply]
  · intro p' _ hp'
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [blockDiagonal'_apply_ne _ _ _ (Ne.symm hp'), zero_mul]
  · intro h; exact absurd (Finset.mem_univ p) h

/-- **The left block, in branched coordinates, is block diagonal with blocks `ρ_μ(x) ⊗ 1`.** -/
theorem toMatrix_left (x : Hecke K q q⁻¹ m) :
    LinearMap.toMatrix' ((branchedCoord q hq hq2 m m' nu).symm.toLinearMap
        ∘ₗ leftRep q hq hq2 m m' nu x ∘ₗ (branchedCoord q hq hq2 m m' nu).toLinearMap)
      = blockDiagonal' fun p : Block q hq hq2 m m' nu =>
          seminormalRep q hq hq2 m (partitionShape_card_succ p.1.1) x
            ⊗ₖ (1 : Matrix (TR q hq hq2 m m' nu p) (TR q hq hq2 m m' nu p) K) := by
  rw [← Matrix.toLin'_symm, LinearEquiv.symm_apply_eq]
  refine LinearMap.ext fun f => ?_
  rw [Matrix.toLin'_apply]
  simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
  rw [LinearEquiv.symm_apply_eq, branchedCoord, LinearEquiv.trans_apply,
    LinearEquiv.trans_apply, branchedEquiv_left]
  congr 1
  funext μ μ' s t
  simp_rw [coordEquiv_apply]
  simp only [← map_smul, ← map_sum]
  congr 1
  funext k
  rw [blockDiagonal'_kron_mulVec]
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun s' _ => ?_
  rw [Finset.sum_eq_single t]
  · simp
  · intro t' _ ht'; simp [one_apply_ne (Ne.symm ht')]
  · intro h; exact absurd (Finset.mem_univ t) h

/-- **The right block, in branched coordinates, is block diagonal with blocks
`1 ⊗ ρ_{μ'}(y)`.** -/
theorem toMatrix_right (y : Hecke K q q⁻¹ m') :
    LinearMap.toMatrix' ((branchedCoord q hq hq2 m m' nu).symm.toLinearMap
        ∘ₗ rightRep q hq hq2 m m' nu y ∘ₗ (branchedCoord q hq hq2 m m' nu).toLinearMap)
      = blockDiagonal' fun p : Block q hq hq2 m m' nu =>
          (1 : Matrix (TL q hq hq2 m m' nu p) (TL q hq hq2 m m' nu p) K)
            ⊗ₖ seminormalRep q hq hq2 m' (partitionShape_card_succ p.1.2) y := by
  rw [← Matrix.toLin'_symm, LinearEquiv.symm_apply_eq]
  refine LinearMap.ext fun f => ?_
  rw [Matrix.toLin'_apply]
  simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
  rw [LinearEquiv.symm_apply_eq, branchedCoord, LinearEquiv.trans_apply,
    LinearEquiv.trans_apply, branchedEquiv_right]
  congr 1
  funext μ μ' s t
  simp_rw [coordEquiv_apply]
  simp only [← map_smul, ← map_sum]
  congr 1
  funext k
  rw [blockDiagonal'_kron_mulVec]
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  rw [Finset.sum_eq_single s]
  · simp
  · intro s' _ hs'; simp [one_apply_ne (Ne.symm hs')]
  · intro h; exact absurd (Finset.mem_univ s) h

end QOU.SchurWeyl.HeckeBranched
