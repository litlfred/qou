import { prose } from "../../schema/builders";

export default prose({
  label: "prose:intro-math-highlights",
  title: "Results for mathematicians",
  uses: ["conj:fibre-polynomial-growth"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". The rank-two highlight is derived given named choice N46 (conj:fibre-polynomial-growth), with no q. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R4." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21902 (QOU.StandardModel.N69N28N47ActiveNTableClosureBridge; witness computations/standard_model/n69-n28-n47-active-ntable-closure-bridge.witness.json): N69 H_3 3-param average & F_8 char-2 separation from N23, N28 SU_q(2) vs SU_q(1,1) isotropy dichotomy & Holst/N32 lock, N47 D-simplex d=3a & 27/8 FCC ratio, and N18(1) vacuum passivity E < 0 iff 1 < q. Vol 1 prose kept strictly particle-free." },
  ],
});
