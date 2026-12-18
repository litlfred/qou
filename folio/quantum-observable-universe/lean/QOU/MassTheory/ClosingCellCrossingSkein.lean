/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.

# The closing-cell residue `q²` is the skein change of basis `σ = q − e`

The 2026-12-06 closing-handle audit found that the production weight of a triangle closing a
cycle, `z_D = q³/(q² + 1)`, equals the disc (cup-cap) value `τ(e) = 1/[2]` times `q²`, and left
open which object supplies the `q²`. This file shows that no framing is needed. The Hecke
generator and the Temperley–Lieb cap are related by the skein relation `σ = q·1 − e`, so for any
trace with `τ 1 = 1` and loop value `τ(e)·[2] = 1`:

* `τ σ = q² · τ e` (`trace_crossing_eq_qsq_trace_cap`): the `q²` is `q[2] − 1`, the ratio of the
  crossing to the cap;
* `τ σ · (q² + 1) = q³` (`trace_crossing_zD`): the crossing's value is the convention-D Markov
  parameter;
* `τ e = q − τ σ` (`trace_cap_eq_split_sub_crossing`): in the basis `{1, σ}` used by the
  connected-channel rule (`DeuteronConwaySkeinJet.connected_part_cube`), the cap is the split term
  `q·1` minus one crossing.

So "one Markov step per closing triangle" and "one crossing per closing triangle" are the same
statement. The disc reading at framing 0 is the cap, whose connected part in the `{1, σ}` basis
is `−σ`. The trace does not fix which letter a closing cell carries. The ruled bond word
(owner ruling 2026-12-07) is the cap `e = q − σ`, so under that ruling a closing cell carries caps
and the per-triangle `z_D` is the crossing reading, off by exactly `q²`. Ring-first: `q⁻¹` enters as `qi` with `q·qi = 1`, and nothing is divided. The trace is a plain
function `τ : A → K` with the two linearity facts used (subtraction, and scalars through
`algebraMap`), so the file stays at stage T2 (no linear-map bundle).
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.MassTheory.ClosingCellCrossingSkein

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The cap in terms of the crossing: under `σ = q·1 − e` and `τ 1 = 1`, `τ e = q − τ σ`. -/
theorem trace_cap_eq_split_sub_crossing {q : K} {σ e : A} (hσ : σ = algebraMap K A q - e)
    (τ : A → K)
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y) (hsc : ∀ c : K, τ (algebraMap K A c) = c * τ 1)
    (h1 : τ 1 = 1) : τ e = q - τ σ := by
  have : τ σ = q - τ e := by
    rw [hσ, hsub, hsc, h1, mul_one]
  rw [this]; ring

/-- **The closing-cell residue.** With `q·qi = 1`, loop value `τ e · (q + qi) = 1` (that is,
`τ e = 1/[2]`) and `σ = q·1 − e`: the crossing's value is `q²` times the cap's. -/
theorem trace_crossing_eq_qsq_trace_cap {q qi : K} (hq : q * qi = 1) {σ e : A}
    (hσ : σ = algebraMap K A q - e) (τ : A → K)
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y) (hsc : ∀ c : K, τ (algebraMap K A c) = c * τ 1)
    (h1 : τ 1 = 1)
    (hloop : τ e * (q + qi) = 1) : τ σ = q ^ 2 * τ e := by
  have hc := trace_cap_eq_split_sub_crossing hσ τ hsub hsc h1
  have hs : τ σ = q - τ e := by rw [hc]; ring
  rw [hs]
  linear_combination (-q) * hloop + τ e * hq

/-- The same residue in the edge-share audit's form: `τ σ · [2] = q²`. -/
theorem trace_crossing_mul_qint_two {q qi : K} (hq : q * qi = 1) {σ e : A}
    (hσ : σ = algebraMap K A q - e) (τ : A → K)
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y) (hsc : ∀ c : K, τ (algebraMap K A c) = c * τ 1)
    (h1 : τ 1 = 1)
    (hloop : τ e * (q + qi) = 1) : τ σ * (q + qi) = q ^ 2 := by
  rw [trace_crossing_eq_qsq_trace_cap hq hσ τ hsub hsc h1 hloop]
  linear_combination q ^ 2 * hloop

/-- The crossing's value is the convention-D Markov parameter: `τ σ · (q² + 1) = q³`. -/
theorem trace_crossing_zD {q qi : K} (hq : q * qi = 1) {σ e : A}
    (hσ : σ = algebraMap K A q - e) (τ : A → K)
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y) (hsc : ∀ c : K, τ (algebraMap K A c) = c * τ 1)
    (h1 : τ 1 = 1)
    (hloop : τ e * (q + qi) = 1) : τ σ * (q ^ 2 + 1) = q ^ 3 := by
  have h := trace_crossing_mul_qint_two hq hσ τ hsub hsc h1 hloop
  linear_combination q * h + (-(τ σ)) * hq

end QOU.MassTheory.ClosingCellCrossingSkein
