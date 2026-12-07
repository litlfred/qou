import { simulator } from "../../schema/builders";

export default simulator({
  label: "sim:braid-closure",
  title: "Closed braid in the solid torus: components, period and rotor geometry",
  html: "simulators/braid_closure.html",
  uses: ["prop:braid-closure-geometry"],
  tags: ["braid-closure", "interactive", "permutation", "seifert-surface"],
  defaultView: {
    name: "default",
    title: "Proton lift word (11 letters, B_3)",
    params: { word: "s0 s1^-1 s0 s1^-1 s0 s1^-1 s0 s0 s1 s0 s0" },
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body: "Front F7, owner paste rows P14/P15. The page computes the strand permutation, the components, the lcm period and the Seifert count in integers; floating point is used only to draw. It claims no density, scale, prior or fit (review: `docs/audits/2026-11-30-braid-closure-dartboard-review.md`).",
    },
  ],
});
