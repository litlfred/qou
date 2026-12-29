---
# qou-zf1b
$schema: bean/1.0.0
title: Hydrogen fine structure and Balmer line strengths
status: in-progress
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-23T11:41:43Z
parent: qou-zfe1
targets:
    - 'prop:rydberg-scale-balance'
---

Blocked. Needs (1) a QOU derivation of the Dirac/Sommerfeld level formula, observable (E(2P3/2) - E(2P1/2)) / (R_inf h c)
= alpha^2/16 at leading order; (2) dipole matrix elements of the Coulomb states, observable A(3->2)/A(4->2). The discharge
colour (Balmer decrement) depends on plasma conditions and is not a zero-fit target; Einstein-A ratios are.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.


2026-12-19: O2 Balmer A ratio PASS. Prediction 10691175744/2041015625 = 5.23816458 (exact, committed 3190287d3 before data), NIST ASD 5.23808393, rel +1.5e-5 vs 5 % bar. Uses PR 15815 dipole table. O1 fine structure still blocked; bean stays open. PR 15791 head 9558573d5.

## Narrowed blocker 2026-12-19 (bond-length thread)
O1 benchmark of the imported Dirac formula passes (PR 15868: within 0.25 % of NIST n=2..6, n^3 S_n flat to 0.16 %, constant +0.23 % NIST residual, near alpha/pi, no cause claimed). QOU derivation not started: prop:rydberg-scale-balance uses the j-blind Casimir 4C+1 = n^2, and the odd Dirac operator blocks carry no spin-orbit or Coulomb term. Smallest missing input is a named hypothesis: spin-orbit eigenvalue kappa = +-(j+1/2) on the self-square with N = n_r + sqrt(kappa^2 - alpha^2). Owner/coordinator ruled 2026-12-19 not to write the Conditional route. Bean stays open.

## 2026-12-19 17:55Z, thread E8a3oG (claimed for the j-split)
The κ half of the named hypothesis is now DERIVED in Lean, sorry-free; its axioms are `propext` only.
It is a draft, not yet in a PR: /mnt/project-files/zf1b/SpinOrbitKappa.lean.
- `spinOrbit_sq`: in any ring, if `σ_a` obey the Pauli relations, `L_a` obey `[L_a, L_b] = i L_c`, and the two commute, then `(σ·L)² = L² − σ·L`.
- `spinOrbit_K_sq`: for `K = σ·L + 1`, `(2K)² = (2J)² + 1` with `2J_a = 2L_a + σ_a`, so `κ² = (j+½)²`.
On the self-square, `L_a = A_a + B_a` satisfies the commutation relation, and End(V_j) = ⊕_{ℓ<n} V_ℓ. So on shell n, κ ∈ {±1, …, ±n}, with κ shared by ℓ = j ± ½. This is Dirac's degeneracy pattern.
Still an input (not derived): N = n_r + sqrt(κ² − α²), i.e. a relativistic Coulomb operator. That is the remaining blocker.
Math PR: waiting for the owner's approval.

## 2026-12-23 — claimed (thread "Close mass, binding and spectra gaps", https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3)
Branch claude/project-thread-g6o3hm. Target: replace the assumed Coulomb ladder by a proof from the radial equation (polynomial times exponential states, over a commutative ring), the same for the first-order Dirac-Coulomb pair, and prove the three inputs of the Lamb prefactor (1/r^2 average, contact density, dipole sum rule).


## 2026-12-23 — thread "Close derivation gaps in mass and atomic work"
Hypothesis H2 (the ladder E alpha = p N) is now proved from the radial Dirac pair, with explicit states (`DiracCoulombStates`), and the three fine-structure terms are evaluated and agree with the exact levels at order alpha^4 (`CoulombFineStructure`, `DiracCoulombExpansion`). Input left: the Coulomb potential in the Dirac operator.
Branch claude/project-thread-g6o3hm, commit 28da9cc4f6 (PR #18304, issue #18302). Note: docs/audits/hydrogen-spectral-algebra/2026-12-23-coulomb-derivation-gaps.md.
## 2026-12-29 operator κ landed as PR 21505
Owner approved on the card. QOU/Core/SpinOrbitOperatorSquare.lean: (σ·L)² = L² − σ·L; (2K)² = (2J)² + 1, sorry-free (propext only). Narrative remark NOT added: siblings since landed HydrogenFineStructureJOnly / DiracCoulombLevelReduction, so placement needs a fresh look. Remaining input unchanged: radial Dirac operator (H1/H1′).
