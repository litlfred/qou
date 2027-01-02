import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gg-hadron-datum-table",
  title:
    "Proper $\\gamma\\gamma$ photonic, single-hadron, and light-nuclei ($A = 1\\ldots 4$) datum atlas",
  uses: [
    "meqou-foundations:def:hecke-normal-form",
    "meqou-standard-model:def:photon",
    "meqou-standard-model:prop:borromean-two-photon-factorisation",
    "meqou-standard-model:rem:knot-particle-dictionary",
    "rem:particle-nf-table",
    "meqou-geometry-and-mass:prop:operator-selection-lp",
  ],
  interprets: "meqou-standard-model:prop:borromean-two-photon-factorisation",
  cites: ["codata2022", "ame2020"],
  computation: {
    engine: "mpmath",
    script: "computations/gg_hadron_datum_table.py",
    witness: "computations/gg-hadron-datum-table.witness.json",
    status: "verified",
  },
  tags: [
    "archimedean-bridge",
    "hecke",
    "normal-form",
    "gamma-gamma",
    "hadrons",
    "binding-energy",
    "appendix",
  ],
});
