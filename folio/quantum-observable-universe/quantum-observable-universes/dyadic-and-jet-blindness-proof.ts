import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dyadic-and-jet-blindness",
  of: "ex:dyadic-and-jet-blindness",
  title: "Proof of dyadic and jet blindness",
  lean: {
    "ref": "qou:QOU.Core.OntologicalTranscriptionAndCountingTower.dyadic_and_jet_blindness",
    "validation": "leanok"
  },
  uses: [
    "ex:dyadic-and-jet-blindness"
  ],
  tags: [
    "aether",
    "jet-ring"
  ],
});
