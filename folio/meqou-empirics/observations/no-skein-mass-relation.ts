import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-skein-mass-relation",
  title: "A volume-proportional mass obeys no skein relation",
  uses: ["meqou-geometry-and-mass:prop:hyperbolic-volume-no-linear-skein-relation", "meqou-foundations:thm:aether-parameter-exists"],
  cites: ["lickorish1997", "thurston1978"],
  proofs: ["prf:skein-mass-relation"],
  lean: { ref: "qou:QOU.Experimental.no_skein_relation_volume" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Split out of rem:skein-mass-relation so that its proof prf:skein-mass-relation attaches to a result (owner card tap 2026-12-26 07:41Z, \"Make it a proposition\"). Statement unchanged from the remark's first paragraph, with the hypothesis $(a, b) \\neq (0, 0)$ that the proof and the Lean use.",
    },
  ],
});
