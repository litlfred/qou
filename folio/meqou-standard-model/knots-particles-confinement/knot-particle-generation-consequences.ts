import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:knot-particle-generation",
  label: "rem:knot-particle-generation-consequences",
  title: "Boson links, zero hyperbolic volume, and the Skein-module presentation",
  tags: [
    "knot",
    "particle",
    "torus-knot",
    "fermion-boson",
    "skein",
    "hyperbolic-volume",
  ],
  uses: [
    "def:knot-particle-generation",
    "prop:fermion-boson-knot-link",
    "rem:fermion-boson-weight",
    "prop:skein-generation",
    "rem:knot-particle-dictionary",
    "meqou-geometry-and-mass:prop:skein-bar-antisymmetry",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"and the $T(2,8)$ Higgs boson. These\". Wording only: no number, statement, label or Lean changed." },
  ],
});
