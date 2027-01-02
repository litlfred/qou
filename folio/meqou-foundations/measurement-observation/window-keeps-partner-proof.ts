import { proof } from "../../schema/builders";

export default proof({
  label: "prf:window-keeps-partner",
  title: "Proof that a window keeps the partner of a pair",
  uses: ["prop:window-keeps-partner"],
  tags: ["snake-identity", "interchange-law"],
});
