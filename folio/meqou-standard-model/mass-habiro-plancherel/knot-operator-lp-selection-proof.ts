import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-operator-lp-selection",
  title: "Proof of the LP/SDP selection of knot operators",
  uses: [
    "prop:knot-operator-lp-selection",
    "meqou-geometry-and-mass:prop:frobenius-gram-matrix",
    "meqou-foundations:def:hecke-normal-form",
    "def:demand-profile",
  ],
});
