import { table } from "../../schema/builders";
export default table({
  label: "tbl:topological-field-ansatz-table-data",
  title: "Particle-to-knot axiomatic assignments",
  caption: "Eight particles/fields mapped to their topological identities (knot types) and QOU geometric roles.",
  uses: ["rem:topological-field-ansatz"],
  tags: ["knot-particle", "dictionary", "axiomatic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 14:17:20Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM65R8QtkHasmi3fmeLxMZG1), verbatim option \"Restate both definitions\" on \"Restate the Higgs boson and Higgs field definitions to match the ruling?\"; follows the 13:12:03Z ruling (T(2,8) carries the doublet H, h is its A+ part, 4_1 the mass mechanism). def:higgs-boson is now the bar-even A+ part of the T(2,8) word sigma_0^8; def:higgs-field (label kept) now defines the Higgs mass mechanism, the 4_1 word, with symbol \\mathfrak{K}_H (as in the knot-notation table), so Phi names only the N12 bidoublet. No number changed. Former wording: \"| Higgs field | Figure-Eight\"; \"$4_1$ Higgs period coupling\"." },
  ],
});
