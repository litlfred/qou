import { proof } from "../../schema/builders";

export default proof({
  label: "prf:haar-link-integral-premise",
  of: "prop:haar-link-integral-premise",
  title: "Proof of the link integral for coloured surfaces, as a named premise: Haar invariance forces channels along a chain, and the balanced trace is consistent where the raw one is not",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarLinkGluing.balanced_triv_consistent" },
  uses: ["prop:haar-link-integral-premise"],
});
