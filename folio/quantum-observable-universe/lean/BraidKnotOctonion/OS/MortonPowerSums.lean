/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Ribbon
import BraidKnotOctonion.OS.NonVacuity
import BraidKnotOctonion.MortonMurphyPowerSums

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Morton 2001, Theorem 3.9, in the Homfly skein

`OSCat q qi t δ` is the skein category of oriented tangles: words in `E` (up) and `F` (down), and
tangles modulo the Homfly relations with `q = s`, `qi = s⁻¹`, `t = v⁻¹` and
`(s - s⁻¹) δ = v⁻¹ - v` (`Good`). It is defined by Brundan's generators and relations, not by
diagrams up to Reidemeister moves. Its endomorphisms of `n` upward strands are Morton's skein `H_n`.

* `Letters.ribbon` (in `OS.Ribbon`): the category is ribbon, over every commutative ring.
* `morton_powerSum_skein`: Theorem 3.9 in the skein itself,
  `ψ_n(P_m) - ψ_0(P_m) = (s^m - s^{-m}) v^{-m} ∑_j T(j)^m`.
* `morton_powerSum_skein_exists`: the row idempotents that enter `P_m` exist, and are unique, as
  soon as every `1 + s^{-2} + ⋯ + s^{-2n}` is a unit.
* `hypotheses_satisfiable`: the hypotheses hold with `s ≠ s⁻¹` in a skein category that is not zero.

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators, Theorem 3.9
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory MathlibExt.BalancedCategory QOU.SchurWeyl
  QOU.OrientedSkein.Morton MathlibExt.MurphySeries

noncomputable section

variable {R : Type*} [CommRing R] {q qi t ti δ : R}

/-- The upward strand satisfies the Homfly skein relation for the braiding. -/
theorem skein_E (hg : Good q qi t ti δ) :
    letI := Letters.braided hg
    Skein q qi (OSCat.E q qi t δ) := by
  letI := Letters.braided hg
  have e : β_ (OSCat.E q qi t δ) (OSCat.E q qi t δ) = Letters.SIso hg :=
    Iso.ext (Letters.br_EE hg)
  refine ⟨hg.hq, ?_⟩
  rw [e]
  exact sub_sub_cancel _ _

/-- The twist on the upward strand is `v⁻¹ = t`. -/
theorem twist_E (hg : Good q qi t ti δ) :
    letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
    twist (OSCat.E q qi t δ) = t • 𝟙 _ :=
  Letters.th_single hg true

/-- **Morton 2001, Theorem 3.9, in the Homfly skein**:
`ψ_n(P_m) - ψ_0(P_m) = (s^m - s^{-m}) v^{-m} ∑_j T(j)^m`, with `q = s` and `t = v⁻¹`.

Cited result: arxiv-math-0102098v1#theorem:3.9 -/
theorem morton_powerSum_skein (hg : Good q qi t ti δ) {H : ∀ n, Hecke R q qi n}
    (hH : RowIdempotents R q qi hg.hq H) (n m : ℕ) :
    letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
    psiE (strands (OSCat.E q qi t δ) n) (powerSumElt (skein_E hg) H m) -
        Morton.beside (strands (OSCat.E q qi t δ) n) (powerSumElt (skein_E hg) H m) =
      ((q ^ m - qi ^ m) * t ^ m) • ∑ j, murphy (OSCat.E q qi t δ) n j ^ m := by
  letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
  exact morton_powerSum (skein_E hg) (twist_E hg) hH n m

/-- Theorem 3.9 with the row idempotents constructed. -/
theorem morton_powerSum_skein_exists (hg : Good q qi t ti δ)
    (hc : ∀ n, IsUnit (cc qi (n + 1))) :
    ∃! H : ∀ n, Hecke R q qi n, RowIdempotents R q qi hg.hq H ∧ ∀ n m : ℕ,
      letI := Letters.braided hg; letI := Letters.rigid hg; letI := Letters.ribbon hg
      psiE (strands (OSCat.E q qi t δ) n) (powerSumElt (skein_E hg) H m) -
          Morton.beside (strands (OSCat.E q qi t δ) n) (powerSumElt (skein_E hg) H m) =
        ((q ^ m - qi ^ m) * t ^ m) • ∑ j, murphy (OSCat.E q qi t δ) n j ^ m := by
  obtain ⟨H, hH⟩ := RowIdempotents.exists hg.hq hc
  exact ⟨H, ⟨hH, morton_powerSum_skein hg hH⟩, fun H' h' => h'.1.unique hH⟩

/-- **The hypotheses are satisfiable** with `s = 2 ≠ s⁻¹`, `v⁻¹ = 2`, `δ = 1`, in a skein category
that is not zero. -/
theorem hypotheses_satisfiable :
    Good (2 : ℚ) (1 / 2) 2 (1 / 2) 1 ∧ (2 : ℚ) ≠ 1 / 2 ∧ (∀ n, IsUnit (cc (1 / 2 : ℚ) (n + 1))) ∧
      𝟙 (𝟙_ (OSCat (2 : ℚ) (1 / 2) 2 1)) ≠ 0 := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num⟩, by norm_num, fun n => ?_, ?_⟩
  · have h0 : ∀ n, 0 ≤ cc (1 / 2 : ℚ) n := by
      intro n
      induction n with
      | zero => exact le_rfl
      | succ n ih => rw [cc]; positivity
    exact isUnit_iff_ne_zero.2 (by rw [cc]; have := h0 n; positivity)
  · have h : ∀ d : ℚ, d = 2 * (1 / 2) → 𝟙 (𝟙_ (OSCat (2 : ℚ) (1 / 2) 2 d)) ≠ 0 := by
      rintro _ rfl
      exact OSCat.id_unit_ne_zero (2 : ℚ) (1 / 2) 2 (by norm_num)
    exact h 1 (by norm_num)

end

end QOU.OrientedSkein.OS
