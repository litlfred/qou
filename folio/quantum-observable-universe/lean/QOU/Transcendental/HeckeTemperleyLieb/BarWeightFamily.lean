/-
# Bar symmetry does not pin the averaging weight

The p-n interface is built as a convex combination of the two like-species
crossings, `f_pn = w·b_pp + (1-w)·b_nn`, and the corpus takes `w = 1/2 + δ/4`
(`bring_color_weighted`). The stated justification for the `1/2` is bar
invariance: `σ_avg = (σ + σ⁻¹)/2` is the bar-symmetric projection
(`prop:averaging-resonance-rule`). `QOU/Hecke/SymmetrySignAmGm.lean` then shows
that choice is what makes the symmetry energy come out with the wrong sign.

**This file shows bar invariance does not force `1/2`.** Under `q ↦ 1/q` the
bracket `[2]_q` is fixed while `b_pp = q²/[2]_q` and `b_nn = q⁻²/[2]_q` swap, so
invariance of `f_pn` requires

```
(1 - w̄ - w)·(b_pp - b_nn) = 0        i.e.        w̄ = 1 - w
```

for `q ≠ 1`. That is **one equation, not a determination**, and the family

```
w_k = q^{-k} / [2]_{q^k}          [2]_x := x + 1/x
```

satisfies it for every `k` (`QOU.Core.BarWeightAlgebra.weightBar_eq_one_sub`, with
`X = q^k`). The corpus's `1/2` is
the `k = 0` member and nothing selects it except the unstated extra assumption
that `w` carries no `q` — an undeformed bracket inside a deformed algebra.

## Where the sign lives on that family

`weight_strictAnti` gives `w_k` strictly decreasing in `k` for `q > 1`, and
`QOU.Core.BarWeightAlgebra.weight_eq_inv_sq_add_one` at `X = q` identifies
`w_1 = 1/(q²+1)`, which
`SymmetrySignAmGm.crossing_weight` shows lands exactly on the geometric mean.
Chaining those two with `SymmetrySignAmGm.delta_nonpos_iff` places every `k > 1`
strictly below the geometric mean — the SEMF side:

| `k` | `w_k` at `q₀` | `δ` | |
|---|---:|---:|---|
| **0** | **0.5** | **−0.0216177** | wrong — the corpus |
| 1 | 0.448018 | `0` | neutral: the geometric mean |
| 2 | 0.397148 | +0.0216177 | the SEMF sign |

`δ(w_k)` vanishes at exactly `k = 1` and is odd about it, measured in
`computations/qbeta/qbeta_bar_weight_family_probe.py`.

## What is derived here, and what is NOT

Derived: the invariance condition `w̄ = 1 - w`; that the family satisfies it for
all `k`; the monotonicity; and hence the **bound** `δ > 0 ⟺ k > 1`.

**Not derived: `k`.** `k = 2` gives the SEMF sign and is deliberately NOT adopted
on that basis — it is a target to check a future derivation against, never a
criterion to search on. The one member with an independent argument is `k = 1`,
which uses the framework's own bracket `[2]_q` and returns the loop value
`1/[2]_q` — and it gives **zero** symmetry term, not the SEMF one. Reported
rather than skipped past.

Bean `qou-79wa`; the open half of `qou-i01a`.

Archimedean step: T1 weight_strictAnti

Every identity of the family is a statement about the unit `X = q^k` of a commutative ring and
lives in `QOU.Core.BarWeightAlgebra`; the one real-exponent statement left here is the
monotonicity in the real index `k` (owner, 2026-12-04: one archimedean statement per module).
-/

import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
import QOU.Core.BarWeightAlgebra

namespace QOU.Hecke.BarWeightFamily

/-- The bar-symmetric weight family, `w_k = q^{-k}/(q^k + q^{-k})`. At `k = 0`
this is `1/2`, the corpus's averaging rule. -/
noncomputable def barWeight (q k : ℝ) : ℝ := q ^ (-k) / (q ^ k + q ^ (-k))

/-- Short alias `w` for `barWeight`. -/
noncomputable abbrev w (q k : ℝ) : ℝ := barWeight q k

/-- Its image under the bar involution `q ↦ 1/q`, written out. -/
noncomputable def wbar (q k : ℝ) : ℝ := q ^ k / (q ^ k + q ^ (-k))

/-- **`w_k` is strictly decreasing in `k`** for `q > 1`, so the family sweeps
monotonically from `1/2` downward. With `w_1 = 1/(q²+1)` this places every `k > 1`
strictly below the crossing — the region `SymmetrySignAmGm.delta_nonpos_iff`
identifies as the SEMF sign. -/
theorem weight_strictAnti {q : ℝ} (hq : 1 < q) {k l : ℝ} (hkl : k < l) :
    barWeight q l < barWeight q k := by
  have hq0 : (0 : ℝ) < q := by linarith
  have key : ∀ m : ℝ, barWeight q m = 1 / (q ^ (2 * m) + 1) := by
    intro m
    have hm : (0 : ℝ) < q ^ m := Real.rpow_pos_of_pos hq0 m
    have hnm : (0 : ℝ) < q ^ (-m) := Real.rpow_pos_of_pos hq0 (-m)
    have hprod : q ^ (2 * m) = q ^ m * q ^ m := by
      rw [← Real.rpow_add hq0]; ring_nf
    have hinv : q ^ (-m) = (q ^ m)⁻¹ := by
      rw [Real.rpow_neg hq0.le]
    have hs : q ^ m + q ^ (-m) ≠ 0 := by positivity
    rw [barWeight, hinv, hprod]
    field_simp
  rw [key k, key l]
  have hmono : q ^ (2 * k) < q ^ (2 * l) :=
    Real.rpow_lt_rpow_left_iff hq |>.mpr (by linarith)
  have h1 : (0 : ℝ) < q ^ (2 * k) + 1 := by positivity
  have h2 : (0 : ℝ) < q ^ (2 * l) + 1 := by positivity
  exact div_lt_div_of_pos_left one_pos h1 (by linarith)

/-! ## The index `k`, and what selects it

The family has a much simpler form than its definition suggests. Since
`b_pp/b_nn = q⁴`,

```
w_k = 1/(q^{2k} + 1) = 1/(1 + (b_pp/b_nn)^{k/2})
```

so **`k/2` is literally the power of the bond ratio used to weight the average**
(`QOU.Core.BarWeightAlgebra.weight_eq_inv_sq_add_one` at `X = q^k`). `k = 0` weights by ratio⁰ — flat; `k = 1` by its square
root; `k = 2` by the ratio itself. And the interface has the closed form

```
f_pn(k) = [2]_{q^{2-k}} / ([2]_q · [2]_{q^k})
```

(`QOU.Core.BarWeightAlgebra.interface_closed_form`), one expression covering the arithmetic mean at
`k = 0`, the geometric at `k = 1` and the harmonic at `k = 2`. The reflection
that makes `δ` odd about `k = 1` is one line from it: the reflection
(`QOU.Core.BarWeightAlgebra.interface_reflection`) gives
`f_pn(k)·f_pn(2-k) = 1/[2]_q²`, the squared loop value — so `k ↦ 2-k`
inverts the interface about the loop value, and `k = 1` is its only fixed point.

**Which members have an argument.** Two, and the enumeration is the point:

* **`k = 0`** — the undeformed limit. `w_0 = 1/2` is what "flat average" *means*,
  so it is derived, from an assumption the deformation contradicts. **Wrong sign.**
* **`k = 1`** — `QOU.Core.BarWeightAlgebra.interface_one_eq_loop_value`: the unique member whose interface
  factor *is* the loop value `1/[2]_q`, and the unique fixed point of the
  reflection. Two independent characterisations of the same point. **Zero.**

**Nothing in the SEMF-signed region `k > 1` has an argument.** `k = 2` (the
harmonic mean, weight `b_nn/(b_pp+b_nn)`) gives the right sign and is *not*
adopted for that reason. So the derivable prediction is `k = 1`: the p-n
interface contributes **no** symmetry energy, and the SEMF term comes from
outside this channel. Falsifiable, and the honest close.

Measured in `computations/qbeta/qbeta_averaging_index_k_probe.py`: the corpus's
actual weight `1/2 + δ/4` sits at `k = -0.00659` — **negative**, so its one
bar-breaking ingredient pushes away from `k > 1` rather than toward it.

Bean `qou-yf02`.
-/

end QOU.Hecke.BarWeightFamily
