import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koide-ordering-bound",
  title: "In an increasing positive triple satisfying Koide's balance, the largest entry exceeds three and a half times the middle one",
  lean: { ref: "qou:QOU.StandardModel.N18N26N5TraceExtensivityAndFGOrderingAttack.n5_koide_forces_tau_over_mu_gt_49_over_4" },
  uses: ["prop:koide-balance-not-rational"],
  tags: ["koide", "inequality", "leptons"],
  proofs: ["prf:koide-ordering-bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers N18N26N5TraceExtensivityAndFGOrderingAttack (only the statement cited; the module's other readings are not part of this block). Strictly ordered commutative ring. Sorry-free, no measured value." },
  ],
});
