import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-gamma-gamma-bond",
  title: "The ruled $\\gamma\\gamma$ bond in the slot-ratio charts",
  interprets: "prop:mtower-framed-colour-tower",
  uses: ["prop:mtower-framed-colour-tower", "prop:gamma-gamma-two-nucleon-tower-vertex"],
  tags: ["mass-tower", "gamma-gamma", "binding"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Evidence: `computations/probes/mtower/f2c_gg_bond_links_probe.out.txt` (front F2c). This remark records a result under the bond selection in force: the bond letters of the 2026-11-21 ruling (single-crossing letters superseded) and the 2026-11-25 card-1 cheapest-passing γγ selection (#9426) are unchanged. Owner, 2026-11-30: \"no approbal given yet -- changes to selection rule\". The revisit of the bond selection is open (front F2d, bean `qou-ales`); options are being computed side by side, with none adopted." },
  ],
});
