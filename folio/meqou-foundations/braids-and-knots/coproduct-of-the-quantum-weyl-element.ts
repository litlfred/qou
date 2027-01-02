import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coproduct-of-the-quantum-weyl-element",
  title: "The coproduct of the quantum Weyl element",
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.weyl_coproduct" },
  proofs: ["prf:coproduct-of-the-quantum-weyl-element"],
  uses: ["prop:products-of-two-quantum-symmetric-powers"],
  cites: ["lusztig1993", "kirillov-reshetikhin1990", "levendorskii-soibelman1990", "toledano-laredo2000"],
  tags: ["quantum-group", "quantum-weyl-group", "r-matrix", "coproduct", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 9). Lean: BraidKnotOctonion/QuantumWeylCoproduct.lean. The formula for two factors is weyl_coproduct, for operators on M tensor N and with the sum cut off at a bound K larger than all sums of weights. The formula for several factors is weyl_cols (QuantumWeylProduct.lean); its bounds can always be met by a large K. In QuantumSl2WeightRMatrix.lean the letter Theta is the diagonal part of the R-matrix, here it is the other part. Lean takes q = s^2 with a unit s. The general case follows from it, because R[s]/(s^2 - q) is free over R with the basis 1, s, so a module embeds in its extension to this ring. Step 1 is weylOp_Y and step 2 is strings_eq_top. Lean proves the case of two strings in another way, from the quantum matrices with two rows (weylOp_eq_braid). Not in Lean: the example, and steps 3 and 4 as they stand here. The script b9_chk.py checks step 1 and both formulas for two and three factors modulo a prime." },
  ],
});
