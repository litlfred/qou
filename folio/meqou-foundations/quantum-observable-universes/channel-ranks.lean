import MathlibExt.QuantumSL2.CrossingChannels
import MathlibExt.QuantumSL2.KauffmanSquare
import QOU.BraidsAndKnots.WeakDoubletRankNaturality
import QOU.MassTheory.BridgeALoopValue

/-!
# The ranks of the two channels of the crossing

LaTeX label: `thm:channel-ranks`
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module Functor.LaxMonoidal Functor.OplaxMonoidal MathlibExt.QuantumSL2 MathlibExt.FormChannels

namespace QOU.QuantumObservableUniverses

universe v₁ u₁ u

/-- **The channels of a self-dual object.** Let `F` be a monoidal functor from a braided category to the modules over a commutative
ring `R`, let `F X` be free of rank `n ≥ 1`, and let `X` have a coform and a form that satisfy one snake identity. The kernel of
the form is free of rank `n² - 1`, and the span of the coform is free of rank one. If the image of the braiding is
`a + s (form ≫ coform)` with `a s = 1` and loop value `δ`, then the eigenspace of `a` is the kernel of the form. If `δ` is not a
zero divisor, then the eigenspace of `a + s δ` is the span of the coform, and the two meet in zero. They span everything exactly
if `δ` is a unit. -/
theorem channels_of_self_dual {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) {n : ℕ} [NeZero n] (b : Basis (Fin n) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X)
    (ev : X ⊗ X ⟶ 𝟙_ C) (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X) :
    (Nonempty (Basis (Fin (n ^ 2 - 1)) R (LinearMap.ker (formMap F X ev))) ∧
      Nonempty (Basis (Fin 1) R (Submodule.span R {coformVec F X coev}))) ∧
    ∀ a s δ : R, a * s = 1 → fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev) →
      formMap F X ev (coformVec F X coev) = δ →
      LinearMap.ker (endMap F X (β_ X X).hom - a • LinearMap.id) = LinearMap.ker (formMap F X ev) ∧
      (δ ∈ nonZeroDivisors R →
        LinearMap.ker (endMap F X (β_ X X).hom - (a + s * δ) • LinearMap.id) = Submodule.span R {coformVec F X coev} ∧
          LinearMap.ker (formMap F X ev) ⊓ Submodule.span R {coformVec F X coev} = ⊥) ∧
      (LinearMap.ker (formMap F X ev) ⊔ Submodule.span R {coformVec F X coev} = ⊤ ↔ IsUnit δ) :=
  ⟨exists_channel_bases F X b coev ev h, fun _ _ _ h1 h2 h3 => channels_eq_eigenspaces F X b coev ev h _ h1 h2 h3⟩

/-- For the ranks `n² - 1` and `1` the condition on the ranks holds only for `n = 2`. -/
theorem rankNaturality_iff {n : ℕ} : BraidsAndKnots.WeakDoublet.RankNaturality n (n ^ 2 - 1) 1 ↔ n = 2 :=
  ⟨fun h => h.dim_eq_two, by rintro rfl; exact inferInstanceAs (BraidsAndKnots.WeakDoublet.RankNaturality 2 3 1)⟩

open MassTheory.BridgeALoopValue in
/-- **The channel ranks of the fundamental object are three and one.** Let `Q` be a two-strand chiral quantum observable universe
over a commutative ring, and let the fibre of its fundamental object be free of rank `n`. Then `n = 2`, the kernel of the volume
form is free of rank three, and the span of the coform is free of rank one. If `δ² - 4` is not a zero divisor for the loop value
`δ`, then there are `a` and `s` with `a s = 1` such that the eigenspace of `a` for the braiding is the kernel of the volume form.
If also `δ` is not a zero divisor, then the eigenspace of `-s³` is the span of the coform, and the two meet in zero. They span
everything exactly if `δ` is a unit. -/
theorem channel_ranks {R : Type u} [CommRing R] (Q : QuantumObservableUniverse.{u₁, v₁, u} R) (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreMonoidal
    let e := formMap Q.fibreFunctor Q.fundamentalObj (Q.exteriorSquareProj ≫ Q.volumeIso.hom)
    let w := coformVec Q.fibreFunctor Q.fundamentalObj Q.coform
    let B := endMap Q.fibreFunctor Q.fundamentalObj (β_ Q.fundamentalObj Q.fundamentalObj).hom
    n = 2 ∧ Nonempty (Basis (Fin 3) R (LinearMap.ker e)) ∧ Nonempty (Basis (Fin 1) R (Submodule.span R {w})) ∧
      (Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R → ∃ a s : R, a * s = 1 ∧
        LinearMap.ker (B - a • LinearMap.id) = LinearMap.ker e ∧
        (Q.loopScalar ∈ nonZeroDivisors R → LinearMap.ker (B - (-s ^ 3) • LinearMap.id) = Submodule.span R {w} ∧
          LinearMap.ker e ⊓ Submodule.span R {w} = ⊥) ∧
        (LinearMap.ker e ⊔ Submodule.span R {w} = ⊤ ↔ IsUnit Q.loopScalar)) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  intro e w B
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  obtain ⟨⟨h1, h2⟩, h3⟩ := channels_of_self_dual Q.fibreFunctor Q.fundamentalObj b Q.coform _ Q.coform_snake_left
  refine ⟨rfl, h1, h2, fun h4 => ?_⟩
  obtain ⟨a, s, has, hs⟩ := crossingInSpan_of_loopScalar Q hχ b h4
  have hE : fibreEnd Q.fibreFunctor Q.fundamentalObj (β_ Q.fundamentalObj Q.fundamentalObj).hom = a • 𝟙 _ +
      s • fibreEnd Q.fibreFunctor Q.fundamentalObj ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform) := by
    refine (congrArg (fibreEnd Q.fibreFunctor Q.fundamentalObj) hs).trans ?_
    simp only [fibreEnd, Functor.map_add, Functor.map_smul, CategoryTheory.Functor.map_id, Preadditive.add_comp,
      Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Functor.Monoidal.μ_δ]
  have hw : e w = Q.loopScalar := by
    have h5 : fibreCoform Q.fibreFunctor Q.fundamentalObj Q.coform ≫
        fibreForm Q.fibreFunctor Q.fundamentalObj (Q.exteriorSquareProj ≫ Q.volumeIso.hom) =
        ε Q.fibreFunctor ≫ Q.fibreFunctor.map (Q.coform ≫ Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ η Q.fibreFunctor := by
      simp [fibreCoform, fibreForm]
    exact congrArg (fun φ => φ.hom (1 : R)) h5
  have hd : a + s * Q.loopScalar = -s ^ 3 := by
    have h6 := (mul_eq_one_of_braiding Q.fibreFunctor Q.fundamentalObj b Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom) (by
      have h0 := Q.coform_snake_left
      rw [Iso.inv_comp_eq, Category.comp_id, ← Category.assoc, ← Category.assoc, ← Iso.eq_comp_inv, Category.assoc] at h0
      exact h0) (by rw [fibreForm_comp_fibreCoform]; exact hE)).2
    have h7 : Q.loopScalar = -(a ^ 2 + s ^ 2) := by
      have h8 := congrArg (fun φ => φ.hom (1 : R)) h6
      refine Eq.trans ?_ (h8.trans (mul_one _))
      rfl
    rw [h7]
    linear_combination -a * has
  have h9 := h3 a s _ has hE hw
  rw [hd] at h9
  exact ⟨a, s, has, h9⟩

open QFaithfulWitness QFaithfulWitness.CartanCat

/-- One vector of weight zero and one of weight one. With the braiding `(-1) ^ (weight pairing)` the first is even and the second
is odd. -/
def superWt : Fin 2 → Wt := ![0, ((1, 0), 0)]

/-- The object with one even and one odd basis vector. -/
noncomputable abbrev superObj (R : Type u) [CommRing R] : CartanCat R (-1) := mkBasisObj (-1) superWt

set_option backward.isDefEq.respectTransparency false in
theorem superBraid (R : Type u) [CommRing R] (i j : Fin 2) :
    endMap (fibreFunctorC R (-1)) (superObj R) (β_ (superObj R) (superObj R)).hom (TensorProduct.tmul R (eb i) (eb j)) =
      (if i = 1 ∧ j = 1 then (-1 : R) else 1) • TensorProduct.tmul R (eb j) (eb i) := by
  refine (braidRaw_eb_tmul (R := R) (-1) superWt superWt i j).trans ?_
  congr 1
  fin_cases i <;> fin_cases j <;> simp [superWt, lorentzForm]

/-- The flip with a sign on `e₁ ⊗ e₁` squares to the identity, and its two eigenspaces are free of rank two. -/
theorem signed_flip_channels {R : Type u} [CommRing R] (h2 : IsUnit (2 : R))
    (B : TensorProduct R (Fin 2 → R) (Fin 2 → R) →ₗ[R] TensorProduct R (Fin 2 → R) (Fin 2 → R))
    (hB : ∀ i j, B (TensorProduct.tmul R (eb i) (eb j)) = (if i = 1 ∧ j = 1 then (-1 : R) else 1) • TensorProduct.tmul R (eb j) (eb i)) :
    B ∘ₗ B = LinearMap.id ∧ Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (1 : R) • LinearMap.id))) ∧
      Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (-1 : R) • LinearMap.id))) := by
  let b : Basis (Fin 2) R (Fin 2 → R) := Pi.basisFun R (Fin 2)
  have hb : ∀ i, b i = eb i := fun i => Pi.basisFun_apply R (Fin 2) i
  let t : Fin 2 → Fin 2 → TensorProduct R (Fin 2 → R) (Fin 2 → R) := fun i j => TensorProduct.tmul R (eb i) (eb j)
  let v : Fin 2 ⊕ Fin 2 → TensorProduct R (Fin 2 → R) (Fin 2 → R) :=
    Sum.elim ![t 0 0, t 0 1 + t 1 0] ![t 1 1, t 0 1 - t 1 0]
  obtain ⟨d, hd⟩ := h2
  have hd' : ((d⁻¹ : Rˣ) : R) * 2 = 1 := by rw [← hd]; exact d.inv_mul
  have hspan : ⊤ ≤ Submodule.span R (Set.range v) := by
    rw [← (b.tensorProduct b).span_eq, Submodule.span_le]
    rintro _ ⟨⟨i, j⟩, rfl⟩
    rw [Basis.tensorProduct_apply, hb, hb]
    have m0 : t 0 0 ∈ Submodule.span R (Set.range v) := Submodule.subset_span ⟨.inl 0, rfl⟩
    have m1 : t 0 1 + t 1 0 ∈ Submodule.span R (Set.range v) := Submodule.subset_span ⟨.inl 1, rfl⟩
    have m2 : t 1 1 ∈ Submodule.span R (Set.range v) := Submodule.subset_span ⟨.inr 0, rfl⟩
    have m3 : t 0 1 - t 1 0 ∈ Submodule.span R (Set.range v) := Submodule.subset_span ⟨.inr 1, rfl⟩
    have e1 : t 0 1 = ((d⁻¹ : Rˣ) : R) • ((t 0 1 + t 1 0) + (t 0 1 - t 1 0)) := by
      rw [add_add_sub_cancel, ← two_smul R, smul_smul, hd', one_smul]
    have e2 : t 1 0 = ((d⁻¹ : Rˣ) : R) • ((t 0 1 + t 1 0) - (t 0 1 - t 1 0)) := by
      rw [add_sub_sub_cancel, ← two_smul R, smul_smul, hd', one_smul]
    have m4 : t 0 1 ∈ Submodule.span R (Set.range v) := by
      rw [e1]; exact Submodule.smul_mem _ _ (Submodule.add_mem _ m1 m3)
    have m5 : t 1 0 ∈ Submodule.span R (Set.range v) := by
      rw [e2]; exact Submodule.smul_mem _ _ (Submodule.sub_mem _ m1 m3)
    fin_cases i <;> fin_cases j
    exacts [m0, m4, m5, m2]
  let b₀ : Basis (Fin 2 ⊕ Fin 2) R (TensorProduct R (Fin 2 → R) (Fin 2 → R)) :=
    (b.tensorProduct b).reindex (Fintype.equivOfCardEq (by simp))
  have hsurj : Function.Surjective (b₀.constr R v) := by
    rw [← LinearMap.range_eq_top, Basis.constr_range]
    exact top_le_iff.1 hspan
  haveI : Module.Finite R (TensorProduct R (Fin 2 → R) (Fin 2 → R)) := .of_basis b₀
  let c : Basis (Fin 2 ⊕ Fin 2) R (TensorProduct R (Fin 2 → R) (Fin 2 → R)) :=
    b₀.map (LinearEquiv.ofBijective _ ⟨OrzechProperty.injective_of_surjective_endomorphism _ hsurj, hsurj⟩)
  have hc : ∀ i, c i = v i := fun i => (Basis.map_apply _ _ _).trans (b₀.constr_basis R v i)
  have x1 : ∀ i, B (c (.inl i)) = (1 : R) • c (.inl i) := fun i => by
    rw [hc]
    fin_cases i
    · exact (hB 0 0).trans (by simp [v, t])
    · refine (B.map_add (t 0 1) (t 1 0)).trans ?_
      rw [show B (t 0 1) = _ from hB 0 1, show B (t 1 0) = _ from hB 1 0]
      simp [v, t, add_comm]
  have x2 : ∀ i, B (c (.inr i)) = (-1 : R) • c (.inr i) := fun i => by
    rw [hc]
    fin_cases i
    · exact (hB 1 1).trans (congrArg (· • t 1 1) (if_pos ⟨rfl, rfl⟩))
    · refine (B.map_sub (t 0 1) (t 1 0)).trans ?_
      rw [show B (t 0 1) = _ from hB 0 1, show B (t 1 0) = _ from hB 1 0, if_neg (by decide), if_neg (by decide)]
      change (1 : R) • t 1 0 - (1 : R) • t 0 1 = (-1 : R) • (t 0 1 - t 1 0)
      module
  have hsq : B ∘ₗ B = LinearMap.id := by
    refine c.ext fun i => ?_
    rcases i with i | i
    · rw [LinearMap.comp_apply, x1, one_smul, x1, one_smul, LinearMap.id_apply]
    · rw [LinearMap.comp_apply, x2, map_smul, x2, smul_smul, neg_one_mul, neg_neg, one_smul, LinearMap.id_apply]
  have h3 : (-1 : R) - 1 ∈ nonZeroDivisors R := by
    rw [show (-1 : R) - 1 = -(d : R) by rw [hd]; ring]
    exact (d.isUnit.neg).mem_nonZeroDivisors
  have h4 : (1 : R) - -1 ∈ nonZeroDivisors R := by
    rw [show (1 : R) - -1 = d by rw [hd]; ring]
    exact d.isUnit.mem_nonZeroDivisors
  let c' : Basis (Fin 2 ⊕ Fin 2) R (TensorProduct R (Fin 2 → R) (Fin 2 → R)) := c.reindex (Equiv.sumComm _ _)
  have h5 : Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (1 : R) • LinearMap.id))) := exists_eigen_basis c B x1 x2 h3
  have h6 : Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (-1 : R) • LinearMap.id))) := by
    refine exists_eigen_basis c' B (y := 1) (fun i => ?_) (fun i => ?_) h4
    · have h7 : c' (.inl i) = c (.inr i) := c.reindex_apply _ _
      rw [h7, x2]
    · have h7 : c' (.inr i) = c (.inl i) := c.reindex_apply _ _
      rw [h7, x1]
  exact ⟨hsq, h5, h6⟩

/-- **The condition on the ranks fails in general.** Let `2` be a unit of `R`. In the weight modules with the braiding
`(-1) ^ (weight pairing)` take the object with one even and one odd basis vector. Its fibre has rank two, the square of its braiding
is the identity, and the eigenspaces of `1` and `-1` are free of rank two. So the ranks satisfy `s + r = n²` but not `s - r = n`. -/
theorem channel_ranks_super (R : Type u) [CommRing R] (h2 : IsUnit (2 : R)) :
    let B := endMap (fibreFunctorC R (-1)) (superObj R) (β_ (superObj R) (superObj R)).hom
    Nonempty (Basis (Fin 2) R ((fibreFunctorC R (-1)).obj (superObj R))) ∧ B ∘ₗ B = LinearMap.id ∧
      Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (1 : R) • LinearMap.id))) ∧
      Nonempty (Basis (Fin 2) R (LinearMap.ker (B - (-1 : R) • LinearMap.id))) ∧
      ¬ BraidsAndKnots.WeakDoublet.RankNaturality 2 2 2 := by
  obtain ⟨h3, h4, h5⟩ := signed_flip_channels h2 _ (superBraid R)
  refine ⟨⟨Pi.basisFun R (Fin 2)⟩, h3, h4, h5, fun h => ?_⟩
  have := h.signed
  norm_num at this

open MassTheory.BridgeALoopValue in
/-- **The channel ranks**, every item of `prop:channel-ranks`: items 1 and 2 for a self-dual object with a
free fibre, and item 3 for the fundamental object of a quantum observable universe. -/
theorem channel_ranks_items :
    (∀ {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
    (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C) {n : ℕ} [NeZero n] (b : Basis (Fin n) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X)
    (ev : X ⊗ X ⟶ 𝟙_ C) (h : (λ_ X).inv ≫ coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev ≫ (ρ_ X).hom = 𝟙 X),
    (Nonempty (Basis (Fin (n ^ 2 - 1)) R (LinearMap.ker (formMap F X ev))) ∧
      Nonempty (Basis (Fin 1) R (Submodule.span R {coformVec F X coev}))) ∧
    ∀ a s δ : R, a * s = 1 → fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev) →
      formMap F X ev (coformVec F X coev) = δ →
      LinearMap.ker (endMap F X (β_ X X).hom - a • LinearMap.id) = LinearMap.ker (formMap F X ev) ∧
      (δ ∈ nonZeroDivisors R →
        LinearMap.ker (endMap F X (β_ X X).hom - (a + s * δ) • LinearMap.id) = Submodule.span R {coformVec F X coev} ∧
          LinearMap.ker (formMap F X ev) ⊓ Submodule.span R {coformVec F X coev} = ⊥) ∧
      (LinearMap.ker (formMap F X ev) ⊔ Submodule.span R {coformVec F X coev} = ⊤ ↔ IsUnit δ)) ∧
    (∀ {R : Type u} [CommRing R] (Q : QuantumObservableUniverse.{u₁, v₁, u} R) (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)),
    letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreMonoidal
    let e := formMap Q.fibreFunctor Q.fundamentalObj (Q.exteriorSquareProj ≫ Q.volumeIso.hom)
    let w := coformVec Q.fibreFunctor Q.fundamentalObj Q.coform
    let B := endMap Q.fibreFunctor Q.fundamentalObj (β_ Q.fundamentalObj Q.fundamentalObj).hom
    n = 2 ∧ Nonempty (Basis (Fin 3) R (LinearMap.ker e)) ∧ Nonempty (Basis (Fin 1) R (Submodule.span R {w})) ∧
      (Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R → ∃ a s : R, a * s = 1 ∧
        LinearMap.ker (B - a • LinearMap.id) = LinearMap.ker e ∧
        (Q.loopScalar ∈ nonZeroDivisors R → LinearMap.ker (B - (-s ^ 3) • LinearMap.id) = Submodule.span R {w} ∧
          LinearMap.ker e ⊓ Submodule.span R {w} = ⊥) ∧
        (LinearMap.ker e ⊔ Submodule.span R {w} = ⊤ ↔ IsUnit Q.loopScalar))) :=
  ⟨@channels_of_self_dual, @channel_ranks⟩

end QOU.QuantumObservableUniverses
