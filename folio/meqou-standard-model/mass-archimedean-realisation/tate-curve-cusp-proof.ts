import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tate-curve-cusp",
  title: "Proof: the Tate curve over $\\mathbb{Z}[[q]]$: Eisenstein invariants, a first-order cusp, and the multiplicative group at $q = 0$",
  uses: ["prop:tate-curve-cusp"],
  lean: { ref: "qou:QOU.GaussManin.TateCurveCusp.tate_curve_every_item" },
});
