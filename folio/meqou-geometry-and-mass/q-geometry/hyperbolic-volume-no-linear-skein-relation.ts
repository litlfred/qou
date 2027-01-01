import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hyperbolic-volume-no-linear-skein-relation",
  renamedFrom: ["prop:no-skein-mass-relation"],
  title: "Hyperbolic link volume satisfies no non-trivial linear skein relation",
  lean: {
    ref: "qou:QOU.Experimental.no_skein_relation_volume"
  },
  uses: ["thm:figure-eight-complement", "meqou-foundations:thm:aether-parameter-exists"],
  proofs: ["prf:hyperbolic-volume-no-linear-skein-relation"],
  cites: ["lickorish1997", "thurston1978"],
  tags: ["hyperbolic-volume", "skein-relation", "figure-eight"],
});
