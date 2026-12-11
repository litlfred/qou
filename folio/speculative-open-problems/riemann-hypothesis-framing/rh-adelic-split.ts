import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-adelic-split",
  title: "The adelic split of ζ: the q-tower at the finite places, one cut at the real place",
  interprets: "conj:classical-riemann-hypothesis",
  uses: ["conj:classical-riemann-hypothesis", "rem:rh-kummer-padic-lim1"],
  cites: ["tate1967", "washington1997", "bost-connes1995"],
  tags: ["riemann-hypothesis", "adeles", "transcendental-strangulation", "located-cut", "divided-powers"],
});
