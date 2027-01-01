import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hyperbolic-volume-no-linear-skein-relation",
  title: "Proof of prop:hyperbolic-volume-no-linear-skein-relation",
  proves: "prop:hyperbolic-volume-no-linear-skein-relation",
  tags: ["hyperbolic-volume", "skein-relation", "figure-eight"],
  lean: { ref: "qou:QOU.Experimental.no_skein_relation_volume" },
  cites: ["thurston1978"],
  uses: ["prop:hyperbolic-volume-no-linear-skein-relation", "meqou-foundations:prop:markov-theorem", "thm:figure-eight-complement"],
});
