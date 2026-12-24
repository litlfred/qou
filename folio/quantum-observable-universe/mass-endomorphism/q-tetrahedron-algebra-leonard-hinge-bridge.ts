import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-tetrahedron-algebra-leonard-hinge-bridge",
  title:
    "Ito–Terwilliger $q$-tetrahedron algebra $\\boxtimes_q$: five-edge $U_q(L(\\mathfrak{sl}_2))$ hinge restriction and Leonard overlap self-duality",
  lean: {
    ref: "qou:QOU.MassEndomorphism.q_tetrahedron_algebra_leonard_hinge_bridge_full",
  },
  uses: [
    "conj:binding-qbeta-complex-volume",
  ],
  cites: [
    "hartwig-terwilliger2007",
    "ito-terwilliger2007",
    "ito-rosengren-terwilliger2014",
    "zhedanov1991",
    "terwilliger2001",
    "taylor-woodward2005",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/q_tetrahedron_algebra_k4_onsager_hinge_probe.py",
    witness:
      "computations/probes/q-tetrahedron-algebra-k4-onsager-hinge.witness.json",
    status: "verified",
  },
  tags: [
    "q-tetrahedron-algebra",
    "leonard-pair",
    "q-onsager",
    "askey-scheme",
    "complex-volume",
    "hinge-folding",
    "equitable-presentation",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Formalised over generic `[CommRing R]` (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU.MassTheory.QTetrahedronAlgebraBridge` and co-located `q-tetrahedron-algebra-leonard-hinge-bridge.lean`: `stdGenPairs_and_K4_edges_card`, `d4_index_three_and_hinge_coset_bijection`, `equitablePair_commutator_and_face_loop`, `equitableFace_dolan_grady_double_comm`, `equitableCasimir_commutes`, `QTetAlgebraRep.restrictToButterflyLoop`, `evalModV1`, `evalModV1_commutator_identity`, `chebyshevCoshLeonardDuality`, and `finite_d1_leonard_overlap_duality`. Distinct from the spatial Kauffman–Lins $6j$ simplex `QOU.QTetrahedron.QTet`.",
    },
  ],
});
