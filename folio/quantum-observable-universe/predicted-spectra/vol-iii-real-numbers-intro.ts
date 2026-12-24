import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:vol-iii-real-numbers-intro",
  meta: { position: "opening" },
  uses: [
    "def:aether-parameter",
    "thm:aether-parameter-exists",
    "def:mass-identity",
    "def:adelic-base-ring",
    "def:archimedean-realization-functor",
    "def:three-calibration-discipline",
  ],
});
