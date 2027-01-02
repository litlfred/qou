import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.QuantumGLHighestWeight
import MathlibExt.SplitRestriction

set_option backward.isDefEq.respectTransparency false

/-!
# The character of a product of braids side by side

LaTeX label: `cor:lr-tensor-character-bridge`.

Cut `n` strands into consecutive blocks of `n₁, …, n_k` strands. Then
`H_{n₁}(q) ⊗ ⋯ ⊗ H_{n_k}(q)` maps to `H_n(q)`, the `i`-th factor acting on the `i`-th block
(`blockIncl`; the images commute, `commute_blockIncl`). For every `ν ⊢ n`

`χ^ν(β₁ ⊗ ⋯ ⊗ β_k) = ∑_{(λ₁, …, λ_k)} c^ν_{λ₁ ⋯ λ_k} ∏ᵢ χ^{λᵢ}(βᵢ)`,

where `c^ν_{λ₁ ⋯ λ_k}` is the multiplicity of `V_{λ₁} ⊗ ⋯ ⊗ V_{λ_k}` in the restriction of `V_ν`:
the dimension of the part of `V_ν` fixed by one diagonal matrix unit in each block
(`lrMult`). This is `hecke_char_parabolic`, over any field, for `q ≠ 0` not a root of unity. The
identity determines the multiplicities (`hecke_char_parabolic_unique`).

That `c^ν_{λμ}` counts Littlewood–Richardson tableaux is `prop:lr-coefficient-hecke`, proved in
`BraidKnotOctonion/HeckeLittlewoodRichardson.lean`.

-- Ref: [geckpfeiffer2000] Geck–Pfeiffer, Ch. 9 (parabolic restriction in type A)
-- Ref: [ram1991] Ram, Invent. Math. 106 (1991)
-/

namespace QOU.SchurWeyl.HeckeParabolic

open Finset Hecke QuantumGL Module.SplitRestriction Module.SplitIsotypic QOU.Mathlib SeminormalRep

/-! ### The block inclusions, over any commutative ring -/

section Ring

variable {R : Type*} [CommRing R] (q qi : R)

/-- `H` on the strands `o, …, o + m` inside `H` on `0, …, M`: `σ_j ↦ σ_{o + j}`. -/
def blockIncl {m M : ℕ} (o : ℕ) (h : o + m ≤ M) : Hecke R q qi m →ₐ[R] Hecke R q qi M :=
  Hecke.lift R q qi m (fun j => σ R q qi M ⟨o + j, by omega⟩)
    (fun j => σ_quadratic R q qi M _)
    (fun j hj => σ_braid R q qi M ⟨o + j, by omega⟩ (by simp only; omega))
    (fun i j hij => σ_commute R q qi M _ _ (by simp only; omega))

@[simp] theorem blockIncl_σ {m M : ℕ} (o : ℕ) (h : o + m ≤ M) (j : Fin m) :
    blockIncl q qi o h (σ R q qi m j) = σ R q qi M ⟨o + j, by omega⟩ :=
  Hecke.lift_σ R q qi m _ _ _ _ j

/-- What commutes with the generators commutes with the whole image. -/
theorem commute_of_σ {m : ℕ} {B : Type*} [Ring B] [Algebra R B] (φ : Hecke R q qi m →ₐ[R] B)
    (y : B) (h : ∀ i, Commute (φ (σ R q qi m i)) y) (a : Hecke R q qi m) : Commute (φ a) y := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (HeckeRel R q qi m) a
  induction f using FreeAlgebra.induction with
  | grade0 r =>
    have e : φ (RingQuot.mkAlgHom R (HeckeRel R q qi m) (algebraMap _ _ r)) = algebraMap R B r :=
      (congrArg φ (AlgHom.commutes _ r)).trans (φ.commutes r)
    rw [e]
    exact Algebra.commutes r y
  | grade1 i => exact h i
  | add x z hx hz => rw [map_add, map_add]; exact hx.add_left hz
  | mul x z hx hz => rw [map_mul, map_mul]; exact hx.mul_left hz

/-- Blocks with no strand in common commute. -/
theorem commute_blockIncl {m m' M : ℕ} {o o' : ℕ} (h : o + m ≤ M) (h' : o' + m' ≤ M)
    (hoo : o + m + 1 ≤ o') (a : Hecke R q qi m) (b : Hecke R q qi m') :
    Commute (blockIncl q qi o h a) (blockIncl q qi o' h' b) := by
  refine commute_of_σ q qi _ _ (fun i => (commute_of_σ q qi _ _ (fun j => ?_) b).symm) a
  rw [blockIncl_σ, blockIncl_σ]
  exact σ_commute R q qi M _ _ (by simp only; omega)

end Ring

/-! ### Characters -/

section Field

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)

/-- The character `χ^λ` of `H_{m+1}(q)`: the trace of the seminormal representation. -/
noncomputable def heckeChar (m : ℕ) (lam : Nat.Partition (m + 1)) : Hecke K q q⁻¹ m →ₗ[K] K where
  toFun x := (seminormalRep q hq hq2 m (partitionShape_card_succ lam) x).trace
  map_add' x y := by simp
  map_smul' c x := by simp

theorem heckeChar_mul_comm (m : ℕ) (lam : Nat.Partition (m + 1)) (x y : Hecke K q q⁻¹ m) :
    heckeChar q hq hq2 m lam (x * y) = heckeChar q hq hq2 m lam (y * x) := by
  show (seminormalRep q hq hq2 m _ (x * y)).trace = (seminormalRep q hq hq2 m _ (y * x)).trace
  rw [map_mul, map_mul]
  show ∑ k, ∑ l, _ * _ = ∑ k, ∑ l, _ * _
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => mul_comm _ _

/-- The matrix units of `H_{m+1}(q)`. -/
noncomputable def heckeUnits (m : ℕ) : UnitSystem K (Hecke K q q⁻¹ m) (Nat.Partition (m + 1))
    (fun lam => StandardYoungTableau (partitionShape lam)) where
  u := unitA (AnyChar.heckeWedderburnF q hq hq2 m)
  coord a lam := seminormalRep q hq hq2 m (partitionShape_card_succ lam) a
  mul_same := unitA_mul_unitA_same _
  mul_ne := unitA_mul_unitA_of_ne _
  expand a := by
    conv_lhs => rw [← mul_one a, ← sum_unitA_diag (AnyChar.heckeWedderburnF q hq hq2 m), mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun k _ => mul_unitA (AnyChar.heckeWedderburnF q hq hq2 m) a i k k

theorem heckeUnits_char (m : ℕ) (a : Hecke K q q⁻¹ m) (lam : Nat.Partition (m + 1)) :
    (heckeUnits q hq hq2 m).char a lam = heckeChar q hq hq2 m lam a := rfl

variable {k : ℕ} (m : Fin k → ℕ) (o : Fin k → ℕ) (M : ℕ) (hM : ∀ i, o i + m i ≤ M)

/-- `β₁ ⊗ ⋯ ⊗ β_k` in `H_{M+1}(q)`, with `βᵢ` on the strands `oᵢ, …, oᵢ + mᵢ`. -/
noncomputable def blockProd (a : ∀ i, Hecke K q q⁻¹ (m i)) : Hecke K q q⁻¹ M :=
  prodMap (fun i => blockIncl q q⁻¹ (o i) (hM i)) a

/-- One diagonal matrix unit in each factor. -/
noncomputable def blockUnit (lam : ∀ i, Nat.Partition (m i + 1)) : Hecke K q q⁻¹ M :=
  blockProd q m o M hM fun i =>
    (heckeUnits q hq hq2 (m i)).u (lam i) (baseTab (m i) (lam i)) (baseTab (m i) (lam i))

/-- The multiplicity of `V_{λ₁} ⊗ ⋯ ⊗ V_{λ_k}` in `V_ν`: the dimension of the image in `V_ν` of
one diagonal matrix unit of `λᵢ` in each factor. -/
noncomputable def lrMult (nu : Nat.Partition (M + 1)) (lam : ∀ i, Nat.Partition (m i + 1)) : ℕ :=
  Module.finrank K (LinearMap.range
    (seminormalRep q hq hq2 M (partitionShape_card_succ nu)
      (blockUnit q hq hq2 m o M hM lam)).mulVecLin)

variable (ho : ∀ i j, i < j → o i + m i + 1 ≤ o j)

include ho in
theorem commute_blocks (i j : Fin k) (hij : i ≠ j) (x : Hecke K q q⁻¹ (m i))
    (y : Hecke K q q⁻¹ (m j)) :
    Commute (blockIncl q q⁻¹ (o i) (hM i) x) (blockIncl q q⁻¹ (o j) (hM j) y) := by
  rcases lt_or_gt_of_ne hij with h | h
  · exact commute_blockIncl q q⁻¹ _ _ (ho i j h) x y
  · exact (commute_blockIncl q q⁻¹ _ _ (ho j i h) y x).symm

include ho in
/-- The multiplicity is the character of the product of matrix units, an idempotent. -/
theorem heckeChar_blockUnit (nu : Nat.Partition (M + 1)) (lam : ∀ i, Nat.Partition (m i + 1)) :
    heckeChar q hq hq2 M nu (blockUnit q hq hq2 m o M hM lam)
      = (lrMult q hq hq2 m o M hM nu lam : K) := by
  set e := blockUnit q hq hq2 m o M hM lam
  have he : e * e = e := isIdempotentElem_prod_commuting _ (commute_blocks q m o M hM ho) _
    fun i => (heckeUnits q hq hq2 (m i)).mul_same _ _ _ _
  set X := seminormalRep q hq hq2 M (partitionShape_card_succ nu) e
  have hX : X * X = X := by rw [← map_mul, he]
  have hp : LinearMap.IsProj (LinearMap.range X.mulVecLin) X.mulVecLin :=
    ⟨fun v => ⟨v, rfl⟩, fun v ⟨w, hw⟩ => by
      rw [← hw]
      show X.mulVec (X.mulVec w) = X.mulVec w
      simp [hX]⟩
  rw [lrMult, finrank_eq_trace_of_isProj hp]
  exact X.trace_toLin'_eq.symm

include ho in
/-- **`cor:lr-tensor-character-bridge`.** For braids `β₁, …, β_k` on blocks of strands with no
strand in common, `χ^ν(β₁ ⊗ ⋯ ⊗ β_k) = ∑_λ c^ν_λ ∏ᵢ χ^{λᵢ}(βᵢ)`. -/
theorem hecke_char_parabolic (nu : Nat.Partition (M + 1)) (a : ∀ i, Hecke K q q⁻¹ (m i)) :
    heckeChar q hq hq2 M nu (blockProd q m o M hM a)
      = ∑ lam : (∀ i, Nat.Partition (m i + 1)), (lrMult q hq hq2 m o M hM nu lam : K)
        * ∏ i, heckeChar q hq hq2 (m i) (lam i) (a i) := by
  have h := trace_prod_commuting (heckeChar q hq hq2 M nu) (heckeChar_mul_comm q hq hq2 M nu)
    (fun i => heckeUnits q hq hq2 (m i)) (fun i => blockIncl q q⁻¹ (o i) (hM i))
    (commute_blocks q m o M hM ho) (fun i lam => baseTab (m i) lam) a 1
    (fun i x => Commute.one_right _)
  simp only [one_mul] at h
  refine h.trans (sum_congr rfl fun lam _ => ?_)
  rw [mul_comm, ← heckeChar_blockUnit q hq hq2 m o M hM ho nu lam]
  rfl

/-- The character `χ^μ` of a diagonal matrix unit of block `λ` is `1` for `μ = λ`, else `0`. -/
theorem heckeChar_unit (m : ℕ) (lam mu : Nat.Partition (m + 1))
    (b : StandardYoungTableau (partitionShape lam)) :
    heckeChar q hq hq2 m mu ((heckeUnits q hq hq2 m).u lam b b) = if mu = lam then 1 else 0 := by
  show ((AnyChar.heckeWedderburnF q hq hq2 m)
    (unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam b b) mu).trace = _
  rw [W_unitA]
  split_ifs with h
  · subst h; rw [Pi.single_eq_same]; simp
  · rw [Pi.single_eq_of_ne h]; simp

include ho in
/-- The identity determines its coefficients. -/
theorem hecke_char_parabolic_unique (nu : Nat.Partition (M + 1))
    (c : (∀ i, Nat.Partition (m i + 1)) → K)
    (hc : ∀ a : ∀ i, Hecke K q q⁻¹ (m i), heckeChar q hq hq2 M nu (blockProd q m o M hM a)
      = ∑ lam : (∀ i, Nat.Partition (m i + 1)), c lam * ∏ i, heckeChar q hq hq2 (m i) (lam i) (a i))
    (lam : ∀ i, Nat.Partition (m i + 1)) : c lam = lrMult q hq hq2 m o M hM nu lam := by
  rw [← heckeChar_blockUnit q hq hq2 m o M hM ho nu lam, blockUnit, hc, sum_eq_single lam]
  · rw [prod_congr rfl fun i _ => heckeChar_unit q hq hq2 (m i) (lam i) (lam i) _]
    simp
  · intro mu _ hmu
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hmu
    rw [prod_eq_zero (mem_univ i), mul_zero]
    rw [heckeChar_unit, if_neg hi]
  · exact fun h => absurd (mem_univ lam) h

/-- The case of the statement: consecutive blocks filling all `n = ∑ nᵢ` strands. -/
theorem hecke_char_parabolic_consecutive (hn : M + 1 = ∑ i, (m i + 1))
    (nu : Nat.Partition (M + 1)) (a : ∀ i, Hecke K q q⁻¹ (m i)) :
    ∃ hM : ∀ i, (∑ j ∈ Iio i, (m j + 1)) + m i ≤ M,
      heckeChar q hq hq2 M nu (blockProd q m (fun i => ∑ j ∈ Iio i, (m j + 1)) M hM a)
        = ∑ lam : (∀ i, Nat.Partition (m i + 1)),
          (lrMult q hq hq2 m (fun i => ∑ j ∈ Iio i, (m j + 1)) M hM nu lam : K)
            * ∏ i, heckeChar q hq hq2 (m i) (lam i) (a i) := by
  have key : ∀ i, (∑ j ∈ Iio i, (m j + 1)) + (m i + 1) = ∑ j ∈ Iic i, (m j + 1) := fun i => by
    rw [← Iio_insert, sum_insert (by simp), add_comm]
  refine ⟨fun i => ?_, hecke_char_parabolic q hq hq2 m _ M _ (fun i j hij => ?_) nu a⟩
  · have h1 : ∑ j ∈ Iic i, (m j + 1) ≤ ∑ j, (m j + 1) := sum_le_sum_of_subset (subset_univ _)
    have := key i
    omega
  · have h1 : ∑ l ∈ Iic i, (m l + 1) ≤ ∑ l ∈ Iio j, (m l + 1) :=
      sum_le_sum_of_subset fun x hx => mem_Iio.mpr ((mem_Iic.mp hx).trans_lt hij)
    have := key i
    show (∑ j ∈ Iio i, (m j + 1)) + m i + 1 ≤ _
    omega

end Field

end QOU.SchurWeyl.HeckeParabolic
