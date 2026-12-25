import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observability-q-independent",
  proofs: ["prf:observability-q-independent"],
  renamedFrom: ["thm:observability-q-independent", "conj:observability-q-independent"],
  lean: { ref: "qou:QOU.Core.ObservabilitySectionIndependent" },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved and restated as a proposition (bean qou-naj0). Owner card tap 20:20:57Z 2026-12-15, verbatim option \"Do both\" on \"Should I make the two small fixes I found among the remaining unclaimed rows?\" (thread \"Derive conjectures from braid relations\"); rebuilt on main 2026-12-25 on the owner card \"Rebuild both as ready PRs\". Lean `QOU.ObservabilitySection.hom_eq`, `observable_iff`: the section labels a category whose morphism spaces are those of C, so the statement holds by construction; that is its whole content, as the block says." },
    { kind: "caveat", date: "2026-12-08", body: "`QOU.FluidDynamics.observability_q_independent` models no category, no Ad(A) and no differential d_q: its q-independence holds by definition of a constant function and its observability is a structure field, so it is not referenced here." },
  ],
  title:
    "Observability is a base property: $\\mathrm{Hom}(\\mathbf{1}, \\mathrm{Ad}(A)) = 0$ is independent of the aether section",
  uses: ["def:aether-line-bundle"],
  cites: ["lusztig1989", "rosso1988", "andersen1992"],
  tags: [
    "observability",
    "q-independent",
    "base-property",
    "categorical",
  ],
});
