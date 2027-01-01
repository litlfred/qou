import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:vol-iii-real-numbers-intro",
  meta: { position: "opening" },
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:thm:aether-parameter-exists",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:def:adelic-base-ring",
    "meqou-standard-model:def:archimedean-realization-functor",
    "meqou-standard-model:def:three-calibration-discipline",
  ],
});
