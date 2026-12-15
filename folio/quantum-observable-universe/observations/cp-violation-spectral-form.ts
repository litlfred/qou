import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-hjs8: what proves, refutes or supersedes this conjecture.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **FALSE (falsifiability clause); VACUOUS-LEAN.** `CPViolationSpectralForm` takes physicalDeltaCP free, satisfied by deltaCP itself. The ratio χ_(1ⁿ)/χ_(n) depends on the braid, not its closure: the unknot (amphicheiral) as σ₁ ∈ B₂ has ratio −q⁻², with imaginary part ½ at q = 1 + i (`unknot_braid_deltaCP`), contradicting \"amphicheiral ⇒ δ_CP = 0\". The phase difference is −2·writhe, not the crossing number. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
  ],
  label: "conj:cp-violation-spectral-form",
  title:
    "$\\delta_{\\mathrm{CP}}$ as imaginary part of the alternating-block character",
  lean: {
    ref: "qou:QOU.Observations.CPViolationSpectralForm",
    validation: "not_checked",
  },
  uses: [
    "prop:pauli-factor-wedderburn",
    "sec:cp-violation-evidence",
    "prop:mirror-conjugation-unit-circle",
  ],
  tags: [
    "cp-violation",
    "delta-cp",
    "imaginary-character",
    "alternating-block",
    "complex-substrate",
    "ckm-phase",
  ],
});
