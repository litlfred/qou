import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plk-drop-collinear",
  title: "Proof of removing a collinear vertex",
  uses: ["prop:plk-drop-collinear"],
});
