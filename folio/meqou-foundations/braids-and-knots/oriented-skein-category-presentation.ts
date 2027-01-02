import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oriented-skein-category-presentation",
  title: "The oriented skein category by generators and relations",
  lean: { ref: "qou:QOU.OrientedSkein.Diagram.oriented_skein_presentation" },
  proofs: ["prf:oriented-skein-category-presentation"],
  uses: ["prop:homfly-skein-of-the-annulus"],
  cites: ["brundan2017", "turaev1994", "turaev1990-operator-invariants"],
  tags: ["oriented-skein-category", "homfly", "tangles", "ribbon-category"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/OS/Diagram/Iso.lean, oriented_skein_presentation. There diagrams in general position are strings of crossings, cups and caps; planar isotopy is the interchange law together with the zigzag and sliding moves. That this is the same as isotopy of tangles is the usual theorem on generic projections and is not in Lean. The functor to an arbitrary linear monoidal category, and its uniqueness up to a monoidal isomorphism, are lift in OS/Universal.lean and liftIso in OS/Unique.lean, for z = q - 1/q. The braiding, duals and twist are in OS/Ribbon.lean, for z = q - 1/q. The proof on this page works for every z and cites the theorem of Reshetikhin and Turaev; the Lean proof checks the moves directly, first for z = q - 1/q, and descends from R[q]/(q^2 - zq - 1). The example with U_q(gl_N), the sentence on the Homfly polynomial and the relation to the annulus are not in these files." },
  ],
});
