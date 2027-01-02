import { remark } from "../../schema/builders";

/**
 * Status of the three candidate routes to a gravitational coupling
 * (owner choices C, D, E on issue #10362, 2026-11-29): Fefferman
 * Einstein–Hilbert / CR Yamabe, spectral-action induced gravity, and
 * Jacobson horizon thermodynamics via the entropy pole.
 */
export default remark({
  label: "rem:gravitational-coupling-routes",
  title: "Routes to a gravitational coupling",
  interprets: "conj:gravitational-coupling-fefferman",
  lean: {
    ref: "qou:QOU.GravitySpacetime.horizontalCurvatureWeight_eq_one_iff",
  },
  uses: [
    "conj:gravitational-coupling-fefferman",
    "thm:generic-gravity-planck-and-koszul-supertrace-pullback",
    "meqou-foundations:def:q-yang-mills-levi",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-geometry-and-mass:def:gravitational-constant",
    "conj:lqg-entropy-qdim-partition-pole",
    "meqou-foundations:rem:archimedean-realisations",
    "meqou-geometry-and-mass:prose:cr-structure-lorentzian-lift",
  ],
  cites: [
    "lee1986",
    "chamseddine-connes-1997",
    "jacobson1995",
    "domagala-lewandowski-2004",
    "meissner2004",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): its Lean sibling proves existence and uniqueness | of the entropy-pole Lean sibling | whose Lean sibling proves the scaling and first-variation algebra. Lean also proves the pseudo-conformal weight count of Route 1 ... It also proves the facts about $G_q$" },
    {
      kind: "note",
      date: "2026-11-29",
      body: "The value $s_\\star(q_0) \\approx 1.3108$ was computed with mpmath (30 dps) from the definitions `qouPunctureQDim` and `qouCasimir` in `lqg-entropy-qdim-partition-pole.lean`, by solving $Z_1(s) = 1$. Lee's constant factor relating the Fefferman and Webster scalar curvatures is not quoted here; check it against \\cite{lee1986} before writing Route 1 as a theorem.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21936 (QOU.Gravity.StandardSirenAndGravitationalWaveDampingBridge; witness computations/standard_model/standard-siren-and-gw-damping.witness.json): D = 4 flux conservation d_L^GW = d_L^EM, GW170817 VLBI-lifted H_0 = 68.9 (+0.32 sigma Planck), optical-clock running Planck-mass friction |alpha_M| < 5.47e-7 (4.3 decades sharper than LISA/ET), and GWTC-3 graviton-mass clearance (F26 remains strictly OPEN).",
    },
  ],
  tags: ["gravity", "newton-constant", "fefferman-metric", "spectral-action", "horizon-thermodynamics", "scope"],
});
