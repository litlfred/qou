import { definition } from "../../schema/builders";

export default definition({
  label: "def:higgs-pair-scale",
  renamedFrom: ["conj:higgs-pair-scale"],
  title: "The Higgs pair on strand sets, with the left--right stage at its condensation energy",
  lean: {
    ref: "qou:QOU.StandardModel.HiggsPairOnStrandSets.HiggsPairScalePremise",
    validation: "not_checked",
  },
  uses: [
    "meqou-standard-model:def:standard-model",
    "meqou-foundations:prop:split-bundle-ladder-pair-operators",
    "meqou-foundations:prop:swap-symmetric-quartic-flat-direction",
    "meqou-foundations:prop:split-bundle-block-neutral-projector",
    "meqou-foundations:prop:split-bundle-reflection-single-norm",
    "def:majorana-condensate-scale",
    "meqou-standard-model:def:higgs-bidoublet-vacuum",
    "meqou-foundations:prop:transcription-fibre-rank-two",
  ],
  cites: ["hall-harigaya2018", "hall-harigaya2019"],
  tracking: ["qou-hgpr"],
  tags: ["electroweak", "left-right", "higgs", "weinberg-angle", "open-problem"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> definition: the statement is a choice of the model. The Lean class is kept as the formal statement of the choice and has no instance. No number changed. The vanishing of the self-coupling is its proved consequence (`self_coupling_vanishes`). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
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
