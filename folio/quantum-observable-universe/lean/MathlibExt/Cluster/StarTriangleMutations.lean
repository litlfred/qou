import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.FinCases
import MathlibExt.Cluster.SeedMutation

/-!
# The star–triangle move is four cluster mutations (Goncharov–Kenyon, Lemma 5.11)

Goncharov and Kenyon attach to a graph `G` on a surface the bipartite graph `Γ_G`, and with it a
seed whose mutable directions are the faces of `Γ_G`. A star–triangle move of `G` changes nine
faces of `Γ_G`. Lemma 5.11 says that it is the composition of four mutations, at the faces
`0, 1, 2, 0` in the numbering below, and that these mutations restrict to the star–triangle
transformation on the coordinates that come from `G`. This file proves

* `seqE_eq`: the four mutations turn the exchange matrix of the triangle graph into that of the
  star graph;
* `seqA_star`: on the image of `j : B_G → A_{Γ_G}`, (55), the four `A`-mutations are the cube
  recurrence (61), `b₀ b₇ = b₁ b₄ + b₂ b₅ + b₃ b₆`;
* `seqX_star`: on the image of `i : R_G → X_{Γ_G}`, (57), the four `X`-mutations are the
  star–triangle transformation (50) of conductances, `Cᵢ cᵢ = c₁ c₂ + c₂ c₃ + c₃ c₁`;
* `cube_recurrence_iff`: under (58), which expresses conductances by the `B`-coordinates, (61) and
  (50) are the same equation.

The rest of the graph is arbitrary: `J` is the set of the other faces, and `ρ` the contribution to
the exchange matrix of the white vertices outside. The nine faces are assumed to be distinct, as in
the figures of the source. Coordinates lie in any commutative ring. For the `A`-coordinates nothing
is assumed to be invertible, since the exchange relations hold as polynomial identities. For the
`X`-coordinates, `c₂ + c₃` and `c₁ c₂ + c₂ c₃ + c₃ c₁` have to be units; they are units for positive
real conductances.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), Lemma 5.11, (50), (55), (57), (58), (61). [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.StarTriangle

open Finset Seed

/-! ## The faces around the move

The graph `Γ_G` has the vertices and faces of `G` as black vertices and the edges of `G` as white
vertices, and its faces are quadrilaterals. Around a triangle of `G` with inner face `b₀`, corners
`b₁, b₂, b₃` and outer faces `b₄, b₅, b₆` (`bᵢ₊₃` across the edge opposite `bᵢ`) there are nine
faces of `Γ_G`. They are numbered `0, …, 8` and have the black vertices

`b₀b₁, b₀b₂, b₀b₃; b₁b₅, b₁b₆, b₂b₄, b₂b₆, b₃b₄, b₃b₅`.

After the move the inner black vertex is the centre `b₇` of the star, and the first three faces are
`b₇b₄, b₇b₆, b₇b₅`; the other six are the same as before. -/

/-- The exchange matrix contributed by a family of white vertices, given by the four faces around
each of them in cyclic order: `ε f g` counts how often `g` follows `f` minus how often `f`
follows `g`. -/
def ofWhite {I W : Type*} [DecidableEq I] [Fintype W] (c : W → Fin 4 → I) (f g : I) : ℤ :=
  ∑ w, ∑ i, ((if c w i = f ∧ c w (i + 1) = g then 1 else 0)
    - (if c w i = g ∧ c w (i + 1) = f then 1 else 0))

/-- The faces around the three edges of the triangle. -/
def whiteTriangle : Fin 3 → Fin 4 → Fin 9 := ![![2, 7, 5, 1], ![0, 3, 8, 2], ![1, 6, 4, 0]]

/-- The faces around the three edges of the star. -/
def whiteStar : Fin 3 → Fin 4 → Fin 9 := ![![3, 2, 1, 4], ![6, 1, 0, 5], ![7, 0, 2, 8]]

/-- The four mutations of the local exchange matrix turn the triangle into the star. -/
theorem local_mutE :
    mutE (mutE (mutE (mutE (ofWhite whiteTriangle) 0) 1) 2) 0 = ofWhite whiteStar := by
  decide +kernel

/-! ## The rest of the graph -/

section Global

variable {J : Type*} [DecidableEq J]

/-- The exchange matrix of the whole graph: the local part `E` and the contribution `ρ` of the
white vertices outside. -/
def glue (E : Fin 9 → Fin 9 → ℤ) (ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ) : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ
  | .inl i, .inl j => E i j + ρ (.inl i) (.inl j)
  | x, y => ρ x y

/-- `ρ` does not involve the three inner faces: their edges all end at the three white vertices of
the move. -/
def Outside (ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ) : Prop :=
  ∀ k : Fin 9, k.val < 3 → ∀ x, ρ x (.inl k) = 0 ∧ ρ (.inl k) x = 0

theorem mutE_glue {E : Fin 9 → Fin 9 → ℤ} {ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ} (hρ : Outside ρ)
    {k : Fin 9} (hk : k.val < 3) : mutE (glue E ρ) (.inl k) = glue (mutE E k) ρ := by
  have h := hρ k hk
  funext x y
  rcases x with i | x <;> rcases y with j | y
  · by_cases hi : i = k
    · subst hi; simp [mutE, glue, h]
    · by_cases hj : j = k
      · subst hj; simp [mutE, glue, h]
      · simp [mutE, glue, h, hi, hj]; ring
  · by_cases hi : i = k
    · subst hi; simp [mutE, glue, h]
    · simp [mutE, glue, h, hi]
  · by_cases hj : j = k
    · subst hj; simp [mutE, glue, h]
    · simp [mutE, glue, h, hj]
  · simp [mutE, glue, h]

variable {R : Type*} [CommRing R]

omit [DecidableEq J] in
theorem isMutA_glue [Fintype J] {E : Fin 9 → Fin 9 → ℤ} {ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ}
    (hρ : Outside ρ) {k : Fin 9} (hk : k.val < 3) {A A' : Fin 9 → R} (h : IsMutA E k A A')
    (A₀ : J → R) : IsMutA (glue E ρ) (.inl k) (Sum.elim A A₀) (Sum.elim A' A₀) where
  other x hx := by
    rcases x with i | x
    · exact h.other i fun e => hx (by rw [e])
    · rfl
  exchange := by
    have := hρ k hk
    simpa [glue, this, Fintype.prod_sum_type] using h.exchange

omit [DecidableEq J] in
theorem isMutX_glue {E : Fin 9 → Fin 9 → ℤ} {ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ}
    (hρ : Outside ρ) {k : Fin 9} (hk : k.val < 3) {X X' : Fin 9 → Rˣ} (h : IsMutX E k X X')
    (X₀ : J → Rˣ) : IsMutX (glue E ρ) (.inl k) (Sum.elim X X₀) (Sum.elim X' X₀) where
  centre := h.centre
  zero x hx h0 := by
    rcases x with i | x
    · exact h.zero i (fun e => hx (by rw [e])) (by simpa [glue, hρ k hk] using h0)
    · rfl
  other x hx h0 := by
    rcases x with i | x
    · have := h.other i (fun e => hx (by rw [e])) (by simpa [glue, hρ k hk] using h0)
      simpa [glue, hρ k hk] using this
    · exact absurd (hρ k hk (.inr x)).1 h0

end Global

/-! ## The four local mutations in coordinates -/

section Local

variable {R : Type*} [CommRing R]

/-- The exchange matrices along the four mutations. -/
def E₀ : Fin 9 → Fin 9 → ℤ := ofWhite whiteTriangle
/-- After the first mutation. -/
def E₁ : Fin 9 → Fin 9 → ℤ := mutE E₀ 0
/-- After the second mutation. -/
def E₂ : Fin 9 → Fin 9 → ℤ := mutE E₁ 1
/-- After the third mutation. -/
def E₃ : Fin 9 → Fin 9 → ℤ := mutE E₂ 2

theorem col₀ : ∀ i, E₀ i 0 = ![0, -1, 1, -1, 1, 0, 0, 0, 0] i := by decide +kernel
theorem col₁ : ∀ i, E₁ i 1 = ![-1, 0, 0, 0, 1, 1, -1, 0, 0] i := by decide +kernel
theorem col₂ : ∀ i, E₂ i 2 = ![1, 0, 0, -1, 0, 0, 0, -1, 1] i := by decide +kernel
theorem col₃ : ∀ i, E₃ i 0 = ![0, -1, 1, 0, 0, 1, 0, -1, 0] i := by decide +kernel

/-- The map `j` of (55) on the nine faces, before the move. -/
def jTriangle (b₀ b₁ b₂ b₃ b₄ b₅ b₆ : R) : Fin 9 → R :=
  ![b₀ * b₁, b₀ * b₂, b₀ * b₃, b₁ * b₅, b₁ * b₆, b₂ * b₄, b₂ * b₆, b₃ * b₄, b₃ * b₅]

/-- The map `j` of (55) on the nine faces, after the move. -/
def jStar (b₇ b₁ b₂ b₃ b₄ b₅ b₆ : R) : Fin 9 → R :=
  ![b₇ * b₄, b₇ * b₆, b₇ * b₅, b₁ * b₅, b₁ * b₆, b₂ * b₄, b₂ * b₆, b₃ * b₄, b₃ * b₅]

theorem isMutA_of_eq {E : Fin 9 → Fin 9 → ℤ} {k : Fin 9} {A A' : Fin 9 → R}
    (h : ∀ i, i ≠ k → A' i = A i)
    (hm : ∏ j, A j ^ (E j k).toNat + ∏ j, A j ^ (-E j k).toNat = A k * A' k) :
    IsMutA E k A A' := ⟨h, hm.symm⟩

/-- The faces after the first mutation. -/
def j₁ (b₀ b₁ b₂ b₃ b₄ b₅ b₆ : R) : Fin 9 → R :=
  ![b₂ * b₅ + b₃ * b₆, b₀ * b₂, b₀ * b₃, b₁ * b₅, b₁ * b₆, b₂ * b₄, b₂ * b₆, b₃ * b₄, b₃ * b₅]

/-- The faces after the second mutation. -/
def j₂ (b₀ b₇ b₁ b₂ b₃ b₄ b₅ b₆ : R) : Fin 9 → R :=
  ![b₂ * b₅ + b₃ * b₆, b₇ * b₆, b₀ * b₃, b₁ * b₅, b₁ * b₆, b₂ * b₄, b₂ * b₆, b₃ * b₄, b₃ * b₅]

/-- The faces after the third mutation. -/
def j₃ (b₇ b₁ b₂ b₃ b₄ b₅ b₆ : R) : Fin 9 → R :=
  ![b₂ * b₅ + b₃ * b₆, b₇ * b₆, b₇ * b₅, b₁ * b₅, b₁ * b₆, b₂ * b₄, b₂ * b₆, b₃ * b₄, b₃ * b₅]

section Cube

variable {b₀ b₁ b₂ b₃ b₄ b₅ b₆ b₇ : R}

theorem a_step₁ : IsMutA E₀ 0 (jTriangle b₀ b₁ b₂ b₃ b₄ b₅ b₆) (j₁ b₀ b₁ b₂ b₃ b₄ b₅ b₆) := by
  refine isMutA_of_eq (fun i hi => ?_) ?_
  · fin_cases i <;> first | exact absurd rfl hi | rfl
  · simp [col₀, jTriangle, j₁, Fin.prod_univ_succ]; ring

theorem a_step₂ (h₇ : b₀ * b₇ = b₁ * b₄ + b₂ * b₅ + b₃ * b₆) :
    IsMutA E₁ 1 (j₁ b₀ b₁ b₂ b₃ b₄ b₅ b₆) (j₂ b₀ b₇ b₁ b₂ b₃ b₄ b₅ b₆) := by
  refine isMutA_of_eq (fun i hi => ?_) ?_
  · fin_cases i <;> first | exact absurd rfl hi | rfl
  · simp [col₁, j₁, j₂, Fin.prod_univ_succ]; linear_combination (-(b₂ * b₆)) * h₇

theorem a_step₃ (h₇ : b₀ * b₇ = b₁ * b₄ + b₂ * b₅ + b₃ * b₆) :
    IsMutA E₂ 2 (j₂ b₀ b₇ b₁ b₂ b₃ b₄ b₅ b₆) (j₃ b₇ b₁ b₂ b₃ b₄ b₅ b₆) := by
  refine isMutA_of_eq (fun i hi => ?_) ?_
  · fin_cases i <;> first | exact absurd rfl hi | rfl
  · simp [col₂, j₂, j₃, Fin.prod_univ_succ]; linear_combination (-(b₃ * b₅)) * h₇

theorem a_step₄ : IsMutA E₃ 0 (j₃ b₇ b₁ b₂ b₃ b₄ b₅ b₆) (jStar b₇ b₁ b₂ b₃ b₄ b₅ b₆) := by
  refine isMutA_of_eq (fun i hi => ?_) ?_
  · fin_cases i <;> first | exact absurd rfl hi | rfl
  · simp [col₃, j₃, jStar, Fin.prod_univ_succ]; ring

end Cube

/-- Decides an equality of monomials in units by linear algebra on the exponents. -/
macro "monomial_eq" : tactic => `(tactic| (
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_inv, ofMul_div]
  abel))

section Units

variable (X : Fin 9 → Rˣ) (s n₁ n₂ n₃ : Rˣ)

/-- The `X`-coordinates after the first mutation; `s = 1 + X 0`. -/
def x₁ : Fin 9 → Rˣ := ![(X 0)⁻¹, X 1 * s, X 0 * X 2 / s, X 3 * s, X 4 * (X 0 / s), X 5, X 6, X 7,
  X 8]

/-- The `X`-coordinates after the second mutation; `n₂ = 1 + X 1 + X 0 X 1`. -/
def x₂ : Fin 9 → Rˣ := ![n₂ / X 0, (X 1 * s)⁻¹, X 0 * X 2 / s, X 3 * s, X 4 * (X 0 * X 1 / n₂),
  X 5 * (X 1 * s / n₂), X 6 * n₂, X 7, X 8]

/-- The `X`-coordinates after the third mutation; `n₁ = 1 + X 0 + X 0 X 2`. -/
def x₃ : Fin 9 → Rˣ := ![X 2 * n₂ / n₁, (X 1 * s)⁻¹, s / (X 0 * X 2), X 3 * n₁,
  X 4 * (X 0 * X 1 / n₂), X 5 * (X 1 * s / n₂), X 6 * n₂, X 7 * (n₁ / s), X 8 * (X 0 * X 2 / n₁)]

/-- The coordinates `X⁽⁴⁾` listed in the proof of Lemma 5.11, with `n₁ = 1 + X 0 + X 0 X 2`,
`n₂ = 1 + X 1 + X 0 X 1` and `n₃ = 1 + X 2 + X 1 X 2`. -/
def x₄ : Fin 9 → Rˣ := ![n₁ / (X 2 * n₂), n₃ / (X 1 * n₁), n₂ / (X 0 * n₃), X 3 * n₁,
  X 4 * (X 0 * X 1 / n₂), X 5 * (X 1 * X 2 / n₃), X 6 * n₂, X 7 * n₃, X 8 * (X 0 * X 2 / n₁)]

variable {X s n₁ n₂ n₃} (hs : (s : R) = 1 + X 0) (h₁ : (n₁ : R) = 1 + X 0 + X 0 * X 2)
  (h₂ : (n₂ : R) = 1 + X 1 + X 0 * X 1) (h₃ : (n₃ : R) = 1 + X 2 + X 1 * X 2)

include hs in
theorem x_step₁ : IsMutX E₀ 0 X (x₁ X s) := by
  refine isMutX_of_sign hs rfl fun i hi => ?_
  rw [col₀]
  fin_cases i <;> simp [x₁] at hi ⊢ <;> monomial_eq

include hs h₂ in
theorem x_step₂ : IsMutX E₁ 1 (x₁ X s) (x₂ X s n₂) := by
  refine isMutX_of_sign (w := n₂) ?_ rfl fun i hi => ?_
  · change _ = 1 + ((X 1 * s : Rˣ) : R)
    rw [Units.val_mul, hs, h₂]; ring
  rw [col₁]
  fin_cases i <;> simp [x₁, x₂] at hi ⊢ <;> monomial_eq

include hs h₁ in
theorem x_step₃ : IsMutX E₂ 2 (x₂ X s n₂) (x₃ X s n₁ n₂) := by
  refine isMutX_of_sign (w := n₁ / s) ?_ ?_ fun i hi => ?_
  · change _ = 1 + ((X 0 * X 2 / s : Rˣ) : R)
    have := s.mul_inv
    rw [div_eq_mul_inv, div_eq_mul_inv]; push_cast
    rw [h₁]; linear_combination this - ((s⁻¹ : Rˣ) : R) * hs
  · simp [x₂, x₃]
  rw [col₂]
  fin_cases i <;> simp [x₂, x₃] at hi ⊢ <;> monomial_eq

include hs h₁ h₂ h₃ in
theorem x_step₄ : IsMutX E₃ 0 (x₃ X s n₁ n₂) (x₄ X n₁ n₂ n₃) := by
  refine isMutX_of_sign (w := s * n₃ / n₁) ?_ ?_ fun i hi => ?_
  · change _ = 1 + ((X 2 * n₂ / n₁ : Rˣ) : R)
    have := n₁.mul_inv
    rw [div_eq_mul_inv, div_eq_mul_inv]; push_cast
    rw [hs, h₂, h₃]; linear_combination this - ((n₁⁻¹ : Rˣ) : R) * h₁
  · simp [x₃, x₄]
  rw [col₃]
  fin_cases i <;> simp [x₃, x₄] at hi ⊢ <;> monomial_eq

end Units

/-- The map `i` of (57) on the nine faces before the move: `c₁, c₂, c₃` are the conductances of the
edges of the triangle opposite `b₁, b₂, b₃`, and `u` those of the edges outside. -/
def iTriangle (c₁ c₂ c₃ : Rˣ) (u : Fin 6 → Rˣ) : Fin 9 → Rˣ :=
  ![c₃ / c₂, c₁ / c₃, c₂ / c₁, c₂ / u 0, u 1 / c₃, u 2 / c₁, c₃ / u 3, c₁ / u 4, u 5 / c₂]

/-- The map `i` of (57) on the nine faces after the move: `C₁, C₂, C₃` are the conductances of the
edges of the star that end at `b₁, b₂, b₃`. -/
def iStar (C₁ C₂ C₃ : Rˣ) (u : Fin 6 → Rˣ) : Fin 9 → Rˣ :=
  ![C₂ / C₃, C₁ / C₂, C₃ / C₁, C₁ / u 0, u 1 / C₁, u 2 / C₂, C₂ / u 3, C₃ / u 4, u 5 / C₃]

section Resistor

variable {c₁ c₂ c₃ : Rˣ} (u : Fin 6 → Rˣ)

theorem x₄_iTriangle (P : Rˣ) :
    x₄ (iTriangle c₁ c₂ c₃ u) (P / (c₁ * c₂)) (P / (c₂ * c₃)) (P / (c₁ * c₃))
      = iStar (P / c₁) (P / c₂) (P / c₃) u := by
  funext i
  fin_cases i <;> simp [x₄, iTriangle, iStar] <;> monomial_eq

variable {s P : Rˣ} (hs : (s : R) = c₂ + c₃) (hP : (P : R) = c₁ * c₂ + c₂ * c₃ + c₃ * c₁)

include hs in
theorem val_s : ((s / c₂ : Rˣ) : R) = 1 + (iTriangle c₁ c₂ c₃ u 0 : R) := by
  change _ = 1 + ((c₃ / c₂ : Rˣ) : R)
  rw [div_eq_mul_inv, div_eq_mul_inv]; push_cast
  rw [hs]; linear_combination c₂.mul_inv

include hP in
theorem val_n₁ : ((P / (c₁ * c₂) : Rˣ) : R)
    = 1 + (iTriangle c₁ c₂ c₃ u 0 : R) + iTriangle c₁ c₂ c₃ u 0 * iTriangle c₁ c₂ c₃ u 2 := by
  change _ = 1 + ((c₃ / c₂ : Rˣ) : R) + ((c₃ / c₂ : Rˣ) : R) * ((c₂ / c₁ : Rˣ) : R)
  simp only [div_eq_mul_inv, mul_inv]; push_cast
  rw [hP]
  linear_combination ((c₂ : R) * (c₂⁻¹ : Rˣ) + c₃ * (c₂⁻¹ : Rˣ)) * c₁.mul_inv + c₂.mul_inv

include hP in
theorem val_n₂ : ((P / (c₂ * c₃) : Rˣ) : R)
    = 1 + (iTriangle c₁ c₂ c₃ u 1 : R) + iTriangle c₁ c₂ c₃ u 0 * iTriangle c₁ c₂ c₃ u 1 := by
  change _ = 1 + ((c₁ / c₃ : Rˣ) : R) + ((c₃ / c₂ : Rˣ) : R) * ((c₁ / c₃ : Rˣ) : R)
  simp only [div_eq_mul_inv, mul_inv]; push_cast
  rw [hP]
  linear_combination ((c₃ : R) * (c₃⁻¹ : Rˣ) + c₁ * (c₃⁻¹ : Rˣ)) * c₂.mul_inv + c₃.mul_inv

include hP in
theorem val_n₃ : ((P / (c₁ * c₃) : Rˣ) : R)
    = 1 + (iTriangle c₁ c₂ c₃ u 2 : R) + iTriangle c₁ c₂ c₃ u 1 * iTriangle c₁ c₂ c₃ u 2 := by
  change _ = 1 + ((c₂ / c₁ : Rˣ) : R) + ((c₁ / c₃ : Rˣ) : R) * ((c₂ / c₁ : Rˣ) : R)
  simp only [div_eq_mul_inv, mul_inv]; push_cast
  rw [hP]
  linear_combination ((c₃ : R) * (c₃⁻¹ : Rˣ)) * c₁.mul_inv
    + (1 + (c₂ : R) * (c₁⁻¹ : Rˣ)) * c₃.mul_inv

end Resistor

/-- The cube recurrence (61) says that the conductances (58) change by (50). -/
theorem cube_recurrence_iff (b₀ b₁ b₂ b₃ b₄ b₅ b₆ b₇ : Rˣ) :
    let c₁ := b₂ * b₃ / (b₀ * b₄)
    let c₂ := b₃ * b₁ / (b₀ * b₅)
    let c₃ := b₁ * b₂ / (b₀ * b₆)
    ((b₁ * b₇ / (b₅ * b₆) : Rˣ) : R) * c₁ = c₁ * c₂ + c₂ * c₃ + c₃ * c₁ ↔
      (b₀ * b₇ : R) = b₁ * b₄ + b₂ * b₅ + b₃ * b₆ := by
  intro c₁ c₂ c₃
  let U : Rˣ := b₁ * b₂ * b₃ * (b₀⁻¹ * b₀⁻¹ * b₄⁻¹ * b₅⁻¹ * b₆⁻¹)
  have e1 : ((b₁ * b₇ / (b₅ * b₆) : Rˣ) : R) * c₁ = U * (b₀ * b₇) := by
    simp only [c₁, U, div_eq_mul_inv, mul_inv]; push_cast
    linear_combination (-(b₁ * b₇ * b₂ * b₃ * (b₀⁻¹ : Rˣ) * (b₄⁻¹ : Rˣ) * (b₅⁻¹ : Rˣ)
      * (b₆⁻¹ : Rˣ)) : R) * b₀.mul_inv
  have e2 : (c₁ * c₂ + c₂ * c₃ + c₃ * c₁ : R) = U * (b₁ * b₄ + b₂ * b₅ + b₃ * b₆) := by
    simp only [c₁, c₂, c₃, U, div_eq_mul_inv, mul_inv]; push_cast
    linear_combination (-(b₁ * b₂ * b₃ * (b₀⁻¹ : Rˣ) * (b₀⁻¹ : Rˣ)) : R)
      * (b₁ * (b₅⁻¹ : Rˣ) * (b₆⁻¹ : Rˣ) * b₄.mul_inv + b₂ * (b₄⁻¹ : Rˣ) * (b₆⁻¹ : Rˣ) * b₅.mul_inv
        + b₃ * (b₄⁻¹ : Rˣ) * (b₅⁻¹ : Rˣ) * b₆.mul_inv)
  rw [e1, e2, U.isUnit.mul_right_inj]

end Local

/-! ## Lemma 5.11 -/

section Main

variable {I : Type*} [DecidableEq I] {R : Type*} [CommRing R]

/-- Mutations of an exchange matrix at the four directions `k₀, k₁, k₂, k₀`. -/
def seqE (ε : I → I → ℤ) (k₀ k₁ k₂ : I) : I → I → ℤ := mutE (mutE (mutE (mutE ε k₀) k₁) k₂) k₀

/-- `A'` arises from `A` by the mutations at `k₀, k₁, k₂, k₀`. -/
def SeqA [Fintype I] (ε : I → I → ℤ) (k₀ k₁ k₂ : I) (A A' : I → R) : Prop :=
  ∃ A₁ A₂ A₃, IsMutA ε k₀ A A₁ ∧ IsMutA (mutE ε k₀) k₁ A₁ A₂ ∧
    IsMutA (mutE (mutE ε k₀) k₁) k₂ A₂ A₃ ∧ IsMutA (mutE (mutE (mutE ε k₀) k₁) k₂) k₀ A₃ A'

/-- `X'` arises from `X` by the mutations at `k₀, k₁, k₂, k₀`. -/
def SeqX (ε : I → I → ℤ) (k₀ k₁ k₂ : I) (X X' : I → Rˣ) : Prop :=
  ∃ X₁ X₂ X₃, IsMutX ε k₀ X X₁ ∧ IsMutX (mutE ε k₀) k₁ X₁ X₂ ∧
    IsMutX (mutE (mutE ε k₀) k₁) k₂ X₂ X₃ ∧ IsMutX (mutE (mutE (mutE ε k₀) k₁) k₂) k₀ X₃ X'

/-- The four mutations determine the `X`-coordinates. -/
theorem SeqX.unique {ε : I → I → ℤ} {k₀ k₁ k₂ : I} {X X' X'' : I → Rˣ}
    (h : SeqX ε k₀ k₁ k₂ X X') (h' : SeqX ε k₀ k₁ k₂ X X'') : X' = X'' := by
  obtain ⟨X₁, X₂, X₃, h1, h2, h3, h4⟩ := h
  obtain ⟨Y₁, Y₂, Y₃, g1, g2, g3, g4⟩ := h'
  obtain rfl := h1.unique g1
  obtain rfl := h2.unique g2
  obtain rfl := h3.unique g3
  exact h4.unique g4

variable {J : Type*} [DecidableEq J] {ρ : Fin 9 ⊕ J → Fin 9 ⊕ J → ℤ}

/-- **Goncharov–Kenyon, Lemma 5.11: the graph.** Four mutations turn the exchange matrix of the
graph with the triangle into that of the graph with the star.
Ref: [goncharov-kenyon2013] Lemma 5.11. Cited result: arxiv-1107.5588v2#lemma:5.11 -/
theorem seqE_eq (hρ : Outside ρ) : seqE (glue (ofWhite whiteTriangle) ρ) (.inl 0) (.inl 1) (.inl 2)
    = glue (ofWhite whiteStar) ρ := by
  rw [seqE, mutE_glue hρ (by decide), mutE_glue hρ (by decide), mutE_glue hρ (by decide),
    mutE_glue hρ (by decide), local_mutE]

/-- **Lemma 5.11: the `A`-diagram.** The four mutations map the image under `j` of the
`B`-coordinates of the triangle graph to the image under `j` of those of the star graph, in which
only `b₀` is replaced, by the `b₇` of the cube recurrence (61). `A₀` are the coordinates of the
other faces.
Ref: [goncharov-kenyon2013] Lemma 5.11. Cited result: arxiv-1107.5588v2#lemma:5.11 -/
theorem seqA_star [Fintype J] (hρ : Outside ρ) (A₀ : J → R) {b₀ b₁ b₂ b₃ b₄ b₅ b₆ b₇ : R}
    (h₇ : b₀ * b₇ = b₁ * b₄ + b₂ * b₅ + b₃ * b₆) :
    SeqA (glue (ofWhite whiteTriangle) ρ) (.inl 0) (.inl 1) (.inl 2)
      (Sum.elim (jTriangle b₀ b₁ b₂ b₃ b₄ b₅ b₆) A₀)
      (Sum.elim (jStar b₇ b₁ b₂ b₃ b₄ b₅ b₆) A₀) := by
  unfold SeqA
  rw [mutE_glue hρ (by decide), mutE_glue hρ (by decide), mutE_glue hρ (by decide)]
  exact ⟨_, _, _, isMutA_glue hρ (by decide) a_step₁ A₀, isMutA_glue hρ (by decide) (a_step₂ h₇) A₀,
    isMutA_glue hρ (by decide) (a_step₃ h₇) A₀, isMutA_glue hρ (by decide) a_step₄ A₀⟩

/-- **Lemma 5.11: the `X`-diagram.** The four mutations map the image under `i` of the conductances
of the triangle graph to the image under `i` of those of the star graph, given by (50).
Ref: [goncharov-kenyon2013] Lemma 5.11. Cited result: arxiv-1107.5588v2#lemma:5.11 -/
theorem seqX_star (hρ : Outside ρ) (X₀ : J → Rˣ) {c₁ c₂ c₃ s P : Rˣ} (u : Fin 6 → Rˣ)
    (hs : (s : R) = c₂ + c₃) (hP : (P : R) = c₁ * c₂ + c₂ * c₃ + c₃ * c₁) :
    SeqX (glue (ofWhite whiteTriangle) ρ) (.inl 0) (.inl 1) (.inl 2)
      (Sum.elim (iTriangle c₁ c₂ c₃ u) X₀)
      (Sum.elim (iStar (P / c₁) (P / c₂) (P / c₃) u) X₀) := by
  unfold SeqX
  have es := val_s (c₁ := c₁) u hs
  have e₁ := val_n₁ u hP
  have e₂ := val_n₂ u hP
  have e₃ := val_n₃ u hP
  rw [mutE_glue hρ (by decide), mutE_glue hρ (by decide), mutE_glue hρ (by decide),
    ← x₄_iTriangle u P]
  exact ⟨_, _, _, isMutX_glue hρ (by decide) (x_step₁ es) X₀,
    isMutX_glue hρ (by decide) (x_step₂ es e₂) X₀,
    isMutX_glue hρ (by decide) (x_step₃ es e₁) X₀,
    isMutX_glue hρ (by decide) (x_step₄ es e₁ e₂ e₃) X₀⟩

end Main

end MathlibExt.Cluster.StarTriangle
