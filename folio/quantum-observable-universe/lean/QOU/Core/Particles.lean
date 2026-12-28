import QOU.Core.SubstrateParameter

/-!
# §4–§5  Reeb Decomposition, Particles, q-Deformed Operators

Reeb decomposition `α = α_H + θ ∧ ι_ξ α`, eigenforms of the q-Laplacian (particles),
fermions, bosons, and the q-deformed operators (exterior derivative,
Lie bracket, connection, Reeb vector field, Reeb flow, torsion leaves).
-/


namespace QOU

/-! ## §4  Reeb Decomposition, Particles, Fermions, Bosons -/

/-- **Reeb decomposition** of a differential form on a CR manifold.
    LaTeX: `\label{def:reeb-decomposition}` -/
structure ReebDecomposition (M : Type*) where
  /-- The total form (abstract representative). -/
  total : M → ℝ
  /-- Horizontal component `α_H` satisfying `ι_ξ α_H = 0`. -/
  horizontal : M → ℝ
  /-- Vertical component `α_V = θ ∧ ι_ξ α`. -/
  vertical : M → ℝ
  /-- Decomposition identity: `total = horizontal + vertical`. -/
  decomp : ∀ (p : M), total p = horizontal p + vertical p

/-- A form is **purely horizontal** iff its vertical component vanishes. -/
def ReebDecomposition.isPurelyHorizontal {M : Type*}
    (rd : ReebDecomposition M) : Prop :=
  ∀ (p : M), rd.vertical p = 0

/-- **Particle**: a non-zero eigenform of the q-Laplacian, `Δ_q α = λ α`.
    LaTeX: `\label{def:q-harmonic-form}` -/
structure QEigenform (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The eigenvalue `λ`. -/
  eigenvalue : ℝ
  /-- The eigenform equation: `Δ_q α = λ α`. -/
  q_laplacian_eq : ∀ (p : M), q_laplacian p = eigenvalue * total p
  /-- The form is not zero. -/
  nontrivial : ∃ (p : M), total p ≠ 0

/-- **q-Harmonic form**: a form in the kernel of `Δ_q`. -/
structure QHarmonicForm (M : Type*) extends ReebDecomposition M where
  /-- The q-Laplacian value `Δ_q(α)` at each point. -/
  q_laplacian : M → ℝ
  /-- The q-Laplacian vanishes: `Δ_q α = 0`. -/
  q_laplacian_vanishes : ∀ (p : M), q_laplacian p = 0

/-- A non-zero q-harmonic form is a particle with eigenvalue `0`. -/
def QHarmonicForm.toQEigenform {M : Type*} (ω : QHarmonicForm M) (h : ∃ (p : M), ω.total p ≠ 0) :
    QEigenform M where
  toReebDecomposition := ω.toReebDecomposition
  q_laplacian := ω.q_laplacian
  eigenvalue := 0
  q_laplacian_eq p := by rw [ω.q_laplacian_vanishes p, zero_mul]
  nontrivial := h

/-- **Fermion**: a particle with a non-trivial component of non-zero
    torus weight.
    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.
    LaTeX: `\label{def:fermion}` -/
structure Fermion (M : Type*) extends QEigenform M where
  /-- The non-zero-weight component is non-trivial: `wt_{≠0} α ≠ 0`. -/
  vertical_nontrivial : ∃ (p : M), vertical p ≠ 0

/-- **Boson**: a particle that is `T`-invariant (weight zero).
    The paper's definition (`def:fermion-boson-decomposition`) uses the weight
    split `wt₀`, `wt_{≠0}`; this record carries it through the two-component
    `ReebDecomposition` interface, reading `horizontal` as the weight-zero part
    and `vertical` as the non-zero-weight part.
    LaTeX: `\label{def:boson}` -/
structure Boson (M : Type*) extends QEigenform M where
  /-- The non-zero-weight component vanishes: `wt_{≠0} α = 0`. -/
  purely_horizontal : ∀ (p : M), vertical p = 0

/-- A boson's total form equals its horizontal component. -/
theorem total_eq_horizontal {M : Type*} (b : Boson M) (p : M) :
    b.total p = b.horizontal p := by
  have h := b.decomp p
  rw [b.purely_horizontal p, add_zero] at h
  exact h

/-! ## §5  q-Deformed Operators -/

/-- **q-Deformed exterior derivative**: `d_q α = q⁻¹ dα + (1 − q⁻¹) θ ∧ L_ξ α`.
    LaTeX: `\label{def:q-ext-deriv}` -/
noncomputable def qExtDeriv {M : Type*} (sp : ArchimedeanAetherField M)
    (d_alpha : M → ℝ) (lieDerivReeb : M → ℝ) (theta : M → ℝ) (p : M) : ℝ :=
  (sp.field p)⁻¹ * d_alpha p +
    (1 - (sp.field p)⁻¹) * (theta p * lieDerivReeb p)

/-- **q-Deformed Lie bracket**.
    LaTeX: `\label{def:q-lie-bracket}` -/
noncomputable def qLieBracket {M : Type*} (sp : ArchimedeanAetherField M)
    (bracket_VW : M → ℝ) (thetaV_LxiW : M → ℝ) (thetaW_LxiV : M → ℝ)
    (p : M) : ℝ :=
  (sp.field p)⁻¹ * bracket_VW p +
    (1 - (sp.field p)⁻¹) * (thetaV_LxiW p - thetaW_LxiV p)

/-- **q-Deformed connection**: `A_q = q⁻¹ A + (1 − q⁻¹) ι_ξ A · θ`.
    LaTeX: `\label{def:q-connection}` -/
noncomputable def qConnection {M : Type*} (sp : ArchimedeanAetherField M)
    (connA : M → ℝ) (iotaXiA : M → ℝ) (theta : M → ℝ) (p : M) : ℝ :=
  (sp.field p)⁻¹ * connA p +
    (1 - (sp.field p)⁻¹) * (iotaXiA p * theta p)

section QReeb

open GroundRing

noncomputable section

/-- **q-Deformed Reeb vector field**: defined by its action on smooth functions
    `ξ_q(f) = q⁻¹ ξ(f) + (1 − q⁻¹) [ξ, X_f]_q`.
    Here `xi_f p = ξ(f)(p)` and `bracket_q_xi_Xf p = [ξ, X_f]_q(p)` are the
    pointwise values over the ground ring `R_q = ℤ[q, q⁻¹]`, and `q_inv` is the local
    value of `q⁻¹`. Ring-first (AGENTS.md §7c): the real form is the image under a ring
    map, `qReebVectorField_map`, not a second definition (owner card 2026-12-22).
    LaTeX: `\label{def:q-reeb-vector-field}` -/
def qReebVectorField {M : Type*}
    (q_inv : M → R_q) (xi_f : M → R_q) (bracket_q_xi_Xf : M → R_q) (p : M) : R_q :=
  (q_inv p) * xi_f p +
    (1 - q_inv p) * bracket_q_xi_Xf p

end

/-- **The q-deformed Reeb field under a specialisation.** For any ring map `ι : R_q → S`, such
    as the archimedean evaluation `q ↦ q₀` into `ℝ`, the image of `ξ_q(f)` is the same
    formula in `S`: `ι(q⁻¹) ι(ξ(f)) + (1 − ι(q⁻¹)) ι([ξ, X_f]_q)`. -/
theorem qReebVectorField_map {M S : Type*} [CommRing S] (ι : R_q →+* S)
    (q_inv xi_f bracket_q_xi_Xf : M → R_q) (p : M) :
    ι (qReebVectorField q_inv xi_f bracket_q_xi_Xf p) =
      ι (q_inv p) * ι (xi_f p) + (1 - ι (q_inv p)) * ι (bracket_q_xi_Xf p) := by
  simp only [qReebVectorField, map_add, map_mul, map_sub, map_one]

end QReeb

/-- **q-Deformed Reeb flow**.
    LaTeX: `\label{def:q-reeb-flow}` -/
structure QReebFlow (M : Type*) where
  /-- The flow map at time `t`. -/
  flow : ℝ → M → M
  /-- Initial condition: `φ^q_0 = id`. -/
  flow_zero : ∀ (p : M), flow 0 p = p

/-- **q-Torsion leaf**: a maximal integral submanifold of `H` invariant
    under the q-deformed Reeb flow.
    LaTeX: `\label{def:q-torsion-leaf}` -/
structure QTorsionLeaf (M : Type*) where
  /-- The leaf as a subset of `M`. -/
  leaf : Set M
  /-- The leaf is non-empty. -/
  nonempty : leaf.Nonempty
  /-- Tangent test: vertical component vanishes on the leaf. -/
  tangent_in_horizontal : ∀ (rd : ReebDecomposition M),
    (∀ p, p ∈ leaf → rd.vertical p = 0)
  /-- Flow invariance: `φ^q_t(L) = L` for all `t`. -/
  flow_invariant : ∀ (qrf : QReebFlow M) (t : ℝ),
    ∀ (p : M), p ∈ leaf → qrf.flow t p ∈ leaf

end QOU
