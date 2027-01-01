import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:higgs-pair-scale",
  title: "The left--right stage begins where the Higgs self-coupling vanishes",
  lean: {
    ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.HiggsPairScalePremise",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:split-bundle-ladder-pair-operators",
    "meqou-foundations:prop:swap-symmetric-quartic-flat-direction",
    "meqou-foundations:prop:split-bundle-block-neutral-projector",
    "meqou-foundations:prop:split-bundle-reflection-single-norm",
    "conj:majorana-condensate-scale",
    "meqou-standard-model:def:higgs-bidoublet-vacuum",
    "meqou-foundations:prop:transcription-fibre-rank-two",
  ],
  cites: ["hall-harigaya2018", "hall-harigaya2019"],
  tracking: ["qou-hgpr"],
  tags: ["electroweak", "left-right", "higgs", "weinberg-angle", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Owner card tap 2026-12-28 05:54Z, option 'Yes, open a draft PR' (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg5QGa16pNZMYTkKmMgUnXLp): the assumed exchange symmetry is replaced by SO(10) broken by the colour-free condensate.",
    },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Owner card tap 2026-12-28 04:51Z, option 'Yes, open a draft PR' (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgViLtUhsoHfXNVRao88YJ4o). Tracked by bean qou-hgpr. Lean: class `HiggsPairScalePremise`, no instance, with the proved consequence `self_coupling_vanishes`.",
    },
  ],
});
