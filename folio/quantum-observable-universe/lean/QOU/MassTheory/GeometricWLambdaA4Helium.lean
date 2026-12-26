/-
# The A=4 (⁴He) magnitude via the interface operator + s5-so3 geometric W_λ is a
# BRACKET, not a closure: the two canonical 0-fit reweightings straddle the AME target
# but neither hits it, and the normalized-measure bound does NOT exclude the target —
# WALL(scope-(a)), NOT a structural (b) exclusion.

Option-E PROBE 2 (the A=4 interface operator + `conj:s5-so3-fiber-action`), forward,
0-fit.  #4378 (`HeliumBrunnianDeficitMeasured`) measured `τ_L₄ > 1` for the genuine
4-component Brunnian link, so `c₄ = E₀·(1 − τ_L₄) < 0` is sign-COMPATIBLE with the
derived `μ₄ = −4.591 < 0`: the A=4 SIGN is settled and the MAGNITUDE became the live,
open test.  This file records the forward, 0-fit magnitude finding.

**The s5-so3 fiber action supplies a NORMALIZED color-tube weight.**  Per
`knots-particles-confinement/inter-nucleon-channel-color-tube.md` the color-tube weight `W_λ` from the
`S₅ ↔ SO(3)` fiber action is **normalised to `Σ_λ W_λ = 1`**, and the genuine geometric
(Beasley–Witten / WRT(S³/2I)) measure is `W_geom_λ = d_q(λ)²/D²`, `D² = Σ d_q²`
(`WLambdaMTCLocalizationObligation.lean` C1: `Σ W_geom = 1`, "NOT `[n]_q!`").

**The structural invariant (this file).**  A normalized non-negative measure `W`
(`Σ W_i = 1`, `W_i ≥ 0`) reweighting per-block characters `x_i` gives a WEIGHTED
AVERAGE, hence `|Σ_i W_i x_i| ≤ max_i |x_i|` (`normalized_reweight_abs_le_bound`).  So
the s5-so3 interface magnitude at the energy scale `E₀` is bounded by `E₀·max_λ|χ_λ|`.

**The A=4 forward measurement (0-fit, `s5so3_geometric_wlambda_a4_helium_probe.py` on the
canonical b0vf `H₁₂` per-block character table `chi-helium-4-h12-at-q0-50dps`).**
With `E₀ = m_e/(q₀(q₀−1)) ≈ 4.18598 MeV` and `max_λ|χ_λ| = 63.62` (at `λ=(6,3,3)`):

| object | value (MeV) | vs `B(⁴He)=28.296` | vs `|μ₄|=4.591` |
|---|---|---|---|
| production `E₀·Σ_λ y_λ|χ_λ|` (undershoot) | `0.24275` | `0.0086×` | `0.053×` |
| geometric `E₀·Σ_λ W_geom_λ|χ_λ|` (overshoot) | `60.32647` | `2.132×` | `13.14×` |
| bound `E₀·max_λ|χ_λ|` | `266.3285` | `9.412×` | `58.01×` |

The reweight ratio `r_geom = (Σ W_geom|χ|)/(Σ y|χ|) = 248.5` (the A=3 analog was `47.4`,
#4392 — the geometric measure concentrates on the super-exponentially large `d_q²` middle
blocks even more strongly at `n=12`).

**Reading.**  The two canonical 0-fit reweightings BRACKET both AME targets
(`0.243 < 4.591 < 60.33` and `0.243 < 28.296 < 60.33`) but NEITHER equals a target.  The
normalized-measure bound `E₀·max|χ| = 266 MeV` is ABOVE both targets, so the target lies
strictly inside the achievable span — it is **reachable in principle by some normalized
`W`**, hence this is **NOT a scope-(b) structural exclusion**.  An EXACT hit requires an
intermediate weight lying between production and geometric that is not fixed by either
canonical form — i.e. a **tuned weight = FIT**, declined.  So the s5-so3 interface
operator does **not** supply the A=4 magnitude as-is: **WALL(scope-(a))**, mirroring the
now-completely-bracketed A=3 magnitude.  `μ₄`/`B(⁴He)` are never inverted; nothing wired;
`free_parameters = 0`.  The table and the bracket are comparisons with data and stay in this
header; no theorem below contains a number from it.

Base ring (§7c): `ℝ`, since the bound is an `abs`/`≤` statement.

-- Ref: [leitner2026] computations/deltalambda/s5so3-geometric-wlambda-a4-helium.witness.json
   (forward 0-fit; B(⁴He)_AME & |μ₄| targets only, never inverted).
-- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors", Invent. Math. 92 (1988) 349-383.
-/
import Mathlib.Tactic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace QOU.MassTheory.GeometricWLambdaA4Helium

open Finset

/-! ### The structural invariant: a normalized reweighting is bounded by the max block -/

/-- **Weighted-average bound.**  Let `W : ι → ℝ` be a non-negative measure
(`0 ≤ W i`) that sums to one (`∑ W i = 1`), and let `x : ι → ℝ` be per-block values with
`|x i| ≤ B` for every `i`.  Then the reweighted total is bounded by `B`:

  `|∑ i, W i * x i| ≤ B`.

This is the structural reason the s5-so3 interface magnitude `E₀·Σ_λ W_λ χ_λ` (any
normalized color-tube weight `W`, geometric or otherwise) is bounded by `E₀·max_λ|χ_λ|`:
a normalized reweighting produces a weighted AVERAGE, never exceeding the largest block. -/
theorem normalized_reweight_abs_le_bound
    {ι : Type*} [Fintype ι] (W x : ι → ℝ) (B : ℝ)
    (hW : ∀ i, 0 ≤ W i) (hsum : ∑ i, W i = 1) (hbound : ∀ i, |x i| ≤ B) :
    |∑ i, W i * x i| ≤ B := by
  calc |∑ i, W i * x i|
      ≤ ∑ i, |W i * x i| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i, W i * |x i| := by
          refine Finset.sum_congr rfl (fun i _ => ?_)
          rw [abs_mul, abs_of_nonneg (hW i)]
    _ ≤ ∑ i, W i * B := by
          refine Finset.sum_le_sum (fun i _ => ?_)
          exact mul_le_mul_of_nonneg_left (hbound i) (hW i)
    _ = (∑ i, W i) * B := by rw [Finset.sum_mul]
    _ = B := by rw [hsum, one_mul]

/-- **Non-negativity of the bound follows** (when the index set is nonempty): with
`|x i₀| ≤ B` and `0 ≤ |x i₀|`, `B` is non-negative.  A convenience corollary used to keep
`B = E₀·max|χ|` on the correct (positive) side of the target comparisons below. -/
theorem bound_nonneg {ι : Type*} (x : ι → ℝ) (B : ℝ) (i₀ : ι)
    (hbound : ∀ i, |x i| ≤ B) : 0 ≤ B :=
  le_trans (abs_nonneg (x i₀)) (hbound i₀)

/-- **The bound is attained by a point mass.** Concentrating the weight on one block `i₀` returns
that block's value, so no normalized-measure argument excludes a target below the largest block.
This is why the header reads the `A = 4` gap as open rather than structurally excluded. -/
theorem point_mass_reweight {ι : Type*} [Fintype ι] [DecidableEq ι] (x : ι → ℝ) (i₀ : ι) :
    ∑ i, (if i = i₀ then (1 : ℝ) else 0) * x i = x i₀ := by
  simp

end QOU.MassTheory.GeometricWLambdaA4Helium
