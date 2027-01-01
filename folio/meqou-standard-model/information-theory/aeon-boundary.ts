import { definition } from "../../schema/builders";

export default definition({
  label: "def:aeon-boundary",
  defines: ["aeon-boundary", "horizon-approach"],
  title: "Boundary of an aeon",
  tags: [
    "aeon", "jet-horizon", "boundary",
    "big-bang", "cyclic-cosmology",
  ],
  lean: { ref: "qou:QOU.AeonInheritance.boundary",
    validation: "not_checked",
  },
  uses: [
    "def:aeon",
    "meqou-geometry-and-mass:def:big-bang-state",
    "def:cmb-boundary-datum",
  ],
  cites: ["penrose2010"],
});
