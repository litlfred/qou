import { remark } from "../../schema/builders";

export default remark({
  label: "rem:torus-knot-flavour-labels-prior-art",
  title: "Prior art: $q$-integer differences are Alexander polynomials of $(2n-1,2)$ torus knots",
  interprets: "rem:dictionary-flavor-layer",
  uses: ["meqou-geometry-and-mass:prop:bring-trefoil-cinquefoil-channel"],
  cites: ["gavrilik2001"],
  tags: ["torus-knot", "alexander-polynomial", "q-integer", "flavour", "prior-art"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_t29tube_3genfilters_qbring_probe.py",
    witness:
      "computations/eightfold_way/eightfold-t29tube-3genfilters-qbring.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
