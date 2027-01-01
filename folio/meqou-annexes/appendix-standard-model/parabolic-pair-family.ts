import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:parabolic-pair-family",
  title: "One family for the α_EM tree factor and the kaon-pion core: P_N = [N]_q[N+1]_q",
  lean: { ref: "qou:QOU.EightfoldWay.ParabolicPairFamily.parabolic_pair_family" },
  uses: ["meqou-foundations:prop:q-parabolic-pair-family", "meqou-foundations:prop:meson-qcg-fusion-identity"],
  cites: ["kassel1995"],
  tags: ["standard-model", "alpha-em", "meson", "quantum-integers", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.ParabolicPairFamily.parabolic_pair_family. Axioms propext, Classical.choice, Quot.sound at most. Issue #21134." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 4). Covers ParabolicPairFamily. The index N is selected, not derived: N = 9 for the α_EM tree and N = 3 for the kaon-pion core. No relation between 9 and 3 is proved. Sorry-free; CommRing R with q a unit (CharZero only for the injectivity of the classical value)." },
  ],
});
