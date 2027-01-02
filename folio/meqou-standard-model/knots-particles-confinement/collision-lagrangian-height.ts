import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collision-lagrangian-height",
  title: "The LP dual of reading 3 as a collision height",
  interprets: "prop:collision-no-metastability",
  uses: [
    "def:collision-transition",
    "prop:collision-gap-threshold",
    "prop:collision-no-metastability",
    "def:confined-particle",
    "meqou-geometry-and-mass:alg:collision-height-sdp-certificate",
    "prop:live-blocks-audible",
  ],
  computation: {
    engine: "python+mpmath",
    script: "computations/probes/collision_lagrangian_height_probe.py",
    witness: [
      "computations/probes/collision-lagrangian-height-probe.witness.json",
      "computations/probes/collision-tunnelling-landscape-probe.witness.json",
      "computations/probes/collision-two-particle-probe.witness.json",
    ],
    status: "verified",
  },
  tags: ["confinement", "collision", "lp-dual", "shadow-price", "legendre-transform", "negative-result"],
  authorNotes: [
    {
      kind: "note",
      body: "Owner guidance 2026-11-28 (owner-rulings ledger): only endpoints confined; confined states as local minima of the ILP/SDP; the collision may or may not cover the gap; derive mu from the LP dual (card). Values are model units at the corpus q (proton pin). The float LP is used only to locate the dual point; mu*, g* and the primal mixture are certified in mpmath. Furey 2018 (library/furey-2018-epjc-78-375, sec. 4.3) is a structural parallel only: one generation is the minimal left ideal Cl(6)v built by ladder operators, its colour singlets sit at occupation 0 and 3 and every path between them passes coloured states. Not cited as evidence. No link to the q-Navier-Stokes viscosity nu_q was found.",
    },
  ],
});
