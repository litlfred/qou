import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:phase-transition-boundary",
  label: "rem:molecular-hbond-phase-transition",
  title:
    "Molecular phase transitions: the hydrogen-bond network as the boundary action",
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/hbond_categorical_action.py",
    witness: [
      "computations/hbond-categorical-action.witness.json",
    ],
  },
  uses: [
    "def:phase-transition-boundary",
    "prop:quantum-ideal-gas-law",
    "prop:symmetric-block-domain-weight",
    "def:covalent-bond-shared-trefoil",
    "prop:tetrahedral-hbond-directions",
    "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
    "thm:core-valence-koszul-hybridization-and-bond-angles",
    "meqou-geometry-and-mass:def:boltzmann-constant",
    "meqou-geometry-and-mass:def:quantum-temperature",
    "def:van-der-waals-hopf-channel",
    "prop:two-hydrogen-bond-factor",
  ],
  tags: [
    "phase-transition",
    "hydrogen-bond",
    "boiling-point",
    "latent-heat",
    "hbond-cohesion",
    "sp3-flip",
    "q-ideal-gas",
    "water",
  ],
});
