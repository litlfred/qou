/-! Retired 2026-12-23 (bean qou-szd6, owner card "Fixes and bin orphans"): claim-labelled
carrier structures with no consumer anywhere in the corpus; their blocks link real theorems. -/

-- from QOU/BringsSurface/BringsSurfaceRoot.lean
/-- **Proposition**: the chiral fibre of Bring's surface is an elliptic
    curve (genus 1).

    LaTeX: `\label{prop:chiral-elliptic}` -/
-- Ref: [atiyah1988] Atiyah, "Topological quantum field theories," Publ. IHES 68 (1988)
structure ChiralEllipticCurve where
  /-- The chiral fibre carrier. -/
  carrier : Type*
  /-- The elliptic curve has genus 1. -/
  genus : ℕ := 1
  /-- The j-invariant of the elliptic curve. -/
  j_invariant : ℂ

-- from QOU/LiftingDescent/Descent.lean
/-- **Eigenspace decomposition** of the descent projection.
    LaTeX: `\label{prop:descent-eigenspaces}` -/
structure EigenspaceDecomposition (V : Type*) (di : DescentInvolution V) where
  desc : Set V
  trans : Set V
  desc_eq_image : desc = Set.range di.tau
  trans_eq_complement : trans = {v | di.tau v ≠ v}

-- from QOU/Core/GaugeTheory.lean
/-- **Fibre–adjoint-fibre involution** `σ : P(V) ↪ Ad(A)`.
    LaTeX: `\label{prop:fiber-adjoint-involution}` -/
structure FiberAdjointInvolution (C : Type u) [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) where
  /-- The adjoint bundle object `Ad(A)` in `C`. -/
  adjointObj : C
  /-- The projective line object `P(V)` in `C`. -/
  projLine : C
  /-- The orbit embedding `σ : P(V) ↪ Ad(A)`. -/
  orbit_embed : projLine ⟶ adjointObj
  /-- The involution morphism `τ_Ad : Ad(A) ⟶ Ad(A)`. -/
  involution : adjointObj ⟶ adjointObj
  /-- `τ_Ad` is an involution: `τ_Ad ≫ τ_Ad = id`. -/
  involution_sq : involution ≫ involution = 𝟙 adjointObj
  /-- Compatibility: `σ ≫ τ_Ad = σ`. -/
  orbit_involution_compat : orbit_embed ≫ involution = orbit_embed
  /-- The embedding is a monomorphism. -/
  orbit_mono : ∀ (f g : (𝟙_ C) ⟶ projLine),
    f ≫ orbit_embed = g ≫ orbit_embed → f = g

-- from QOU/Core/Elaboration.lean
/-- Marker structure: a Leibniz algebra is a module with a bilinear bracket
    satisfying the left Leibniz identity.  We record this as a `Prop`-valued
    structure witnessing that the q-bracket on horizontal fields forms a
    Leibniz algebra.

    LaTeX: `\label{prop:q-jacobiator}`, conclusion at line 571. -/
structure IsLeibnizAlgebra {M : Type*} (sp : ArchimedeanAetherField M)
    (bracket : (M → ℝ) → (M → ℝ) → (M → ℝ)) : Prop where
  /-- Left Leibniz identity:
      `[U, [V, W]] = [[U, V], W] + [V, [U, W]]` pointwise. -/
  left_leibniz : ∀ (U V W : M → ℝ) (p : M),
    bracket U (bracket V W) p =
    bracket (bracket U V) W p + bracket V (bracket U W) p
