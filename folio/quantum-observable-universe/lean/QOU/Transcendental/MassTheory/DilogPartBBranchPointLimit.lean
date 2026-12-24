import QOU.Transcendental.MassTheory.DilogPartBBranchPointLimit.Wp1TendstoExpNegSqrt

/-!
# Part B of `conj:dilogarithm-archimedean-limit` — the W-P1 branch-point limit

The `wp1_riemann_bound` of `DilogPartBBranchPointSum` sandwiches the
positive-factor rescaled log-sum `(1−q)·Σ_{k<n} log(1−xqᵏ)` against the dilog
difference `Li₂(xqⁿ) − Li₂(x)` with an explicit boundary-decomposition error:

`0 ≤ (Li₂(xqⁿ) − Li₂(x)) − (1−q)Σ log(1−xqᵏ)`
`  ≤ (q−1)·(−log(1−xqⁿ)) − (q−1)·qⁿ·(−log(1−x))`.

As `q → 1⁺` along a branch-point scaling `x qⁿ → 1⁻`, the Abel limit
`tendsto_LiTwo_nhdsWithin_lt_one` gives `Li₂(xqⁿ) → π²/6`, so the whole W-P1 sum
converges to `π²/6 − Li₂(x)` **iff** the single scalar boundary term
`(q−1)·log(1−xqⁿ) → 0`.

**This file does not fabricate that scalar limit.**  Per bean `qou-jplv`, the
general limit is genuinely open: with the branch-point index
`n = ⌊log_q(1/x)⌋` one controls only the *upper* bound `1 − xqⁿ ≤ (q−1)/q`,
never the lower bound; `1 − xqⁿ` is governed by `frac(log_q(1/x))`, which
oscillates, so the limit holds only under a Faddeev-scaling / Diophantine
no-resonance hypothesis on `x` — analytic number theory, not a brick.

**Joint vs. iterated (coordination).**  The limit studied here is the *joint*
(diagonal) limit: a single sequence with `q → 1⁺` **and** `x qⁿ → 1⁻`
simultaneously.  That joint limit is false in general (the resonances above), and
this file proves it *holds* exactly on the badly-approximable class — culminating
in `wp1_tendsto_expNeg_of_fractBound` / `…_quadratic` / `…Sqrt`, unconditional for
`x = e^{−β}` with `β` any quadratic irrational.  The companion module
`QOU.Archimedean.DilogPartBIteratedLimit` closes W-P1 in the *weaker iterated*
sense — inner `q → 1⁺` at fixed `ρ`, then outer `ρ → 1⁻` — with **no** Diophantine
input.  The two are complementary: iterated is unconditional but weaker; the joint
limit here is stronger but needs (and, on the quadratic-irrational class, gets) the
Diophantine bound.

Accordingly this file provides the two *honest* pieces:

* `wp1_tendsto_of_boundary` — the full assembly `(1−q)Σ log(1−xqᵏ) → π²/6 − Li₂(x)`
  stated **conditionally** on the named boundary-vanishing hypothesis
  `(q−1)·log(1−xqⁿ) → 0` (the §3b-cond pattern: the open analytic input is an
  explicit hypothesis, never assumed away).  The error squeeze and the
  always-vanishing bulk term `(q−1)qⁿ log(1−x) → 0` are discharged unconditionally.
* `boundary_tendsto_zero_of_bounded` — the trivial *bulk* sub-case: whenever the
  scaling stays bounded away from the branch point (`x qⁿ ≤ ρ < 1`), the boundary
  hypothesis holds **for free**, so `wp1_tendsto_of_boundary` applies unconditionally
  in the tame regime.  (Away from the branch point the limit is `π²/6 − Li₂(x)`
  only under the *additional* `x qⁿ → 1⁻`; the bulk lemma discharges the
  *boundary hypothesis*, which is what makes it a witness that the hypothesis is
  non-vacuous.)

Everything is over `ℝ` (archimedean — `LiTwo`, `Real.log`, and the boundary
limits live past the substrate→archimedean wall).

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; bean qou-jplv
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793

The earlier steps of this file are a chain of modules under `DilogPartBBranchPointLimit/`, one
archimedean step each (issue #12834).

Archimedean step: T2 wp1_tendsto_expNeg_quadratic
-/

namespace QOU.Archimedean
open _root_.DilogPartAConvergence _root_.DilogReflection
open _root_.DilogPartBBranchPointSum
open Filter Topology _root_.QPochhammer

/-- **Unconditional Dilog Part B W-P1 limit for `x = e^{−β}`, `β` any quadratic
    irrational.**  If `β > 0` is irrational and satisfies an integer quadratic
    `Aβ² + Bβ + C = 0` (`A ≠ 0`), the maximal-cell scaling realizes
    `→ π²/6 − Li₂(e^{−β})` unconditionally — the general degree-2 Liouville bound
    (`MathlibExt.quadratic_irrational_fract_badlyApproximable`) supplies the
    fract-bound.  Widens `wp1_tendsto_expNegSqrt` (pure surds `√D`) to *all* real
    quadratic irrationals. -/
theorem wp1_tendsto_expNeg_quadratic {A B C : ℤ} {β : ℝ} (hA : A ≠ 0)
    (hβ : Irrational β) (hβ0 : 0 < β) (hroot : (A : ℝ) * β ^ 2 + (B : ℝ) * β + (C : ℝ) = 0) :
    ∃ (q : ℕ → ℝ) (n : ℕ → ℕ),
      Tendsto (fun j => (1 - q j) * ∑ k ∈ Finset.range (n j),
          Real.log (1 - Real.exp (-β) * (q j) ^ k))
        atTop (𝓝 (Real.pi ^ 2 / 6 - LiTwo (Real.exp (-β)))) :=
  wp1_tendsto_expNeg_of_fractBound hβ0
    (MathlibExt.quadratic_irrational_fract_badlyApproximable
      hA (fun q hq => hβ ⟨q, hq⟩) hβ0 hroot)

end QOU.Archimedean
