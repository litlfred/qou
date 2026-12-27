import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:garsia-procesi-basis",
  title: "The Garsia–Procesi monomials are a basis modulo the Tanisaki ideal",
  lean: { ref: "qou:GarsiaProcesi.ker_nf",
    validation: "not_checked",
  },
  cites: ["garsia-procesi1992", "deconcini-procesi1981", "tanisaki1982"],
  proofs: ["prf:garsia-procesi-basis"],
  tags: ["garsia-procesi", "tanisaki-ideal", "springer-fibre", "symmetric-functions", "free-module"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Modules: lean/MathlibExt/GarsiaProcesi/{Tanisaki,Orbit,Basis,Ring}.lean, no sorry and no axiom. The kernel statement is ker_nf and the unit-vector statement nf_mons (Basis.lean); the basis of the quotient ring is GP.basis, the graded version GP.degBasis and GP.finrank_deg, the Hilbert series GP.sum_finrank (Ring.lean); the count is card_words (Orbit.lean); spanning is le_span_mons (Tanisaki.lean)." },
  ],
});
