import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:quintic-gauss-sum-sqrt5",
  lean: {
    "ref": "qou:QOU.BringChiralCinquefoil.quintic_gauss_sum_statement"
  },
  title: "The quadratic Gauss sum of $\\mathbb{Z}_5$ is $+\\sqrt5$",
  cites: [
    "washington1997"
  ],
  proofs: [
    "prf:quintic-gauss-sum-sqrt5"
  ],
  tags: [
    "zeta5",
    "quintic",
    "sqrt5",
    "gauss-sum"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Item 3 of `prop:bring-trefoil-cinquefoil-channel` before the split of the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). `lean.ref` is `quintic_gauss_sum_statement`, conjoining `quintic_gauss_sum_eq_sqrt_five` and `quintic_gauss_sum_sq_eq_five`. The statement uses $\\mathbb{C}$ and `Real.sqrt`, so it sits on the archimedean side of the base-ring convention by construction."
    }
  ],
});
