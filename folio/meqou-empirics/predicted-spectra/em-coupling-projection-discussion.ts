import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:em-coupling-projection",
  label: "rem:em-coupling-projection-discussion",
  title: "Spectral characterisation, the Chern--Simons correction, and the open bare residual",
  uses: [
    "meqou-standard-model:prop:em-coupling-projection",
    "meqou-standard-model:thm:em-spectral-completeness",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "rem:em-coupling-chern-simons",
    "rem:alpha-em-derivation-open-problems",
    "conj:em-coupling-bring-zero-mode",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): However, the $\\kappa \\approx 1.722$ value was admitted as `sorry` in the Lean formalisation and never closed." },
  ],
});
