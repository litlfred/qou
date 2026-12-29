import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-dilog-habiro-ring",
  interprets: "def:q-dilogarithm",
  lean: {
    ref: "qou:QOU.Core.ConcaveHermiteHadamardStagedCut.scLinearComb_squeeze",
  },
  title:
    "Native algebraic home of $\\mathrm{Li}_2^q$, the Schwarz–Christoffel polylogarithmic staircase, and concave chord-sum telescoping",
  tags: ["hopf-algebra", "dilogarithm", "habiro-ring", "q-series", "archimedean"],
  uses: [
    "def:q-dilogarithm",
    "def:habiro-ring",
  ],
  cites: [
    "habiro2004cyclotomic",
    "zagier-dilogarithm",
    "faddeev_kashaev1994",
    "murakami-murakami2001",
    "garoufalidis-le-2011",
    "jackson1910",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Enriched in W3-SC with the 3-step Schwarz–Christoffel / Bloch–Wigner / Jackson q-Beta staircase, global strict concavity of log(2 sin θ) on (0, π) unifying 4_1 and B_3 (`QOU/Core/ConcaveHermiteHadamardStagedCut.lean` + `QOU/Transcendental/BraidKnotOctonion/SchwarzChristoffelVolumeSqueeze.lean`), and the oscillatory contour distinction for 8_18 = W(3,4) (c_1 < 0).",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean squeeze declarations: `QOU.Core.ConcaveHermiteHadamardStagedCut.scLinearComb_squeeze` and `QOU.Knot.SchwarzChristoffelVolumeSqueeze`." },
  ],
});
