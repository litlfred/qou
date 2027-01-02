import { remark } from "../../schema/builders";

export default remark({
  interprets: "cor:braid-rest-energy",
  label: "rem:mass-energy-electron-check",
  title: "Electron: crossing energy does not determine energy",
  tags: [
    "mass-energy",
    "electron",
    "trefoil",
    "crossing-energy",
    "information-theory",
  ],
  uses: [
    "cor:braid-rest-energy",
    "def:crossing-energy",
    "meqou-geometry-and-mass:def:mass-identity",
    "rem:mass-energy-not-crossing-energy",
  ],
  authorNotes: [
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "Until 2026-11-15 this remark predicted the electron mass as $3q(q-1)^2$ from its crossing energy. That rested on the false identity of crossing energy with $\\mathfrak{m} c_q^2$ and is withdrawn.",
    },
  ],
});
