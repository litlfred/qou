import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns",
  title: "The quantum Weyl element of the rows is the R-matrix of the columns",
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.weylOp_eq_columnR" },
  proofs: ["prf:quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns"],
  uses: ["prop:coproduct-of-the-quantum-weyl-element"],
  cites: ["toledano-laredo2000", "jimbo1986"],
  tags: ["quantum-group", "quantum-weyl-group", "r-matrix", "quantum-matrices", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 9). Lean: BraidKnotOctonion/QuantumMatrixWeylEqRMatrix.lean. The theorem is weylOp_eq_columnR. Lean numbers the variables from 0 to n, so its n is the n of the page minus 1, and it cuts the sums off at a bound K larger than the degree. The action on the rows is rowRepn (rowE, rowF, rowK), the root vectors are rootVec, the R-matrix is columnR. Lean takes q = s^2 with a unit s. The general case follows from it, because R[s]/(s^2 - q) is free over R with the basis 1, s, so a module embeds in its extension to this ring. Not in Lean: that the operators E_ij are the root vectors of the quantum group of gl_n and that the product is its R-matrix, and the examples. The script b9_chk.py checks the formula for two and three columns modulo a prime." },
  ],
});
