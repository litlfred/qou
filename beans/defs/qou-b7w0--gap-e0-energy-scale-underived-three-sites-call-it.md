---
# qou-b7w0
title: 'GAP: E0 energy scale underived, three sites call it derived'
status: in-progress
type: task
priority: high
created_at: 2026-12-04T07:53:54Z
updated_at: 2026-12-04T16:30:00Z
---

E0 = m_e/(q(q-1)) and tower 1/(1-hbar_q^2) posited (owner 2026-11-22: candidate scale). Called derived in rem:energy-scale-planck, qbeta_e0_is_derived_probe.py, dashboard role (role fixed 3e607223c). Content blocks need owner consent. Related qou-y3bm. Report E.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (PR #11213, 37c64c239): Negative scope (b). E0 = m_e/e_E needs electron weight q(q-1) (tower: q(q-1)(1-ℏ²)), which vanishes at q=1; no corpus electron weight does (framed trace nonzero at q=1; tau_e log unit -> m_e/ln2; mass chart ℏ² differs at every q>1). CAL-2/3 are ratios. Lean QOU/Transcendental/Observations/E0ScaleChart.lean. OPEN: a pipeline with electron weight q(q-1), or show Q_β not read through electron; C3 DecayEnergyScale carries conclusion as field; owner call on one per-nat unit; tower series qou-y3bm. Proposed (needs consent) edits to energy-scale-planck.md. Audit docs/audits/2026-12-04-gg-gap-e0.md.

2026-12-04 (issue #11264, branch claude/project-thread-6xx2xe, f50346a10): preregistered T1-T3 (825802253), all predictions held. T1 q-Planck reading not dimensionally consistent: m_e c^2 hbar = M^2L^4T^-3; only energy linear in m_e from (c,hbar,G) is m_e c_q^2 = 42.25 MeV; corpus has two Planck times (q/(q-1)=10.09 vs sqrt(q)(q-1)=0.116). T2 Reading: E0/m_e = sum_{k>=2} q^-k, unique convergent single-channel resolvent (q^-1 eigenvalue of sigma^-1 over rewritable powers). T3 no other first-order weight within 1 % (hbar +23.2 %, q-1 +11.0 %). Lit: CCM 2007 takes scale from data; Buckingham 1914. Conclusion: E0 needs exactly one choice U-1 (e_E = q(q-1)), Reading. Proposed owner ruling + demotions in docs/audits/2026-12-04-e0-scale-derivation.md. Stays open until owner rules / a principle forces e_E.

2026-12-04T13:25Z: T4 (PR #11275). The pole of E0 cancels the order-1 zero of the weak amplitude ε at q=1. So Q_β/m_e → −3/4: the pole belongs to the decay, not the electron. The pole order is forced; g=q is still a choice. With the free-electron unit, Q_β → 0 (−92.7 % at q0). Next: the U-1 content PR.

2026-12-04T13:35Z: Owner chose "Leave open, record both". U-1 content PR #11276 is open (no numbers change). T5, post-hoc, in #11275: closing the electron takes 1 Hecke rewrite + 2 Markov peels. Its rewrite channel h z² has an order-1 zero. The unit m_e/(h z²) has g = q⁵(q+1)/(q²+1)², not q. It gives Q_β 0.5012 MeV (−35.9 %). It is a Reading and unscored; it needs preregistration before any adoption.

2026-12-04T15:50Z (PR #11275, thread "Explore where electron mass comes from"; prereg 870c1bbd1): T7-T9 all held. T7: Markov traces respect θ (σ↦−σ, q↦−q); weights h z² and τ_e are odd, E0's q(q−1) is neither. Q_β/m_e at q→±1: E0 −3/4/0, closure unit ∓3/2. T8: the one rewrite in the electron closure acts on the two inter-loop crossings; its h-channel MERGES the two loops (2→1), not a self-reconnection; third crossing is the only kink. T9 (Lean QOU/Observations/E0ParityNoGo.lean): θ-homogeneous w=(q−1)g forces g(−1)=0, so U-1's g=q has no Hecke reason; q(q−1) = even sector + q⁻¹·odd sector of the resolvent. Closure unit not scored: Λ_cl/E0 = (q²+1)²/(q⁴(q+1)) uniform, r(q0)=1.5555. OPEN: owner call on adopting a θ-respecting unit.

2026-12-04T16:05Z (PR #11275, prereg 61c40a247): owner chose "Keep U-1, derive the braid first". T12: def:mass-identity reads mass on braid classes, so the unit comes from the class (strand count drops out). Class mass m_e=[4]/q^3 = rewrite part (q^4-1)/q^4 + free part (q^2+1)^2/q^6; rewrite share f=q^2(q^2-1)/(q^4+1) (even, class invariant) = q(q-1)u, u=q(q+1)/(q^4+1), u(1)=1. E0 = m_e/f with u->1. Lean QOU/Observations/E0BraidClassUnit.lean. OPEN: owner card on adopting Lambda_f=m_e/f (1/u=1.0751 at q0).

2026-12-04T16:30Z: owner tapped "Adopt m_e/f as U-1" (15:44Z). PR #11327: canonical scale = m_e/f/(1-hbar^2) (qbeta_e0.canonical, derived_masses.e_0_full_mev, binding_log_free_energy, mtower_colour_fidelity, Rust e0_class_unit_mev_at); E0 kept as backup; witnesses master-atlas/100x/q-beta-predicted regenerated; Q_beta base 0.3254 -> 0.3499 MeV. U-1 wording updated in #11276 (631c7805c). Probe witnesses through canonical (~130) stale until post-merge QA.
