# Conservation of the stress-energy endomorphism T_q (Bianchi route for the Einstein −½)

2026-12-01. Owner ruling (owner-rulings row 2026-12-01, "Derive the Einstein trace-reversal
coefficient −½ rather than choose it"), verbatim card answer: *"Bianchi route (Rec.),Keep N26 meanwhile
(Rec.),Try Palatini = tr(q·R_∫)"*. Task from the M_tower lead: establish a categorical ∇·T_q = 0 from
the gauge equation d_∇⋆_qF = ⋆_qJ and the transport equation D_∇ψ = 0, the categorical analogue of
Noether / diffeomorphism invariance. First check what the corpus defines T_q as. Formalise first (#10604).
Coordinated with F14, who does the Bianchi identity for R_∫.

## 0. Pre-registration (committed before any Lean)

**Questions.**

- Q1. Does the corpus define T_q, as a formula or as a variational derivative with a stated parametrisation
  of δ∫_A?
- Q2. Does the corpus define a divergence ∇·T for T ∈ End(A)?
- Q3. Given an invariance hypothesis on the gauge+matter action, do the gauge and transport equations
  imply conservation?
- Q4. Given conservation and a Bianchi-type identity, is c = −½ forced in R_∫ + c·tr(R_∫)·id = T_q?

**What will be proved, and the decision rule.**

- (N) An abstract Noether lemma. Variations of (∫_A, ∇, ψ) live in modules M_∫, M_∇, M_ψ. The
  gauge+matter action has partial variations dS_∫, dS_∇, dS_ψ. T_q is defined by dS_∫(X) = ⟨T_q, X⟩ for
  a pairing ⟨·,·⟩. A Lie algebra 𝔤 of symmetries acts by ρ_∫, ρ_∇, ρ_ψ. Invariance means
  dS_∫∘ρ_∫ + dS_∇∘ρ_∇ + dS_ψ∘ρ_ψ = 0. On shell, the gauge and transport equations are dS_∇ = 0 and
  dS_ψ = 0. Conclusion: ⟨T_q, ρ_∫ξ⟩ = 0 for every ξ ∈ 𝔤. This is the weak form of ∇·T_q = 0.
- (F) A forcing lemma. From R − c·τ(R)·1 = T (in the c of this lemma, the Einstein form has
  c = ½), conservation, and a Bianchi-type identity ⟨R, ρξ⟩ = ½·τ(R)·⟨1, ρξ⟩: c = ½ if and only if some
  ξ has τ(R)·⟨1, ρξ⟩ ≠ 0. Otherwise c is left free.
- (O) An obstruction lemma: with the trace pairing on End(A), a commutator generator X = YZ − ZY has
  ⟨1, X⟩ = tr(X) = 0.

**Decision rule.** Every lemma is reported as proved or not proved. Each premise the categorical
setting does not supply (the definition of T_q, the symmetry action, the pairing, the Bianchi identity)
is named. Nothing is adopted. If T_q turns out underdefined, that is the finding.
