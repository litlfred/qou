import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tate-curve-cusp",
  lean: {
    ref: "qou:QOU.GaussManin.TateCurveCusp.cusp_invariant_differential",
    validation: "validated",
  },
  title: "The Tate curve over $\\mathbb{Z}[[q]]$: Eisenstein invariants, a first-order cusp, and the multiplicative group at $q = 0$",
  uses: ["prop:weierstrass-gauss-manin-connection"],
  proofs: ["prf:tate-curve-cusp"],
});
