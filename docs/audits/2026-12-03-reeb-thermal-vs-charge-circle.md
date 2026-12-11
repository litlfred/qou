# Reeb as the EM circle vs Reeb as the time step: audit and how to settle it (2026-12-03)

Physical words below ("EM", "charge", "time") are labelled readings, not claims. No empirical input.

## 1. The one fact that settles most of it

On main, `QOU/Core/ReebWeightGrading.lean` (owner choice 2026-12-03, "Hybrid: B built on the grading")
builds the Reeb structure from the maximal-torus grading A = ⊕ Aₙ:

- one **weight derivation** ξ (multiply weight n by n), and
- for each unit u, one **Reeb step** φ_u (multiply weight n by uⁿ).

Its docstring says: *"The choice of u is the one input the grading does not supply."*
So the two readings are **not two generators**. They are two choices of the same u:

| reading | u | what φ_u does to weight n | charge label |
|---|---|---|---|
| EM circle | u of finite order (a root of unity; archimedean: \|u\| = 1) | phase uⁿ, periodic | n |
| time step | u = q > 1 (role 4 of `rem:reeb-u1-five-roles`, Z ↦ e^{-t}Z) | dilation qⁿ, never returns | n |

Both share ξ, so "charge = momentum along Reeb" holds in **both** readings: the charge is the weight n.
They differ only in whether the step rotates or dilates. `rem:reeb-u1-five-roles` already links them:
"the continuous Wick rotation is the analytic continuation of the Reeb-flow parameter", i.e. u = e^{-t}
versus u = e^{iθ}.

Consequence for "are EM and the Reeb step orthogonal?": in this rank-1 setting there is only one
generator ξ, so there is nothing for it to be orthogonal to. The Kaluza–Klein picture (time and EM as two
directions with a cross term) needs a **second, independent grading** (a rank ≥ 2 torus). The only place
the corpus has several weights at once is `def:q-reeb-flow-on-color-coords` (per-colour rate multipliers
k^(r), k^(g), k^(b)); whether a charge grading independent of the Reeb direction lives there is unexamined.

## 2. New Lean (this thread, `QOU/Core/ReebStepReadings.lean`)

- `step_comm`: φ_u and φ_v commute, so both readings can sit on one algebra.
- `zpow_eq_one_of_step_periodic`: if φ_u returns a nonzero weight-n element to itself after Ω steps,
  then (u^Ω)ⁿ = 1. Periodicity on a charged element forces finite order.
- `step_not_periodic_of_one_lt`: over an ordered field, 1 < u, n ≠ 0, Ω ≠ 0 ⇒ φ_u^Ω moves every
  nonzero weight-n element. The dilation step is never periodic on a charged sector.

Verification status: see the PR.

## 3. A contradiction this exposes

`def:categorical-reeb-derivation` (`categorical-reeb-derivation.md`, current text) defines the Reeb step
φ_q as **periodic**, φ_q^{Ω_q} = id. By the theorems above, on any algebra with a nonzero charged element:

- if the step is the time step (u = q > 1), it cannot be periodic, so it does not satisfy the definition;
- so the definition, as written, commits the step to the **EM-circle reading**, with u of finite order.

Yet the same definition writes the step with subscript q, and the surreal blocks give the period as
Ω_q ≍ ε⁻¹ = 1/(q − 1) (`surreal-rate-calculus-setup.md`), a step count, which is a time-step reading.
A consistent combined reading exists: u = e^{2πi/Ω_q}, a rotation by about 2π(q − 1) per step, so
"time" counts steps and "charge" is the winding n. That is a proposal, not something the corpus states.

Smaller drift: `notation-collisions.md` line 25 still says Ω_q is smallest with ξ_q^{Ω_q} = id (the old,
zero-algebra form, PR #10996); the definition now says φ_q^{Ω_q} = id. `categorical-reeb-derivation-remark.md`
line 1 has the same old form.

Also: the Reeb bundle connection (`def:reeb-bundle`) has holonomy e^{2πi/[2]_q}. That u has modulus 1, but it
is of finite order only if [2]_q = q + q⁻¹ is rational, so as a step it is not periodic in the integer sense either.

## 4. Audit: which blocks use which reading

Candidate lists (regex, from the literature report `/mnt/project-files/pion-em-reeb-lit/report.md` §7):
15 blocks read Reeb as the EM / U(1) circle (core: `mass-theory/reeb-bundle`, `reeb-bundle-remark`,
`reeb-exceptional-divisor`, `vertex-operator`, `quantum-observable-universes/reeb-u1-five-roles`,
`appendix-surreals/os-reflection-positivity-from-reeb`, `observations/breit-wheeler-observation`);
40 read it as the time step (core: the `information-theory/` chapter — `reeb-coefficient-is-hbar-q`,
`reeb-operations-per-planck`, `discrete-planck-step`, `planck-time-interpretation`, time-arrow blocks).

Lean objects:
| Lean | reading |
|---|---|
| `CategoricalReeb` (`categorical-reeb.lean`, three copies: also `-unique`, `-exists`, `substrate-parameter-exists`) | generator ξ only; reading-neutral |
| `CategoricalReebDerivation` (periodic step) | EM circle (forced by periodicity) |
| `QOU.Core.ReebWeightGrading` | neutral: u left open |
| `QOU.Core.ReebFlowPeriodicity` | proves the periodic *derivation* is the zero algebra |
| `ReebBundle` (archimedean) | EM circle (U(1) holonomy) |

## 5. Downstream: what depends on each reading, and do they give the same numbers?

**Production (the mass-binding dashboard, `computations/mass_binding_dashboard.py`) is reading-blind.**
- Every binding row uses E₀ = m_e / (q(q−1)) / (1 − ℏ_q²) with ℏ_q = 1 − q⁻¹. ℏ_q is the Reeb share of the
  Dirac operator (`prop:reeb-coefficient-is-hbar-q`): a coefficient, not a step. Its value does not depend on
  which reading is chosen. This is the time-step reading's main carrier, and it is only a label on a number.
- The Coulomb column E_C (`computations/coulomb_energy.py`) uses α_EM derived from q (Bring zero-mode
  q[9]_q[10]_q form) and radius λ̄_π·A^{1/3}. No Reeb anywhere in it.
- So the two readings give **identical** scored numbers today. Neither reading is tested by the compute.

**Probes (not scored) are where the readings diverge:**
- EM-circle reading: q-Reeb **phase** routes, θ_λ = arccos(χ_λ/dim_λ) on unit-modulus blocks
  (`binding_rotation_phase_lead.py`, `charge_slambda_reeb_phase_crack.py`, `binding_reeb_ratio_rho_free.py`).
  These need a scale ρ (MeV per radian) that is chosen, not derived (ρ ≈ 18.5 closes ³H/³He to ~2%).
- Time-step reading: heat kernel at the canonical Reeb time s* = ℏ_q (`binding_heat_kernel_canonical_time_probe.py`),
  which needs a step count N (a choice, reported tiered).

**Scaling (math):** under the time-step reading, a weight-n sector scales by qⁿ per step: any energy driven by
the Reeb step itself would grow exponentially in the charge. Under the EM-circle reading, |uⁿ| = 1: the step
cannot change magnitudes, so any Z-dependence (such as a Z(Z−1) pair count) must come from bonds between
nucleons, not from the Reeb step. Neither reading makes the Reeb step itself the source of Coulomb scaling.

## 6. Ways to settle it (math only)

A. **Fix u by definition, two labelled definitions.** Keep the grading (on main) and add two named
   specialisations: `emStep := step ζ` with ζ of finite order Ω, and `timeStep := step q`. The theorems above
   already show they are distinct on charged sectors and commute. Cheap; changes no numbers.
B. **Repair `def:categorical-reeb-derivation`**: either drop the subscript q and say u has finite order (EM
   circle), or drop periodicity and let u = q (time step, with Ω_q then a step count, not a period). This is a
   content change and needs the owner.
C. **Test for a second grading.** If the colour torus gives an independent ℤ-grading, compute the cross term
   between it and the Reeb weight (the Kaluza–Klein question). Only then is "orthogonal or not" well posed.
D. **Combined reading u = e^{2πi/Ω_q}.** One step, rotation; time = step count; charge = winding.
   Needs Ω_q to be an integer at finite q, which the corpus does not establish (t_P(q₀) ≈ 10.09).

Recommendation (judgement): A now (it is what the Lean already supports, and it labels both readings without
changing blocks, matching the interim ruling), then B as the owner's call. C is the only route that could make
the Kaluza–Klein "Coulomb as cross term" reading mean anything, and it is open.

## 7. The split (owner request 2026-12-03: two definitions, Wick time aligned to physics)

Done as option A, in one PR:
- `def:reeb-thermal-circle` (slug `reeb-thermal-circle`): thermal step σ_q = φ_{q⁻²}. On O_q(SU(2)) this is
  the modular automorphism of the Haar state already in `def:quantum-gauge-group` (point χ_{q⁻¹} of the
  torus, h(xy) = h(y σ_q(x))), i.e. the KMS condition at unit inverse temperature. Wick time and OS
  reflection live here. Lean: `thermalStep`, `thermalStep_of_mem`, `thermalStep_not_periodic`.
- `def:reeb-charge-circle` (slug `reeb-charge-circle`): charge step χ_ζ = φ_ζ, ζ of finite order; charge = weight.
  EM identification and circle length are labelled readings, not derived. Lean: `chargeStep`, `chargeStep_periodic`.
- `rem:reeb-u1-five-roles`: closing paragraph reworded. Wick rotation closes the thermal circle; OS reflection is
  the Z₂ on it; knot operators are Wilson loops of the charge circle (labelled reading).
- `thermalStep_chargeStep_comm`: the two commute.

What stays valid in `reeb-u1-five-roles`: roles 1, 2, 5 are statements about T_q and are untouched; role 3
(Wick) now points to the thermal circle; role 4 (Reeb flow e^{-t}) is the real-time-to-imaginary-time pair of
role 3. The time step ħ_q (`prop:reeb-coefficient-is-hbar-q`, `def:categorical-q-reeb-flow`) is unchanged.

Caveat to keep in view: with one grading, the modular operator (q^{-2n}) and the charge (n) are both functions
of the single weight ξ, so "thermal energy ∝ charge" on this algebra. Truly independent temperature and charge
need a second grading (open; colour torus is the only candidate seen).

Downstream (after the owner reads the definitions): pointer edits only. About 40 time-reading blocks point to
the time step (no change of number); about 15 EM-reading blocks point to `def:reeb-charge-circle`; the two
OS-positivity blocks in `appendix-surreals/` point to `def:reeb-thermal-circle`. Also fix the stale
ξ_q^{Ω_q} = id in `notation-collisions.md` and `categorical-reeb-derivation-remark.md`. No scored number moves.
