import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qou-axioms-physical-reading",
  interprets: "def:quantum-observable-universe",
  title: "Physical reading of the observable-universe conditions",
  tags: [
    "quantum",
    "observable",
    "category-theory",
    "rigidity",
    "duality",
    "antiparticle",
    "motivation",
  ],
  uses: ["def:quantum-observable-universe", "rem:yekutieli-stokes", "def:quantum-universe", "def:fundamental-object", "def:strand-degree", "def:rigid-monoidal-category", "def:snake-identity", "prop:objects-with-duals", "def:categorical-time", "prop:left-trace-equals-right-trace", "def:frobenius-pairing", "prop:fundamental-strand-degree"],
});
