import { proof } from "../../schema/builders";

export default proof({
  label: "prf:local-aether-q",
  renamedFrom: ["prf:local-substrate-q"],
  title: "Proof of Local Value of the Aether Deformation Parameter",
  uses: ["prop:local-aether-q", "def:three-calibration-discipline", "rem:knot-volumes-verification"],
  computation: {
    engine: "snappea",
    script: "computations/knot-volumes.py",
    witness: [
      "computations/substrate/knot-volumes.witness.json",
      "computations/q-pinning-50-digit.witness.json",
    ],
    status: "verified",
    requires: ["snappy>=3.3"],
  },
  lean: { ref: "qou:QOU.Experimental.local_aether_q_unique_root" },
  cites: [
    "kashaev1997",
    "murakami-murakami2001",
  ],
});
