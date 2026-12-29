import MathlibExt.TripleChains

/-!
# Relative Mayer–Vietoris, on elements

Let `P₀ ≤ P ≤ R ≤ T` and `P₀ ≤ P' ≤ R` be subcomplexes of the chains of an affine simplicial set,
over any commutative ring, such that `P/P₀ → R/P'` is a quasi-isomorphism (excision: for a space,
`P`, `P'` the chains of two open sets, `P₀` those of their intersection and `R` those of their
union). The exact sequence
`H_{i+1}(T/R) → H_i(T/P₀) → H_i(T/P) × H_i(T/P') → H_i(T/R)` then has two halves:

* `eq_zero_of_restrict`: if `H_{i+1}(T/R) = 0`, a class of `H_i(T/P₀)` that restricts to `0` in
  `H_i(T/P)` and in `H_i(T/P')` is `0`;
* `exists_glue`: classes of `H_{i+1}(T/P)` and `H_{i+1}(T/P')` with equal image in `H_{i+1}(T/R)`
  come from one class of `H_{i+1}(T/P₀)`.

**Why.** The triples `P₀ ≤ P ≤ T` and `P' ≤ R ≤ T` have long exact sequences, the inclusions map the
first to the second, and every third map of the ladder, `H(P/P₀) → H(R/P')`, is an isomorphism. A
class killed in `H_i(T/P)` comes from `H_i(P/P₀) ≅ H_i(R/P')`; there it is a boundary from
`H_{i+1}(T/R)`. For gluing, the obstruction to lifting `α` from `T/P` to `T/P₀` is its boundary in
`H_i(P/P₀) ≅ H_i(R/P')`, which is the boundary of the common image in `T/R`, and that image lifts to
`T/P'`; the lift of `α` is then corrected by a class from `P/P₀`, which does not change `α`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RelativeMayerVietoris

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.MayerVietorisChains
  MathlibExt.RelativeChains MathlibExt.TripleChains

universe u

variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}}

/-- Inclusion of subcomplexes is transitive. -/
theorem leT {P Q R : SubCpx k Y} (h : Le P Q) (h' : Le Q R) : Le P R := fun n => (h n).trans (h' n)

section functoriality

variable {P Q P' Q' P'' Q'' : SubCpx k Y}

/-- The map of relative homology induced by `P ≤ P'`, `Q ≤ Q'`. -/
abbrev relH (hP : Le P P') (hQ : Le Q Q') (i : ℕ) :
    (relCpx P Q).homology i ⟶ (relCpx P' Q').homology i :=
  HomologicalComplex.homologyMap (relMap hP hQ) i

theorem relH_relH (hP : Le P P') (hQ : Le Q Q') (hP' : Le P' P'') (hQ' : Le Q' Q'') (i : ℕ)
    (x : (relCpx P Q).homology i) :
    relH hP' hQ' i (relH hP hQ i x) = relH (leT hP hP') (leT hQ hQ') i x := by
  rw [← ConcreteCategory.comp_apply, ← HomologicalComplex.homologyMap_comp, relMap_comp]

theorem relMap_refl (P Q : SubCpx k Y) : relMap (le_refl' P) (le_refl' Q) = 𝟙 (relCpx P Q) := by
  ext n : 1
  refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
  induction y using Submodule.Quotient.induction_on with
  | H x => rfl

theorem relH_refl (P Q : SubCpx k Y) (i : ℕ) (x : (relCpx P Q).homology i) :
    relH (le_refl' P) (le_refl' Q) i x = x := by
  rw [relH, relMap_refl, HomologicalComplex.homologyMap_id]
  rfl

end functoriality

variable {P₀ P P' R T : SubCpx k Y} (h₀ : Le P₀ P) (h₀' : Le P₀ P') (hR : Le P R) (hR' : Le P' R)
  (hT : Le R T)

/-- The map from the triple `P₀ ≤ P ≤ T` to the triple `P' ≤ R ≤ T`. -/
def ladder : tripleSC h₀ (leT hR hT) ⟶ tripleSC hR' hT where
  τ₁ := relMap h₀' hR
  τ₂ := relMap h₀' (le_refl' T)
  τ₃ := relMap hR (le_refl' T)
  comm₁₂ := (relMap_comp h₀' hR (le_refl' P') hT).trans
    (relMap_comp (le_refl' P₀) (leT hR hT) h₀' (le_refl' T)).symm
  comm₂₃ := (relMap_comp h₀' (le_refl' T) hR' (le_refl' T)).trans
    (relMap_comp h₀ (le_refl' T) hR (le_refl' T)).symm

variable [hq : QuasiIso (relMap h₀' hR)]

include hR' hT hq in
/-- **Relative Mayer–Vietoris, injectivity.** If `H_{i+1}(T/R) = 0`, a class of `H_i(T/P₀)` that
vanishes in `H_i(T/P)` and in `H_i(T/P')` vanishes. -/
theorem eq_zero_of_restrict {i : ℕ} (hz : ∀ z : (relCpx R T).homology (i + 1), z = 0)
    (x : (relCpx P₀ T).homology i) (hx : relH h₀ (le_refl' T) i x = 0)
    (hx' : relH h₀' (le_refl' T) i x = 0) : x = 0 := by
  have h₁ := tripleSC_shortExact h₀ (leT hR hT)
  have h₂ := tripleSC_shortExact hR' hT
  obtain ⟨y, rfl⟩ := (ShortComplex.moduleCat_exact_iff _).1 (h₁.homology_exact₂ i) x hx
  have hy : relH (le_refl' P') hT i (relH h₀' hR i y) = 0 := by
    refine (relH_relH _ _ _ _ i y).trans ?_
    exact (relH_relH (le_refl' P₀) (leT hR hT) h₀' (le_refl' T) i y).symm.trans hx'
  obtain ⟨z, hzy⟩ := (ShortComplex.moduleCat_exact_iff _).1
    (h₂.homology_exact₁ (i + 1) i rfl) _ hy
  replace hzy := ((congrArg _ (hz z)).trans (map_zero _)).symm.trans hzy
  have : y = 0 := (ConcreteCategory.bijective_of_isIso
    (HomologicalComplex.homologyMap (relMap h₀' hR) i)).1 (hzy.symm.trans (map_zero _).symm)
  exact (congrArg _ this).trans (map_zero _)

include hR' hT hq in
/-- **Relative Mayer–Vietoris, gluing.** Classes `α ∈ H_{i+1}(T/P)` and `β ∈ H_{i+1}(T/P')` with the
same image in `H_{i+1}(T/R)` are the restrictions of one class of `H_{i+1}(T/P₀)`. -/
theorem exists_glue {i : ℕ} (α : (relCpx P T).homology (i + 1)) (β : (relCpx P' T).homology (i + 1))
    (h : relH hR (le_refl' T) (i + 1) α = relH hR' (le_refl' T) (i + 1) β) :
    ∃ γ : (relCpx P₀ T).homology (i + 1),
      relH h₀ (le_refl' T) (i + 1) γ = α ∧ relH h₀' (le_refl' T) (i + 1) γ = β := by
  have h₁ := tripleSC_shortExact h₀ (leT hR hT)
  have h₂ := tripleSC_shortExact hR' hT
  have hδβ : h₂.δ (i + 1) i rfl (relH hR' (le_refl' T) (i + 1) β) = 0 :=
    (ShortComplex.moduleCat_zero_apply (ShortComplex.mk _ _ (h₂.comp_δ (i + 1) i rfl)) β)
  have hδα : h₁.δ (i + 1) i rfl α = 0 := by
    refine (ConcreteCategory.bijective_of_isIso
      (HomologicalComplex.homologyMap (relMap h₀' hR) i)).1 ?_
    refine Eq.trans ?_ (map_zero _).symm
    have hn := ConcreteCategory.congr_hom (HomologicalComplex.HomologySequence.δ_naturality
      (ladder h₀ h₀' hR hR' hT) h₁ h₂ (i + 1) i rfl) α
    exact (ConcreteCategory.comp_apply _ _ α).symm.trans <| hn.trans <|
      (ConcreteCategory.comp_apply _ _ α).trans ((congrArg _ h).trans hδβ)
  obtain ⟨γ, hγ'⟩ : ∃ γ : (relCpx P₀ T).homology (i + 1), relH h₀ (le_refl' T) (i + 1) γ = α :=
    (ShortComplex.moduleCat_exact_iff _).1 (h₁.homology_exact₃ (i + 1) i rfl) α hδα
  have hd : relH hR' (le_refl' T) (i + 1) (relH h₀' (le_refl' T) (i + 1) γ - β) = 0 := by
    rw [map_sub, ← h, ← hγ', relH_relH, relH_relH, sub_self]
  obtain ⟨w, hw⟩ := (ShortComplex.moduleCat_exact_iff _).1 (h₂.homology_exact₂ (i + 1)) _ hd
  obtain ⟨y, rfl⟩ := (ConcreteCategory.bijective_of_isIso
    (HomologicalComplex.homologyMap (relMap h₀' hR) (i + 1))).2 w
  refine ⟨γ - relH (le_refl' P₀) (leT hR hT) (i + 1) y, ?_, ?_⟩
  · rw [map_sub, hγ']
    have : relH h₀ (le_refl' T) (i + 1) (relH (le_refl' P₀) (leT hR hT) (i + 1) y) = 0 :=
      ShortComplex.moduleCat_zero_apply (ShortComplex.mk _ _
        ((HomologicalComplex.homologyMap_comp _ _ _).symm.trans
          ((congrArg (HomologicalComplex.homologyMap · (i + 1))
            (tripleSC h₀ (leT hR hT)).zero).trans
              (HomologicalComplex.homologyMap_zero _ _ _)))) y
    rw [this, sub_zero]
  · have hw' : relH (le_refl' P') hT (i + 1) (relH h₀' hR (i + 1) y) =
        relH h₀' (le_refl' T) (i + 1) γ - β := hw
    rw [relH_relH] at hw'
    rw [map_sub, relH_relH]
    exact (congrArg (relH h₀' (le_refl' T) (i + 1) γ - ·) hw').trans (sub_sub_cancel _ _)

end MathlibExt.RelativeMayerVietoris

end
