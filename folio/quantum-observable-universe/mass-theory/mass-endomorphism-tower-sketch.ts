import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-endomorphism-tower-sketch",
  title: "Derivation sketch for the conjectured mass endomorphism tower",
  interprets: "ident:mass-endomorphism-tower",
  uses: ["ident:mass-endomorphism-tower"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Was prf:mass-endomorphism-tower. The block it proved is now a conjecture (owner, 2026-11-30), so under the propagation rule (qou-lean-rules §3b) this is a derivation sketch, not a proof. It already rested on conj:topological-mass, and it introduces $\\mathrm{Li}_2^q$ through a chosen flow integral; see rem:mtower-derivation-gap." },
    {
      kind: "refined-framing",
      body: "Earlier versions of this proof identified the integral with the compact quantum dilogarithm Φ_q; the symmetric Li_2^q identification replaced it.",
    },
  ],
});
