import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uq-sl2-clebsch-gordan",
  title: "Clebsch--Gordan for $\\mathcal{U}_q(\\mathfrak{sl}_2)$ over a commutative ring",
  lean: { ref: "qou:UqSl2Mod.clebsch_gordan",
    validation: "not_checked",
  },
  uses: ["prop:su2-clebsch-gordan"],
  cites: ["kassel1995"],
  proofs: ["prf:uq-sl2-clebsch-gordan"],
  tags: ["clebsch-gordan", "quantum-group", "highest-weight", "tensor-product", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/UqSl2ClebschGordan.lean (on lean/MathlibExt/UqSl2WeightStrings.lean and UqSl2Modules.lean), no sorry and no axiom. UqSl2Mod.clebsch_gordan is the whole statement: a linear equivalence Sl2Mod.CGDom R m n ≃ V_m ⊗ V_n intertwining e, f, k, with V the module V q n (one_mul 1) (epsilon = 1) and the tensor action QRep.tensor. The highest-weight vectors are hw_eq_smul; surjectivity is cgMapQ_surjective, injectivity cgMapQ_injective. Same summands as the classical Sl2Mod.clebsch_gordan (behind prop:su2-clebsch-gordan); wt_cgDom_iff compares the weight spaces." },
  ],
});
