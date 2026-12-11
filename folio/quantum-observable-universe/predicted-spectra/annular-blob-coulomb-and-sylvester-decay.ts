import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:annular-blob-coulomb-and-sylvester-decay",
  title:
    "Annular blob Coulomb holonomy and Sylvester rank-$r$ boundary transition factorization",
  conjectureKind: "formal",
  lean: {
    ref: "qou:QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay.SylvesterBoundaryDecayClass",
    validation: "validated",
  },
  uses: [
    "rem:skein-coulomb-enhancement",
    "def:hadron-half-life",
  ],
  cites: [
    "martin-saleur1994",
    "morrison-walker2012",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/annular_blob_coulomb_and_sylvester_qvalue_probe.py",
    witness:
      "computations/probes/annular-blob-coulomb-and-sylvester-qvalue-probe.witness.json",
    status: "verified",
  },
  tags: [
    "annular-blob",
    "coulomb-holonomy",
    "sylvester-determinant",
    "beta-decay",
    "alpha-decay",
    "conditional-on-class",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Per AGENTS.md §3b-cond: all `[CommRing R]` algebraic identities (`AnnularBlobAlgebra` Markov/idempotent reduction, `B_{9,1}` 3-quark spectator factorization, `[2]_q^2 - 1 = [3]_q`, `sylvester_weinstein_aronszajn_commRing`, `sylvester_rank_r_transition_ratio`, `sylvester_alpha_tetrahedron_peel_schur`, and `vacuum_self_energy_and_fixed_anchor_identities`) are unconditionally machine-checked in `QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean` (`0 sorry`, `0 ℝ`). The continuum-matching identifications connecting the `B_{9,1}(q_0)` strand-1 holonomy `q_0^{-2}` to the `A = 3` mirror Coulomb split and the rank-`r` boundary port determinant to nuclear `Q_{beta^-}` and `Q_alpha` transitions are isolated in `AnnularBlobBorromeanCoulombClass` and `SylvesterBoundaryDecayClass` with explicit `ℤ` consistency witnesses and zero global instances.",
    },
  ],
});
