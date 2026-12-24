import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.Geometry.Manifold.MFDeriv.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Analysis.Meromorphic.Basic
import QOU.Core.MilnorK.FunctionRealisation

/-!
# `LiWangRegulatorPeriods`: the curve, the periods and the statement of Theorem 3.3

The overview is in `LiWangRegulatorPeriods.lean`; the proof is `liWangThm33`.
-/

namespace QOU.MassTheory.LiWangRegulatorPeriods

open scoped Manifold ContDiff TensorProduct
open Real

/-- The branch of the argument used by Li–Wang (§3.2): `0 ≤ argLW z < 2π`. -/
noncomputable def argLW (z : ℂ) : ℝ :=
  if 0 ≤ Complex.arg z then Complex.arg z else Complex.arg z + 2 * π

/-- The period of `η(l, m) = log|l| d arg m − log|m| d arg l` along the loop whose images under
`l` and `m` are `L, M : ℝ → ℂ` on `[0, 1]`. -/
noncomputable def etaPeriod (L M : ℝ → ℂ) : ℝ :=
  ∫ t in (0 : ℝ)..1,
    (Real.log ‖L t‖ * (deriv M t / M t).im - Real.log ‖M t‖ * (deriv L t / L t).im)

/-- The argument of `L` continued along the path from the value `argLW (L 0)`:
`argLW (L 0) + ∫₀ᵗ Im(L'/L)`. -/
noncomputable def argCont (L : ℝ → ℂ) (t : ℝ) : ℝ :=
  argLW (L 0) + ∫ s in (0 : ℝ)..t, (deriv L s / L s).im

/-- The period of `log|m| d log|l| + arg l d arg m` along the loop with images `L, M`, where
`arg l` starts at the source's branch `argLW` and is continued along the loop (`argCont`).

*Reading.* The source fixes `0 ≤ arg < 2π` (§3.2) and proves clause (ii) from its (3.8), in which
`log l` is continued along the loop. With the fixed branch the clause is false: each time `l`
crosses the positive real axis the integrand jumps by `2π d arg m`, so a contractible loop that
crosses at two points with different `arg m` has a non-zero period that varies continuously with
the loop. This happens for the knot `5₂` (numerically, `arg m` varies along `l > 0`). -/
noncomputable def xiPeriod (L M : ℝ → ℂ) : ℝ :=
  ∫ t in (0 : ℝ)..1,
    (Real.log ‖M t‖ * (deriv L t / L t).re + argCont L t * (deriv M t / M t).im)

/-- **Foundation: an irreducible component of the A-polynomial curve, with its smooth projective model
punctured at the zeros and poles of `l, m`.** The knot is the closure of a braid, read through its
Artin action (`QOU.Core.MilnorK.BraidClosure`); `λ, μ` are commuting elements of its group (the
longitude and the meridian). The component is a minimal prime `P` over the kernel of the eigenvalue
map `(l, m) ↦ (ρ(λ)₁₁, ρ(μ)₁₁)` on the representations with `ρ(λ), ρ(μ)` upper triangular, that is, an
irreducible component of the closure of the set of eigenvalue pairs, whose one-dimensional part is
the zero locus `D_K` of the A-polynomial. Mathlib has no smooth projective model of a plane curve;
the structure carries a compact connected Riemann surface `Ỹ` with meromorphic `l, m` on which a
polynomial vanishes exactly when it lies in `P`. Nothing about the symbol `{l, m}` is assumed: its
torsion (Prop. 3.2) is proved in `symbol_torsion_surface`, and Theorem 3.3 in `liWangThm33`. -/
structure APolynomialCurveComponent where
  /-- The number of strands of the braid. -/
  n : ℕ
  /-- The braid, through its Artin action on the free group; its closure is the knot. -/
  braid : QOU.Core.MilnorK.BraidClosure n
  /-- Words for the longitude `λ` and the meridian `μ`. -/
  longitude : FreeGroup (Fin n)
  meridian : FreeGroup (Fin n)
  /-- The longitude and the meridian commute in the knot group. -/
  peripheral_comm : PresentedGroup.mk braid.rels longitude * PresentedGroup.mk braid.rels meridian =
    PresentedGroup.mk braid.rels meridian * PresentedGroup.mk braid.rels longitude
  /-- The component, as a prime of `ℂ[l, m]`; variable `0` is `l`, variable `1` is `m`. -/
  P : Ideal (MvPolynomial (Fin 2) ℂ)
  P_mem : P ∈ (RingHom.ker (QOU.Core.MilnorK.eig ℂ braid longitude meridian)).minimalPrimes
  /-- The smooth projective model `Ỹ` of the component `Y`, a compact connected Riemann surface. -/
  Ytilde : Type
  [top : TopologicalSpace Ytilde]
  [t2 : T2Space Ytilde]
  [compact : CompactSpace Ytilde]
  [connected : ConnectedSpace Ytilde]
  [charted : ChartedSpace ℂ Ytilde]
  [manifold : IsManifold 𝓘(ℂ) ∞ Ytilde]
  /-- `S(l, m)`: the zeros and poles of `l` and `m`. -/
  S : Finset Ytilde
  /-- `l` and `m`, holomorphic and nowhere zero on `Y_h = Ỹ ∖ S`. -/
  l : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde) → ℂ
  m : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde) → ℂ
  l_holo : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) l
  m_holo : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) m
  l_ne_zero : ∀ y, l y ≠ 0
  m_ne_zero : ∀ y, m y ≠ 0
  /-- `l` and `m` as functions on all of `Ỹ`, meromorphic in every chart (their values on `S` do not matter). -/
  lTot : Ytilde → ℂ
  mTot : Ytilde → ℂ
  lTot_eq : ∀ y : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ : TopologicalSpace.Opens Ytilde), lTot y = l y
  mTot_eq : ∀ y : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ : TopologicalSpace.Opens Ytilde), mTot y = m y
  l_mero : ∀ y, MeromorphicAt (inChart y lTot) (chartPoint y)
  m_mero : ∀ y, MeromorphicAt (inChart y mTot) (chartPoint y)
  /-- `Ỹ` is a model of the component: a polynomial vanishes on `(l, m)` exactly when it lies in `P`. -/
  on_component : ∀ p ∈ P, ∀ y, MvPolynomial.eval ![l y, m y] p = 0
  generic : ∀ p ∉ P, ∃ y, MvPolynomial.eval ![l y, m y] p ≠ 0
  /-- The base point `t₀` (the discrete faithful character, or a fixed preimage of it). -/
  t0 : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde)
  m_t0 : m t0 = 1

attribute [instance] APolynomialCurveComponent.top APolynomialCurveComponent.t2
  APolynomialCurveComponent.compact APolynomialCurveComponent.connected
  APolynomialCurveComponent.charted APolynomialCurveComponent.manifold

namespace APolynomialCurveComponent

variable (Y : APolynomialCurveComponent)

/-- `Y_h = Ỹ ∖ S(l, m)`, as an open subset (a Riemann surface by Mathlib's open-subset
manifold structure). -/
abbrev Yh : TopologicalSpace.Opens Y.Ytilde :=
  ⟨(↑Y.S : Set Y.Ytilde)ᶜ, Y.S.finite_toSet.isClosed.isOpen_compl⟩

/-- A loop in `Y_h` based at `t₀` along which `l` and `m` pull back to `C¹` functions on `[0,1]`
(so that the period integrals are defined). -/
def IsAdmissibleLoop (γ : ℝ → Y.Yh) : Prop :=
  Continuous γ ∧ γ 0 = Y.t0 ∧ γ 1 = Y.t0 ∧
    ContDiffOn ℝ 1 (fun t => Y.l (γ t)) (Set.Icc 0 1) ∧
    ContDiffOn ℝ 1 (fun t => Y.m (γ t)) (Set.Icc 0 1)

/-- `l` and `m` as units of the function field `ℂ(Y)` of the component. -/
noncomputable def lK : (FractionRing (MvPolynomial (Fin 2) ℂ ⧸ Y.P))ˣ :=
  letI : Y.P.IsPrime := Y.P_mem.1.1
  Units.mk0 (algebraMap _ _ (Ideal.Quotient.mk Y.P (MvPolynomial.X 0)))
    (QOU.Core.MilnorK.mkK_ne_zero fun h => Y.l_ne_zero Y.t0 (by simpa using Y.on_component _ h Y.t0))

noncomputable def mK : (FractionRing (MvPolynomial (Fin 2) ℂ ⧸ Y.P))ˣ :=
  letI : Y.P.IsPrime := Y.P_mem.1.1
  Units.mk0 (algebraMap _ _ (Ideal.Quotient.mk Y.P (MvPolynomial.X 1)))
    (QOU.Core.MilnorK.mkK_ne_zero fun h => Y.m_ne_zero Y.t0 (by simpa using Y.on_component _ h Y.t0))

/-- `N`: the order of the symbol `{l, m}` in Milnor's `K₂(ℂ(Y))` (`0` if it had infinite order;
it is finite by Prop. 3.2, proved in `symbol_torsion_surface`). -/
noncomputable def symbolOrder : ℕ :=
  letI : Y.P.IsPrime := Y.P_mem.1.1
  addOrderOf (QOU.Core.MilnorK.sym2 Y.lK Y.mK)

end APolynomialCurveComponent

open APolynomialCurveComponent

/-- **Theorem 3.3 (i)**: `η(l, m)` is exact on `Y_h`, stated as the vanishing of all its periods
over based loops. -/
def LiWangEtaExact (Y : APolynomialCurveComponent) : Prop :=
  ∀ γ : ℝ → Y.Yh, Y.IsAdmissibleLoop γ →
    etaPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) = 0

/-- **Theorem 3.3 (ii)**: the periods of `log|m| d log|l| + arg l d arg m`, divided by `4π²`,
lie in `(1/N) ℤ`. -/
def LiWangXiRational (Y : APolynomialCurveComponent) : Prop :=
  ∀ γ : ℝ → Y.Yh, Y.IsAdmissibleLoop γ →
    ∃ k : ℤ, xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) =
      (k : ℝ) / Y.symbolOrder

/-- **Li–Wang, Theorem 3.3**: the symbol `{l, m}` has finite order `N > 0` (Prop. 3.2), and clauses
(i) and (ii) hold. Proved for every instance in `liWangThm33`.

Cited result: arxiv-math-0604057v2#theorem:3.3 -/
def LiWangThm33 (Y : APolynomialCurveComponent) : Prop :=
  0 < Y.symbolOrder ∧ LiWangEtaExact Y ∧ LiWangXiRational Y

end QOU.MassTheory.LiWangRegulatorPeriods
