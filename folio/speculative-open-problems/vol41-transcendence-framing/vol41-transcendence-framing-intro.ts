import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:vol41-transcendence-intro",
  uses: [
    "rem:rh-braid-period-conjecture",
    "quantum-observable-universe:thm:staged-surreal-lawvere-cuts",
    "quantum-observable-universe:conj:kashaev-volume-conjecture",
  ],
  cites: ["leitner2026", "calegari-dimitrov-tang2024", "andersen-hansen2006", "kashaev1997"],
  tags: ["vol41", "transcendence", "periods", "bloch-group"],
});
