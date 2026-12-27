import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:benzene-threading-emergence",
  label: "rem:benzene-threading-selection",
  title: "Linear-programming optimality of the $T(2,6)$ threading link and benzene resonance",
  uses: ["def:benzene-molecular-braid"],
  tags: ["benzene", "threading-link", "resonance", "LP-dual"],
  computation: {
    engine: "python",
    script: "computations/molecular_experimental_refs.py",
    witness: ["computations/molecular-experimental-refs.witness.json"],
    status: "experimental",
  },
});
