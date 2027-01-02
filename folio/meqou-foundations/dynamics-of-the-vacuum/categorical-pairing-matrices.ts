import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-pairing-matrices",
  title: "The pairing in matrices",
  tags: ["pairing", "matrix", "partial-trace", "transcription"],
  lean: { ref: "qou:MathlibExt.PairingInBases.pairing_statement", validation: "not_checked" },
  uses: ["def:categorical-pairing"],
  proofs: ["prf:categorical-pairing-matrices"],
  cites: ["turaev1994"],
});
