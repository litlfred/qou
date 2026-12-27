import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:saito-pbw-crystal-basis",
  title: "Saito's theorem: PBW monomials give the crystal basis $B(\\infty)$",
  lean: { ref: "qou:QuantumWeight.PBWCrystal.theorem_2_12",
    validation: "not_checked",
  },
  cites: ["saito1994", "salisbury-schultze-tingley2017"],
  proofs: ["prf:saito-pbw-crystal-basis"],
  tags: ["crystal-graph", "pbw-basis", "quantum-group", "lusztig-braid-action", "kashiwara-operators"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/PBWCrystal/SaitoSimple.lean (on PBWCrystal/Saito.lean and the TypeG2* modules), no sorry and no axiom. theorem_2_12 is both parts; part 1 is Lusztig.saito (conclusion IsPBWCrystal: independent, spans, lattice, bijOn), part 2 is G2.saito (IsCrystalPair). Lusztig.saito_nonvacuous supplies r, Kashiwara operators and a reduced word of w0 for every positive-definite laced C; per-type corollaries Lusztig.saito_typeA to saito_typeF." },
  ],
});
