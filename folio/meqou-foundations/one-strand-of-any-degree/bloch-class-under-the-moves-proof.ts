import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bloch-class-under-the-moves",
  title: "Proof that the Bloch class of a diagram is kept by the Reidemeister moves, up to 2",
  uses: ["prop:bloch-class-under-the-moves"],
});
