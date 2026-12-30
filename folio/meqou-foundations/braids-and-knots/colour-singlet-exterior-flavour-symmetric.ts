import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-singlet-exterior-flavour-symmetric",
  lean: {
    ref: "qou:QOU.Braiding.ColourFlavourMirror.colour_singlet_exterior_flavour_symmetric",
    validation: "not_checked",
  },
  title: "A colour-singlet state is q-exterior exactly when its flavour part is q-symmetric",
  tags: ["braid-group", "colour", "hecke-algebra", "quantum-group", "howe-duality"],
  uses: ["prop:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated for modules over any commutative ring with q a unit; the Lean was already in that generality. Issue #18680." },
  ],
});
