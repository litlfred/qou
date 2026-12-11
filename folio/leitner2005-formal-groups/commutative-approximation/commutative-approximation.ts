import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Commutative Approximation",
  label: "chap:commutative-approximation",
  sections: [
    section({
      title: "Overview",
      label: "sec:commutative-approximation-intro",
      blocks: [
        "commutative-approximation-intro",
      ],
    }),
    section({
      title: "The categories",
      label: "sec:the-categories",
      blocks: [
        "one-geometric",
        "one-geometric-remarks",
        "fg1",
        "fgl1",
        "spl1",
      ],
    }),
    section({
      title: "Constructing formal groups",
      label: "sec:constructing-formal-groups",
      blocks: [
        "construction-outline",
        "no-biderivation",
        "commutative-model",
        "commutative-model-proof",
        "tensor-decomposition",
        "skew-poisson",
        "skew-poisson-from-group",
        "skew-poisson-from-group-proof",
        "commutator-lemma",
        "commutator-lemma-proof",
        "strong-multiplicativity-descends",
        "s-polynomials-revisited",
        "weak-deformation-family",
        "weak-deformation-family-proof",
        "bialgebra-on-cx",
        "product-lemma",
        "product-lemma-proof",
        "identify-gc",
        "integration",
        "integration-proof",
      ],
    }),
    section({
      title: "Morphisms",
      label: "sec:morphisms",
      blocks: [
        "morphisms-intro",
        "change-of-coordinates",
        "change-of-coordinates-proof",
        "spl1-to-fg1",
        "spl1-to-fg1-proof",
        "fg1-to-spl1",
        "fg1-to-spl1-proof",
        "upper-triangular",
        "change-of-ordering",
      ],
    }),
    section({
      title: "The special linear group",
      label: "sec:special-linear-group",
      blocks: [
        "sl2-coordinates",
        "sl2-commutators",
      ],
    }),
  ],
});
