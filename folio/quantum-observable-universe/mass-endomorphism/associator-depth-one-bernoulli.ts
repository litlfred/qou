import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:associator-depth-one-bernoulli",
  title: "The hexagon forces the even depth-one coefficients of an associator to be Bernoulli numbers",
  lean: { ref: "qou:QOU.BraidsAndKnots.HAdicDrinfeld.DepthOneHexagon.depthOne_eq_bernoulli",
    validation: "not_checked",
  },
  cites: ["drinfeld1991", "enriquez2006"],
  proofs: ["prf:associator-depth-one-bernoulli"],
  tags: ["drinfeld-associator", "bernoulli-numbers", "hexagon", "depth-one", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/HAdicDrinfeld/DepthOneHexagon.lean, no sorry, admit, native_decide or axiom in its import tree. The statement is `DepthOneHexagon.depthOne_eq_bernoulli` (the lean.ref); the definition of an associator modulo degree $N$ is `FormalBridgeA.IsAssociatorMod` (lean/QOU/BraidsAndKnots/HAdicDrinfeld/FormalBridgeA.lean), and the depth-one coefficient is `FreeAlgebra.Triangular.depthOne` (lean/MathlibExt/FreeAlgebraTriangularOperators.lean). Modules covered: HAdicDrinfeld.{DepthOneHexagon, FormalBridgeA}. The same file proves `isDepthOneHexagon`: along a sequence of associators, one modulo each degree, the depth-one values satisfy `AssociatorGamma.IsDepthOneHexagon 1 z` and hence `AssociatorGamma.ReflectionIdentity 1 z`. That discharges the hypothesis of `AssociatorGamma.reflection_iff`, the lean.ref of `rem:rh-associator-gamma-relations` in the paper speculative-open-problems; that remark could cite this block. Not in `uses`: the neighbouring block `prop:drinfeld-rational-associator` is on an open PR (#20129), not on main." },
  ],
});
