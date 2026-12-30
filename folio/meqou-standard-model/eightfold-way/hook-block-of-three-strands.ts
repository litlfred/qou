import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hook-block-of-three-strands",
  title: "The (2,1) block of the Hecke algebra on three strands is the algebra of all 2 × 2 matrices",
  lean: {
    ref: "qou:QOU.EightfoldWay.HookBlock.hook_block_of_three_strands",
  },
  uses: ["prf:baryon-octet-decomposition"],
  cites: ["wenzl1988"],
  tags: ["eightfold-way", "hecke-algebra", "idempotent"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-tnpg. lean.ref now names one theorem that states every item; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-27", body: "Issue #20665, bean qou-hbk3. Module QOU.EightfoldWay.HookBlockOfThreeStrands. Item 1: rho_one, rho_mul (linearity is by definition of rho; rho_smul). Item 2: hook_mul_eq with the explicit blockElt, and rho_blockElt. Item 3: hook_block. Item 4: triangular_diagonal_equivalent (the eigenbasis, no condition on [3]), trace_image_diag (all traces agree), triangular_diagonal_intertwiner and models_equivalent_iff (the model with upper right entry 1). Every statement is over an arbitrary commutative ring; the only hypotheses are q·qi = 1 and the units that the statement names. Sorry-free." },
  ],
});
