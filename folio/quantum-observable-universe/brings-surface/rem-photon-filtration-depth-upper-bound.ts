import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-filtration-depth-upper-bound",
  title: "The upper bound $L(n) \\le \\lfloor n^2/4 \\rfloor$ on the photon stopping depth",
  interprets: "prop:photon-filtration-depth-bounds",
  uses: ["prop:photon-filtration-depth-bounds", "def:photon"],
  cites: ["kassel2008"],
  tags: ["photon", "hecke-algebra", "filtration", "open-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Moved here from `prop:photon-filtration-depth-bounds` by the result-completeness drain (owner standing rule 2026-12-11, rule 4: keep the proved lower bound, move the unproved upper bound). Lean has only the counting identity `sum_ceil_half` and the case $n = 3$." },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): counting identity = sum_ceil_half; L(3) = 2 = QOU.PhotonStoppingDepthThree" },
  ],
});
