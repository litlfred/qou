import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:traces-see-the-borromean-word-at-fourth-order",
  title: "No trace sees the Borromean word before fourth order",
  lean: { ref: "qou:QOU.MassTheory.ProtonStrandRigidity.trace_borromean" },
  proofs: ["prf:traces-see-the-borromean-word-at-fourth-order"],
  uses: ["prop:photon-vertex-cube-commutator", "meqou-foundations:rem:braid-depth-scope", "prop:nucleon-word-sector-trace", "meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form"],
  tags: ["borromean", "trace", "commutator", "pure-braid"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 8). Lean (QOU/MassTheory/ProtonStrandRigidity.lean): trace_borromean is the statement; borromean_eq_commutator and commutator_expand are steps 1 and 2. The form of the fourth-order term modulo h and the example are on this page only." },
  ],
});
