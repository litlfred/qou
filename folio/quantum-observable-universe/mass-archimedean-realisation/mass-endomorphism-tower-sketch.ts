import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-endomorphism-tower-sketch",
  title: "Derivation sketch for the conjectured mass endomorphism tower",
  interprets: "ident:mass-endomorphism-tower",
  uses: ["ident:mass-endomorphism-tower"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the sketch gave as a reason for leaving out generator subsets of size ≥ 3 that they \"are not independent at level n\". They are: reduced words are part of the standard basis of H_n(q). It also said that the two orders of an adjacent pair have \"combined weight z^2, not 2z^2\"; each has trace z^2, and counting them once is a choice. Both are now stated as choices of the model. The reference to def:quantum-bloch-group went with the old paragraph." },
    { kind: "status", date: "2026-11-30", body: "Was prf:mass-endomorphism-tower. The block it proved is now a conjecture (owner, 2026-11-30), so under the propagation rule (qou-lean-rules §3b) this is a derivation sketch, not a proof. It already rested on conj:topological-mass, and it introduces $\\mathrm{Li}_2^q$ through a chosen flow integral; see rem:mtower-derivation-gap." },
    {
      kind: "refined-framing",
      body: "Earlier versions of this proof identified the integral with the compact quantum dilogarithm Φ_q; the symmetric Li_2^q identification replaced it.",
    },
  ],
});
