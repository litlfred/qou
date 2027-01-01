import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Isoformal.CoordinatesBijective

/-!
# Isoformal classes with integral slopes form an affine space

Theorem 3.3.5 of Ramis, Sauloy and Zhang.

Archimedean step: T2 isoformal_affine
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [NormedCommRing R] {μ : ι → ℤ}

variable [Fintype ι] [DecidableEq ι]

/-- **Theorem 3.3.5 of Ramis, Sauloy and Zhang**, over a complete normed commutative ring `R` with a
unit `q`, `‖1/q‖ < 1`; the source has `R = ℂ` and `|q| > 1`.

`K = R({z})` is the ring of convergent Laurent series, with the shift `f(z) ↦ f(qz)`. The slopes
`μ₁ < ⋯ < μ_k` are integers, the pure module `P_i` of rank `r i` has the matrix `z^(μ i) A_i`, and
`a = diag(A_1, …, A_k)` is block diagonal with the inverse `a'`. A module with these graded pieces
has the matrix `A_U = diag(z^(μ i) A_i) + U` with `U` strictly block upper triangular, and `A_U`,
`A_V` are identified when `σ(F) A_V = A_U F` for a block upper triangular `F` with identity
diagonal blocks. The classes form the set `F(P₁, …, P_k)`.

The coefficients of the `U_{ij}` with entries in `K_{ij} = Σ R z^m`, `μ i ≤ m < μ j`, are
coordinates: they give a bijection of `R^N` with the set of classes, where
`N = Σ_{i<j} r_i r_j (μ_j - μ_i)`. So the set of classes is an affine space of dimension `N`.

Cited result: arxiv-0903.0853v3#theorem:3.3.5 -/
theorem isoformal_affine {k : ℕ} (r : Fin k → ℕ) {μ : Fin k → ℤ}
    (hμ : StrictMono μ) [CompleteSpace R]
    {q : Rˣ} (hq : ‖(↑q⁻¹ : R)‖ < 1) {a a' : (Σ i, Fin (r i)) → (Σ i, Fin (r i)) → R}
    (ha : ∀ x y, x.1 ≠ y.1 → a x y = 0) (h1 : blockMul a a' = blockOne) (h2 : blockMul a' a =
        blockOne) :
    (Function.Bijective fun c : Place (fun x : Σ i, Fin (r i) => μ x.1) → R =>
      Quotient.mk (gaugeSetoid (convShift q) (fun x => μ x.1) (diagPart (fun x => μ x.1) a))
        ⟨polyArray c, (polyArray_window c).1⟩) ∧
    (Fintype.card (Place fun x : Σ i, Fin (r i) => μ x.1) : ℤ) =
      ∑ i, ∑ j ∈ Finset.Ioi i, (r i : ℤ) * r j * (μ j - μ i) :=
  ⟨coordinates_bijective hq (fun x y h => ha x y fun e => h (congrArg μ e)) h1 h2, card_place r hμ⟩

end MathlibExt.BirkhoffGuenther
