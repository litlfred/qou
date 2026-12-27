import { proof } from "../../schema/builders";

export default proof({
  label: "prf:huygens-abel-catalan-period-bridge",
  title: "Proof of the Huygens–Abel–Catalan period bridge",
  uses: [
    "thm:huygens-abel-catalan-period-bridge",
    "prop:thurston-volume-additivity",
    "prop:figure-eight-ideal-triangulation",
  ],
  cites: ["huygens1673", "abel1823", "thurston1978", "milnor1982"],
});
