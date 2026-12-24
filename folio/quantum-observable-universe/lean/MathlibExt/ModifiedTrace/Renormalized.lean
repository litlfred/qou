import MathlibExt.ModifiedTrace.ClosedGraph
import MathlibExt.ModifiedTrace.ModifiedDimension
import Mathlib.Algebra.Module.BigOperators

/-!
# The modified trace of a simple ambidextrous object

`modifiedTrace d₀ hs hJ` is the modified trace of a simple ambidextrous object `J`, normalised by `d₀`,
with values in the ring of fractions of the ground ring. It is defined on every object that `J` presents
with a denominator that is not a zero divisor.

* `modifiedTrace_inClass`: on `V ∈ A(J)` it is `d_J(V) ⟨f⟩`;
* `modifiedTrace_ideal`: its values on the ideal `I(J)`;
* `trR_eq_modifiedTrace`: the ordinary trace is `dim J` times the modified trace, up to `d₀`.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

universe v u w

namespace RibbonTrace

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C]
  {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]

variable (R) in
/-- `J` presents `X` with a denominator that is not a zero divisor. -/
def IsPresented (J X : C) : Prop :=
  ∃ s : nonZeroDivisors R, Nonempty (Presentation R J X s)

variable {K : Type w} [CommRing K] [Algebra R K] [IsFractionRing R K]

/-- The quotient of the trace by the denominator is cyclic, for any two presentations. -/
theorem Presentation.mk'_tr_comm {J X Y : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    {s t : nonZeroDivisors R} (P : Presentation R J X s) (Q : Presentation R J Y t)
    (u : X ⟶ Y) (v : Y ⟶ X) :
    IsLocalization.mk' K (P.tr hs (u ≫ v)) s = IsLocalization.mk' K (Q.tr hs (v ≫ u)) t :=
  IsLocalization.mk'_eq_of_eq (P.tr_comp_comm hs hJ Q u v).symm

/-- The quotient of the trace by the denominator does not depend on the presentation. -/
theorem Presentation.mk'_tr_eq {J X : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    {s t : nonZeroDivisors R} (P : Presentation R J X s) (Q : Presentation R J X t)
    (f : X ⟶ X) :
    IsLocalization.mk' K (P.tr hs f) s = IsLocalization.mk' K (Q.tr hs f) t := by
  have := Presentation.mk'_tr_comm (K := K) hs hJ P Q f (𝟙 _)
  rwa [Category.comp_id, Category.id_comp] at this

/-- **The modified trace of a simple ambidextrous object `J`**, normalised by `d₀`. -/
noncomputable def modifiedTrace (d₀ : K) {J : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J) :
    ModifiedTrace C K where
  mem := IsPresented R J
  mem_retract h a b e := h.imp fun _ P => P.map fun P => P.retract a b e
  mem_tensorRight h W := h.imp fun _ P => P.map fun P => P.tensorRight W
  tr h f := d₀ * IsLocalization.mk' K (h.choose_spec.some.tr hs f) h.choose
  tr_comm hX hY u v :=
    congrArg (d₀ * ·) (Presentation.mk'_tr_comm hs hJ hX.choose_spec.some hY.choose_spec.some u v)
  tr_ptrR {X W} hX f := by
    rw [← Presentation.tr_tensorRight]
    exact congrArg (d₀ * ·)
      (Presentation.mk'_tr_eq hs hJ _ (hX.choose_spec.some.tensorRight W) f)

/-- The modified trace can be computed from any presentation. -/
theorem modifiedTrace_eq (d₀ : K) {J X : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    {s : nonZeroDivisors R} (P : Presentation R J X s) (h : (modifiedTrace d₀ hs hJ).mem X)
    (f : X ⟶ X) :
    (modifiedTrace d₀ hs hJ).tr h f = d₀ * IsLocalization.mk' K (P.tr hs f) s :=
  congrArg (d₀ * ·) (Presentation.mk'_tr_eq hs hJ h.choose_spec.some P f)

/-- The modified trace is additive. -/
theorem modifiedTrace_sum (d₀ : K) {J X : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    (h : (modifiedTrace d₀ hs hJ).mem X) {ι : Type*} (S : Finset ι) (f : ι → (X ⟶ X)) :
    (modifiedTrace d₀ hs hJ).tr h (∑ i ∈ S, f i) =
      ∑ i ∈ S, (modifiedTrace d₀ hs hJ).tr h (f i) := by
  let φ : (X ⟶ X) →+ K := AddMonoidHom.mk' (fun f => (modifiedTrace d₀ hs hJ).tr h f) (by
    intro f g
    show d₀ * _ = d₀ * _ + d₀ * _
    rw [Presentation.tr_add, ← mul_add]
    refine congrArg (d₀ * ·) (IsLocalization.mk'_eq_iff_eq_mul.2 ?_)
    rw [map_add, add_mul, IsLocalization.mk'_spec, IsLocalization.mk'_spec])
  exact map_sum φ f S

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- The class `A(J)` lies in the domain of the modified trace. -/
theorem InClass.mem {J V : C} {hs : IsSimpleObj R J} (hV : InClass hs V) : IsPresented R J V :=
  ⟨⟨_, hV.regular⟩, ⟨.circle (sPrime_smul J hV.simple).symm⟩⟩

/-- On `V ∈ A(J)` the modified trace is the modified dimension times the bracket. -/
theorem modifiedTrace_inClass (d₀ : K) {J V : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    (hV : InClass hs V) (h : (modifiedTrace d₀ hs hJ).mem V) (f : V ⟶ V) :
    (modifiedTrace d₀ hs hJ).tr h f =
      modDim d₀ hs hV * algebraMap R K (hV.simple.bracket f) := by
  rw [modifiedTrace_eq d₀ hs hJ (s := ⟨_, hV.regular⟩)
    (.circle (sPrime_smul J hV.simple).symm) h, modDim]
  conv_lhs => rw [← hV.simple.bracket_smul f, Presentation.tr_circle]
  rw [mul_assoc, mul_comm (IsLocalization.mk' K _ _), IsLocalization.mul_mk'_eq_mk'_of_mul]
  rfl

/-- **The ideal `I(J)`**: objects `W` whose identity is a finite sum of maps
`W ⟶ Uᵢ ⊗ Vᵢ ⟶ W` with `Uᵢ ∈ A(J)`. -/
structure IdealDecomposition {J : C} (hs : IsSimpleObj R J) (W : C) where
  /-- The number of terms. -/
  n : ℕ
  /-- The objects of `A(J)`. -/
  U : Fin n → C
  /-- The complementary objects. -/
  V : Fin n → C
  inClass : ∀ i, InClass hs (U i)
  /-- The maps out of `W`. -/
  f : ∀ i, W ⟶ U i ⊗ V i
  /-- The maps back. -/
  g : ∀ i, U i ⊗ V i ⟶ W
  sum_eq : ∑ i, f i ≫ g i = 𝟙 W

/-- `J` presents every object of `I(J)`. -/
theorem IdealDecomposition.mem {J W : C} {hs : IsSimpleObj R J} (D : IdealDecomposition hs W) :
    IsPresented R J W := by
  refine ⟨∏ i, ⟨_, (D.inClass i).regular⟩, ⟨?_⟩⟩
  have P := Presentation.ofSum (fun i => D.U i ⊗ D.V i) _
    (fun i => (Presentation.circle (sPrime_smul J (D.inClass i).simple).symm).tensorRight (D.V i))
    D.f D.g D.sum_eq
  simpa using P

/-- The modified trace on `I(J)`, computed from a decomposition of the identity. -/
theorem modifiedTrace_ideal (d₀ : K) {J W : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    (D : IdealDecomposition hs W) (h : (modifiedTrace d₀ hs hJ).mem W) (T : W ⟶ W) :
    (modifiedTrace d₀ hs hJ).tr h T = ∑ i, modDim d₀ hs (D.inClass i) *
      algebraMap R K ((D.inClass i).simple.bracket (ptrR (D.g i ≫ T ≫ D.f i))) := by
  have e : T = ∑ i, D.f i ≫ (D.g i ≫ T) := by
    simp only [← Category.assoc, ← Preadditive.sum_comp, D.sum_eq, Category.id_comp]
  conv_lhs => rw [e, modifiedTrace_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hU : (modifiedTrace d₀ hs hJ).mem (D.U i) := (D.inClass i).mem
  rw [(modifiedTrace d₀ hs hJ).tr_comm h ((modifiedTrace d₀ hs hJ).mem_tensorRight hU _),
    (modifiedTrace d₀ hs hJ).tr_ptrR hU, modifiedTrace_inClass d₀ hs hJ (D.inClass i), Category.assoc]

/-- The ordinary trace and the modified trace: `d₀ tr f = dim J · t(f)`. -/
theorem trR_eq_modifiedTrace (h1 : IsSimpleObj R (𝟙_ C)) (d₀ : K) {J X : C}
    (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J) (h : (modifiedTrace d₀ hs hJ).mem X)
    (f : X ⟶ X) : d₀ * algebraMap R K (h1.bracket (trR f)) =
      algebraMap R K (dimScalar h1 J) * (modifiedTrace d₀ hs hJ).tr h f := by
  obtain ⟨s, ⟨P⟩⟩ := id h
  have key : (s : R) • trR f = P.tr hs f • dimR J := by
    have e : (s : R) • f = ∑ i, P.p i ≫ (P.q i ≫ f) := by
      simp only [← Category.assoc, ← Preadditive.sum_comp, P.sum_eq]; simp
    let φ : (X ⟶ X) →+ (𝟙_ C ⟶ 𝟙_ C) := AddMonoidHom.mk' trR trR_add
    rw [← trR_smul, e]
    show φ _ = _
    rw [map_sum, Presentation.tr, Finset.sum_smul]
    refine Finset.sum_congr rfl fun i _ => ?_
    show trR _ = hs.bracket (ptrR _) • dimR J
    rw [trR_comp_comm, ← trR_eq_bracket_smul, trR_ptrR, Category.assoc]
  have key2 := congrArg (fun x => algebraMap R K (h1.bracket x)) key
  simp only [h1.bracket_smul', map_mul] at key2
  rw [modifiedTrace_eq d₀ hs hJ P h]
  refine (IsLocalization.map_units K s).mul_right_cancel ?_
  have m := IsLocalization.mk'_spec K (P.tr hs f) s
  simp only [dimScalar]
  linear_combination d₀ * key2 - algebraMap R K (h1.bracket (dimR J)) * d₀ * m

end RibbonTrace
end MathlibExt
