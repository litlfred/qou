import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vacuum-ring-sqrt-q-criterion",
  of: "prop:vacuum-ring-sqrt-q-criterion",
  title: "Squaring $1 + q$ and $q - 1$ against the aether relation",
  uses: ["prop:vacuum-ring-sqrt-q-criterion", "def:aether-parameter"],
  lean: {
    ref: "qou:QOU.Observations.VacuumRingSqrtQCriterion.vacuum_ring_root_criterion",
    validation: "leanok",
  },
});
