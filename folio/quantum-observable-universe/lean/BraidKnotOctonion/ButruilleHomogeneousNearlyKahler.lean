import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Geometry.Manifold.MFDeriv.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# BraidKnotOctonion.ButruilleHomogeneousNearlyKahler — Butruille, Theorem 1 (homogeneous nearly Kähler 6-manifolds)

-- Ref: [butruille2010] J.-B. Butruille, *Homogeneous nearly Kähler manifolds*
-- (Handbook of pseudo-Riemannian geometry, IRMA LMTP 16, 2010), Theorem 1, p. 2;
-- Definition 1.2 (nearly Kähler), §1.

**Scope.** Theorem 1: a 6-dimensional Riemannian homogeneous nearly Kähler manifold is isomorphic
to a finite quotient of `G/H` with `(G, H)` one of
`(SU(2) × SU(2), {1})` (`S³ × S³`), `(G₂, SU(3))` (`S⁶`), `(Sp(2), SU(2)U(1))` (`ℂP³`),
`(SU(3), U(1) × U(1))` (the flag manifold `F³`); and each of these four spaces carries a unique
invariant nearly Kähler structure up to homothety.

**The groups are concrete (Mathlib).** `SU(2)`, `SU(3)`: `Matrix.specialUnitaryGroup`;
`Sp(2)`: the unitary group of `2 × 2` quaternionic matrices, `unitary (Matrix (Fin 2) (Fin 2) ℍ[ℝ])`;
`U(1)Sp(1) = SU(2)U(1) ⊂ Sp(2)`: diagonal matrices with complex `(0,0)` entry (the stabiliser of
the complex line used in the twistor fibration `ℂP³ → S⁴`); `U(1) × U(1) ⊂ SU(3)`: the diagonal
torus. **`G₂` is absent from Mathlib**; it is defined here as the stabiliser in `GL(7, ℝ)` of
the 3-form `φ₀ = e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶` (Bryant's convention; this is the
"open orbit `GL(7)/G₂ ⊂ Λ³ℝ⁷`" of the source's §4), and `SU(3) ⊂ G₂` as the stabiliser of `e₁`.
All five subgroups are proved to be subgroups.

**Foundations (Mathlib lacks them).** Mathlib has smooth manifolds and `mfderiv`, but no
Riemannian metrics with Levi-Civita connection, almost Hermitian structures or the nearly Kähler
condition. `NKStructure M` carries, on a 6-manifold modelled on `ℝ⁶`: a pointwise metric `g`
(symmetric, positive definite), an almost complex structure `J` (`J² = −1`, `g`-orthogonal), and
the tensor `∇J` (Levi-Civita derivative of `J`, tied to `g` in charts by `nablaJ_eq`) with the nearly
Kähler condition `(∇_X J) X = 0` (Def. 1.2 (ii)), the skew-symmetry `(∇_X J)` anticommuting with
`J`, and **strictness** `∇J ≠ 0`. `ButruilleTheory` carries the four model spaces as
`HomogeneousModel G H`: a strict NK 6-manifold with a `G`-action by NK automorphisms, transitive,
with stabiliser exactly `H` at a base point (so the model *is* `G/H` as a `G`-set).

**Source error / reading (escalated).** Def. 1.2 includes Kähler manifolds (`∇J = 0` satisfies
`(∇_X J)X = 0`), and with that reading Theorem 1 is false: flat `ℂ³`, flat tori and `ℂP³` with
the Fubini–Study metric are Riemannian homogeneous Kähler 6-manifolds not on the list (`ℂP³` with
Fubini–Study is not the nearly Kähler metric on `Sp(2)/U(1)Sp(1)`). The theorem is about
**strict** nearly Kähler manifolds (as the source's Gray–Wolf context and its §3 "(strictly)
nearly Kähler" show), and `NKStructure` builds strictness in. "Homogeneous" is read as
homogeneous under automorphisms of the nearly Kähler structure (preserving `g` and `J`), which
is how the source's proof uses it. "Unique up to homothety" is read as: carried to the model by a
diffeomorphism with `g' = c g`, `J' = ±J`:
`(g, −J)` is nearly Kähler whenever `(g, J)` is, and the source's Prop. 2.5 says "up to homothety,
up to a sign".

**The Levi-Civita connection.** Mathlib has none for a Riemannian manifold, so `nablaJ_eq` states
`∇J` in the preferred chart at each point, through Koszul's formula (`christoffel`). Without that
field the theorem would be false: `ℂ³` with its flat metric and a made-up constant tensor in place
of `∇J` would be a homogeneous example that is not on the list.

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Theorem 1 with Def. 1.2.* Printed: "nearly Kähler", which by Def. 1.2 includes Kähler
manifolds, and with that reading Theorem 1 is false (flat `ℂ³`, flat tori, Fubini–Study `ℂP³`).
Used: **strict** nearly Kähler (`∇J ≠ 0`). Used in the field `NKStructure.strict`.

(b) *Reading, not a change.* "Homogeneous" is read as homogeneous under automorphisms of the
nearly Kähler structure. Used in `HomogeneousModel`.

(c) *Reading, not a change.* "Up to homothety" is read as: carried by a (local) diffeomorphism
with `g' = c g`, `J' = ±J`, after the source's Prop. 2.5 ("up to homothety, up to a sign"). Used in
`IsNKHomothety`, for the finite quotients and for uniqueness in `ButruilleThm1`.

## Provenance

Source: Butruille, arXiv:math/0612655v1, from the extracted text held at
`library/arxiv-math-0612655v1/` (`sections/`, `ocr/`). The statement follows Theorem 1 and
Def. 1.2 there. Every change from them is listed above. Added 2026-11-29.

§7c: the base field is `ℝ` (Riemannian 6-manifolds, `G₂ ⊂ GL(7, ℝ)`); `SU(n)` are complex,
`Sp(2)` quaternionic matrix groups, as in the source.

The statement of the cited result is `ButruilleThm1`. It is proved for the four models
`fourModels` in `QOU/Transcendental/BraidKnotOctonion/ButruilleClassification.lean`
(`butruilleThm1_fourModels`).
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Quaternion Manifold ContDiff
open Matrix

/-! ## Off-diagonal-vanishing matrices are closed under products -/

theorem offDiag_mul {n R : Type*} [Fintype n] [DecidableEq n] [Semiring R]
    {A B : Matrix n n R} (hA : ∀ i j, i ≠ j → A i j = 0) (hB : ∀ i j, i ≠ j → B i j = 0) :
    ∀ i j, i ≠ j → (A * B) i j = 0 := by
  intro i j hij
  rw [Matrix.mul_apply, Finset.sum_eq_single i]
  · rw [hB i j hij, mul_zero]
  · intro k _ hk; rw [hA i k (Ne.symm hk), zero_mul]
  · intro h; exact absurd (Finset.mem_univ i) h

/-! ## The groups -/

/-- `SU(n)` as Mathlib's special unitary group. -/
abbrev SU (n : ℕ) := Matrix.specialUnitaryGroup (Fin n) ℂ

/-- `Sp(2)`: the compact symplectic group of `2 × 2` quaternionic unitary matrices. -/
abbrev Sp2 := unitary (Matrix (Fin 2) (Fin 2) ℍ[ℝ])

/-- `U(1)Sp(1) = SU(2)U(1) ⊂ Sp(2)`: diagonal, with complex `(0,0)` entry. -/
def U1Sp1 : Subgroup Sp2 where
  carrier := {A | A.1 0 1 = 0 ∧ A.1 1 0 = 0 ∧ (A.1 0 0).imJ = 0 ∧ (A.1 0 0).imK = 0}
  one_mem' := by simp
  mul_mem' := by
    rintro A B ⟨a1, a2, a3, a4⟩ ⟨b1, b2, b3, b4⟩
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul, Matrix.mul_apply,
      Fin.sum_univ_two, a1, a2, b1, b2, mul_zero, zero_mul, add_zero]
    refine ⟨trivial, trivial, ?_, ?_⟩ <;>
      simp [a3, a4, b3, b4]
  inv_mem' := by
    rintro A ⟨a1, a2, a3, a4⟩
    rw [← Unitary.star_eq_inv]
    simp only [Set.mem_setOf_eq, Unitary.coe_star, Matrix.star_apply, a1, a2, star_zero]
    exact ⟨trivial, trivial, by simp [a3], by simp [a4]⟩

/-- The diagonal maximal torus `U(1) × U(1) ⊂ SU(3)`. -/
def torusSU3 : Subgroup (SU 3) where
  carrier := {A | ∀ i j, i ≠ j → (A : Matrix (Fin 3) (Fin 3) ℂ) i j = 0}
  one_mem' := by
    intro i j hij; simp [Matrix.one_apply_ne hij]
  mul_mem' := by
    intro A B hA hB
    exact offDiag_mul hA hB
  inv_mem' := by
    intro A hA i j hij
    rw [← Matrix.star_eq_inv, Matrix.specialUnitaryGroup.coe_star, Matrix.star_apply,
      hA j i (Ne.symm hij), star_zero]

/-- The elementary 3-form `e^{ijk}(u, v, w) = det[[uᵢ, vᵢ, wᵢ], [uⱼ, vⱼ, wⱼ], [uₖ, vₖ, wₖ]]`. -/
def e3 (i j k : Fin 7) (u v w : Fin 7 → ℝ) : ℝ :=
  u i * (v j * w k - v k * w j) - v i * (u j * w k - u k * w j) + w i * (u j * v k - u k * v j)

/-- The `G₂` 3-form `φ₀ = e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶` (indices from `0`). -/
def phi0 (u v w : Fin 7 → ℝ) : ℝ :=
  e3 0 1 2 u v w + e3 0 3 4 u v w + e3 0 5 6 u v w + e3 1 3 5 u v w -
    e3 1 4 6 u v w - e3 2 3 6 u v w - e3 2 4 5 u v w

/-- **`G₂`**: the stabiliser of `φ₀` in `GL(7, ℝ)`. -/
def G2 : Subgroup (GL (Fin 7) ℝ) where
  carrier := {A | ∀ u v w, phi0 ((A : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ u)
    ((A : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ v) ((A : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ w) = phi0 u v w}
  one_mem' := by intro u v w; simp
  mul_mem' := by
    intro A B hA hB u v w
    simp only [Units.val_mul, ← Matrix.mulVec_mulVec]
    rw [hA, hB]
  inv_mem' := by
    intro A hA u v w
    have h := hA ((↑A⁻¹ : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ u) ((↑A⁻¹ : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ v)
      ((↑A⁻¹ : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ w)
    simp only [Matrix.mulVec_mulVec, ← Units.val_mul, mul_inv_cancel, Units.val_one,
      Matrix.one_mulVec] at h
    exact h.symm

/-- `φ₀(e₁, e₂, e₃) = 1`: the 3-form is non-zero. -/
theorem phi0_basis : phi0 (Pi.single 0 1) (Pi.single 1 1) (Pi.single 2 1) = 1 := by
  simp [phi0, e3]

/-- `−1 ∉ G₂` (`φ₀` is odd), so the defining condition is not vacuous. -/
theorem neg_one_not_mem_G2 : (-1 : GL (Fin 7) ℝ) ∉ G2 := by
  intro h
  have h1 := h (Pi.single 0 1) (Pi.single 1 1) (Pi.single 2 1)
  have hodd : ∀ u v w, phi0 (-u) (-v) (-w) = -phi0 u v w := by
    intro u v w; simp only [phi0, e3, Pi.neg_apply]; ring
  simp only [Units.val_neg, Units.val_one, Matrix.neg_mulVec, Matrix.one_mulVec] at h1
  rw [hodd, phi0_basis] at h1
  norm_num at h1

/-- `e₁ ∈ ℝ⁷`. -/
def e1 : Fin 7 → ℝ := Pi.single 0 1

/-- **`SU(3) ⊂ G₂`**: the stabiliser of `e₁`. -/
def SU3inG2 : Subgroup G2 where
  carrier := {A | ((A : GL (Fin 7) ℝ) : Matrix (Fin 7) (Fin 7) ℝ) *ᵥ e1 = e1}
  one_mem' := by simp
  mul_mem' := by
    intro A B hA hB
    simp only [Set.mem_setOf_eq, Subgroup.coe_mul, Units.val_mul, ← Matrix.mulVec_mulVec] at *
    rw [hB, hA]
  inv_mem' := by
    intro A hA
    simp only [Set.mem_setOf_eq] at *
    conv_lhs => rw [← hA]
    rw [Matrix.mulVec_mulVec, ← Units.val_mul, ← Subgroup.coe_mul, inv_mul_cancel]
    simp

/-! ## Nearly Kähler 6-manifolds (foundation) -/

/-- The model space `ℝ⁶`. -/
abbrev E6 := EuclideanSpace ℝ (Fin 6)

section Chart

variable {M : Type} [TopologicalSpace M] [ChartedSpace E6 M]

/-- The differential at `u` of the inverse of the preferred chart at `x`. -/
noncomputable def dChartSymm (x : M) (u : E6) : E6 →L[ℝ] E6 :=
  mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x).symm u

/-- The metric `g` in the preferred chart at `x`: `u ↦ g(∂_v, ∂_w)` for constant `v, w`. -/
noncomputable def chartMetric (g : M → E6 →L[ℝ] E6 →L[ℝ] ℝ) (x : M) (v w u : E6) : ℝ :=
  g ((chartAt E6 x).symm u) (dChartSymm x u v) (dChartSymm x u w)

/-- The endomorphism field `J` in the preferred chart at `x`, applied to a constant `v`. -/
noncomputable def chartEndo (J : M → E6 →L[ℝ] E6) (x : M) (v u : E6) : E6 :=
  (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) : E6 →L[ℝ] E6)
    (J ((chartAt E6 x).symm u) (dChartSymm x u v))

/-- The Christoffel symbol of the first kind at `x`, by Koszul's formula:
`g(∇_a b, c) = ½ (∂_a g(b, c) + ∂_b g(a, c) − ∂_c g(a, b))` for constant `a, b, c`. -/
noncomputable def christoffel (g : M → E6 →L[ℝ] E6 →L[ℝ] ℝ) (x : M) (a b c : E6) : ℝ :=
  (fderiv ℝ (chartMetric g x b c) (chartAt E6 x x) a +
    fderiv ℝ (chartMetric g x a c) (chartAt E6 x x) b -
    fderiv ℝ (chartMetric g x a b) (chartAt E6 x x) c) / 2

end Chart

/-- **Foundation: a strict nearly Kähler structure** on a manifold modelled on `ℝ⁶`
(tangent spaces `T_xM = ℝ⁶`). -/
structure NKStructure (M : Type) [TopologicalSpace M] [ChartedSpace E6 M] where
  g : M → E6 →L[ℝ] E6 →L[ℝ] ℝ
  g_symm : ∀ x v w, g x v w = g x w v
  g_pos : ∀ x v, v ≠ 0 → 0 < g x v v
  J : M → E6 →L[ℝ] E6
  J_sq : ∀ x v, J x (J x v) = -v
  J_orth : ∀ x v w, g x (J x v) (J x w) = g x v w
  /-- `g` and `J` are smooth. -/
  g_smooth : ∀ x v w, ContDiffAt ℝ ∞ (chartMetric g x v w) (chartAt E6 x x)
  J_smooth : ∀ x v, ContDiffAt ℝ ∞ (chartEndo J x v) (chartAt E6 x x)
  /-- `∇J`: `nablaJ x X = (∇_X J)` at `x`. -/
  nablaJ : M → E6 →L[ℝ] (E6 →L[ℝ] E6)
  /-- `∇` is the Levi-Civita connection of `g`:
  `g((∇_X J)v, w) = g(∂_X J v, w) + g(∇_X (Jv), w) + g(∇_X v, Jw)`. -/
  nablaJ_eq : ∀ x X v w, g x (nablaJ x X v) w =
    g x (fderiv ℝ (chartEndo J x v) (chartAt E6 x x) X) w +
      christoffel g x X (J x v) w + christoffel g x X v (J x w)
  /-- Def. 1.2 (ii): `(∇_X J) X = 0`. -/
  nearlyKahler : ∀ x X, nablaJ x X X = 0
  /-- `∇_X J` anticommutes with `J` (differentiate `J² = −1`). -/
  nablaJ_anti : ∀ x X v, nablaJ x X (J x v) = -(J x (nablaJ x X v))
  -- Erratum (a): strictness is added; the source's Def. 1.2 allows `∇J = 0`.
  /-- Strict: not Kähler. -/
  strict : ∃ x, nablaJ x ≠ 0

/-- A strict nearly Kähler 6-manifold. -/
structure NKManifold6 where
  M : Type
  [top : TopologicalSpace M]
  [t2 : T2Space M]
  [connected : ConnectedSpace M]
  [charted : ChartedSpace E6 M]
  [manifold : IsManifold 𝓘(ℝ, E6) ∞ M]
  nk : NKStructure M

attribute [instance] NKManifold6.top NKManifold6.t2 NKManifold6.connected NKManifold6.charted
  NKManifold6.manifold

/-- A smooth map `p : N → M` preserving the metric and `J` (a local nearly Kähler isometry). -/
def IsNKMap {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
    [ChartedSpace E6 M] (SN : NKStructure N) (SM : NKStructure M) (p : N → M) : Prop :=
  ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ p ∧
    (∀ x v w, SM.g (p x) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x v) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x w) =
      SN.g x v w) ∧
    ∀ x v, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x (SN.J x v) = SM.J (p x) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x v)

/-- A smooth map `p : N → M` that multiplies the metric by `c` and carries `J` to `J`, or to `−J`
everywhere: a local homothety, up to the sign of `J`. -/
def IsNKHomothety {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
    [ChartedSpace E6 M] (SN : NKStructure N) (SM : NKStructure M) (c : ℝ) (p : N → M) : Prop :=
  ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ p ∧
    (∀ x v w, SM.g (p x) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x v) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x w) =
      c * SN.g x v w) ∧
    ((∀ x v, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x (SN.J x v) =
        SM.J (p x) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x v)) ∨
      ∀ x v, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x (SN.J x v) =
        -SM.J (p x) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p x v))

/-- An automorphism of a nearly Kähler structure. -/
def IsNKAut {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] (S : NKStructure M)
    (φ : M ≃ₜ M) : Prop :=
  IsNKMap S S φ ∧ IsNKMap S S φ.symm

/-- Homogeneous: the automorphism group acts transitively. -/
def NKManifold6.IsHomogeneous (X : NKManifold6) : Prop :=
  ∀ x y : X.M, ∃ φ : X.M ≃ₜ X.M, IsNKAut X.nk φ ∧ φ x = y

/-- `X` is a finite quotient of `Y`, up to homothety: a surjective local homothety `Y → X` whose
fibres are the orbits of a finite set of NK automorphisms of `Y` commuting with it. The scale is
free because the source's theorem is about `G/H`, whose metric is fixed only up to homothety. -/
def IsFiniteQuotientOf (X Y : NKManifold6) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ p : Y.M → X.M, Function.Surjective p ∧ IsNKHomothety Y.nk X.nk c p ∧
    ∃ F : Set (Y.M ≃ₜ Y.M), F.Finite ∧ (∀ f ∈ F, IsNKAut Y.nk f ∧ ∀ y, p (f y) = p y) ∧
      ∀ a b, p a = p b → ∃ f ∈ F, f a = b

/-- A strict NK 6-manifold realising `G/H`: a `G`-action by NK automorphisms, transitive, with
stabiliser `H` at a base point. -/
structure HomogeneousModel (G : Type) [Group G] (H : Subgroup G) where
  X : NKManifold6
  act : G → X.M ≃ₜ X.M
  act_one : ∀ x, act 1 x = x
  act_mul : ∀ g h x, act (g * h) x = act g (act h x)
  act_aut : ∀ g, IsNKAut X.nk (act g)
  o : X.M
  transitive : ∀ x, ∃ g, act g o = x
  stabiliser : ∀ g, act g o = o ↔ g ∈ H

/-- The model carries a unique `G`-invariant nearly Kähler structure up to homothety (and the
sign of `J`): any other is carried to it by a homothety of the space. Equality as tensors would be
false for `S³ × S³`, where a right translation carries one left-invariant structure to another. -/
def HomogeneousModel.UniqueInvariant {G : Type} [Group G] {H : Subgroup G}
    (P : HomogeneousModel G H) : Prop :=
  ∀ S : NKStructure P.X.M, (∀ g, IsNKAut S (P.act g)) →
    ∃ c : ℝ, 0 < c ∧ ∃ φ : P.X.M ≃ₜ P.X.M, IsNKHomothety P.X.nk S c φ

/-- **Foundation: the four model spaces** `S³ × S³`, `S⁶`, `ℂP³`, `F³` with their invariant
strict nearly Kähler structures. -/
structure ButruilleTheory where
  s3s3 : HomogeneousModel (SU 2 × SU 2) ⊥
  s6 : HomogeneousModel G2 SU3inG2
  cp3 : HomogeneousModel Sp2 U1Sp1
  flag : HomogeneousModel (SU 3) torusSU3

-- Errata (a)–(c) apply: strict nearly Kähler; homogeneous under NK automorphisms; homothety with `J' = ±J`.
/-- **Butruille, Theorem 1** (the statement; `butruilleThm1_fourModels` is the proof): every
homogeneous strict nearly Kähler 6-manifold is a finite quotient of one of the four models, and each
model's invariant nearly Kähler structure is unique up to homothety.

Cited result: arxiv-math-0612655v1#theorem:1 -/
def ButruilleThm1 (T : ButruilleTheory) : Prop :=
  (∀ X : NKManifold6, X.IsHomogeneous →
    IsFiniteQuotientOf X T.s3s3.X ∨ IsFiniteQuotientOf X T.s6.X ∨
      IsFiniteQuotientOf X T.cp3.X ∨ IsFiniteQuotientOf X T.flag.X) ∧
  T.s3s3.UniqueInvariant ∧ T.s6.UniqueInvariant ∧ T.cp3.UniqueInvariant ∧
    T.flag.UniqueInvariant

end QOU.Eightfold.ButruilleNK
