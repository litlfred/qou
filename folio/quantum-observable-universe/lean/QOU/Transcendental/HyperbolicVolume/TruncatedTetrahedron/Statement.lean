import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Defs
import Mathlib.Analysis.Meromorphic.TrailingCoefficient
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

/-!
# Statement of Costantino, Theorem 1.2

The growth of the quantum `6j`-symbols of hyperbolic type at `q = exp(2πi/n)` is twice the volume
of a truncated tetrahedron.

**How the source is read.**

* A half-integer `b` is given by the natural number `c = 2b`, so the symbol has the six entries
  `c 0, …, c 5`, and `(0,1,2)`, `(0,4,5)`, `(3,1,5)`, `(3,4,2)` are its triples.
* The symbol contains the square roots of four rational functions of `q^{1/2}`. `sixJSq` is its
  square, which needs no choice of roots. The evaluation `ev` of the source, the leading
  coefficient of the Laurent expansion, is multiplicative. So
  `(2π/n) log |ev(6j)| = (π/n) log |ev(6j²)|`, which is what `growth` says.
* The branch of `q^{1/2}` is the principal one, which is holomorphic near `exp(2πi/n)` for `n ≥ 3`.
* The third triple in Definition 3.2 of the source reads `(3,2,5)`. This is a misprint for
  `(3,1,5)`, as in Definition 3.1.
* The truncated tetrahedron with given angles exists and is unique up to isometry by Theorem 2.3 of
  the source, which it quotes. Existence is part of the statement here, so that the limit does not
  hold for want of a tetrahedron.

This is a statement, not a proof.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Definitions 3.1 and 3.2, Theorems 1.2, 2.3 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology QOU.FluidDynamics

/-- The four triples of entries of a `6j`-symbol. -/
def triple : Fin 4 → Fin 3 → Fin 6 := ![![0, 1, 2], ![0, 4, 5], ![3, 1, 5], ![3, 4, 2]]

/-- The three quadruples of entries, each made of two opposite pairs. -/
def square : Fin 3 → Fin 4 → Fin 6 := ![![0, 3, 1, 4], ![0, 3, 2, 5], ![1, 4, 2, 5]]

/-- The quantum factorial `[k]!` with `[j] = (r^j - r^{-j}) / (r - r⁻¹)`, where `r = q^{1/2}`. -/
noncomputable def qFact (r : ℂ) (k : ℕ) : ℂ :=
  ∏ j ∈ Finset.range k, (r ^ (j + 1) - (r ^ (j + 1))⁻¹) / (r - r⁻¹)

/-- **An admissible triple** of half-integers, given by their doubles. -/
def Admissible (x : Fin 3 → ℕ) : Prop :=
  2 ∣ ∑ i, x i ∧ ∀ i, 2 * x i ≤ ∑ j, x j

/-- The square of the triangle coefficient `Δ`. -/
noncomputable def triangleSq (r : ℂ) (x : Fin 3 → ℕ) : ℂ :=
  (∏ i, qFact r ((∑ j, x j - 2 * x i) / 2)) / qFact r ((∑ j, x j) / 2 + 1)

/-- The sum over `z` in the `6j`-symbol. -/
noncomputable def racah (r : ℂ) (c : Fin 6 → ℕ) : ℂ :=
  let T : Fin 4 → ℕ := fun i => (∑ j, c (triple i j)) / 2
  let Q : Fin 3 → ℕ := fun i => (∑ j, c (square i j)) / 2
  ∑ z ∈ (Finset.range (Q 0 + 1)).filter (fun z => (∀ i, T i ≤ z) ∧ ∀ i, z ≤ Q i),
    (-1) ^ z * qFact r (z + 1) / ((∏ i, qFact r (z - T i)) * ∏ i, qFact r (Q i - z))

/-- **The square of the quantum `6j`-symbol** as a function of `r = q^{1/2}`. -/
noncomputable def sixJSq (r : ℂ) (c : Fin 6 → ℕ) : ℂ :=
  (∏ i, triangleSq r (c ∘ triple i)) * ((Complex.I ^ (∑ i, c i))⁻¹ * racah r c) ^ 2

/-- `(2π/n) log |ev_n(6j)|`. -/
noncomputable def growth (n : ℕ) (c : Fin 6 → ℕ) : ℝ :=
  Real.pi / n * Real.log ‖meromorphicTrailingCoeffAt
    (fun q : ℂ => sixJSq (q ^ (1 / 2 : ℂ)) c) (Complex.exp (2 * Real.pi * Complex.I / n))‖

/-- `θ` is **of hyperbolic type**. -/
def IsHyperbolicType (θ : Fin 6 → ℝ) : Prop :=
  (∀ i, θ i ∈ Set.Icc 0 1) ∧ ∀ i, 1 < ∑ j, θ (triple i j) ∧ ∑ j, θ (triple i j) < 2 ∧
    ∀ k, 0 < ∑ j, θ (triple i j) - 2 * θ (triple i k) ∧
      ∑ j, θ (triple i j) - 2 * θ (triple i k) < 1

/-- **Costantino, Theorem 1.2**: for `θ` of hyperbolic type and admissible `bⁿ` with `bⁿ/n → θ`,
the growth of the `6j`-symbols of `bⁿ` at `exp(2πi/n)` is `2 Vol(T(α))` with
`αᵢ = |2π(θᵢ - 1/2)|`.
Cited result: arxiv-math-0611399v4#theorem:1.2 -/
def SixJVolume : Prop :=
  ∀ θ : Fin 6 → ℝ, IsHyperbolicType θ →
    (∃ S, IsTruncated (fun i => |2 * Real.pi * (θ i - 1 / 2)|) S) ∧
    ∀ S, IsTruncated (fun i => |2 * Real.pi * (θ i - 1 / 2)|) S →
      ∀ c : ℕ → Fin 6 → ℕ, (∀ n i, Admissible (c n ∘ triple i)) →
        (∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) →
        Tendsto (fun n => growth n (c n)) atTop (𝓝 (2 * (H3.vol S).toReal))

end QOU.HyperbolicVolume.TruncatedTetrahedron
