import UGB.GrobnerShirshov.CompositionDiamond
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# Recognising a Gröbner–Shirshov basis from a model of the quotient

Let `Σ` be a rewriting system with unit leading coefficients over a commutative ring `k`, and let
`A` be a `k`-algebra with elements `φ g`, one for each generator, that satisfy every relation of
`Σ`. Evaluation of words then gives a `k`-linear map `k⟨G⟩ / (Σ) → A` (`quotEval`). If the values
in `A` of the normal-form monomials are linearly independent, then so are their classes in the
quotient, and the Composition–Diamond lemma says that `Σ` is a Gröbner–Shirshov basis
(`isGrobnerShirshovBasis_of_model`). No composition has to be examined.

## References

- L. A. Bokut, Y. Chen, Y. Li, *Gröbner–Shirshov bases for categories*,
  arXiv:1101.1563, Theorem 4.4.
-/

namespace UGB.GrobnerShirshov.NFBasis

open UGB.GrobnerShirshov AlgElement Diamond

universe u v w

variable {G : Type u} [DecidableEq G] {k : Type v} [CommRing k]
variable {ord : AdmissibleOrder G} {sys : RewritingSystem G k}
variable {A : Type w} [Ring A] [Algebra k A] (φ : G → A)

/-- The value of an element of the free algebra when each generator `g` is replaced by `φ g`. -/
noncomputable def evalAlg (f : AlgElement G k) : A :=
  MonoidAlgebra.lift k A (FreeMonoid G) (FreeMonoid.lift φ) (toMA f)

omit [DecidableEq G] in
/-- The value of a word is the product of the values of its letters. -/
theorem lift_ofW (m : Monomial G) :
    MonoidAlgebra.lift k A (FreeMonoid G) (FreeMonoid.lift φ) (ofW m) = (m.map φ).prod := by
  rw [ofW, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_apply, FreeMonoid.toList_ofList]

theorem toMA_ofTerms (L : List (Monomial G × k)) :
    toMA (ofTerms L) = (L.map fun t => t.2 • (ofW t.1 : MA G k)).sum := by
  induction L with
  | nil => exact toMA_ext fun m => by rw [toMA_apply]; rfl
  | cons t L ih =>
    rw [List.map_cons, List.sum_cons, ← ih]
    refine toMA_ext fun m => ?_
    rw [MonoidAlgebra.coeff_add, MonoidAlgebra.coeff_smul, Finsupp.add_apply, Finsupp.smul_apply, toMA_apply, toMA_apply,
      ofW_apply, smul_eq_mul]
    simp only [ofTerms_coeff, List.filter_cons, decide_eq_true_eq]
    split_ifs <;> simp

/-- The value of an element given as a list of terms. -/
theorem evalAlg_ofTerms (L : List (Monomial G × k)) :
    evalAlg φ (ofTerms L) = (L.map fun t => t.2 • (t.1.map φ).prod).sum := by
  rw [evalAlg, toMA_ofTerms, map_list_sum, List.map_map]
  refine congrArg List.sum (List.map_congr_left fun t _ => ?_)
  simp only [Function.comp_apply, map_smul, lift_ofW]

theorem evalAlg_contextMul (a b : Monomial G) (f : AlgElement G k) :
    evalAlg φ (contextMul a f b) = (a.map φ).prod * evalAlg φ f * (b.map φ).prod := by
  rw [evalAlg, toMA_contextMul, map_mul, map_mul, lift_ofW, lift_ofW, evalAlg]

/-- Evaluation as a linear map on `k⟨G⟩`. -/
noncomputable def evalL : FreeAlg G k →ₗ[k] A where
  toFun x := Quotient.liftOn x (evalAlg φ) fun _ _ h => by
    rw [evalAlg, evalAlg, toMA_eq_of_ceq h]
  map_add' x y := by
    induction x using Quotient.inductionOn with
    | h f => induction y using Quotient.inductionOn with
      | h g =>
        show evalAlg φ (add f g) = evalAlg φ f + evalAlg φ g
        rw [evalAlg, toMA_add, map_add, evalAlg, evalAlg]
  map_smul' c x := by
    induction x using Quotient.inductionOn with
    | h f =>
      show evalAlg φ (smul c f) = c • evalAlg φ f
      rw [evalAlg, toMA_smul, map_smul, evalAlg]

@[simp] theorem evalL_mk (f : AlgElement G k) : evalL φ (FreeAlg.mk f) = evalAlg φ f := rfl

/-- Evaluation kills the ideal when the relations hold in `A`. -/
theorem ideal_le_ker_evalL (h : ∀ r ∈ sys.rules, evalAlg φ r.relation = 0) :
    systemIdeal sys ≤ LinearMap.ker (evalL φ) := by
  refine Submodule.span_le.mpr ?_
  rintro _ ⟨r, hr, a, b, rfl⟩
  show evalAlg φ _ = 0
  rw [evalAlg_contextMul, h r hr, mul_zero, zero_mul]

/-- **Evaluation on the quotient** `k⟨G⟩ / (Σ) → A`, for a model `A` of the relations. -/
noncomputable def quotEval (h : ∀ r ∈ sys.rules, evalAlg φ r.relation = 0) :
    QuotAlg sys →ₗ[k] A :=
  (systemIdeal sys).liftQ (evalL φ) (ideal_le_ker_evalL φ h)

variable [DecidableEq k]

theorem evalAlg_single (m : Monomial G) :
    evalAlg φ (AlgElement.single m (1 : k)) = (m.map φ).prod := by
  have e : toMA (AlgElement.single m (1 : k)) = ofW m := toMA_ext fun m' => by
    rw [toMA_apply, ofW_apply]
    by_cases h : m = m'
    · subst h; rw [if_pos rfl]; exact single_coeff_self _ _
    · rw [if_neg h]; exact single_coeff_of_ne _ (Ne.symm h)
  rw [evalAlg, e, lift_ofW]

theorem quotEval_nfVec (h : ∀ r ∈ sys.rules, evalAlg φ r.relation = 0)
    (i : {m : Monomial G // NormalFormMonomial ord sys m}) :
    quotEval φ h (nfVec i) = (i.1.map φ).prod :=
  evalAlg_single (k := k) φ i.1

/-- **A model recognises a Gröbner–Shirshov basis.** If the relations of `Σ` hold in an algebra
`A` in which the values of the normal-form monomials are linearly independent, then `Σ` is a
Gröbner–Shirshov basis. -/
theorem isGrobnerShirshovBasis_of_model (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord))
    (h : ∀ r ∈ sys.rules, evalAlg φ r.relation = 0)
    (hind : LinearIndependent k
      fun i : {m : Monomial G // NormalFormMonomial ord sys m} => (i.1.map φ).prod) :
    IsGrobnerShirshovBasis G k ord sys := by
  refine ((compositionDiamond_tfae hlc).out 1 4).mpr ?_
  refine LinearIndependent.of_comp (quotEval φ h) ?_
  have e : (quotEval φ h) ∘ (nfVec (ord := ord) (sys := sys)) =
      fun i => (i.1.map φ).prod := funext fun i => quotEval_nfVec φ h i
  rwa [e]

end UGB.GrobnerShirshov.NFBasis
