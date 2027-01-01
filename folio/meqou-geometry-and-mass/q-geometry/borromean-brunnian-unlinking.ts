import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-brunnian-unlinking",
  title: "Brunnian property of the Borromean closed braid $(\\sigma_0 \\sigma_1^{-1})^3$",
  lean: {
    ref: "qou:QOU.KnotTheory.Brunnian.borromean_brunnian",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:braid-closure"],
  proofs: ["prf:borromean-brunnian-unlinking"],
  cites: ["kawauchi1996", "dgkmsv2009"],
  tags: ["borromean", "brunnian", "link-theory", "topology"],
});
