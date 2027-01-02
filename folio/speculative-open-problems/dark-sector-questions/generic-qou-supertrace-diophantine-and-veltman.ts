import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-qou-supertrace-diophantine-and-veltman",
  renamedFrom: ["meqou-standard-model:thm:generic-qou-supertrace-diophantine-and-veltman"],
  title:
    "Degree-of-freedom supertrace Diophantine solutions, mod-$4$ graviton obstruction, and Veltman mass-to-coupling identities",
  lean: {
    ref: "qou:QOU.StandardModel.GenericQOUSupertraceDiophantineAndVeltmanExhaustion.generic_qou_supertrace_diophantine_and_veltman_package",
  },
  uses: [
    "meqou-standard-model:def:standard-model",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "veltman1977",
    "coleman-weinberg1973",
    "weinberg1972",
  ],
  proofs: ["prf:generic-qou-supertrace-diophantine-and-veltman"],
  tags: [
    "supertrace",
    "diophantine",
    "veltman",
    "vacuum-energy",
    "beyond-standard-model",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/StandardModel/GenericQOUSupertraceDiophantineAndVeltmanExhaustionBridge.lean` (`generic_qou_supertrace_diophantine_and_veltman_package`). Companion 85-dps 80-configuration Diophantine census and two-loop Veltman RG audit live in Volume IV (`rem:generic-qou-supertrace-diophantine-and-veltman-comparison`).",
    },
  ],
});
