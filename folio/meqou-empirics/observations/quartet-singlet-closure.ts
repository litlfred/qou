import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quartet-singlet-closure",
  title: "Only a complete quartet has a zero-weight spin–isospin state",
  lean: { ref: "qou:QOU.Nuclear.QuartetSingletClosure.closes_iff_complete_quartet" },
  uses: ["meqou-geometry-and-mass:prop:sl4-fundamental-quartet-zero-weight-closure", "conj:closes-only-on-zero-weight", "meqou-foundations:cor:vacuum-ring"],
  tags: ["nuclear-binding", "wigner-quartet"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.QuartetSingletClosure: subset_weight_zero_iff, no_zero_weight_of_card, closes_iff_complete_quartet, centre_degree_zero_iff, vacuum_closure_needs_quartet, centre_intertwiner_zero (vacuum-ring view, Carl 16:05Z msg cmsg_01CLiYvjTLE97k3bqmy2GDQMSGfG2WDSHNcAqKctM4ZSsr). Bean qou-h1e0." },
  ],
});
