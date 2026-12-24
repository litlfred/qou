/-
# Mathlib-gap infra: the first Euler–Maclaurin correction (bean qou-shrp, step 2)

Mathlib has **no** Euler–Maclaurin formula.  The `qou-shrp` route to van der
Veen's `½` needs only its first correction, and only in the form that pins a
constant rather than one carrying an abstract modulus of continuity — so this
file proves the *monotone-derivative* version, which squeezes:

for `f` differentiable with **antitone** derivative on `[a, a+h]`,

    (h²/2)·f′(a+h)  ≤  ∫_a^{a+h} (f(a+h) − f(u)) du  ≤  (h²/2)·f′(a),

and, summed over the uniform grid `x_i = i·h`,

    (h²/2)·Σ_{i<n} f′(x_{i+1})  ≤  Σ_{i<n} ∫_{cell_i} (f(x_{i+1}) − f(u)) du
                                ≤  (h²/2)·Σ_{i<n} f′(x_i).

Both envelopes are `(h/2)` times a Riemann sum of `f′`, i.e. both converge to
`(h/2)·(f(nh) − f(0))` — the first Euler–Maclaurin term.  That is exactly the
`½` the antitone squeeze of `LogSineSmoothPart` could not pin (measured:
`computations/logsine_smooth_defect_constant.py`).

The proof needs no Fubini and no modulus bookkeeping: the mean value theorem
turns `f(a+h) − f(u)` into `(a+h−u)·f′(ξ)` with `ξ` in the cell, antitonicity
brackets `f′(ξ)` between the endpoint values, and `∫_a^{a+h} (a+h−u) du = h²/2`
does the rest.

Nothing here is QOU-specific; it is stated in Mathlib style for a general `f`
and is a candidate for upstreaming.  Authored under the owner's standing
authorisation to add Mathlib infrastructure rather than route around a gap.

Archimedean step: T2 grid_defect_bracket (first-order Euler–Maclaurin bracket on a grid).
-/

/-
**RETRACTION (2026-08-19) — this file did NOT close an infrastructure gap.**

Its header and the PR that landed it (#5297) said Mathlib has no
Euler-Maclaurin formula and that this is therefore a genuine gap.  Mathlib's
half is true.  The corpus half is false: `QOU/MathlibExt/CompositeEulerMaclaurin.lean`
has carried `abs_integral_sub_composite_le_osc` -- the **composite** rule, with
the `B_2` term and an `O(h^2)` oscillation error -- since 2026-08-10, nine days
before this file was written, alongside `TrapezoidRule.lean` and a worked
application to `logSinc` in `QOU/Knot/LogSincNearZero.lean`.

What survives: the bracket below needs only `f'` **antitone**, where the
composite rule needs a continuous `f''`.  That weaker hypothesis is a real
difference and is why the file is kept rather than deleted.  But for any
application where `f''` exists, prefer the composite rule -- it identifies the
`O(h)` coefficient as `h^2/12 * (f'(b) - f'(a))` where this file only bounds it,
and the bound here is exactly 6x loose.

Full account, including the root cause (the AGENTS.md corpus-grep checklist was
not run before declaring the gap):
`docs/audits/2026-08-19-qou-shrp-duplicated-corpus-euler-maclaurin.md`.
-/

import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.KashaevLevelProduct

namespace QOU.Knot

/-! Archimedean step: T3 `sub_bracket_of_antitoneOn_deriv`. The remaining 4 statement(s) of this file are one per module in the `EulerMaclaurinFirst/` chain; import `QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe` for all of them. -/

open Real MeasureTheory

-- `cell_defect_width_nonneg` lives in `QOU.Core.KashaevLevelProduct` (any ordered field).
export QOU.Core.KashaevLevelProduct (cell_defect_width_nonneg)

/-- The mean-value bracket for an antitone derivative: on `u ≤ b`,
    `(b−u)·f′(b) ≤ f b − f u ≤ (b−u)·f′(u)`. -/
theorem sub_bracket_of_antitoneOn_deriv {f f' : ℝ → ℝ} {a b u : ℝ}
    (hderiv : ∀ x ∈ Set.Icc a b, HasDerivAt f (f' x) x)
    (hanti : AntitoneOn f' (Set.Icc a b))
    (hau : a ≤ u) (hub : u ≤ b) :
    (b - u) * f' b ≤ f b - f u ∧ f b - f u ≤ (b - u) * f' u := by
  rcases eq_or_lt_of_le hub with rfl | hlt
  · simp
  · -- MVT on [u, b]
    have hsub : Set.Icc u b ⊆ Set.Icc a b := Set.Icc_subset_Icc hau le_rfl
    have hcont : ContinuousOn f (Set.Icc u b) := fun x hx =>
      ((hderiv x (hsub hx)).continuousAt).continuousWithinAt
    have hio : ∀ x ∈ Set.Ioo u b, HasDerivAt f (f' x) x := fun x hx =>
      hderiv x (hsub (Set.mem_Icc.mpr ⟨hx.1.le, hx.2.le⟩))
    obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope f f' hlt hcont hio
    have hcmem : c ∈ Set.Icc a b :=
      ⟨le_trans hau hc.1.le, hc.2.le⟩
    have humem : u ∈ Set.Icc a b := ⟨hau, hub⟩
    have hbmem : b ∈ Set.Icc a b := ⟨le_trans hau hub, le_rfl⟩
    have hbu : (0:ℝ) < b - u := by linarith
    have hfc : f b - f u = (b - u) * f' c := by
      field_simp at hslope
      linarith [hslope]
    constructor
    · have : f' b ≤ f' c := hanti hcmem hbmem hc.2.le
      nlinarith [this, hbu]
    · have : f' c ≤ f' u := hanti humem hcmem hc.1.le
      nlinarith [this, hbu]


end QOU.Knot
