import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braid-action-tensor",
  label: "rem:feynman-eigenbasis",
  title: "Feynman path integrals, eigenbases, and finiteness",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: ["path-integral", "feynman", "categorical-trace", "mass"],
  cites: [
    "feynman1948",
    "jones1987",
    "wenzl1988",
    "hoefsmit1974",
    "okounkov-vershik1996",
    "ram2006",
  ],
  uses: [
    "prop:quantum-schur-weyl-duality",
    "prop:knot-eigenbasis-complete",
    "rem:skein-mass-relation",
    "rem:r-matrix-braiding",
    "prop:alexander-theorem",
  ],
});
