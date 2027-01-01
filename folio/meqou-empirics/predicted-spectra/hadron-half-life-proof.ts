import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [half-life comparison](#rem:hadron-half-life-comparison)" },
    { kind: "note", date: "2026-11-21", body: "Two-term ruling (owner card, 2026-11-21 13:30Z; ledger docs/coordination/owner-rulings.md): the two-term Lagrangian trace covers the beta-decay half-life rate. Item 1 now carries W_2 = t_1 + c_em t_2. Lean QOU.QBeta.WeakVertexTwoTerm derives, for N = 3: t_1 = the convention-D closed form (tOne_eq_weakVertexTrace); t_2 = (q kappa_+ + q^-1 kappa_-)(2q^10 + 1)/(2[2]_q^3) for any diagonal charge insertion (tTwo_eq); t_2 = 0 when the three vertex strands carry one charge type (twoTerm_eq_of_uniform); the lepton-on-strand-0 closed form (tTwo_lepton_first). The other colourings in the table come from the probe engine computations/probes/beta_routes_two_term/two_term_engine.py in exact Q(q). Not derived and not chosen: c_em, the strand charges, and the projection (H_3 versus colour-block; audit docs/audits/2026-11-21-beta-routes-two-term-rerun.md section 4). Issue #8822, PR #8838." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): the electron in the beta-decay products is the word e^- = sigma_0 sigma_1 sigma_0 (closure: Hopf link), the positron sigma_0^-1 sigma_1^-1 sigma_0^-1. The 3 + 0 + 7 crossing split is now a braid identity, (sigma_0 sigma_1)^5 = e^- (e^- (sigma_0 sigma_1)^2) in B_3, proved in QOU.BraidKnot.WeakVertexElectronFactor. Issue #8822." },
    { kind: "status", date: "2026-09-04", body: "Item 1 corrected: it asserted $\\mathcal{W}(1) = 0$ as the mechanism for the classical vanishing of beta decay. The derived closed form gives $\\mathcal{W}(1) = 1/4$ (Lean `QOU.Braiding.WeakVertexT35.weakVertexTrace_one`); the classical vanishing is carried by the $q$-prefactor (`qPrefactor_classical` in the definition's Lean), which the sentence now says. Bean `qou-4x7c`." },
    { kind: "caveat", date: "2026-12-23", body: "The rate carries the vertex coupling once, as $|\\mathcal{W}_2|^2$ (item 1). The matrix element of item 3 is an input and carries no factor $s^2$. The tables of `ex:hadron-half-life-verification` use the single-crossing coupling $s^2$ instead of $|\\mathcal{W}|^2$ (producer `computations/markov/beta_rate_skein_power_audit.py`)." },
  ],
  label: "rem:hadron-half-life-derivation",
  renamedFrom: ["prf:hadron-half-life"],
  interprets: "meqou-standard-model:def:hadron-half-life",
  title: "Decay rate from $q$ and $\\mu_0$",
  uses: ["meqou-standard-model:def:hadron-half-life", "meqou-standard-model:def:beta-decay-skein", "meqou-standard-model:def:Q-value-transition", "meqou-standard-model:prop:trace-ratio-observable", "meqou-foundations:thm:markov-trace-generator-ordered-factorisation", "meqou-standard-model:prop:skein-generation", "meqou-standard-model:lem:pair-skein-mass-formula", "meqou-standard-model:prop:no-free-scale", "meqou-standard-model:rem:energy-scale-planck"],
});
