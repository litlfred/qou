import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Zero derivative means constant, from integration

The `const` axiom of `DolbeaultStructure` ("`d f = 0` on a connected open set makes `f`
constant") is the dual of an integration statement, in the shape of the QOU axiom of
non-degenerate integration. This file proves the duality as pre-fibre algebra over a
commutative ring.

Data: functions `F` with a constant `one`, compactly supported top forms `Ω`, the pairing
`P f ω = ∫ f ω` (so `∫ ω = P one ω`), and the exterior derivative `dc : Ω₁ → Ω` on compactly
supported 1-forms. Hypotheses:

* **non-degenerate integration**: `P f = 0` forces `f = 0`;
* **exactness**: a top form with `∫ ω = 0` is `dc η` (compactly supported Poincaré lemma; this is
  where connectedness lives: on two disjoint discs it fails exactly as `const` does);
* **normalisation**: some `ω₀` has `∫ ω₀ = 1`.

Then `f` orthogonal to every exact form is the constant `(P f ω₀) • one`
(`eq_smul_one_of_integration`). With **Stokes** as integration by parts,
`∫ f · dc η = -⟪d f, η⟫`, a function with `d f = 0` is such an `f`
(`eq_smul_one_of_stokes`).
-/

namespace QOU.Archimedean.BlochRigidity

/-- Pre-fibre `R`-bilinear integration pairing `X → Y → R`, stated without passing through
the post-transcription `R-Mod` fibre. -/
structure IntegrationPairing (R X Y : Type*) [CommRing R]
    [AddCommGroup X] [SMul R X] [AddCommGroup Y] [SMul R Y] where
  eval : X → Y → R
  sub_left : ∀ x₁ x₂ y, eval (x₁ - x₂) y = eval x₁ y - eval x₂ y
  smul_left : ∀ (r : R) x y, eval (r • x) y = r * eval x y
  sub_right : ∀ x y₁ y₂, eval x (y₁ - y₂) = eval x y₁ - eval x y₂
  smul_right : ∀ x (r : R) y, eval x (r • y) = r * eval x y

instance {R X Y : Type*} [CommRing R] [AddCommGroup X] [SMul R X] [AddCommGroup Y] [SMul R Y] :
    CoeFun (IntegrationPairing R X Y) (fun _ => X → Y → R) :=
  ⟨IntegrationPairing.eval⟩

variable {R F Ω₁ Ω : Type*} [CommRing R] [AddCommGroup F] [SMul R F]
  [AddCommGroup Ω] [SMul R Ω]

/-- **Bridge lemma.** Non-degenerate integration plus exactness: a function orthogonal to all
exact top forms is constant. -/
theorem eq_smul_one_of_integration (P : IntegrationPairing R F Ω) (one : F) (dc : Ω₁ → Ω)
    (hnd : ∀ f : F, (∀ ω, P f ω = 0) → f = 0)
    (hexact : ∀ ω : Ω, P one ω = 0 → ∃ η, dc η = ω)
    {ω₀ : Ω} (hω₀ : P one ω₀ = 1)
    {f : F} (hflat : ∀ η, P f (dc η) = 0) :
    f = P f ω₀ • one := by
  apply sub_eq_zero.1
  apply hnd
  intro ω
  obtain ⟨η, hη⟩ := hexact (ω - P one ω • ω₀) (by
    rw [P.sub_right, P.smul_right, hω₀, mul_one, sub_self])
  have h := hflat η
  rw [hη, P.sub_right, P.smul_right] at h
  rw [P.sub_left, P.smul_left]
  linear_combination h

/-- **Bridge lemma, with Stokes.** If integration by parts holds,
`∫ f · dc η = -⟪d f, η⟫`, then `d f = 0` makes `f` constant. -/
theorem eq_smul_one_of_stokes {Ω₁' : Type*} [Zero Ω₁']
    (P : IntegrationPairing R F Ω) (one : F) (dc : Ω₁ → Ω)
    (d : F → Ω₁') (Q : Ω₁' → Ω₁ → R)
    (hQ0 : ∀ η, Q 0 η = 0)
    (hstokes : ∀ f η, P f (dc η) = -Q (d f) η)
    (hnd : ∀ f : F, (∀ ω, P f ω = 0) → f = 0)
    (hexact : ∀ ω : Ω, P one ω = 0 → ∃ η, dc η = ω)
    {ω₀ : Ω} (hω₀ : P one ω₀ = 1)
    {f : F} (hdf : d f = 0) :
    f = P f ω₀ • one :=
  eq_smul_one_of_integration P one dc hnd hexact hω₀ fun η => by
    rw [hstokes, hdf, hQ0, neg_zero]

end QOU.Archimedean.BlochRigidity
