import { prose } from "../../schema/builders";

export default prose({
  label: "prose:cr-structure-lorentzian-lift",
  uses: [
    "meqou-foundations:rem:rieffel-metric-quotient-faithfulness",
    "meqou-foundations:ex:rieffel-quotient-temperley-lieb",
    "meqou-geometry-and-mass:prop:gram-degeneracy-blocks-connes",
  ],
  cites: [
    "nurowski-trautman2002",
    "lewandowski-nurowski-tafel1990",
    "fefferman1976",
    "lee1986",
    "leibniz-clarke1717",
    "earman1989",
    "barbour-bertotti1982",
    "rieffel1999",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-23",
      body:
        "The horizontal invariance of the CR condition under $d_q$ is formalised in " +
        "`QOU.QuantumObservableUniverse.QExteriorCR.dq_cr_iff`.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body:
        "Stop 3 of the three-stop Leibniz relational spine (bean qou-wywz), cross-referencing " +
        "Gap 4A's canonical Fefferman–Lee circle-bundle SL_4 Sylvester inertia `(3, 1, 0)` and " +
        "Sparling–Graham null-fibre vacuum obstruction `Ric(K, K) = 1/2 ≠ 0` " +
        "(`QOU.GravitySpacetime.FeffermanLorentzianHorizonEntropy`, bean qou-3ucg), while " +
        "keeping dynamical Einstein perturbation equations explicitly conjectural.",
    },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-6 integration of PR #21949 (QOU.Gravity.KerrFrameDraggingISCOAndPenroseExtractionBridge; " +
        "witness kerr-frame-dragging-isco-and-penrose-extraction.witness.json): exact BPT ISCO " +
        "polynomial and universal Novikov-Thorne identity 3 r_ISCO (1 - eta)^2 = 3 r_ISCO - 2 " +
        "(3.77% -> 5.72% -> 42.26%), Christodoulou-Ruffini Penrose extraction ceiling 29.29%, " +
        "and Schiff polar-orbit precession matching Gravity Probe B (-0.11 sigma geodetic, " +
        "-0.26 sigma frame-dragging) plus LAGEOS/LARES; F26 (G_N) remains explicitly open.",
    },
  ],
});
