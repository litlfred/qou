import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hyperbolic-volume-no-linear-skein-relation",
  title: "Hyperbolic link volume satisfies no non-trivial linear skein relation",
  lean: {
    ref: "qou:QOU.Experimental.no_skein_relation_volume",
    validation: "leanok",
  },
  uses: ["thm:figure-eight-complement"],
  proofs: ["prf:hyperbolic-volume-no-linear-skein-relation"],
  cites: ["lickorish1997", "thurston1978"],
  tags: ["hyperbolic-volume", "skein-relation", "figure-eight"],
});
