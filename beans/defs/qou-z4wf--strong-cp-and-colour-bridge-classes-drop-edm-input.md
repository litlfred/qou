---
# qou-z4wf
title: 'Strong-CP and colour-bridge classes: drop EDM input, U_q colour bridge'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T12:29:44Z
updated_at: 2026-12-13T12:29:48Z
parent: qou-4iop
---

Ledger PR 14055 §3b found two class defects. (1) StrongCPNearestNeighborSU3Class carried the measured neutron-EDM limit (thetaNeutronEdmBound) as a class field: replaced by Jarlskog suppression |dtheta_loop| <= loopFactor*|J_CP| with loopFactor abstract; derived |J_CP|<=1 (jarlskogPlaquette12Cleared_sq_le) and theta_eff^2 <= loopFactor^2. EDM comparison stays in strong_cp_su3_audit.py. (2) ColourBridge's primitive-coproduct crossing field forces q=1 (q_eq_one_of_e01_mem). New ColourBridgeQ (QOU/StandardModel/ColourBridgeQ.lean, Module.End, no Matrix): Jimbo coproduct commutes with rCheckN at every q (proved), U_q(sl3) vector relations (proved), class is the q-free faithful Lie action containing the Chevalley vectors, gl3 calibration. Retargeting conj:sm-colour-stabilizer-action is an owner decision (card in thread). Open: the instance for su3 e (complexification), and deriving loopFactor (Ellis-Gaillard loop integral) — stays Conditional. Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a
