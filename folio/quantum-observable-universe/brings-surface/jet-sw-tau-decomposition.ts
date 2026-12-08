import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-sw-tau-decomposition",
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "lean.ref is jet_sw_tau_linear_residue_expansion: over a C-linear tau on a module of jet pieces, it derives tau-additivity from linearity (map_sum) and both the graded period sum and the interchange 2 pi i sum_p sum_n Res. Hypothesis 1 is the structure field mi_eq_jet_sum; hypothesis 2 enters already composed with the residue form of prop:sw-period-residue-sum (field tau_piece_eq_residue). The infinite tower is not formalised." },
  ],
  lean: {
    ref: "qou:QOU.Brings.jet_sw_tau_linear_residue_expansion",
    validation: "not_checked",
  },
  title: "Jet decomposition of the realised multiplicative integral into Seiberg–Witten periods",
  uses: [
    "prop:mi-sw-abelianisation",
    "prop:sw-period-residue-sum",
  ],
  proofs: ["prf:jet-sw-tau-decomposition"],
});
