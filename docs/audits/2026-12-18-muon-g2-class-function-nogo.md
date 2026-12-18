# Muon g − 2: the two remaining routes, and a class-function no-go for the electron

2026-12-18. Follow-up to `2026-12-18-muon-g2-word-artefacts.md`. Owner (verbatim): "have siblings
do any follwup". The two remaining routes were (1) the per-cup functional on a genuine braid
representation, and (2) a braid-breaking deformation whose coefficients are braid invariants.

Lean: `QOU/StandardModel/ElectronVertexClassFunctionNoGo.lean` (group-level; `lean -DautoImplicit=false`
exit 0, no sorry). Probes (exact sympy, TL₃ in its diagram basis, corpus a = q, b = 1, d = −[2]):
`computations/probes/muon_g2_2026_12_18/V5-percup-and-class-functions/`. No measured value is used.

## 1. Literature
- The conjugacy of eV and e in B₃ is elementary. The same identity in rings is `LeptonGFactorTree.lean`.
- Temperley–Lieb diagram basis: Goodman–de la Harpe–Jones, *Coxeter Graphs and Towers of Algebras* (1989).

## 2. Route 1: the per-cup functional κ on the genuine representation
Let κ be the sum of the coefficients of the one-cup diagrams e₀, e₁ in the TL₃ diagram basis. κ is not
a trace. With ε = 1 there is no small parameter, so the coupling has to come from the photon
dressing ½Σ_X[X,[X,V]] (A1's D4). Traces kill that dressing (A1′); κ does not.

| lepton word | c_κ = ½Σ_X κ(ℓ[X,[X,V]])/κ(ℓV) | q → 1 |
|---|---|---|
| e = σ₀σ₁σ₀ (and σ₁σ₀σ₁) | 0 | 0 |
| μ = σ₀⁴σ₁⁻¹ | rational in q | 1 |
| μ conjugated by σ₁ | a different rational function | 1 |
| τ = σ₀⁶σ₁⁻¹ | rational in q | 1 |

Result: negative. The electron gets no dressing term. The muon's value depends on its
representative, because κ is not conjugation-invariant. The result is not universal across leptons.

## 3. Route 2, and why it cannot work: the class-function no-go
In any group with the braid relation, σ₁⁻¹(eV)σ₁ = e (`electron_vertex_conj`). So every class function
f has f(eV) = f(e) (`classFunction_electron_vertex`). A deformation whose coefficients are braid
invariants, read through anything conjugation-invariant (every trace, every closure invariant),
therefore gives the electron no response at any order. Route 2 as posed is excluded.

## 4. What this leaves
A nonzero electron anomaly in qou needs one of these:
- a readout that is not a class function of the braid, so that it sees the open braid and not
  only its closure (a framed or open-strand invariant);
- a photon that does not act by multiplication in B₃ (for example, a fourth strand);
- a deformation that breaks the braid relation, which by `CupLineWordArtefacts` makes the
  coefficients depend on the word.

The muon is the reverse case. μV is not conjugate to μ (V lowers lk from 2 to 1), so class functions
do respond for the muon. Physics has a_e ≈ a_μ at one loop. This asymmetry is the linking-number
obstruction seen at the group level.
