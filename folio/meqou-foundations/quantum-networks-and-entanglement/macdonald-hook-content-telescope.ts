import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdonald-hook-content-telescope",
  renamedFrom: ["prop:macdonald-hook-telescope"],
  title: "Ring-generic Macdonald hook-content telescope and closed-form Ocneanu trace weights",
  lean: {
    ref: "qou:QOU.SchurWeyl.HookContentTelescope.sum_dim_hookContent",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:macdonald-hook-content-telescope"],
  cites: ["macdonald1995", "stanley1999", "wenzl1988"],
  tags: ["macdonald-hook", "telescope", "closed-form", "principal-specialization", "ring-first"],
});
