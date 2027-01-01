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
  uses: ["meqou-foundations:def:categorical-invariant-hom-group", 
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
    "meqou-foundations:def:local-q-zeta-function",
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
