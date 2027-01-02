import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:finite-bilateral-rothe",
  title: "The finite form of the triple product",
  lean: {
    ref: "qou:MathlibExt.JacobiTripleProduct.bilateral_rothe_gw_laurent",
    validation: "not_checked",
  },
  uses: [],
  cites: ["andrews1976", "gasper-rahman-2004"],
  proofs: ["prf:finite-bilateral-rothe"],
  tags: ["rothe-identity", "jacobi-triple-product", "q-binomial"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Stated on its own so that the q-Pochhammer monodromy does not rest on a later volume (owner card 2027-01-01). It is part 1, second display, of thm:mtower-jacobi-triple-product-rothe." },
  ],
});
