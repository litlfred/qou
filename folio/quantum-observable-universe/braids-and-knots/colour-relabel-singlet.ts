import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-relabel-singlet",
  lean: {
    ref: "qou:QOU.Braiding.ColourRelabel.swap01_eps_proportional_iff",
    validation: "leanok",
  },
  title: "Swapping two colours preserves the quantum singlet only at q squared equal to one",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated over any commutative ring with q a unit; the Lean was already in that generality. Issue #18680." },
  ],
});
