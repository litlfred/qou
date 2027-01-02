import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import QOU.Nuclear.AetherSecondLabel

/-!
# An exchange that acts on the aether inverts the crossing on the second label

A coefficient `π φ x` has two labels. An exchange moves the functional by the crossing `c` and the
state by some map `h`. Here it is only asked that the exchange is *well defined on the aether*: the new
coefficient depends on the old coefficient alone, through some map `Φ`.
It is not asked that the coefficient stays the same.

* `central_of_acts`: then `h` followed by `c` commutes with every endomorphism of the strands.
* `acts_of_central`: conversely such a pair is compatible with the relation of the aether.
* `three_strands`: if `h` is made from the two exchanged strands only and a third strand is present, then `h` is the
  inverse crossing up to a scale, when `[3]` can be cancelled.
* `same_crossing`: the same crossing on both labels then needs `(q² - 1)[3] = 0` on the cup after cap.
* `two_strands`: on two strands alone every `h` passes, so the third strand is needed.

Audit: `docs/audits/2027-01-02-spin-exchange-from-the-aether.md`.
-/

open CategoryTheory

namespace QOU.Nuclear.ExchangeOnAether

section Category

variable {C : Type*} [Category C] {I J X : C} {A : Type*} {π : (X ⟶ J) → (I ⟶ X) → A}

/-- **An exchange that acts on the aether is central.** `ε` is the counit; states and functionals
separate the endomorphisms of the strands. -/
theorem central_of_acts (hπ : AetherSecondLabel.Moves π) (ε : A → (I ⟶ J))
    (hε : ∀ φ x, ε (π φ x) = x ≫ φ)
    (sep : ∀ f g : X ⟶ X, (∀ (x : I ⟶ X) (φ : X ⟶ J), x ≫ f ≫ φ = x ≫ g ≫ φ) → f = g)
    (c h : X ⟶ X) (Φ : A → A) (hΦ : ∀ φ x, π (c ≫ φ) (x ≫ h) = Φ (π φ x)) (f : X ⟶ X) :
    (h ≫ c) ≫ f = f ≫ h ≫ c := by
  apply sep
  intro x φ
  have e : π (c ≫ f ≫ φ) (x ≫ h) = π (c ≫ φ) ((x ≫ f) ≫ h) := by rw [hΦ, hΦ, hπ]
  have e' := congrArg ε e
  rw [hε, hε] at e'
  simpa only [Category.assoc] using e'

/-- **Conversely** a central pair respects the relation that defines the aether. -/
theorem acts_of_central (hπ : AetherSecondLabel.Moves π) (c h : X ⟶ X)
    (hc : ∀ f : X ⟶ X, (h ≫ c) ≫ f = f ≫ h ≫ c) :
    AetherSecondLabel.Moves (fun φ x => π (c ≫ φ) (x ≫ h)) := by
  intro φ f x
  have e := hc f
  show π (c ≫ f ≫ φ) (x ≫ h) = π (c ≫ φ) ((x ≫ f) ≫ h)
  have l : π (c ≫ f ≫ φ) (x ≫ h) = π φ (((x ≫ h) ≫ c) ≫ f) := by
    rw [← Category.assoc c f φ, hπ, Category.assoc (x ≫ h) c f]
  rw [l, hπ]
  simp only [Category.assoc] at e ⊢
  rw [e]

end Category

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
