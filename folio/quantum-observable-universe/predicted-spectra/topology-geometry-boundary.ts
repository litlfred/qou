import { remark } from "../../schema/builders";

export default remark({
  interprets: "rem:reidemeister-action-table",
  label: "rem:topology-geometry-boundary",
  title:
    "The boundary between $q$-computable quantities and geometric input",
  tags: [
    "topology",
    "geometry",
    "q-parameter",
    "mass",
    "energy",
    "volume",
    "hecke-algebra",
    "killing-form",
    "boundary",
  ],
  uses: ["rem:reidemeister-action-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card taps by Carl, 2026-12-26: 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim \"The doublet; h is its A+ part\" (the T(2,8) word carries the Higgs doublet H, the boson h is its bar-even A+ part, 4_1 is the Higgs mass mechanism); and 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim \"Restate both definitions\" (def:higgs-boson is the A+ part of the T(2,8) word; def:higgs-field is the Higgs mass mechanism, symbol \\mathfrak{K}_H). Former wording: \"the $4_1$ Higgs period relation\". Wording only: no number, statement, label or Lean changed." },
  ],
});
