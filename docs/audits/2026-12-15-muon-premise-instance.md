# Can the muon premise get a concrete instance? (2026-12-15)

Thread "Build the muon premise instance". Owner: "can we make concrete instance."; "1 and 2";
"archimedian limit?   Vol(4_1) pre-archimedan"; "motivic approach?"; card "Yes: Bloch class +
restated premise". Bean qou-sd9s (and qou-3oqj for the intro label).

## Literature
Neumann–Zagier 1985 and Neumann 2004 (Bloch invariant of a cusped hyperbolic 3-manifold; for 4₁ it
is 2[e^{iπ/3}]); Suslin 1991 (Bloch group, K₃); Zagier, "The dilogarithm function" (Bloch–Wigner D,
Vol(4₁) = 2D(e^{iπ/3})); Goncharov (motivic dilogarithm: the Bloch class is the pre-archimedean
object, D its regulator); Andersen–Kashaev and Garoufalidis–Zagier (4₁ asymptotics: nonzero
one-loop term); Bonahon–Wong–Yang II, arXiv:2203.05730 (quantum invariants of the 4₁ monodromy
grow at the volume rate, at roots of unity).

## Why the intro and the scorecard disagreed
Intro row 24 called m_μ derived, citing thm:type-b-muon-equipartition-discharge. That theorem
proves ring identities for the Type-B pole counterterm δk; it does not touch
MuonLeptonRelation. The Type-B row's producer (computations/probes/type_b_higgs_pole_split_probe.py,
`_solve_q_with_type_b_pole`) still computes m_μ = m_e·Vol(4₁)/ħ_q² at a re-pinned q₀. Both muon
rows rest on the same unproved premise, so Conditional is correct.

## Every instance of MuonLeptonRelation
| route | result |
|---|---|
| m_μ := m_e·Vol/ħ² | the statement itself |
| measured m_μ | not allowed in a proof |
| ring mass of the muon word (def:mass-identity) | no: `ringRatio_le_one`, `level_one_ne_cal2` (MuonLevelRatio.lean) give R(q) ≤ 1 < Vol/ħ² for q > 1 |
| −∂_ħ log Z of the connector's 4₁ invariant | leading term only; one-loop term +7.3 % at q₀ |

## Direction 1 (preregistered probe, run once)
`computations/probes/muon_premise_instance/` (PREREG.md written before the run). Since q₀ solves
r_pe = 2X(q)F_Bor(q) − 12, the model's m_μ/m_e = (r_pe + 12)/(2F_Bor(q₀)) for every carrier X: the
carrier only moves q₀. Ring-mass carriers X_n = R/ħ^{2n}: n = 0 no root in (1, 3]; n = 1 gives
−9.2 %; n = 2 gives +43 %. Ruled out. (Vol/ħ² check: +2.11e-7, as on the scorecard.)

## Direction 2 (motivic, formalised)
Vol(4₁) is the archimedean readout of the Bloch class 2[ζ], ζ² − ζ + 1 = 0, which is ring-level
and already in B(F) (`fig8Class_mem_blochGroup`). `QOU/MassTheory/MuonBlochRelation.lean` restates
the premise as ħ_q²·μ = m_e·ι(2[ζ]) in a K-module and proves: any K-linear readout gives
MuonLeptonRelation (`toLeptonRelation`); the converse in M = K (`of_leptonRelation`);
non-vacuity. Block prop:muon-lepton-relation-pre-archimedean. lean-direct exit 0, sorry-free,
standard axioms.

## What stays open
Why the muon carries the Bloch class of its connector, with the factor ħ_q⁻². The muon stays
Conditional. The intro's "derived" label for m_μ is wrong (bean qou-3oqj).

## Follow-up (same day): cone-sum Bloch mass, and a derivation from def:mass-identity
Owner cards "Cone-sum Bloch mass, as a theorem"; owner "try B as well".

**A, proved.** `QOU/MassTheory/MuonConeBlochMass.lean`, block prop:muon-cone-bloch-mass. In
R[[p]], p = q⁻¹, the cone sum C = Σ_{γ∈ℕ²} p^{|γ|₁} = (Σpⁿ)² has coefficients n + 1 and satisfies
(1 − p)²C = 1. In any ring receiving R[[p]] with p ↦ q⁻¹ (a model: ℤ[[p]][p⁻¹], nontrivial),
μ_cone = C·m_e·ι(2[ζ]) satisfies the restated premise. The limit is q⁻¹-adic: no archimedean step.
What stays a hypothesis: m_μ = μ_cone.

**B, literature and corpus (no probe run, nothing to preregister).** Kashaev 1996 (Heisenberg
double: the canonical element satisfies the pentagon; the Drinfeld double's R-matrix is built
from it), Faddeev–Kashaev 1994 (quantum dilogarithm pentagon), Goncharov (quantum dilogarithm and
the classical five-term relation as its q → 1 limit), Baseilhac–Benedetti 2004/2007 (quantum
hyperbolic invariants from matrix dilogarithms), Suzuki (arXiv:1612.08262, universal quantum
invariant and colored ideal triangulations). Corpus: def:quantum-bloch-group (pentagon of
Φ_q(z) = Π(1 − q⁻ᵏz)⁻¹ as a q⁻¹-series), prop:faddeev-kashaev-pentagon-quantum-plane, and the
exact identity −log(x; q⁻¹)_∞ = Li₂^J(x)/ħ_q (2026-11-29 carrier-gap route 1).

Verdict. The only route in the corpus from a Frobenius–Hopf object (via its Heisenberg double)
to a dilogarithm lands on the *quantum* Bloch class: one Φ_q per tetrahedron, whose readout at
the 4₁ shapes is Q_J(q) = 2·Im Li₂^J(ζ₆). Its q → 1 specialisation is the classical class 2[ζ]
(algebraic), but its value at q₀ is Q_J, and m_μ/m_e = Q_J/ħ² was scored on 2026-12-07: +0.0186 %
with the same carrier in the proton pin (881× today's residual). So def:mass-identity, through
this route, derives the quantum relation, not μ_cone. Reaching μ_cone from it needs the classical
part of the class (q → 1) paired with the deformed factor ħ_q⁻² (q = q₀): a choice of which
pieces are specialised, i.e. the same mixing the conjecture already makes. B is therefore a
negative in scope (a): no corpus construction derives μ_cone from the mass identity. Not ruled
out: a Frobenius–Hopf object whose mass integrand yields the classical class directly.
