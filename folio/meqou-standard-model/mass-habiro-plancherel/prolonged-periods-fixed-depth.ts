import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:prolonged-periods-fixed-depth",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ProlongedPeriodsFixedDepth.prolonged_periods_fixed_depth",
  },
  title: "A fixed-depth recurrence for the prolonged periods exists (Cayley–Hamilton)",
  uses: ["meqou-geometry-and-mass:prop:mi-sw-abelianisation"],
  proofs: ["prf:prolonged-periods-fixed-depth"],
});
