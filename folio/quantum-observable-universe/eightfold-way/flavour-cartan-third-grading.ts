import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-cartan-third-grading",
  title: "Baryon number and isospin do not fix strangeness and charm",
  lean: { ref: "qou:QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover.flavour_cartan_rank_four_and_third_grading_necessity" },
  uses: ["rem:flavor-charge-assignments", "prop:braid-abelian-grading-writhe"],
  cites: ["gellmann1962"],
  tags: ["eightfold-way", "flavour-charges", "gell-mann-nishijima", "hypercharge", "cartan"],
  proofs: ["prf:flavour-cartan-third-grading"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 6). Covers FlavourCartanWignerRowCapAndSpinorDoubleCover, Section 1 only. Inputs: the quark vectors (2I3, 3B, S, C) and the expected (3Y_s, 6Q) table entries are Standard-Model data typed in, not derived; Y_s = B + S + C and 6Q = 3(2I3) + 3Y_s are definitions. Rank-four part over an ordered commutative ring. ThirdKnotFlavourGradingPremise is a structure with no instance. Sections 2 (Wigner row cap, q-dimension identities) and 3 (D10 spinor double cover, D11 independence) of the module are not described here. Sorry-free." },
  ],
});
