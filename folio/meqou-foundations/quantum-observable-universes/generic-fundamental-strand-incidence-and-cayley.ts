import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:generic-fundamental-strand-incidence-and-cayley",
  title: "Generic rank-$k$ fundamental-strand incidence flag, generalized Cayley sphere and hyperboloid, and rank-$2$ collapse",
  uses: ["def:exceptional-divisor"],
  proofs: ["prf:generic-fundamental-strand-incidence-and-cayley"],
  lean: {
    ref: "qou:QOU.Core.GenericQOUFundamentalStrandsAndCovers.generic_fundamental_strand_incidence_and_cayley_package",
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
      body: "Lean ref `generic_fundamental_strand_incidence_and_cayley_package` covers all [CommRing R] identities of items 1-2 (trace, self-composition, 2x2 minors, Segre equivariance, additive split, cleared Cayley sphere/hyperboloid, rank-2 symplectic collapse, Killing null conic, lrAct det & sympJ intertwining, 1D circle/hyperbola & composition norms) plus the Z/N integer-arithmetic identities of item 3; localized unit-norm corollaries live in `cayley_*_unit` in the same file (`QOU/Core/GenericQOUFundamentalStrandsAndCovers.lean`). Companion audit `docs/audits/2027-01-01-generic-qou-fundamental-strands-bring-covers.md`.",
    },
  ],
});
