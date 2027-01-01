import { definition } from "../../schema/builders";

export default definition({
  label: "def:cmb-boundary-datum",
  defines: ["cmb-boundary-datum"],
  title: "CMB as boundary datum of a big bang state",
  tags: [
    "cmb", "boundary-datum", "jet-horizon",
    "big-bang-state", "aeon", "degree-one",
  ],
  lean: { ref: "qou:QOU.CMBBoundaryDatum",
    validation: "leanok",
  },
  uses: ["def:aeon", "meqou-geometry-and-mass:def:big-bang-state"],
});
