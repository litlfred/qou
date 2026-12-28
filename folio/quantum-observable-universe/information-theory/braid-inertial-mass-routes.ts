import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-inertial-mass-routes",
  title: "Routes to an independent inertial mass",
  interprets: "def:braid-inertial-mass",
  tags: ["mass-energy", "legendre-transform", "inertial-mass"],
  uses: [
    "def:braid-inertial-mass",
    "def:categorical-hamiltonian",
    "def:mass-identity",
    "def:information-speed-of-light",
    "def:categorical-dirac-operator",
    "def:contact-affine-chart",
    "prop:q-heat-kernel-peter-weyl",
  ],
  authorNotes: [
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
