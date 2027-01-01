import BraidKnotOctonion.MilnorTriple.Longitude
import Mathlib.AlgebraicTopology.FundamentalGroupoid.Basic
import QOU.Transcendental.FluidDynamics.TripleLinking.Degree

/-!
# Pontryagin's and Milnor's invariants of three-component links: definitions: definitions

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants`.

-- Ref: [dgkmsv2009] Theorem A and Remark 1
-- Ref: [milnor1954] J. Milnor, *Link groups*
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple

namespace QOU.TripleLinking

/-- A knot in `S³`: a simple closed curve of period `1` with a continuous derivative that has no zero. -/
structure Knot (X : ℝ → S3) : Prop where
  smooth : ContDiff ℝ 1 fun s => (X s).v
  periodic : ∀ s, X (s + 1) = X s
  regular : ∀ s, deriv (fun s => (X s).v) s ≠ 0
  simple : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, X s = X t → s = t

/-- An ordered oriented link in `S³` with three parametrized components. -/
structure Link3 where
  X : ℝ → S3
  Y : ℝ → S3
  Z : ℝ → S3
  hX : Knot X
  hY : Knot Y
  hZ : Knot Z
  hXY : ∀ s t, X s ≠ Y t
  hYZ : ∀ t u, Y t ≠ Z u
  hZX : ∀ u s, Z u ≠ X s

/-- `n` is the linking number of two disjoint closed curves of period `1`. -/
def IsLink (γ η : ℝ → S3) (n : ℤ) : Prop :=
  ∀ p : S3, (∀ s ∈ Icc (0 : ℝ) 1, γ s ≠ p) → (∀ t ∈ Icc (0 : ℝ) 1, η t ≠ p) → link p 1 1 γ η = n

end QOU.TripleLinking

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple

namespace QOU.TripleLinking

namespace Link3

/-- `p`, `q`, `r` are the pairwise linking numbers. -/
def HasLinking (L : Link3) (p q r : ℤ) : Prop := IsLink L.Y L.Z p ∧ IsLink L.Z L.X q ∧ IsLink L.X L.Y r

/-- The complement of the first two components. -/
def Compl (L : Link3) : Type := {x : S3 // (∀ s, L.X s ≠ x) ∧ ∀ t, L.Y t ≠ x}

noncomputable instance (L : Link3) : TopologicalSpace L.Compl := instTopologicalSpaceSubtype

/-- The base point `Z(0)`. -/
def base (L : Link3) : L.Compl := ⟨L.Z 0, fun s => (L.hZX 0 s).symm, fun t => L.hYZ t 0⟩

/-- The loop `c` in the complement of the first two components runs through the curve `γ`. -/
def Runs (L : Link3) (c : Path L.base L.base) (γ : ℝ → S3) : Prop := ∀ s : unitInterval, (c s).1 = γ s

/-- **Milnor's triple linking number** of a link whose linking numbers vanish modulo `d`. -/
def IsMilnor (L : Link3) (d : ℕ) (m : ZMod d) : Prop :=
  ∃ φ : Path.Homotopic.Quotient L.base L.base → Magnus (ZMod d),
    (∀ c c', φ (Path.Homotopic.Quotient.trans c c') = φ c * φ c') ∧
    (∀ (c : Path L.base L.base) (γ : ℝ → S3), L.Runs c γ → S3.ClosedCurve 1 γ → ∀ k l : ℤ, IsLink γ L.X k → IsLink γ L.Y l →
      (φ ⟦c⟧).a = k ∧ (φ ⟦c⟧).b = l) ∧
    ∀ c : Path L.base L.base, L.Runs c L.Z → φ ⟦c⟧ = ⟨0, 0, m⟩

/-- The characteristic map `T³ → S²`, as a periodic map on `ℝ³`. -/
noncomputable def char (L : Link3) (x : E3) : E3 := charMap (L.X (x 0)) (L.Y (x 1)) (L.Z (x 2))

end Link3

end QOU.TripleLinking

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple

namespace QOU.TripleLinking

/-- A map with period `1` in each variable. -/
def Periodic3 {A : Type*} (f : E3 → A) : Prop := ∀ (x : E3) (i : Fin 3), f (x + Pi.single i 1) = f x

/-- Two maps `T³ → S²` are homotopic. -/
def Homotopic3 (g g' : E3 → E3) : Prop :=
  ∃ H : ℝ × E3 → E3, Continuous H ∧ (∀ x, H (0, x) = g x) ∧ (∀ x, H (1, x) = g' x) ∧
    (∀ τ, Periodic3 fun x => H (τ, x)) ∧ ∀ q, nrm (H q) = 1

/-- The degree of a map `w : T³ → S³`: the integral of the pulled back volume form, divided by the volume `2π²`. -/
noncomputable def deg3 (w : E3 → S3) : ℝ :=
  (2 * π ^ 2)⁻¹ * ∫ x in Icc (0 : E3) 1, det4 (w x).v (fderiv ℝ (fun x => (w x).v) x (Pi.single 0 1))
    (fderiv ℝ (fun x => (w x).v) x (Pi.single 1 1)) (fderiv ℝ (fun x => (w x).v) x (Pi.single 2 1))

/-- **Pontryagin's invariant** `ν(g, g') = n`: `g` is homotopic to `w g' w̄` for a map `w : T³ → S³` of degree `-n`. -/
def IsPontryagin (g g' : E3 → E3) (n : ℤ) : Prop :=
  ∃ w : E3 → S3, (ContDiff ℝ 1 fun x => (w x).v) ∧ Periodic3 w ∧ deg3 w = -n ∧ Homotopic3 g fun x => -rotL (w x) (g' x)

end QOU.TripleLinking
