import { proof } from "../../schema/builders";

export default proof({
  of: "thm:folded-walk-jet-cutoff-and-interval-pruner",
  label: "prf:folded-walk-jet-cutoff-and-interval-pruner",
  lean: {
    ref: "qou:QOU.PreTranscription.FoldedWalkJetCutoff.folded_walk_jet_cutoff_and_interval_pruner",
    validation: "leanok",
  },
  uses: ["thm:folded-walk-jet-cutoff-and-interval-pruner"],
});
