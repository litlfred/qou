import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-invariant-hom-group",
  renamedFrom: ["def:categorical-mordell-weil"],
  defines: ["categorical-mordell-weil"],
  title: "Categorical invariant Hom-group in a quantum observable universe",
  lean: {
    ref: "qou:QOU.CategoricalMordellWeil",
    validation: "not_checked",
  },
  uses: ["def:quantum-observable-universe", "def:local-q-zeta-function"],
  cites: ["tate1974"],
  tags: ["elliptic-curve", "l-function", "hom-group", "localisation-kernel", "categorical", "fibre-functor"],
});
