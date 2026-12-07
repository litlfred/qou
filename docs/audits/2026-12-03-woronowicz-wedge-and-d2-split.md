# A candidate ∧_q from the Hecke braiding, and what it says about the D² split (2026-12-03)

Leads 2 and 3 of the discrete-analog literature survey (owner chose to pursue
them). Lean: `QOU/Core/WoronowiczHeckeWedge.lean` (four theorems, sorry-free, generic field; lean-direct exit 0 with -DautoImplicit=false, axioms propext/Classical.choice/Quot.sound only).
No content block is changed.

## 1. What was missing
`variational-equations-proof.md` says a degree n-1 q-correction to the gauge
field equation "would come from the failure of `∧_q` to be graded commutative,
and `∧_q` is not defined in this setting". `prop:qou-canonical-action` uses
`F ∧_q ⋆_q F` without defining either symbol.

## 2. The construction (Woronowicz; Beggs-Majid)
For a bicovariant first-order calculus Ω¹ on a Hopf algebra, Woronowicz defines
Ω² = Ω¹ ⊗_A Ω¹ / ker(id - σ_W), with σ_W the calculus's braiding
(Woronowicz 1989, Commun. Math. Phys. 122, 125, doi 10.1007/BF01221411 (from memory, check before citing);
Beggs-Majid, *Quantum Riemannian Geometry*, Springer 2020,
doi 10.1007/978-3-030-30294-8, from memory). If the braiding is of Hecke type,
σ² = (q - q⁻¹)σ + 1, then σ_W = q⁻¹σ has eigenvalues 1 and -q⁻², and Ω² is the
image of the q-antisymmetriser P = [2]_q⁻¹ (q - σ).

Proved in Lean, in any R-algebra over a field (read E = End(Ω¹ ⊗ Ω¹)):
- P² = P (needs [2]_q ≠ 0);
- σP = Pσ = -q⁻¹ P (needs q ≠ 0);
- at q = 1, P = (1 - σ)/2.

So the defect the variational proof asks about has an exact form: swapping two
1-forms under ∧_q multiplies by -q⁻¹, not -1.

## 3. What this does and does not settle
- It defines ∧_q only if Ω¹ ⊗ Ω¹ carries a Hecke braiding. That is not shown
  for the categorical action's Ω¹. The corpus's braiding acts on V ⊗ V of the
  fibre; identifying it with the calculus braiding is a named choice.
- The q-correction question is then about ⋆_q, not ∧_q. In Beggs-Majid the
  Hodge star is fixed by ∫ α ∧ ⋆β = ⟨α, β⟩ for a quantum metric g; the pairing
  is symmetric when g is "quantum symmetric" (∧(g) = 0). With such a g the
  variation δ∫F ∧ ⋆F gives 2∫δF ∧ ⋆F and no extra degree n-1 term. Without it,
  the antisymmetric part of the pairing is the correction. Both are open here:
  no ⋆_q and no metric are constructed.
- Gravity label (survey lead 3). The spectral action (Chamseddine-Connes 1997,
  doi 10.1007/s002200050126) puts scalar curvature in the a₂ heat coefficient
  of D², through Lichnerowicz D² = ∇*∇ + R/4 + (Clifford) F. QOU's
  D = q⁻¹∇ + ℏ_q ι_ξ∇ has no Clifford action, so the R/4 term has no
  counterpart. In Beggs-Majid, Ricci is a contraction of the Riemann curvature
  through a lift i: Ω² → Ω¹ ⊗ Ω¹, and the lift is a choice. So even with ∧_q
  defined, reading q·R_∫ as gravity stays a named choice (N28), as the
  action-terms review already says.

## 4. Suggested next step (not started)
Decide whether the calculus braiding on Ω¹ ⊗ Ω¹ is the Hecke generator σ. If
yes, state it as a Lean class carrying that content (no instance), then
check graded Leibniz d(α ∧ β) = dα ∧ β + (-1)^k α ∧ dβ for the image of P.
