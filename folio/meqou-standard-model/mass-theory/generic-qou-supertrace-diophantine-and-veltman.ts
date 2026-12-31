import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-qou-supertrace-diophantine-and-veltman",
  title:
    "Generic $(r_V, N_g, N_H, r_D, n_f^{\\mathrm{dark}})$ supertrace Diophantine uniqueness, parity-mod-$4$ graviton obstruction, and Veltman quadratic-divergence sum rule",
  lean: {
    ref: "qou:QOU.StandardModel.GenericQOUSupertraceDiophantineAndVeltmanExhaustion.generic_qou_supertrace_diophantine_and_veltman_package",
  },
  uses: [
    "def:standard-model",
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
