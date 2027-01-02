import Mathlib.Algebra.Algebra.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# An exchange of strands moves the second label by the inverse crossing

A pair of labels on the strands `X` is the object `Xᘁ ⊗ X`, a functional and a state. The aether `A` receives
a map `j : Xᘁ ⊗ X ⟶ A`, and its relation says that `j` does not tell a map of strands on the
functional from the same map on the state. Everything in the first section is in a monoidal category with duals.

* `transport`: an isomorphism of strands acts on the pair, on the state by itself and on the functional by the
  dual of its inverse. This action does not change the element of the aether. So where one label crosses by `c`, the other
  crosses by the inverse.
* `mirror_trace`: the trace of the inverse of a word is the trace of its mirror word.
* `central_of_acts`: if one label moves by `c`, the other by any `h`, and the exchange is well defined on the
  aether, then `h` with `c` commutes with every endomorphism of the strands.
* `acts_of_central`: conversely such a pair respects the relation of the aether.
* `three_strands`: if `h` is made from the two exchanged strands only and a third strand is present, then `h` is the
  inverse crossing up to a scale, when `[3]` can be cancelled. Rank two only.
* `same_crossing`: the same crossing on both labels then needs `(q² - 1)[3] = 0` on the cup after cap.
* `two_strands`: on two strands alone every `h` passes, so the third strand is needed.

Audit: `docs/audits/2027-01-02-spin-exchange-from-the-aether.md`.
-/

open CategoryTheory MonoidalCategory

namespace QOU.Nuclear.ExchangeOnAether

section Category

variable {C : Type*} [Category C] [MonoidalCategory C] {X Y A : C} [HasRightDual X] [HasRightDual Y]

/-- The relation of the aether for a map of strands `f : X ⟶ Y`. -/
def Relation (jX : Xᘁ ⊗ X ⟶ A) (jY : Yᘁ ⊗ Y ⟶ A) (f : X ⟶ Y) : Prop :=
  (fᘁ ▷ X) ≫ jX = (Yᘁ ◁ f) ≫ jY

/-- The action of an isomorphism of strands on a pair of labels: itself on the state, the dual of
the inverse on the functional. -/
def move (w : X ≅ Y) : Xᘁ ⊗ X ⟶ Yᘁ ⊗ Y := (w.invᘁ) ⊗ₘ w.hom

/-- **An exchange of strands does not change the element of the aether.** -/
theorem transport {jX : Xᘁ ⊗ X ⟶ A} {jY : Yᘁ ⊗ Y ⟶ A} (w : X ≅ Y) (h : Relation jX jY w.hom) :
    move w ≫ jY = jX := by
  have e : (w.invᘁ) ≫ (w.homᘁ) = 𝟙 (Xᘁ) := by rw [← comp_rightAdjointMate, w.hom_inv_id, rightAdjointMate_id]
  rw [move, tensorHom_def, Category.assoc, ← h, ← Category.assoc, ← comp_whiskerRight, e]
  simp

/-- Two exchanges one after the other act as their composite. -/
theorem move_comp {Z : C} [HasRightDual Z] (w : X ≅ Y) (v : Y ≅ Z) : move w ≫ move v = move (w ≪≫ v) := by
  simp [move, comp_rightAdjointMate]

/-- The pairing of a functional with a state determines the map between them. -/
theorem pairing_faithful {f g : X ⟶ X} (h : (Xᘁ ◁ f) ≫ ε_ X (Xᘁ) = (Xᘁ ◁ g) ≫ ε_ X (Xᘁ)) : f = g := by
  have k : ∀ f : X ⟶ X, (Xᘁ ◁ f) ≫ ε_ X (Xᘁ)
      = (tensorLeftHomEquiv X X (Xᘁ) (𝟙_ C)).symm (f ≫ (ρ_ X).inv) := fun f => by
    rw [tensorLeftHomEquiv_symm_naturality]; simp [tensorLeftHomEquiv, ← unitors_inv_equal]
  rw [k, k] at h
  exact (cancel_mono _).mp ((tensorLeftHomEquiv X X (Xᘁ) (𝟙_ C)).symm.injective h)

/-- **An exchange that acts on the aether is central.** One label moves by `c`, the other by `h`; `e` is the counit. -/
theorem central_of_acts {j : Xᘁ ⊗ X ⟶ A} (hj : ∀ f : X ⟶ X, Relation j j f) (e : A ⟶ 𝟙_ C)
    (he : j ≫ e = ε_ X (Xᘁ)) (c h : X ⟶ X) (Φ : A ⟶ A) (hΦ : (cᘁ ⊗ₘ h) ≫ j = j ≫ Φ) (f : X ⟶ X) :
    (h ≫ c) ≫ f = f ≫ h ≫ c := by
  have a : ∀ a b : X ⟶ X, (aᘁ ⊗ₘ b) ≫ j = (Xᘁ ◁ (b ≫ a)) ≫ j := fun a b => by
    rw [tensorHom_def', Category.assoc, hj a, whiskerLeft_comp, Category.assoc]
  have l : (fᘁ ▷ X) ≫ (cᘁ ⊗ₘ h) ≫ j = (Xᘁ ◁ f) ≫ (cᘁ ⊗ₘ h) ≫ j := by
    rw [hΦ, ← Category.assoc, hj f, Category.assoc]
  have l1 : (fᘁ ▷ X) ≫ (cᘁ ⊗ₘ h) = ((c ≫ f)ᘁ ⊗ₘ h) := by
    rw [comp_rightAdjointMate]; simp [tensorHom_def]
  have l2 : (Xᘁ ◁ f) ≫ (cᘁ ⊗ₘ h) = (cᘁ ⊗ₘ (f ≫ h)) := by simp [tensorHom_def']
  rw [← Category.assoc, l1, ← Category.assoc, l2, a, a] at l
  apply pairing_faithful
  have l3 := congrArg (· ≫ e) l
  simp only [Category.assoc, he] at l3
  simpa only [Category.assoc] using l3

/-- **Conversely** a central pair respects the relation of the aether. -/
theorem acts_of_central {j : Xᘁ ⊗ X ⟶ A} (hj : ∀ f : X ⟶ X, Relation j j f) (c h : X ⟶ X)
    (hc : ∀ f : X ⟶ X, (h ≫ c) ≫ f = f ≫ h ≫ c) (f : X ⟶ X) :
    Relation ((cᘁ ⊗ₘ h) ≫ j) ((cᘁ ⊗ₘ h) ≫ j) f := by
  have a : ∀ a b : X ⟶ X, (aᘁ ⊗ₘ b) ≫ j = (Xᘁ ◁ (b ≫ a)) ≫ j := fun a b => by
    rw [tensorHom_def', Category.assoc, hj a, whiskerLeft_comp, Category.assoc]
  have l1 : (fᘁ ▷ X) ≫ (cᘁ ⊗ₘ h) = ((c ≫ f)ᘁ ⊗ₘ h) := by
    rw [comp_rightAdjointMate]; simp [tensorHom_def]
  have l2 : (Xᘁ ◁ f) ≫ (cᘁ ⊗ₘ h) = (cᘁ ⊗ₘ (f ≫ h)) := by simp [tensorHom_def']
  rw [Relation, ← Category.assoc, l1, ← Category.assoc, l2, a, a]
  have := hc f
  simp only [Category.assoc] at this ⊢
  rw [this]

end Category

section Mirror

/-- **The inverse word has the trace of the mirror word.** `ρ` reads a word backwards and fixes each inverse
crossing; the trace does not change under `ρ`. The mirror word has the same crossings in the same order, each inverted. -/
theorem mirror_trace {E T : Type*} [Monoid E] (tr : E → T) (ρ : E → E) (h1 : ρ 1 = 1)
    (hρ : ∀ a b, ρ (a * b) = ρ b * ρ a) (ht : ∀ a, tr (ρ a) = tr a) (w : List Eˣ)
    (hw : ∀ c ∈ w, ρ ((c⁻¹ : Eˣ) : E) = ((c⁻¹ : Eˣ) : E)) :
    tr ((w.prod⁻¹ : Eˣ) : E) = tr (((w.map (·⁻¹)).prod : Eˣ) : E) := by
  have : ρ (((w.map (·⁻¹)).prod : Eˣ) : E) = ((w.prod⁻¹ : Eˣ) : E) := by
    induction w with
    | nil => simpa using h1
    | cons c w ih =>
      rw [List.map_cons, List.prod_cons, List.prod_cons, mul_inv_rev, Units.val_mul, Units.val_mul, hρ,
        ih fun d hd => hw d (List.mem_cons_of_mem _ hd), hw c List.mem_cons_self]
  rw [← this, ht]

end Mirror

section Strands

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- A combination `z` times cup after cap on strands 1, 2 commutes with the one on strands 2, 3 only if `[3] z` kills it. -/
theorem third_strand {q r z : R} (hqr : q * r = 1) {u₁ u₂ : E}
    (h₁ : u₁ * u₁ = (q + r) • u₁) (h₂ : u₂ * u₂ = (q + r) • u₂) (h₁₂ : u₁ * u₂ * u₁ = u₁)
    (k : z • (u₁ * u₂) = z • (u₂ * u₁)) : ((q * q + 1 + r * r) * z) • u₁ = 0 := by
  have a := congrArg (fun t => u₁ * t * u₂ * u₁) k
  have l : u₁ * (u₁ * u₂) * u₂ * u₁ = ((q + r) * (q + r)) • u₁ := by
    rw [← mul_assoc, h₁, mul_assoc _ u₂ u₂, h₂]
    simp only [smul_mul_assoc, mul_smul_comm, h₁₂, smul_smul]
  have m : u₁ * (u₂ * u₁) * u₂ * u₁ = u₁ := by rw [← mul_assoc, h₁₂, h₁₂]
  simp only [mul_smul_comm, smul_mul_assoc, l, m, smul_smul] at a
  have e : (q * q + 1 + r * r) * z = z * ((q + r) * (q + r)) - z := by linear_combination (-2 * z) * hqr
  rw [e, sub_smul, a, sub_self]

/-- The product of `x + y u` with the crossing `q - u`. -/
theorem product {q r x y : R} {u : E} (h : u * u = (q + r) • u) :
    (x • (1 : E) + y • u) * (q • 1 - u) = (x * q) • 1 - (x + y * r) • u := by
  have e : x + y * r = x + y * (q + r) - q * y := by ring
  rw [e]
  simp only [add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h, smul_smul, add_smul, sub_smul, smul_add,
    mul_add, mul_comm q x, mul_comm y q]
  abel

/-- **With a third strand only the inverse crossing is left.** `u₁`, `u₂` are cup after cap on strands 1, 2 and
2, 3; the crossing is `q - u₁`, its inverse `r - u₁` with `r = q⁻¹`; `h = x + y u₁` is any map made from
strands 1, 2 alone. If `h` with the crossing commutes with `u₂`, then `h` is `x q` times the inverse crossing, up to `[3]`. -/
theorem three_strands {q r x y : R} (hqr : q * r = 1) {u₁ u₂ : E}
    (h₁ : u₁ * u₁ = (q + r) • u₁) (h₂ : u₂ * u₂ = (q + r) • u₂) (h₁₂ : u₁ * u₂ * u₁ = u₁)
    (hc : (x • 1 + y • u₁) * (q • 1 - u₁) * u₂ = u₂ * ((x • 1 + y • u₁) * (q • 1 - u₁))) :
    (q * q + 1 + r * r) • ((x • 1 + y • u₁) - (x * q) • (r • 1 - u₁)) = 0 := by
  rw [product h₁] at hc
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one] at hc
  have k := congrArg (fun t => q • t) (third_strand hqr h₁ h₂ h₁₂ (sub_right_injective hc))
  simp only [smul_zero, smul_smul] at k
  have e : (x • (1 : E) + y • u₁) - (x * q) • (r • 1 - u₁) = (q * (x + y * r)) • u₁ := by
    have e1 : q * (x + y * r) = y + x * q := by linear_combination y * hqr
    have e2 : x * q * r = x := by linear_combination x * hqr
    rw [e1, smul_sub, smul_smul, e2, add_smul]; abel
  rw [e, smul_smul, ← k]
  congr 1; ring

/-- **The same crossing on both labels** passes only if `(q² - 1)[3]` kills cup after cap. -/
theorem same_crossing {q r : R} (hqr : q * r = 1) {u₁ u₂ : E}
    (h₁ : u₁ * u₁ = (q + r) • u₁) (h₂ : u₂ * u₂ = (q + r) • u₂) (h₁₂ : u₁ * u₂ * u₁ = u₁)
    (hc : (q • 1 - u₁) * (q • 1 - u₁) * u₂ = u₂ * ((q • 1 - u₁) * (q • 1 - u₁))) :
    ((q * q + 1 + r * r) * (q * q - 1)) • u₁ = 0 := by
  have s : q • (1 : E) - u₁ = q • 1 + (-1 : R) • u₁ := by rw [neg_smul, one_smul, sub_eq_add_neg]
  have k := three_strands (x := q) (y := -1) hqr h₁ h₂ h₁₂ (by rw [← s]; exact hc)
  have e : (q • (1 : E) + (-1 : R) • u₁) - (q * q) • (r • 1 - u₁) = (q * q - 1) • u₁ := by
    have e2 : q * q * r = q := by linear_combination q * hqr
    rw [smul_sub, smul_smul, e2, neg_smul, one_smul, sub_smul, one_smul]; abel
  rw [e, smul_smul] at k
  exact k

/-- **Two strands alone do not decide**: every map made from `1` and `u` commutes with every other one. -/
theorem two_strands {u : E} (x y a b : R) :
    (x • 1 + y • u) * (a • 1 + b • u) = (a • 1 + b • u) * (x • 1 + y • u) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, mul_comm, smul_add]
  abel

end Strands

end QOU.Nuclear.ExchangeOnAether
