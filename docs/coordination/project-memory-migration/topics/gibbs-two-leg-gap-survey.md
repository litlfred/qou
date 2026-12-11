---
name: gibbs-two-leg-gap-survey
description: 2026-12-06 Gibbs-state/two-leg gap survey, one-handed amplitude; PR 12546, issue 12545
---
- Audit docs/audits/2026-12-06-gibbs-state-two-leg-gap-survey.md; probes computations/probes/gibbs_two_leg_gap_survey/ and one_handed_vertex_amplitude/; Lean QOU/Core/EdgeEvaluationState.lean and OneHandedVertexRate.lean (no instances, lean-direct exit 0).
- Exponent 2 = legs (End(V)=V⊗V*), base from d. z_D = Gibbs mean of Ř exactly. Edge-share jump not reached by uniform->Gibbs.
- KMS gives handed ratio q^2 per vertex. Rate factor (1+o)^-2 stacked on baseline tau_n gives +21.9 % (fail); rate factor and Q factor are the same correction via Q^5 (0.8205 <-> 0.9612). Nothing new wired.
- Later 2026-12-06: Lean markov_weight_ratio (a = q^2 b iff partial trace scalar; uniform needs q^2=1) in OneHandedVertexRate.lean. Read: Carey-Rennie-Tong Prop 10 (KMS q^-2k), de Boer-Goeree (Markov z, zbar), Kaad-Senior (modular op K^2), Neshveyev-Tuset (f_1 = K^-2rho, Gibbs = rho_V/dim_q). Not read: Connes-Takesaki, Connes 1973, Van Daele, Maes-Van Daele, Soltan. Ratchet clean (9) after probes read q from substrate. Open: lone-vs-shared edge jump, exponent 2 as leg count, N-table. Next: Connes-Takesaki read; try derive exponent via KMS pair q^4 = (q^2)^2.
- Lit (earlier): Wenzl 1988, Woronowicz 1987, Habbestad-Neshveyev 2021 held, unread. Not held: Ocneanu, Carey-Rennie-Tong 0802.0317, Kaad-Senior, Klimyk-Schmuedgen, Connes-Takesaki. library/INDEX.md title grep returns nothing (stale?). Web pass not done.
