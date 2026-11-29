import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-sw-tau-decomposition",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration jet_sw_tau_decomposition proves that the τ-value equals the finite sum of the periods over jet degrees n < maxOrder, from τ-additivity and the levelwise period identification carried as fields of JetSWArchDecomposition; the sum over all n ≥ 0 and the multiplicative integral over S_c are not formalised." },
  ],
  lean: {
    ref: "qou:QOU.Brings.jet_sw_tau_decomposition",
    validation: "validated",
  },
  title: "The Seiberg–Witten differential is the jet decomposition of the Archimedean realisation",
  uses: [
    "prop:mi-sw-abelianisation",
    "prop:sw-period-residue-sum",
  ],
  proofs: ["prf:jet-sw-tau-decomposition"],
});
