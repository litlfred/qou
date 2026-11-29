import { remark } from "../../schema/builders";

export default remark({
  label: "rem:phase-scoped-applicability",
  uses: ["prop:confinement-phase-stratification", "prop:shell-closure-stability"],
  title:
    "Phase-scoped applicability: confinement theorems hold on open strata only",
  tags: [
    "phase",
    "phase-boundary",
    "scope",
    "deconfinement",
    "regime-switch",
    "open-set",
  ],
  interprets: "conj:confinement-phase-boundaries",
});
