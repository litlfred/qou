import { example } from "../../schema/builders";

export default example({
  interprets: "meqou-standard-model:def:up-quark",
  label: "ex:hydrogen-knot-structure",
  uses: ["meqou-standard-model:def:electron-knot"],
  title: "Hydrogen: the simplest atom in knot form",
  tags: [
    "hydrogen",
    "knot",
    "trefoil",
    "borromean",
    "ionization",
    "rydberg",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): its Gram-determinant constant $\\kappa$ is carried as an unproved Lean `sorry`." },
  ],
});
