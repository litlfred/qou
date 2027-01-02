import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:rem:metallic-character-knot",
  label: "rem:francium-extremal-metal",
  title:
    "Francium: the most metallic element as a single loose electron",
  tags: [
    "francium",
    "alkali",
    "metal",
    "extremal",
    "crossing-energy",
    "braid-word",
    "residual-link",
  ],
  uses: ["meqou-standard-model:rem:metallic-character-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the page called the n = 7 electron the most weakly bound alkali electron and the crossing energy monotone in n, against its own table (Cs 3.89 eV, Fr 4.07 eV). \"Relativistic contraction corresponds to a tightening of the Hopf linking to the Borromean core\" had no argument and is removed." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner choice 2026-11-21, 'rebuild the rest on sigma_0 sigma_1 sigma_0'; issue #8822): rebuilt on the electron word sigma_0 sigma_1 sigma_0 in B_3, whose closure is the Hopf link. Photon absorption is the strand-adding curl (Markov stabilisation), so the level is n = w - 2 (QOU.BraidKnot.ElectronLevelWord). Where a statement was built on the trefoil's own geometry it is now stated as not re-derived; the trefoil is kept as the backup reading." },
  ],
});
