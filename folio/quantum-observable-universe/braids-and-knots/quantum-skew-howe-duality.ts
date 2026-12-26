import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-skew-howe-duality",
  title: "Colour shape $\\lambda$ pairs with flavour shape $\\lambda'$ in the $q$-exterior states",
  proofs: ["prf:quantum-skew-howe-duality"],
  lean: {
    ref: "qou:QOU.SkewHowe.quantum_skew_howe_duality",
    validation: "leanok",
  },
  uses: ["prop:explicit-central-idempotent", "prop:hoefsmit-seminormal-form"],
  cites: ["cautis-kamnitzer-morrison2014", "jimbo1986"],
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group", "howe-duality"],
});
