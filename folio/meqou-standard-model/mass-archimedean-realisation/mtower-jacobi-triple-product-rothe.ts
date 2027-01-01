import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:mtower-jacobi-triple-product-rothe",
  title: "Formal Jacobi triple product from bilateral Rothe stabilization",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.MtowerJacobiTripleProductRothe.mtower_jacobi_triple_product_rothe",
    validation: "validated",
  },
  uses: ["prop:mtower-radial-trace-log", "meqou-geometry-and-mass:prop:q-dilogarithm-product-form"],
  cites: ["andrews1976", "gasper-rahman-2004", "garoufalidis-wheeler-modular"],
  tags: ["mass-tower", "q-dilogarithm", "jacobi-triple-product", "rothe-identity"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Bean qou-tpjl. Proved over arbitrary `[CommRing R]` (`0 sorry`, `0 [Field]`, `0` custom axioms, `outside boundary: 0`) in `folio/quantum-observable-universe/lean/MathlibExt/JacobiTripleProduct.lean`: `rothe_homog`, `rothe_finite`, `qBinom_mul_qPochDiag_left`, `qBinom_mul_qPochDiag_right`, `qBinom_mul_qPochDiag_stabilizes`, `bilateral_rothe_laurent`, `bilateral_rothe_gw_laurent`, `formal_jacobi_triple_product_symmetric`, and `formal_jacobi_triple_product_gw`. Supplies the unconditional formal-series upgrade of the coefficient-assumption hypotheses in `QOU/Transcendental/MassTheory/MTower/InversionDual.lean` and `QOU/Transcendental/MathlibExt/QPochhammerTheta.lean`.",
    },
  ],
});
