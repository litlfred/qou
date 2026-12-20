import { remark } from "../../schema/builders";

/**
 * Derived properties of the isotope-word relation: distinct Jones
 * polynomials (knot-distinctness) and per-isotope independence of
 * ILP stability.
 */
export default remark({
  label: "rem:isotope-word-properties",
  title: "Isotopes have distinct traces and independent stability",
  interprets: "def:isotope-word",
  uses: ["def:isotope-word", "def:unstable-atom"],
  tags: [
    "isotope",
    "knot",
    "jones-polynomial",
    "stability",
    "categorical",
  ],
});
