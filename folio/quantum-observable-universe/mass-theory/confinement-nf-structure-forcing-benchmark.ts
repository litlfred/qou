import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-nf-structure-forcing-benchmark",
  title: "Numerical benchmark for confinement → NF-structure forcing",
  interprets: "conj:confinement-nf-structure-forcing",
  uses: ["conj:confinement-nf-structure-forcing"],
  tags: ["numerical-benchmark", "confinement", "lp-duality"],
  computation: {
    engine: "scipy",
    script: "computations/lp_confinement_nf_forcing.py",
    witness: [
      "computations/lp-confinement-nf-forcing.witness.json",
      "computations/nh-basis-shift.witness.json",
    ],
    status: "verified",
    requires: ["scipy", "sympy", "numpy", "mpmath"],
  },
});
