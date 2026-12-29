import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Core.BlochRigidityAlgebra
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# Bloch–Suslin rigidity against an abstract Dolbeault structure

The structure: a cotangent fibre `M` (a `ℂ`-vector space) with a complex structure `J`,
`J² = -1`, and a frame `e = dz`, `ē = dz̄` of its `±i` eigenlines; a class of functions
(`mem z f`: "`f` belongs to the class near `z`") and a point derivation `d f z ∈ M`
satisfying Leibniz, the chain rule along holomorphic maps, a real structure, and
commutation of `∂`, `∂̄`. The operators `∂ = c₁ ∘ d` and `∂̄ = c₂ ∘ d` are the coordinates of
the `+i` and `-i` parts `(1 ∓ iJ)/2` of `d`; they are not primitive.

Only three axioms are analytic: members are continuous (`cont`), Cauchy–Riemann at a point
(`cauchyRiemann`), and a function with `d f = 0` on a connected open set is constant
(`const`).
The frame algebra and the derivation rules that use none of them live in
`QOU.Core.BlochRigidityAlgebra` (`toFrame`, `toGerm`).

Archimedean step: T1 `omegaS_eq_zero` (T1: analyticity in a continuous variable, here removable
singularities and Liouville through `eq_zero_of_symm_growth`; the rest of the file is meant to
be restated on cuts).

Archimedean step: T3 `mem_const`. The remaining 22 statement(s) of this file are one per module in the `Abstract/` chain; import `QOU.Transcendental.MassTheory.BlochRigidity.Abstract.EqMulOfFiveTermS` for all of them.

-/

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

/-- **Abstract Dolbeault structure on the plane.** -/
structure DolbeaultStructure where
  /-- The cotangent fibre. -/
  M : Type
  [acg : AddCommGroup M]
  [mod : Module ℂ M]
  /-- The complex structure. -/
  J : M →ₗ[ℂ] M
  J_sq : ∀ m, J (J m) = -m
  /-- `dz`, spanning the `+i` eigenline. -/
  e : M
  /-- `dz̄`, spanning the `-i` eigenline. -/
  ebar : M
  J_e : J e = I • e
  J_ebar : J ebar = -(I • ebar)
  e_ne : e ≠ 0
  ebar_ne : ebar ≠ 0
  /-- Coordinates of the `±i` parts. -/
  c₁ : M →ₗ[ℂ] ℂ
  c₂ : M →ₗ[ℂ] ℂ
  proj₁ : ∀ m, (1 / 2 : ℂ) • (m - I • J m) = c₁ m • e
  proj₂ : ∀ m, (1 / 2 : ℂ) • (m + I • J m) = c₂ m • ebar
  /-- The function class, as a germ predicate. -/
  mem : ℂ → (ℂ → ℂ) → Prop
  /-- The point derivation. -/
  d : (ℂ → ℂ) → ℂ → M
  mem_congr : ∀ {z f g}, mem z f → f =ᶠ[𝓝 z] g → mem z g
  mem_nhds : ∀ {z f}, mem z f → ∀ᶠ w in 𝓝 z, mem w f
  mem_add : ∀ {z f g}, mem z f → mem z g → mem z (fun w => f w + g w)
  mem_mul : ∀ {z f g}, mem z f → mem z g → mem z (fun w => f w * g w)
  mem_holo : ∀ {z h}, AnalyticAt ℂ h z → mem z h
  mem_comp : ∀ {z f g}, AnalyticAt ℂ g z → mem (g z) f → mem z (fun w => f (g w))
  mem_conj : ∀ {z f}, mem z f → mem z (fun w => (starRingEnd ℂ) (f w))
  mem_dz : ∀ {z f}, mem z f → mem z (fun w => c₁ (d f w))
  d_congr : ∀ {z f g}, f =ᶠ[𝓝 z] g → d f z = d g z
  d_add : ∀ {z f g}, mem z f → mem z g → d (fun w => f w + g w) z = d f z + d g z
  d_mul : ∀ {z f g}, mem z f → mem z g →
    d (fun w => f w * g w) z = f z • d g z + g z • d f z
  d_holo : ∀ {z h}, AnalyticAt ℂ h z → d h z = deriv h z • e
  d_comp : ∀ {z f g}, AnalyticAt ℂ g z → mem (g z) f →
    d (fun w => f (g w)) z = (deriv g z * c₁ (d f (g z))) • e
      + ((starRingEnd ℂ) (deriv g z) * c₂ (d f (g z))) • ebar
  d_conj : ∀ {z f}, mem z f →
    d (fun w => (starRingEnd ℂ) (f w)) z
      = (starRingEnd ℂ) (c₂ (d f z)) • e + (starRingEnd ℂ) (c₁ (d f z)) • ebar
  d_comm : ∀ {z f}, mem z f →
    c₂ (d (fun w => c₁ (d f w)) z) = c₁ (d (fun w => c₂ (d f w)) z)
  /-- Analytic axiom 1: members are continuous. -/
  cont : ∀ {z f}, mem z f → ContinuousAt f z
  /-- Analytic axiom 2: Cauchy–Riemann at a point. -/
  cauchyRiemann : ∀ {z f}, mem z f → c₂ (d f z) = 0 → DifferentiableAt ℂ f z
  /-- Analytic axiom 3: `d f = 0` on a connected open set makes `f` constant there. This is
  unit simplicity (flat sections of the trivial object are constants, `H⁰ = ℂ`). It is dual to
  non-degenerate integration plus exactness of compactly supported top forms; see
  `eq_smul_one_of_stokes` in `IntegrationBridge`. -/
  const : ∀ {U : Set ℂ} {f}, IsOpen U → IsPreconnected U →
    (∀ z ∈ U, mem z f ∧ d f z = 0) → ∀ z ∈ U, ∀ w ∈ U, f z = f w

namespace DolbeaultStructure


attribute [instance] acg mod


variable (S : DolbeaultStructure)


/-- `∂f`, the `dz`-coordinate of `d f`. -/
def dz (f : ℂ → ℂ) (z : ℂ) : ℂ := S.c₁ (S.d f z)

/-- `∂̄f`, the `dz̄`-coordinate of `d f`. -/
def dzb (f : ℂ → ℂ) (z : ℂ) : ℂ := S.c₂ (S.d f z)

/-! The algebra of the frame and of the point derivation lives in
`QOU.Core.BlochRigidityAlgebra`, over a commutative ring; `toFrame` and `toGerm` package `S`
for it; callers use the Core names through `S.toFrame` and `S.toGerm`. Both are
reducible, so the Core lemmas rewrite terms stated with `S.c₁`, `S.c₂`, `S.d`. -/

/-- The `±i` frame of `S`, as a `DolbeaultFrame` over `ℂ` (with `i = I`, `½ = 1/2`). -/
noncomputable abbrev toFrame : QOU.Core.BlochRigidityAlgebra.DolbeaultFrame ℂ S.M where
  i := I
  i_mul_i := I_mul_I
  half := 1 / 2
  two_mul_half := by norm_num
  J := S.J
  e := S.e
  ebar := S.ebar
  J_e := S.J_e
  J_ebar := S.J_ebar
  e_ne := S.e_ne
  ebar_ne := S.ebar_ne
  c₁ := S.c₁
  c₂ := S.c₂
  proj₁ := S.proj₁
  proj₂ := S.proj₂

/-! ### Derived rules -/


theorem mem_const (z c : ℂ) : S.mem z (fun _ => c) := S.mem_holo analyticAt_const

theorem d_const (z c : ℂ) : S.d (fun _ => c) z = 0 := by
  rw [S.d_holo analyticAt_const, deriv_const, zero_smul]


/-- The point derivation of `S`, as a `GermDerivation` (constants enter through `mem_holo`
and `d_holo`). -/
abbrev toGerm : QOU.Core.BlochRigidityAlgebra.GermDerivation ℂ ℂ S.M where
  mem := S.mem
  d := S.d
  mem_const := S.mem_const
  mem_add := S.mem_add
  mem_mul := S.mem_mul
  d_const := S.d_const
  d_add := S.d_add
  d_mul := S.d_mul


/-- **Real structure.** For a real-valued member, `∂̄f = conj (∂f)`. -/
theorem dzb_of_real {z : ℂ} {f : ℂ → ℂ} (hf : S.mem z f)
    (hr : ∀ w, (starRingEnd ℂ) (f w) = f w) : S.dzb f z = (starRingEnd ℂ) (S.dz f z) := by
  have h := S.d_conj hf
  have e : (fun w => (starRingEnd ℂ) (f w)) = f := funext hr
  rw [e] at h
  have := congrArg S.c₂ h
  simpa [dzb, dz, S.toFrame.c₂_frame] using this



end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
