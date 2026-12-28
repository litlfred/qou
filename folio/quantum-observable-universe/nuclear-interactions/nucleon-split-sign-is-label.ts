import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-split-sign-is-label",
  title: "The sign of the sector-mass split is the choice of the line that carries the down quark",
  lean: { ref: "qou:QOU.Nuclear.NPSplittingSign.nucleon_split_sign_every_item" },
  proofs: ["prf:nucleon-split-sign-is-label"],
  uses: ["def:sector-labelled-mass", "def:down-quark", "prop:nucleon-word-sector-trace"],
  tags: ["neutron", "proton", "mass-split", "sign"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.NPSplittingSign.nucleon_split_sign_every_item (QOU/Nuclear/NucleonSplitSignEveryItem.lean); before, it named np_sign_gammaGamma only. Part (c) is now for the trace 1 + tr V^3 of the nucleon word itself. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NPSplittingSign.np_sign_gammaGamma` with `split_pos_iff_swapped` (b, c), `labelled_split_eq`, `splitFactor_flip`, `nucleonWeightSum_flip`, `deltaWeightSum_flip` (a). The Lean label `o = false` is d on the line K = q, the owner ruling of 2026-12-05 (`np_pos_under_ruling`)." },
  ],
});
