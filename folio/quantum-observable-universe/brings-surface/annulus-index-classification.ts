import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:annulus-index-classification",
  title: "Classification of two-component links with an unknotted component by the orientation-annulus index",
  tags: ["generation", "two-component-link", "annulus", "torus-link", "three-braid"],
  uses: ["def:orientation-annulus-index"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.annulusIndex_classification", validation: "not_checked" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Proved in Lean without hypotheses (issue #20066): `QOU.MathlibExt.PL.GeomBraid.annulusIndex_classification`, from `annulusIndex_iff` for links with an unknotted component, `annulusIndex_threeBraid` for closed braids on three strands, `annulusIndex_values` for the three values, `annulusIndex_whitehead` and `not_isSplit_whitehead` for the Whitehead link. The former hypotheses are `exists_twist_of_boundsAnnulus` (H1), `boundsAnnulus_antiparallel` (H2) and `boundsAnnulus_parallel_iff` (H3).",
      see: "https://github.com/litlfred/qou/issues/20066",
    },
  ],
});
