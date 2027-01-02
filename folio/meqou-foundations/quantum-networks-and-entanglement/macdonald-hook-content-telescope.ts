import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:macdonald-hook-content-telescope",
  renamedFrom: ["prop:macdonald-hook-telescope"],
  title: "Ring-generic Macdonald hook-content telescope and closed-form Ocneanu trace weights",
  lean: {
    ref: "qou:QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:macdonald-hook-content-telescope"],
  cites: ["macdonald1995", "stanley1999", "wenzl1988"],
  tags: ["macdonald-hook", "telescope", "closed-form", "principal-specialization", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21299." },
  ],
});
