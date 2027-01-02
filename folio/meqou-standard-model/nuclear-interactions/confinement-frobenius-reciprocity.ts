import { identification } from "../../schema/builders";

export default identification({
  label: "ident:confinement-frobenius-reciprocity",
  uses: ["meqou-geometry-and-mass:prop:gram-inverse-active-pairing-under-stationarity", "meqou-geometry-and-mass:prop:confinement-operator-selection"],
  renamedFrom: ["prop:confinement-frobenius-reciprocity", "conj:confinement-frobenius-reciprocity"],
  title:
    "Confinement Frobenius reciprocity: bound-state observables as $G^{-1}$-weighted dual pairings",
  tags: [
    "frobenius-pairing",
    "frobenius-dual",
    "gram-matrix",
    "lp-duality",
    "shadow-price",
    "operator-selection",
    "bound-state",
    "reciprocity",
    "categorical-binding",
  ],
  cites: ["yekutieli2015", "kassel1995"],
  computation: {
    engine: "numpy",
    script: "computations/borromean-axial-coupling.py",
    witness: "computations/borromean-axial-coupling.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-16", body: "Split (owner card tap 2026-12-16T11:03Z, \"Yes, one draft math PR\", thread \"Add an Identification block kind\"; kind ruling 2026-12-15). The algebra, from stationarity to the boxed formula, is now prop:gram-inverse-active-pairing-under-stationarity and carries the Lean. What is left here is the reading that the physical expectation value in the bound state is the pairing of O with the primal optimum. The boxed form still needs stationarity, which the linear program does not supply." },
    { kind: "status", date: "2026-11-28", body: "The load-bearing hypothesis is stationarity x* = G⁻¹u* on the active set. For a linear program the primal x* and dual y* satisfy no such relation; it is the KKT condition of a quadratic objective ½xᵀGx. And ⟨O⟩_T is defined by the pairing, so \"reciprocity\" is a definition.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "caveat", date: "2026-11-24", body: "`2026-08-30-context-classes-hand-adjudicated.lean` inhabits `ConfinementFrobeniusReciprocityContext` with zero pairing and zero expectation (and notes `strong_duality` is carried as a field).", see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean" },
    { kind: "status", date: "2026-11-21", body: "`QOU.ParticleInteractions.confinement_frobenius_reciprocity` derives the master formula, the active-set characterisation and nonemptiness, sorry-free, from linearity, symmetry of $G^{-1}$ and stationarity ($x^* = G^{-1}u^*$ on the active set, zero off it). Stationarity is the open hypothesis: it is the optimality condition of a quadratic program, not of the operator-selection LP, whose optimality conditions are feasibility and complementary slackness." },
    { kind: "note", date: "2026-08-07", body: "**§7c base-ring note (archimedean specialisation).** The reciprocity statement carries ordering hypotheses on the confinement gap (`0 < …`) over `ℝ`. The Frobenius pairing itself is algebraic, but the positivity that makes it a *confinement* statement is an archimedean condition and is stated post-wall." },
  ],
});
