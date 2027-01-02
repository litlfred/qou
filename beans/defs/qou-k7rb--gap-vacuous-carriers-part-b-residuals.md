---
# qou-k7rb
$schema: bean/1.0.0
title: 'GAP: vacuous carriers part B — residuals after PR #8690'
status: todo
type: task
priority: normal
created_at: 2026-11-20T21:28:46Z
updated_at: 2027-01-02T16:42:28Z
parent: qou-dxbw
---

PR #8690 tied part-B carriers to corpus definitions where they exist. Open:

1. **HyperbolicVolumeBridge** — no manifold side: M is a bare type. Needs a combinatorial
   knot-complement type with canonical triangulations (4₁, 5₂ first).
2. **Kashaev.VolumeConjecture** — invariant and volume pinned only on 4₁ and 𝓑₃; needs a
   Kashaev-invariant definition from the R-matrix state sum.
3. **Topological mass terms** (TopologicalMassDecomposition, ArchimedeanMassFormula) — totalMass,
   baseline, exceptional are free reals; need trace norms on End(A_{n+1}) with the vortex γ as data.
   Norm equality itself open (qou-27ys).
4. **InstantonConnection** — needs Ad(P)-valued 2-forms on H, Webster Hodge star on Λ²H, YM
   integral minimised over the gauge orbit.
5. **TrefoilElectronMassConj** — T not tied to σ₀³ (HeckeElement 2 has no generators); port to
   OcneanuTrace.MarkovTrace.
6. Smaller: VacuumState (G_q not constructed), NonSelfIntersection (ambientDist not a metric),
   ObservationEnergy (𝔖_q undefined as a function of q).
7. **DiscreteVortexSpectrumContext** — main's #8180 repair (qou-klr1) leaves qInt a free field and
   classical_limit vacuous for q ≠ 1. Replace qInt with QInteger.qIntBalCl, require q > 1.
8. docs/audits/lean-vacuity-review-ledger.json entries for the changed files are sha-stale.

## 2026-11-21T04:33:19Z — which trace (owner prompt, PR #8726)

Items 3 and 5 were worded around a single trace. The corpus's mass functional is the two-term
Lagrangian trace tau(L) = tau(D^2) + tau(psi* D psi) (qou-7xl8), with tau the Jimbo quantum
trace = convention-D Markov trace. A real repair of TopologicalMassDecomposition and
TrefoilElectronMassConj must state both terms; the matter term for the electron is not formalised.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-dxbw`: old parent `qou-dx7g` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. Still present: HyperbolicVolumeBridge (Transcendental/BraidKnotOctonion/ManifoldVolumeBridge.lean:180, M a bare type), VolumeConjecture (two copies: mass-theory/kashaev-volume-conjecture.lean:66 and Transcendental/BraidKnotOctonion/Kashaev.lean:73), TopologicalMassDecomposition (LiftingDescent/TopologicalMass.lean:94), TrefoilElectronMassConj (Confinement/TrefoilCanonicalMassUnit.lean:196).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.

2027-01-02: item 2 is done on main (PR 21442, merge commit 977ee22ed3): QOU.VolumeConjecture has both sides defined; the old class is in the bin. Proved instances beyond the Borromean rings: qou-vcdf.



## 2027-01-02 16:42Z
Item 2 is done; PRs 21415 and 21442 are merged (reported by 'Clear stalled milestone items, part 1').
