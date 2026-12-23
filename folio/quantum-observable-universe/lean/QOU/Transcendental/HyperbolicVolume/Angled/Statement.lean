import QOU.Core.AngledGluing
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobNeg
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron

/-!
# Statements of Futer–Guéritaud, Proposition 2.5 and Theorem 1.2

For an ideal triangulation, that is a gluing `G` of `n` ideal tetrahedra:

* `VolumeMaximization`: an angle structure is a critical point of the volume exactly when the
  tetrahedra with these angles solve Thurston's gluing equations, both around the edges and at the
  cusps;
* `GluingEquations`: positively oriented shapes that solve the edge equations come from a complete
  hyperbolic metric exactly when they solve the equations at the cusps.

Together they give Theorem 1.2 of the source.

**How the source is read.**

* A complete metric in which the tetrahedra have the given shapes is a placement of them in `ℍ³`
  that satisfies the hypotheses of Poincaré's theorem, `PlacedIdealGluing.Conditions`. By
  `gluedTets_isHyperbolic` the glued space is then complete hyperbolic of finite volume.
* The source asks `H(σ) = 0` for simple closed curves `σ` that span the homology of each cusp
  torus. Here `exp H(σ) = 1` for every closed normal curve. Given the edge equations, `exp H` is a
  homomorphism on the fundamental group of the torus, so it is trivial if it is on a basis, and
  the source's proof uses only this.

These are statements, not proofs.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4, Proposition 2.5, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open _root_.BlochWignerLobachevsky

variable {n : ℕ}

/-- **The volume** of an assignment of angles, `∑ L(p)`. -/
noncomputable def volume (p : Fin n × Fin 3 → ℝ) : ℝ := ∑ x, Lob (p x)

/-- `p` is **a critical point** of the volume on the space of angle structures. -/
def IsCritical (G : Gluing n) (p : Fin n × Fin 3 → ℝ) : Prop :=
  ∀ w : Fin n × Fin 3 → ℝ, IsTangent G w → HasDerivAt (fun t : ℝ => volume (p + t • w)) 0 0

/-- **The shape parameter** at an edge pair with angle `α`: `sin β / sin γ · e^{iα}`, where the
angles `α, β, γ` follow each other in the order of the labels. -/
noncomputable def shape (p : Fin n × Fin 3 → ℝ) (x : Fin n × Fin 3) : ℂ :=
  (Real.sin (p (x.1, x.2 + 1)) / Real.sin (p (x.1, x.2 + 2)) : ℝ) * Complex.exp (p x * Complex.I)

/-- **The edge equations** for the shape parameters `z`. -/
def EdgeEquations (G : Gluing n) (z : Fin n × Fin 3 → ℂ) : Prop :=
  ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (fun x => Complex.log (z x)) φ = 2 * Real.pi * Complex.I

/-- **The completeness equations** for the shape parameters `z`. -/
def CompletenessEquations (G : Gluing n) (z : Fin n × Fin 3 → ℂ) : Prop :=
  ∀ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N →
    Complex.exp (holonomy (fun x => Complex.log (z x)) s N) = 1

/-- **Futer–Guéritaud, Theorem 1.2**, with the metric replaced by the gluing equations.
Cited result: angled-survey#theorem:1.2 (part; missing: that the solutions of the gluing equations
are the complete metrics, which is `GluingEquations`) -/
def VolumeMaximization : Prop :=
  ∀ (n : ℕ) (G : Gluing n), G.WellFormed → ∀ p : Fin n × Fin 3 → ℝ, IsAngled G Real.pi p →
    (IsCritical G p ↔ EdgeEquations G (shape p) ∧ CompletenessEquations G (shape p))

/-- **Futer–Guéritaud, Proposition 2.5**, the completeness criterion. No edge is glued to itself
with its direction reversed, so that the glued space is a manifold.
Cited result: angled-survey#proposition:2.5 (part; missing: the incomplete metric that the edge
equations alone give) -/
def GluingEquations : Prop :=
  ∀ (n : ℕ) [NeZero n] (G : Gluing n), G.WellFormed →
    (∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j) →
    (∀ (i : Fin n) (k l : Fin 4), k ≠ l → ∀ m, G.next^[m] (i, k, l) ≠ (i, l, k)) →
    ∀ p : Fin n × Fin 3 → ℝ, IsAngled G Real.pi p → EdgeEquations G (shape p) →
      ((∃ D : PlacedIdealGluing n, D.toGluing = G ∧ D.angleOf = p ∧ D.Conditions) ↔
        CompletenessEquations G (shape p))

end QOU.HyperbolicVolume.Angled
