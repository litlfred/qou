import { definition } from "../../schema/builders";

export default definition({
  label: "def:atom-word",
  defines: ["atom-word", "atom", "branch-link"],
  title: "Atom word via Gröbner normal form, and its branch links",
  lean: { ref: "qou:QOU.BraidKnot.AtomWord",
    validation: "leanok",
  },
  uses: ["def:confinement-level", "lem:pn-crossing-trace-average"],
  cites: [],
  tags: [
    "atom",
    "hecke-word",
    "branch-link",
    "groebner-normal-form",
    "block-decomposition",
    "categorical",
  ],
});
