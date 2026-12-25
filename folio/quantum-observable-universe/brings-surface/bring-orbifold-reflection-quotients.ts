import { proposition } from "../../schema/builders";

/**
 * The quotients B/(H x <c>) of Bring's surface by the subgroups that contain the
 * central reflection.
 */
export default proposition({
  label: "prop:bring-orbifold-reflection-quotients",
  title: "The reflecting quotients of Bring's surface",
  lean: { ref: "qou:QOU.Brings.ReflectingQuotients.reflecting_quotient_signature" },
  uses: ["prop:bring-orbifold-signatures", "prop:bring-reflection-parity"],
  proofs: ["prf:bring-orbifold-reflection-quotients"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Bean `qou-a56g`. `QOU/BringsSurface/BringReflectingQuotients.lean` proves the signature for every subgroup $H$ of $S_5$, from the 240 triangles of the $(2,4,5)$ triangulation; the probe `computations/probes/bring_orbifold_signatures_probe.py` is no longer an input. The block was a remark until then.",
    },
  ],
  tags: ["brings-surface", "orbifold", "reflection", "quotients"],
});
