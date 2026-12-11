import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-mordell-weil",
  defines: ["categorical-mordell-weil"],
  lean: {
    ref: "qou:QOU.CategoricalMordellWeil",
    validation: "not_checked",
  },
  title:
    "Invariant Hom-group, finite-place Euler product, and monoidal localisation kernel",
  uses: [
    "speculative-open-problems:conj:tannaka-krein-isomorphism",
    "prop:descartes-elliptic-curve",
    "speculative-open-problems:def:local-q-zeta-function",
  ],
  tags: [
    "elliptic-curve",
    "l-function",
    "hom-group",
    "localisation-kernel",
    "categorical",
    "fibre-functor",
  ],
  cites: ["tate1974"],
});
