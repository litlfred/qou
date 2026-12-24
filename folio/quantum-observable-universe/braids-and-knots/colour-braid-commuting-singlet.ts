import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-braid-commuting-singlet",
  lean: {
    ref: "qou:QOU.Braiding.ColourRelabel.braid_commuting_fixes_singlet",
    validation: "leanok",
  },
  title: "A linear map commuting with the colour braiding keeps the singlet line",
  tags: ["colour", "quantum-group", "braid-group"],
  uses: ["prop:colour-singlet-flavour-generator", "prop:colour-relabel-singlet"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated over any commutative ring in which q and q² + 1 are units; the Lean was already in that generality. Issue #18680." },
  ],
});
