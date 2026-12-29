---
# qou-serz
$schema: bean/1.0.0
title: 'Research: derive the inner gamma-W box (Delta_R^V) and axial delta_RC^lambda from the B3(C) weak vertex'
status: todo
type: task
created_at: 2026-12-04T13:38:29Z
updated_at: 2026-12-29T19:28:41Z
parent: qou-2tzh
---

Lead from qou-j0m5 (owner: "Pursue leads", 2026-12-04). Related: qou-jbnv (one B3(C) radiative factor for Ft and tau_n).

What is done (PR pending): the OUTER correction is model-side. neutron_outer_rc_and_ft_ratio_probe.py computes Sirlin's g(E,E_m) with the model alpha and recoil endpoint; spectrum average (alpha/2pi) gbar = 0.015035062 (CMS 2019 eq. 17: 0.015035). Lean: QOU/StandardModel/NeutronOuterRadiativeCorrection.lean states it as OuterRadiativeDressingClass (no instance) and proves the tau_n/Ft ratio is free of |V_ud| and Delta_in (rate_ratio_eq).

What is open (this bean):
1. Inner Delta_R^V = 0.02467(27) (PDG 2024 eq. 67.4): short-distance (alpha/2pi)(3 ln(M_Z/m_p) + ...) plus the gamma-W box C_Born + hadronic part. No B3(C) object for the box exists in the corpus (grep: no weak-vertex photon-exchange factor). Importing the number is fitting (qou-jbnv).
2. Axial delta_RC^lambda in [1.4, 2.6] % (Cirigliano et al. PRL 129 121801, eqs. 12-15): the correction that separates physical lambda from QCD g_A. Same box structure with the axial current.
Literature first: Seng-Gorchtein-Patel-Ramsey-Musolf 2018 (dispersive box), Cirigliano et al. 2022/2023 EFT, Hayen 2021.
Done when: a Lean class states the box identification (no instance), and a probe evaluates the model-side box, or a scope-(a) negative is recorded.

## 2026-12-05 result (thread "Derive inner gamma-W box for neutron lifetime", PR #11766)
- Scope-(a) negative: Delta_R^V not derivable now. Model fixes alpha/2pi and the log coefficients; 6Qbar = 3Y needs quark hypercharge Y = 1/3 (open). M_Z, m_A, C_Born, A_g have no model counterpart.
- Lean NeutronInnerRadiativeBox.lean (exit 0, no sorry): Qbar = Y/2; coeffs 1 and 4 iff Y = 1/3; InnerRadiativeBoxClass (no instance); deltaRV_scale_shift.
- Probe neutron_inner_box_decomposition_probe.py: dDelta/dY = 0.0151; M_Z -> v_weak shifts Delta by 0.0046. Diagnostic: tau_n row +4.29 % -> +1.77 % with Seng's value (not wired).
- Axial delta_RC^lambda (item 2): same box with the axial current, same verdict. Still open; the conjecture remains, so this bean stays open.

## 2026-12-05 — Y = 1/3 derived as Conditional (PR #11805)

Y = 1/3, 6Q̄ = 1 and 3(1 + 2Q̄) = 4 are now derived as Conditional on class HyperchargeInputs in PR #11805 (not yet merged). Named inputs: matter is Λ^even(V ⊕ W*) [qou-qvpl], the W axiom datum, Q = T3 + Y, one neutral lepton, sign Q_e = −1. Status unchanged: conditional, not closed.

## 2026-12-13 - claimed
Claimed by the kaon-selection thread (session https://claude.ai/code/session_0151ZZJzrha2Ts1fFu2jHdmK). Plan: literature first (radiative corrections to beta decay: Sirlin, Marciano-Sirlin 2006, Seng et al. 2018), then a preregistered attempt on the inner gamma-W box.

## 2026-12-13 - literature and dependency check, released
Literature (Sirlin; Marciano-Sirlin 2006; Seng et al. 2018; Cirigliano et al. 2022) checked against the 12-05 and 12-04 audits (neutron-inner-gamma-w-box, gamma-w-box-scope). Finding: the leading log 3 ln(M_Z/m_p) needs the weak scale as a ratio to m_p; v_weak is itself reduced to one premise in docs/audits/2026-11-28-vewd-and-mk-mpi-scorecard-audit.md (bean qou-vewd), so this bean depends on that premise. The non-log pieces (C_Born, A_g, hadronic box) have no model counterpart; importing them is fitting (qou-jbnv). No new derivation was possible without a new input; no PR. Released to todo; blocked on qou-vewd premise and a hadronic-box definition.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.

## 2026-12-29 — bound on the missing axial piece (PR #21587, issue #21586)

Probe `computations/probes/beta_em_radiative_bound/` (preregistered), audit `docs/audits/2026-12-29-beta-decay-em-radiative-corrections-inventory.md`. The corpus carries only the elastic Born part of δ_RC^λ (+0.30 %). Lifting λ to the band recorded from Cirigliano et al. 2022 (1.4–2.6 %) moves both scored inner-box τ_n rows by −1.8 % to −3.7 %, more than their residuals (+1.41 % on 5/3, −0.48 % on shared-G). Replacing the model Δ_R^V by the literature values moves τ_n by only −0.05 to −0.15 %. **Next item on this bean: the pion-induced δ_RC^λ, which is the largest unlisted τ_n term.** Comparison side only; nothing wired. Bean stays open.

## 2026-12-29T19:45Z — pion-induced δ_RC^λ, piece by piece (PR #21587)

- Formula (Cirigliano et al. 2022, eqs. 7, 8, 13, 27): δ_RC^λ = (α/2π)[Z_π·(chiral log and g_A terms) + Z_π·4π m_π(c₄ − c₃ + recoil) + Ĉ_A − Ĉ_V].
- Z_π: Conditional, = (3/2) log 2 ≈ 1.040 from the corpus DGMLY proof plus the scale lock m_ρ² = 8π²F_π² (`QOU/StandardModel/PionInducedAxialZpiFromDGMLY.lean`, sorry-free). Literature uses 0.81.
- c₃, c₄ (πN fits) and Ĉ_A − Ĉ_V (unknown): External. So the term stays External.
- Probe prediction 4 (preregistered, held): band at corpus Z_π is 1.85–3.22 %; sym3 inner-box τ_n then −1.12 to −3.29 % vs PDG.
- Next honest step: a model source for c₃, c₄ (Δ(1232)-dominated; the corpus has a K₃ Δ(1232) axial conjecture) or for Ĉ_A − Ĉ_V. Bean stays open.
