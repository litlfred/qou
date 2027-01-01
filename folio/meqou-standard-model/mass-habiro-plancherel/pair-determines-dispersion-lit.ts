import { remark } from "../../schema/builders";

export default remark({
  interprets: "lem:hahn-exton-second-order-qdifference",
  label: "rem:pair-determines-dispersion-lit",
  title: "Which pair fixes which dispersion family: the literature rule",
  lean: {
    ref: "qou:QOU.MassTheory.QBesselHeatTraceSingleMode.ratio_mul_symQInt_neg_q",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:tbl:braid-operation-dispersion-table-data",
    "lem:hahn-exton-second-order-qdifference",
    "conj:q-beta-c-k-recursion-from-habiro-q-difference",
    "meqou-geometry-and-mass:prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "meqou-foundations:def:vertex-operator",
    "meqou-foundations:prop:vertex-operator-tower-graph",
    "meqou-geometry-and-mass:thm:torus-knot-n-dim-jones",
  ],
  cites: [
    "koornwinder1984jacobi",
    "heckman-opdam1987",
    "koornwinder1990",
    "koelink1994",
    "stokman2005",
    "letzter2001",
    "kolb2014",
    "cherednik1995",
    "zhedanov1991",
    "terwilliger2001",
    "rosso-jones1993",
    "garoufalidis-le-2005",
    "hikami2004torus",
    "tran2013",
  ],
  tags: ["askey-scheme", "dispersion", "symmetric-pair", "coideal", "q-bessel", "torus-knot", "literature"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner card 2026-12-11 (\"Yes: PR with text and Lean\"): subsection on the vertex operator as a pair (H_{n+1}, H_n). The identities it states are proved in `QOU/BraidsAndKnots/BraidDispersion.lean` (`voTrace_two_atom`, `voTrace_even_chebyshev`, `voWeights_jonesOcneanu`, `twoRow_weights_sum`, `twoRow_content_gap`); the multiplicity-free restriction and the Jacobi–Anger generating function are cited facts, not re-proved.",
    },
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Owner question 2026-12-03: does the literature say which algebra acting on an embedding gives which heat dispersion (Jacobi vs q-Bessel)? Survey and exact probes in project files algebra-dispersion-survey/, torus-recursion-probe/ and qbessel-heat-criterion/ (each preregistered). The torus-knot recursion orders were checked exactly over two finite fields for T(2,3), T(2,5), T(2,7), T(3,4), T(3,5), 4_1, 5_2; the probe script is not committed. Lean (single-mode criterion) in QOU/MassTheory/QBesselHeatTraceSingleMode.lean. Four new reference entries carry DOIs only where checked.",
    },
  ],
});
