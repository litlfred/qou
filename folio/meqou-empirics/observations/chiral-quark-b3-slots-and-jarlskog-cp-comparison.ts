import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chiral-quark-b3-slots-and-jarlskog-cp-comparison",
  title:
    "Zero-parameter $85$-dps Cabibbo--Kobayashi--Maskawa and Jarlskog benchmarks under Bring $\\zeta_5$ plaquette holonomy and remaining vertex-amplitude premise",
  interprets: "meqou-standard-model:thm:chiral-quark-b3-slots-and-jarlskog-cp",
  uses: [
    "meqou-standard-model:thm:chiral-quark-b3-slots-and-jarlskog-cp",
    "meqou-standard-model:thm:garside-amphichirality-and-strong-cp-vanishing",
    "meqou-standard-model:thm:bring-genus-adams-cabling-three-generations",
  ],
  cites: [
    "cabibbo1963",
    "kobayashi-maskawa1973",
    "jarlskog1985",
    "pdg2024",
  ],
  tags: [
    "eightfold-way",
    "ckm-matrix",
    "jarlskog-invariant",
    "cp-violation",
    "benchmarks",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall3_chiral_b3_jarlskog_probe.py",
    witness:
      "computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "85-dps proton-pinned comparison boundary (`computations/eightfold_way/sm-wall3-chiral-b3-jarlskog.witness.json`, `q0Anchor = 'proton'`, `0` float64, `0` fitted parameters, `selected = 'none'`) for `thm:chiral-quark-b3-slots-and-jarlskog-cp`, keeping `ChiralB3BringCkmDerivationPremise` at `0` global instances.",
    },
  ],
});
