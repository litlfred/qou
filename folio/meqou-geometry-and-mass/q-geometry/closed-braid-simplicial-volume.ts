import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:closed-braid-simplicial-volume",
  title: "The simplicial volume of a closed braid: invariance, additivity and first values",
  lean: {
    ref: "qou:QOU.LinkCarrier.volume_values",
  },
  uses: ["thm:cusped-ideal-simplicial-norm"],
  proofs: ["prf:closed-braid-simplicial-volume"],
  cites: ["inoue-kabaya2010", "frigerio-moraschini2021"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-24",
      body: "Proved in Lean with standard axioms (issue #18700). Part 1 is `braidVol_markov`, part 2 `isRep_zero_nil` and `braidVol_two_strands`, part 3 `MathlibExt.LinkVolume.linkVol_join`, part 4 `MathlibExt.LinkVolume.borromean_linkVol`; `volume_values` collects them. The equality of this norm with the hyperbolic volume divided by $v_3$ for every hyperbolic link is cited in the remark after the statement and is not used.",
    },
  ],
  tags: ["simplicial-volume", "hyperbolic-volume", "closed-braid", "markov-moves", "borromean", "torus-link"],
});
