import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:atom-knot-exists",
  title: "Existence of the atom-knot for any (Z, N)",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.AtomKnot.exists",
    validation: "not_checked",
  },
  uses: [
    "def:atom-knot",
    "def:borromean-baryon",
    "def:atomic-braid",
  ],
  tags: ["existence", "atom-knot", "borromean"],
});
