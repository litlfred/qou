import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-component-seifert-orbital-and-spin-stats",
  title:
    "Proof of direct braid-word Seifert orbital readout, Chebyshev " +
    "eigenvalues, and Reshetikhin–Turaev spin–statistics",
  of: "thm:two-component-seifert-orbital-and-spin-stats",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats.two_component_seifert_orbital_and_spin_stats_complete",
    validation: "leanok",
  },
  uses: ["thm:two-component-seifert-orbital-and-spin-stats"],
  cites: [
    "kassel2008",
    "bennequin1983",
    "seifert1935",
    "reshetikhin-turaev1990",
    "kassel1995",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Parts 2 and 4 rewritten for the narrowed items 2 and 4 (owner card 2027-01-01). Bean qou-cj90.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Companion proof narrative for QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats, including the explicit scope comparison between two-strand T(2,k) component parity, raw permutation sign (-1)^{s-r}, and matter-spinor ribbon twist (-1)^{m_matter}.",
    },
  ],
  citedSteps: [{ cite: "kassel1995" }],
});
