import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borel-partial-resolution",
  of: "prop:borel-partial-resolution",
  title: "Proof of the explicit Borel dimensions for the Bring-natural number fields",
  uses: ["prop:borel-partial-resolution", "prop:depth-2-identification-bloch-suslin"],
  cites: ["borel1974", "borel1986", "suslin1991", "bloch2000", "thurston1978", "milnor1982"],
});
