import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-sw-tau-decomposition",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration jet_sw_tau_decomposition proves that the τ-value equals the finite sum of the periods over jet degrees n < maxOrder, from τ-additivity and the levelwise period identification carried as fields of JetSWArchDecomposition; the sum over all n ≥ 0 and the multiplicative integral over S_c are not formalised. Validation is `stub` because the jet splitting and the per-piece identification, which carry the content, are fields of the structure (the statement takes them as hypotheses)." },
  ],
  lean: {
    ref: "qou:QOU.Brings.jet_sw_tau_decomposition",
    validation: "stub",
  },
  title: "Jet decomposition of the realised multiplicative integral into Seiberg–Witten periods",
  uses: [
    "prop:mi-sw-abelianisation",
    "prop:sw-period-residue-sum",
  ],
  proofs: ["prf:jet-sw-tau-decomposition"],
});
