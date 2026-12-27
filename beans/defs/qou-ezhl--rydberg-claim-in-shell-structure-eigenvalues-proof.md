---
# qou-ezhl
$schema: bean/1.0.0
title: Rydberg claim in shell-structure-eigenvalues-proof does not hold at q0
status: in-progress
type: bug
priority: normal
created_at: 2026-11-28T22:04:32Z
updated_at: 2026-12-23T11:41:43Z
parent: qou-qdpz
targets:
    - 'prop:rydberg-content-ladder'
    - 'prop:rydberg-qdim-ladder-not-rydberg'
---

Found in thread 'Model JWST little red dots as aeon relics' (2026-11-28). predicted-spectra/shell-structure-eigenvalues-proof.md says binding ∝ λ₊^{-n} = q^{-n} 'approximates 1/n² over n = 1..7' and 'reproduces the Rydberg formula to the precision of low-n hydrogen spectroscopy'. At the proton pin q0 = 1.10997858…, the ratios E_bind(n)/E_bind(1) = q^{-(n-1)} are 0.901, 0.812, 0.731, 0.659, 0.594, 0.535 for n = 2..7, against Rydberg 0.25, 0.111, 0.0625, 0.04, 0.0278, 0.0204 (mpmath). An exponential cannot match a power law over that range. No QA sidecar entry flags it. Content change needs owner approval (2026-09-07 ask-first rule). Blocks any 'what does hydrogen at another q look like' comparison.

Survey 2026-11-28: three routes disagree. R1 (T^n, q^{-n}) claim false; R2 (Seifert area) heuristic; R3 (2k+1) gives odd n only, so no Balmer. Report /mnt/project-files/lrd-aeon-2026-11-28/rydberg-audit.md. Awaiting owner choice of fix.

2026-11-28: R1 text corrected and R2/R3 labelled (commit 1403f346c, PR #10182). geometric_ne_rydberg proved. Research thread for a derived 1/n² ladder requested from the coordinator.

2026-11-28 (thread "Derive the hydrogen 1/n2 ladder"): research start. Branch claude/rydberg-content-ladder-2026-11-28, file QOU/Observations/RydbergContentLadder.lean (lean-verify exit 0, sorry-free). Proved: two-row Hecke content sum gives 4C+1 = (a-b+1)^2 exactly, q-independent, every n>=1 incl. even; Pauli relation E(4C+1) = -kappa => E_n = -kappa/n^2 (conditional); no-go: q-deformed so(4) via quantum dimension gives 1/[n]_q^2, ratio E_2/E_1 = 1/(q+q^-1)^2 = 1/4 only at q=1. Open: derive the Pauli/Fock relation itself; prove full-twist eigenvalue q^{2c(lambda)} on Specht modules in Lean.

2026-11-28 (cont.): owner card "Prove the full-twist step in Lean". Proved seminormalRep_murphyProd (L_0..L_n acts by q^{2 sum content} on every seminormal rep) in HeckeTemperleyLieb/MurphyProductTwist.lean, twoRow_content_sum, and murphyProd_twoRow_pauli joining it to 4C+1=n^2. Axioms: propext, Classical.choice, Quot.sound. Paper blocks prop:rydberg-content-ladder and prop:rydberg-qdim-ladder-not-rydberg added (branch d59f26b63). Not proved: Murphy product = braid word Delta^2. Open: the Pauli relation. PR awaits owner OK.

2026-11-28 (cont. 2): full twist = Murphy product proved (fullTwist_eq_murphyProd, f638e32c1). Pauli route: Pauli's constraints L.M=0, L^2+M^2+1=n^2 are identities of the self-square End(V_j) (selfSquare_LdotM_zero, selfSquare_LsqMsq); Pauli's relation follows from minimising K/s^2 - kappa/s with K = tau(4C+1) (rydberg_of_scale_balance). Remaining inputs: the degrees -2,-1 and K = tau(L^2+M^2+1). Literature (Kibler-Negadi 1991; Castro-Kullock 2015) postulates Pauli; ingestion running on branch claude/library-q-hydrogen-2026-11-28. PR #10213.

2026-11-29: PR #10213 merged by owner. Landed: full-twist exponent n^2, Pauli conditional, q-dim and Kibler-Negadi no-gos, self-square on End_k(R) + spin-1/2 instance, scale balance, Fock reading, full twist central. Still open: derive the scale-balance inputs (degrees -2/-1, K = tau(4C+1)) from the Hecke algebra.


## 2026-11-29 — gap drain partial (branch claude/gap-ezhl-rydberg-2026-11-29, 67fcd723afd)
RydbergScaleDegrees.lean (sorry-free, lean-direct exit 0): the degree inputs −2/−1 reduce to the ratio a = 2b, which is proved equivalent to Pauli's reciprocal law (reciprocal_forces_doubled_degree); for a = 2b the minimum is −κ²/(4τn²) independent of b (rydberg_doubled_degree). Still open: (1) derive the reciprocal law / ratio 2 from the Hecke algebra (Garside half-twist reading rejected as a fit); (2) why the kinetic coefficient is K = τ(4C+1). Report: /mnt/project-files/gap-drain-2026-11-29/qou-ezhl/report.md.


## 2026-11-29 round 2 (merged in #10351, d76147237bb)
halfTwist_eigen_of_fullTwist, doubled_degree_of_square, affine_casimir_eq_sq_iff, affine_casimir_vanishes_iff (RydbergScaleDegrees.lean). Ratio 2 is forced iff Coulomb term = square root of the kinetic full twist and s-degree = q-exponent (still a choice). The +1 in K = τ(4C+1) is the normalisation vanishing at the dot-action fixed point m = −1. Next: (i) is the half twist the unique non-central square root of the full twist per block (start V_(2,1))? (ii) a q-grading giving the kinetic element degree 2; (iii) does K ≥ 0 with equality off the dominant chamber force vanishing at m = −1. Report: /mnt/project-files/gap-drain-2026-11-29/qou-ezhl/report-round2.md.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Status in-progress -> todo. No update since 2026-11-30 or earlier and no live owner in the 2026-12-03 swarm status (/mnt/project-files/swarm-status/status.md, section 4). Not closed: the bean's own open items still stand. Nothing in the body was changed. Re-claim with `beans update <id> --status in-progress` when working it.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). The false Rydberg sentence is corrected on main (shell-structure-eigenvalues-proof.md now says the ladder is geometric, not Rydberg). Open items left: derive the reciprocal law / ratio 2 (#10351). Grouped under Theme G (geometry, spectra and owner calls).

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.

## 2026-12-23 — claimed (thread "Close mass, binding and spectra gaps", https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3)
Branch claude/project-thread-g6o3hm. Target: replace the assumed Coulomb ladder by a proof from the radial equation (polynomial times exponential states, over a commutative ring), the same for the first-order Dirac-Coulomb pair, and prove the three inputs of the Lamb prefactor (1/r^2 average, contact density, dipole sum rule).


## 2026-12-23 — thread "Close derivation gaps in mass and atomic work"
The levels follow from the Coulomb equation in space with no scale balance (`CoulombRadialLadder`, `CoulombLaplacian.coulomb_eigenstate`). Left open: that the potential is the aether Green function, and its size (qou-okca). Paper wording for items 1 and 2 is proposed, not applied.
Branch claude/project-thread-g6o3hm, commit 28da9cc4f6 (PR #18304, issue #18302). Note: docs/audits/hydrogen-spectral-algebra/2026-12-23-coulomb-derivation-gaps.md.
