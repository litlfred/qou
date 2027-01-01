import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:q-harmonic-form",
  label: "rem:magnetic-friction",
  title: "Non-monotonic magnetic friction from collective rotor dynamics",
  uses: [
    "meqou-foundations:ex:q-torsion-leaf",
    "meqou-foundations:def:q-harmonic-form",
  ],
  tags: ["friction", "lattice", "observation"],
});
