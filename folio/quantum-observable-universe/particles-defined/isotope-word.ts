import { definition } from "../../schema/builders";

export default definition({
  label: "def:isotope-word",
  defines: ["isotope-word"],
  title: "Isotopes: atom words with a fixed proton block",
  lean: { ref: "qou:QOU.BraidsAndKnots.IsotopeWord.isIsotope",
    validation: "leanok",
  },
  uses: [
    "def:atom-word",
  ],
  cites: [],
  tags: [
    "isotope",
    "knot",
    "proton-block",
    "neutron-block",
    "categorical",
  ],
});
