import { remark } from "../../schema/builders";

export default remark({
  label: "rem:p-shell-term-ratio-comparison",
  interprets: "meqou-standard-model:prop:p-shell-term-ratio",
  title: "Carbon and oxygen term ratios at first order in 1/Z, against NIST",
  uses: ["meqou-standard-model:prop:p-shell-term-ratio", "meqou-standard-model:prop:rydberg-scale-balance"],
  cites: ["condon-shortley1935", "fock1935", "layzer1959", "sansonetti-martin2005"],
  tags: ["atomic-spectra", "term-energies", "carbon", "oxygen", "comparison", "zero-fit", "preregistered"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: (`computations/p-shell-term-ratio.witness.json`)" },
    {
      kind: "caveat",
      date: "2026-12-11",
      body: "Not Conditional (owner card 2026-12-11). Inputs: Fock's reading of End(V_j) (already named in prop:rydberg-scale-balance), the like-charge sign of electron–electron against electron–nucleus, and Pauli antisymmetry. Second order in 1/Z is not computed.",
    },
  ],
});
