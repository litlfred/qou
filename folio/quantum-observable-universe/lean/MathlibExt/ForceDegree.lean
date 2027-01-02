import MathlibExt.ForceOfAStrand

/-!
# The degree of a strand

`C` is a braided monoidal category, linear over a commutative ring `R`, and `c : R`. A map out of
`Y ⊗ (Y ⊗ ⋯)` is antisymmetric when every crossing of neighbours multiplies it by `c`. For a strand
whose crossing has the eigenvalues `q` and `-q⁻¹`, take `c = -q⁻¹`.

* `ExteriorPower c Y k`: the universal antisymmetric quotient `Λᵏ Y`. No division is used.
* `HasDegree c Y k`: `Λᵏ Y` is a line and `Λᵏ⁺¹ Y` is zero.
* `antisymm_zero_succ`: if `Λᵏ Y` is zero, so is `Λᵏ⁺¹ Y`.
* `degree_unique`: a strand has at most one degree, when `𝟙` is not zero.
* `phase_of_degree_one`, `degree_one_of_line`: a strand of degree one exerts only phases, and a line
  has degree one.
* `CategoryPhase`: a phase for every object. A strand without force gives one
  (`Carrier.categoryPhase`).
* `charge_pow_eq_one`: if `Λᵏ Y` is `𝟙`, a natural phase that multiplies along `⊗` acts on `Y` by a
  scalar whose `k`-th power is `1`. So the charge counts modulo `k`.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `k` copies of `Y`. -/
@[reducible] def copies (Y : C) : ℕ → C
  | 0 => 𝟙_ C
  | k + 1 => Y ⊗ copies Y k

/-- The crossings of neighbours among `k` copies of `Y`. -/
inductive Crossing (Y : C) : ∀ k, (copies Y k ⟶ copies Y k) → Prop
  | first (k : ℕ) : Crossing Y (k + 2)
      ((α_ Y Y (copies Y k)).inv ≫ (β_ Y Y).hom ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom)
  | later {k : ℕ} {g : copies Y k ⟶ copies Y k} (h : Crossing Y k g) : Crossing Y (k + 1) (Y ◁ g)

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- Every crossing of neighbours multiplies `f` by `c`. -/
def Antisymm (c : R) {Y : C} {k : ℕ} {Z : C} (f : copies Y k ⟶ Z) : Prop :=
  ∀ g, Crossing Y k g → g ≫ f = c • f

/-- **The exterior power** `Λᵏ Y`: the universal antisymmetric quotient of `k` copies of `Y`. -/
structure ExteriorPower (c : R) (Y : C) (k : ℕ) where
  /-- the object `Λᵏ Y` -/
  obj : C
  /-- the quotient map -/
  π : copies Y k ⟶ obj
  anti : Antisymm c π
  /-- the map induced by an antisymmetric map -/
  desc : ∀ {Z : C} (f : copies Y k ⟶ Z), Antisymm c f → (obj ⟶ Z)
  fac : ∀ {Z : C} (f : copies Y k ⟶ Z) (h : Antisymm c f), π ≫ desc f h = f
  uniq : ∀ {Z : C} (g g' : obj ⟶ Z), π ≫ g = π ≫ g' → g = g'

/-- A line: an object with a dual whose pair is the vacuum. -/
def IsLine (L : C) : Prop := ∃ (D : C) (_ : ExactPairing L D), IsIso (ε_ L D)

/-- **A strand of degree `k`**: `Λᵏ Y` is a line and `Λᵏ⁺¹ Y` is zero. -/
structure HasDegree (c : R) (Y : C) (k : ℕ) : Prop where
  top : ∃ E : ExteriorPower c Y k, IsLine E.obj
  above : ∀ {Z : C} (f : copies Y (k + 1) ⟶ Z), Antisymm c f → f = 0

/-- If there is no antisymmetric map on `k` copies, there is none on `k + 1`. -/
theorem antisymm_zero_succ {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ}
    (h : ∀ {Z : C} (f : copies Y k ⟶ Z), Antisymm c f → f = 0) {Z : C}
    (f : copies Y (k + 1) ⟶ Z) (hf : Antisymm c f) : f = 0 := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  apply (tensorLeftHomEquiv (copies Y k) D Y Z).injective
  have z : tensorLeftHomEquiv (copies Y k) D Y Z f = 0 := h _ fun g hg => by
    have e := hf _ (Crossing.later hg)
    simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk]
    rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, tensor_whiskerLeft_assoc,
      Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp, e]
    simp [MonoidalLinear.whiskerLeft_smul]
  rw [z]
  simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk]
  rw [MonoidalPreadditive.whiskerLeft_zero]
  simp only [Limits.comp_zero]

/-- Beyond the degree every exterior power is zero. -/
theorem antisymm_zero_of_lt {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (h : HasDegree c Y k)
    {m : ℕ} (hm : k < m) {Z : C} (f : copies Y m ⟶ Z) (hf : Antisymm c f) : f = 0 := by
  induction m, hm using Nat.le_induction generalizing Z with
  | base => exact h.above f hf
  | succ m _ ih => exact antisymm_zero_succ (D := D) (fun f hf => ih f hf) f hf

/-- **A strand has at most one degree**, when the vacuum is not zero. -/
theorem degree_unique {Y D : C} [ExactPairing Y D] {c : R} {k m : ℕ} (nz : 𝟙 (𝟙_ C) ≠ 0)
    (h : HasDegree c Y k) (h' : HasDegree c Y m) : k = m := by
  have key : ∀ {k m : ℕ}, HasDegree c Y k → HasDegree c Y m → ¬ k < m := by
    intro k m h h' hm
    obtain ⟨E, D', _, i⟩ := h'.top
    have p : E.π = 0 := antisymm_zero_of_lt (D := D) h hm _ E.anti
    have o : 𝟙 E.obj = 0 := E.uniq _ _ (by rw [p]; simp)
    have e : ε_ E.obj D' = 0 := by
      rw [← Category.id_comp (ε_ E.obj D'), ← MonoidalCategory.whiskerLeft_id, o]; simp
    exact nz (by
      have t := IsIso.inv_hom_id (ε_ E.obj D')
      rw [← t]
      exact (congrArg (inv (ε_ E.obj D') ≫ ·) e).trans Limits.comp_zero)
  exact le_antisymm (not_lt.1 (key h' h)) (not_lt.1 (key h h'))

omit [Preadditive C] [MonoidalPreadditive C] in
theorem no_crossing_one {Y : C} {g : copies Y 1 ⟶ copies Y 1} : ¬ Crossing Y 1 g := by
  rintro (_ | h)
  cases h

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- On one copy every map is antisymmetric. -/
theorem antisymm_one (c : R) {Y Z : C} (f : copies Y 1 ⟶ Z) : Antisymm c f :=
  fun _ h => (no_crossing_one h).elim

/-- `Λ¹ Y` is `Y`. -/
def exteriorOne (c : R) (Y : C) : ExteriorPower c Y 1 where
  obj := Y
  π := (ρ_ Y).hom
  anti := antisymm_one c _
  desc f _ := (ρ_ Y).inv ≫ f
  fac f _ := (ρ_ Y).hom_inv_id_assoc f
  uniq _ _ h := (cancel_epi (ρ_ Y).hom).1 h

/-- **A strand of degree one exerts only phases.** -/
theorem phase_of_degree_one {c : R} {Y : C} (h : HasDegree c Y 1) (X : C) :
    ∃ χ : X ⟶ X, doubleBraiding Y X = Y ◁ χ := by
  obtain ⟨E, D, _, _⟩ := h.top
  let i : Y ⟶ E.obj := (ρ_ Y).inv ≫ E.π
  let j : E.obj ⟶ Y := E.desc (ρ_ Y).hom (antisymm_one c _)
  have ij : i ≫ j = 𝟙 Y := by
    rw [Category.assoc, E.fac, Iso.inv_hom_id]
  obtain ⟨χ, hχ⟩ := line_meets_by_phase E.obj D X
  refine ⟨χ, ?_⟩
  have n := doubleBraiding_natural i (𝟙 X)
  simp only [tensorHom_id] at n
  calc doubleBraiding Y X = doubleBraiding Y X ≫ (i ≫ j) ▷ X := by rw [ij]; simp
    _ = Y ◁ χ ≫ (i ≫ j) ▷ X := by
      rw [comp_whiskerRight, ← Category.assoc, ← n, hχ, Category.assoc,
        whisker_exchange_assoc]
    _ = Y ◁ χ := by rw [ij]; simp

/-- **A line has degree one** when the scalar of its crossing with itself differs from `c` by a unit. -/
theorem degree_one_of_line {c z : R} {Y : C} (h : IsLine Y) (hz : (β_ Y Y).hom = z • 𝟙 _)
    (u : IsUnit (z - c)) : HasDegree c Y 1 where
  top := ⟨exteriorOne c Y, h⟩
  above f hf := by
    have e := hf _ (Crossing.first 0)
    rw [hz, MonoidalLinear.smul_whiskerRight, id_whiskerRight, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, Iso.inv_hom_id, Linear.smul_comp, Category.id_comp] at e
    obtain ⟨w, hw⟩ := u
    have : (z - c) • f = 0 := by rw [sub_smul, e, sub_self]
    rw [← hw] at this
    have t := congrArg (fun g => (↑w⁻¹ : R) • g) this
    simpa [smul_smul] using t

/-- **A phase of the category**: a phase for every object, natural, multiplying along `⊗`, and
trivial on the vacuum. -/
structure CategoryPhase (C : Type u) [Category.{v} C] [MonoidalCategory C] where
  /-- the phase of each object -/
  app : ∀ X : C, X ⟶ X
  natural : ∀ {X X' : C} (f : X ⟶ X'), f ≫ app X' = app X ≫ f
  unit : app (𝟙_ C) = 𝟙 _
  tensor : ∀ X X' : C, app (X ⊗ X') = app X ⊗ₘ app X'

/-- The phase operator of a strand that exerts no force is a phase of the category. -/
def Carrier.categoryPhase {Y D : C} [ExactPairing Y D] (c : Carrier Y D)
    (h : ∀ X, force c X = 0) : CategoryPhase C where
  app := phaseOp c
  natural f := phaseOp_natural c f
  unit := phaseOp_unit c
  tensor X X' := phaseOp_tensor c (h X) (h X')

omit [BraidedCategory C] in
theorem copies_phase (φ : CategoryPhase C) {Y : C} {r : R} (h : φ.app Y = r • 𝟙 Y) (k : ℕ) :
    φ.app (copies Y k) = r ^ k • 𝟙 _ := by
  induction k with
  | zero => simpa [copies] using φ.unit
  | succ k ih =>
    rw [copies, φ.tensor, h, ih, tensorHom_def, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.whiskerLeft_smul]
    simp [smul_smul, pow_succ]

/-- **A trivial determinant leaves the charge modulo `k`**: if `Λᵏ Y ≅ 𝟙`, a phase of the category
acts on `Y` by a scalar whose `k`-th power is `1` on the vacuum. -/
theorem charge_pow_eq_one (φ : CategoryPhase C) {c r : R} {Y : C} {k : ℕ} (h : φ.app Y = r • 𝟙 Y)
    (E : ExteriorPower c Y k) (i : E.obj ≅ 𝟙_ C) : r ^ k • 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) := by
  have o : φ.app E.obj = r ^ k • 𝟙 _ := E.uniq _ _ (by
    rw [φ.natural, copies_phase φ h]; simp)
  have n := φ.natural i.hom
  rw [φ.unit, o] at n
  rw [← cancel_epi i.hom]
  simpa using n.symm

end MathlibExt.ForceOfAStrand
