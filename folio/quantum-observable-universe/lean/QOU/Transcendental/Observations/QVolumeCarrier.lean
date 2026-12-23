/-
# One object for both electron and muon: what it must satisfy

W6, beans `qou-91w7` / `qou-6gf9`, issue #9164. Owner choice 2026-11-23: search for one
derived weight that gives the electron a finite value and the muon `Vol(4₁)/ℏ_q²`.

Two families are in the corpus or close to it.

* **Traces** (`ElectronUnitSplit`): the electron is finite (`τ_e(1) = 1/2`), but every single
  trace is finite at `q = 1`, so the muon cannot have the double pole the carrier needs
  (`EnergyScaleMap.muon_carrier_not_trace_ratio`).
* **A q-volume.** `G(z; q) = Σ_{n ≥ 1} zⁿ/(1 − q⁻ⁿ)²`, summed over the ideal tetrahedra of a
  triangulation. The factor `1 − q⁻ⁿ` is exactly `ℏ_q · [n]'` with `[n]' = Σ_{k<n} q⁻ᵏ`
  (`one_sub_pow_eq`), so `ℏ_q² · G → Li₂(z)` as `q → 1` and
  `2 Im G(e^{iπ/3}; q) ~ Vol(4₁)/ℏ_q²`. This is why the carrier's `ℏ_q` is `1 − q⁻¹` and not
  `log q` or `q − q⁻¹`. But a link with no tetrahedra (the Hopf closure of the electron) gets
  the empty sum `0`.

So neither family alone is the object. The natural joint candidate is the sum
`W = T + c · G`. `sum_family_leading` computes its carrier at leading order, and
`sum_family_forces_c` shows that the carrier forces `c = T_e(1)`, the electron's classical trace
(`1/2` for the ruled electron). That is a necessary condition, not a derivation of `c`: nothing in
either family produces the coefficient `c`, and it must not be set to `1/2` because that value makes
the carrier come out. The limit `ℏ_q² G → Vol` is taken as a hypothesis here (Euler–Maclaurin;
the probe measures it). It is not formalised.
-/
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

namespace QOU.Observations.QVolumeCarrier

/-! Archimedean step: T3 `sum_family_leading`. The remaining 1 statement(s) of this file are one per module in the `QVolumeCarrier/` chain; import `QOU.Transcendental.Observations.QVolumeCarrier.SumFamilyForcesC` for all of them. -/

open Filter Topology

/-- **`1 − xⁿ = (1 − x) · Σ_{k<n} xᵏ`** in any ring. At `x = q⁻¹` the q-volume's denominator
factors through `ℏ_q = 1 − q⁻¹`. -/
theorem one_sub_pow_eq {R : Type*} [Ring R] (x : R) (n : ℕ) :
    1 - x ^ n = (1 - x) * ∑ k ∈ Finset.range n, x ^ k :=
  (mul_neg_geom_sum x n).symm

/-- **Leading carrier of the sum family `W = T + c·G`.** Over any topological ring `R` and
filter `l` (such as `𝓝[>] (1 : ℝ)`), suppose the muon trace has a finite limit along `l`,
`ℏ_q → 0`, and `ℏ_q² G_μ → V`. Then `ℏ_q² W_μ → c·V`. (The electron has no tetrahedra,
`G_e = 0`, so `W_e = T_e`, and dividing by it gives the carrier `c·V / T_e(1)`.) -/
theorem sum_family_leading {α R : Type*} [CommRing R] [TopologicalSpace R]
    [IsTopologicalRing R] {l : Filter α}
    (h Tmu Gmu : α → R) (tmu V c : R)
    (hh : Tendsto h l (𝓝 0)) (hTmu : Tendsto Tmu l (𝓝 tmu))
    (hG : Tendsto (fun q => h q ^ 2 * Gmu q) l (𝓝 V)) :
    Tendsto (fun q => h q ^ 2 * (Tmu q + c * Gmu q)) l (𝓝 (c * V)) := by
  have := ((hh.pow 2).mul hTmu).add (hG.const_mul c)
  rw [zero_pow two_ne_zero, zero_mul, zero_add] at this
  exact this.congr fun q => by ring

end QOU.Observations.QVolumeCarrier
