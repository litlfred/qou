---
# qou-amvo
$schema: bean/1.0.0
title: 'GAP: Form C two-loop defect needs an all-orders resummation premise (H-resum)'
status: todo
type: task
priority: normal
created_at: 2026-12-13T12:36:01Z
updated_at: 2027-01-01T20:00:00Z
parent: qou-sm8w
targets:
    - 'def:reeb-thermal-circle'
    - 'prop:kesten-fusion-gap'
    - 'conj:fibre-preserves-fpdim'
---

GAP, open. The Form C two-loop defect delta = zeta(3) - Li3(q^-2) (FormCPinned) needs an all-orders resummation premise (H-resum).

Proved (Lean, unconditional, PR #14088): QOU.Archimedean.FormCDefectGerm.no_second_order_germ_log. delta has no second-order germ at q = 1, so no finite sum of terms analytic at q = 1 (finite graph, Habiro evaluation) equals it.

Open: which infinite sum produces delta. Candidates: the thermal winding sum (H-rate), Mellin order 2 (H-mellin), the planar CS genus-0 sum (Gopakumar-Vafa hep-th/9811131 3.1). A second free choice: Form C drops the polynomial part (pi^2/6)t - t^3/12; backup B1 keeps it.
Backups (reported only): C -0.024 ppb, B1 -0.448 ppb, B2 (Zagier L3) -0.338 ppb.
Audit: docs/audits/2026-12-13-formc-two-loop-coefficient.md. Issue #14086. Related: qou-aemx, qou-l4t2.
Do not close while the conjecture is open (rule 13a).

2026-12-13: H-resum reduces to one owner choice: (b1) massless first-order Bose line E=|p| [photon reading], (a1) transverse thermal circle, or (c1)+(c2). Fugacity half is corpus (def:reeb-thermal-circle). Not derivable from corpus definitions.


2026-12-13 (owner ruling, card tap 12:48Z): the linear dispersion is DERIVED from the corpus Dirac zero modes (FormCMasslessBoseLine.lean, sorry-free). The DiracZeroModeLine class is inhabited at w = q^-1, and it is equivalent to FormCPinned. c2 stays Conditional. Open: (1) the slot identification, (2) Bose statistics, (3) the continuum plane (the lattice fails exactly, by doubling; row 34/PR 14091). No corpus statement for backscatter/frame coaction was found. PR 14088.

2026-12-13 (later): frame coaction found in the QU axioms (dirac-operator-origin-remark: connection = first-order jet of the coaction via Woronowicz Λ¹ = A⁺/I); jet order 1 makes D first order, so E = w|k|. Premises: (1) slot identification and (2) Bose statistics remain; (3) continuum plane sharpened to the choice of (A, I). New block prop:kesten-fusion-gap (Lean QOU.FluidDynamics.KestenFusionGap, sorry-free): Schur bound, sharp half-line bound, gap [2]_q − 2 = (q−1)²/q > 0, equal to −Q_n (cited, part f of discrete quantum pressure); blind review pass. Form C Lean split one archimedean step per module; all 13 strangler ratchets clean. PR 14088 merges after 14108. c₂ stays Conditional.

2026-12-13 14:35Z: Kesten norm formalised (owner "formalize all"). Located cut with rate 2/(n+1), real supremum = 2 (QOU/Transcendental/Realisation/KestenNormRealisation.lean); Schur for every vector, ring-first. Commit 3cfe5e3ccf9, PR 14088. Still cited: numerical radius = operator norm; amenability equivalence; conj:fibre-preserves-fpdim stays open (PR 14108).

2026-12-13 14:50Z (owner 'work tractable', N-table item F7): non-graph source recorded in audit Addendum 4 (commit 6c540969e42). Delta_B3's x^2 log x is the Bose-Einstein integral log term (Robinson 1951; DLMF 25.12), from the double pole of Gamma(s) zeta(s+3) at s=-2, which exists only for the infinite Bose sum. The corpus source is the massless Bose line (FormCMasslessBoseLine, conditional on DiracZeroModeLine). Status: no-finite-graph proved; source identified; Delta_B3 Conditional on premises (1) slot identification, (2) Bose statistics. Bean stays open.

2026-12-13: f90e09773fa. Slot written as a KMS trace (slot_kms_trace); the winding weight q^-2 is forced by the Markov condition and equals the modular eigenvalue of K on F (options A and B agree). delta = Li3(1) - Li3(q^-2), a spectral sum, not an eigenvalue. Option C open. Still Conditional: why a thermal Bose line at all (premise 1) and the 1/n, (2pi)^-1.

2026-12-13 71baf2a1e68: 1/n = Bose log-trace; q-exact (owner option A): q-oscillator Fock trace = q-dilog with Li2^q coefficients; delta = second modular difference of the q-trilog. Remaining premise: why a thermal Bose line. Still Conditional.

## 2027-01-01T19:30Z claimed (thread "Narrow the mass tower's unknowns")
Claimed for the Jan 1 one-rule sort of the mass and spectrum group plus loose singles (list: /mnt/project-files/conjecture-tally-2027-01-01/tally.md). Verdicts: /mnt/project-files/conjecture-tally-2027-01-01/mass-loose-verdicts.md.

## 2027-01-01T20:00Z claim released (thread "Narrow the mass tower's unknowns")
PR 22581 merged 19:56Z applied the one rule to its block (see the verdict file). This bean's own task is not finished by that, so it returns to the pool.
