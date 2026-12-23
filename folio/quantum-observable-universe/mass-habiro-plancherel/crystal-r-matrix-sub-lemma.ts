import { proposition } from "../../schema/builders";

/**
 * Pole order at q = 0 of the seminormal diagonal entry of a boundary
 * generator: 1 iff the axial distance rho_T(i) = c(i+1) - c(i) is <= -1.
 *
 * Proved from Hoefsmit's diagonal entry (q - q^-1)/(1 - q^(-2 rho)) over
 * any commutative ring in which q and all 1 - q^m, m != 0, are units:
 * mass-habiro-plancherel/crystal-r-matrix-sub-lemma.lean, using
 * HeckeTemperleyLieb/SeminormalDiagonalPoleOrder.lean. No crystal hypothesis.
 * Until that date the block was stated conditional on
 * conj:crystal-graph-realization, with the boxed identity carried as a
 * class field.
 *
 * Verified numerically by `crystal_pole_order.py` (column-SYT counts,
 * including T_{2,9} = 9 and T_{3,5} = 10).
 */
export default proposition({
  label: "prop:crystal-r-matrix-sub-lemma",
  title:
    "Crystal R-matrix Sub-lemma 2.1: pole order of the seminormal diagonal entry",
  uses: [
    // conj:crystal-graph-realization removed (qou-tm3c, 2026-11-21): the pole order is proved from Hoefsmit's diagonal entry; no crystal input is used.
    "prop:alpha-shift-torus-knot",
  ],
  proofs: ["prf:crystal-r-matrix-sub-lemma"],
  cites: [
    "mathas1999",
    "hoefsmit1974",
    "wenzl1988",
    "brundankleshchev2009",
    "kashiwara1991",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.CrystalRMatrix.generator_diag_pole_order",
  },
  computation: {
    engine: "python",
    script: "computations/crystal_pole_order.py",
    witness: [
      "computations/crystal-pole-order.witness.json",
    ],
    status: "verified",
    requires: [],
  },
  tags: [
    "crystal-r-matrix",
    "sub-lemma-2-1",
    "operator-valued",
    "pole-order",
    "axial-distance",
    "hecke-branching",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Statement corrected. It spoke of the $(\\mu,\\nu)$-block of $\\sigma_i$ in the Littlewood–Richardson decomposition and took from the literature that each block is spanned by tableau vectors. That is false in general: for $\\lambda = (2,1)$, $n_1 = 1$, $n_2 = 2$ the two blocks are the eigenlines of $\\sigma_2$. The statement is now about the coefficient of $v_T$ in $\\sigma_i v_T$, which is what the computation used. Lean: `generator_diag_pole_order`, for the matrix of $\\sigma_i$ in the seminormal representation. Issue #17973." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-04-conjecture-carriers-round-two.lean` (`C1`) inhabits the sibling `CrystalGraphRealization` copy on `PUnit`.",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
