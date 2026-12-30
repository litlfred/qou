import Leitner2005.Thesis.DistFiltration
import Leitner2005.Thesis.DistPresentation
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.Data.Finite.Sum
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Homomorphisms of formal group laws and maps of distribution algebras

For formal group laws `G` on the coordinates `ι` and `G'` on `κ`, over a commutative ring, a
homomorphism `G → G'` is a tuple `φ = (φ_j)_{j ∈ κ}` of power series in the variables `ι`,
without constant terms, with `φ(G(X, Y)) = G'(φ(X), φ(Y))` (`IsFormalHom`, thesis 4.1.1.3).
The transpose of `f ↦ f(φ)` is a linear map `φ_* : Dist(G) → Dist(G')` (`push`), with
`(φ_* δ_I)_K` the coefficient of `X^I` in `φ^K`.

* `pushAlgHom`: if `φ` is a homomorphism, `φ_*` is a homomorphism of algebras.
* `comul`: the comultiplication `δ_I ↦ ∑_{A + B = I} δ_A ⊗ δ_B`, a homomorphism of algebras
  `Dist(G) → Dist(G) ⊗ Dist(G)`; `counit`: `δ_I ↦ [I = 0]`.
* `comul_push`, `counit_push`: `φ_*` respects both, for any `φ` without constant terms.
* `exists_isFormalHom`: conversely (Cartier duality for maps, thesis Prop. 4.2.7), an algebra
  homomorphism `Dist(G) → Dist(G')` that respects both is `φ_*` for a homomorphism `φ`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, 4.1.1.3, Prop. 4.2.7.
-/

namespace Leitner2005.Thesis.DistHom

open MvPowerSeries FormalGroups Leitner2005.Thesis.DistFiltration Leitner2005.DistPresentation
open scoped TensorProduct

noncomputable section

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] {ι κ : Type*} [Finite ι] [Finite κ]

/-! ### Homomorphisms and their transposes -/

/-- The tuple `(φ(X), φ(Y))` in two blocks of variables. -/
def dbl (φ : κ → MvPowerSeries ι R) (x : Fin 2 × κ) : MvPowerSeries (Fin 2 × ι) R :=
  embed (blk x.1) (φ x.2)

/-- `φ` is a homomorphism of formal group laws `G → G'`. -/
structure IsFormalHom (G : FormalGroupLaw R ι) (G' : FormalGroupLaw R κ)
    (φ : κ → MvPowerSeries ι R) : Prop where
  noConst : NoConst φ
  comp_law : ∀ j, subst G.F (φ j) = subst (dbl φ) (G'.F j)

omit [Finite κ] in
lemma constantCoeff_embed {τ : Type*} (e : ι → τ) (P : MvPowerSeries ι R) :
    constantCoeff (embed e P) = constantCoeff P := by
  classical
  rw [← coeff_zero_eq_constantCoeff_apply, ← coeff_zero_eq_constantCoeff_apply, coeff_embed,
    finsum_eq_single _ 0]
  · simp
  · intro c hc
    rw [coeff_monomial, if_neg, smul_zero]
    intro h
    refine hc (Finsupp.ext fun i => ?_)
    have h1 := congrArg Finsupp.degree h
    have h2 : (Finsupp.mapDomain e c).degree = c.degree := by
      change (Finsupp.mapDomain e c).sum (fun _ n => n) = c.sum (fun _ n => n)
      exact Finsupp.sum_mapDomain_index (fun _ => rfl) (fun _ _ _ => rfl)
    rw [h2, map_zero, eq_comm, Finsupp.degree_eq_zero_iff] at h1
    rw [h1]

lemma hasSubst_dbl {φ : κ → MvPowerSeries ι R} (h : NoConst φ) : HasSubst (dbl φ) :=
  hasSubst_of_constantCoeff_zero fun x => by rw [dbl, constantCoeff_embed]; exact h _

/-- `φ_* : Dist(G) → Dist(G')`, the transpose of `f ↦ f(φ)`. -/
def push (φ : κ → MvPowerSeries ι R) (h : NoConst φ) : Dist R ι →ₗ[R] Dist R κ where
  toFun := pullback (hasSubst_of_constantCoeff_zero h)
  map_add' := pullback_add _
  map_smul' := DistConvAlg.pullback_smul _

lemma pair_push {φ : κ → MvPowerSeries ι R} (h : NoConst φ) (μ : Dist R ι)
    (f : MvPowerSeries κ R) : pair (push φ h μ) f = pair μ (subst φ f) :=
  pair_pullback _ μ f

/-- `(φ_* δ_I)_K` is the coefficient of `X^I` in `φ^K`. -/
lemma push_single_apply {φ : κ → MvPowerSeries ι R} (h : NoConst φ) (I : ι →₀ ℕ) (K : κ →₀ ℕ) :
    push φ h (Finsupp.single I 1) K = coeff I (K.prod fun j n => φ j ^ n) := by
  change pullback _ _ K = _
  rw [pullback_single, one_smul, pullDelta_apply]

/-- `⟨φ_* μ ⊠ φ_* ν, g⟩ = ⟨μ ⊠ ν, g(φ(X), φ(Y))⟩`. -/
lemma pair_tensor2_push {φ : κ → MvPowerSeries ι R} (h : NoConst φ) (μ ν : Dist R ι)
    (g : MvPowerSeries (Fin 2 × κ) R) :
    pair (tensor2 (push φ h μ) (push φ h ν)) g = pair (tensor2 μ ν) (subst (dbl φ) g) := by
  let b : Fin 2 × κ → MvPowerSeries (ι ⊕ κ) R := fun x =>
    if x.1 = 0 then embed Sum.inl (φ x.2) else X (Sum.inr x.2)
  have hb : HasSubst b := hasSubst_of_constantCoeff_zero fun x => by
    by_cases hx : x.1 = 0
    · simp only [b, if_pos hx]; rw [constantCoeff_embed]; exact h _
    · simp only [b, if_neg hx, constantCoeff_X]
  let b' : ι ⊕ κ → MvPowerSeries (Fin 2 × ι) R := Sum.elim (fun i => X (blk 0 i))
    fun j => embed (blk 1) (φ j)
  have hb' : HasSubst b' := hasSubst_of_constantCoeff_zero fun x => by
    rcases x with x | x
    · exact constantCoeff_X _
    · exact (constantCoeff_embed _ _).trans (h _)
  have h1 : pair (tensor2 (push φ h μ) (push φ h ν)) g =
      pair (tensor Sum.inl Sum.inr μ (push φ h ν)) (subst b g) :=
    pair_tensor_pullback (hasSubst_of_constantCoeff_zero h) hb (fun s => by simp [b, blk])
      (fun k => by simp [b, blk]) (blk_injective 0) (blk_injective 1) (blk_disjoint (by decide))
      (fun t => (cover2 t).symm) Sum.inl_injective Sum.inr_injective (fun _ _ => Sum.inl_ne_inr)
      μ (push φ h ν) g
  have h2 : pair (tensor Sum.inr Sum.inl (push φ h ν) μ) (subst b g) =
      pair (tensor (blk 1) (blk 0) ν μ) (subst b' (subst b g)) :=
    pair_tensor_pullback (hasSubst_of_constantCoeff_zero h) hb' (fun s => rfl)
      (fun k => rfl) Sum.inr_injective Sum.inl_injective (fun _ _ => Sum.inr_ne_inl)
      (fun t => by rcases t with t | t <;> simp) (blk_injective 1) (blk_injective 0)
      (blk_disjoint (by decide)) ν μ (subst b g)
  rw [h1, tensor_comm, h2, tensor_comm, subst_comp_subst_apply hb hb']
  congr 2
  funext x
  obtain ⟨k, j⟩ := x
  fin_cases k
  · change subst b' (embed Sum.inl (φ j)) = embed (blk 0) (φ j)
    rw [embed, subst_comp_subst_apply (hasSubst_X_comp _) hb', embed]
    congr 1
    funext i
    rw [subst_X hb']; rfl
  · change subst b' (X (Sum.inr j)) = embed (blk 1) (φ j)
    rw [subst_X hb']; rfl

/-- If `φ` is a homomorphism `G → G'`, then `φ_*(μ * ν) = φ_* μ * φ_* ν`. -/
theorem push_conv {G : FormalGroupLaw R ι} {G' : FormalGroupLaw R κ}
    {φ : κ → MvPowerSeries ι R} (h : IsFormalHom G G' φ) (μ ν : Dist R ι) :
    push φ h.noConst (conv G μ ν) = conv G' (push φ h.noConst μ) (push φ h.noConst ν) := by
  refine ext_pair fun f => ?_
  rw [pair_push, pair_conv, pair_conv, pair_tensor2_push,
    subst_comp_subst_apply (hasSubst_of_constantCoeff_zero h.noConst) G.hasSubst_F,
    subst_comp_subst_apply G'.hasSubst_F (hasSubst_dbl h.noConst)]
  congr 2
  funext j
  exact h.comp_law j

lemma push_one {φ : κ → MvPowerSeries ι R} (h : NoConst φ) :
    push φ h (one : Dist R ι) = (one : Dist R κ) := by
  classical
  ext K
  rw [one, push_single_apply, one, Finsupp.single_apply]
  split_ifs with hK
  · subst hK; simp
  · obtain ⟨s, hs⟩ := Finsupp.ne_iff.mp (Ne.symm hK)
    rw [coeff_zero_eq_constantCoeff_apply, Finsupp.prod, map_prod,
      Finset.prod_eq_zero (Finsupp.mem_support_iff.mpr hs)]
    rw [map_pow, h s, zero_pow hs]

/-- `φ_*` as a homomorphism of algebras `Dist(G) → Dist(G')`. -/
def pushAlgHom {G : FormalGroupLaw R ι} {G' : FormalGroupLaw R κ}
    {φ : κ → MvPowerSeries ι R} (h : IsFormalHom G G' φ) : DistConvAlg G →ₐ[R] DistConvAlg G' :=
  AlgHom.ofLinearMap (push φ h.noConst : Dist R ι →ₗ[R] Dist R κ) (push_one h.noConst)
    (push_conv h)

/-- A distribution, as an element of the convolution algebra. -/
def toAlg (G : FormalGroupLaw R ι) (μ : Dist R ι) : DistConvAlg G := μ

lemma toAlg_conv (G : FormalGroupLaw R ι) (μ ν : Dist R ι) :
    toAlg G (conv G μ ν) = toAlg G μ * toAlg G ν := rfl

/-! ### The bialgebra structure of `Dist(G)` -/

section Bialgebra

open scoped Classical in
variable (R ι) in
/-- The comultiplication `δ_I ↦ ∑_{A + B = I} δ_A ⊗ δ_B`, dual to the product of series. -/
def comulLin : Dist R ι →ₗ[R] Dist R ι ⊗[R] Dist R ι :=
  Finsupp.linearCombination R fun I =>
    ∑ x ∈ Finset.antidiagonal I, Finsupp.single x.1 (1 : R) ⊗ₜ[R] Finsupp.single x.2 (1 : R)

open scoped Classical in
lemma comulLin_single (I : ι →₀ ℕ) : comulLin R ι (Finsupp.single I 1) =
    ∑ x ∈ Finset.antidiagonal I, Finsupp.single x.1 (1 : R) ⊗ₜ[R] Finsupp.single x.2 (1 : R) := by
  rw [comulLin, Finsupp.linearCombination_single, one_smul]

variable (R ι) in
/-- The coefficients of an element of `Dist ⊗ Dist`. -/
def coeff2 : Dist R ι ⊗[R] Dist R ι ≃ₗ[R] ((ι →₀ ℕ) × (ι →₀ ℕ) →₀ R) :=
  finsuppTensorFinsupp' R _ _

lemma coeff2_tmul (μ ν : Dist R ι) (A B : ι →₀ ℕ) : coeff2 R ι (μ ⊗ₜ ν) (A, B) = μ A * ν B :=
  finsuppTensorFinsupp'_apply_apply _ _ _ μ ν A B

lemma ext_coeff2 {x y : Dist R ι ⊗[R] Dist R ι}
    (h : ∀ A B, coeff2 R ι x (A, B) = coeff2 R ι y (A, B)) : x = y :=
  (coeff2 R ι).injective (Finsupp.ext fun ⟨A, B⟩ => h A B)

/-- The coefficient of `δ_A ⊗ δ_B` in `Δ μ` is `μ_{A + B}`. -/
lemma coeff2_comulLin (μ : Dist R ι) (A B : ι →₀ ℕ) :
    coeff2 R ι (comulLin R ι μ) (A, B) = μ (A + B) := by
  classical
  induction μ using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero]; rfl
  | add μ ν h h' => rw [map_add, map_add, Finsupp.add_apply, h, h', Finsupp.add_apply]
  | single I c =>
    have hc : (Finsupp.single I c : Dist R ι) = c • Finsupp.single I 1 := by
      rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hc, map_smul, map_smul, Finsupp.smul_apply, Finsupp.smul_apply, comulLin_single, map_sum,
      Finsupp.finset_sum_apply]
    congr 1
    simp only [coeff2_tmul, Finsupp.single_apply]
    by_cases h : I = A + B
    · subst h
      rw [Finset.sum_eq_single (A, B)]
      · simp
      · rintro ⟨a, b⟩ - hab
        by_cases ha : a = A
        · rw [if_neg (c := b = B) (fun hb => hab (by rw [ha, hb])), mul_zero]
        · rw [if_neg ha, zero_mul]
      · intro hn; exact (hn (Finset.mem_antidiagonal.mpr rfl)).elim
    · rw [if_neg h]
      refine Finset.sum_eq_zero fun x hx => ?_
      by_cases ha : x.1 = A
      · rw [if_neg (c := x.2 = B) (fun hb => h (by
          rw [← Finset.mem_antidiagonal.mp hx, ha, hb])), mul_zero]
      · rw [if_neg ha, zero_mul]

lemma pairIdx_inj {a a' b b' : ι →₀ ℕ} (h : pairIdx a b = pairIdx a' b') : a = a' ∧ b = b' :=
  mapDomain_add_inj (blk_injective 0) (blk_injective 1) (blk_disjoint (by decide)) h

/-- `F^{A + B} = F^A F^B`, in coefficients. -/
lemma conv_single_single_add (G : FormalGroupLaw R ι) (d e A B : ι →₀ ℕ) [DecidableEq ι] :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) (A + B) =
      ∑ x ∈ Finset.antidiagonal d, ∑ y ∈ Finset.antidiagonal e,
        conv G (Finsupp.single x.1 1) (Finsupp.single y.1 1) A *
          conv G (Finsupp.single x.2 1) (Finsupp.single y.2 1) B := by
  simp only [conv_single_single_apply]
  rw [powF, Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _), coeff_mul,
    ← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun z _ => (pairIdx z.1.1 z.2.1, pairIdx z.1.2 z.2.2)) ?_ ?_ ?_ ?_
  · rintro ⟨⟨a, b⟩, ⟨a', b'⟩⟩ hz
    simp only [Finset.mem_product, Finset.mem_antidiagonal] at hz ⊢
    rw [← hz.1, ← hz.2, pairIdx, pairIdx, pairIdx, Finsupp.mapDomain_add, Finsupp.mapDomain_add]
    abel
  · intro z _ w _ h
    obtain ⟨h1, h2⟩ := Prod.mk.inj h
    have h3 := pairIdx_inj h1
    have h4 := pairIdx_inj h2
    exact Prod.ext (Prod.ext h3.1 h4.1) (Prod.ext h3.2 h4.2)
  · rintro ⟨u, v⟩ huv
    rw [Finset.mem_antidiagonal] at huv
    obtain ⟨a, a', rfl⟩ := exists_decomp (i₁ := blk (m := 2) (ι := ι) 0) (i₂ := blk 1)
      (fun t => (cover2 t).symm) u
    obtain ⟨b, b', rfl⟩ := exists_decomp (i₁ := blk (m := 2) (ι := ι) 0) (i₂ := blk 1)
      (fun t => (cover2 t).symm) v
    have h : pairIdx (a + b) (a' + b') = pairIdx d e := by
      rw [← huv, pairIdx, Finsupp.mapDomain_add, Finsupp.mapDomain_add]
      exact add_add_add_comm _ _ _ _
    obtain ⟨rfl, rfl⟩ := pairIdx_inj h
    exact ⟨((a, b), (a', b')), by simp, rfl⟩
  · intro z _; rfl

/-- Two bilinear maps on `Dist` that agree on the `δ_I` are equal. -/
lemma ext_bilin {M : Type*} [AddCommGroup M] [Module R M] {f g : Dist R ι →ₗ[R] Dist R ι →ₗ[R] M}
    (h : ∀ d e, f (Finsupp.single d 1) (Finsupp.single e 1) =
      g (Finsupp.single d 1) (Finsupp.single e 1)) : f = g :=
  Finsupp.lhom_ext' fun d => LinearMap.ext_ring <| Finsupp.lhom_ext' fun e =>
    LinearMap.ext_ring (h d e)

/-- **`Dist(G)` is a bialgebra**: the comultiplication is a homomorphism of algebras. -/
def comul (G : FormalGroupLaw R ι) : DistConvAlg G →ₐ[R] DistConvAlg G ⊗[R] DistConvAlg G :=
  AlgHom.ofLinearMap (comulLin R ι : DistConvAlg G →ₗ[R] DistConvAlg G ⊗[R] DistConvAlg G)
    (by
      classical
      change comulLin R ι (Finsupp.single 0 1) = _
      rw [comulLin_single, Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton]
      rfl)
    (by
      classical
      let m1 : DistConvAlg G →ₗ[R] DistConvAlg G →ₗ[R] DistConvAlg G ⊗[R] DistConvAlg G :=
        (LinearMap.mul R (DistConvAlg G)).compr₂ (comulLin R ι)
      let m2 : DistConvAlg G →ₗ[R] DistConvAlg G →ₗ[R] DistConvAlg G ⊗[R] DistConvAlg G :=
        (LinearMap.mul R (DistConvAlg G ⊗[R] DistConvAlg G)).compl₁₂ (comulLin R ι) (comulLin R ι)
      have h : m1 = m2 := by
        refine ext_bilin fun d e => ?_
        let u : (ι →₀ ℕ) → DistConvAlg G ⊗[R] DistConvAlg G := fun d => comulLin R ι (Finsupp.single d 1)
        have hu : ∀ d, u d = ∑ x ∈ Finset.antidiagonal d,
            (toAlg G (Finsupp.single x.1 1)) ⊗ₜ[R] (toAlg G (Finsupp.single x.2 1)) :=
          comulLin_single
        change comulLin R ι (conv G (Finsupp.single d 1) (Finsupp.single e 1)) = u d * u e
        refine ext_coeff2 fun A B => ?_
        rw [coeff2_comulLin, conv_single_single_add, hu, hu, Finset.sum_mul_sum]
        refine Eq.trans ?_ (((DFunLike.congr_fun (map_sum (coeff2 R ι) _ _) (A, B)).trans
          (Finsupp.finsetSum_apply _ _ _)).symm)
        refine Finset.sum_congr rfl fun x _ => ?_
        refine Eq.trans ?_ (((DFunLike.congr_fun (map_sum (coeff2 R ι) _ _) (A, B)).trans
          (Finsupp.finsetSum_apply _ _ _)).symm)
        refine Finset.sum_congr rfl fun y _ => ?_
        rw [Algebra.TensorProduct.tmul_mul_tmul]
        exact (coeff2_tmul (conv G (Finsupp.single x.1 1) (Finsupp.single y.1 1))
          (conv G (Finsupp.single x.2 1) (Finsupp.single y.2 1)) A B).symm
      intro μ ν
      exact congrArg (fun f => f μ ν) h)

/-- The counit `μ ↦ μ_0`, a homomorphism of algebras. -/
def counit (G : FormalGroupLaw R ι) : DistConvAlg G →ₐ[R] R :=
  AlgHom.ofLinearMap (Finsupp.lapply 0 : Dist R ι →ₗ[R] R)
    (by
      change (Finsupp.single (0 : ι →₀ ℕ) (1 : R)) 0 = 1
      rw [Finsupp.single_eq_same])
    (by
      classical
      let m1 : Dist R ι →ₗ[R] Dist R ι →ₗ[R] R :=
        (LinearMap.mul R (DistConvAlg G)).compr₂ (Finsupp.lapply 0 : Dist R ι →ₗ[R] R)
      let m2 : Dist R ι →ₗ[R] Dist R ι →ₗ[R] R :=
        (LinearMap.mul R R).compl₁₂ (Finsupp.lapply 0) (Finsupp.lapply 0)
      have h : m1 = m2 := by
        refine ext_bilin fun d e => ?_
        change conv G (Finsupp.single d 1) (Finsupp.single e 1) 0 =
          (Finsupp.single d (1 : R)) 0 * (Finsupp.single e (1 : R)) 0
        rw [conv_single_single_apply, powF, Finsupp.prod_zero_index, coeff_one,
          Finsupp.single_apply, Finsupp.single_apply, ite_mul, one_mul, zero_mul, ← ite_and]
        refine if_congr ⟨fun h => ?_, fun h => by rw [h.1, h.2]; simp [pairIdx]⟩ rfl rfl
        exact mapDomain_add_inj (blk_injective 0) (blk_injective 1) (blk_disjoint (by decide))
          (h.trans (by simp))
      intro μ ν
      exact congrArg (fun f => f μ ν) h)

/-- `φ_*` respects the counit. -/
lemma push_apply_zero {φ : κ → MvPowerSeries ι R} (h : NoConst φ) (μ : Dist R ι) :
    push φ h μ 0 = μ 0 := by
  classical
  have : (Finsupp.lapply 0 : Dist R κ →ₗ[R] R) ∘ₗ push φ h = Finsupp.lapply 0 := by
    refine Finsupp.lhom_ext' fun I => LinearMap.ext_ring ?_
    change push φ h (Finsupp.single I 1) 0 = (Finsupp.single I (1 : R)) 0
    rw [push_single_apply, Finsupp.prod_zero_index, coeff_one, Finsupp.single_apply]
  exact congrArg (fun f => f μ) this

/-- `φ_*` respects the comultiplication, for any tuple `φ` without constant terms. -/
theorem comulLin_push {φ : κ → MvPowerSeries ι R} (h : NoConst φ) (μ : Dist R ι) :
    comulLin R κ (push φ h μ) = TensorProduct.map (push φ h) (push φ h) (comulLin R ι μ) := by
  classical
  have : comulLin R κ ∘ₗ push φ h = TensorProduct.map (push φ h) (push φ h) ∘ₗ comulLin R ι := by
    refine Finsupp.lhom_ext' fun I => LinearMap.ext_ring ?_
    change comulLin R κ (push φ h (Finsupp.single I 1)) =
      TensorProduct.map (push φ h) (push φ h) (comulLin R ι (Finsupp.single I 1))
    refine ext_coeff2 fun A B => ?_
    rw [coeff2_comulLin, push_single_apply,
      Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _), coeff_mul,
      comulLin_single, map_sum, map_sum, Finsupp.finset_sum_apply]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [TensorProduct.map_tmul, coeff2_tmul, push_single_apply, push_single_apply]
  exact congrArg (fun f => f μ) this

/-! ### Cartier duality for maps -/

/-- **Cartier duality for maps** (Prop. 4.2.7). A homomorphism of algebras
`Ψ : Dist(G) → Dist(G')` that respects comultiplication and counit is `φ_*` for a homomorphism
`φ : G → G'` of formal group laws. -/
theorem exists_isFormalHom {G : FormalGroupLaw R ι} {G' : FormalGroupLaw R κ}
    (Ψ : DistConvAlg G →ₐ[R] DistConvAlg G')
    (hΔ : ∀ μ : DistConvAlg G, comul G' (Ψ μ) = Algebra.TensorProduct.map Ψ Ψ (comul G μ))
    (hε : ∀ μ : DistConvAlg G, counit G' (Ψ μ) = counit G μ) :
    ∃ (φ : κ → MvPowerSeries ι R) (h : IsFormalHom G G' φ), Ψ = pushAlgHom h := by
  classical
  let Ψ' : Dist R ι →ₗ[R] Dist R κ := Ψ.toLinearMap
  let φ : κ → MvPowerSeries ι R := fun j I => Ψ' (Finsupp.single I 1) (Finsupp.single j 1)
  have hφ : ∀ j I, coeff I (φ j) = Ψ' (Finsupp.single I 1) (Finsupp.single j 1) := fun _ _ => rfl
  have h0 : ∀ I, Ψ' (Finsupp.single I 1) 0 = (Finsupp.single I (1 : R)) 0 := fun I => hε _
  have hadd : ∀ I A B, Ψ' (Finsupp.single I 1) (A + B) =
      ∑ x ∈ Finset.antidiagonal I, Ψ' (Finsupp.single x.1 1) A * Ψ' (Finsupp.single x.2 1) B := by
    intro I A B
    have h1 : comulLin R κ (Ψ' (Finsupp.single I 1)) =
        TensorProduct.map Ψ' Ψ' (comulLin R ι (Finsupp.single I 1)) := hΔ _
    rw [← coeff2_comulLin, h1, comulLin_single, map_sum, map_sum, Finsupp.finset_sum_apply]
    exact Finset.sum_congr rfl fun x _ => by rw [TensorProduct.map_tmul, coeff2_tmul]
  have hK : ∀ K I, Ψ' (Finsupp.single I 1) K = coeff I (K.prod fun j n => φ j ^ n) := by
    have hz : ∀ I, Ψ' (Finsupp.single I 1) 0 =
        coeff I ((0 : κ →₀ ℕ).prod fun j n => φ j ^ n) := fun I => by
      rw [h0, Finsupp.prod_zero_index, coeff_one, Finsupp.single_apply]
    have ha : ∀ A B, (∀ I, Ψ' (Finsupp.single I 1) A = coeff I (A.prod fun j n => φ j ^ n)) →
        (∀ I, Ψ' (Finsupp.single I 1) B = coeff I (B.prod fun j n => φ j ^ n)) →
        ∀ I, Ψ' (Finsupp.single I 1) (A + B) = coeff I ((A + B).prod fun j n => φ j ^ n) := by
      intro A B hA hB I
      rw [hadd, Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _),
        coeff_mul]
      exact Finset.sum_congr rfl fun x _ => by rw [hA, hB]
    intro K
    induction K using Finsupp.induction_linear with
    | zero => exact hz
    | add A B hA hB => exact ha A B hA hB
    | single j n =>
      induction n with
      | zero => rw [Finsupp.single_zero]; exact hz
      | succ n ih =>
        rw [Finsupp.single_add]
        refine ha _ _ ih fun I => ?_
        rw [Finsupp.prod_single_index (h := fun j n => φ j ^ n) (pow_zero _), pow_one, hφ]
  have hno : NoConst φ := fun j => by
    rw [← coeff_zero_eq_constantCoeff_apply, hφ]
    have h1 : Ψ' (Finsupp.single 0 1) = Finsupp.single 0 1 := map_one Ψ
    rw [h1, Finsupp.single_eq_of_ne]
    simp
  have hpush : Ψ' = push φ hno := Finsupp.lhom_ext' fun I => LinearMap.ext_ring <| by
    ext K
    exact (hK K I).trans (push_single_apply hno I K).symm
  have hhom : IsFormalHom G G' φ := by
    refine ⟨hno, fun j => ?_⟩
    refine MvPowerSeries.ext fun D => ?_
    obtain ⟨d, e, rfl⟩ := exists_decomp (i₁ := blk (m := 2) (ι := ι) 0) (i₂ := blk 1)
      (fun t => (cover2 t).symm) D
    have h1 : Ψ' (conv G (Finsupp.single d 1) (Finsupp.single e 1)) =
        conv G' (Ψ' (Finsupp.single d 1)) (Ψ' (Finsupp.single e 1)) := by
      have h := map_mul Ψ (toAlg G (Finsupp.single d 1)) (toAlg G (Finsupp.single e 1))
      rw [← toAlg_conv] at h
      exact h
    have h2 := congrArg (fun μ => pair μ (X j : MvPowerSeries κ R)) h1
    have hF := hasSubst_of_constantCoeff_zero hno
    simp only [hpush] at h2
    rw [pair_push, pair_conv, pair_conv, pair_tensor2_push, subst_X hF, subst_X G'.hasSubst_F] at h2
    simpa [tensor2, tensor_single_single] using h2
  refine ⟨φ, hhom, AlgHom.ext fun μ => ?_⟩
  exact congrArg (fun f => f μ) hpush

end Bialgebra

end

end Leitner2005.Thesis.DistHom
