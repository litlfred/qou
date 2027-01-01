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
* `balloon_split` — the balloon value is additive when an edge is split: the whole equals the
  product of the two pieces, the internal face cancelling (`split_face_flat`: the composite outer
  face is fake-flat). Iterated, this is additivity over any subdivision by edge splits.
* `balloon_ne_one_example` — the balloon value need not be `1`: the flip does not make the
  3-curvature vanish. `γ = 0` is a condition on the 2-connection, not a consequence of gluing.

What this does NOT contain: the smooth multiplicative integral and the limit over subdivisions
(Yekutieli §§2–8), nor subdivisions that are not edge splits (the 2–3 and 1–4 Pachner moves).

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

/-! ## Additivity under splitting an edge

Split edge `23` of `0123` at a new vertex `4`. The two pieces are `T₁ = (0,1,2,4)` and
`T₂ = (0,1,4,3)`. They share edge `01` and the internal face `014`, which `T₁` carries as its face
`041` and `T₂` as its face `014`, with opposite orientation. The outer faces `023` and `123` of the
whole are the products of the two halves. -/

/-- **The balloon value is additive under splitting an edge.** The ordered product of the four outer
faces of the whole (with `023 = 024·043` and `123 = 124·143`) equals the product of the two pieces'
balloon values. The internal face cancels because the pieces' balloon values are central. -/
theorem balloon_split (T₁ T₂ : FlatTet C) (h01 : T₁.g01 = T₂.g01)
    (hface : T₁.h031 = T₂.h012⁻¹) :
    T₁.h012 * (T₁.h023 * T₂.h023) * T₂.h031 * (C.Ψ T₁.g01 (T₁.h123 * T₂.h123))⁻¹
      = balloon T₁ * balloon T₂ := by
  have hc := Subgroup.mem_center_iff.mp (balloon_central T₂) (C.Ψ T₁.g01 T₁.h123)⁻¹
  have e : balloon T₁ * balloon T₂ =
      T₁.h012 * T₁.h023 * T₁.h031 * (balloon T₂ * (C.Ψ T₁.g01 T₁.h123)⁻¹) := by
    rw [← hc]; simp only [balloon]; group
  rw [e, hface]
  simp only [balloon, map_mul, h01]
  group

/-- The composite outer face `023 = 024·043` is fake-flat when the halves share edge `04`. -/
theorem split_face_flat (T₁ T₂ : FlatTet C) (h04 : T₁.g03 = T₂.g02) :
    C.Φ (T₁.h023 * T₂.h023) = T₁.g02 * (T₁.g23 * T₂.g23) * T₂.g03⁻¹ := by
  rw [map_mul, T₁.flat023, T₂.flat023, h04]; group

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
