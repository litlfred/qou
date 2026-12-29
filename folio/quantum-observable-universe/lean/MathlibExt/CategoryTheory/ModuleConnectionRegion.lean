import MathlibExt.CategoryTheory.ModuleConnection

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A connection cannot link a region to its complement

`d : A ⟶ A ⊗ Ω` satisfies the two-sided Leibniz rule, with functions moved past one-forms by the
braiding. A **region** of `A` is an idempotent `p : A ⟶ A` linear on both sides: it cuts a two-sided
direct summand out of `A`, as the indicator function of a set of sites does. We prove `d` commutes
with `p`, and that every module connection commutes with the matching projection of the module.
So the Reeb term `P` has no matrix element between a region and its complement.

The argument uses no division, no associativity, and no linear structure beyond additivity.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ModuleConnection

open CategoryTheory MonoidalCategory

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C]

/-- A **region** of a unital algebra object: an idempotent endomorphism linear on both sides. -/
structure Region (A : UnitalAlgebra C) where
  /-- The projection onto the region. -/
  proj : A.obj ⟶ A.obj
  /-- It is idempotent. -/
  idem : proj ≫ proj = proj
  /-- `p(a)·b = p(a·b)`. -/
  left_lin : proj ▷ A.obj ≫ A.mul = A.mul ≫ proj
  /-- `a·p(b) = p(a·b)`. -/
  right_lin : A.obj ◁ proj ≫ A.mul = A.mul ≫ proj

/-- The **part of a module over a region**: an endomorphism `pE` of `E` with
`p(a)·s = pE(a·s) = a·pE(s)`. -/
structure RegionOn {A : UnitalAlgebra C} (S : Region A) (E : LeftModule A) where
  /-- The projection of the module onto its part over the region. -/
  proj : E.obj ⟶ E.obj
  /-- `p(a)·s = pE(a·s)`. -/
  left_lin : S.proj ▷ E.obj ≫ E.act = E.act ≫ proj
  /-- `a·pE(s) = pE(a·s)`. -/
  right_lin : A.obj ◁ proj ≫ E.act = E.act ≫ proj

variable {A : UnitalAlgebra C} {Ω : C}

/-- `d'(a)·s`, projected: `(p ∘ d')(a)·s = pE(d'(a)·s)`. -/
lemma leibnizD_comp_proj {S : Region A} {E : LeftModule A} (T : RegionOn S E)
    (d : A.obj ⟶ A.obj ⊗ Ω) :
    leibnizD (d ≫ S.proj ▷ Ω) E = leibnizD d E ≫ T.proj ▷ Ω := by
  have h : S.proj ▷ E.obj ▷ Ω ≫ E.act ▷ Ω = E.act ▷ Ω ≫ T.proj ▷ Ω := by
    rw [← comp_whiskerRight, T.left_lin, comp_whiskerRight]
  simp only [leibnizD, comp_whiskerRight, Category.assoc, ← h]
  simp only [← associator_inv_naturality_left_assoc, whisker_exchange_assoc,
    associator_naturality_left_assoc]

/-- `d(a)·pE(s) = pE(d(a)·s)`: the projection passes the one-form by naturality of the braiding. -/
lemma whiskerLeft_leibnizD {S : Region A} {E : LeftModule A} (T : RegionOn S E)
    (d : A.obj ⟶ A.obj ⊗ Ω) :
    A.obj ◁ T.proj ≫ leibnizD d E = leibnizD d E ≫ T.proj ▷ Ω := by
  have h : (A.obj ◁ T.proj) ▷ Ω ≫ E.act ▷ Ω = E.act ▷ Ω ≫ T.proj ▷ Ω := by
    rw [← comp_whiskerRight, T.right_lin, comp_whiskerRight]
  simp only [leibnizD, Category.assoc, ← h]
  rw [whisker_exchange_assoc, associator_naturality_right_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, BraidedCategory.braiding_naturality_right,
    MonoidalCategory.whiskerLeft_comp_assoc, associator_inv_naturality_middle_assoc]

/-- `p(a)·∇(s) = pE(a·∇(s))`. -/
lemma whiskerRight_leibnizN {S : Region A} {E : LeftModule A} (T : RegionOn S E)
    (n : E.obj ⟶ E.obj ⊗ Ω) :
    S.proj ▷ E.obj ≫ leibnizN E n = leibnizN E n ≫ T.proj ▷ Ω := by
  have h : S.proj ▷ E.obj ▷ Ω ≫ E.act ▷ Ω = E.act ▷ Ω ≫ T.proj ▷ Ω := by
    rw [← comp_whiskerRight, T.left_lin, comp_whiskerRight]
  simp only [leibnizN, Category.assoc, ← h]
  rw [← whisker_exchange_assoc, associator_inv_naturality_left_assoc]

/-- `a·(pE ∘ n)(s) = pE(a·n(s))`. -/
lemma leibnizN_comp_proj {S : Region A} {E : LeftModule A} (T : RegionOn S E)
    (n : E.obj ⟶ E.obj ⊗ Ω) :
    leibnizN E (n ≫ T.proj ▷ Ω) = leibnizN E n ≫ T.proj ▷ Ω := by
  have h : (A.obj ◁ T.proj) ▷ Ω ≫ E.act ▷ Ω = E.act ▷ Ω ≫ T.proj ▷ Ω := by
    rw [← comp_whiskerRight, T.right_lin, comp_whiskerRight]
  simp only [leibnizN, MonoidalCategory.whiskerLeft_comp, Category.assoc, ← h]
  rw [associator_inv_naturality_middle_assoc]

/-- The action of a module is a split epimorphism: `s = 1·s`. -/
lemma cancel_act (E : LeftModule A) {X : C} {f g : E.obj ⟶ X} (h : E.act ≫ f = E.act ≫ g) :
    f = g := by
  have := congrArg (fun t => (λ_ E.obj).inv ≫ A.one ▷ E.obj ≫ t) h
  simpa [reassoc_of% E.one_act] using this

/-- A region, seen as the part of the regular module over itself. -/
def Region.regular (S : Region A) : RegionOn S A.regular :=
  ⟨S.proj, S.left_lin, S.right_lin⟩

/-- The two-sided rule on `A` in one line: with `F = d ∘ p - p ∘ d`, each of `d(p(a)·b)`,
`d(a·p(b))` and `d(p(a)·p(b))` computes `F(a·b)`, and the three agree only if `F = 0`.

**A derivation commutes with every region**: `d(p(a)) = p(d(a))`. -/
theorem Region.proj_comp_of_isDerivation (S : Region A) {d : A.obj ⟶ A.obj ⊗ Ω}
    (h : IsDerivation d) : S.proj ≫ d = d ≫ S.proj ▷ Ω := by
  let D (t : A.obj ⟶ A.obj ⊗ Ω) : A.obj ⊗ A.obj ⟶ A.obj ⊗ Ω := leibnizD t A.regular
  let N (t : A.obj ⟶ A.obj ⊗ Ω) : A.obj ⊗ A.obj ⟶ A.obj ⊗ Ω := leibnizN A.regular t
  have pp : S.proj ▷ Ω ≫ S.proj ▷ Ω = S.proj ▷ Ω := by rw [← comp_whiskerRight, S.idem]
  have hd : A.mul ≫ d = D d + N d := h
  have hD2 (t : A.obj ⟶ A.obj ⊗ Ω) : A.obj ◁ S.proj ≫ D t = D t ≫ S.proj ▷ Ω :=
    whiskerLeft_leibnizD S.regular t
  have hN1 (t : A.obj ⟶ A.obj ⊗ Ω) : S.proj ▷ A.obj ≫ N t = N t ≫ S.proj ▷ Ω :=
    whiskerRight_leibnizN S.regular t
  have hD : S.proj ▷ A.obj ≫ D d = D (S.proj ≫ d) := by
    change S.proj ▷ A.obj ≫ leibnizD d A.regular = leibnizD (S.proj ≫ d) A.regular
    simp only [leibnizD, comp_whiskerRight, Category.assoc]
    rfl
  have hN : A.obj ◁ S.proj ≫ N d = N (S.proj ≫ d) := by
    change A.obj ◁ S.proj ≫ leibnizN A.regular d = leibnizN A.regular (S.proj ≫ d)
    simp only [leibnizN, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  -- `d(p(a)·b)`
  have e1 : A.mul ≫ S.proj ≫ d = D (S.proj ≫ d) + N d ≫ S.proj ▷ Ω := by
    rw [← reassoc_of% S.left_lin, hd, Preadditive.comp_add, hD, hN1]
  -- `d(a·p(b))`
  have e2 : A.mul ≫ S.proj ≫ d = D d ≫ S.proj ▷ Ω + N (S.proj ≫ d) := by
    rw [← reassoc_of% S.right_lin, hd, Preadditive.comp_add, hD2, hN]
  -- `p(d(a·b))`
  have e0 : A.mul ≫ d ≫ S.proj ▷ Ω = D d ≫ S.proj ▷ Ω + N d ≫ S.proj ▷ Ω := by
    rw [reassoc_of% hd, Preadditive.add_comp]
  -- `d(p(a)·p(b))`
  have e3 : A.mul ≫ S.proj ≫ d
      = D (S.proj ≫ d) ≫ S.proj ▷ Ω + N (S.proj ≫ d) ≫ S.proj ▷ Ω := by
    calc A.mul ≫ S.proj ≫ d = S.proj ▷ A.obj ≫ A.mul ≫ S.proj ≫ d := by
          rw [reassoc_of% S.left_lin, reassoc_of% S.idem]
      _ = _ := by
          rw [e2, Preadditive.comp_add, hN1, ← hD2, ← whisker_exchange_assoc, hD, hD2]
  have f1 := congrArg (· ≫ S.proj ▷ Ω) e1
  have f2 := congrArg (· ≫ S.proj ▷ Ω) e2
  have f3 := congrArg (· ≫ S.proj ▷ Ω) e3
  simp only [Preadditive.add_comp, Category.assoc, pp] at f1 f2 f3
  rw [f3] at f1 f2
  apply cancel_act A.regular
  change A.mul ≫ _ = A.mul ≫ _
  rw [e0, e3, add_left_cancel f1, add_right_cancel f2]

/-- **A module connection commutes with every region.** -/
theorem RegionOn.proj_comp_of_isModuleConnection {S : Region A} {E : LeftModule A}
    (T : RegionOn S E) {d : A.obj ⟶ A.obj ⊗ Ω} (h : IsDerivation d)
    {nabla : E.obj ⟶ E.obj ⊗ Ω} (hn : IsModuleConnection d E nabla) :
    T.proj ≫ nabla = nabla ≫ T.proj ▷ Ω := by
  apply cancel_act E
  unfold IsModuleConnection at hn
  rw [← reassoc_of% T.left_lin, hn, reassoc_of% hn, Preadditive.comp_add, Preadditive.add_comp,
    whiskerRight_leibnizN, ← leibnizD_comp_proj, ← S.proj_comp_of_isDerivation h]
  congr 1
  simp [leibnizD]

/-- **The Reeb term has no matrix element across the boundary of a region.** If the right action
`r` respects the region, the Reeb term `P` commutes with the projection, for every interior
product. -/
theorem RegionOn.proj_comp_reeb {S : Region A} {E : LeftModule A} (T : RegionOn S E)
    {d : A.obj ⟶ A.obj ⊗ Ω} (h : IsDerivation d) {nabla : E.obj ⟶ E.obj ⊗ Ω}
    (hn : IsModuleConnection d E nabla) (iota : Ω ⟶ A.obj) (r : E.obj ⊗ A.obj ⟶ E.obj)
    (hr : T.proj ▷ A.obj ≫ r = r ≫ T.proj) :
    T.proj ≫ reeb nabla iota r = reeb nabla iota r ≫ T.proj := by
  simp only [reeb, Category.assoc]
  rw [reassoc_of% T.proj_comp_of_isModuleConnection h hn, ← whisker_exchange_assoc, hr]

/-- **An operator read from the frame coaction does not hop either.** Let `T X : X ⟶ X` be a family
commuting with every morphism, as the operators read from a natural coaction do. If `p` is the
projection of `X` onto a region, `T X` has no matrix element from the region to its complement. -/
theorem natural_no_hop {C : Type u} [Category.{v} C] [Preadditive C] (T : ∀ X : C, X ⟶ X)
    (hT : ∀ {X Y : C} (f : X ⟶ Y), f ≫ T Y = T X ≫ f) {X : C} (p : X ⟶ X) (hp : p ≫ p = p) :
    p ≫ T X ≫ (𝟙 X - p) = 0 := by
  rw [← Category.assoc, hT p, Category.assoc, Preadditive.comp_sub, Category.comp_id, hp, sub_self,
    Limits.comp_zero]

end MathlibExt.ModuleConnection
