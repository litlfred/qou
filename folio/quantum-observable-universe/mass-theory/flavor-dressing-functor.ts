import { definition } from "../../schema/builders";

export default definition({
  label: "def:flavor-dressing-functor",
  defines: ["flavor-dressing-functor"],
  lean: { ref: "qou:QOU.EightfoldWay.FlavorDressingFunctor",
    validation: "not_checked",
  },
  title: "Flavor dressing functor",
  tags: [
    "flavor",
    "dressing",
    "quark-mass",
    "categorical-functor",
    "substrate-derived",
  ],
  uses: [],
});
