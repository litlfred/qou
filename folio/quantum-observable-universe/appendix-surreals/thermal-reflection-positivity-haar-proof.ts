import { proof } from "../../schema/builders";

export default proof({
  label: "prf:thermal-reflection-positivity-haar",
  of: "prop:thermal-reflection-positivity-haar",
  title: "Proof of reflection positivity for the Haar state",
  uses: ["prop:thermal-reflection-positivity-haar"],
});
