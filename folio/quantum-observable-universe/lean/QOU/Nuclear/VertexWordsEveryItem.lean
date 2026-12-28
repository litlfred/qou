import QOU.Nuclear.NucleonDownQuarkStrand

/-!
# Vertex words see no strand sign: every item in one theorem

`vertex_words_every_item` states together: every multiplicative map on braid words with one value
`a` on all `σᵢ` and the inverse value on all `σᵢ⁻¹` is `1` on products of vertices, and their writhe
is `0`; a single crossing is no product of vertices; and the word `V³` is a pure braid in which the
signed crossings of every two strands, and of every one strand, add up to `0`.
-/

namespace QOU.Nuclear.NucleonDownQuarkStrand

open QOU.Mass.GammaGammaWordSelection

/-- **Vertex words carry no strand sign.** -/
theorem vertex_words_every_item :
    (∀ {R : Type*} [CommMonoid R] (χ : Word → R) (a b : R), a * b = 1 → χ [] = 1 →
      (∀ u v, χ (u ++ v) = χ u * χ v) → (∀ i, χ [⟨i, true⟩] = a) → (∀ i, χ [⟨i, false⟩] = b) →
      ∀ w, GammaGammaWord w → χ w = 1) ∧
    (∀ w, GammaGammaWord w → writhe w = 0) ∧
    (∀ (i : ℕ) (s : Bool), ¬ GammaGammaWord [⟨i, s⟩]) ∧
    (core = vertex 0 ++ (vertex 0 ++ vertex 0) ∧
      finalPos [0, 1, 2] core = [0, 1, 2] ∧
      (∀ a < 3, ∀ b < 3, a ≠ b → link [0, 1, 2] core a b = 0) ∧
      ∀ s < 3, involve [0, 1, 2] core s = 0) := by
  refine ⟨fun χ a b hab h1 hm ha hb w hw => ?_, fun w hw => writhe_eq_zero hw,
    quark_letter_not_gammaGamma, by decide, by decide, by decide, by decide⟩
  induction hw with
  | nil => exact h1
  | cons i _ ih =>
    rw [hm, ih, mul_one, show vertex i = [⟨i, true⟩] ++ [⟨i + 1, false⟩] from rfl, hm, ha, hb, hab]

end QOU.Nuclear.NucleonDownQuarkStrand
