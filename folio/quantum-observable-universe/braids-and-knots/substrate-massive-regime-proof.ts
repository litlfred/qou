import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-massive-regime",
  of: "prop:aether-massive-regime",
  title: "Proof that the anisotropy exceeds one",
  uses: ["prop:aether-massive-regime"],
  lean: { ref: "qou:QOU.Confinement.TLIsXXZChain" },
});
