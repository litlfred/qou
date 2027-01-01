import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-stokes-unimodular",
  renamedFrom: ["meqou-annexes:prop:fivetwo-stokes-unimodular"],
  lean: {
    ref: "qou:QCalculus.FiveTwoStokesQSeries.fiveTwo_stokes_all_orders",
    validation: "not_checked",
  },
  title:
    "The $5_2$ Stokes matrices are integral, unimodular and mutually inverse under transposition, and $\\det W_m(q) = 2$",
  tags: [
    "five-two",
    "stokes-matrix",
    "unimodular",
    "stokes-sandwich",
    "resurgence",
  ],
  uses: ["prop:fivetwo-dt-spectrum-split"],
  cites: [
    "garoufalidis-gu-marino2023peacock",
    "fantini-wheeler2024",
    "faddeev_kashaev1994",
    "andersen-kashaev2014",
    "dimofte-gaiotto-gukov2013",
    "dimofte-gaiotto-gukov2014",
    "gueritaud2006",
    "agol2011",
    "porti1997",
    "dubois2005",
    "ohtsuki-takata-2015",
    "garoufalidis-zagier2023",
    "garoufalidis-zagier-2024",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "**Proved to all orders in $q$, for the formulas of the source.** `lean.ref` is " +
        "`fiveTwo_stokes_all_orders` in `QCalculus/FiveTwoStokesSource.lean` (standard axioms " +
        "only). It contains GGM Theorem 11 for $m \\ge -1$ (determinant) and $m \\ge 0$ " +
        "(orthogonality), integrality, $\\det S^\\pm(q) = 1$, $(S^+)^T S^- = I$ and the " +
        "constant terms. The recursions are in `FiveTwoStokesQSeries.lean`, the pairing in " +
        "`FiveTwoStokesDeterminant.lean`, and the duality for equations of any order over any " +
        "commutative ring in `MathlibExt/QDifferenceDuality.lean`. The notes of 2026-08-19 and " +
        "2026-11-28 below describe the earlier statement at $q^0$; its theorem " +
        "`fiveTwo_stokes_unimodular`, with the columns of $W_{-1}$ reversed and determinant " +
        "$-2$, stays in `QOU/Nuclear/FiveTwoStokesMatrixIdentities.lean`.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "**Primary literature chain and claim boundaries (`docs/audits/2026-11-28-torsion-reeb-stokes-evidence-and-relevancy.md`).** Gu\u00e9ritaud (2006, \u00a79--10) and Agol (2011, Theorem 3.2 / Proposition 4.1) construct canonical layered/veering ideal triangulations from Farey/splitting words (`RL` for $5_2$, `m015` after fold); Faddeev and Kashaev (1994, \u00a72--3) and Andersen and Kashaev (2014, Proposition 3, Theorem 4, Theorem 5 on $(S^3, 4_1)$ and $(S^3, 5_2)$) realise Pachner $2$--$3$ invariance of the state-integral partition function via the quantum dilogarithm pentagon; Dimofte, Gaiotto, and Gukov (2013, \u00a74.1--4.3; 2014, \u00a73--4) supply the symplectic $Sp(2N, \\mathbb{Z})$ gluing and rotated $3$d index $I_M(m,e;q)$ from which `QOU.Nuclear.StokesIndexCount52` reads off the $q^0$ Stokes entries $4, -3, -9$; Porti (1997, Ch. 3--4), Dubois (2005, Theorem 7.1), Ohtsuki and Takata (2015, Theorem 1.1), and Garoufalidis and Zagier (2023, \u00a72.3; 2024, Part I \u00a74--6) identify the $1$-loop saddle prefactor with adjoint Reidemeister torsion $\\tau_{\\mathrm{Ad}}$ up to roots of unity. **Claim boundary:** in Lean (`FiveTwoStokes.lean` and `StokesIndexCount52.lean`), unimodularity and index factorisation are proved at $q^0$ (and inversion through $q^3$); the all-orders block-to-index identity for $5_2$ remains numerical ($40$ digits, `2026-11-28-fivetwo-stokes-from-3d-index.md`).",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Original wording: heading \"Why these are Lean-provable\"; \"are checked numerically in the sandwich compute and are not formalised here.\"" },
    {
      kind: "status",
      date: "2026-08-19",
      body:
        "**Proved sorry-free** — Lean namespace `QOU.QBeta.FiveTwoStokes`: " +
        "`Splus0_det`, `Sminus0_det` ($= 1$), " +
        "`Splus0_transpose_mul_Sminus0` (the inversion relation), " +
        "`Wminus1_0_det` ($= -2$; the four bundled as " +
        "`fiveTwo_stokes_unimodular`, the block's `lean.ref`) with " +
        "`Wminus1_0_det_abs`, and `inversion_coeff0` through " +
        "`inversion_coeff3` carrying the relation to the first four orders in " +
        "$q$. All finite decidable identities about concrete matrices — no " +
        "analysis. The file promotes to theorems the numerical K1/K2/K3 " +
        "checks of `computations/probes/qbeta_g3_5two_stokes_sandwich.py`.",
    },
    {
      kind: "caveat",
      date: "2026-08-19",
      body:
        "**Leading order, not all orders.** The all-orders statements — " +
        "$\\det S^{\\pm}(q) = 1$ as an identity of $q$-series, and Stokes " +
        "integrality of the full sandwich — are checked numerically in the " +
        "sandwich compute and are **not** formalised. What is proved is the " +
        "$q^{0}$ instance, plus the inversion relation at the first four " +
        "orders.",
    },
    {
      kind: "refined-framing",
      date: "2026-08-19",
      body:
        "The $W_{-1}$ determinant is $-2$, not $+2$, and the sign is the " +
        "point. $W_{-1}(0)$ carries denominators of $6$ from the $c$-slot " +
        "subtraction, so it lives over $\\mathbb{Q}$ and the honest value is " +
        "$-2$; an earlier framing assumed a fitted integer $+2$. Recorded in " +
        "the block body rather than silently corrected, since the " +
        "\"$\\det \\pm 2$ phenomenon\" is cited elsewhere and a reader " +
        "meeting it should know which sign the derivation actually gives.",
    },
    {
      kind: "note",
      date: "2026-08-19",
      body:
        "The inversion relation constrains the chirality pair without " +
        "collapsing it: transposition is not the chirality involution " +
        "$\\tau$, so `prop:fivetwo-dt-spectrum-split` is not in tension with " +
        "it — the ordered pair of off-diagonal constants stays genuinely " +
        "ordered. Stated in the block body because \"the two blocks are " +
        "mutually inverse\" reads at first like it should trivialise the " +
        "split.",
    },
  ],
});
