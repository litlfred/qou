import Mathlib.Tactic
import QOU.Nuclear.T3BondCountStrandReuse

/-!
# QOU.Nuclear.BondH4Additivity — the `h⁴` coefficient of a bond and the strand-reuse expansion

Target 6 of the nucleus A ≥ 5 formalisation (`docs/audits/2026-11-29-nucleus-routes-formalised.md`).

**Not proved: additivity from the trace.** The statement `L_A(G) = (3/4)h⁴·|E(G)| + O(h⁵)` for
every V³ bond graph is not derived here from the corpus trace lemmas. What is here:

1. **One bond, exact** (`one_sub_r₂_expansion`). With the one-bond closed form
   `1 − r₂ = h⁴(1+h²)(3+h²)/(4 + h² − 3h⁴ − h⁶)` (the derive-nuclei closed form, taken as the
   definition `oneMinusR₂`, not re-derived from the trace here),
   `1 − r₂ − (3/4)h⁴ = h⁶(13 + 13h² + 3h⁴)/(4(4 + h² − 3h⁴ − h⁶))`: the `h⁴` coefficient is
   `3/4` and the `h⁶` coefficient of `1 − r₂` is `13/16`, so `L₂ = −ln r₂` starts
   `(3/4)h⁴ + (13/16)h⁶`.
2. **The probe's expansion, as a named hypothesis** (`StrandReuseExpansion`). The exact
   ℤ[q] traces of `nucleus-3d-probes/` (12 cubic graphs, 4 trees, 2 four-cycles, 70 labellings)
   all satisfy `L_A(G) = |E|·L₂ − (3/4)·P·(h⁶ + h⁷) + O(h⁸)` with `P` the strand-reuse count of
   `T3BondCountStrandReuse`. That this holds for every graph is a conjecture; the class carries it.
3. **Consequence for cubic graphs** (`cubic_L_le`, `cubic_L_min`). Under the hypothesis and
   `reuse_ge_of_cubic`, `L_A ≤ |E|L₂ − (3/4)(A/2 + 2)(h⁶+h⁷) + C h⁸`, with equality of the leading
   terms at the minimal labelling. The `h⁶` correction to `L_A` is then `(3/8)A + 3/2` times
   `−(h⁶ + h⁷)`: affine in `A`, so per nucleon a volume piece and a `1/A` piece, with no
   `A^{2/3}` piece. (The `O(h⁸)` constant `C` depends on the graph; nothing here bounds it
   uniformly in `A`.)
-/

namespace QOU.Nuclear.BondH4Additivity

open QOU.Nuclear.T3BondCountStrandReuse

/-- The one-bond closed form `1 − r₂` as a function of `h`. -/
noncomputable def oneMinusR₂ (h : ℝ) : ℝ :=
  h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) / (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)

/-- **The `h⁴` and `h⁶` coefficients of one bond.** -/
theorem one_sub_r₂_expansion (h : ℝ) (hd : 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 ≠ 0) :
    oneMinusR₂ h - (3 / 4) * h ^ 4
      = h ^ 6 * (13 + 13 * h ^ 2 + 3 * h ^ 4) / (4 * (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)) := by
  unfold oneMinusR₂
  set d := 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 with hdd
  rw [div_sub' hd, div_eq_div_iff hd (mul_ne_zero four_ne_zero hd)]
  rw [hdd]
  ring

/-- The `h⁶` coefficient of `1 − r₂` is `13/16` (the remainder at `h = 0` of the bracket). -/
theorem h6_coefficient : (13 + 13 * (0 : ℝ) ^ 2 + 3 * 0 ^ 4) / (4 * (4 + 0 ^ 2 - 3 * 0 ^ 4 - 0 ^ 6))
    = 13 / 16 := by norm_num

variable {A : ℕ}

/-- **Named hypothesis: the strand-reuse expansion** of the bound-word log `L` of a bond set `E`
at the deformation `h ∈ (0, h₁]`, with one-bond log `L₂`. Observed exactly on every probe graph;
not derived. -/
structure StrandReuseExpansion (E : Finset (Fin A × Fin A)) where
  L : ℝ → ℝ
  L₂ : ℝ → ℝ
  h₁ : ℝ
  C : ℝ
  bound : ∀ h, 0 < h → h ≤ h₁ →
    |L h - (E.card * L₂ h - (3 / 4) * reuse E * (h ^ 6 + h ^ 7))| ≤ C * h ^ 8

/-- **Cubic graphs: the reuse correction is at least `(3/4)(A/2 + 2)(h⁶ + h⁷)`.** -/
theorem cubic_L_le (E : Finset (Fin A × Fin A)) (hord : ∀ p ∈ E, p.1 < p.2) (hA : 2 ≤ A)
    (hcub : ∀ v, deg E v = 3) (X : StrandReuseExpansion E) (h : ℝ) (hh : 0 < h) (hh₁ : h ≤ X.h₁) :
    X.L h ≤ E.card * X.L₂ h - (3 / 4) * ((A : ℝ) / 2 + 2) * (h ^ 6 + h ^ 7) + X.C * h ^ 8 := by
  have hb := X.bound h hh hh₁
  have hP : ((A : ℝ) + 4) ≤ 2 * (reuse E : ℝ) := by exact_mod_cast reuse_ge_of_cubic E hord hA hcub
  have hpos : 0 < h ^ 6 + h ^ 7 := by positivity
  have := (abs_le.mp hb).2
  nlinarith

/-- **At the minimal labelling the leading terms are affine in `A`.** If `2P = A + 4`, then
`|L − (|E| L₂ − (3/4)(A/2 + 2)(h⁶ + h⁷))| ≤ C h⁸`. -/
theorem cubic_L_min (E : Finset (Fin A × Fin A)) (hmin : 2 * reuse E = A + 4)
    (X : StrandReuseExpansion E) (h : ℝ) (hh : 0 < h) (hh₁ : h ≤ X.h₁) :
    |X.L h - (E.card * X.L₂ h - (3 / 4) * ((A : ℝ) / 2 + 2) * (h ^ 6 + h ^ 7))| ≤ X.C * h ^ 8 := by
  have hP : (reuse E : ℝ) = (A : ℝ) / 2 + 2 := by
    have : (2 * reuse E : ℝ) = A + 4 := by exact_mod_cast hmin
    linarith
  have := X.bound h hh hh₁
  rwa [hP] at this

end QOU.Nuclear.BondH4Additivity
