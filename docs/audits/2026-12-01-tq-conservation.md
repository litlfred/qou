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

## 1. Results

Lean: [`QOU/Gravity/StressEnergyConservation.lean`](../../folio/quantum-observable-universe/lean/QOU/Gravity/StressEnergyConservation.lean)
(`scripts/lean-verify.sh` exit 0, sorry-free).

**Q1. T_q is underdefined: this is the main finding.**
- `prop:variational-equations` says T_q is "constructed from the gauge and matter terms", and the proof says
  it "collects the ∫_A-dependence of the gauge and matter terms". No formula is given.
- In Lean, `QOU.Core.VariationalEquationsContext.T_q` is an abstract field.
- A variational derivative needs a parametrisation of δ∫_A. ∫_A is a functional A → 1, so a variation lives
  in A^∨, while R_∫ and T_q live in End(A).
- It also needs a pairing that turns δS/δ∫_A into an element of End(A). Neither is fixed.
- The gauge term's ∫_A-dependence runs through ⋆_q and ∧_q, which are not defined; the proof of
  `prop:variational-equations` says ∧_q "is not defined in this setting".

**Q2. No divergence on End(A) is defined.** So ∇·T_q = 0 has no meaning in the corpus as it stands. The
weak (Noether) form below replaces it: T_q pairs to zero with every infinitesimal symmetry.

**Q3. Conditional yes** (`noether_weak_conservation`). Conservation follows from the gauge and transport
equations given three premises the corpus does not supply:
- (P1) a definition of T_q as the ∫-variation through a pairing;
- (P2) a symmetry algebra 𝔤 acting on (∫_A, ∇, ψ) that leaves the gauge+matter action invariant (the
  "diffeomorphism" analogue);
- (P3) the identification of the gauge and transport equations with the vanishing of the ∇- and
  ψ-variations. This is the corpus's own derivation, so it is not new.

`noether_off_shell` shows the equations are needed: off shell, ⟨T, ρξ⟩ = −(dS_∇ + dS_ψ)(ρξ).

**Q4. Conditional, and possibly empty.** With conservation and a Bianchi-type identity
⟨R, X⟩ = ½·τ(R)·⟨1, X⟩ (premise P4, F14's front), `trace_reversal_constraint` gives (½ − c)·τ(R)·⟨1, X⟩ = 0
for every generator. `trace_reversal_forced` then gives c = ½ if some generator has τ(R)·⟨1, X⟩ ≠ 0.
`trace_reversal_free_of_zero` gives that every c is consistent if none has.
- τ(R_∫) = tr(R_∫) is a single scalar. So the forcing rests entirely on ⟨1, X⟩ for the symmetry generators,
  together with τ(R) ≠ 0.
- With the trace pairing, ⟨1, X⟩ = tr X. A commutator generator has trace 0
  (`commutator_pairs_trivially_with_one`).
- So if the symmetry generators are traceless, the Bianchi route forces nothing about c. This is the
  categorical form of the classical caveat that the contracted Bianchi argument fixes −½ only "wherever R
  is not constant": here tr(R_∫) is constant by construction.

**Verdict.**
- Conservation of T_q cannot be established in the corpus as written, because T_q and the divergence are
  undefined. In weak form it holds conditionally on (P1)–(P3).
- The Bianchi route then derives −½ only under (P4) and the existence of a symmetry generator with
  tr(R_∫)·⟨1, X⟩ ≠ 0. The obstruction lemma shows that traceless (commutator) generators give no constraint.
- Nothing is adopted. N26 (Choice.PalatiniAction4D) stays registered.

**Relation to F14 (#10781, `QOU/Gravity/EinsteinBianchiHalf.lean`).** F14 proves the same forcing in
derivation form: δ is linear on End(A) and δ(t·1) = d(t)·1. In F14's sign, `categorical_half_add_c` gives
(½ + c)·d(tr R) = 0, and `inner_derivation_blind` gives [X, R + c·t·1] = [X, R]. The lemmas here are the dual,
pairing form. Both reach the same obstruction: everything needs a symmetry that moves scalars, i.e. ⟨1, X⟩ ≠ 0,
equivalently an outer derivation with d ≠ 0 on scalars. The corpus defines no such derivation. The
conservation proved here (`noether_weak_conservation`) is along the abstract symmetry action ρ_∫, which the
corpus does not supply. It discharges F14's δT_q = 0 only for a δ in the image of ρ_∫, and such a δ is useful
only if it is outer.
