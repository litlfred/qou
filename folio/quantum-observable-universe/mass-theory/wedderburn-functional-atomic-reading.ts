import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wedderburn-functional-atomic-reading",
  title: "The three-invariant Wedderburn functional read as an atomic mass",
  interprets: "thm:wedderburn-mass-formula",
  tags: ["wedderburn", "mass-formula", "atomic-mass", "naming"],
  uses: [
    "thm:wedderburn-mass-formula",
    "def:atomic-braid",
    "def:categorical-proton",
    "def:categorical-neutron",
    "conj:binding-scale-catalan",
    "prop:frobenius-s-classification",
    "cor:commutative-chirality-vanishes",
    "def:atomic-mass-gb-nf",
  ],
});
