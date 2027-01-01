import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phi-q-aj-machinery-identification-details",
  title:
    "Quantum A-polynomial saddle regimes and the $\\Phi_q$--$\\mathrm{Li}_2^q$ correspondence",
  interprets: "conj:phi-q-aj-machinery-identification",
  uses: [
    "conj:phi-q-aj-machinery-identification",
  ],
  cites: ["garoufalidis-wheeler-modular"],
  tags: [
    "aj-conjecture",
    "faddeev-dilogarithm",
    "rogers-dilogarithm",
    "quantum-a-polynomial",
    "stochastic-mechanics",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean structure\n\n[`phi-q-aj-machinery-identification.lean`](phi-q-aj-machinery-identification.lean) encodes this as a conditional proposition. The backbone is proved unconditionally: the $q$-Weyl relation, closure of the solution space under linear combinations, and disjointness of the saddle regimes. The conjectural class inputs carry the AJ conjecture's content and the Faddeev/Rogers identifications.\n\nThe classes encode literature statements." },
  ],
});
