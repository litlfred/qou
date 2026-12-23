import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cell-depth-truncation",
  title: "Proof of the cell-depth truncation statements",
  uses: ["prop:cell-depth-truncation"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean.** `stratum_eq_zero_of_gt`, `tower_stable`, `tower_total` and `kstar_eq_of_max_in_supp` (items 1–4, for an arbitrary depth function on a finite index set, with the vanishing derived from the definition of the support rather than assumed), and `phiTrunc_succ_ne`, `no_stable_phi_tower`, `witness_hyp` (item 5) in the sibling file. Items 1–4 on the Hecke algebra itself are `cell_depth_truncation_hecke` (2026-12-22), and `cell_depth_truncation` states all five items. That $a$ is the $a$-function of the Kazhdan–Lusztig cells is cited [Kazhdan–Lusztig 1979] and was checked exactly for $n\\le5$ (issue #8094). Sorry-free, lean-direct exit 0. $\\blacksquare$" },
  ],
});
