import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:first-step-causal-glide-and-spiroid-opening",
  title: "Universal first-step causal glide and $q$-spiroid opening",
  tags: [
    "formal-group",
    "aether-parameter",
    "burau-representation",
    "spiroid",
    "causal-cone",
  ],
  proofs: ["prf:first-step-causal-glide-and-spiroid-opening"],
  lean: {
    ref: "qou:QOU.Core.CausalGlideAndSpiroidOpening.universal_first_step_causal_glide_and_spiroid_opening",
    validation: "leanok",
  },
  uses: [
    "def:aether-parameter",
    "prop:aether-parameter-formal-group",
    "def:q-step",
    "def:quantum-planck-constant",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "Formalized over generic `[CommRing R]` / `[IsDomain R]` / strictly ordered commutative rings `[CommRing L] [LinearOrder L] [IsStrictOrderedRing L]` in `QOU/Core/CausalGlideAndSpiroidOpening.lean` (`0 sorry`, `0` custom axioms, `0` `ℝ` imports, `0` `field_simp`). Downstream fluid-dynamics specialization of `chiralBurauStep` appears in `prop:relational-quantum-pressure-gradient`.",
    },
  ],
});
