# Results: combined arm of the winners (C1, C2, C3, D1). Winners: none

Preregistration: `computations/nuclear/PREREGISTRATION_combined_winners_arm.md` (b567bb62e6f). It was committed before any component witness existed. Owner card (2026-12-11, verbatim): *"Combined arm of the winners (Recommended)"*.

## Applying the §1 rule

| Component | Primary arm witness (stamped, `allPassed = true`) | Target metric: arm_4 → primary | Extra refutation conditions | Won? |
|---|---|---|---|---|
| C1 `qou-9t44` | `c1-qalpha-b2b4gamma-energy-min.witness.json` @ b5ce344cb5f (#13422) | `Q_α` 180–209: 32.470 → 22.727 % (falls) | **truncation N_max 12 vs 13 = 132.7 keV > 1 keV: fired**; boundary 37/289: not fired | **no** (item 3) |
| C2 `qou-ik28` | `c2-qbeta-blocked-nilsson-orbital.witness.json` @ b03f659d01c (#13423) | `Q_β⁻` 1,009 odd-A: 10.008 → 10.544 % (rises) | 1,009 canonical rises 9.631 → 10.239 %: fired | **no** (items 2, 3) |
| C3 `qou-sgx8` | `c3-otsuka-tensor-monopole-heavy.witness.json` @ 4fb1d1333a0 (#13424) | `Q_α` 150–179: 21.584 → 56.484 % (rises) | binding rise +0.364 points > 0.05: fired | **no** (items 2, 3) |
| D1 `qou-8d6i` | `arm_t_t_plus_4_kink` (`PREREGISTRATION_t_t_plus_4_kink_arm.md`, #13406): **no witness**, the arm has not run | — | — | **excluded** (item 1) |

The `T(T+4)` variant inside PR #13413 (`PREREGISTRATION_wigner_kappa_w_three_arms.md`) is a different preregistration and a different arm. The rule names the #13406 arm only, so it is not substituted.

The C1 producer `c1_qalpha_b2b4gamma_energy_min_probe.py` is in the Recycle Bin (`cat/cat-harness/fsh-guts`, `fsh-guts/retired-probes/2026-12-22-c1-qalpha/`), because the exactness ratchet on main refuses its truncated oscillator basis, the same truncation that refuted the arm. Its preregistration, library and witness stay here.

## The combined arm

With no winner, `arm_combined_winners` = arm_4 plus nothing. By §2 that is **identical to production arm_4**: binding 0.5561 %, `Q_β⁻` 1,009 9.631 %, `Q_α` 1,051 18.436 %, as in `lipkin-nogami-shared-core-qbeta-qalpha.witness.json`. No producer was written and nothing was run. A witness would only restate arm_4. The `b` variants, including C1's c1b (`Q_α` 180–209 17.64 %), are diagnostics and never enter by §1.

## Card question

*Promote the combined arm to production?* It is arm_4 itself, so there is nothing to promote. The useful next step is the C1 follow-up: a new preregistration with `N_max` chosen by an a-priori convergence rule. C1 is the only component whose target band improved.

## Update 2026-12-11: C1′ and closure

- **C1′, #13426** (`PREREGISTRATION_c1prime_nmax_convergence.md`): `N_max` was raised from 13 under an a-priori rule (< 1 keV, cap 24). Refutation (a) fired. The first violation grew 36 → 271 → … → 449 keV per added shell and levelled off at about 0.45 MeV, always at (β₂, γ, β₄) = (0.35, 60°, 0.12), M = 70. C1′ does not win either. **The combined arm is still arm_4.**
- **Mechanism.** Arm_4's `l²` centroid term (`D = 11/500`), together with a single-j deformation coupling growing like `(N + 3/2)`, keeps pulling low-K orbitals of every new shell to the Fermi level. The Strutinsky shell correction therefore does not converge in `N_max`.
- **Owner card (2026-12-11, verbatim):** *"Close; bean for ΔN=2 mixing (Recommended)"*. qou-9t44 is closed as refuted. The convergent route is tracked in **qou-dn2m** (full deformed-oscillator diagonalisation with ΔN = 2 mixing), which is preregistered before any run and not started.
