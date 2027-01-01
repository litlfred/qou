import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brunnian-binding-channel",
  title: "Proof that the Brunnian binding multiplier is the unsigned coordination count",
  uses: ["prop:brunnian-binding-channel", "def:crossing-energy", "meqou-foundations:def:bar-involution"],
});
