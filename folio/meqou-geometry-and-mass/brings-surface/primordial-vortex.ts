import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:quantum-planck-constant",
  label: "rem:primordial-vortex",
  title: "Primordial vortex and the deep-quantum limit",
  uses: [
    "meqou-foundations:ex:q-torsion-leaf",
    "meqou-foundations:rem:heisenberg-commutator",
  ],
});
