import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gln-springer-point-count-correspondence",
  renamedFrom: ["prf:springer-from-point-counts"],
  of: "thm:gln-springer-point-count-correspondence",
  title: "Proof: Springer's theorem for $GL_n$ from point counts",
  uses: ["thm:gln-springer-point-count-correspondence", "prop:nilpotent-fixed-flag-point-count"],
});
