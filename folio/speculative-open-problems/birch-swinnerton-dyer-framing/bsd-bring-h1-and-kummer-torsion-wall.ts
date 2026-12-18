import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bsd-bring-h1-and-kummer-torsion-wall",
  title: "Division-free commutative-ring rank-zero collapse and Kummer torsion blindness to free Mordell--Weil rank",
  lean: {
    ref: "qou:BraidKnotOctonion.KummerObstruction.not_detects_kummer",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires BraidKnotOctonion.KummerObstruction (addMonoidHom_zmod_eq_zero, not_detects_kummer, bring_level_four_invisible), QOU.Observations.QBirchSwinnertonDyer (sorry-free [CommRing R] division-free carrier: ord_zero_iff_rank_zero, full_bsd_rank0, descartes_qou_rank_zero_bsd_collapse; beans qou-d1td, cj118, PR #10078), and QOU.BringsSurface.BringH1Standard.",
    },
  ],
  uses: [
    "sec:bsd-framing-intro",
    "rem:rh-cech-patching",
    "quantum-observable-universe:def:categorical-mordell-weil",
    "quantum-observable-universe:prop:bring-frobenius-traces",
  ],
  cites: ["tate1974"],
  tags: ["birch-swinnerton-dyer", "kummer-obstruction", "commring", "brings-surface", "rung-2b"],
});
