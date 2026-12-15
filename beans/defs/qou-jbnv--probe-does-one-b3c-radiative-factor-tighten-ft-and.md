---
# qou-jbnv
$schema: bean/1.0.0
title: 'Probe: does one B3(C) radiative factor tighten Ft and tau_n together (no imported Delta_R)'
status: todo
type: task
priority: normal
created_at: 2026-12-02T22:31:12Z
updated_at: 2026-12-15T11:57:45Z
parent: qou-wk5c
---

Item 3 of the 2026-12-02 map. Main: g_A -1.64%, |V_ud| +0.55%, tau_n(f_C) +5.85%. Checked: g_A alone gives (1+3*1.2754^2)/(1+3*1.2545^2) = 1.028 (the +2.8% is right), but |V_ud|^2 is +1.10% high, which shortens tau_n, so about 4% stays unexplained; the paste's split ignored that sign. Importing Sirlin's Delta_R ~ 2.4% is an imported empirical term and is fitting. Only a factor derived from the corpus B3(C) photon dressing qualifies. First step: find whether any Delta_R is already in the Ft and tau_n producers.

## 2026-12-03 result (thread "Derive radiative factor from B3(C)", main 67b94c613)

- No Delta_R exists in the tau_n producer (`weak_kms_passivity_couplings_and_tau_n_probe.py`); there is no Ft producer.
- Diagnostic, using the imported outer delta_R' = 1.49% for tau_n only (NOT for any proof): the inner factor X needed with model g_A and model V_ud is 4.30% (tau_n) vs 1.34% (Ft). With PDG g_A it is 1.49% vs 1.34%. So one factor fits both only if g_A is fixed; it is ~1.4%, not 2.4%, because |V_ud| +0.55% already supplies ~1.1%.
- No B3(C) weak-vertex factor is derived anywhere on main (`c2^Bloch` is the alpha_EM two-loop term). Not hunted, to avoid fitting.
- g_A, OPEN (owner chose "record as open", 2026-12-03): from 4[3]_q - 3[2]_q^2 = h^2, g_A^(0) = (5/3)[3]_q/[2]_q^2 = 5/4 + 5h^2/(12[2]_q^2) = 1.25 + 0.004504 at q0. PDG 1.2754 is 0.0254 above 5/4; the deformation supplies 0.0045 (5.6x short). A q-correction of this shape cannot close it; a new structural axial ingredient is needed, none derived in the corpus.

## 2026-12-03 review of external nine-gap discussion (thread 'Vet nine-gap closure proposals')
- Rejected: pre-tau/post-tau factor [2]^2/4 = 1+h^2/4 (gives 1.2637; the doc silently used 1+h^2/2 to get 1.2773). Rejected: (m_pi/m_p)^2 pion dressing with no derived coefficient. Rejected: Sirlin box 3alpha/(2pi) ln(m_W/m_e): arithmetic is 4.17%, not the claimed 2.09%, and m_W is not a calibration.
- Worth doing: (1) Gram-inverse dual pairing of the axial operator on TL_3(q0) (doc Approach C) as a pre-registered computation; it is a different functional from tr_M and could move g_A at O(hbar) rather than O(h^2). (2) Score the ratio tau_n/Ft on the dashboard: inner Delta_R^V and |V_ud|^2 cancel, leaving (1+3g_A^2) with outer delta_R' and f-factors only on the comparison side. Comparison-side only, never in a proof.

## 2026-12-05 result (thread "Derive inner gamma-W box for neutron lifetime", PR #11766)
- Scope-(a) negative: Delta_R^V not derivable now. Model fixes alpha/2pi and the log coefficients; 6Qbar = 3Y needs quark hypercharge Y = 1/3 (open). M_Z, m_A, C_Born, A_g have no model counterpart.
- Lean NeutronInnerRadiativeBox.lean (exit 0, no sorry): Qbar = Y/2; coeffs 1 and 4 iff Y = 1/3; InnerRadiativeBoxClass (no instance); deltaRV_scale_shift.
- Probe neutron_inner_box_decomposition_probe.py: dDelta/dY = 0.0151; M_Z -> v_weak shifts Delta by 0.0046. Diagnostic: tau_n row +4.29 % -> +1.77 % with Seng's value (not wired).
- Axial delta_RC^lambda (item 2): same box with the axial current, same verdict. Still open; the conjecture remains, so this bean stays open.

## 2026-12-05 — Y = 1/3 derived as Conditional (PR #11805)

Y = 1/3, 6Q̄ = 1 and 3(1 + 2Q̄) = 4 are now derived as Conditional on class HyperchargeInputs in PR #11805 (not yet merged). Named inputs: matter is Λ^even(V ⊕ W*) [qou-qvpl], the W axiom datum, Q = T3 + Y, one neutral lepton, sign Q_e = −1. Status unchanged: conditional, not closed.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T1-qbeta-ladder-stokes (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).
