import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-full-twist-braid-minimality",
  renamedFrom: ["prop:box-braid-irreducibility"],
  title: "Positive closed braids containing a full twist realise minimal braid index and crossing number",
  lean: {
    ref: "qou:QOU.MathlibExt.PL.GeomBraid.positive_fullTwist_minimal",
    validation: "leanok",
  },
  uses: ["def:polygonal-link-type", "prop:markov-theorem"],
  proofs: ["prf:positive-full-twist-braid-minimality"],
  cites: ["franks1987", "morton1986"],
  tags: ["braid-index", "crossing-number", "full-twist", "skein-relation", "torus-links"],
});
