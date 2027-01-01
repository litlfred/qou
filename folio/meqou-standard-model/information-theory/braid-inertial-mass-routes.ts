import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-inertial-mass-routes",
  title: "Routes to an independent inertial mass",
  interprets: "def:braid-inertial-mass",
  tags: ["mass-energy", "legendre-transform", "inertial-mass"],
  uses: [
    "def:braid-inertial-mass",
    "meqou-foundations:def:categorical-hamiltonian",
    "meqou-geometry-and-mass:def:mass-identity",
    "meqou-foundations:def:information-speed-of-light",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:def:contact-affine-chart",
    "meqou-geometry-and-mass:prop:q-heat-kernel-peter-weyl",
  ],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:16Z, \"Yes, add the note and open the PR\". The mass at q = 1 is 1, not 2^c: def:mass-identity divides by one loop value per component. The argument needs only a nonzero value." },
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "Text carried over from the retired conj:braid-boost-inertial-equivalence (owner card 2026-12-27, " +
        "bean qou-2k68). Route 1 probe: computations/probes/braid_boost_inertial_clock/ (PR 9402). Covariance " +
        "rigidity: QOU.Core.BoostCovarianceRigidity. Doubled Dirac datum: MathlibExt/DoubledDirac.lean " +
        "(dirac_sq, dirac_sq_smul; issue #20372). Cone-derived boosts: QOU.Core.AffineCausalityCone.",
    },
  ],
});
