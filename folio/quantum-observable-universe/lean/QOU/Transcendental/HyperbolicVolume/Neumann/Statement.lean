import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.Transcendental.HyperbolicVolume.Neumann.Equations
import QOU.Transcendental.MassTheory.IdealPoincarePolyhedron
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling
import QOU.Transcendental.BraidKnotOctonion.KummerRadial.Kummer

/-!
# Neumann's formula for the volume and the Chern–Simons invariant

Theorem 1 of the source: let `M'` run over the hyperbolic Dehn surgeries on an ideally triangulated
hyperbolic manifold `M`, obtained by deforming the shape parameters. Then
`Vol(M') + i CS(M') = α − (π/2) Σ λⱼ − i Σ (R(z_ν) − (iπ/2)(c'_ν log(1 − z_ν) − c''_ν log z_ν))`
modulo `iπ²ℤ`, with a constant `α` that depends on the solution `c` of `(∗)` only.

Every quantity is defined from the geometry:

* `Cusps G`: the cusps of the gluing `G`, with an oriented basis `l j`, `m j` of the homology of each;
* `Surgery G B`: a manifold `ℍ³/Γ` with ideal tetrahedra that tile it, glued by elements of `Γ` as `G`
  says, whose shape parameters satisfy the edge equations; every cusp is complete or filled, and
  `lam j` is the complex length of the added geodesic;
* `IsSolution` is the equation `(∗)`, `U c = d`, by `isSolution_iff` (Proposition 2.3);
* the volume is `quotientVolume Γ`, the hyperbolic volume of a fundamental domain;
* the Chern–Simons invariant is `IsChernSimons Γ`, from a special singular frame field.

`Surgery.volume` proves the real part of the formula, equation (3.6). So Theorem 1 follows from its
Chern–Simons part, `neumannTheorem1_of`. For that part the source uses two theorems that are not
proved here: Yoshida's, that `Vol + i CS + (π/2) Σ λⱼ` is an analytic function of the deformation, and
Dupont's description of `CS` by the Bloch group, for the rationality of `α`.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Theorem 1 and §3.

Archimedean step: T3 Surgery.volume
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.MobiusDivisionRing
open Complex Finset
open QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.ThurstonVolumeAdditivity
open _root_.BlochWignerLobachevsky

variable {n : ℕ} {G : Gluing n}

/-- **The cusps of a gluing**, each with an oriented basis `l j`, `m j` of its homology. -/
structure Cusps (h : G.WellFormed) (ι : Type*) where
  /-- The cusp that a side of the vertex links belongs to. -/
  cusp : ProperSide n → ι
  cusp_rot : ∀ d, cusp ((linkSides h).rot d) = cusp d
  cusp_cross : ∀ d, cusp ((linkSides h).cross d) = cusp d
  /-- The first curve. -/
  l : ι → (linkSides h).Curve
  /-- The second curve. -/
  m : ι → (linkSides h).Curve
  cusp_l : ∀ j, cusp (l j).start = j
  cusp_m : ∀ j, cusp (m j).start = j
  basis : Sides.IsSymplecticBasis ℂ l m

/-- **The deformation space**: the shape parameters that satisfy the edge equations. -/
def deformations (G : Gluing n) : Set (Fin n → ℂ) :=
  {z | (∀ i, 0 < (z i).im) ∧
    ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (logParam z) φ = 2 * Real.pi * I}

/-- The `a`-th ideal vertex of the `i`-th tetrahedron, as a vector in `ℂ²`. -/
noncomputable def vertex {Γ : Subgroup SL2C} (T : IdealTiling Γ (Fin n)) (i : Fin n) (a : Fin 4) :
    Fin 2 → ℂ :=
  stdVertexOf (T.place i) (T.base i) (tetAngle₁ (T.shape i)) (tetAngle₃ (T.shape i)) a

/-- **A hyperbolic Dehn surgery** on the manifold triangulated by `G`. -/
structure Surgery {h : G.WellFormed} {ι : Type*} (B : Cusps h ι) where
  /-- The fundamental group. -/
  Γ : Subgroup SL2C
  countable : Countable Γ
  /-- `ℍ³/Γ` is a manifold. -/
  free : ∀ γ ∈ Γ, ∀ p ∈ QOU.Archimedean.HyperbolicVolume.upperHalfSpace, mobiusSMul γ p = p → γ = 1
  /-- The tetrahedra. -/
  tiling : IdealTiling Γ (Fin n)
  /-- The faces are glued by elements of `Γ`, as `G` says. -/
  pair : ∀ i k, ∃ γ ∈ Γ, ∀ a, a ≠ k → ∃ c : ℂ, ∀ e : Fin 2,
    γ e 0 * vertex tiling i a 0 + γ e 1 * vertex tiling i a 1 =
      c * vertex tiling (G.partner i k).1 (G.perm i k a) e
  mem : tiling.shape ∈ deformations G
  /-- The complex length of the geodesic added at a cusp, `0` if the cusp is complete. -/
  lam : ι → ℂ
  filling : ∀ j, IsFilling ((B.m j).eval (linkCochain (logParam tiling.shape)))
    ((B.l j).eval (linkCochain (logParam tiling.shape))) (lam j)

variable {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- The hyperbolic volume of the manifold. -/
noncomputable def Surgery.vol (M : Surgery B) : ℝ := (quotientVolume M.Γ).toReal

/-- **The real part of Neumann's formula**, (3.6). -/
theorem Surgery.volume (M : Surgery B) {c' c'' : Fin n → ℂ} (hc : IsSolution h B.l B.m c' c'') :
    M.vol + Real.pi / 2 * ∑ j, (M.lam j).re =
      alphaZero c' c'' + (-I * simplicialSum c' c'' M.tiling.shape).re := by
  haveI := M.countable
  rw [← realPart h B.basis M.mem.2 hc M.filling, vol, quotientVolume_eq_sum_D M.Γ M.tiling,
    ENNReal.toReal_ofReal (sum_nonneg fun i _ =>
      QOU.Archimedean.BlochWignerNonneg.blochWigner_lob_nonneg (M.mem.1 i))]
  congr 1
  exact sum_congr rfl fun i _ => QOU.Knot.KummerRadial.kummer (M.mem.1 i)

/-- The right-hand side of the formula. -/
noncomputable def Surgery.formula (M : Surgery B) (c' c'' : Fin n → ℂ) (α : ℂ) : ℂ :=
  α - Real.pi / 2 * ∑ j, M.lam j - I * simplicialSum c' c'' M.tiling.shape

/-- **Neumann, Theorem 1.** `M` is the complete manifold, and `M'` is obtained by deforming it.
Cited result: cspaper#theorem:1 (part; missing: the Chern–Simons part, by Yoshida's analyticity
theorem and Dupont's theorem on the Bloch group) -/
def NeumannTheorem1 (M : Surgery B) : Prop :=
  (∀ j, M.lam j = 0) → ∀ c' c'' : Fin n → ℂ, IsSolution h B.l B.m c' c'' → ∃ α : ℂ,
    (∀ M' : Surgery B, JoinedIn (deformations G) M.tiling.shape M'.tiling.shape →
      ∀ x, IsChernSimons M'.Γ x →
        ∃ k : ℤ, (M'.vol + x * I : ℂ) = M'.formula c' c'' α + k * (Real.pi ^ 2 * I)) ∧
    ((∀ i, (c' i).im = 0 ∧ (c'' i).im = 0) → α.re = 0) ∧
    ((∃ q' q'' : Fin n → ℚ, ∀ i, c' i = q' i ∧ c'' i = q'' i) →
      ∃ r : ℚ, α = r * (Real.pi ^ 2 * I))

/-- **The Chern–Simons part of Theorem 1.** -/
def ChernSimonsPart (M : Surgery B) : Prop :=
  (∀ j, M.lam j = 0) → ∀ c' c'' : Fin n → ℂ, IsSolution h B.l B.m c' c'' → ∃ a : ℝ,
    (∀ M' : Surgery B, JoinedIn (deformations G) M.tiling.shape M'.tiling.shape →
      ∀ x, IsChernSimons M'.Γ x → ∃ k : ℤ,
        x = a - Real.pi / 2 * ∑ j, (M'.lam j).im - (simplicialSum c' c'' M'.tiling.shape).re +
          k * Real.pi ^ 2) ∧
    ((∃ q' q'' : Fin n → ℚ, ∀ i, c' i = q' i ∧ c'' i = q'' i) → ∃ r : ℚ, a = r * Real.pi ^ 2)

theorem Surgery.formula_re (M : Surgery B) {c' c'' : Fin n → ℂ}
    (hc : IsSolution h B.l B.m c' c'') (a : ℝ) :
    (M.formula c' c'' (alphaZero c' c'' + a * I)).re = M.vol := by
  have := M.volume hc
  have e : ((Real.pi : ℂ) / 2) = ((Real.pi / 2 : ℝ) : ℂ) := by push_cast; ring
  simp only [formula, e, sub_re, add_re, ofReal_re, mul_re, I_re, I_im, re_sum,
    ofReal_im, neg_re, neg_im] at this ⊢
  linarith

theorem Surgery.formula_im (M : Surgery B) (c' c'' : Fin n → ℂ) (b a : ℝ) :
    (M.formula c' c'' (b + a * I)).im =
      a - Real.pi / 2 * ∑ j, (M.lam j).im - (simplicialSum c' c'' M.tiling.shape).re := by
  have e : ((Real.pi : ℂ) / 2) = ((Real.pi / 2 : ℝ) : ℂ) := by push_cast; ring
  simp only [formula, e, sub_im, add_im, ofReal_re, mul_im, I_re, I_im, im_sum,
    ofReal_im]
  ring

/-- **The Chern–Simons part is all that is missing.** -/
theorem neumannTheorem1_of (M : Surgery B) (H : ChernSimonsPart M) : NeumannTheorem1 M := by
  intro h0 c' c'' hc
  obtain ⟨a, h1, h2⟩ := H h0 c' c'' hc
  refine ⟨alphaZero c' c'' + a * I, fun M' hM x hx => ?_, fun hr => ?_, fun hq => ?_⟩
  · obtain ⟨k, hk⟩ := h1 M' hM x hx
    refine ⟨k, Complex.ext ?_ ?_⟩
    · have e : ((k : ℂ) * (Real.pi ^ 2 * I)).re = 0 := by
        rw [show (k : ℂ) * (Real.pi ^ 2 * I) = ((k * Real.pi ^ 2 : ℝ) : ℂ) * I by push_cast; ring]
        rw [re_ofReal_mul, I_re, mul_zero]
      rw [add_re, add_re, M'.formula_re hc, e]
      simp
    · have e : ((k : ℂ) * (Real.pi ^ 2 * I)).im = k * Real.pi ^ 2 := by
        rw [show (k : ℂ) * (Real.pi ^ 2 * I) = ((k * Real.pi ^ 2 : ℝ) : ℂ) * I by push_cast; ring]
        rw [im_ofReal_mul, I_im, mul_one]
      rw [add_im, add_im, M'.formula_im, e, ← hk]
      simp
  · rw [alphaZero_of_real (fun i => (hr i).1) fun i => (hr i).2]
    simp
  · obtain ⟨r, hr⟩ := h2 hq
    obtain ⟨q', q'', h3⟩ := hq
    refine ⟨r, ?_⟩
    rw [alphaZero_of_real (fun i => by rw [(h3 i).1, ratCast_im])
      fun i => by rw [(h3 i).2, ratCast_im], hr]
    push_cast
    ring

end QOU.HyperbolicVolume.Neumann
