import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:hyperbolic-volume-not-linear",
  uses: ["lem:degree-one-braid-trivial-volume"],
  title: "The hyperbolic volume of closures is not linear on the Hecke algebra",
  lean: {
    ref: "qou:QOU.Photon.linearVol_eq_zero_of_mem_span",
  },
  provedIn: {
    cite: "thurston1978",
    locator: "§3.1 and §4.3 (the complement of the figure-eight knot is hyperbolic, a union of two regular ideal tetrahedra, so its volume is not zero)",
  },
  tracking: ["qou-hvnl"],
  cites: ["martelli2016", "thurston1978"],
  tags: ["archimedean", "hyperbolic-volume", "figure-eight-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Split from lem:degree-one-braid-trivial-volume, where it was the last clause, so that the lemma is proved in full. Lean has the linear algebra (linearVol_eq_zero_of_mem_span, no_linear_vol_of_span_top). Cited, not in Lean: the figure-eight knot complement is hyperbolic with nonzero volume, and the Hopf link is not hyperbolic." },
  ],
});
