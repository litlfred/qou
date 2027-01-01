import MathlibExt.StrandAntisymmetriser

/-!
# The braid step of the antisymmetriser recursion, on one object

The step of `candidate_first` that uses the braid relation is pure algebra in the endomorphisms
of one object. `braid_step` states it that way, so that it applies to the recursion from the left
(`candidate_first` on main) and to the mirror recursion from the right, where the new strand is
added at the end.

Given endomorphisms `s t f E` of an object with the braid relation `s t s = t s t`, the quadratic
relation `s s = (a - b) s + a b`, `s f = f s`, `E` absorbing `t` with `-b` and `f` with `1` on both
sides, and `qnum a b (k + 2) • E = a^(k+1) • f - qnum a b (k + 1) • (f t f)`, the next candidate
`a^(k+2) • E - qnum a b (k + 2) • (E s E)` multiplies by `-b` under `s` on both sides.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory

universe v u w

variable {C : Type u} [Category.{v} C] [Preadditive C]
variable {R : Type w} [CommRing R] [Linear R C]

/-- **The braid step**, for endomorphisms of one object. -/
theorem braid_step {a b : R} {X : C} {s t f E : X ⟶ X} (k : ℕ)
    (H : s ≫ s = (a - b) • s + (a * b) • 𝟙 X)
    (B : s ≫ t ≫ s = t ≫ s ≫ t) (cf : s ≫ f = f ≫ s)
    (tE : t ≫ E = (-b) • E) (Et : E ≫ t = (-b) • E) (fE : f ≫ E = E) (Ef : E ≫ f = E)
    (N : qnum a b (k + 2) • E = a ^ (k + 1) • f - qnum a b (k + 1) • (f ≫ t ≫ f)) :
    s ≫ (a ^ (k + 2) • E - qnum a b (k + 2) • (E ≫ s ≫ E))
        = (-b) • (a ^ (k + 2) • E - qnum a b (k + 2) • (E ≫ s ≫ E)) ∧
      (a ^ (k + 2) • E - qnum a b (k + 2) • (E ≫ s ≫ E)) ≫ s
        = (-b) • (a ^ (k + 2) • E - qnum a b (k + 2) • (E ≫ s ≫ E)) := by
  set n := qnum a b (k + 1) with hn'
  have L : qnum a b (k + 2) • (E ≫ s ≫ E) = a ^ (k + 1) • (s ≫ E) - n • (f ≫ t ≫ s ≫ E) := by
    rw [← Linear.smul_comp, N, Preadditive.sub_comp, Linear.smul_comp, Linear.smul_comp,
      ← Category.assoc f s E, ← cf, Category.assoc, fE]
    simp only [Category.assoc]
    rw [← Category.assoc f s E, ← cf, Category.assoc, fE]
  have M : qnum a b (k + 2) • (E ≫ s ≫ E) = a ^ (k + 1) • (E ≫ s) - n • (E ≫ s ≫ t ≫ f) := by
    rw [← Linear.comp_smul, ← Linear.comp_smul, N, Preadditive.comp_sub, Preadditive.comp_sub,
      Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, cf,
      ← Category.assoc E f s, Ef, ← Category.assoc s f _, cf, Category.assoc f s _,
      ← Category.assoc E f _, Ef]
  have q1 : s ≫ s ≫ E = (a - b) • (s ≫ E) + (a * b) • E := by
    rw [← Category.assoc, H, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp,
      Category.id_comp]
  have q2 : (E ≫ s) ≫ s = (a - b) • (E ≫ s) + (a * b) • E := by
    rw [Category.assoc, H, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul,
      Category.comp_id]
  have b1 : s ≫ f ≫ t ≫ s ≫ E = (-b) • (f ≫ t ≫ s ≫ E) := by
    rw [← Category.assoc s f, cf, Category.assoc]
    have : s ≫ t ≫ s ≫ E = (-b) • (t ≫ s ≫ E) := by
      have := B =≫ E
      simp only [Category.assoc] at this
      rw [this, tE, Linear.comp_smul, Linear.comp_smul]
    rw [this, Linear.comp_smul]
  have b2 : (E ≫ s ≫ t ≫ f) ≫ s = (-b) • (E ≫ s ≫ t ≫ f) := by
    simp only [Category.assoc]
    rw [← cf]
    have : E ≫ s ≫ t ≫ s ≫ f = (E ≫ s ≫ t ≫ s) ≫ f := by simp only [Category.assoc]
    rw [this, B, ← Category.assoc E t, Et, Linear.smul_comp, Linear.smul_comp]
    simp only [Category.assoc]
  constructor
  · rw [L]
    simp only [Preadditive.comp_sub, Linear.comp_smul, q1, b1]
    rw [pow_succ a (k + 1)]; module
  · rw [M]
    simp only [Preadditive.sub_comp, Linear.smul_comp, q2, b2]
    rw [pow_succ a (k + 1)]; module

/-- The first step, where the previous antisymmetriser is the identity. -/
theorem braid_step_zero {a b : R} {X : C} {s : X ⟶ X}
    (H : s ≫ s = (a - b) • s + (a * b) • 𝟙 X) :
    s ≫ (a • 𝟙 X - s) = (-b) • (a • 𝟙 X - s) ∧ (a • 𝟙 X - s) ≫ s = (-b) • (a • 𝟙 X - s) := by
  constructor
  · rw [Preadditive.comp_sub, Linear.comp_smul, H, Category.comp_id]; module
  · rw [Preadditive.sub_comp, Linear.smul_comp, H, Category.id_comp]; module

end MathlibExt.ForceOfAStrand
