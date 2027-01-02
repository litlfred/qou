import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:casimir-quadratic-one-more-strand",
  title: "The quadratic equation of the Casimir when a strand is added",
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.tensorV_cas_quadratic" },
  proofs: ["prf:casimir-quadratic-one-more-strand"],
  uses: ["meqou-foundations:prop:uq-sl2-bialgebra", "prop:jucys-murphy-sum-is-casimir"],
  tags: ["casimir", "clebsch-gordan", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, n-strand Casimir cluster). Lean, sorry-free: `JimboEveryN.tensorV_cas_quadratic`; the second statement is `tensorV_cas_block`, the centrality of the Casimir `cas_K`, `cas_E`, `cas_F`, and the commutation of the two Casimirs `ι_cas_comm`. In Lean the module is an algebra with images of the generators, and the second statement is for an element of that algebra; for a vector w of a module it follows from the quadratic equation as in the written proof." },
  ],
});
