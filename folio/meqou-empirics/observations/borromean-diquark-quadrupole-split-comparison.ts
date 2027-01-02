import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-diquark-quadrupole-split-comparison",
  title:
    "Opposite-sign strong diquark and charge-quadrupole nucleon splitting, free-neutron $Q_{\\beta^-}$, and discharge boundary of the nucleon mass-split scale",
  interprets: "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
  uses: [
    "meqou-standard-model:prop:borromean-diquark-quadrupole-split",
    "meqou-standard-model:prop:neutron-proton-isospin-two-row-em-bridge",
    "rem:neutron-proton-cottingham-kms-comparison",
  ],
  cites: ["borsanyi-et-al-2015", "cottingham1963", "codata2022"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/borromean_diquark_quadrupole_split_probe.py",
    witness:
      "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "hecke-algebra",
    "isospin",
    "diquark",
    "quadrupole",
    "beta-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "85-dps proton-anchored comparison witness (`computations/probes/borromean-diquark-quadrupole-split-probe.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64) packaging the conditional hypothesis `BorromeanDiquarkQuadrupoleSplitClass` (`QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean` and `ident:borromean-diquark-quadrupole-split`) and the conditional `NucleonSplitScale` discharge theorem `nucleonSplitScale_of_borromeanDiquarkQuadrupole` for bean `qou-5p2n`: `Delta m_strong = +1.37109 MeV`, `Delta m_quad = -0.06970 MeV`, `Delta m_np = 1.30140 MeV` (`+0.6235%` vs CODATA 2022, cutting the `-1.333%` U-1 scale residual by `2.14x`), `m_n = 939.57349 MeV` (`+8.58 ppm` vs `-18.35 ppm`), and free-neutron `Q_beta = 0.79040 MeV` (`+1.0308%` vs `-2.204%`).",
    },
  ],
});
