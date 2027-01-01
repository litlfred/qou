---
# qou-fcct
$schema: bean/1.0.0
title: 'Tension: FCC packing length vs Coulomb cell q0^2 (one radius law)'
status: todo
type: task
priority: high
tags:
    - stability
    - nuclear-radius
created_at: 2026-12-04T16:50:00Z
updated_at: 2027-01-01T23:25:00Z
parent: qou-8lxd
targets:
    - 'conj:coulomb-cell-fibre-steps'
    - 'conj:linear-spectral-measure'
---

Carl, 2026-12-04 16:44Z: "FCC vs column cell. tension.. need to track/resolve".

The corpus now uses two different lengths on lambda-bar_pi:
- Coulomb cell c = q0^2 = 1.232 (owner tap Dec 4, conj:coulomb-cell-fibre-steps, production Coulomb #11344);
- FCC packing r0 = (3/(4 pi sqrt2))^(1/3) * 3/2 = 0.829 (production binding lattice; Pauli-ladder Fermi density by owner tap Dec 4, 16:43Z, thread "Test the nuclear binding conjectures", PR #11366).

The coefficient each observable needs runs from q0^2 (A <= 7) to ~0.83 (heavy, alpha touching), PR #11341. One-formulation rule: resolve to one radius law c(A) with c(3) = q0^2 and c(inf) = c_fcc, derived, not fitted. Candidate leads: FCC core + one q0^2 skin (#11341, fails alpha); Kron/boundary capacity on the q-weighted contact graph (owner review 16:42Z; note its A^(-1/3) interpolation gives 1.108 at A = 3, not q0^2). Also related: conj:linear-spectral-measure vs two meridian steps (audit docs/audits/2026-12-04-nuclear-binding-conjecture-tests.md §3).

Rules: no fitting, preregister, no empirical values in proofs.

2026-12-05 (thread "Derive one radius law and q0 pin factor", PR #11760, issue #11759): law H, literature first (Helm 1956, Myers 1973). The two lengths are two moments of one density: α uses the half-density radius (c_fcc), Coulomb the rms-equivalent one, c_eq(A)² = c_fcc² + 5σ²/λ̄² A^{-2/3}, σ = 0.83 fm from c(3) = q0². Mirror median 4.85 % (L2 7.78 %), α unchanged. H4 failed (rms-equivalent is only O((σ/R)³) accurate; exact-energy anchor gives σ = 0.89 fm, same result). Still one choice: σ comes from the Conditional c(3) = q0². Next: derive σ from the strand profile, then c(3) ≈ q0² becomes a prediction. Fermi-gas a_kin under law H: 11.68 MeV (was 8.03 at c = 1), not re-scored. Lean OneRadiusLawMoments sorry-free. Kept open.

2026-12-05 (thread "Derive surface width sigma from strands", issue #11816, PR #11829): σ derived from the strands. Charge density = FCC core folded with the Yukawa of the production strand-pair range λ̄_π/2 (StrandPairBondRange, FRDM shape), exact Coulomb energy, no anchor: c(3) = 1.2423 vs q0² = 1.2321 (+0.83 %); mirror median 3.09 % (law H 4.85 %). k = 1 / 3 give +57.8 % / −15.2 %. All 5 preregistered predictions held. Reading only: why a q-free fold matches q0² is not explained (may be coincidence). Wiring needs a Lean conjecture class + owner decision. Kept open.

2026-12-05 10:41Z owner card ("Add a Lean class, then wire"): Lean class ChargeSurfaceIsStrandPairFold (no instance, 4 theorems, lean-direct exit 0, no sorryAx), conj:charge-surface-is-strand-pair-fold, moller1995 reference, scorecard §3.3a Conditional row `mirror_coulomb_strand_pair_fold` (PR #11829). ACCURACY.md not regenerated: main's generator is broken (binding_min_port_budget dropped by 284522f70); reported to the merge manager.

Claimed 2026-12-22 by thread "Prove Bragg spacing for crystals" (milestone drain round 4, FCC slice).

## 2026-12-22 re-measured on main (thread "Prove Bragg spacing for crystals", drain round 4)

Newer than this bean's last note: commits 44ce9423f6 and 0857e9b218 (2026-12-13), `computations/probes/fcct_range_inversion/` (PREREGISTRATION.md, witness). Solving c_eff(3; a) = q0² for the strand-pair fold range gives a* = 0.49190 λ̄_π, 1.62 % below the production 1/2. None of the five preregistered closed forms (1/2, 1/(1+q0), 1/(2q0), 1/(1+q0²), q0/(1+q0²)) is within the 0.3 % window (expected hits under the null 0.095). Mirror median at a* is 3.58 %, worse than 3.09 % at a = 1/2 (check R2 failed). So the fold's c(3) = 1.2423 vs q0² = 1.2321 (+0.83 %) stays unexplained, and the bean stays open. Main also has the c_fcc O(A) site-sum bound in Lean (c4c6ac0100, qou-ver3). Released to todo: the next step is a derivation of the fold range or of the q0² cell, which is model work for a thread that owns the radius law.

## 2026-12-22 evidence from qou-uk3z (relayed from the Bohr thread)
Preregistered out-of-sample probe, branch claude/project-thread-fw5x6e, computations/probes/uk3z_mirror_out_of_sample/: fixed law (3/5)·α·ΔZ(Z−1)·m_π/A^{1/3} on 28 mirror pairs, A = 9..75. Mean ratio 1.040 (pass), range 0.786..1.091 (pass), slope vs A^{1/3} +0.096 against bar 0.05 (FAIL). Magnitude holds; the A^{1/3} radius law is not flat — same direction as this tension. Measured values: evidence for choosing the radius law, never inputs to a proof.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-usft` to nearest legal ancestor `qou-8lxd` (`task` cannot have a `task` parent).

2027-01-01 (thread "Settle the Coulomb lattice conjectures"), branch claude/nuclear-geometry-choices-2027-01-01, no PR until the owner taps: the choice c = q^2 is cut to one rule, "a crossing and its mirror image have the same size" (prop:coulomb-cell-mirror-fork, Lean cell_fork). If a crossing cancels its inverse instead, the vertex has size 1. The value is unchanged. The tension of this bean, one radius law, is still open.

2027-01-01: merged in https://github.com/litlfred/qou/pull/22614.
