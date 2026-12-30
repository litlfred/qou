import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observability-q-independent",
  proofs: ["prf:observability-q-independent"],
  renamedFrom: ["thm:observability-q-independent", "conj:observability-q-independent"],
  lean: {
    ref: "qou:QOU.ObservabilitySection.observable_section_independent",
    validation: "trivial",
  },
  authorNotes: [
    { kind: "caveat", date: "2026-12-27", body: "The Lean proof is `Iff.rfl`: `LayerHom L X Y` is defined as `X ⟶ Y` and does not depend on the layer `L`, so `Observable (D q₁) AdA` and `Observable (D q₂) AdA` are the same proposition. Marked trivial after a hand check of the RT-3 blind-audit flag (pass 56, P04), under the owner ruling of 2026-12-22; bean qou-da6d." },
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-naj0 (prove or refute)." },
    { kind: "status", date: "2026-12-25", body: "Promoted from conjecture to proposition on the owner's card (2026-12-25 17:32Z), scoped to a fixed base category. Lean: `QOU.ObservabilitySection.observable_section_independent`, which models the base category, the differential layer of a section and Ad(A) as one object of the category. Compiled EXIT=0 by a direct `lean` run against the Mathlib v4.24.0 olean cache." },
    { kind: "caveat", date: "2026-12-08", body: "No Lean declaration states this conjecture. `QOU.FluidDynamics.observability_q_independent` models no category, no Ad(A) and no differential d_q: its q-independence holds by definition of a constant function and its observability is a structure field, so it is not referenced here. The new declaration `QOU.ObservabilitySection.observable_section_independent` does model the category and the differential (2026-12-25)." },
  ],
  title:
    "Observability is a base property: $\\mathrm{Hom}(\\varnothing, \\mathrm{Ad}(A)) = 0$ is independent of the aether section",
  uses: ["def:aether-line-bundle"],
  cites: ["lusztig1989", "rosso1988", "andersen1992"],
  tags: [
    "observability",
    "q-independent",
    "base-property",
    "categorical",
  ],
});
