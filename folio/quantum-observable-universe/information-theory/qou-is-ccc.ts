import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-is-ccc",
  title:
    "Aeon boundaries satisfy the horizon-local conditions of a conformal cyclic cosmology",
  tags: [
    "ccc", "aeon", "conformal-cyclic-cosmology",
    "penrose", "jet-horizon", "conformal-invariance",
  ],
  lean: { ref: "qou:QOU.qou_is_ccc_statement" },
  uses: ["prop:horizon-conformal-invariance"],
  cites: ["penrose2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11). The old ref QOU.qou_is_ccc projected three fields of the JetHorizon structure whose fields are its conclusions. New ref QOU.qou_is_ccc_statement (HorizonConformalInvarianceStatement.lean, via the action of the unit group on sections) proves CCC-1 (unit rescaling leaves the degree-0 subgroup and hence the boundary quotient unchanged) and CCC-3 (degree-0 sections vanish in the boundary quotient, and boundary data agree exactly modulo degree-0 sections). Rule 2: the module hypothesis is stated. Rule 1: CCC-2, which the statement already called conjectural, is now the separate conj:aeon-boundary-inheritance with tracking bean qou-e9sy. The trailing reading 'which is exactly the conformal data' was dropped from CCC-3." },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "The Lean statement `QOU.qou_is_ccc` was strengthened: CCC-1 is now the rescaling invariance of the boundary datum itself (via `horizon_conformal_invariance`, over modules with $A_0$ as a submodule), and CCC-3 is the vanishing of degree-0 sections plus the identical vanishing of every degree-0 pairing. The degree-1 and degree-2 leak fields are no longer part of it (they remain as `ccc_boundary_data_exists`). The 2026-09-14 note below describes the earlier form.",
    },
    {
      kind: "refined-framing",
      date: "2026-09-14",
      body:
        "**Title narrowed from \"A QOU with aeons is a conformal cyclic " +
        "cosmology\".** The Lean witness `QOU.qou_is_ccc` establishes CCC-1 " +
        "and CCC-3 only — the horizon-local conditions — and its proof is " +
        "`\u27e8H.degree_zero_vanishes, H.degree_one_leaks, " +
        "H.degree_two_leaks\u27e9`, three field projections of the " +
        "`JetHorizon` structure whose fields are exactly those three " +
        "conclusions. CCC-2, boundary-data inheritance, is the only " +
        "non-definitional leg and the Lean docstring records that it is not " +
        "formalised. The `.md` body was already accurate on all of this " +
        "(`penrose-ccc.md` lists four explicit departures from Penrose and " +
        "states the mechanism differs; the proof block carries a " +
        "\"Limitations of the claim\" paragraph) — only the title asserted " +
        "more than the block delivers.",
    },
  ],
});
