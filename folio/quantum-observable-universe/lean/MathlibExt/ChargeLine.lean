import MathlibExt.StrandsMeet
import MathlibExt.StrandsSplitSimple

/-!
# A line that goes around other objects

`C` is a braided monoidal category and `L` a line: an object with a dual whose pair is the vacuum.

* `existsUnique_charge`: for every `X` the full turn of `L` around `X` is `L ◁ χ` for exactly one `χ : X ⟶ X`.
* `charge_natural`, `charge_tensor`: `χ` commutes with every process, and on `X ⊗ Y` it is the product of the two.
* `charge_channel`: if `L` goes around `X` and `Y` by the scalars `a` and `b`, it goes around every channel of `X ⊗ Y` by `a * b`.
* `finite_line`: a line with `N` trivial copies goes around a strand with `k` copies that close to the vacuum by a scalar `r` with
  `r ^ gcd N k = 1`. `finite_line_blind`: if `N` and `k` are coprime, it does not see the strand.
-/

set_option autoImplicit false

namespace MathlibExt.ChargeLine

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre
open MathlibExt.ForceOfAStrand MathlibExt.StrandsSplit

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] {L : C}

omit [BraidedCategory C] in
/-- Nothing is lost next to a line. -/
theorem line_cancel (hL : IsLine L) {X Y : C} {f g : X ⟶ Y} (h : L ◁ f = L ◁ g) : f = g := by
  obtain ⟨D, _, _⟩ := hL
  have a : (D ⊗ L) ◁ f = (D ⊗ L) ◁ g := by
    rw [MonoidalCategory.tensor_whiskerLeft, MonoidalCategory.tensor_whiskerLeft, h]
  have b : 𝟙_ C ◁ f = 𝟙_ C ◁ g := by
    rw [← cancel_epi (ε_ L D ▷ X), ← whisker_exchange, ← whisker_exchange, a]
  simpa using b

/-- **The turn of a line around `X` is a process of `X` alone**, and exactly one. -/
theorem existsUnique_charge (hL : IsLine L) (X : C) : ∃! χ : X ⟶ X, doubleBraiding L X = L ◁ χ := by
  obtain ⟨D, _, _⟩ := id hL
  obtain ⟨χ, h⟩ := line_meets_by_phase L D X
  exact ⟨χ, h, fun χ' h' => line_cancel hL (h'.symm.trans h)⟩

/-- **It commutes with every process.** -/
theorem charge_natural (hL : IsLine L) {X Y : C} {χ : X ⟶ X} {ψ : Y ⟶ Y} (hX : doubleBraiding L X = L ◁ χ)
    (hY : doubleBraiding L Y = L ◁ ψ) (f : X ⟶ Y) : f ≫ ψ = χ ≫ f := by
  apply line_cancel hL
  have n := doubleBraiding_natural (𝟙 L) f
  rw [id_tensorHom, hX, hY] at n
  rw [MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp, n]

/-- **On a product it is the product.** -/
theorem charge_tensor {X Y : C} {χ : X ⟶ X} {ψ : Y ⟶ Y} (hX : doubleBraiding L X = L ◁ χ)
    (hY : doubleBraiding L Y = L ◁ ψ) : doubleBraiding L (X ⊗ Y) = L ◁ (χ ⊗ₘ ψ) := by
  have x : (β_ L X).hom ▷ Y ≫ (β_ X L).hom ▷ Y = (L ◁ χ) ▷ Y := by rw [← comp_whiskerRight]; exact congrArg (· ▷ Y) hX
  rw [doubleBraiding_tensor, hY, associator_inv_naturality_right_assoc, Iso.hom_inv_id_assoc, whisker_exchange_assoc, reassoc_of% x,
    tensorHom_def, MonoidalCategory.whiskerLeft_comp]
  simp

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The line sees no channel.** If it goes around `X` by `a` and around `Y` by `b`, it goes around every quotient `Z` of `X ⊗ Y`, in
particular every summand, by `a * b`. -/
theorem charge_channel {X Y Z : C} {a b : R} (hX : doubleBraiding L X = a • 𝟙 _) (hY : doubleBraiding L Y = b • 𝟙 _)
    (p : X ⊗ Y ⟶ Z) [Epi (L ◁ p)] : doubleBraiding L Z = (a * b) • 𝟙 _ := by
  have n := doubleBraiding_natural (𝟙 L) p
  rw [id_tensorHom, scalar_tensor hX hY] at n
  rw [← cancel_epi (L ◁ p), n]
  simp

/-- **A line of finite order.** If `N` copies of `L` are the vacuum and `k` copies of `Y` close to the vacuum, `L` goes around `Y` by a
scalar `r` with `r ^ gcd N k = 1` on `L ⊗ Y`. -/
theorem finite_line {Y : C} {r : R} (h : doubleBraiding L Y = r • 𝟙 _) {N k : ℕ} (i : copies L N ≅ 𝟙_ C)
    (ρ : copies Y k ⟶ 𝟙_ C) [Epi (L ◁ ρ)] : r ^ Nat.gcd N k • 𝟙 (L ⊗ Y) = 𝟙 _ :=
  meet_gcd h i.hom ρ

/-- **A line whose order is prime to the degree does not see the strand.** -/
theorem finite_line_blind {Y : C} {r : R} (h : doubleBraiding L Y = r • 𝟙 _) {N k : ℕ} (hk : Nat.Coprime N k)
    (i : copies L N ≅ 𝟙_ C) (ρ : copies Y k ⟶ 𝟙_ C) [Epi (L ◁ ρ)] : Transparent L Y :=
  transparent_of_coprime h hk i.hom ρ

end MathlibExt.ChargeLine
