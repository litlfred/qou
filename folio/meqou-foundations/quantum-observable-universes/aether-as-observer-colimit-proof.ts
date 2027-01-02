import { proof } from "../../schema/builders";

export default proof({
  of: "thm:aether-as-observer-colimit",
  label: "prf:aether-as-observer-colimit",
  lean: {
    ref: "qou:QOU.Core.ObserverCoendColimit.aether_as_observer_colimit_every_item",
    validation: "leanok",
  },
  uses: [
    "thm:aether-as-observer-colimit",
    "def:filtered-dynamical-slice",
  ],
});
