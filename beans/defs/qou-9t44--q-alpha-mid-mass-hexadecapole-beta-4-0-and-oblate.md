---
# qou-9t44
$schema: bean/1.0.0
title: 'Q_alpha mid-mass: hexadecapole beta_4 < 0 and oblate/triaxial gamma shape evolution for 180 <= A <= 209'
status: completed
type: task
priority: normal
tags:
    - accuracy-frontier
    - nuclear
    - q-alpha
    - refuted
parent: qou-10v9
created_at: 2026-12-10T15:00:00Z
updated_at: 2026-12-11T12:25:00Z
related: [qou-dn2m]
---

Opened 2026-12-10 by the accuracy-headline rewire thread (branch `claude/accuracy-headline-rewire-2026-12-10`) from the owner's 2026-12-09 discussion ("anything outstaning on accuract? Q_alpha bad still") and the 2026-12-10 instruction to analyse that discussion and pick up the work. Tracking only: no thread is working this yet. Zero-fit rule applies (NO FITTING, EXCEPT CAL-1/2/3; pre-register arms; `selected = "none"`).

**Gap.** The Nilsson deformation step minimises over axial beta_2 only (beta_4 = 0, gamma = 0). Across 74 <= Z <= 81 (W..Tl) ground states carry beta_4 ~ -0.06 to -0.10 and switch prolate -> oblate within one (dZ, dN) = (-2, -2) alpha step. Holding beta_4 = gamma = 0 underbinds the daughter by about 0.7-1.1 MeV.

**Measured (merged, #13355 arm_4, `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`).** 180 <= A <= 209 Q_alpha median 25.86 % with signed median -1.023 MeV; 150 <= A <= 179 16.27 % (signed -0.700 MeV). These 544 emitters are about half of the 1,051 and set the all-emitter median (15.59 %).

**Done when.** A zero-fit (beta_2, beta_4, gamma) minimisation on the production Lambda_FCC Nilsson table, pre-registered as an ablation arm, re-scored on all 1,051 emitters and on 2,548 binding and 1,009 Q_beta- (no regression hidden).

---

**Closed 2026-12-11: refuted** (owner card 2026-12-11, verbatim: *"Close; bean for ΔN=2 mixing (Recommended)"*).

- **C1, PR #13422** (`PREREGISTRATION_c1_qalpha_b2b4gamma_energy_min.md`; witness `computations/nuclear/c1-qalpha-b2b4gamma-energy-min.witness.json` @ b5ce344cb5f). This is a zero-fit minimisation of a derived `E_def(β₂, β₄, γ)` on a 174-point grid for the 277 emitters with 180 ≤ A ≤ 209 and their daughters. `E_def` is the Bohr–Wheeler drop from arm_4's `c2`/`c4` plus a single-j triaxial Nilsson–Strutinsky shell change on arm_4's centroids.
  - The `Q_α` 180–209 median went 32.47 → 22.73 % (primary c1a), and the 1,051 median 18.44 → 17.58 %.
  - But preregistered refutation (iii) fired: the shell correction changed by 132.7 keV between `N_max` = 12 and 13, against a 1 keV limit.
- **C1′, PR #13426** (`PREREGISTRATION_c1prime_nmax_convergence.md`; witness `c1prime-nmax-convergence.witness.json` @ 4a601c409a8). `N_max` was raised from 13 under an a-priori rule (< 1 keV, cap 24). Refutation (a) fired: the first violation went 36 → 271 → … → 449 keV per added shell and levelled off at about 0.43–0.45 MeV. Every `N` failed at (β₂, γ, β₄) = (0.35, 60°, 0.12), M = 70.
- **Mechanism.** Arm_4's centroid law has an `l²` term with `D = 11/500`. Together with a single-j deformation coupling that grows like `(N + 3/2)`, it keeps pulling the low-K orbitals of every new oscillator shell down to the Fermi level at large (oblate) deformation. The Strutinsky smoothed energy then has no plateau, and the shell correction does not converge in `N_max` (about 0.45 MeV per shell). The C1 gain rests on that undefined quantity.
- **Result files.** `computations/nuclear/RESULTS_combined_winners_arm.md` (#13425): C1 is a non-winner and the combined arm equals arm_4. #13422 and #13426 stay drafts recording the refutations.
- **Follow-up:** qou-dn2m (full deformed-oscillator diagonalisation with ΔN = 2 mixing, a convergent route).
