import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:murakami-murakami-kashaev-coloured-jones",
  title: "Murakami–Murakami: Kashaev's invariant of links is the coloured Jones polynomial at a root of $\\Phi_{4N}$",
  lean: { ref: "qou:QOU.LinkCarrier.KashaevJones.murakami_murakami",
    validation: "not_checked",
  },
  uses: ["def:polygonal-link-type", "prop:alexander-theorem", "prop:markov-theorem"],
  cites: ["murakami-murakami2001", "kashaev1997"],
  proofs: ["prf:murakami-murakami-kashaev-coloured-jones"],
  tags: ["kashaev-invariant", "coloured-jones-polynomial", "enhanced-yang-baxter-operator", "root-of-unity", "braid-closure", "link-type", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Modules: lean/QOU/BraidsAndKnots/KashaevLinkTypes.lean and KashaevLinkModel.lean, no sorry, no admit, no native_decide and no axiom in their import closure. Existence and uniqueness are `QOU.LinkCarrier.KashaevJones.murakami_murakami`; the identification with the coloured Jones polynomial is `QOU.LinkCarrier.KashaevJones.murakami_murakami_eq`, with `colouredJonesR3` the coloured Jones polynomial on link types. Both specialise `existsUnique_kashaevLink` and `kashaevLink_eq` (KashaevLinkModel.lean), which hold for any link model satisfying Markov's and Alexander's theorems, to `linkTypes` with `markovTheorem_linkTypes` and `alexanderTheorem_linkTypes` (GenBraid/LinkTypes.lean). The braid-level identity is `MathlibExt.KashaevJones.kashaevEnh_openInv` (lean/MathlibExt/KashaevJones/KashaevInvariant.lean), from `kashaev_twist`, `mu_twist`, `al_twist` and `openInv_twist`; the Markov invariance of the coloured Jones polynomial is `colouredJones_markov` (ColouredJones.lean); braids of the link carrier are carried to the library braid groups by `libraryEquiv` and `lib_markov`. The ring is any commutative ring; no complex numbers are used." },
  ],
});
