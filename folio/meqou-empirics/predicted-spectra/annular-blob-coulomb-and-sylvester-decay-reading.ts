import { remark } from "../../schema/builders";

/**
 * Physical reading of prop:annular-blob-coulomb-and-sylvester-decay. Until 2027-01-01 this text
 * was part of the conjecture conj:annular-blob-coulomb-and-sylvester-decay; under the owner's one
 * rule of 2027-01-01 the proved ring identities became the proposition and the physical part this
 * remark, marked as a reading.
 */
export default remark({
  label: "rem:annular-blob-coulomb-and-sylvester-decay-reading",
  interprets: "prop:annular-blob-coulomb-and-sylvester-decay",
  title:
    "Reading the annular blob and Sylvester identities as the Coulomb holonomy and nuclear port transitions",
  uses: [
    "prop:annular-blob-coulomb-and-sylvester-decay",
    "meqou-standard-model:def:hadron-half-life",
  ],
  tags: [
    "annular-blob",
    "coulomb-holonomy",
    "sylvester-determinant",
    "beta-decay",
    "alpha-decay",
    "reading",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" on \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy). The physical part of the former conj:annular-blob-coulomb-and-sylvester-decay, marked as a reading. The identifications are the zero-global-instance Lean classes AnnularBlobBorromeanCoulombClass and SylvesterBoundaryDecayClass in QOU/Nuclear/AnnularBlobCoulombAndSylvesterDecay.lean (consequences annular_blob_two_arm_separation, sylvester_boundary_decay_factorization); the single-proton subtraction identities are vacuum_self_energy_and_fixed_anchor_identities. Pre-edit text in fsh-guts retired-text/predicted-spectra-relabels-2027-01-01.",
    },
  ],
});
