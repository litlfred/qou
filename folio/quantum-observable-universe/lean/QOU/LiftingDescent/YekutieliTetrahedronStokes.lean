import QOU.LiftingDescent.CrossedModuleSurfaceHolonomy
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Tactic.Group

/-!
# Yekutieli's 3-dimensional Stokes theorem on one tetrahedron, discrete form

Issue #21165, PR #21166 (owner, 2026-12-28: "do Yekutieli"). Over arbitrary groups (§7c); no
measured value. Source held in the library: Yekutieli, *Nonabelian multiplicative integration on
surfaces* (`library/arxiv-1007.1250v4`), Thm 0.6.1 "Stokes Theorem for Tetrahedra" (full form
Thm 8.6.6): for a connection–curvature pair `(α, β)` of a crossed module `(G, H, Ψ, Φ)`, (1) the
3-curvature `γ` is inert (lies in `H₀ = ker Φ`), and (2) the ordered product of the integrals over
the four boundary kites of a balloon equals the twisted abelian integral of `γ` over it.

**Discrete reading.** Put a lattice 2-connection on one tetrahedron `0123`: an element `g_ij ∈ G`
on each edge and an element of `H` on each face, with the discrete connection–curvature condition
("fake flatness", Yekutieli eq. (0.4.1)): the feedback of a face is the holonomy of its boundary.
Base every face at vertex `0`, whiskering face `123` along edge `01` by `Ψ(g₀₁)`, and orient all
four faces outward. The **balloon value** is the ordered product of the four faces. Proved here:

* `balloon_inert` — its feedback is `1`: the discrete generalized Bianchi identity, part (1).
* `balloon_central` — it is central in `H` (via `ker_le_center`).
* `shared_face_cancels` — when two balloons are glued along a face, that face enters once in each
  orientation and cancels, up to the Peiffer twist by its own boundary: the 3-dimensional form of
  the orientation flip of `RibbonFlipStokes.fan_stokes`.
* `balloon_ne_one_example` — the balloon value need not be `1`: the flip does not make the
  3-curvature vanish. `γ = 0` is a condition on the 2-connection, not a consequence of gluing.

What this does NOT contain: the smooth multiplicative integral, the limit over subdivisions, or
additivity of the balloon value under subdividing a tetrahedron (Yekutieli §8). On one cell the
discrete `∫γ` is the balloon value by definition, so part (2) has content only through that
additivity, which is not formalised here.

-- Ref: [yekutieli2015] https://arxiv.org/abs/1007.1250 — Thm 0.6.1, Thm 8.6.6, eq. (0.4.1).
-- Ref: [leitner2026] docs/audits/2026-12-28-wick-step-quantum-pressure.md §10
-/

namespace QOU.LiftingDescent.YekutieliTetrahedronStokes

open QOU.LiftingDescent.CrossedModuleSurfaceHolonomy

variable {G H : Type*} [Group G] [Group H] (C : CrossedModule G H)

/-- A fake-flat lattice 2-connection on the tetrahedron `0123`: six edge elements, four face
elements, each face's feedback equal to its boundary holonomy (faces `012, 023, 031` based at `0`,
face `123` based at `1`). -/
structure FlatTet where
  g01 : G
  g02 : G
  g03 : G
  g12 : G
  g13 : G
  g23 : G
  h012 : H
  h023 : H
  h031 : H
  h123 : H
  flat012 : C.Φ h012 = g01 * g12 * g02⁻¹
  flat023 : C.Φ h023 = g02 * g23 * g03⁻¹
  flat031 : C.Φ h031 = g03 * g13⁻¹ * g01⁻¹
  flat123 : C.Φ h123 = g12 * g23 * g13⁻¹

variable {C}

/-- The balloon value: the four faces, outward, based at `0`, in order. -/
def balloon (T : FlatTet C) : H := T.h012 * T.h023 * T.h031 * (C.Ψ T.g01 T.h123)⁻¹

/-- **Generalized Bianchi identity, discrete (Yekutieli Thm 0.6.1(1)).** The balloon value is
inert: its feedback is `1`. -/
theorem balloon_inert (T : FlatTet C) : C.Φ (balloon T) = 1 := by
  simp only [balloon, map_mul, map_inv, C.equivariant, T.flat012, T.flat023, T.flat031,
    T.flat123]
  group

/-- **The balloon value is central in `H`.** -/
theorem balloon_central (T : FlatTet C) : balloon T ∈ Subgroup.center H :=
  ker_le_center C (MonoidHom.mem_ker.mpr (balloon_inert T))

/-- **A shared face cancels.** If one balloon ends with face `h` and its neighbour starts with
`h⁻¹` (the same face, opposite orientation), their product is the rest of the first, twisted by the
boundary of `h`, times the rest of the second. -/
theorem shared_face_cancels (h X Y : H) : (h * X) * (h⁻¹ * Y) = C.Ψ (C.Φ h) X * Y := by
  rw [C.peiffer]; group

/-- The crossed module with trivial feedback and trivial twisting on an abelian group. -/
def trivialCM : CrossedModule (Multiplicative ℤ) (Multiplicative ℤ) where
  Φ := 1
  Ψ := 1
  equivariant g h := by simp
  peiffer h h' := by simp [mul_comm h h']

/-- A fake-flat tetrahedron (all edges trivial) whose balloon value is not `1`. -/
def nonflatTet : FlatTet trivialCM where
  g01 := 1
  g02 := 1
  g03 := 1
  g12 := 1
  g13 := 1
  g23 := 1
  h012 := Multiplicative.ofAdd 1
  h023 := 1
  h031 := 1
  h123 := 1
  flat012 := by simp [trivialCM]
  flat023 := by simp [trivialCM]
  flat031 := by simp [trivialCM]
  flat123 := by simp [trivialCM]

/-- **The 3-curvature need not vanish.** -/
theorem balloon_ne_one_example : balloon nonflatTet ≠ 1 := by
  simp [balloon, nonflatTet, trivialCM]

end QOU.LiftingDescent.YekutieliTetrahedronStokes
