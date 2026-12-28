import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.MassTheory.BorromeanPhotonFactorisation

/-!
# QOU.Confinement.four_term_pair_nucleon

One-dimensional characters of the confined nucleons, for the content block
[`conj:four-term-pair-nucleon`](../../../knots-particles-confinement/four-term-pair-nucleon.md).

The confined nucleon is `𝓑₃ · C₁ · C₂ · C₃` in `H₃(q)`, with
`𝓑₃ = (σ₀σ₁⁻¹)³` and one crossing letter per quark pair: an up pair enters as
`σ`, a down pair as `σ - h`, and a mixed pair as `σ - h/2`, where
`h = q - q⁻¹`. To stay in the ring we use the doubled mixed letter
`2σ - h`, so the elements below are `4·𝔭` and `4·𝔫`.

The two one-dimensional characters of `H₃(q)` are the ring maps
`χ_(3) : σ ↦ q` and `χ_(1³) : σ ↦ -q⁻¹`. Here `qi` stands for `q⁻¹`, through
the hypothesis `q * qi = 1`. This file evaluates both characters on the
doubled nucleons and proves:

* `4·χ_(3)(𝔭) = q (q + q⁻¹)²` and `4·χ_(3)(𝔫) = q⁻¹ (q + q⁻¹)²`;
* `χ_(1³)(𝔫) = -χ_(3)(𝔭)` and `χ_(1³)(𝔭) = -χ_(3)(𝔫)`;
* `q² · χ_(3)(𝔫) = χ_(3)(𝔭)`.

The two-dimensional character `χ_(2,1)` is not treated here.

-- Ref: [leitner2026] quantum-observable-universe/knots-particles-confinement/four-term-pair-nucleon.md
-/

namespace QOU.Confinement

variable {R : Type*} [CommRing R] (q qi : R)

/-- `χ_(3)` of the Borromean confinement word `(σ₀σ₁⁻¹)³`. -/
def symB3 : R := (q * qi) ^ 3

/-- `χ_(1³)` of the Borromean confinement word `(σ₀σ₁⁻¹)³`. -/
def altB3 : R := ((-qi) * (-q)) ^ 3

/-- `χ_(3)` of the up-pair letter `σ`. -/
def symUp : R := q
/-- `χ_(3)` of the down-pair letter `σ - h`. -/
def symDown : R := q - (q - qi)
/-- `χ_(3)` of the doubled mixed-pair letter `2σ - h`. -/
def symMixed2 : R := 2 * q - (q - qi)

/-- `χ_(1³)` of the up-pair letter `σ`. -/
def altUp : R := -qi
/-- `χ_(1³)` of the down-pair letter `σ - h`. -/
def altDown : R := -qi - (q - qi)
/-- `χ_(1³)` of the doubled mixed-pair letter `2σ - h`. -/
def altMixed2 : R := 2 * (-qi) - (q - qi)

/-- `χ_(3)` of the doubled proton `4𝔭 = 𝓑₃ · C(u,u) · (2C(u,d)) · (2C(u,d))`. -/
def symProton4 : R := symB3 q qi * symUp q * symMixed2 q qi * symMixed2 q qi
/-- `χ_(3)` of the doubled neutron `4𝔫 = 𝓑₃ · (2C(u,d)) · (2C(u,d)) · C(d,d)`. -/
def symNeutron4 : R := symB3 q qi * symMixed2 q qi * symMixed2 q qi * symDown q qi
/-- `χ_(1³)` of the doubled proton. -/
def altProton4 : R := altB3 q qi * altUp qi * altMixed2 q qi * altMixed2 q qi
/-- `χ_(1³)` of the doubled neutron. -/
def altNeutron4 : R := altB3 q qi * altMixed2 q qi * altMixed2 q qi * altDown q qi

theorem symB3_eq_one (hq : q * qi = 1) : symB3 q qi = 1 := by
  simp [symB3, hq]

theorem altB3_eq_one (hq : q * qi = 1) : altB3 q qi = 1 := by
  have : (-qi) * (-q) = 1 := by linear_combination hq
  simp [altB3, this]

/-- `4·χ_(3)(𝔭) = q (q + q⁻¹)²`. -/
theorem symProton4_eq (hq : q * qi = 1) :
    symProton4 q qi = q * (q + qi) ^ 2 := by
  simp only [symProton4, symB3_eq_one q qi hq, symUp, symMixed2]
  ring

/-- `4·χ_(3)(𝔫) = q⁻¹ (q + q⁻¹)²`. -/
theorem symNeutron4_eq (hq : q * qi = 1) :
    symNeutron4 q qi = qi * (q + qi) ^ 2 := by
  simp only [symNeutron4, symB3_eq_one q qi hq, symMixed2, symDown]
  ring

/-- `χ_(1³)(𝔫) = -χ_(3)(𝔭)`. -/
theorem altNeutron4_eq_neg_symProton4 (hq : q * qi = 1) :
    altNeutron4 q qi = -symProton4 q qi := by
  simp only [altNeutron4, symProton4, altB3_eq_one q qi hq, symB3_eq_one q qi hq,
    altMixed2, altDown, symUp, symMixed2]
  ring

/-- `χ_(1³)(𝔭) = -χ_(3)(𝔫)`. -/
theorem altProton4_eq_neg_symNeutron4 (hq : q * qi = 1) :
    altProton4 q qi = -symNeutron4 q qi := by
  simp only [altProton4, symNeutron4, altB3_eq_one q qi hq, symB3_eq_one q qi hq,
    altUp, altMixed2, symMixed2, symDown]
  ring

/-- `q² · χ_(3)(𝔫) = χ_(3)(𝔭)`: the symmetric characters of the confined
    nucleons differ by exactly `q⁻²`. -/
theorem sq_mul_symNeutron4 (hq : q * qi = 1) :
    q ^ 2 * symNeutron4 q qi = symProton4 q qi := by
  rw [symNeutron4_eq q qi hq, symProton4_eq q qi hq]
  linear_combination (q * (q + qi) ^ 2) * hq

/-- **Characters of the confined nucleons** ([`conj:four-term-pair-nucleon`]).
    The one-dimensional characters of the doubled proton and neutron are
    `q (q + q⁻¹)²` and `q⁻¹ (q + q⁻¹)²`, the alternating character of each
    nucleon is minus the symmetric character of the other, and the symmetric
    characters differ by `q²`. -/
theorem four_term_pair_nucleon (hq : q * qi = 1) :
    symProton4 q qi = q * (q + qi) ^ 2 ∧
    symNeutron4 q qi = qi * (q + qi) ^ 2 ∧
    altNeutron4 q qi = -symProton4 q qi ∧
    altProton4 q qi = -symNeutron4 q qi ∧
    q ^ 2 * symNeutron4 q qi = symProton4 q qi :=
  ⟨symProton4_eq q qi hq, symNeutron4_eq q qi hq,
    altNeutron4_eq_neg_symProton4 q qi hq, altProton4_eq_neg_symNeutron4 q qi hq,
    sq_mul_symNeutron4 q qi hq⟩

section Words
open QOU.Mass.BorromeanPhotonFactorisation

variable {A : Type*} [Ring A] [Algebra R A]

/-- The confinement word `(σ₀ σ₁⁻¹)³`, with `σ₁⁻¹ = σ₁ - h`. -/
def wordB3 (h : R) (s : Fin 2 → A) : A := (s 0 * (s 1 - h • 1)) ^ 3
/-- `4𝔭 = 𝓑₃ · σᵢ · (2σⱼ - h) · (2σₖ - h)`. -/
def wordProton4 (h : R) (s : Fin 2 → A) (i j k : Fin 2) : A :=
  wordB3 h s * s i * (2 * s j - h • 1) * (2 * s k - h • 1)
/-- `4𝔫 = 𝓑₃ · (2σᵢ - h) · (2σⱼ - h) · (σₖ - h)`. -/
def wordNeutron4 (h : R) (s : Fin 2 → A) (i j k : Fin 2) : A :=
  wordB3 h s * (2 * s i - h • 1) * (2 * s j - h • 1) * (s k - h • 1)

/-- **Every item of the page.** Let `σ₀, σ₁` satisfy the relations of `H₃(q)` in an `R`-algebra, with
`h = q - q⁻¹`. Then `σ₁ - h` is the inverse of `σ₁`. The numbers `q, q` and `-q⁻¹, -q⁻¹` satisfy the
relations, so `σᵢ ↦ q` and `σᵢ ↦ -q⁻¹` define the two characters. For every pair of characters with
these values and all `i, j, k` the values on the words are as on the page. -/
theorem nucleon_characters_every_item (hq : q * qi = 1) :
    (HeckeH3Rel (q - qi) q q ∧ HeckeH3Rel (q - qi) (-qi) (-qi)) ∧
    ∀ {A : Type*} [Ring A] [Algebra R A] (s : Fin 2 → A), HeckeH3Rel (q - qi) (s 0) (s 1) →
      (s 1 * (s 1 - (q - qi) • 1) = 1 ∧ (s 1 - (q - qi) • 1) * s 1 = 1) ∧
      ∀ χ₃ χ₁ : A →ₐ[R] R, (∀ i, χ₃ (s i) = q) → (∀ i, χ₁ (s i) = -qi) → ∀ i j k i' j' k' : Fin 2,
        χ₃ (wordProton4 (q - qi) s i j k) = q * (q + qi) ^ 2 ∧
        χ₃ (wordNeutron4 (q - qi) s i j k) = qi * (q + qi) ^ 2 ∧
        χ₁ (wordNeutron4 (q - qi) s i j k) = -χ₃ (wordProton4 (q - qi) s i' j' k') ∧
        χ₁ (wordProton4 (q - qi) s i j k) = -χ₃ (wordNeutron4 (q - qi) s i' j' k') ∧
        q ^ 2 * χ₃ (wordNeutron4 (q - qi) s i j k) = χ₃ (wordProton4 (q - qi) s i' j' k') := by
  refine ⟨⟨⟨?_, ?_, rfl⟩, ⟨?_, ?_, rfl⟩⟩, fun {A} _ _ s H => ⟨⟨H.mul_inv, H.inv_mul⟩,
    fun χ₃ χ₁ h3 h1 i j k i' j' k' => ?_⟩⟩
  · rw [smul_eq_mul]; linear_combination hq
  · rw [smul_eq_mul]; linear_combination hq
  · rw [smul_eq_mul]; linear_combination hq
  · rw [smul_eq_mul]; linear_combination hq
  have e3p : ∀ i j k, χ₃ (wordProton4 (q - qi) s i j k) = symProton4 q qi := fun i j k => by
    simp only [wordProton4, wordB3, map_mul, map_pow, map_sub, map_smul, map_one, h3, smul_eq_mul,
      map_ofNat, symProton4, symB3, symUp, symMixed2]
    ring
  have e3n : ∀ i j k, χ₃ (wordNeutron4 (q - qi) s i j k) = symNeutron4 q qi := fun i j k => by
    simp only [wordNeutron4, wordB3, map_mul, map_pow, map_sub, map_smul, map_one, h3, smul_eq_mul,
      map_ofNat, symNeutron4, symB3, symDown, symMixed2]
    ring
  have e1p : χ₁ (wordProton4 (q - qi) s i j k) = altProton4 q qi := by
    simp only [wordProton4, wordB3, map_mul, map_pow, map_sub, map_smul, map_one, h1, smul_eq_mul,
      map_ofNat, altProton4, altB3, altUp, altMixed2]
    ring
  have e1n : χ₁ (wordNeutron4 (q - qi) s i j k) = altNeutron4 q qi := by
    simp only [wordNeutron4, wordB3, map_mul, map_pow, map_sub, map_smul, map_one, h1, smul_eq_mul,
      map_ofNat, altNeutron4, altB3, altDown, altMixed2]
    ring
  rw [e3p, e3n, e3p, e3n, e1p, e1n]
  exact four_term_pair_nucleon q qi hq

end Words

end QOU.Confinement
