---
# qou-8pt8
$schema: bean/1.0.0
title: 'Probe: E0 from the stationary current of the electron word (Markov lens R1)'
status: completed
type: task
priority: normal
created_at: 2026-12-04T08:55:31Z
updated_at: 2026-12-15T11:55:22Z
parent: qou-10v9
---

Survey /mnt/project-files/markov-integrability-lens/survey.md §R1. Gap qou-b7w0: E0 needs an electron weight vanishing to first order at q=1; static traces cannot. Dynamical observables (currents, drift) of the Hecke/ASEP chain vanish at q=1. Exact check (e0_current.out.txt): no natural current equals q(q-1). Next: exact stationary current of sigma0 sigma1 sigma0 on 3 sites under Bernoulli(rho_D), stochastic gauge sigma/q only (unique per ASEP audit R1). Tier: Conditional. Expected: sharper negative. No fitting of gauge.

2026-12-04 result (PR #11253): J_e = (q²−1)(3q²+1)/(q²(q²+1)²), order-1 vanishing at q=1, but J_e/(q(q−1)) = (q+1)(3q²+1)/(q³(q²+1)²) is not constant: scope (a) negative for this current in the unique stochastic gauge. Lean fluxElectron_not_multiple. Audit docs/audits/2026-12-04-markov-lens-probes.md.

2026-12-04 round 3: transfer-matrix Doob route (p-p crossing chain) gap 1−q⁻² also fails: ratio (q+1)/q³ (Lean tpp_gap_not_multiple).

2026-12-04 (markov-lens thread): re E0 thread's resolvent reading (issue #11264, e0_resolvent). The p-p Doob chain P=[[1-q^-2,q^-2],[1,0]] has subleading eigenvalue -q^-2; its natural resolvent sums give q^-2/(1+q^-2) or 1/(q^2-1), not 1/(q(q-1)). So the Doob/transfer machinery in PR 11253 has no resolvent producing E0/m_e; checked by hand, not a probe. Scope (a).



## 2026-12-15 — reconciled (completed) in the milestone-backlog drain round 2 (qou-sfms, batch compute-binding)
The probe ran and is recorded: PR #11253 (merged, d267a75a73) found J_e = (q²−1)(3q²+1)/(q²(q²+1)²) vanishes to first order but J_e/(q(q−1)) is not constant, a scope (a) negative (Lean fluxElectron_not_multiple; audit docs/audits/2026-12-04-markov-lens-probes.md). Rounds 2–3 (Doob/resolvent) also negative. The E₀ unit question itself continues on qou-b7w0.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
