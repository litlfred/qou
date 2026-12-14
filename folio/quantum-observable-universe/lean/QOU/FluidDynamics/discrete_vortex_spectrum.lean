import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.FluidDynamics.discrete_vortex_spectrum — discrete vortex mode spectrum

The `q`-Laplacian on a stable vortex filament has a discrete spectrum
`λ_k = [k]_q² · ℏ_q / L_q²`, the intensity energy levels are
`E_j = ℏ_q/(2 I_q) · [j]_q [j+1]_q`, and ladder transitions have energy
`ΔE = E_{j'} − E_j`.

LaTeX label: `conj:discrete-vortex-spectrum`

## What the load-bearing claim is

The md states four claims: (1) the discrete eigenvalue spectrum
`λ_k = [k]_q² · ℏ_q / L_q²`, (2) the intensity energy levels
`E_j = ℏ_q/(2 I_q) · [j]_q [j+1]_q`, (3) ladder transitions with the
selection rule `|j − j'| = 1` and transition energy `ΔE = E_{j'} − E_j`,
and (4) the classical limit `q → 1`: `[k]_q → k` (Kelvin-wave spectrum)
and `[j]_q[j+1]_q → j(j+1)` (rigid-rotor).

Below all four claims are bundled as fields of an abstract
`DiscreteVortexSpectrumContext` (without any decoy `vortex_spectrum_discrete`
implication wrapper), `discrete_vortex_spectrum` bundles their conjunction,
and `discrete_vortex_transition_energy`, `discrete_vortex_ladder_rule`, and
`discrete_vortex_classical_energy` are genuinely proved from the context
fields. Synchronised with the chapter sibling
`fluid-dynamics/discrete-vortex-spectrum.lean` (bean `qou-klr1`).

## References
- [leitner2026] §Fluid dynamics / Discrete vortex spectrum,
  conj:discrete-vortex-spectrum

Base ring (§7c): the quantities live in any ordered commutative ring `K`, with every
denominator cleared (each one is positive); no statement
needs `ℝ` (the real realisation is behind the cut).

## The `q`-integer is the corpus's, not a free field (2026-12-07, bean `qou-k7rb` item 7)

The context used to carry `qInt : ℕ → K` as a free field, with the classical limit
as a field `q = 1 → ∀ k, qInt k = k`.  An instance could choose any function, and
away from `q = 1` nothing tied it to `[k]_q`.  It is now the corpus's canonical
classical-extended balanced `q`-integer `QOU.QInteger.qIntBalCl q k`, which is
`(q^k − q^{−k})/(q − q^{−1})` away from `q = 1` and `k` at `q = 1`; it is defined over a
commutative ring.  `DiscreteVortexSpectrumContext.qInt` is that function, and the
classical limit is the theorem `discrete_vortex_classical_limit`, not a field.
-/

namespace QOU.FluidDynamics

/-- Spectral data of a stable vortex filament: the `q`-integer function,
    the physical scales (`ℏ_q`, filament length `L_q`, moment of inertia
    `I_q`), and the load-bearing spectral formulae the md asserts. -/
class DiscreteVortexSpectrumContext (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The substrate parameter `q : K` (`q > 1` in the spectral regime;
      the classical limit is `q = 1`). -/
  q : K
  /-- Quantum of action `ℏ_q > 0`. -/
  hbar : K
  hbar_pos : 0 < hbar
  /-- `q`-deformed filament length `L_q > 0`. -/
  Lq : K
  Lq_pos : 0 < Lq
  /-- `q`-deformed moment of inertia `I_q > 0`. -/
  Iq : K
  Iq_pos : 0 < Iq
  /-- The eigenvalues of the `q`-Laplacian on the filament. -/
  lam : ℕ → K
  /-- The intensity-level energies, indexed by the spin label `j`
      (here `n` plays the role of `j`). -/
  energy : ℕ → K
  /-- The transition energy `ΔE_{j→j'}` between intensity levels. -/
  deltaE : ℕ → ℕ → K
  /-- **(1) Eigenvalue spectrum.** `λ_k = [k]_q² · ℏ_q / L_q²`. -/
  spectrum : ∀ k, lam k * Lq ^ 2 = (QOU.QInteger.qIntBalCl q k) ^ 2 * hbar
  /-- **(2) Energy levels.** `E_j = ℏ_q/(2 I_q) · [j]_q [j+1]_q`, with the
      level energy reading `[n]_q * [n+1]_q`. -/
  energy_level : ∀ n, energy n * (2 * Iq)
    = hbar * (QOU.QInteger.qIntBalCl q n * QOU.QInteger.qIntBalCl q (n + 1))
  /-- **(3) Ladder transitions, selection rule `|j − j'| = 1`.** For levels
      one rung apart (`n+1 = m` or `m+1 = n`) the transition energy is the
      level-energy difference `E_{j'} − E_j`. -/
  ladder_transition : ∀ n m, (n + 1 = m ∨ m + 1 = n) →
    deltaE n m = energy m - energy n

/-- The `q`-integer `[k]_q` of the filament: the corpus's classical-extended
    balanced `q`-integer at the context's `q` (not a free field). -/
noncomputable abbrev DiscreteVortexSpectrumContext.qInt {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (ctx : DiscreteVortexSpectrumContext K) (k : ℕ) : K :=
  QOU.QInteger.qIntBalCl ctx.q k

/-- **(4) Classical limit**, now a theorem.  At `q = 1` the `q`-integer is the
    ordinary integer, `[k]_q = k`, recovering the Kelvin-wave / rigid-rotor
    spectrum (`[j]_q[j+1]_q = j(j+1)`).  Proved from `QInteger.qIntBalCl_one`. -/
-- Ref: [leitner2026] conj:discrete-vortex-spectrum
theorem discrete_vortex_classical_limit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (ctx : DiscreteVortexSpectrumContext K) (hq : ctx.q = 1) (k : ℕ) :
    ctx.qInt k = (k : K) := by
  simp [DiscreteVortexSpectrumContext.qInt, hq]

/-- **Discrete vortex mode spectrum** ([`conj:discrete-vortex-spectrum`]).

    **Assumed, not derived here:** the three spectral hypotheses (`spectrum`,
    `energy_level`, `ladder_transition`) are carried as
    fields of `[DiscreteVortexSpectrumContext]`; this theorem bundles their
    conjunction as the `lean.ref` target while `discrete_vortex_transition_energy`,
    `discrete_vortex_ladder_rule`, and `discrete_vortex_classical_energy`
    derive non-trivial consequences below. -/
-- Ref: [leitner2026] conj:discrete-vortex-spectrum
theorem discrete_vortex_spectrum {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : DiscreteVortexSpectrumContext K] :
    (∀ k, ctx.lam k * ctx.Lq ^ 2 = (ctx.qInt k) ^ 2 * ctx.hbar) ∧
    (∀ n, ctx.energy n * (2 * ctx.Iq) = ctx.hbar * (ctx.qInt n * ctx.qInt (n + 1))) ∧
    (∀ n m, (n + 1 = m ∨ m + 1 = n) → ctx.deltaE n m = ctx.energy m - ctx.energy n) ∧
    (ctx.q = 1 → ∀ k, ctx.qInt k = (k : K)) := by
  exact ⟨ctx.spectrum, ctx.energy_level, ctx.ladder_transition,
    discrete_vortex_classical_limit ctx⟩

/-- **Transition energy** `ΔE_{j→j'} = E_{j'} − E_j`, the energy released
    or absorbed in a ladder transition (md formula (3)), obtained by
    differencing the level energies and factoring `ℏ_q / (2 I_q)`. -/
-- Ref: [leitner2026] conj:discrete-vortex-spectrum
theorem discrete_vortex_transition_energy
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : DiscreteVortexSpectrumContext K] (n m : ℕ) :
    (ctx.energy m - ctx.energy n) * (2 * ctx.Iq)
      = ctx.hbar
          * (ctx.qInt m * ctx.qInt (m + 1) - ctx.qInt n * ctx.qInt (n + 1)) := by
  linear_combination ctx.energy_level m - ctx.energy_level n

/-- **Ladder selection rule** (md item (3)): for adjacent intensity levels
    (`|j − j'| = 1`, i.e. `n+1 = m` or `m+1 = n`) the transition energy is the
    level-energy difference, with the closed form below. -/
-- Ref: [leitner2026] conj:discrete-vortex-spectrum
theorem discrete_vortex_ladder_rule
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : DiscreteVortexSpectrumContext K] (n m : ℕ)
    (h : n + 1 = m ∨ m + 1 = n) :
    ctx.deltaE n m * (2 * ctx.Iq)
      = ctx.hbar
          * (ctx.qInt m * ctx.qInt (m + 1) - ctx.qInt n * ctx.qInt (n + 1)) := by
  rw [ctx.ladder_transition n m h, discrete_vortex_transition_energy]

/-- **Classical rigid-rotor energy limit** (md item (4)): at `q = 1`,
    combining `energy_level` with `discrete_vortex_classical_limit` yields the rigid-rotor
    casimir `E_n = ℏ_q/(2 I_q) · n(n+1)`. -/
-- Ref: [leitner2026] conj:discrete-vortex-spectrum
theorem discrete_vortex_classical_energy
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [ctx : DiscreteVortexSpectrumContext K] (hq : ctx.q = 1) (n : ℕ) :
    ctx.energy n * (2 * ctx.Iq) = ctx.hbar * ((n : K) * ((n + 1 : ℕ) : K)) := by
  rw [ctx.energy_level n, hq, QOU.QInteger.qIntBalCl_one, QOU.QInteger.qIntBalCl_one]

end QOU.FluidDynamics
