import MathlibExt.InternalEndFrobenius
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# The forms on a tower of strands that are compatible with adding a strand

`V` is an object with a two-sided dual `V'` in a monoidal category, and `strands V n = V ⊗ ⋯ ⊗ V`.
The object `strands V n ⊗ costrands V' n` is a Frobenius algebra
(`MathlibExt.InternalEndFrobenius`), and its counit closes the `n` strands.

A family of forms `λ n` on these algebras is *compatible with adding a strand* if `λ (n + 1)` closes
the last strand with some form `κ n` and then the first `n` strands with `λ n`.  If the only
endomorphisms of `V` are the scalars, every `κ n` is a multiple of the cap (`exists_smul_cap`), and
if every `κ n` is one, the family is a scalar multiple of the counits (`exists_smul_capN`).  If moreover every `λ n` takes the value `1` on the unit, then
`d ^ n • λ n (name f)` is the trace of `f`, where `d` is the trace of the identity of `V`
(`pow_smul_name_comp`).  So there is no freedom in the choice of the form.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

universe v u w

namespace MathlibExt.InternalEndFrobenius

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Trace

variable {W U : C} (W' U' : C) [ExactPairing W W'] [ExactPairing W' W] [ExactPairing U U']
  [ExactPairing U' U]

/-- The duality `W ⊗ U ⊣ U' ⊗ W'`, with the cups nested. -/
@[reducible] noncomputable def tensorDual' : ExactPairing (W ⊗ U) (U' ⊗ W') :=
  tensorExactPairing W W' U U'

/-- The trace of an endomorphism of `W ⊗ U` closes `U` and then `W`. -/
theorem closedTrace_tensor (f : W ⊗ U ⟶ W ⊗ U) :
    @closedTrace C _ _ (W ⊗ U) (U' ⊗ W') (tensorDual' W' U') (tensorDual W' U') f =
      η_ W W' ⊗≫ (W ◁ η_ U U' ⊗≫ f ▷ U' ⊗≫ W ◁ ε_ U' U) ▷ W' ⊗≫ ε_ W' W := by
  show (η_ W W' ⊗≫ W ◁ η_ U U' ▷ W' ⊗≫ 𝟙 _) ≫ f ▷ (U' ⊗ W') ≫
    (𝟙 _ ⊗≫ W ◁ ε_ U' U ▷ W' ⊗≫ ε_ W' W) = _
  monoidal

/-- If the closed strand `U` has the scalar `d` as its trace, adding it multiplies a trace by
`d`. -/
theorem closedTrace_whiskerRight {R : Type w} [CommRing R] [Preadditive C] [Linear R C]
    [MonoidalPreadditive C] [MonoidalLinear R C] {d : R} (hd : closedTrace U' (𝟙 U) = d • 𝟙 _)
    (f : W ⟶ W) :
    @closedTrace C _ _ (W ⊗ U) (U' ⊗ W') (tensorDual' W' U') (tensorDual W' U') (f ▷ U) =
      d • closedTrace W' f := by
  rw [closedTrace_tensor]
  have h : W ◁ η_ U U' ⊗≫ (f ▷ U) ▷ U' ⊗≫ W ◁ ε_ U' U =
      f ▷ 𝟙_ C ≫ W ◁ closedTrace U' (𝟙 U) := by
    unfold closedTrace
    calc _ = (W ◁ η_ U U' ≫ f ▷ (U ⊗ U')) ⊗≫ W ◁ ε_ U' U := by monoidal
      _ = _ := by rw [whisker_exchange, id_whiskerRight, Category.id_comp]; monoidal
  rw [h, hd]
  simp only [MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Linear.comp_smul, Category.comp_id,
    MonoidalLinear.smul_whiskerRight, Linear.smul_comp, monoidalComp]
  congr 1
  unfold closedTrace
  monoidal

end Trace

/-! ### The tower -/

section Tower

variable (V V' : C)

/-- `n` strands. -/
def strands : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => strands n ⊗ V

/-- The dual of `n` strands, in the reverse order. -/
def costrands : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => V' ⊗ costrands n

variable [ExactPairing V V'] [ExactPairing V' V]

noncomputable instance pairN : ∀ n, ExactPairing (strands V n) (costrands V' n)
  | 0 => inferInstanceAs (ExactPairing (𝟙_ C) (𝟙_ C))
  | n + 1 => letI := pairN n; tensorExactPairing (strands V n) (costrands V' n) V V'

noncomputable instance pairN' : ∀ n, ExactPairing (costrands V' n) (strands V n)
  | 0 => inferInstanceAs (ExactPairing (𝟙_ C) (𝟙_ C))
  | n + 1 => letI := pairN' n; tensorExactPairing V' V (costrands V' n) (strands V n)

variable {R : Type w} [CommRing R] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C]

omit [ExactPairing V V'] in
/-- If `V` has only scalar endomorphisms, every morphism `V ⊗ V' ⟶ 𝟙` is a multiple of the cap. -/
theorem exists_smul_cap (hV : ∀ k : V ⟶ V, ∃ c : R, k = c • 𝟙 V) (l : V ⊗ V' ⟶ 𝟙_ C) :
    ∃ c : R, l = c • ε_ V' V := by
  obtain ⟨g, rfl⟩ := (formEquiv V').surjective l
  obtain ⟨c, rfl⟩ := hV g
  refine ⟨c, ?_⟩
  show (c • 𝟙 V) ▷ V' ≫ ε_ V' V = _
  rw [MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp, Category.id_comp]

omit [ExactPairing V V'] in
/-- **A family of forms compatible with adding a strand is a scalar multiple of the traces**, when
the last strand is always closed by a multiple of the cap. -/
theorem exists_smul_capN
    (l : ∀ n, strands V n ⊗ costrands V' n ⟶ 𝟙_ C) (k : ℕ → (V ⊗ V' ⟶ 𝟙_ C))
    (hk : ∀ n, ∃ c : R, k n = c • ε_ V' V)
    (h0 : ∃ c : R, l 0 = c • ε_ (costrands V' 0) (strands V 0))
    (h : ∀ n, l (n + 1) = nest (W := strands V n) (costrands V' n) V' (l n) (k n)) (n : ℕ) :
    ∃ c : R, l n = c • ε_ (costrands V' n) (strands V n) := by
  induction n with
  | zero => exact h0
  | succ n ih =>
    obtain ⟨c, hc⟩ := ih
    obtain ⟨e, he⟩ := hk n
    refine ⟨c * e, ?_⟩
    have h1 : l n = form (costrands V' n) (c • 𝟙 (strands V n)) := by
      rw [hc, form, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp,
        Category.id_comp]
    have h2 : k n = form V' (e • 𝟙 V) := by
      rw [he, form, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp,
        Category.id_comp]
    rw [h, h1, h2, nest_form]
    show ((c • 𝟙 (strands V n)) ⊗ₘ (e • 𝟙 V)) ▷ _ ≫ ε_ (costrands V' (n + 1)) (strands V (n + 1)) = _
    rw [tensorHom_def, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
      id_whiskerRight, whiskerLeft_id, Linear.smul_comp, Linear.comp_smul, Category.comp_id,
      smul_smul, MonoidalLinear.smul_whiskerRight, id_whiskerRight]
    erw [Linear.smul_comp, Category.id_comp]
    rfl

/-- The trace of the identity of `n` strands is the `n`-th power of that of one strand. -/
theorem closedTrace_id_strands {d : R} (hd : closedTrace V' (𝟙 V) = d • 𝟙 _) (n : ℕ) :
    closedTrace (costrands V' n) (𝟙 (strands V n)) = d ^ n • 𝟙 _ := by
  induction n with
  | zero =>
    show (ρ_ (𝟙_ C)).inv ≫ 𝟙 (𝟙_ C) ▷ 𝟙_ C ≫ (ρ_ (𝟙_ C)).hom = _
    simp
  | succ n ih =>
    have := closedTrace_whiskerRight (W := strands V n) (costrands V' n) V' hd (𝟙 _)
    rw [ih, smul_smul, ← pow_succ', id_whiskerRight] at this
    exact this

/-- **The normalised compatible form is the trace.**  If the forms `l n` are compatible with adding
a strand, each time closed by a multiple of the cap, and take the value `1` on the units, then
`d ^ n` times the value of `l n` on the name of `f` is the trace of `f`, where `d` is the trace of
the identity of `V`. -/
theorem pow_smul_name_comp
    (l : ∀ n, strands V n ⊗ costrands V' n ⟶ 𝟙_ C) (k : ℕ → (V ⊗ V' ⟶ 𝟙_ C))
    (hk : ∀ n, ∃ c : R, k n = c • ε_ V' V)
    (h : ∀ n, l (n + 1) = nest (W := strands V n) (costrands V' n) V' (l n) (k n))
    (h1 : ∀ n, η_ (strands V n) (costrands V' n) ≫ l n = 𝟙 _)
    {d : R} (hd : closedTrace V' (𝟙 V) = d • 𝟙 _) (n : ℕ) (f : strands V n ⟶ strands V n) :
    d ^ n • (name (costrands V' n) f ≫ l n) = closedTrace (costrands V' n) f := by
  have h0 : l 0 = (1 : R) • ε_ (costrands V' 0) (strands V 0) := by
    have := h1 0
    change (ρ_ (𝟙_ C)).inv ≫ l 0 = 𝟙 _ at this
    rw [one_smul]
    exact (Iso.inv_comp_eq _).mp this |>.trans (Category.comp_id _)
  obtain ⟨c, hc⟩ := exists_smul_capN V V' l k hk ⟨1, h0⟩ h n
  have hu : (c * d ^ n) • 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) := by
    rw [mul_smul, ← closedTrace_id_strands V V' hd, ← h1 n, hc, closedTrace, id_whiskerRight,
      Category.id_comp, Linear.comp_smul]
  rw [hc, Linear.comp_smul, smul_smul, mul_comm, name_counit]
  conv_rhs => rw [← Category.comp_id (closedTrace _ f), ← hu, Linear.comp_smul, Category.comp_id]

end Tower

/-! ### The statement of the page -/

/-- **On `W ⊗ W'` the mass is the trace.**
1. `W ⊗ W'` is an algebra with unit the cup and a coalgebra with counit the cap, and the two satisfy
   the Frobenius relation.
2. The endomorphisms of `W` are the points of `W ⊗ W'`, and composition is the product.
3. The integrand of the counit is the identity, and the mass of the name of `f` is the trace of `f`.
4. The forms on `W ⊗ W'` are those of the endomorphisms `g` of `W`; the form of `g` takes the name
   of `f` to the trace of `f ≫ g`, and its pairing is perfect exactly when `g` is an isomorphism. -/
theorem mass_is_trace (W W' : C) [ExactPairing W W'] [ExactPairing W' W] :
    (∃ (M : MonObj (W ⊗ W')) (N : ComonObj (W ⊗ W')),
      M.one = η_ W W' ∧ M.mul = mul W W' ∧ N.counit = ε_ W' W ∧ N.comul = comul W W' ∧
      mul W W' ≫ comul W W' = comul W W' ▷ (W ⊗ W') ≫ (α_ _ _ _).hom ≫ (W ⊗ W') ◁ mul W W' ∧
      mul W W' ≫ comul W W' =
        (W ⊗ W') ◁ comul W W' ≫ (α_ _ _ _).inv ≫ mul W W' ▷ (W ⊗ W')) ∧
    (Function.Bijective (name W' : (W ⟶ W) → _) ∧ ∀ f g : W ⟶ W,
      (λ_ (𝟙_ C)).inv ≫ (name W' f ⊗ₘ name W' g) ≫ mul W W' = name W' (g ≫ f)) ∧
    (comul W W' ≫ ε_ W' W ▷ (W ⊗ W') ≫ (λ_ _).hom = 𝟙 _ ∧ ∀ f : W ⟶ W,
      name W' f ≫ (comul W W' ≫ ε_ W' W ▷ (W ⊗ W') ≫ (λ_ _).hom) ≫ ε_ W' W =
        η_ W W' ≫ f ▷ W' ≫ ε_ W' W) ∧
    (Function.Bijective (form W' : (W ⟶ W) → _) ∧
      (∀ f g : W ⟶ W, name W' f ≫ form W' g = closedTrace W' (f ≫ g)) ∧
      ∀ g : W ⟶ W, (∃ p : ExactPairing (W ⊗ W') (W ⊗ W'), p.evaluation' = mul W W' ≫ form W' g) ↔
        IsIso g) :=
  ⟨⟨monObj W W', comonObj W W', rfl, rfl, rfl, rfl, frobenius_right W W', frobenius_left W W'⟩,
    ⟨(nameEquiv W').bijective, name_mul W'⟩,
    ⟨by rw [← form_id, integrand_form, id_whiskerRight], mass_name W'⟩,
    ⟨(formEquiv W').bijective, name_form W', isPerfect_form_iff W'⟩⟩

/-- **The mass on an inner endomorphism algebra is the closed trace**, and no other normalised
family of forms is compatible with adding a strand: the items of `mass_is_trace` for every object
with a two-sided dual, and `pow_smul_name_comp` for every tower of strands. -/
theorem mass_is_closed_trace {R : Type w} [CommRing R] [Preadditive C] [Linear R C]
    [MonoidalPreadditive C] [MonoidalLinear R C] :
    (∀ (W W' : C) [ExactPairing W W'] [ExactPairing W' W],
      ((∃ (M : MonObj (W ⊗ W')) (N : ComonObj (W ⊗ W')),
        M.one = η_ W W' ∧ M.mul = mul W W' ∧ N.counit = ε_ W' W ∧ N.comul = comul W W' ∧
        mul W W' ≫ comul W W' = comul W W' ▷ (W ⊗ W') ≫ (α_ _ _ _).hom ≫ (W ⊗ W') ◁ mul W W' ∧
        mul W W' ≫ comul W W' =
          (W ⊗ W') ◁ comul W W' ≫ (α_ _ _ _).inv ≫ mul W W' ▷ (W ⊗ W')) ∧
      (Function.Bijective (name W' : (W ⟶ W) → _) ∧ ∀ f g : W ⟶ W,
        (λ_ (𝟙_ C)).inv ≫ (name W' f ⊗ₘ name W' g) ≫ mul W W' = name W' (g ≫ f)) ∧
      (comul W W' ≫ ε_ W' W ▷ (W ⊗ W') ≫ (λ_ _).hom = 𝟙 _ ∧ ∀ f : W ⟶ W,
        name W' f ≫ (comul W W' ≫ ε_ W' W ▷ (W ⊗ W') ≫ (λ_ _).hom) ≫ ε_ W' W =
          η_ W W' ≫ f ▷ W' ≫ ε_ W' W) ∧
      (Function.Bijective (form W' : (W ⟶ W) → _) ∧
        (∀ f g : W ⟶ W, name W' f ≫ form W' g = closedTrace W' (f ≫ g)) ∧
        ∀ g : W ⟶ W, (∃ p : ExactPairing (W ⊗ W') (W ⊗ W'), p.evaluation' = mul W W' ≫ form W' g) ↔
          IsIso g))) ∧
    (∀ (V V' : C) [ExactPairing V V'] [ExactPairing V' V], (∀ k : V ⟶ V, ∃ c : R, k = c • 𝟙 V) →
      ∀ l : V ⊗ V' ⟶ 𝟙_ C, ∃ c : R, l = c • ε_ V' V) ∧
    (∀ (V V' : C) [ExactPairing V V'] [ExactPairing V' V]
      (l : ∀ n, strands V n ⊗ costrands V' n ⟶ 𝟙_ C) (k : ℕ → (V ⊗ V' ⟶ 𝟙_ C)),
        (∀ n, ∃ c : R, k n = c • ε_ V' V) →
        (∀ n, l (n + 1) = nest (W := strands V n) (costrands V' n) V' (l n) (k n)) →
        (∀ n, η_ (strands V n) (costrands V' n) ≫ l n = 𝟙 _) →
        ∀ d : R, closedTrace V' (𝟙 V) = d • 𝟙 _ → ∀ (n : ℕ) (f : strands V n ⟶ strands V n),
          d ^ n • (name (costrands V' n) f ≫ l n) = closedTrace (costrands V' n) f) :=
  ⟨fun W W' _ _ => mass_is_trace W W', fun V V' _ _ hV => exists_smul_cap V V' hV,
    fun V V' _ _ l k hk h h1 _ hd n f => pow_smul_name_comp V V' l k hk h h1 hd n f⟩

end MathlibExt.InternalEndFrobenius
