import Mathlib.Tactic

/-!
# The β-decay scale: the datum C3 needs, and the unit residue `g(1)`

`DecayConjectures.DecayEnergyScale` (C3) posits `Q_β = |ε|·E₀`. This file records two exact
facts about that posit, with no measured value anywhere.

1. **The datum.** If energy conservation `Q_β = Δm − m_e` holds with `Δm = m_n − m_p`, then
   `E₀` is fixed by `Δm`, and conversely (`scale_iff_splitting`). So C3 is equivalent to an
   independently computed neutron–proton splitting. The mass channel has no such splitting:
   its unit-trace scale `2 m_μ [3]_q!/q³` multiplies a trace on which `n` and `p` agree
   (`DecayConjectures.photonPair_trace_n_eq_p`), so it cannot supply `Δm`.
2. **The residue.** Every unit written `U = m_e/((q−1)·g(q))` contributes `1/g(1)` to the
   classical value. The three derived units (E₀, U-1 = `m_e/f`, and the canonical tower-summed
   scale) all have `g(1) = 1` (`g_E0_one`, `g_U1_one`, `g_canon_one`). So no derived unit
   changes the classical value `3/4`; the only `g(1) ≠ 1` in the corpus is the post-hoc closure
   reading, which is not derived and is not adopted here.
-/

namespace QOU.QBeta.ScaleDatum

/-- C3 with energy conservation: the scale is determined by the splitting and conversely.
Stated over any commutative ring, with `a` an explicit inverse of `|ε|` (`e * a = 1`). -/
theorem scale_iff_splitting {R : Type*} [CommRing R] (E₀ e a Δm mₑ : R) (ha : e * a = 1) :
    (e * E₀ = Δm - mₑ) ↔ E₀ = (Δm - mₑ) * a := by
  constructor
  · intro h; rw [← h]; linear_combination (-E₀) * ha
  · intro h; rw [h]; linear_combination (Δm - mₑ) * ha

/-- E₀ = `m_e/(q(q−1))`: `g = q`. -/
def gE0 (q : ℚ) : ℚ := q
/-- U-1 = `m_e/f`, `f = q²(q²−1)/(q⁴+1)`: `g = q²(q+1)/(q⁴+1)`. -/
def gU1 (q : ℚ) : ℚ := q ^ 2 * (q + 1) / (q ^ 4 + 1)
/-- Canonical scale `m_e(q⁴+1)/((q²−1)(2q−1))`: `g = (q+1)(2q−1)/(q⁴+1)`. -/
def gCanon (q : ℚ) : ℚ := (q + 1) * (2 * q - 1) / (q ^ 4 + 1)

theorem g_E0_one : gE0 1 = 1 := rfl
theorem g_U1_one : gU1 1 = 1 := by norm_num [gU1]
theorem g_canon_one : gCanon 1 = 1 := by norm_num [gCanon]

/-- The U-1 residue really is `f`'s: `(q−1)·gU1 q = f q`. -/
theorem gU1_matches_f (q : ℚ) :
    (q - 1) * gU1 q = q ^ 2 * (q ^ 2 - 1) / (q ^ 4 + 1) := by
  unfold gU1; ring

/-- The canonical residue matches the canonical scale's denominator. -/
theorem gCanon_matches (q : ℚ) :
    (q - 1) * gCanon q = (q ^ 2 - 1) * (2 * q - 1) / (q ^ 4 + 1) := by
  unfold gCanon; ring

end QOU.QBeta.ScaleDatum
