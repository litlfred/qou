import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import MathlibExt.BorelRank
import MathlibExt.RationalKGroup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# From Borel's stable generators to the ranks of the K-groups

Borel computes the stable real cohomology of an arithmetic group such as `GL(𝓞 F)` as an exterior
algebra.  Apart from classes of degree 1, which come from the units, its generators are

* one in each degree `5, 9, 13, …` for every real place of `F`;
* one in each degree `3, 5, 7, …` for every complex place of `F`.

The primitive part of an exterior algebra on generators of odd degree is spanned by the
generators.  This file does the count that remains: if the primitive part of `H_m(GL(O); ℚ)` has a
basis indexed by the generators of degree `m`, for every `m ≥ 2`, then the rational K-groups of
`O` have the ranks in Borel's formula.

**The existence of such bases is a hypothesis here.**  For orders in number fields it is Borel's
theorem, proved in `QOU.MathlibExt.BorelRankTheorem`.  Conversely the ranks give back such bases, so the two forms are equivalent.

References:
- Borel (1974), *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7, 235-272.
-/

namespace KTheory

/-- The stable generators for `r₁` real and `r₂` complex places: the pair `(v, i)` is the `i`-th
generator at the place `v`, counted from `0`. -/
abbrev StableGenerator (r₁ r₂ : ℕ) : Type := (Fin r₁ ⊕ Fin r₂) × ℕ

namespace StableGenerator

variable {r₁ r₂ : ℕ}

/-- The degree of a generator: `4 i + 5` at a real place and `2 i + 3` at a complex place. -/
def degree : StableGenerator r₁ r₂ → ℕ
  | (.inl _, i) => 4 * i + 5
  | (.inr _, i) => 2 * i + 3

/-- There is no generator of even degree. -/
theorem isEmpty_even (n : ℕ) : IsEmpty {g : StableGenerator r₁ r₂ // degree g = 2 * n} := by
  refine ⟨?_⟩
  rintro ⟨⟨_ | _, i⟩, h⟩ <;> simp only [degree] at h <;> omega

/-- For `n ≥ 2` even, there is one generator of degree `2 n - 1` for each complex place. -/
def equivOfEven {n : ℕ} (hn : 2 ≤ n) (he : n % 2 = 0) :
    {g : StableGenerator r₁ r₂ // degree g = 2 * n - 1} ≃ Fin r₂ where
  toFun
    | ⟨(.inl _, i), h⟩ => absurd h (by simp only [degree]; omega)
    | ⟨(.inr v, _), _⟩ => v
  invFun v := ⟨(.inr v, n - 2), by simp only [degree]; omega⟩
  left_inv := by
    rintro ⟨⟨v | v, i⟩, h⟩
    · simp only [degree] at h; omega
    · simp only [degree] at h
      simp only [Subtype.mk.injEq, Prod.mk.injEq, true_and]
      omega
  right_inv _ := rfl

/-- For `n ≥ 2` odd, there is one generator of degree `2 n - 1` for each place. -/
def equivOfOdd {n : ℕ} (hn : 2 ≤ n) (ho : n % 2 = 1) :
    {g : StableGenerator r₁ r₂ // degree g = 2 * n - 1} ≃ Fin r₁ ⊕ Fin r₂ where
  toFun g := g.1.1
  invFun
    | .inl v => ⟨(.inl v, (n - 3) / 2), by simp only [degree]; omega⟩
    | .inr v => ⟨(.inr v, n - 2), by simp only [degree]; omega⟩
  left_inv := by
    rintro ⟨⟨v | v, i⟩, h⟩ <;> simp only [degree] at h <;>
      simp only [Subtype.mk.injEq, Prod.mk.injEq, true_and] <;> omega
  right_inv := by rintro (v | v) <;> rfl

/-- The number of generators of degree `2 n - 1` is the rank in Borel's formula. -/
theorem natCard_odd {n : ℕ} (hn : 2 ≤ n) :
    Nat.card {g : StableGenerator r₁ r₂ // degree g = 2 * n - 1} =
      BorelRank.borelRankPredicted n r₁ r₂ := by
  rcases Nat.mod_two_eq_zero_or_one n with h | h
  · simp [Nat.card_congr (equivOfEven hn h), BorelRank.borelRankPredicted, h]
  · simp [Nat.card_congr (equivOfOdd hn h), BorelRank.borelRankPredicted, h]

theorem finite_odd {n : ℕ} (hn : 2 ≤ n) :
    Finite {g : StableGenerator r₁ r₂ // degree g = 2 * n - 1} := by
  rcases Nat.mod_two_eq_zero_or_one n with h | h
  · exact Finite.of_equiv _ (equivOfEven hn h).symm
  · exact Finite.of_equiv _ (equivOfOdd hn h).symm

end StableGenerator

variable (O : Type) [Ring O] (r₁ r₂ : ℕ)

/-- The rational K-groups of `O` have the ranks in Borel's formula for `r₁` real and `r₂` complex
places: `K_{2n}(O)_ℚ = 0` for `n ≥ 1`, and for `n ≥ 2` the space `K_{2n-1}(O)_ℚ` is
finite-dimensional, of dimension `r₂` for `n` even and `r₁ + r₂` for `n` odd. -/
def HasBorelRanks : Prop :=
  (∀ n : ℕ, 1 ≤ n → Subsingleton (RationalK O (2 * n))) ∧
    ∀ n : ℕ, 2 ≤ n → Module.Finite ℚ (RationalK O (2 * n - 1)) ∧
      Module.finrank ℚ (RationalK O (2 * n - 1)) = BorelRank.borelRankPredicted n r₁ r₂

/-- The primitive part of `H_m(GL(O); ℚ)` has, for every `m ≥ 2`, a basis indexed by the stable
generators of degree `m`.  For `O = 𝓞 F` this is Borel's computation. -/
def HasStableGenerators : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    Nonempty (Module.Basis {g : StableGenerator r₁ r₂ // g.degree = m} ℚ (RationalK O m))

variable {O r₁ r₂}

/-- **Conditional.**  If the primitive part of the rational homology of `GL(O)` is spanned freely
by the stable generators, then the K-groups of `O` have the ranks in Borel's formula. -/
theorem HasStableGenerators.hasBorelRanks (h : HasStableGenerators O r₁ r₂) :
    HasBorelRanks O r₁ r₂ := by
  refine ⟨fun n hn => ?_, fun n hn => ?_⟩
  · obtain ⟨b⟩ := h (2 * n) (by omega)
    have := StableGenerator.isEmpty_even (r₁ := r₁) (r₂ := r₂) n
    exact b.repr.toEquiv.subsingleton
  · obtain ⟨b⟩ := h (2 * n - 1) (by omega)
    have := StableGenerator.finite_odd (r₁ := r₁) (r₂ := r₂) hn
    exact ⟨Module.Finite.of_basis b,
      (Module.finrank_eq_nat_card_basis b).trans (StableGenerator.natCard_odd hn)⟩

/-- The two forms of Borel's theorem are equivalent: `HasStableGenerators` asks for bases and not
for generators with any further property, so it says no more than the ranks do. -/
theorem hasBorelRanks_iff_hasStableGenerators :
    HasBorelRanks O r₁ r₂ ↔ HasStableGenerators O r₁ r₂ := by
  refine ⟨fun h m hm => ?_, HasStableGenerators.hasBorelRanks⟩
  obtain ⟨n, rfl | rfl⟩ := Nat.even_or_odd' m
  · have := h.1 n (by omega)
    have := StableGenerator.isEmpty_even (r₁ := r₁) (r₂ := r₂) n
    exact ⟨Module.Basis.empty _⟩
  · obtain ⟨hf, hr⟩ := h.2 (n + 1) (by omega)
    rw [show 2 * (n + 1) - 1 = 2 * n + 1 by omega] at hf hr
    have hc := StableGenerator.natCard_odd (r₁ := r₁) (r₂ := r₂) (n := n + 1) (by omega)
    have := StableGenerator.finite_odd (r₁ := r₁) (r₂ := r₂) (n := n + 1) (by omega)
    rw [show 2 * (n + 1) - 1 = 2 * n + 1 by omega] at hc this
    exact ⟨(Module.finBasis ℚ (RationalK O (2 * n + 1))).reindex
      (Finite.equivFinOfCardEq (hc.trans hr.symm)).symm⟩

end KTheory
