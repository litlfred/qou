import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-brunnian-unlinking",
  renamedFrom: ["prop:brunnian-property-of-borromean"],
  title: "Brunnian property of $\\mathcal{B}_3$: every two-component sub-link is the unlink",
  lean: {
    ref: "qou:QOU.KnotTheory.Brunnian.borromean_brunnian",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:milnor-triple-number"],
  proofs: ["prf:borromean-brunnian-unlinking"],
  cites: ["kawauchi1996", "dgkmsv2009"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_ln_bring_bloch_borromean_probe.py",
    witness:
      "computations/standard_model/ntable-ln-bring-bloch-borromean.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["tier:S", "borromean", "brunnian", "link-theory", "knot-complement", "topology"],
});
