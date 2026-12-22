import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:observability-q-independent",
  proofs: ["prf:observability-q-independent-sketch"],
  renamedFrom: ["thm:observability-q-independent"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-naj0 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "No Lean declaration states this conjecture. `QOU.FluidDynamics.observability_q_independent` models no category, no Ad(A) and no differential d_q: its q-independence holds by definition of a constant function and its observability is a structure field, so it is not referenced here." },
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
