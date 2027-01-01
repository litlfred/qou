import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:generic-fundamental-strand-incidence-and-cayley",
  title: "Generic rank-$k$ fundamental-strand incidence flag, generalized Cayley sphere and hyperboloid, and rank-$2$ collapse",
  uses: ["def:exceptional-divisor"],
  proofs: ["prf:generic-fundamental-strand-incidence-and-cayley"],
  lean: {
    ref: "qou:QOU.Core.GenericQOUFundamentalStrandsAndCovers.lrAct_mul_sympJ",
    validation: "leanok",
  },
  tags: [
    "exceptional-divisor",
    "fundamental-strand",
    "incidence-flag",
    "cayley-sphere",
    "killing-conic",
    "segre-embedding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Formalised over arbitrary `[CommRing R]` (0 sorry, 0 custom axioms, 0 Matrix/Field) in `QOU/Core/GenericQOUFundamentalStrandsAndCovers.lean`; companion audit `docs/audits/2027-01-01-generic-qou-fundamental-strands-bring-covers.md`.",
    },
  ],
});
