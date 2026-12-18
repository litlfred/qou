---
# qou-jm0v
$schema: bean/1.0.0
title: 'Probe: flavour C1 as two-species exclusion current (Markov lens R3)'
status: completed
type: task
priority: normal
created_at: 2026-12-04T08:55:31Z
updated_at: 2026-12-15T11:55:30Z
parent: qou-10v9
---

Survey /mnt/project-files/markov-integrability-lens/survey.md §R3. Gap qou-1j51: C1 needs [E,F] together with K^{⊗3} twist. Two-species exclusion with Markov-forced weights diag(1,q^2,q^4) carries both. Test: exact 3-site stationary u-minus-d current functional on V^3 vs eps_flavour(V^3) = -h tr V^3/[2]^3. Check Borodin-Bufetov color-position symmetry (arXiv:1905.04692) first; it may force zero. Tier: Conditional.

2026-12-04 result (PR #11253): identity, Lean-proved: eps_n − eps_p = 2T3-weighted Bernoulli(rho_D) return amplitude (rho_D(1−rho_D)² = q⁻¹/[2]³, rho_D²(1−rho_D) = q/[2]³). The K-twist is the exclusion stationary law; C1 not closed ([E,F] still unexplained). Susceptibility and 2T3 flux are not multiples of eps: scope (a) negatives.

2026-12-04 round 2 (PR #11253, probe D): full U_q functional Tr(K^3 Δ[E,F] M)/[2]^3 = −ε + (q³−q⁻³)[3]χ_(3)/[2]³ (Lean fullEF_eq_neg_eps_add_extreme). On nucleon weights [E,F] = isospin sign ±1, no q-dependence. Open C1 sentence sharpens to: why restrict to |T3| = 1/2.

2026-12-04 round 3: p-p crossing transfer matrix Doob-transforms to a chain with stationary Bernoulli(ρ_D); n-n and mixed cannot (negative diagonal invariant under diagonal similarity; Lean tnn_diag_neg). Flavour as a positivity obstruction: Reading.



## 2026-12-15 — reconciled (completed) in the milestone-backlog drain round 2 (qou-sfms, batch compute-binding)
The probe ran and is recorded: PR #11253 (merged, d267a75a73) proved the Bernoulli-twist identity eps_n − eps_p = 2T3-weighted Bernoulli(ρ_D) return amplitude and fullEF_eq_neg_eps_add_extreme in Lean; susceptibility and flux are not multiples of eps (scope a); remark merged 2026-12-05 (the stationary measure is the normalised pivotal trace). The open C1 sentence (why |T3| = 1/2) belongs to qou-1j51.
Thread: Reconcile the compute and accuracy backlog (session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua).
