import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nucleon-ordering-factorization-channels",
  interprets: "prop:nucleon-ordering-factorization",
  title: "Channel weights, crossing matrices and the search cost",
  uses: ["prop:nucleon-ordering-factorization", "thm:jones-markov-trace"],
  tags: ["wedderburn-artin", "transfer-matrix", "ordering"],
});
