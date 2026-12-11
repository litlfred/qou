import { conjecture } from "../../schema/builders";

/**
 * Palindromicity of the NF histogram characterises orbital type.
 */
export default conjecture({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; EMPIRICAL-IN-STATEMENT.** `PalindromicityOrbitalType Z` has a free `histogram` field, so any Z is inhabited (instance for Z = 2). \"Occupied sub-shells are s-type\" is aufbau data, which turns the statement into \"palindromic iff Z ≤ 4\"; evidence is Z ≤ 6. The quotient-atom NF in H_{Z+1} is not defined in Lean for Z ≥ 3, so it cannot yet be stated precisely. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:palindromicity-orbital-type",
  title: "Palindromicity and orbital type",
  lean: { ref: "qou:QOU.Observations.PalindromicityOrbitalType",
    validation: "not_checked",
  },
  uses: ["conj:shell-closure-nf-term-count"],
  cites: ["iwahori1964", "jones1987"],
  tags: [
    "tier:E",
    "normal-form",
    "palindromicity",
    "orbital-type",
    "poincare-duality",
  ],
});
