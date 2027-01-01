import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:universality",
  lean: { ref: "qou:QOU.FluidDynamics.UniversalityZeroDatum.zero_datum_not_divergent", validation: "not_checked" },
  title:
    "Universality of the critical exponent: dependence on $\\chi(A)$ alone",
  uses: [
    "conj:critical-exponent",
    "meqou-foundations:def:blowup-yekutieli",
  ],
  tags: [
    "universality",
    "critical-exponent",
    "euler-characteristic",
    "phase-transition",
    "renormalization",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 (relayed by swarm manager #2), verbatim option \"Universality (Recommended)\" (\"Limited to flows whose enstrophy diverges. The zero flow is given as the reason. Stays a conjecture.\"). Statement restricted to data whose enstrophy supremum diverges; the zero datum is the counterexample to the unrestricted statement (Lean QOU.FluidDynamics.UniversalityZeroDatum: zero_state_is_stationary, zero_datum_not_divergent). The Lean ref points at the counterexample; the conjecture itself is not proved. The former ref derived the conclusion from a class field. Bean qou-wcxu stays open." },
    { kind: "note", date: "2026-12-07", body: "Open; tracked by bean qou-wcxu (prove or refute)." },
    {
      kind: "refined-framing",
      date: "2026-11-28",
      body:
        "Relabelled from proposition to conjecture (owner Lean ruling 2026-11-28: only Lean with a human semantic equivalent counts as proved). The Lean derives the conclusion from a class field asserting it (alpha factors through the invariants), so nothing is proved. Content kept as a documented open item; label renamed from prop: to conj:.",
    },
  ],
});
