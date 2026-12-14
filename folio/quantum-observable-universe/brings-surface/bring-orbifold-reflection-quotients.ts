import { remark } from "../../schema/builders";

/**
 * The non-orientable quotients B/(H x <c>) of Bring's surface: a computed table,
 * consistency-checked in Lean, not derived.
 */
export default remark({
  label: "rem:bring-orbifold-reflection-quotients",
  title: "The reflecting quotients of Bring's surface",
  interprets: "prop:bring-orbifold-signatures",
  lean: {
    ref: "qou:QOU.Brings.OrbifoldSignatures.orbifold_rh_refl",
    sorryFree: true,
    validation: "not_checked",
  },
  uses: ["prop:bring-orbifold-signatures", "prop:bring-reflection-parity"],
  cites: ["thurston1978"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:bring-orbifold-signatures` (items (ii) and half of (iii)) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The table `sigRefl` comes from `computations/probes/bring_orbifold_signatures_probe.py`; `BringOrbifoldSignatures.lean` checks it for consistency (`orbifold_rh_refl`, `boundary_iff_reflection`, `underlying_surfaces`, `full_quotient_is_triangle`) but does not derive it.",
    },
  ],
  tags: ["brings-surface", "orbifold", "reflection", "computed"],
});
