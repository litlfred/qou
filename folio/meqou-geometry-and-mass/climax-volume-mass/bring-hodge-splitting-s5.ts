import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-hodge-splitting-s5",
  renamedFrom: ["prop:strand-charges-are-holomorphic-differentials"],
  title: "$S_5$-equivariant Hodge splitting of Bring's first cohomology over a commutative ring",
  uses: ["prop:bring-h1-multiplicity-plane", "prop:bring-harmonic-types", "prop:bring-holomorphic-differentials", "prop:genus-four-large-actions", "lem:bring-map-euler-characteristic", "prop:bring-five-strand-count"],
  cites: ["farkas-kra1992"],
  lean: { ref: "qou:MathlibExt.BringHodgeSplitting.hodge_splitting" },
  tags: ["brings-surface", "cohomology", "hodge", "symmetric-group", "commutative-ring"],
  computation: {
    engine: "python+mpmath",
    script: "computations/standard_model/ntable_hadron_tower_gravity_probe.py",
    witness: "computations/standard_model/ntable-hadron-tower-gravity.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
