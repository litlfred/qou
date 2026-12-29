import BraidKnotOctonion.MurphyBlockCount
import BraidKnotOctonion.MurphyCellularIdealBasis
import BraidKnotOctonion.MurphyBasisCanonical
import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.CentralIdempotentSignTwist

/-!
# The Murphy ideal above `λ` is the sum of the seminormal blocks above `λ`

Brick 3 of the Hecke-core plan on issue #20161 (beans `qou-sfms`, `qou-img9`).

Over a field of characteristic zero, at a parameter `q` that is not a root of unity,
`heckeProduct` identifies the Hecke algebra `C = Hecke K q q⁻¹ n` with the product of the
seminormal blocks `End(S(μ))`, one for each partition `μ ⊢ n + 1`. The Murphy ideal `H^{>λ}`,
spanned by the elements `X x_ν Y` with `ν >ₗ λ` and carried to `C` as `idealAboveC`, is the
sum of the blocks whose **transposed** shape is above `λ`:

    y ∈ H^{>λ}   ↔   y acts by zero on S(μ) for every μ with ¬ (μ' >ₗ λ)      (mem_idealAboveC_iff)

The transpose is the convention of the `σ`-presentation: there the Murphy symmetriser `x_ν`
has eigenvalue `−q⁻¹`, the same-column eigenvalue, so it lives on the blocks of shape `ν'`
and below.

**Proof.** One inclusion is `MurphyBlockCount.seminormalRepOf_eq_zero_of_mem_idealAbove`,
with lex order total (`partitionLexGt_trichotomy`) and the cancellation hypothesis supplied at
a parameter that is not a root of unity (`cancel_of_notRootOfUnity`). For the other, both
sides have the same dimension:

* `H^{>λ}` has the Murphy basis of shapes above `λ`: dimension `Σ_{ν >ₗ λ} (f^ν)²`;
* the elements vanishing on the blocks with `¬ (μ' >ₗ λ)` are the kernel of a surjection onto
  those blocks, so their dimension is `Σ_μ (f^μ)² − Σ_{¬(μ' >ₗ λ)} (f^μ)²`;
* transposition is a bijection of partitions with `f^{μ'} = f^μ` (`conjPart`, `tr_bijective`),
  so the two counts agree.
-/

namespace QOU.BraidKnot.MurphyBlockSum

open QOU.SchurWeyl
open QOU.Mathlib (partitionShape)
open QOU.BraidKnot.PartitionLex (partitionLexGt)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)
open QOU.BraidKnot.CentralIdempotentInvolution (conjPart partitionShape_conjPart tr tr_bijective)

/-! ### Lex order: decidable and total -/

theorem partitionLexGt_iff_bounded (μ ν : YoungDiagram) :
    partitionLexGt μ ν ↔
      ∃ r < μ.colLen 0, (∀ s < r, μ.rowLen s = ν.rowLen s) ∧ ν.rowLen r < μ.rowLen r := by
  constructor
  · rintro ⟨r, heq, hlt⟩
    refine ⟨r, ?_, heq, hlt⟩
    have hmem : (r, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.mpr (by omega)
    exact YoungDiagram.mem_iff_lt_colLen.mp hmem
  · rintro ⟨r, -, heq, hlt⟩
    exact ⟨r, heq, hlt⟩

instance decPartitionLexGt (μ ν : YoungDiagram) : Decidable (partitionLexGt μ ν) :=
  decidable_of_iff _ (partitionLexGt_iff_bounded μ ν).symm

/-- **Lex order is total.** -/
theorem partitionLexGt_trichotomy (μ ν : YoungDiagram) :
    μ = ν ∨ partitionLexGt μ ν ∨ partitionLexGt ν μ := by
  by_cases h : ∀ i, μ.rowLen i = ν.rowLen i
  · exact Or.inl (QOU.BraidKnot.PartitionLex.eq_of_rowLen_eq h)
  · push_neg at h
    have hr : μ.rowLen (Nat.find h) ≠ ν.rowLen (Nat.find h) := Nat.find_spec h
    have hmin : ∀ s < Nat.find h, μ.rowLen s = ν.rowLen s := fun s hs => by
      by_contra hc
      exact Nat.find_min h hs hc
    rcases lt_or_gt_of_ne hr with hlt | hgt
    · exact Or.inr (Or.inr ⟨Nat.find h, fun s hs => (hmin s hs).symm, hlt⟩)
    · exact Or.inr (Or.inl ⟨Nat.find h, hmin, hgt⟩)

/-! ### Transposition of partitions -/

theorem conjPart_conjPart {n : ℕ} (p : Nat.Partition (n + 1)) : conjPart n (conjPart n p) = p :=
  QOU.Mathlib.partitionShape_injective (by
    rw [partitionShape_conjPart, partitionShape_conjPart, YoungDiagram.transpose_transpose])

theorem card_syt_conjPart {n : ℕ} (p : Nat.Partition (n + 1)) :
    Nat.card (QOU.Mathlib.StandardYoungTableau (partitionShape (conjPart n p)))
      = Nat.card (QOU.Mathlib.StandardYoungTableau (partitionShape p)) :=
  (Nat.card_eq_of_bijective _ (tr_bijective n p)).symm

/-! ### The ideal, in the `σ`-presentation -/

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0) {n : ℕ}

/-! ### The cancellation hypothesis at a parameter that is not a root of unity -/

include hq0 in
/-- **`a(d) ≠ −q⁻¹` for `d ≠ −1`**, in the cancellation form `MurphyXSigmaEigen` consumes:
`a(d) = −q⁻¹` forces `q^{−2d−2} = 1`. -/
theorem cancel_of_notRootOfUnity (hq : GenericParameter.NotRootOfUnity q) :
    ∀ d : ℤ, d ≠ -1 → ∀ x : K, (Seminormal.seminormalParam q d - (-q⁻¹)) * x = 0 → x = 0 := by
  intro d hd x hx
  refine (mul_eq_zero.mp hx).resolve_left ?_
  rw [Seminormal.seminormalParam_eq_div, sub_neg_eq_add]
  by_cases hz : 1 - q ^ (-2 * d) = 0
  · rw [hz, div_zero, zero_add]
    exact inv_ne_zero hq0
  · intro h
    have h2 : ((q - q⁻¹) / (1 - q ^ (-2 * d)) + q⁻¹) * (1 - q ^ (-2 * d)) = 0 := by
      rw [h, zero_mul]
    rw [add_mul, div_mul_cancel₀ _ hz] at h2
    have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    have h3 : q ^ (-2 * d) = q ^ 2 := by
      linear_combination (-q) * h2 - q ^ (-2 * d) * hqq
    have h4 : q ^ (-2 * d - 2) = 1 := by
      rw [sub_eq_add_neg, zpow_add₀ hq0, h3, zpow_neg, zpow_ofNat,
        mul_inv_cancel₀ (pow_ne_zero 2 hq0)]
    exact GenericParameter.zpow_ne_one hq (by omega) h4

/-- **`H^{>λ}` in `C`**: the Murphy ideal above `λ` pulled back along `C ≃ H(q⁻²)`. -/
noncomputable def idealAboveC (lam : PartOf (n + 1)) : Submodule K (Hecke K q q⁻¹ n) :=
  (QOU.BraidKnot.MurphySpanning.idealAbove K (q⁻¹ ^ 2) lam).comap
    ((Sl3AltIwahori.toIwahoriSq K n (mul_inv_cancel₀ hq0)).toLinearEquiv : _ →ₗ[K] _)

/-- The predicate "the transposed shape of `p` is above `λ`": the blocks `H^{>λ}` lives on. -/
def Above (lam : PartOf (n + 1)) (p : Nat.Partition (n + 1)) : Prop :=
  partitionLexGt (partitionShape p).transpose lam.1

instance (lam : PartOf (n + 1)) : DecidablePred (Above (n := n) lam) := fun p =>
  decPartitionLexGt (partitionShape p).transpose lam.1

variable (hq : GenericParameter.NotRootOfUnity q)

/-- **`H^{>λ}` vanishes on the blocks whose transposed shape is not above `λ`.** -/
theorem heckeProduct_eq_zero_of_mem [DecidableEq K] (lam : PartOf (n + 1))
    {y : Hecke K q q⁻¹ n} (hy : y ∈ idealAboveC q hq0 lam)
    (p : Nat.Partition (n + 1)) (hp : ¬ Above lam p) :
    heckeProduct q hq0 hq n y p = 0 := by
  show heckeProductOf q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq) n y p = 0
  rw [heckeProductOf_apply]
  have hμ : (partitionShape p).transpose = lam.1 ∨
      partitionLexGt lam.1 (partitionShape p).transpose := by
    rcases partitionLexGt_trichotomy (partitionShape p).transpose lam.1 with h | h | h
    · exact Or.inl h
    · exact absurd h hp
    · exact Or.inr h
  have h0 := QOU.BraidKnot.MurphyBlockCount.seminormalRepOf_eq_zero_of_mem_idealAbove
    (mul_inv_cancel₀ hq0) (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq)
    (partitionShape_card_succ p) (cancel_of_notRootOfUnity q hq0 hq) lam hμ hy
  convert h0 using 2
  exact ((Sl3AltIwahori.toIwahoriSq K n (mul_inv_cancel₀ hq0)).symm_apply_apply y).symm

/-- The restriction of `heckeProduct` to the blocks whose transposed shape is not above `λ`. -/
noncomputable def lowProj [CharZero K] (lam : PartOf (n + 1)) :=
  LinearMap.pi (R := K) fun p : {p : Nat.Partition (n + 1) // ¬ Above lam p} =>
    (LinearMap.proj (R := K) p.1).comp (heckeProduct q hq0 hq n).toLinearMap

theorem mem_ker_lowProj [CharZero K] (lam : PartOf (n + 1)) (y : Hecke K q q⁻¹ n) :
    y ∈ LinearMap.ker (lowProj q hq0 hq lam) ↔
      ∀ p : Nat.Partition (n + 1), ¬ Above lam p → heckeProduct q hq0 hq n y p = 0 := by
  rw [LinearMap.mem_ker]
  constructor
  · intro h p hp
    exact congrFun h ⟨p, hp⟩
  · intro h
    funext p
    exact h p.1 p.2

theorem lowProj_surjective [CharZero K] (lam : PartOf (n + 1)) :
    Function.Surjective (lowProj q hq0 hq lam) := by
  intro g
  obtain ⟨y, hy⟩ := (heckeProduct_bijective q hq0 hq n).2
    (fun p => if h : Above lam p then 0 else g ⟨p, h⟩)
  refine ⟨y, ?_⟩
  funext p
  show heckeProduct q hq0 hq n y p.1 = g p
  rw [hy]
  exact dif_neg p.2

/-! ### The dimension count -/

/-- `f^p · f^p`, the dimension of the block of `p`. -/
noncomputable def blockDim (p : Nat.Partition (n + 1)) : ℕ :=
  Nat.card (QOU.Mathlib.StandardYoungTableau (partitionShape p)) *
    Nat.card (QOU.Mathlib.StandardYoungTableau (partitionShape p))

theorem blockDim_conjPart (p : Nat.Partition (n + 1)) : blockDim (conjPart n p) = blockDim p := by
  rw [blockDim, blockDim, card_syt_conjPart]

/-- Transposition matches the blocks not above `λ` with the shapes not above `λ`. -/
theorem sum_not_above (lam : PartOf (n + 1)) :
    ∑ p : {p : Nat.Partition (n + 1) // ¬ Above lam p}, blockDim p.1
      = ∑ p : {p : Nat.Partition (n + 1) // ¬ partitionLexGt (partitionShape p) lam.1},
          blockDim p.1 := by
  refine Fintype.sum_equiv
    { toFun := fun x => ⟨conjPart n x.1, by rw [partitionShape_conjPart]; exact x.2⟩
      invFun := fun y => ⟨conjPart n y.1, by
        show ¬ partitionLexGt (partitionShape (conjPart n y.1)).transpose lam.1
        rw [partitionShape_conjPart, YoungDiagram.transpose_transpose]; exact y.2⟩
      left_inv := fun x => Subtype.ext (conjPart_conjPart x.1)
      right_inv := fun y => Subtype.ext (conjPart_conjPart y.1) } _ _ ?_
  intro x
  exact (blockDim_conjPart x.1).symm

include hq0 in
theorem finrank_hecke (n : ℕ) :
    Module.finrank K (Hecke K q q⁻¹ n) = ∑ p : Nat.Partition (n + 1), blockDim p := by
  rw [Module.finrank_eq_nat_card_basis
    (QOU.BraidKnot.MurphyBasisCanonical.murphyBasis K (mul_inv_cancel₀ hq0))]
  unfold MurphyIndex
  rw [Nat.card_sigma]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Nat.card_prod, blockDim]

theorem finrank_idealAboveC (lam : PartOf (n + 1)) :
    Module.finrank K (idealAboveC q hq0 lam)
      = ∑ p : {p : Nat.Partition (n + 1) // partitionLexGt (partitionShape p) lam.1},
          blockDim p.1 := by
  letI := QOU.BraidKnot.MurphyBasisCanonical.invertibleSq K (mul_inv_cancel₀ hq0)
  rw [idealAboveC, Submodule.comap_equiv_eq_map_symm, LinearEquiv.finrank_map_eq,
    QOU.BraidKnot.MurphyIdealBasis.finrank_idealAbove]
  refine (Nat.card_congr (Equiv.subtypeSigmaEquiv
    (fun p : Nat.Partition (n + 1) => QOU.Mathlib.StandardYoungTableau (partitionShape p) ×
      QOU.Mathlib.StandardYoungTableau (partitionShape p))
    (fun p => partitionLexGt (partitionShape p) lam.1))).trans ?_
  rw [Nat.card_sigma]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Nat.card_prod, blockDim]

theorem finrank_codomain_lowProj [CharZero K] (lam : PartOf (n + 1)) :
    Module.finrank K (LinearMap.range (lowProj q hq0 hq lam))
      = ∑ p : {p : Nat.Partition (n + 1) // ¬ Above lam p}, blockDim p.1 := by
  rw [LinearMap.range_eq_top.mpr (lowProj_surjective q hq0 hq lam), finrank_top,
    Module.finrank_pi_fintype]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Module.finrank_matrix, Module.finrank_self, mul_one, blockDim,
    Nat.card_eq_fintype_card]

/-- **The Murphy ideal above `λ` is the sum of the seminormal blocks above `λ`.** An element of
`C` lies in `H^{>λ}` exactly when it acts by zero on every seminormal module `S(μ)` whose
transposed shape `μ'` is not lex-above `λ`. -/
theorem mem_idealAboveC_iff [CharZero K] [DecidableEq K] (lam : PartOf (n + 1))
    (y : Hecke K q q⁻¹ n) :
    y ∈ idealAboveC q hq0 lam ↔
      ∀ p : Nat.Partition (n + 1), ¬ Above lam p → heckeProduct q hq0 hq n y p = 0 := by
  haveI : FiniteDimensional K (Hecke K q q⁻¹ n) := Module.Finite.of_basis
    (QOU.BraidKnot.MurphyBasisCanonical.murphyBasis K (n := n) (mul_inv_cancel₀ hq0))
  have hle : idealAboveC q hq0 lam ≤ LinearMap.ker (lowProj q hq0 hq lam) := fun z hz =>
    (mem_ker_lowProj q hq0 hq lam z).mpr (heckeProduct_eq_zero_of_mem q hq0 hq lam hz)
  have hrank := LinearMap.finrank_range_add_finrank_ker (lowProj q hq0 hq lam)
  rw [finrank_codomain_lowProj, finrank_hecke q hq0 n, sum_not_above,
    ← Fintype.sum_subtype_add_sum_subtype
      (fun p : Nat.Partition (n + 1) => partitionLexGt (partitionShape p) lam.1)] at hrank
  have heq : idealAboveC q hq0 lam = LinearMap.ker (lowProj q hq0 hq lam) :=
    Submodule.eq_of_le_of_finrank_eq hle (by rw [finrank_idealAboveC]; omega)
  rw [heq, mem_ker_lowProj]

end QOU.BraidKnot.MurphyBlockSum
