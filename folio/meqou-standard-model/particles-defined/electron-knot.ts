import { definition } from "../../schema/builders";

export default definition({
  label: "def:electron-knot",
  defines: ["electron-knot"],
  title: "Electron",
  tags: ["electron", "lepton", "hopf-link", "braid-word", "fermion"],
  lean: { ref: "qou:QOU.StandardModel.Particles.electronWord",
    validation: "not_checked",
  },
  uses: ["def:up-quark"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"On V, charge kept apart (Recommended)\": the writhe, linking number and winding of a lepton word are counted on V." },
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQMLmHqCkSpMQ3k3G4TEhKPWY): the electron is the generation-1 lepton from which both up and down descend (Table 4 of rem:knot-particle-dictionary), not the partner of the up quark alone." },
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.electronWord` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.Electron` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Owner ruling 2026-11-21 (verbatim): *\"I think it is hopf link so take. That as ruling for now, but keep trefoil as backup in case need to recisit\"*. The electron is the word $\\sigma_0\\sigma_1\\sigma_0 \\in B_3$, whose closure is the Hopf link; this block previously identified it with the trefoil $T_{2,3}$. The trefoil braid $\\sigma_0^3 \\in B_2$ is kept as the documented backup. Side-by-side consequences and revisit conditions: `docs/audits/2026-11-21-electron-word-options-downstream.md`.",
    },
  ],
});
