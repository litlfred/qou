import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nilpotent-fixed-flag-point-count",
  renamedFrom: ["prop:nilpotent-fixed-flag-count"],
  title: "Asymptotic point count of complete flags fixed by a nilpotent endomorphism",
  lean: {
    ref: "qou:QOU.Springer.card_fullFlag",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:nilpotent-fixed-flag-point-count"],
  tags: ["springer-fibre", "point-count", "a-function"],
});
