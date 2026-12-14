import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vacuum-ring-sqrt-q",
  title: "The vacuum ring contains a unit square root of $q$",
  lean: { ref: "qou:QOU.Observations.VacuumRingSqrtQ" },
  uses: ["cor:vacuum-ring"],
  tags: ["vacuum-ring", "conjecture", "inertia"],
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Tracked by bean qou-6fmd: what proves, refutes or supersedes this conjecture. Owner, 2026-12-12: state the premise \"scalars of the vacuum ring include u with u² = q\" as a conjecture. Lean class `VacuumRingSqrtQ`, no instance, over a generic commutative ring; the instantiation at End(𝟙_C) is not compiled in the sandbox (category-theory oleans absent). It supplies the u of ChainSymbolPremise in KinematicInertiaEquivalence.lean (PR 13827, issue 13826); with it the one-strand chain mass equals u times the shell inertia." },
  ],
});
