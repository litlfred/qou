/-
  Rivin concavity — the Hessian of the volume functional on an angle structure.

  Bean `qou-rvnc`, parent `qou-krvm` (iv): "the volume functional is concave and
  invariant (Rivin; not in Mathlib)" — the last of the four hypotheses of
  `SymmetricOptimum.optima_coincide` left untouched, and the gate on the
  Casson–Rivin route to hyperbolic volume.

  ═══ WHAT THIS FILE PROVES, AND WHAT IT DELIBERATELY DOES NOT ═══

  The volume of an ideal tetrahedron with dihedral angles `α, β, γ` (summing to
  `π`) is `Λ(α) + Λ(β) + Λ(γ)`, with `Λ` the Lobachevsky function.  Rivin's
  theorem is that the total volume is *strictly concave* on the space of angle
  structures.

  ⚠ **`Λ` is NOT concave.**  `Λ″(θ) = −cot θ`, so `Λ` is concave on `(0, π/2)`
  and **convex** on `(π/2, π)`.  Any attempt to prove Rivin's theorem by
  concavity of `Λ` termwise is doomed; that is the trap this file exists to
  avoid.  What is true is concavity of the *sum* on the simplex, and the
  constraint `α + β + γ = π` is exactly what makes it work.

  The Hessian of `Λ(α) + Λ(β) + Λ(γ)` is `diag(−cot α, −cot β, −cot γ)`.
  Restricted to the tangent space `{u + v + w = 0}` of the constraint, negative
  definiteness is precisely `cotQuadratic > 0`, which is `cot_quadratic_pos`
  below.  **That is the mathematical content of Rivin concavity for one
  tetrahedron, and it is what this file delivers.**

  It is delivered *without any analysis*: the proof is an exact sum-of-squares
  identity (`sos_identity`), verified symbolically before being written.  With
  `a = cot α`, `b = cot β` and `w = −(u+v)`,

      (a + b) · (a·u² + b·v² + cot γ·w²)  =  (a·u − b·v)²  +  (u + v)²

  and `a + b = sin γ / (sin α · sin β) > 0`.  At most one of the three angles
  can exceed `π/2`, so at most one cotangent is negative — the identity is how
  that gets used, and no case split on which angle is obtuse is needed.

  **The analytic half is here too** (bean `qou-mlgp` Gap 2): `hasDerivAt_Lob`
  gives `Λ′(t) = −log(2 sin t)` and `hasDerivAt_deriv_Lob` gives
  `Λ″(t) = −cot t`, both on `(0, π)`.  The input is the corpus's own
  `QOU.Knot.hasDerivAt_Cl_2_series` — Mathlib has **neither** Clausen nor
  Lobachevsky.  So the quadratic form above really is the Hessian, rather than
  a form asserted to be one.

  The two halves are kept separate on purpose: `cot_quadratic_pos` mentions no
  `Λ` and no analysis, so it is reusable on its own.

  **And the assembly** (`qou-mlgp` Gap 3, for one tetrahedron):
  `strictConcaveOn_tetVolLine` — `Λ(α)+Λ(β)+Λ(γ)` is *strictly concave along
  every line in the angle simplex*.  Since strict concavity on a convex set is
  exactly strict concavity along every segment, that is Rivin's theorem for a
  single tetrahedron.

  The mechanism worth naming: the tangent condition `u+v+w = 0` is precisely what
  keeps the angles summing to `π` all along the line, so `cot_quadratic_pos`
  applies at *every* point of it, not just at the basepoint.  Restricting to a
  line is what makes this one-variable, so Mathlib's
  `strictConcaveOn_of_deriv2_neg'` applies directly and no multivariable
  second-derivative test is needed.

  **What is still not claimed.**  Nothing here is about a *specific*
  triangulation, and nothing here sums over tetrahedra: m004 and L6a4 have
  angle-structure polytopes, m015 (5₂) does not (bean `qou-m015`).  And nothing
  here evaluates a volume — see below.

  ⚠ **The bound is NOT uniform.**  Strict positivity holds pointwise on the open
  simplex and degenerates at the boundary: numerically the normalised minimum
  over 300k samples at 30 dps is `9.3e-4`, approached only as `α → π`.  Any
  downstream argument that wants a uniform constant will fail; keep it
  pointwise.

  -- Ref: [rivin1994] Euclidean structures on simplicial surfaces and hyperbolic
  --      volume, Ann. of Math. 139 (1994)
  -- Ref: [futer-gueritaud-angled] From angled triangulations to hyperbolic
  --      structures, https://arxiv.org/abs/1004.0440

Archimedean step: T3 `sin_pos_of_sum_pi`. The remaining 9 statement(s) of this file are one per module in the `RivinConcavity/` chain; import `QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine` for all of them.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

namespace QOU.Knot.Rivin

open Real

/-! ### The sum-of-squares identity, as pure algebra

No trigonometry and no angles: `sa, ca, sb, cb` are formal stand-ins for
`sin α, cos α, sin β, cos β`, and the third angle's cotangent enters as
`(sa·sb − ca·cb)/(sa·cb + ca·sb)`, which is what `cot(π − α − β)` expands to.
Keeping this step trig-free is what makes it a one-line `field_simp; ring`
instead of a fight with `sin_add`/`cos_add` under a `field_simp`. -/

/-- **The identity.**  Clearing the denominators of

    `cot α·u² + cot β·v² + cot γ·w²`   (with `γ = π − α − β`, `w = −(u+v)`)

turns it into a sum of two squares.  Verified symbolically (sympy, exact) before
being stated. -/
theorem sos_identity (sa ca sb cb u v : ℝ) (hsa : sa ≠ 0) (hsb : sb ≠ 0)
    (hsg : sa * cb + ca * sb ≠ 0) :
    (ca / sa * u ^ 2 + cb / sb * v ^ 2
        + (sa * sb - ca * cb) / (sa * cb + ca * sb) * (-(u + v)) ^ 2)
      * (sa * sb * (sa * cb + ca * sb))
      = (ca * sb * u - sa * cb * v) ^ 2 + (sa * sb) ^ 2 * (u + v) ^ 2 := by
  field_simp
  ring

/-! ### The trigonometric form -/

/-- Every angle of a "triangle" (three positive reals summing to `π`) is `< π`,
so its sine is positive.  Stated for the first slot; apply with the arguments
permuted for the others. -/
theorem sin_pos_of_sum_pi {α β γ : ℝ} (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ)
    (hsum : α + β + γ = π) : 0 < Real.sin α :=
  Real.sin_pos_of_pos_of_lt_pi hα (by linarith)

/-- The quadratic form appearing as `−(Hessian)` of the tetrahedron volume,
restricted to the tangent space of `α + β + γ = π`. -/
noncomputable def cotQuadratic (α β γ u v w : ℝ) : ℝ :=
  Real.cos α / Real.sin α * u ^ 2 + Real.cos β / Real.sin β * v ^ 2
    + Real.cos γ / Real.sin γ * w ^ 2

/-! ### The analytic half — `Λ′ = −log(2 sin)` and `Λ″ = −cot`

Bean `qou-mlgp` Gap 2.  This is what makes `cot_quadratic_pos` a statement about
the **Hessian** rather than about a quadratic form merely asserted to be one.

Mathlib has no Clausen and no Lobachevsky function; the corpus supplies both.
The input is `QOU.Knot.hasDerivAt_Cl_2_series` — `Cl₂′(θ) = −log(2 sin(θ/2))`
on `(0, 2π)`, sorry-free — and `Λ(t) = Cl₂(2t)/2`, so one chain rule gives `Λ′`
and one more differentiation gives `Λ″`. -/

/-! ### Rivin concavity for one ideal tetrahedron, assembled

Bean `qou-mlgp` Gap 3, for a single tetrahedron.  The two halves above combine:
`Λ″ = −cot` supplies the Hessian, `cot_quadratic_pos` supplies its sign.

The statement is concavity **along a line in the angle simplex**.  That is not a
weakening — strict concavity on a convex set *is* strict concavity along every
segment — and it is what makes the whole thing one-variable, so Mathlib's
`strictConcaveOn_of_deriv2_neg'` applies directly.

The mechanism worth naming: the tangent condition `u + v + w = 0` is exactly
what keeps the three angles summing to `π` all along the line,

    `(α+tu) + (β+tv) + (γ+tw) = (α+β+γ) + t(u+v+w) = π + 0 = π`,

so `cot_quadratic_pos` applies at *every* point of the line, not just at `t = 0`. -/

/-- The tetrahedron volume `Λ(α)+Λ(β)+Λ(γ)` restricted to the line
`t ↦ (α+tu, β+tv, γ+tw)`. -/
noncomputable def tetVolLine (α β γ u v w t : ℝ) : ℝ :=
  BlochWignerLobachevsky.Lob (α + t * u) + BlochWignerLobachevsky.Lob (β + t * v)
    + BlochWignerLobachevsky.Lob (γ + t * w)

/-- The admissible parameters: those keeping all three angles positive.  Given
`α+β+γ = π` and `u+v+w = 0` this also forces each angle `< π`. -/
def tetLineDomain (α β γ u v w : ℝ) : Set ℝ :=
  {t | 0 < α + t * u ∧ 0 < β + t * v ∧ 0 < γ + t * w}

theorem convex_tetLineDomain (α β γ u v w : ℝ) :
    Convex ℝ (tetLineDomain α β γ u v w) := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1, hx2, hx3⟩ := hx
  obtain ⟨hy1, hy2, hy3⟩ := hy
  -- a convex combination of two positives is positive, because `a + b = 1`
  -- means they cannot both vanish
  have key : ∀ p q : ℝ, 0 < p → 0 < q → 0 < a * p + b * q := by
    intro p q hp hq
    rcases ha.lt_or_eq with h | h
    · exact add_pos_of_pos_of_nonneg (mul_pos h hp) (mul_nonneg hb hq.le)
    · have hb1 : b = 1 := by linarith
      rw [← h, hb1, zero_mul, one_mul, zero_add]; exact hq
  simp only [tetLineDomain, Set.mem_setOf_eq, smul_eq_mul]
  refine ⟨?_, ?_, ?_⟩
  · have h := key _ _ hx1 hy1
    have e : α + (a * x + b * y) * u = a * (α + x * u) + b * (α + y * u) := by
      linear_combination (-α) * hab
    rw [e]; exact h
  · have h := key _ _ hx2 hy2
    have e : β + (a * x + b * y) * v = a * (β + x * v) + b * (β + y * v) := by
      linear_combination (-β) * hab
    rw [e]; exact h
  · have h := key _ _ hx3 hy3
    have e : γ + (a * x + b * y) * w = a * (γ + x * w) + b * (γ + y * w) := by
      linear_combination (-γ) * hab
    rw [e]; exact h

end QOU.Knot.Rivin
