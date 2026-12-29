import { proof } from "../../schema/builders";

export default proof({
  of: "prop:fundamental-strand-degree",
  label: "prf:fundamental-strand-degree",
  title: "Proof of the degree and rank of a fundamental strand",
  lean: { ref: "qou:MathlibExt.FundamentalStrand.degree_and_rank", validation: "leanok" },
  uses: ["prop:fundamental-strand-degree", "def:fundamental-object", "prop:transcription-fibre-rank-two"],
  cites: ["zhang1998", "stephenson-zhang1997"],
});
