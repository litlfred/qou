---
# qou-olxi
$schema: bean/1.0.0
title: 'EFT from the axioms: is the surreal blow-up/standard-part calculus a Weinberg-Wilson effective-field-theory filter, and which EFT characteristics follow from the QOU axioms'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-15T20:47:52Z
updated_at: 2026-12-15T12:44:58Z
parent: qou-6qbv
targets:
    - 'def:surreal-blowup-calculus'
    - 'rem:mobius-surreal-renormalization'
    - 'prop:surreal-rate-calculus'
    - 'conj:archimedean-stpart'
    - 'prop:descended-level-zero'
    - 'def:quantum-planck-constant'
    - 'rem:body-number-expansion-classical-floor'
    - 'prop:subset-cumulant-recursion'
---

QUEUED on owner request 2026-09-15 (exploratory; do not pivot). Owner question: is the surreal-number approximation work (def:surreal-blowup-calculus, rem:mobius-surreal-renormalization, prop:surreal-rate-calculus, conj:archimedean-stpart) a subsumption of Weinberg's EFT framework acting as a mathematical filter; is anything in that framework useful here; can EFT characteristics be derived from the QOU axioms. Corpus state at creation: 'chiral EFT' has 0 content hits (docs/audits/2026-08-07-l2-closure-attack-options-non-em-terms.md A7, bean qou-3wxk = power counting as a magnitude budget only); the surreal appendix already carries Hadamard finite part = st(difference of infinite surreals) and cutoff-as-omega, i.e. the counterterm half of renormalisation, with no power-counting, no matching, no RG flow and no decoupling statement. Candidate derivable EFT features from the axioms (to be checked, not asserted): (1) the expansion parameter is fixed, u = b*hbar_q^2 ~ 0.0085 / epsilon = q-1 (no free cutoff); (2) the Hecke tower H_n(q) is the operator basis and the Frobenius pairing tr_M = sum y_lambda chi_lambda is the matching functional; (3) order-zero rendering = leading order (owner ruling 2026-09-03 'full tower, order zero observable'); (4) decoupling = the surreal standard-part map; (5) the anti-fit rule = no low-energy constants fitted (only CAL-1/2/3). What EFT supplies that the axioms do not: a power-counting THEOREM (which orders in u are suppressed by which tower level), Weinberg's theorem on the most general Lagrangian, and the naturalness/matching organisation. First honest step: a remark block comparing the two, not a derivation; second: check whether the c_k ladder's u^k ordering is a power counting or merely a Taylor order. No content change until the owner picks a scope.

2026-09-15 owner follow-up: 'explore more how we might use power counting... are aspects of EFT derivable from QOU framework or re-expressable as such? would it close any gaps in derivation or just a nice story?' Assessment recorded in chat the same day; summary: (i) the expansion parameter, the operator basis (Hecke tower / Wedderburn blocks) and the matching functional (Frobenius pairing) are already present in the axioms, so the EFT VOCABULARY is re-expressible; (ii) a power-counting THEOREM — which tower level n and which order in u = b*hbar_q^2 are suppressed by which power — is NOT derivable from anything now in the corpus, because the corpus has no scale separation: q_0 is fixed, u is fixed, and there is no cutoff to send anywhere; the surreal blow-up calculus supplies counterterms and a standard part, not a hierarchy of scales; (iii) the one place a power counting would close a gap rather than tell a story is the extensive 3-body term (qou-brng): chiral EFT's N2LO suppression of 3N forces is a magnitude BUDGET (A7 of the 2026-08-07 audit, bean qou-3wxk) that says how big the missing term must be, which the corpus cannot currently derive; importing the suppression factor would be an imported fit (AGENTS §NO FITTING) — so the honest use is diagnostic, not derivational. Next honest step if pursued: a remark block 'EFT vocabulary and the QOU axioms' with a two-column table (EFT notion | axiom-side object | derived / re-expressible / absent), no numbers.

2026-09-15 CORRECTION of my own earlier line 'a power-counting theorem is absent'. Measured: the corpus HAS an ordering theorem for the JET tower — observations/brane-tower-q-laplacian-decay.md: T(rho) = sum_{n>=1} hbar_q^{2n} Delta^{(n)}(rho), remainder after level 1 bounded by hbar_q^4 ||rho|| q^-2/(1-q^-2) (geometric, ratio q^-2), and prop:descended-level-zero (base holonomy enters only at level 0). It also has the per-observable hbar_q-EXPANSION of the Hecke trace difference at fixed A (qou-zrx2 classical floor c0 derived in ClassicalTraceFloor.lean; qou-pdg9 c1 derived, LeadingOrderTraceCoefficient.lean; qou-qqm4 c2 derived by the diagonal-insertion expansion, TensorPictureGenerator.lean — order eps^k = fixed-point counts over sub-words with <= k letters deleted; both REOPENED 2026-09-06 because the atom word changed 2026-09-05; convergence at eps = 0.11 undecided, coefficient ratios 19, 4.7). What is ABSENT is the ordering ACROSS Hecke levels n = 3A (body number) — the EFT statement 'a connected m-body term is suppressed by (Q/Lambda)^{f(m)}' — and that is a different tower from the jet tower. ATTACK OPTION (formalize-first, cheap): in the diagonal-insertion expansion a term at order eps^k deletes at most k letters, and a term connecting m interfaces must delete at least one letter on each, so the connected m-interface cumulant should have eps-valuation >= m. Prove it from TensorPictureGenerator.lean's structure (a valuation bound, Lean-able), then MEASURE whether the Ursell b_3 of qou-rwhv (chain, -1.23 MeV 3H) obeys it. If it does, no 3-body term of the required +1.8 MeV size lives inside the eps-series at any admissible order, and the missing extensive term must come from the eps^0 classical floor (qou-zrx2) or from outside the expansion — a genuine prune of qou-brng's route space, not a value. q-Planck reading: the expansion parameter is hbar_q = 1 - 1/q = T_q (def:quantum-planck-constant, information-theory/quantum-temperature), so the power counting is a high-temperature / low-density expansion with Q/Lambda <-> hbar_q ~ 0.099 and the cutoff t_P = 1/hbar_q ~ 10.1; the information-theoretic structure is the cumulant (Ursell/Mayer) order, the same object the b_3 arc already uses. Recorded in chat 2026-09-15; no content change.


2026-09-15 ATTACK OPTION 1 RUN (owner: "do. as suggested"). The proposed theorem — connected m-body cumulant has ε-valuation ≥ m in ε = q − 1 — is FALSE, and the obstruction is an identity rather than a measurement: every bond factor is z_D + d_kind with z_D(1) = 1/2 and d_kind(0) = 0 for all three kinds (bond_factors_are_z_plus_d_probe), so at q = 1 every Mayer variable is −1/2 and b₃ = −φᵀ₃ = −5/8 ≠ 0 (b₄ = 79/64). ε-valuation 0. Lean: QOU/MassTheory/BondFactorClassicalFloor.lean (zD_one, bondFactor_classical, b3corpus_classical, b3_bondModel_classical; sorry-free). Probe: computations/probes/body_number_expansion_classical_floor_probe.py, 15/15, exact Fractions + two q₀ contrasts at the proton pin (jet remainder ratio q₀⁻² = 0.8117; bond factors at q₀: pp 0.6127, pn 0.5088, nn 0.4048). Content: rem:body-number-expansion-classical-floor (mass-theory, interprets prop:subset-cumulant-recursion). Scope (b) for the ordering IN ε (invariant z_D(1) = 1/2); says nothing against an ordering in another parameter. Conclusion for the EFT question: the framework's power counting is the JET-LEVEL series (ratio q⁻², already a theorem in the corpus); the body-number expansion at fixed q is an O(1)-weight lattice-gas cluster expansion, i.e. a Mayer–Ursell convergence question, not an EFT ordering. The corpus's c₀ classical floor (2^-A − 2^(1−2A)) is the same fact seen through Δ. Remaining open here: whether an ordering in some OTHER parameter exists (none proposed); the EFT remark block for the surreal/standard-part side is not written (no owner ask).

## Progress Update (Round 59 — PR #8316)
- **Status:** `in-progress` (opened `litlfred/qou#8316`, branch `claude/round59-devacuify-6qbv-b9cj`, HEAD `53b4a670e74a8018b8da97a71f572d818338e732`, C1 `76d4ce5f89f2c26a87c0da074bf6c76b37e0ea03`).
- **Target:** `folio/quantum-observable-universe/lean/QOU/MassTheory/BondFactorClassicalFloor.lean` + 80-dps witness `computations/probes/round59-devacuify-6qbv-b9cj.witness.json` (`scriptHash = 80c9bce8d43a`, `allPassed = true`, `0` `float64`).
- **Updated at:** `2026-11-17T10:55:34Z`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed: an exploratory owner question (EFT reading of the surreal calculus), not a Lean count. Batch PR #8316 closed unmerged; nothing on main answers it.

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.
