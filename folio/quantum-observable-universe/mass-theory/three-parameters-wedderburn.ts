import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-parameters-wedderburn",
  lean: { ref: "qou:HeckeTemperleyLieb.three_parameters_wedderburn", validation: "not_checked" },
  title: "Wedderburn-Artin decomposition of $H_3(q)$ behind the three calibration parameters",
  uses: ["rem:calibration-inputs"],
  proofs: ["prf:three-parameters-wedderburn"],
  tags: [
    "wedderburn",
    "calibration",
    "irrep",
    "hecke-algebra",
    "young-symmetrizer",
    "on-shell",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/three_parameters_wedderburn_probe.py",
    witness: "computations/probes/three-parameters-wedderburn-probe.witness.json",
    status: "verified",
  },
});
