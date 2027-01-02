import BraidKnotOctonion.MarkovAssembly
import BraidKnotOctonion.WenzlMarkovCorner

/-!
# QOU.SchurWeyl.WenzlMarkovLevelR — the Markov condition at every integer level

`MarkovAssembly.markov_of_corner_identity` reduces the Markov condition to the per-corner identity;
`WenzlMarkovCorner.wenzlWeight_markov_corner` proves that identity at every level `r`.  This file is
the composition, and it is the statement bean `qou-j7ln` set out to reach:

`∑_{|L| = m+2} w_L · tr(ι y · σ_{m+1})|_L = z_r · ∑_{|ν| = m+1} w_ν · tr(y)|_ν`,

for `w = wenzlWeight r (q²)` and `z_r = Q^r/(q·[r]_Q)`.

| | |
|---|---|
| `markov_wenzlWeight` | **the Markov condition at every integer level `r`** |
| `markov_wenzlWeight_two` | conservativity: `r = 2` reproduces `markov_conventionD` |

The merged convention-D chain (#5575) is the `r = 2` case: `z_2 = q⁴/(q(1+q²)) = q³/(q²+1) = z_D`,
and `markov_wenzlWeight_two` derives that statement from this one rather than restating it.

## Scope

`r` is the Wenzl level — the number of variables in the principal specialisation — and is a positive
integer by construction.  This is a statement about **every point of the Wenzl lattice**, not about
arbitrary `z`, which is off it.

## Base ring (§7c)

Generic `[CommRing K]` with `q * qi = 1` and `GenericParameter.GenericUnits q`. No ordering, no `ℝ`.

LaTeX label: `thm:wenzl-markov-level-r`
-/

namespace QOU.SchurWeyl

variable {K : Type*} [CommRing K]
namespace SeminormalRep

open QOU.Mathlib _root_.LagrangeCoeffSum _root_.VandermondeUpdateRatio QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.SchurWeyl.HeckeInclusion

/-- `GenericUnits q` supplies `IsUnit (1 - (q^2)^n)` for every `n > 0`. -/
theorem gen_of_genericUnits {q : K} (hq2 : GenericParameter.GenericUnits q) :
    ∀ n : ℕ, 0 < n → IsUnit (1 - (q ^ 2 : K) ^ n) := by
  intro n hn
  have h := hq2 (2 * n : ℤ) (by omega)
  rw [show (2 * n : ℤ) = ((2 * n : ℕ) : ℤ) by push_cast; rfl,
    GenericParameter.rzpow_natCast, pow_mul] at h
  exact h

/-- `GenericUnits q` supplies `IsUnit (q^2 + 1)` (since `1 - q^4 = (1 - q^2)(1 + q^2)`). -/
theorem isUnit_sq_add_one_of_genericUnits {q : K} (hq2 : GenericParameter.GenericUnits q) :
    IsUnit (q ^ 2 + 1) := by
  have h := isUnit_levelBracket_of_gen (gen_of_genericUnits hq2) (r := 2) (by norm_num)
  rw [levelBracket_two, add_comm] at h
  exact h

/-- **The Markov condition for `wenzlWeight r (q²)`, at every integer level `r`.**

The `w`-weighted seminormal trace of `ι y · σ_{m+1}` over the diagrams of size `m + 2` is `z_r` times
the `w`-weighted trace of `y` over those of size `m + 1`, with

`z_r = Q^r · (q · [r]_Q)⁻¹`,  `Q = q²`. -/
theorem markov_wenzlWeight (q qi : K) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    {r : ℕ} (hr : r ≠ 0) {m : ℕ} (y : Hecke K q qi m) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
        wenzlWeight r (q ^ 2) L.1
          * ((seminormalRepOf q qi hqi hq2 (m + 1) L.2 (heckeIncl K q qi m y))
              * genMat q (m + 1) (by omega) L.2.ge).trace
      = (q ^ 2) ^ r * Ring.inverse (q * levelBracket r (q ^ 2))
        * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
            wenzlWeight r (q ^ 2) ν.1 * (seminormalRepOf q qi hqi hq2 m ν.2 y).trace :=
  markov_of_corner_identity hqi hq2 (wenzlWeight r (q ^ 2))
    (fun ν _ _c hc => wenzlWeight_markov_corner q (IsUnit.of_mul_eq_one qi hqi)
      (gen_of_genericUnits hq2) hr ν hc) y

/-- **Conservativity: at `r = 2` this *is* the merged convention-D statement.**

`z_2 = (q²)² · (q·[2]_{q²})⁻¹ = q³ · (q²+1)⁻¹ = z_D` and `wenzlWeight 2 (q²) = ocneanuWeight q z_D`. -/
theorem markov_wenzlWeight_two (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (y : Hecke K q qi m) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = m + 2},
        ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) L.1
          * ((seminormalRepOf q qi hqi hq2 (m + 1) L.2 (heckeIncl K q qi m y))
              * genMat q (m + 1) (by omega) L.2.ge).trace
      = (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          ocneanuWeight q (q ^ 3 * Ring.inverse (q ^ 2 + 1)) ν.1
            * (seminormalRepOf q qi hqi hq2 m ν.2 y).trace := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one qi hqi
  have hq21 : IsUnit (q ^ 2 + 1) := isUnit_sq_add_one_of_genericUnits hq2
  have hz : (q ^ 2 : K) ^ 2 * Ring.inverse (q * levelBracket 2 (q ^ 2))
      = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
    rw [levelBracket_two, add_comm (1 : K) (q ^ 2), Ring.mul_inverse_rev]
    have eqq := Ring.mul_inverse_cancel q hq
    linear_combination (q ^ 3 * Ring.inverse (q ^ 2 + 1)) * eqq
  have hmain := markov_wenzlWeight q qi hqi hq2 (r := 2) (by norm_num) y
  rw [hz] at hmain
  simpa only [wenzlWeight_two_eq_ocneanuWeight q hq hq21] using hmain

end SeminormalRep
end QOU.SchurWeyl
