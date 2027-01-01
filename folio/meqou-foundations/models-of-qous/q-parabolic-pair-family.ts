import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-parabolic-pair-family",
  renamedFrom: ["prop:parabolic-pair-family"],
  title: "The parabolic $q$-integer pair family $P_N = [N]_q[N+1]_q$",
  lean: { ref: "qou:QOU.EightfoldWay.ParabolicPairFamily.parabolic_pair_family" },
  uses: ["prop:meson-qcg-fusion-identity"],
  cites: ["kassel1995"],
  tags: ["algebra", "quantum-integers", "hecke-algebra", "commutative-ring"],
});
