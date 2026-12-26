import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-and-quark-word-components",
  of: "prop:lepton-and-quark-word-components",
  title: "Proof of the electron word closes to two components and loses its bare strand to leave the neutrino word, while the Borromean quark strands are framing-zero unknots",
  lean: { ref: "qou:QOU.StandardModel.StrandComponentLedger.electron_restrict_02" },
  uses: ["prop:lepton-and-quark-word-components"],
});
