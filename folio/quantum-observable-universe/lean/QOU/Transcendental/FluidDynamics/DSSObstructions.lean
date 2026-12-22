import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# QOU.FluidDynamics.DSSObstructions — five structural facts about the
# discretely self-similar (DSS) blow-up scenario

Backing for the 2026-11-21 restatement of `conj:regularity-breakdown` and of the
Leray profile block (issue #8864). Each lemma isolates one step that the earlier
wording of those blocks got wrong or left implicit. None of them uses an
empirical value. The analytic theorems they are combined with (Nečas–Růžička–
Šverák, Tsai, Seregin, Chae, Chae–Wolf) are **cited in the prose, not assumed in
Lean**: no lemma here takes a literature theorem as a hypothesis class.

## The five lemmas

* **L1 `IntegerSpin.even_of_neg_one_pow_eq_one`** (in `QOU/FluidDynamics/IntegerSpin.lean`, split out per §7c because it is generic) — integer spin only. On the spin-`j`
  summand of an `SU(2)`-representation the central element `-1` acts by
  `(-1)^{2j}`. On velocity fields on `ℝ³` the `SU(2)` action factors through
  `SO(3)`, so `-1` acts as the identity. Hence `(-1)^{2j} = 1`, and over any
  commutative ring with `2 ≠ 0` this forces `2j` even: no half-integer spins.
  (The two representation-theoretic facts are standard and are the hypotheses
  of the lemma, not re-proved here.)
* **L2 `qKappa_pow_two_kappa`, `qKappa_is_root_of_unity`** — the parameter
  `q_κ = exp(iπ/κ)` is a `2κ`-th root of unity. A scaling factor `λ_κ` built
  from it therefore conflicts with the standing QOU requirement that `q` is not a
  root of unity (`def:aether-parameter`).
* **L3 `lerayEnstrophy_blowup`** — in Leray variables
  `y = (x - x₀)/√(T - t)`, `s = -log(T - t)`, the enstrophy of a backward
  self-similar field is `(T - t)^{-1/2} E(s)` with `E(s) = ‖∇_y V(·, s)‖²`.
  If `E` is periodic and positive somewhere, the enstrophy is unbounded as
  `t → T⁻`. So enstrophy blow-up is a *consequence* of a nonzero DSS profile,
  not an independent conjecture.
* **L4 `dss_L3_norm_not_tendsto_atTop`** — the `L³` norm is invariant under the
  Leray rescaling, so along a DSS solution it equals `N(s(t))` with `N`
  periodic. If `N` is continuous it is bounded, so it does not tend to `+∞` as
  `t → T⁻`. Combined with Seregin's theorem (CMP 2012: `‖v(t)‖_{L³} → ∞` at any
  blow-up time), which is cited and not formalised, this excludes every DSS
  blow-up whose profile is continuous in `s` with values in `L³` (Chae,
  arXiv:1306.0305, Thm 1.1 proves this directly).
* **L5 `sup_unbounded_without_finite_time_blowup`** — a quantity can be
  unbounded on `[0, ∞)` while bounded on every `[0, T]`. So
  `Ω(1) := sup_{t ≥ 0} (enstrophy) = +∞` does not by itself say that anything
  blows up in finite time.

## Base ring (§7c)
L1 is generic and lives in `IntegerSpin.lean`. L2 needs `ℂ` (`Complex.exp`). L3–L5 are
statements about real-valued functions of time; `ℝ` is required (logarithm,
square root, order, topology).

## References
- [leitner2026] fluid-dynamics/regularity-breakdown, leray-profile,
  leray-profile-construction
- Nečas–Růžička–Šverák, Acta Math. 176 (1996) (`necas-ruzicka-sverak1996`)
- Tsai, Arch. Ration. Mech. Anal. 143 (1998) (`tsai1998`)
- Seregin, Comm. Math. Phys. (2012), `L³` norm blow-up
- Chae, arXiv:1306.0305; Chae–Wolf, arXiv:1610.09464

Archimedean step: T3 `qKappa_pow_two_kappa`. The remaining 4 statement(s) of this file are one per module in the `DSSObstructions/` chain; import `QOU.Transcendental.FluidDynamics.DSSObstructions.SupUnboundedWithoutFiniteTimeBlowup` for all of them.

-/

namespace QOU.FluidDynamics.DSSObstructions

/-! ### L2 — `q_κ = exp(iπ/κ)` is a root of unity -/

/-- **L2.** `q_κ = exp(iπ/κ)` satisfies `q_κ^{2κ} = 1`. -/
theorem qKappa_pow_two_kappa (κ : ℕ) (hκ : κ ≠ 0) :
    Complex.exp (Real.pi * Complex.I / κ) ^ (2 * κ) = 1 := by
  rw [← Complex.exp_nat_mul]
  have hκC : (κ : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hκ
  have : ((2 * κ : ℕ) : ℂ) * (Real.pi * Complex.I / κ) = 2 * Real.pi * Complex.I := by
    push_cast
    field_simp
  rw [this, Complex.exp_two_pi_mul_I]


end QOU.FluidDynamics.DSSObstructions
