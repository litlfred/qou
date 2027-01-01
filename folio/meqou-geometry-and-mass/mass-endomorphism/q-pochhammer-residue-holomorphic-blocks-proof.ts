import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-residue-holomorphic-blocks",
  title: "Proof of thm:q-pochhammer-residue-holomorphic-blocks",
  proves: "thm:q-pochhammer-residue-holomorphic-blocks",
  uses: ["thm:q-pochhammer-residue-holomorphic-blocks"],
  cites: ["andersen-kashaev2014", "garoufalidis-kashaev2015", "garoufalidis-kashaev2017", "garoufalidis-gu-marino2023peacock"],
  tags: ["q-pochhammer", "holomorphic-blocks", "stokes-invariance", "figure-eight"],
});
