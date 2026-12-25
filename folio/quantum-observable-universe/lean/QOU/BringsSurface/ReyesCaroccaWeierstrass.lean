import Mathlib.Geometry.Manifold.MFDeriv.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Set.Finite.Basic

/-!
# QOU.BringsSurface.ReyesCaroccaWeierstrass — Reyes-Carocca, Theorem 2 (transitive action on simple Weierstrass points)

-- Ref: [arxiv-2211.08164v2] S. Reyes-Carocca, *Infinitely many Riemann surfaces with a transitive
-- action on the Weierstrass points*, §4, Theorem 2, pp. 6–7 (family `𝒦₃` and its exclusions: §2).

**Scope.** For a compact Riemann surface `X` of genus `g > 2`: `Aut(X)` acts transitively on the
Weierstrass points of `X` **and** these points are simple (weight 1) **iff** either
(1) `g = 4` and `X ≅` Bring's curve, or
(2) `g = 3` and `X ≅ 𝒞_t : x⁴ + y⁴ + z⁴ + t(x²y² + y²z² + z²x²) = 0` for some `t` with
`t ∉ {−1, ±2}` (the standing exclusions of the Kuribayashi–Komiya family `𝒦₃`, §2) and `t ≠ 0, 3`.

**What Mathlib lacks, and the foundations.** Mathlib has compact complex manifolds
(`ChartedSpace ℂ`, `IsManifold 𝓘(ℂ) ∞`, `MDifferentiable`) — used for `CompactRiemannSurface`
and for biholomorphisms (a homeomorphism holomorphic in both directions). It lacks meromorphic
functions on a Riemann surface, the Riemann–Roch dimensions `ℓ(nP)`, genus, and the analytic
curve of a projective variety. `WeierstrassTheory` carries these as data with the properties that
pin them down as far as Mathlib can state them:
* `ell X P n = ℓ(nP) = dim L(nP)`, with `ℓ(0) = 1`, steps of `0` or `1`, `ℓ(P) = 1` in genus
  `≥ 1`, Riemann–Roch `ℓ(nP) = n + 1 − g` for `n ≥ 2g − 1`, and invariance under biholomorphisms;
* Weierstrass points finite in number, with total weight `(g − 1) g (g + 1)` for `g ≥ 2`
  (the classical count `g³ − g`);
* `cutOut X n I`: "`X` is biholomorphic to the Riemann surface of the smooth projective curve in
  `ℙⁿ` cut out by the homogeneous polynomials `I`" — invariant under biholomorphism, unique up to
  biholomorphism, with the two curves of the theorem existing and having genus 4 and 3.
The gap sequence and the weight are then **defined** from `ell` (`weightOf`), exactly as in the
classical theory (`n` is a gap at `P` iff `ℓ(nP) = ℓ((n − 1)P)`; `w(P) = Σ gaps − g(g+1)/2`).
The statement is relative to any instance of `WeierstrassTheory`.

**Bring's curve and `𝒞_t` are concrete.** `bringEqs` is Bring's curve in `ℙ⁴`
(`Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`) and `kkQuartic t` the Kuribayashi–Komiya quartic, both honest
`MvPolynomial`s over `ℂ`.

**Reading.** "Isomorphic" is biholomorphic (`cutOut` is invariant under biholomorphism, so
`cutOut X …` already means "`X ≅` the curve"). Klein's quartic is `𝒞_{t₀}`, `t₀ = (3/2)(−1 ± √7 i)`
(the source prints `7i`),
and is *included* in (2) (it has 24 simple Weierstrass points, transitively permuted); the
exclusions `t ≠ 0` (Fermat) and `t ≠ 3` are those of the source's Theorem 2 — there the
Weierstrass points form one orbit of length 12 and have weight 2 (§4, after [18]).

**Degenerate instances.** `ell` is not tied to actual meromorphic functions; an instance could
assign a gap structure no curve has. The total-weight field forces Weierstrass points to exist in
every genus `≥ 2` (weight sum `g³ − g > 0`), which excludes the instance "no Weierstrass points",
on which the transitivity clause would be vacuous.

**Proved here.** `card_weierstrass_of_simple`: in any `WeierstrassTheory`, if all Weierstrass
points of `X` are simple then there are exactly `(g − 1) g (g + 1)` of them — 60 for Bring's curve
(the "60 Weierstrass points" of `brings-surface/chi-minus-six-chain.md`, Step 5) and 24 for `𝒞_t`.

§7c: the base field is `ℂ`, because the source's surfaces are compact Riemann surfaces and its
curves are complex projective curves; genus, gaps and weights are natural numbers (`ℕ`).

The cited result is the named hypothesis `ReyesCaroccaThm2`; no axiom, no `sorry`.
-/

namespace QOU.BringsSurface.ReyesCaroccaWeierstrass

open scoped Manifold ContDiff
open MvPolynomial

/-- A compact connected Riemann surface (Mathlib's complex manifold structure). -/
structure CompactRiemannSurface where
  X : Type
  [top : TopologicalSpace X]
  [t2 : T2Space X]
  [compact : CompactSpace X]
  [connected : ConnectedSpace X]
  [charted : ChartedSpace ℂ X]
  [manifold : IsManifold 𝓘(ℂ) ∞ X]

attribute [instance] CompactRiemannSurface.top CompactRiemannSurface.t2
  CompactRiemannSurface.compact CompactRiemannSurface.connected
  CompactRiemannSurface.charted CompactRiemannSurface.manifold

/-- A biholomorphism: a homeomorphism that is holomorphic, with holomorphic inverse. -/
def IsBiholomorphism {X Y : CompactRiemannSurface} (φ : X.X ≃ₜ Y.X) : Prop :=
  MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ ∧ MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm

/-- `X` and `Y` are biholomorphic (isomorphic as Riemann surfaces). -/
def Biholomorphic (X Y : CompactRiemannSurface) : Prop :=
  ∃ φ : X.X ≃ₜ Y.X, IsBiholomorphism φ

/-- The Weierstrass weight of a point, from its genus `g` and its dimension sequence
`e n = ℓ(nP)`: `n ∈ [1, 2g − 1]` is a gap iff `e n = e (n − 1)`, and
`w(P) = Σ_{gaps} n − g(g + 1)/2`. -/
def weightOf (g : ℕ) (e : ℕ → ℕ) : ℕ :=
  (∑ n ∈ Finset.Icc 1 (2 * g - 1), if e n = e (n - 1) then n else 0) - g * (g + 1) / 2

/-- Bring's curve in `ℙ⁴`: `Σ xᵢ = Σ xᵢ² = Σ xᵢ³ = 0`. -/
noncomputable def bringEqs : Set (MvPolynomial (Fin 5) ℂ) :=
  {∑ i, X i, ∑ i, X i ^ 2, ∑ i, X i ^ 3}

/-- The Kuribayashi–Komiya quartic `𝒞_t : x⁴ + y⁴ + z⁴ + t(x²y² + y²z² + z²x²) = 0` in `ℙ²`. -/
noncomputable def kkQuartic (t : ℂ) : MvPolynomial (Fin 3) ℂ :=
  X 0 ^ 4 + X 1 ^ 4 + X 2 ^ 4 +
    C t * (X 0 ^ 2 * X 1 ^ 2 + X 1 ^ 2 * X 2 ^ 2 + X 2 ^ 2 * X 0 ^ 2)

/-- The standing exclusions of the family `𝒦₃` (§2): `t ∉ {−1, 2, −2}`. -/
def KKAdmissible (t : ℂ) : Prop := t ≠ -1 ∧ t ≠ 2 ∧ t ≠ -2

/-- **Foundation: genus, Riemann–Roch dimensions `ℓ(nP)` and algebraic models of compact Riemann
surfaces.** Mathlib has none of these. Every field records a classical property of the object it
stands for; the cited theorem is stated relative to any instance. -/
structure WeierstrassTheory where
  /-- The genus. -/
  genus : CompactRiemannSurface → ℕ
  /-- `ell X P n = ℓ(nP)`, the dimension of the space of meromorphic functions with poles only at
  `P`, of order `≤ n`. -/
  ell : (X : CompactRiemannSurface) → X.X → ℕ → ℕ
  ell_zero : ∀ X P, ell X P 0 = 1
  ell_mono : ∀ X P n, ell X P n ≤ ell X P (n + 1)
  ell_step : ∀ X P n, ell X P (n + 1) ≤ ell X P n + 1
  /-- In genus `≥ 1` there is no meromorphic function with a single simple pole. -/
  ell_one : ∀ X P, 1 ≤ genus X → ell X P 1 = 1
  /-- Riemann–Roch in the non-special range. -/
  riemannRoch : ∀ X P n, 2 * genus X - 1 ≤ n → ell X P n = n + 1 - genus X
  genus_iso : ∀ X Y, Biholomorphic X Y → genus X = genus Y
  ell_iso : ∀ (X Y : CompactRiemannSurface) (φ : X.X ≃ₜ Y.X), IsBiholomorphism φ →
    ∀ P n, ell Y (φ P) n = ell X P n
  /-- Finitely many Weierstrass points. -/
  weierstrass_finite : ∀ X, {P : X.X | weightOf (genus X) (ell X P) ≠ 0}.Finite
  /-- Total weight `(g − 1) g (g + 1)` in genus `≥ 2`. -/
  total_weight : ∀ X, 2 ≤ genus X →
    ∑ P ∈ (weierstrass_finite X).toFinset, weightOf (genus X) (ell X P) =
      (genus X - 1) * genus X * (genus X + 1)
  /-- `cutOut X n I`: `X` is biholomorphic to the Riemann surface of the smooth projective curve
  in `ℙⁿ` cut out by `I`. -/
  cutOut : CompactRiemannSurface → (n : ℕ) → Set (MvPolynomial (Fin (n + 1)) ℂ) → Prop
  cutOut_iso : ∀ X Y n I, Biholomorphic X Y → cutOut X n I → cutOut Y n I
  cutOut_unique : ∀ X Y n I, cutOut X n I → cutOut Y n I → Biholomorphic X Y
  bring_exists : ∃ X, cutOut X 4 bringEqs
  bring_genus : ∀ X, cutOut X 4 bringEqs → genus X = 4
  kk_exists : ∀ t, KKAdmissible t → ∃ X, cutOut X 2 {kkQuartic t}
  kk_genus : ∀ t X, KKAdmissible t → cutOut X 2 {kkQuartic t} → genus X = 3

namespace WeierstrassTheory

variable (T : WeierstrassTheory)

/-- `P` is a Weierstrass point of `X`. -/
def IsWeierstrass (X : CompactRiemannSurface) (P : X.X) : Prop :=
  weightOf (T.genus X) (T.ell X P) ≠ 0

/-- `Aut(X)` acts transitively on the Weierstrass points. -/
def AutTransitiveOnWeierstrass (X : CompactRiemannSurface) : Prop :=
  ∀ P Q, T.IsWeierstrass X P → T.IsWeierstrass X Q →
    ∃ φ : X.X ≃ₜ X.X, IsBiholomorphism φ ∧ φ P = Q

/-- All Weierstrass points of `X` are simple (weight 1). -/
def WeierstrassSimple (X : CompactRiemannSurface) : Prop :=
  ∀ P, T.IsWeierstrass X P → weightOf (T.genus X) (T.ell X P) = 1

/-- If every Weierstrass point is simple, there are exactly `(g − 1) g (g + 1)` of them. -/
theorem card_weierstrass_of_simple (X : CompactRiemannSurface) (hg : 2 ≤ T.genus X)
    (hs : T.WeierstrassSimple X) :
    (T.weierstrass_finite X).toFinset.card = (T.genus X - 1) * T.genus X * (T.genus X + 1) := by
  rw [← T.total_weight X hg, Finset.card_eq_sum_ones]
  refine Finset.sum_congr rfl fun P hP => ?_
  have hW : T.IsWeierstrass X P := (T.weierstrass_finite X).mem_toFinset.1 hP
  exact (hs P hW).symm

/-- For Bring's curve (genus 4) with simple Weierstrass points: exactly 60 of them. -/
theorem card_weierstrass_bring (X : CompactRiemannSurface) (hX : T.cutOut X 4 bringEqs)
    (hs : T.WeierstrassSimple X) : (T.weierstrass_finite X).toFinset.card = 60 := by
  have h := T.card_weierstrass_of_simple X (by rw [T.bring_genus X hX]; norm_num) hs
  rw [h, T.bring_genus X hX]

/-- For `𝒞_t` (genus 3) with simple Weierstrass points: exactly 24 of them. -/
theorem card_weierstrass_kk (t : ℂ) (ht : KKAdmissible t) (X : CompactRiemannSurface)
    (hX : T.cutOut X 2 {kkQuartic t}) (hs : T.WeierstrassSimple X) :
    (T.weierstrass_finite X).toFinset.card = 24 := by
  have h := T.card_weierstrass_of_simple X (by rw [T.kk_genus t X ht hX]; norm_num) hs
  rw [h, T.kk_genus t X ht hX]

end WeierstrassTheory

open WeierstrassTheory

/-- **Reyes-Carocca, Theorem 2** (named hypothesis). For every compact Riemann surface of genus
`g > 2`: `Aut(X)` is transitive on the Weierstrass points and they are simple iff `g = 4` and
`X ≅` Bring's curve, or `g = 3` and `X ≅ 𝒞_t` for an admissible `t ≠ 0, 3`.

Cited result: arxiv-2211.08164v2#theorem:2 -/
def ReyesCaroccaThm2 (T : WeierstrassTheory) : Prop :=
  ∀ X : CompactRiemannSurface, 2 < T.genus X →
    ((T.AutTransitiveOnWeierstrass X ∧ T.WeierstrassSimple X) ↔
      ((T.genus X = 4 ∧ T.cutOut X 4 bringEqs) ∨
        (T.genus X = 3 ∧ ∃ t : ℂ, KKAdmissible t ∧ t ≠ 0 ∧ t ≠ 3 ∧
          T.cutOut X 2 {kkQuartic t})))

/-- Under Theorem 2, Bring's curve has exactly 60 Weierstrass points. -/
theorem bring_card_sixty (T : WeierstrassTheory) (h : ReyesCaroccaThm2 T)
    (X : CompactRiemannSurface) (hX : T.cutOut X 4 bringEqs) :
    (T.weierstrass_finite X).toFinset.card = 60 := by
  have hg : T.genus X = 4 := T.bring_genus X hX
  have hs := ((h X (by rw [hg]; norm_num)).2 (Or.inl ⟨hg, hX⟩)).2
  exact T.card_weierstrass_bring X hX hs

end QOU.BringsSurface.ReyesCaroccaWeierstrass
