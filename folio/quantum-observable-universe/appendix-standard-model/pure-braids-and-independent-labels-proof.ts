import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pure-braids-and-independent-labels",
  of: "prop:pure-braids-and-independent-labels",
  title: "Proof of with at least two strand labels, a braid fixes every labelling exactly when it is pure, so independent constituent labels force one strand per constituent",
  lean: { ref: "qou:QOU.StandardModel.PureBraidConjugacyClass.forall_fixed_iff" },
  uses: ["prop:pure-braids-and-independent-labels"],
});
