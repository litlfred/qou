---
# qou-3l2l
$schema: bean/1.0.0
title: alpha_em chain (and the m_K/m_pi meson leg)
status: todo
type: epic
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-10-04T15:09:58Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-myts
targets:
    - 'conj:alpha-em-two-loop-bloch-schwinger'
---

Sub-epic P1.AEM of PROGRAM: L2 at 1 ppQ (mass and binding accuracy) (work-plan reorganisation 2026-10-04).

## 2026-11-16 — Owner Ruling `Q-3L2L-1 = 1` Executed (`litlfred/qou#8141`)

- **`qou-mxnu` & `qou-vbz4`:** Formalized in `folio/quantum-observable-universe/lean/QOU/AlphaEM/StdBlockHoefsmitMarkovSchur.lean` (`0` `sorry`, generic `R` per §7c, wired into `folio/quantum-observable-universe/lean/QOU.lean`) with 50-dps `mpmath` + exact rational/symbolic probe `computations/alpha_em/std_block_hoefsmit_markov_schur_probe.py` and witness `computations/alpha_em/std-block-hoefsmit-markov-schur.witness.json` (9/9 PASS; commit `593cd323f3c15de52fd2e46e8f2346c6fd815c68`, PR `https://github.com/litlfred/qou/pull/8141`).
- **`qou-jlto`, `qou-m117`, `qou-wf2v`, `qou-wrtv`, `qou-aemx`:** Verified all landed on-`main` Lean modules, 50-dps probes/witnesses, and audits (`TauS5EquivarianceReduction.lean`, `alpha_em_b2_cm_weierstrass_scale_probe.py`, `2026-07-25-alpha-em-b2-canonical-scale-ratio.md`, `PerLoopMeasureShadowAssembly.lean`, `em-coupling-chern-simons.{lean,md}`) and updated all child beans at `status: in-progress`.



## Claim reset 2026-11-22
In-progress only through an untouched batch PR / no live branch (applicability review, thread "Coordinate the L2 1-ppQ derivation plan"; plan doc /mnt/project-files/l2-1ppq-coordination/). Reset to todo under the stalled-claim policy; nothing in the work was judged. Re-claim if you pick it up.

## 2026-12-04 — α_EM chain and meson leg (thread "Derive the α_EM chain and meson leg", PR litlfred/qou#11619)

- Canonical form: settled by owner card 2026-12-04 16:53Z (Form C is the conjecture, Form B its one-loop truncation; Seifert and Witten CS arms retired to labelled backups). The uncited `AlphaEmGluonOctetConjecture` class is gone from main. For qou-aemx: recommend completion once #11619 merges.
- The m_K/m_π row uses the Form B cubic (not the Witten tower its text claimed); Form C would move it by −3.5e-5 ppb. Its +51.43 ppb is entirely the (3,4) pair and the EM addend (qou-mk34, qou-mkem).
- New Lean `QOU/EightfoldWay/ParabolicPairFamily.lean`: α tree and meson core are P_N = [N]_q[N+1]_q at N = 9 and N = 3; all-N Clebsch–Gordan count and parabolic index proved over a comm ring; each selection is one integer. Audit `docs/audits/2026-12-04-alpha-em-chain-and-meson-leg.md`.

## 2026-12-07 — staffing census (thread "Staff every remaining open gap")
Owner thread 'Derive the α_EM chain and meson leg' is no longer active. Remaining: the additive-form premise of Form B (conj:alpha-em-two-loop-bloch-schwinger) and N40 (kaon-to-pion pair relabelled a fit). Proposed to share a thread with qou-wk5c (electroweak couplings).
