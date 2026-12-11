# Pre-registration: is the categorical gravity term tr(q·R_∫) the Palatini four-form?

2026-12-01, front F12 (epic qou-mfx2). Owner, relayed by the M_tower lead (~18:42Z): *"can we derive
it?"*; ruling: keep N26 (`Choice.PalatiniAction4D`) and test whether the gravity term
∫_A tr_A(q·R_∫) of `prop:qou-canonical-action` / `prop:variational-equations` equals, or reduces to
in a central frame, the Palatini four-form ½ ε_{abcd} e^a ∧ e^b ∧ R^{cd}. Written before any check.

## Objects, as the corpus defines them
- R_∫ ∈ End_C(A): `(id_A ⊗ ∫_A) ∘ F_{∇_∫}`, the curvature of the connection
  `∇_∫(a) = ∫_A(a₍₁₎) ⊗ a₍₂₎ − a ⊗ 1` built from the Frobenius form (categorical-action-notation).
- Gravity term: `∫_A tr_A(q·R_∫)`, a scalar `1 → 1` (qou-canonical-action).
- Palatini four-form: needs a frame e^a (a 1-form valued in a rank-4 module with a volume form ε)
  and a curvature R^{cd} valued in its antisymmetric square.

## Outcomes (decided before checking)
- **D (derivable):** the corpus's axioms produce a rank-4 frame and an ε, and tr_A(R_∫) equals the
  Palatini density with no added identification. Then Lean the equality.
- **C (choice):** the two agree only after an identification that the axioms do not supply (a frame,
  the rank 4, or tr_A R_∫ ↔ the scalar curvature). Then report the identification as a named choice.
- **R (refuted):** the corpus states a case where the two must differ.

## Checks
1. Does any axiom of `def:quantum-universe` / `def:quantum-observable-universe` supply a frame
   or a rank-4 module with ε? (grep the definitions; read rank statements.)
2. Is there a Lean object for R_∫ to state an equality about? (grep `lean/QOU`.)
3. The derivable part on the Palatini side: in frame components, the Palatini density is a fixed
   multiple of the scalar curvature (Lean, from `palatini_contraction`).
4. Any corpus statement evaluating R_∫ in a model where the scalar curvature is known.
