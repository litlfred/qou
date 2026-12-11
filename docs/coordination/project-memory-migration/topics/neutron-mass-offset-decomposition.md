---
name: neutron-mass-offset-decomposition
description: 2026-12-06 m_n +0.166 MeV offset = scored Q_beta excess; step/EM/network tests; PR 12419
---
Thread "Take apart neutron mass discrepancy", issue 12418, PR 12419, audit docs/audits/2026-12-06-neutron-mass-offset-decomposition.md.
- All of d_n (+176.689 ppm) is Q (0.948344 vs 0.782333); m_p round trip, m_e input. Q/m_e = eps(0.07698) x per-state(2.7105) x 8.1918 x tower 1.0099 x 1/u 1.0751; needed factor 0.824947.
- -486 ppm = Markov-normalisation tower cell; +177 ppm = per-state + class-unit cell. Stale label text left unedited (ask-owner rule).
- Tests (scope a): q-step in E0 0/20 hits; gyrator/RLC 0/20; derived EM insertion closes 23-34 %, literature EM overshoots 2-4x; pin cannot absorb (q*=1.371).
- "Carl" in owner speech is dictation noise (card/colour/Coulomb); read as Coulomb.
- Open owner call: lumped Q vs separate strong+EM bookkeeping for m_n.
- Later 2026-12-06: owner chose lumped Q; unit scan and fold tests negative. One-sided vertex factor (1+o)^-2, o=tanh(ln q), is a Conditional comparison column (class OneSidedVertexNormalised k, generic ring; m_n -4.5 ppm; exponent 2 underived; selection flag 2 hits vs null 0.41). Backups 1/(1+2o), (1-o)^2. Exact: z_D=q(1+o)/2 so Markov is already handed, no double count in the scored per-state cell. Gibbs test (probes/gibbs_vertex_average): per-vertex avg/W_R = uniform/Gibbs weight of up state; two independent vertices give k=2, a fused vertex gives k=1. EM insertion file's two Field crossings admitted by owner (Strangler-admit). Not promoted; owner taps merge. Proton-12 subgroup/ideal question owned by the "proton 12" thread.
- PR 12524 merged 2026-12-06. Exponent 2 still underived: product (1+o)^-2 (-0.54 %) and composed C=1/(1+o(+)o) (+0.54 %) bracket F_req; H_q=1/((1+qo)(1+o/q)) m_n -5.24 ppm; geometric mean sqrt(1+o^2)/(1+o)^2 -2.4 ppm is post-hoc, not wired. Leading-coefficient and quadratic SU_q(2) series tests negative. Columns Conditional (classes ComposedRapidityVertex, QuantumHilbertVertex), never promoted. Probes must use set_compute_dps and read F_req from neutron_vertex_factor/result.json (strangler nonexact-compute rule).
