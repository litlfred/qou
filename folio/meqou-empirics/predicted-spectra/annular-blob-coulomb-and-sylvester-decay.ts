import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:annular-blob-coulomb-and-sylvester-decay",
  renamedFrom: ["conj:annular-blob-coulomb-and-sylvester-decay"],
  title:
    "Annular blob reduction, twelve-neighbour Poisson relation and Sylvester rank-$r$ determinant factorization",
  lean: {
    ref: "qou:QOU.Nuclear.AnnularBlobCoulombAndSylvesterDecay.sylvester_rank_r_transition_ratio",
    validation: "not_checked",
  },
  uses: [
    "rem:skein-coulomb-enhancement",
    "meqou-standard-model:def:hadron-half-life",
  ],
  cites: [
    "martin-saleur1994",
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
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" on \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy), under the one rule of 2027-01-01 (ruling PR #22398): a proved fact plus a reading becomes a proposition with the reading in a remark. Was conj:annular-blob-coulomb-and-sylvester-decay. The proposition keeps the commutative-ring identities, all proved in QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean; the lattice spacing, the Coulomb potential with alpha_EM(q_0), the Watson value, the A = 3 holonomy identification and the nuclear-transition names moved to rem:annular-blob-coulomb-and-sylvester-decay-reading. The former lean.ref was the hypothesis class SylvesterBoundaryDecayClass (a reading), now named in the remark. Pre-edit text in fsh-guts retired-text/predicted-spectra-relabels-2027-01-01.",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body: "Per AGENTS.md §3b-cond: all `[CommRing R]` algebraic identities (`AnnularBlobAlgebra` Markov/idempotent reduction, `B_{9,1}` 3-quark spectator factorization, `[2]_q^2 - 1 = [3]_q`, `sylvester_weinstein_aronszajn_commRing`, `sylvester_rank_r_transition_ratio`, `sylvester_alpha_tetrahedron_peel_schur`, and `vacuum_self_energy_and_fixed_anchor_identities`) are unconditionally machine-checked in `QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean` (`0 sorry`, `0 ℝ`). The continuum-matching identifications connecting the `B_{9,1}(q_0)` strand-1 holonomy `q_0^{-2}` to the `A = 3` mirror Coulomb split and the rank-`r` boundary port determinant to nuclear `Q_{beta^-}` and `Q_alpha` transitions are isolated in `AnnularBlobBorromeanCoulombClass` and `SylvesterBoundaryDecayClass` with explicit `ℤ` consistency witnesses and zero global instances.",
    },
  ],
});
