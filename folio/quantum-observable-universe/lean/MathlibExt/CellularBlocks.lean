import MathlibExt.CellularSimple
import Mathlib.RingTheory.Idempotents
import Mathlib.Order.JordanHolder
import Mathlib.Data.Fintype.Order

/-!
# The blocks of a cellular algebra

A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group* (1999), Theorem
2.21, due to Graham and Lehrer: two cell modules of a cellular algebra lie in the same block if and
only if their cells are linked (`theorem_2_21`).

## Ground ring

The source takes a field. Here `R` is any commutative ring whose only idempotents are `0 ≠ 1`, for
example a domain or a local ring. This cannot be dropped: over `R = R₁ × R₂` the element `(1, 0)`
is a central idempotent, and no cell module lies in one block. Existence of the central
idempotents (`exists_central`) needs no hypothesis on `R`.

## The argument

The source uses the principal indecomposable modules and their filtrations by cell modules. The
proof here does not.

1. If a simple module `E` is killed by the annihilator of a module `M` that is finitely generated
   over `R`, then `E` is a quotient of a submodule of `M` (`hasFactor_of_annihilator_le`). So if
   `C^λ` and `C^μ` have no simple subquotient in common, their annihilators generate `A`, and some
   `b` in `A` is the identity on `C^λ` and zero on `C^μ` (`exists_separating`).
2. Hence for a union `X` of linkage classes there is `b` that is the identity on `C^λ` for `λ` in
   `X` and zero on the other cell modules (`exists_rightActs`).
3. A polynomial in `b` is an idempotent `e` with the same property. Then `e* A (1 - e)` and
   `(1 - e*) A e` vanish, since each layer of the cell filtration is killed on one side. At `1`
   this gives `e = e*`, and then `e` is central (`exists_central`).
-/

-- Ref: [mathas1999] Theorem 2.21 (pp. 15–16); J. J. Graham and G. I. Lehrer, Cellular algebras,
-- Invent. Math. 123 (1996).

open MulOpposite

namespace MathlibExt.CellularAlgebra

/-! ### Simple subquotients -/

section Factors

variable {B : Type*} [Ring B]

/-- `E` is a quotient of a submodule of `M`. -/
def HasFactor (B M E : Type*) [Ring B] [AddCommGroup M] [Module B M] [AddCommGroup E]
    [Module B E] : Prop :=
  ∃ (Q : Submodule B M) (f : Q →ₗ[B] E), Function.Surjective f

variable {M E : Type*} [AddCommGroup M] [Module B M] [AddCommGroup E] [Module B E]

/-- If `f : Q → E` is not zero and kills the common kernel of finitely many maps `Q → M`, then the
simple module `E` is a subquotient of `M`. -/
theorem hasFactor_of_iInf_ker_le [IsSimpleModule B E] {ι : Type*} (s : List ι) :
    ∀ {Q : Type*} [AddCommGroup Q] [Module B Q] (g : ι → Q →ₗ[B] M) (f : Q →ₗ[B] E), f ≠ 0 →
      (∀ q, (∀ i ∈ s, g i q = 0) → f q = 0) → HasFactor B M E := by
  induction s with
  | nil =>
    intro Q _ _ g f hf h
    exact absurd (LinearMap.ext fun q => h q (by simp)) hf
  | cons i s ih =>
    intro Q _ _ g f hf h
    by_cases h0 : f ∘ₗ (LinearMap.ker (g i)).subtype = 0
    · -- `f` factors through the range of `g i`
      have hle : LinearMap.ker (g i) ≤ LinearMap.ker f := fun q hq =>
        LinearMap.congr_fun h0 ⟨q, hq⟩
      let f' : LinearMap.range (g i) →ₗ[B] E :=
        (LinearMap.ker (g i)).liftQ f hle ∘ₗ (g i).quotKerEquivRange.symm.toLinearMap
      refine ⟨_, f', ?_⟩
      have hs : Function.Surjective f := (f.surjective_or_eq_zero).resolve_right hf
      intro e
      obtain ⟨q, rfl⟩ := hs e
      refine ⟨(g i).quotKerEquivRange (Submodule.Quotient.mk q), ?_⟩
      simp [f']
    · refine ih (fun j => g j ∘ₗ (LinearMap.ker (g i)).subtype) _ h0 fun q hq => h q fun j hj => ?_
      rcases List.mem_cons.1 hj with rfl | hj
      · exact q.2
      · exact hq j hj

/-- **Step 1.** Let the family `m` in `M` be such that an element of `B` that kills it kills `M`. A
simple module that is killed by the annihilator of `M` is a subquotient of `M`. -/
theorem hasFactor_of_annihilator_le [IsSimpleModule B E] {ι : Type*} [Finite ι] (m : ι → M)
    (hm : ∀ b : B, (∀ i, b • m i = 0) → ∀ x : M, b • x = 0)
    (h : ∀ b : B, (∀ x : M, b • x = 0) → ∀ e : E, b • e = 0) : HasFactor B M E := by
  haveI := IsSimpleModule.nontrivial B E
  obtain ⟨e, he⟩ := exists_ne (0 : E)
  obtain ⟨s, -, hs⟩ := Finite.exists_univ_list ι
  refine hasFactor_of_iInf_ker_le s (fun i => LinearMap.toSpanSingleton B M (m i))
    (LinearMap.toSpanSingleton B E e) (fun h0 => he ?_) fun b hb => ?_
  · simpa using LinearMap.congr_fun h0 1
  · exact h b (hm b fun i => hb i (hs i)) e

/-- An element that acts as the identity on `M` acts as the identity on its subquotients. -/
theorem HasFactor.smul_eq_self (h : HasFactor B M E) {b : B} (hb : ∀ x : M, b • x = x) (e : E) :
    b • e = e := by
  obtain ⟨Q, f, hf⟩ := h
  obtain ⟨q, rfl⟩ := hf e
  rw [← map_smul]
  exact congrArg f (Subtype.ext (hb q))

/-- An element that kills `M` kills its subquotients. -/
theorem HasFactor.smul_eq_zero (h : HasFactor B M E) {b : B} (hb : ∀ x : M, b • x = 0) (e : E) :
    b • e = 0 := by
  obtain ⟨Q, f, hf⟩ := h
  obtain ⟨q, rfl⟩ := hf e
  rw [← map_smul, show b • q = 0 from Subtype.ext (hb q), map_zero]

/-- **Simple subquotients are composition factors.** Let `M₀ = 0 ⋖ M₁ ⋖ ⋯ ⋖ M_n = M` be a
composition series. A simple module is a subquotient of `M` if and only if it is isomorphic to some
`M_{i+1} / M_i`. -/
theorem hasFactor_iff_compositionSeries [IsSimpleModule B E]
    (s : CompositionSeries (Submodule B M)) (h0 : s.head = ⊥) (h1 : s.last = ⊤) :
    HasFactor B M E ↔ ∃ i : Fin s.length,
      Nonempty ((s i.succ ⧸ (s i.castSucc).submoduleOf (s i.succ)) ≃ₗ[B] E) := by
  constructor
  · rintro ⟨Q, f, hf⟩
    haveI := IsSimpleModule.nontrivial B E
    -- the first term of the series on which `f` is not zero
    have hz : ∀ q : Q, (q : M) ∈ s 0 → f q = 0 := fun q hq => by
      have : (q : M) ∈ (⊥ : Submodule B M) := h0 ▸ hq
      rw [show q = 0 from Subtype.ext ((Submodule.mem_bot B).1 this), map_zero]
    have hex : ∃ i : Fin s.length, (∀ q : Q, (q : M) ∈ s i.castSucc → f q = 0) ∧
        ∃ q : Q, (q : M) ∈ s i.succ ∧ f q ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      have hall : ∀ i : Fin (s.length + 1), ∀ q : Q, (q : M) ∈ s i → f q = 0 := by
        intro i
        induction i using Fin.induction with
        | zero => exact hz
        | succ i ih => exact hcon i ih
      obtain ⟨e, he⟩ := exists_ne (0 : E)
      obtain ⟨q, rfl⟩ := hf e
      refine he (hall (Fin.last _) q ?_)
      have : (q : M) ∈ s.last := h1 ▸ Submodule.mem_top
      exact this
    obtain ⟨i, hi, q, hq, hfq⟩ := hex
    refine ⟨i, ?_⟩
    have hsimple : IsSimpleModule B (s i.succ ⧸ (s i.castSucc).submoduleOf (s i.succ)) :=
      (covBy_iff_quot_is_simple (s.step i).le).1 (s.step i)
    -- `Q ∩ M_{i+1}` maps to both
    let P : Submodule B M := Q ⊓ s i.succ
    let a : P →ₗ[B] (s i.succ ⧸ (s i.castSucc).submoduleOf (s i.succ)) :=
      ((s i.castSucc).submoduleOf (s i.succ)).mkQ ∘ₗ Submodule.inclusion inf_le_right
    let b : P →ₗ[B] E := f ∘ₗ Submodule.inclusion inf_le_left
    have hker : ∀ p : P, a p = 0 → b p = 0 := fun p hp =>
      hi _ ((Submodule.Quotient.mk_eq_zero ((s i.castSucc).submoduleOf (s i.succ))).1 hp)
    have hb : b ≠ 0 := fun h => hfq (LinearMap.congr_fun h ⟨q, q.2, hq⟩)
    have ha : a ≠ 0 := fun h => hb (LinearMap.ext fun p => hker p (LinearMap.congr_fun h p))
    have hbs := (b.surjective_or_eq_zero).resolve_right hb
    have has := (a.surjective_or_eq_zero).resolve_right ha
    have hco : IsCoatom (LinearMap.ker a) := by
      rw [← isSimpleModule_iff_isCoatom]
      exact IsSimpleModule.congr (a.quotKerEquivOfSurjective has)
    have hke : LinearMap.ker a = LinearMap.ker b :=
      ((hco.le_iff.1 (show LinearMap.ker a ≤ LinearMap.ker b from hker)).resolve_left
        fun h => hb (LinearMap.ker_eq_top.1 h)).symm
    exact ⟨((a.quotKerEquivOfSurjective has).symm.trans (Submodule.quotEquivOfEq _ _ hke)).trans
      (b.quotKerEquivOfSurjective hbs)⟩
  · rintro ⟨i, ⟨e⟩⟩
    exact ⟨s i.succ, e.toLinearMap ∘ₗ Submodule.mkQ _,
      e.surjective.comp (Submodule.mkQ_surjective _)⟩

/-- Two modules **have a common simple subquotient**. For modules of finite length this is a common
irreducible composition factor (`hasFactor_iff_compositionSeries`). A simple `B`-module is a
quotient of `B`, so it is enough to let `E` run over the universe of `B`. -/
def CommonFactor (B : Type*) (M N : Type*) [Ring B] [AddCommGroup M] [Module B M]
    [AddCommGroup N] [Module B N] : Prop :=
  ∃ I : Submodule B B, IsSimpleModule B (B ⧸ I) ∧ HasFactor B M (B ⧸ I) ∧ HasFactor B N (B ⧸ I)

theorem CommonFactor.symm {N : Type*} [AddCommGroup N] [Module B N] (h : CommonFactor B M N) :
    CommonFactor B N M := by
  obtain ⟨I, h1, h2, h3⟩ := h
  exact ⟨I, h1, h3, h2⟩

/-- `CommonFactor` in terms of any simple module. -/
theorem CommonFactor.of_simple [IsSimpleModule B E] {N : Type*} [AddCommGroup N] [Module B N]
    (h1 : HasFactor B M E) (h2 : HasFactor B N E) : CommonFactor B M N := by
  haveI := IsSimpleModule.nontrivial B E
  obtain ⟨e, he⟩ := exists_ne (0 : E)
  have hs : Function.Surjective (LinearMap.toSpanSingleton B E e) :=
    (LinearMap.surjective_or_eq_zero _).resolve_right fun h =>
      he (by simpa using LinearMap.congr_fun h 1)
  let g := (LinearMap.toSpanSingleton B E e).quotKerEquivOfSurjective hs
  refine ⟨_, IsSimpleModule.congr g, ?_, ?_⟩
  · obtain ⟨Q, f, hf⟩ := h1
    exact ⟨Q, g.symm.toLinearMap ∘ₗ f, g.symm.surjective.comp hf⟩
  · obtain ⟨Q, f, hf⟩ := h2
    exact ⟨Q, g.symm.toLinearMap ∘ₗ f, g.symm.surjective.comp hf⟩

end Factors

/-! ### Blocks -/

/-- A **block idempotent**: a primitive central idempotent. The two-sided ideal `e A` is a block
ideal of `A`. -/
def IsBlockIdempotent {A : Type*} [Ring A] (e : A) : Prop :=
  IsIdempotentElem e ∧ e ∈ Subring.center A ∧ e ≠ 0 ∧
    ∀ f : A, IsIdempotentElem f → f ∈ Subring.center A → f * e = f → f = 0 ∨ f = e

/-- The right modules `M` and `N` **lie in the same block**: one block idempotent is the identity on
both. -/
def SameBlock (A M N : Type*) [Ring A] [AddCommGroup M] [Module Aᵐᵒᵖ M] [AddCommGroup N]
    [Module Aᵐᵒᵖ N] : Prop :=
  ∃ e : A, IsBlockIdempotent e ∧ (∀ x : M, op e • x = x) ∧ ∀ x : N, op e • x = x

variable {R A Λ : Type*} [CommRing R] [Ring A] [Algebra R A] [PartialOrder Λ]
  {T : Λ → Type*} [∀ l, Fintype (T l)] [∀ l, DecidableEq (T l)]

namespace CellularBasis

variable (D : CellularBasis R A T) {l m : Λ}

/-- `λ` and `μ` are **linked**: there are `λ = λ₀, λ₁, …, λ_k = μ` such that `C^{λ_{i-1}}` and
`C^{λ_i}` have a common irreducible composition factor. -/
def Linked : Λ → Λ → Prop :=
  Relation.ReflTransGen fun j k => CommonFactor Aᵐᵒᵖ (D.Cell j) (D.Cell k)

theorem Linked.symm {j k : Λ} (h : D.Linked j k) : D.Linked k j :=
  (@Relation.ReflTransGen.stdSymm _ _ ⟨fun _ _ h => CommonFactor.symm h⟩).symm _ _ h

/-- An element of `A` that kills the basis of a cell module kills the cell module. -/
theorem smul_eq_zero_of_basis {b : Aᵐᵒᵖ} (h : ∀ t : T l, b • D.e t = 0) (x : D.Cell l) :
    b • x = 0 := by
  rw [D.eq_sum_e x, Finset.smul_sum]
  exact Finset.sum_eq_zero fun t _ => by rw [smul_comm, h, smul_zero]

/-- **Step 1.** If `C^λ` and `C^μ` have no simple subquotient in common, some element of `A` is the
identity on `C^λ` and zero on `C^μ`. -/
theorem exists_separating (h : ¬ CommonFactor Aᵐᵒᵖ (D.Cell l) (D.Cell m)) :
    ∃ b : A, (∀ x : D.Cell l, op b • x = x) ∧ ∀ x : D.Cell m, op b • x = 0 := by
  let I : ∀ k : Λ, Submodule Aᵐᵒᵖ Aᵐᵒᵖ := fun k =>
    { carrier := {b | ∀ x : D.Cell k, b • x = 0}
      add_mem' := fun ha hb x => by rw [add_smul, ha, hb, add_zero]
      zero_mem' := fun x => zero_smul _ x
      smul_mem' := fun c b hb x => by rw [smul_eq_mul, mul_smul, hb, smul_zero] }
  have htop : I l ⊔ I m = ⊤ := by
    by_contra hne
    obtain ⟨J, hJ, hle⟩ := (IsCoatomic.eq_top_or_exists_le_coatom (I l ⊔ I m)).resolve_left hne
    haveI : IsSimpleModule Aᵐᵒᵖ (Aᵐᵒᵖ ⧸ J) := isSimpleModule_iff_isCoatom.2 hJ
    have hfac : ∀ k, I k ≤ J → HasFactor Aᵐᵒᵖ (D.Cell k) (Aᵐᵒᵖ ⧸ J) := by
      intro k hk
      refine hasFactor_of_annihilator_le (fun t : T k => D.e t)
        (fun b hb => D.smul_eq_zero_of_basis hb) fun b hb e => ?_
      obtain ⟨c, rfl⟩ := J.mkQ_surjective e
      rw [← map_smul]
      refine (Submodule.Quotient.mk_eq_zero J).2 (hk fun x => ?_)
      rw [smul_eq_mul, mul_smul, hb]
    exact h ⟨J, ‹_›, hfac l (le_sup_left.trans hle), hfac m (le_sup_right.trans hle)⟩
  obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 (htop ▸ Submodule.mem_top : (1 : Aᵐᵒᵖ) ∈ _)
  refine ⟨b.unop, fun x => ?_, fun x => hb x⟩
  have : a • x + b • x = x := by rw [← add_smul, hab, one_smul]
  rwa [ha x, zero_add] at this

/-- `b` acts on the right as the identity on `C^λ` for `λ` in `X`, and as zero on the other cell
modules. -/
def RightActs (b : A) (X : Set Λ) : Prop :=
  (∀ l ∈ X, ∀ x : D.Cell l, op b • x = x) ∧ ∀ l ∉ X, ∀ x : D.Cell l, op b • x = 0

/-- **Step 2.** For a set of cells closed under common simple subquotients there is an element that
acts as the identity on these cell modules, and as zero on the others. -/
theorem exists_rightActs [Finite Λ] {X : Set Λ}
    (hX : ∀ j k, j ∈ X → k ∉ X → ¬ CommonFactor Aᵐᵒᵖ (D.Cell j) (D.Cell k)) :
    ∃ b : A, D.RightActs b X := by
  have h1 : ∀ l ∈ X, ∀ Y : Set Λ, Y ⊆ Xᶜ →
      ∃ b : A, (∀ x : D.Cell l, op b • x = x) ∧ ∀ m ∈ Y, ∀ x : D.Cell m, op b • x = 0 := by
    intro l hl Y
    induction Y, Set.toFinite Y using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨1, fun x => one_smul _ x, fun m hm => hm.elim⟩
    | @insert k Y _ _ ih =>
      intro hY
      obtain ⟨b, hb1, hb2⟩ := ih ((Set.subset_insert _ _).trans hY)
      obtain ⟨c, hc1, hc2⟩ := D.exists_separating (hX l k hl (hY (Set.mem_insert _ _)))
      refine ⟨b * c, fun x => by rw [op_mul, mul_smul, hb1, hc1], fun m hm x => ?_⟩
      rcases hm with rfl | hm
      · rw [op_mul, mul_smul, hc2]
      · rw [op_mul, mul_smul, hb2 m hm, smul_zero]
  have h2 : ∀ Y : Set Λ, Y ⊆ X → ∃ b : A, (∀ l ∈ Y, ∀ x : D.Cell l, op b • x = x) ∧
      ∀ l ∉ X, ∀ x : D.Cell l, op b • x = 0 := by
    intro Y
    induction Y, Set.toFinite Y using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨0, fun m hm => hm.elim, fun l _ x => by rw [op_zero, zero_smul]⟩
    | @insert k Y _ _ ih =>
      intro hY
      obtain ⟨b, hb1, hb2⟩ := ih ((Set.subset_insert _ _).trans hY)
      obtain ⟨c, hc1, hc2⟩ := h1 k (hY (Set.mem_insert _ _)) Xᶜ le_rfl
      refine ⟨b + c - b * c, fun m hm x => ?_, fun m hm x => ?_⟩
      · rw [op_sub, op_add, op_mul, sub_smul, add_smul, mul_smul]
        rcases hm with rfl | hm
        · rw [hc1, hc1]; abel
        · rw [hb1 m hm]; abel
      · rw [op_sub, op_add, op_mul, sub_smul, add_smul, mul_smul, hb2 m hm, hc2 m hm, smul_zero]
        abel
  obtain ⟨b, hb⟩ := h2 X le_rfl
  exact ⟨b, hb⟩

/-- A right multiplication that kills a cell module moves its layer up. -/
theorem c_mul_mem_above {b : A} (h : ∀ x : D.Cell l, op b • x = 0) (s t : T l) :
    D.c s t * b ∈ D.above l := by
  have h1 := D.mul_sub_mem s t b
  have h2 : ∀ v, D.coeff t b v = 0 := by
    intro v
    have := congrFun (h (D.e t)) v
    rw [op_smul_apply] at this
    exact Eq.trans (by simp [e_apply]) this
  simpa [h2] using h1

omit [∀ l, DecidableEq (T l)] in
/-- A linear map that moves every layer up and is idempotent is zero. -/
theorem eq_zero_of_layers [Finite Λ] (f : A →ₗ[R] A) (hf : ∀ a, f (f a) = f a)
    (h : ∀ (l : Λ) (s t : T l), f (D.c s t) ∈ D.above l) (a : A) : f a = 0 := by
  have h1 : ∀ l : Λ, ∀ s t : T l, f (D.c s t) = 0 := by
    intro l
    induction l using WellFoundedGT.induction with
    | ind l ih =>
      intro s t
      have h2 : D.above l ≤ LinearMap.ker f := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨m, hm, u, v, rfl⟩
        exact ih m hm u v
      have := h2 (h l s t)
      rwa [LinearMap.mem_ker, hf] at this
  have : f = 0 := D.basis.ext fun x => h1 x.1 x.2.1 x.2.2
  rw [this, LinearMap.zero_apply]

/-- An element that kills every cell module is nilpotent. -/
theorem isNilpotent_of_smul_eq_zero [Finite Λ] {u : A}
    (h : ∀ (l : Λ) (x : D.Cell l), op u • x = 0) : IsNilpotent u := by
  have h1 : ∀ l : Λ, ∃ N : ℕ, ∀ s t : T l, D.c s t * u ^ N = 0 := by
    intro l
    induction l using WellFoundedGT.induction with
    | ind l ih =>
      choose N hN using ih
      obtain ⟨K, hK⟩ := (Set.finite_range fun p : {m // l < m} => N p.1 p.2).bddAbove
      have h2 : D.above l ≤ LinearMap.ker (LinearMap.mulRight R (u ^ K)) := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨m, hm, a, b, rfl⟩
        have hle : N m hm ≤ K := hK ⟨⟨m, hm⟩, rfl⟩
        change D.c a b * u ^ K = 0
        rw [← Nat.add_sub_cancel' hle, pow_add, ← mul_assoc, hN, zero_mul]
      refine ⟨K + 1, fun s t => ?_⟩
      rw [pow_succ', ← mul_assoc]
      exact h2 (D.c_mul_mem_above (h l) s t)
  choose N hN using h1
  obtain ⟨K, hK⟩ := (Set.finite_range N).bddAbove
  refine ⟨K, ?_⟩
  have h2 : LinearMap.mulRight R (u ^ K) = 0 := by
    refine D.basis.ext fun x => ?_
    have hle : N x.1 ≤ K := hK ⟨x.1, rfl⟩
    change D.c x.2.1 x.2.2 * u ^ K = 0
    rw [← Nat.add_sub_cancel' hle, pow_add, ← mul_assoc, hN, zero_mul]
  simpa using LinearMap.congr_fun h2 1

/-- **Step 3.** For a set of cells closed under common simple subquotients there is a central
idempotent that is the identity on these cell modules, and zero on the others. Over every
commutative ring. -/
theorem exists_central [Finite Λ] {X : Set Λ}
    (hX : ∀ j k, j ∈ X → k ∉ X → ¬ CommonFactor Aᵐᵒᵖ (D.Cell j) (D.Cell k)) :
    ∃ e : A, IsIdempotentElem e ∧ e ∈ Subring.center A ∧ D.RightActs e X := by
  obtain ⟨b, hb1, hb2⟩ := D.exists_rightActs hX
  -- `b - b²` is nilpotent, so a polynomial in `b` is idempotent
  obtain ⟨n, hn⟩ : IsNilpotent (b - b ^ 2) := by
    refine D.isNilpotent_of_smul_eq_zero fun l x => ?_
    rw [op_sub, op_pow, sub_smul, pow_two, mul_smul]
    by_cases hl : l ∈ X
    · rw [hb1 l hl, hb1 l hl, sub_self]
    · rw [hb2 l hl, smul_zero, sub_zero]
  have hn' : (b - b ^ 2) ^ (n + 1) = 0 := by rw [pow_succ, hn, zero_mul]
  let e : A := 1 - (1 - b ^ (n + 1)) ^ (n + 1)
  have he : IsIdempotentElem e := isIdempotentElem_one_sub_one_sub_pow_pow b (n + 1) hn'
  have hpow : ∀ (l : Λ) (a : A) (r : R), (∀ x : D.Cell l, op a • x = r • x) → ∀ (k : ℕ)
      (x : D.Cell l), op (a ^ k) • x = r ^ k • x := by
    intro l a r ha k
    induction k with
    | zero => intro x; rw [pow_zero, pow_zero, op_one, one_smul, one_smul]
    | succ k ih => intro x; rw [pow_succ, op_mul, mul_smul, ih, ha, smul_smul, pow_succ, mul_comm]
  have hone : ∀ (l : Λ) (a : A) (r : R), (∀ x : D.Cell l, op a • x = r • x) →
      ∀ x : D.Cell l, op (1 - a) • x = (1 - r) • x := by
    intro l a r ha x
    rw [op_sub, op_one, sub_smul, sub_smul, one_smul, one_smul, ha]
  have hact : D.RightActs e X := by
    refine ⟨fun l hl x => ?_, fun l hl x => ?_⟩
    · have := hone l _ _ (hpow l _ _ (hone l _ _ (hpow l b 1 (fun x => by
        rw [hb1 l hl, one_smul]) (n + 1))) (n + 1)) x
      exact this.trans (by simp)
    · have := hone l _ _ (hpow l _ _ (hone l _ _ (hpow l b 0 (fun x => by
        rw [hb2 l hl, zero_smul]) (n + 1))) (n + 1)) x
      exact this.trans (by simp)
  -- the two one-sided idempotents
  have hstar1 : D.star 1 = 1 := by
    have h := D.star_mul' (D.star 1) 1
    rw [mul_one, star_star, mul_one] at h
    exact h.symm
  have hse : D.star e * D.star e = D.star e := by rw [← D.star_mul', he.eq]
  have hright : ∀ l ∈ X, ∀ s t : T l, D.c s t * (1 - e) ∈ D.above l := fun l hl s t =>
    D.c_mul_mem_above (fun x => by rw [op_sub, op_one, sub_smul, one_smul, hact.1 l hl, sub_self])
      s t
  have hright' : ∀ l ∉ X, ∀ s t : T l, D.c s t * e ∈ D.above l := fun l hl s t =>
    D.c_mul_mem_above (hact.2 l hl) s t
  have hleft : ∀ l ∉ X, ∀ s t : T l, D.star e * D.c s t ∈ D.above l := fun l hl s t => by
    have := D.star_mem_above (hright' l hl t s)
    rwa [D.star_mul', star_c] at this
  have hleft' : ∀ l ∈ X, ∀ s t : T l, (1 - D.star e) * D.c s t ∈ D.above l := fun l hl s t => by
    have := D.star_mem_above (hright l hl t s)
    rwa [D.star_mul', star_c, map_sub, hstar1] at this
  have he' : (1 - e) * (1 - e) = 1 - e := he.one_sub.eq
  have hse' : (1 - D.star e) * (1 - D.star e) = 1 - D.star e :=
    IsIdempotentElem.one_sub (a := D.star e) hse
  have hsand : ∀ p q : A, p * p = p → q * q = q →
      (∀ (l : Λ) (s t : T l), p * D.c s t * q ∈ D.above l) → ∀ a, p * a * q = 0 := by
    intro p q hp hq h a
    refine D.eq_zero_of_layers (LinearMap.mulLeftRight R (p, q)) (fun a => ?_) (fun l s t => ?_) a
    · simp only [LinearMap.mulLeftRight_apply]
      calc p * (p * a * q) * q = (p * p) * a * (q * q) := by noncomm_ring
        _ = p * a * q := by rw [hp, hq]
    · exact h l s t
  have hz1 : ∀ a, D.star e * a * (1 - e) = 0 := hsand _ _ hse he' fun l s t => by
    by_cases hl : l ∈ X
    · rw [mul_assoc]; exact D.mul_above_mem (hright l hl s t) _
    · exact D.above_mul_mem (hleft l hl s t) _
  have hz2 : ∀ a, (1 - D.star e) * a * e = 0 := hsand _ _ hse' he.eq fun l s t => by
    by_cases hl : l ∈ X
    · exact D.above_mul_mem (hleft' l hl s t) _
    · rw [mul_assoc]; exact D.mul_above_mem (hright' l hl s t) _
  have hee : D.star e = e := by
    have h1 := hz1 1
    have h2 := hz2 1
    rw [mul_one, mul_sub, mul_one, sub_eq_zero] at h1
    rw [mul_one, sub_mul, one_mul, sub_eq_zero] at h2
    rw [h1, ← h2]
  rw [hee] at hz1 hz2
  refine ⟨e, he, Subring.mem_center_iff.2 fun a => ?_, hact⟩
  have h1 := hz1 a
  have h2 := hz2 a
  rw [mul_sub, mul_one, sub_eq_zero] at h1
  rw [sub_mul, one_mul, sub_mul, sub_eq_zero] at h2
  rw [h1, h2]

/-- A central idempotent is determined by the cell modules on which it is the identity. -/
theorem eq_of_rightActs [Finite Λ] {X : Set Λ} {e f : A} (he : IsIdempotentElem e)
    (hec : e ∈ Subring.center A) (hf : IsIdempotentElem f) (hfc : f ∈ Subring.center A)
    (hX : D.RightActs e X) (hX' : D.RightActs f X) : e = f := by
  have key : ∀ {e f : A}, IsIdempotentElem e → e ∈ Subring.center A → IsIdempotentElem f →
      f ∈ Subring.center A → D.RightActs e X → D.RightActs f X → e = e * f := by
    intro e f he hec hf hfc hX hX'
    have hcomm : ∀ a, a * f = f * a := Subring.mem_center_iff.1 hfc
    have hid : (e * (1 - f)) * (e * (1 - f)) = e * (1 - f) := by
      have h1 : (1 - f) * e = e * (1 - f) := by rw [sub_mul, mul_sub, one_mul, mul_one, hcomm]
      calc (e * (1 - f)) * (e * (1 - f)) = e * ((1 - f) * e) * (1 - f) := by noncomm_ring
        _ = (e * e) * ((1 - f) * (1 - f)) := by rw [h1]; noncomm_ring
        _ = e * (1 - f) := by rw [he.eq, hf.one_sub.eq]
    have := D.eq_zero_of_layers (LinearMap.mulRight R (e * (1 - f)))
      (fun a => by simp only [LinearMap.mulRight_apply]; rw [mul_assoc, hid])
      (fun l s t => D.c_mul_mem_above (fun x => by
        rw [op_mul, mul_smul, op_sub, op_one, sub_smul, one_smul]
        by_cases hl : l ∈ X
        · rw [hX'.1 l hl, sub_self]
        · rw [hX.2 l hl, smul_zero, sub_zero]) s t) 1
    rw [LinearMap.mulRight_apply, one_mul, mul_sub, mul_one, sub_eq_zero] at this
    exact this
  have h1 := key he hec hf hfc hX hX'
  have h2 := key hf hfc he hec hX' hX
  rw [h1, Subring.mem_center_iff.1 hfc e, ← h2]

/-- **The centre acts on a cell module by scalars.** -/
theorem exists_scalar {z : A} (hz : z ∈ Subring.center A) (l : Λ) :
    ∃ r : R, ∀ x : D.Cell l, op z • x = r • x := by
  rcases isEmpty_or_nonempty (T l) with hT | ⟨⟨s⟩⟩
  · exact ⟨0, fun x => funext fun t => hT.elim t⟩
  obtain ⟨r, hr⟩ := (D.corollary_2_3 l).1 s z
  have hcoeff : ∀ t v : T l, D.coeff t z v = if v = t then r s else 0 := by
    intro t v
    have h1 := D.coord_sub (s := s) (t := v) (hr t)
    rw [← Subring.mem_center_iff.1 hz, D.coord_sum_col] at h1
    have h2 := D.coord_sub (s := s) (t := v) (D.mul_sub_mem s t z)
    rw [D.coord_sum_row, if_pos rfl] at h2
    rw [← h2, h1]
    simp only [eq_comm]
  refine ⟨r s, fun x => ?_⟩
  funext v
  rw [op_smul_apply]
  simp only [hcoeff, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  exact mul_comm _ _

/-- Over a ring without non-trivial idempotents a central idempotent is the identity or zero on
each cell module. -/
theorem smul_eq_self_or_zero (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1) {e : A}
    (he : IsIdempotentElem e) (hec : e ∈ Subring.center A) (l : Λ) :
    (∀ x : D.Cell l, op e • x = x) ∨ ∀ x : D.Cell l, op e • x = 0 := by
  rcases isEmpty_or_nonempty (T l) with hT | ⟨⟨t⟩⟩
  · exact Or.inr fun x => funext fun t => hT.elim t
  obtain ⟨r, hr⟩ := D.exists_scalar hec l
  have h1 : r * r = r := by
    have h2 : op e • op e • D.e t = op e • D.e t := by rw [smul_smul, ← op_mul, he.eq]
    rw [hr, hr, smul_smul] at h2
    have h3 := congrFun h2 t
    change (r * r) * (D.e t : T l → R) t = r * (D.e t : T l → R) t at h3
    simpa [e_apply] using h3
  rcases hR r h1 with rfl | rfl
  · exact Or.inr fun x => by rw [hr, zero_smul]
  · exact Or.inl fun x => by rw [hr, one_smul]

/-- **Mathas (1999), Theorem 2.21** (Graham and Lehrer). Let `A` be a cellular algebra with a
finite poset of cells, over a commutative ring `R` whose only idempotents are `0 ≠ 1`; for example
a field, which is the source's case. Let `λ` and `μ` be cells with non-empty index sets, so that
their cell modules are not zero. Then `λ` and `μ` are linked if and only if `C^λ` and `C^μ` are in
the same block.
Cited result: hecke-alg#theorem:2.21 -/
theorem theorem_2_21 [Finite Λ] [Nontrivial R] (hR : ∀ r : R, r * r = r → r = 0 ∨ r = 1)
    [Nonempty (T l)] [Nonempty (T m)] :
    D.Linked l m ↔ SameBlock A (D.Cell l) (D.Cell m) := by
  have hnz : ∀ {k : Λ}, Nonempty (T k) → ∃ x : D.Cell k, x ≠ 0 := fun ⟨t⟩ =>
    ⟨D.e t, fun h => one_ne_zero (α := R) (by
      have := congrFun h t
      rwa [e_apply, if_pos rfl] at this)⟩
  -- the central idempotent of the linkage class of `λ`
  have hcl : ∀ j k, j ∈ {k | D.Linked l k} → k ∉ {k | D.Linked l k} →
      ¬ CommonFactor Aᵐᵒᵖ (D.Cell j) (D.Cell k) := fun j k hj hk h => hk (hj.tail h)
  obtain ⟨e, he, hec, hact⟩ := D.exists_central hcl
  obtain ⟨x, hx⟩ := hnz (k := l) ‹_›
  have hxe : op e • x = x := hact.1 l Relation.ReflTransGen.refl x
  constructor
  · intro hlm
    refine ⟨e, ⟨he, hec, fun h0 => hx ?_, fun f hf hfc hfe => ?_⟩, hact.1 l .refl, hact.1 m hlm⟩
    · rw [← hxe, h0, op_zero, zero_smul]
    -- `f` acts in the same way on all linked cell modules
    have hconst : ∀ j k, CommonFactor Aᵐᵒᵖ (D.Cell j) (D.Cell k) →
        (∀ x : D.Cell j, op f • x = x) → ∀ x : D.Cell k, op f • x = x := by
      rintro j k ⟨I, hI, h1, h2⟩ hj
      refine (D.smul_eq_self_or_zero hR hf hfc k).resolve_right fun hk => ?_
      haveI := IsSimpleModule.nontrivial Aᵐᵒᵖ (Aᵐᵒᵖ ⧸ I)
      obtain ⟨z, hz⟩ := exists_ne (0 : Aᵐᵒᵖ ⧸ I)
      exact hz (by rw [← h1.smul_eq_self hj z, h2.smul_eq_zero hk z])
    have hprop : ∀ j k, D.Linked j k → (∀ x : D.Cell j, op f • x = x) →
        ∀ x : D.Cell k, op f • x = x := by
      intro j k hjk hj
      induction hjk with
      | refl => exact hj
      | tail _ h ih => exact hconst _ _ h ih
    have hout : ∀ k ∉ {k | D.Linked l k}, ∀ x : D.Cell k, op f • x = 0 := fun k hk x => by
      rw [← hfe, op_mul, mul_smul]
      have : f * e = e * f := Subring.mem_center_iff.1 hec f
      rw [← mul_smul, ← op_mul, this, op_mul, mul_smul, hact.2 k hk, smul_zero]
    rcases D.smul_eq_self_or_zero hR hf hfc l with h1 | h0
    · exact Or.inr (D.eq_of_rightActs hf hfc he hec ⟨fun k hk => hprop l k hk h1, hout⟩ hact)
    · refine Or.inl (D.eq_of_rightActs (X := ∅) hf hfc (IsIdempotentElem.zero) (Subring.zero_mem _)
        ⟨fun k hk => hk.elim, fun k _ => ?_⟩
        ⟨fun k hk => hk.elim, fun k _ x => by rw [op_zero, zero_smul]⟩)
      by_cases hk : D.Linked l k
      · refine (D.smul_eq_self_or_zero hR hf hfc k).resolve_left fun h => hx ?_
        rw [← hprop k l (Linked.symm D hk) h x, h0]
      · exact hout k hk
  · rintro ⟨g, ⟨hg, hgc, -, hprim⟩, hgl, hgm⟩
    by_contra hlm
    have hcomm : g * e = e * g := Subring.mem_center_iff.1 hec g
    have h1 : e * g = 0 ∨ e * g = g := by
      refine hprim _ ?_ (Subring.mul_mem _ hec hgc) (by rw [mul_assoc, hg.eq])
      exact IsIdempotentElem.mul_of_commute hcomm.symm he hg
    rcases h1 with h0 | h1
    · refine hx ?_
      have : op (e * g) • x = x := by rw [op_mul, mul_smul, hxe, hgl]
      rw [← this, h0, op_zero, zero_smul]
    · obtain ⟨y, hy⟩ := hnz (k := m) ‹_›
      refine hy ?_
      rw [← hgm y, ← h1, op_mul, mul_smul, hact.2 m hlm, smul_zero]

end CellularBasis

end MathlibExt.CellularAlgebra
