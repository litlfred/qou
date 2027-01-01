import { proof } from "../../schema/builders";

export default proof({
  label: "prf:log-mass-slope-not-volume",
  title: "Proof that the slope of the log-mass is not a volume over the squared Planck constant",
  uses: ["prop:log-mass-slope-not-volume", "def:mass-identity", "prop:braid-trace-never-zero"],
});
