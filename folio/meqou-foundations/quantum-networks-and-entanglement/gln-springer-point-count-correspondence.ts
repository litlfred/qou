import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gln-springer-point-count-correspondence",
  renamedFrom: ["thm:springer-from-point-counts"],
  title: "Springer's theorem for $\\mathrm{GL}_n$ from flag point counts over a commutative ring",
  lean: {
    ref: "qou:QOU.Springer.springer_of_topCounts_ring",
    validation: "leanok",
  },
  uses: ["prop:nilpotent-fixed-flag-point-count"],
  proofs: ["prf:gln-springer-point-count-correspondence"],
  cites: ["shoji2019"],
  tags: ["springer-correspondence", "springer-fibre", "specht-module", "ring-first"],
});
