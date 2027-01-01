import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pentagon-uv-commutation",
  title:
    "Where the pentagon $q$ comes from: $\\widehat U \\widehat V = q\\,\\widehat V \\widehat U$ between adjacent jet levels",
  tags: [
    "pentagon",
    "quantum-dilogarithm",
    "quantum-torus",
    "jet-tower",
    "brane-tower",
  ],
  lean: {
    ref: "qou:MathlibExt.GradedQuantumTorus.volume_lifts",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:graded-quantum-torus-adjacent-level-lifts", "def:jet-degree-operator",
    "meqou-foundations:def:descent-involution",
    "meqou-geometry-and-mass:def:quantum-bloch-group",
    "prop:faddeev-kashaev-pentagon-quantum-plane",
    "lem:vhat-pair-commutation-trace",
  ],
  proofs: ["prf:pentagon-uv-commutation"],
  cites: ["kassel1995", "faddeev1994", "kashaev1997"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-g30z. Was prop:pentagon-uv-commutation; its wording and proof steps are in the fsh-guts Recycle Bin (retired-blocks/mass-archimedean-realisation/pentagon-uv-commutation-2026-12-27). Lean: `volume_lifts`, `scalar_lift`, `scalar_lift_forces` in `lean/MathlibExt/GradedQuantumTorus.lean`. Owner card 2026-12-27: \"Open it, merge when checks pass\".",
    },
  ],
});
