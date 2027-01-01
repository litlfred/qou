import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-bloch-group-element",
  renamedFrom: ["conj:borromean-bloch-group-element"],
  title:
    "Borromean Jones polynomial in $h = q - q^{-1}$: $V(q^2)/4 = 1 + h^2/4 - \\tfrac{3}{4}h^4 - h^6/4$",
  lean: {
    ref: "qou:QOU.MassTheory.BorromeanJonesExpansion.borromean_jones_h_expansion",
  },
  uses: [
    "meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form",
  ],
  cites: ["jones1985"],
  tags: [
    "borromean",
    "jones-polynomial",
    "h-expansion",
    "exact",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option: \"A Retire two, restate one (Recommended)\" (\"The per-braid tower and the remainder bound go to the Recycle Bin. The Borromean one becomes a proposition with the exact expansion. I show you the changed sentences before landing.\"). Was conj:borromean-bloch-group-element, which asserted that the h^4 coefficient -3/4 is a next-order regulator value r_2^{(2)}[B_3] = -6G. That r_2^{(2)} was never defined, so the reading is dropped. The Neumann class and Vol = 8G are kept as cited facts in rem:borromean-bloch-group-element-significance. The previous sibling Lean (8G from an assumed D(i) = G, plus the -6G shadow) is in the Recycle Bin at fsh-guts/retired-lean/borromean-bloch-regulator-2027-01-01/. Audit: docs/audits/2027-01-01-backlog-r-card-restatements.md.",
    },
  ],
});
