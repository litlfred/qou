import QOU.Confinement.GramQuotientDetD

/-!
# QOU.Archimedean.KnotOperatorSelection — part (iii) of `prop:knot-operator-selection`

The Frobenius pairing `⟨a, b⟩ = tr_M(ab)` on `H₃(q)` at the canonical Markov
weight `z = q³/(q²+1)` has Gram matrix `gramMatrixD q` on the normal-form basis
`[1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀]`. This file proves the linear algebra of the
demand–supply pairing:

* the radical is exactly the line through the `q`-antisymmetriser
  `v = (−q³, q², q², −q, −q, 1)` (`gramMatrixD_ker_eq_span`);
* a demand profile `c` has a supply `x` (`G x = c`) iff `c ⬝ᵥ v = 0`
  (`gramMatrixD_supply_iff`), and two supplies differ by a multiple of `v`.

It uses `gramMatrixD_mulVec_radical` (`G v = 0`), `gramMatrixD_isSymm`, and
`gramQuotientD_det_ne_zero` (the leading `5 × 5` minor is invertible for every
real `q`).

LaTeX label: `prop:knot-operator-selection` (part (iii))
-/

namespace QOU.Archimedean.KnotOperatorSelection

open QOU.Interactions.GramMatrixH3Symbolic Matrix

/-- The leading five coordinates of a vector on `Fin 6`. -/
def lead (x : Fin 6 → ℝ) : Fin 5 → ℝ := fun i => x (Fin.castSucc i)

/-- Extend a vector on `Fin 5` by `0` in the last coordinate. -/
def ext0 (y : Fin 5 → ℝ) : Fin 6 → ℝ := Fin.lastCases 0 y

lemma ext0_castSucc (y : Fin 5 → ℝ) (i : Fin 5) : ext0 y (Fin.castSucc i) = y i := by
  simp [ext0]

lemma ext0_last (y : Fin 5 → ℝ) : ext0 y (Fin.last 5) = 0 := by
  unfold ext0; exact Fin.lastCases_last

/-- For a vector with last coordinate `0`, the leading rows of `G x` are the
    quotient form applied to its leading coordinates. -/
lemma lead_mulVec_of_last_zero (q : ℝ) (x : Fin 6 → ℝ) (hx : x (Fin.last 5) = 0) :
    lead ((gramMatrixD q).mulVec x) = (gramQuotientD q).mulVec (lead x) := by
  funext i
  simp only [lead, Matrix.mulVec, dotProduct, Fin.sum_univ_castSucc, hx, mul_zero, add_zero,
    gramQuotientD_apply]

/-- **The radical is the antisymmetriser line.** If `G x = 0` then
    `x = x₅ • v`. -/
theorem gramMatrixD_ker_eq_span (q : ℝ) (x : Fin 6 → ℝ)
    (hx : (gramMatrixD q).mulVec x = 0) : x = x (Fin.last 5) • gramRadicalD q := by
  set y := x - x (Fin.last 5) • gramRadicalD q with hy
  have hy5 : y (Fin.last 5) = 0 := by
    rw [hy, Pi.sub_apply, Pi.smul_apply, show gramRadicalD q (Fin.last 5) = 1 from rfl]
    simp
  have hGy : (gramMatrixD q).mulVec y = 0 := by
    rw [hy, Matrix.mulVec_sub, Matrix.mulVec_smul, gramMatrixD_mulVec_radical, hx]; simp
  have hQ : (gramQuotientD q).mulVec (lead y) = 0 := by
    rw [← lead_mulVec_of_last_zero q y hy5, hGy]; rfl
  have hl : lead y = 0 := Matrix.eq_zero_of_mulVec_eq_zero (gramQuotientD_det_ne_zero q) hQ
  have hy0 : y = 0 := by
    funext i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · exact hy5
    · exact congrFun hl j
  have := congrArg (· + x (Fin.last 5) • gramRadicalD q) hy0
  simpa [hy] using this

/-- `v ⬝ (G x) = 0` for every `x`, since `G` is symmetric and `G v = 0`. -/
lemma radical_dot_mulVec (q : ℝ) (x : Fin 6 → ℝ) :
    gramRadicalD q ⬝ᵥ (gramMatrixD q).mulVec x = 0 := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, (gramMatrixD_isSymm q).eq,
    gramMatrixD_mulVec_radical, zero_dotProduct]

/-- **Demand and supply.** A demand profile `c` has a supply `x` with `G x = c`
    exactly when `c` is orthogonal to the antisymmetriser `v`. -/
theorem gramMatrixD_supply_iff (q : ℝ) (c : Fin 6 → ℝ) :
    (∃ x, (gramMatrixD q).mulVec x = c) ↔ c ⬝ᵥ gramRadicalD q = 0 := by
  constructor
  · rintro ⟨x, rfl⟩
    rw [dotProduct_comm]; exact radical_dot_mulVec q x
  · intro hc
    have hdet := gramQuotientD_det_ne_zero q
    set Q := gramQuotientD q
    set y : Fin 5 → ℝ := Q⁻¹.mulVec (lead c) with hy
    have hQy : Q.mulVec y = lead c := by
      rw [hy, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hdet),
        Matrix.one_mulVec]
    refine ⟨ext0 y, ?_⟩
    have hlead : lead ((gramMatrixD q).mulVec (ext0 y)) = lead c := by
      rw [lead_mulVec_of_last_zero q _ (ext0_last y)]
      have : lead (ext0 y) = y := funext (ext0_castSucc y)
      rw [this, hQy]
    have hdot := radical_dot_mulVec q (ext0 y)
    funext i
    refine Fin.lastCases ?_ (fun j => congrFun hlead j) i
    -- last coordinate, from v ⬝ (G x) = 0 = v ⬝ c and v₅ = 1
    have h1 := hdot
    have h2 : gramRadicalD q ⬝ᵥ c = 0 := by rw [dotProduct_comm]; exact hc
    simp only [dotProduct, Fin.sum_univ_castSucc] at h1 h2
    have hs : ∀ j : Fin 5, (gramMatrixD q).mulVec (ext0 y) (Fin.castSucc j) = c (Fin.castSucc j) :=
      fun j => congrFun hlead j
    simp only [hs] at h1
    have hv5 : gramRadicalD q (Fin.last 5) = 1 := rfl
    rw [hv5] at h1 h2
    linarith

/-- Two supplies for the same demand differ by a multiple of `v`. -/
theorem gramMatrixD_supply_unique (q : ℝ) (x x' : Fin 6 → ℝ)
    (h : (gramMatrixD q).mulVec x = (gramMatrixD q).mulVec x') :
    ∃ t : ℝ, x - x' = t • gramRadicalD q :=
  ⟨_, gramMatrixD_ker_eq_span q (x - x') (by rw [Matrix.mulVec_sub, h, sub_self])⟩

end QOU.Archimedean.KnotOperatorSelection

namespace QOU.Archimedean.KnotOperatorSelection

open QOU.Interactions.GramMatrixH3Symbolic Matrix

/-- **Part (iii) of `prop:knot-operator-selection`, bundled.** For the Frobenius
    pairing on `H₃(q)` under the canonical Markov convention (Gram matrix
    `gramMatrixD q`, antisymmetriser `v = gramRadicalD q`):

    1. `det G = 0` for every `q`;
    2. `v ≠ 0`, and the radical `ker G` is exactly the line `span {v}`;
    3. a demand profile `c` admits a supply `x` with `G x = c` iff `c ⬝ v = 0`
       (a demand with nonzero radical component admits none);
    4. a supply is unique modulo the radical: two supplies differ by a multiple
       of `v`. -/
theorem knot_operator_selection_iii (q : ℝ) :
    (gramMatrixD q).det = 0 ∧
    gramRadicalD q ≠ 0 ∧
    (∀ x : Fin 6 → ℝ, (gramMatrixD q).mulVec x = 0 ↔ ∃ t : ℝ, x = t • gramRadicalD q) ∧
    (∀ c : Fin 6 → ℝ, (∃ x, (gramMatrixD q).mulVec x = c) ↔ c ⬝ᵥ gramRadicalD q = 0) ∧
    (∀ x x' : Fin 6 → ℝ, (gramMatrixD q).mulVec x = (gramMatrixD q).mulVec x' →
      ∃ t : ℝ, x - x' = t • gramRadicalD q) := by
  refine ⟨gramMatrixD_det_eq_zero q, ?_, fun x => ⟨fun hx => ⟨_, gramMatrixD_ker_eq_span q x hx⟩,
    ?_⟩, gramMatrixD_supply_iff q, gramMatrixD_supply_unique q⟩
  · intro h
    have h5 : gramRadicalD q (Fin.last 5) = 1 := rfl
    rw [h] at h5
    exact zero_ne_one h5
  · rintro ⟨t, rfl⟩
    rw [Matrix.mulVec_smul, gramMatrixD_mulVec_radical, smul_zero]

end QOU.Archimedean.KnotOperatorSelection

namespace QOU.Archimedean.KnotOperatorSelection

open scoped BigOperators

/-- **Part (i) of `prop:knot-operator-selection`: isotypic decomposition.**
    In any ring `A`, let `e_λ` (`λ ∈ s`) be central idempotents summing to `1`
    (for semisimple `H_r(q)`, the Wedderburn central idempotents). Then every
    `Φ ∈ A` is the sum of its isotypic pieces `Φ_λ = e_λ Φ e_λ`, with no
    weight, and any additive functional `tr` (the Markov trace in particular)
    is the sum of its values on the pieces. That these values are
    `d_λ(q) · tr_λ(Φ_λ)` is the Markov-weight statement of
    `prop:rj-canonical-inner-product`, used and not reproved here. -/
-- Ref: [leitner2026] quantum-observable-universe/predicted-spectra/knot-operator-selection.md
theorem knot_operator_selection_i {A M ι : Type*} [Ring A] [AddCommMonoid M]
    (s : Finset ι) (e : ι → A) (hcentral : ∀ i, ∀ x : A, e i * x = x * e i)
    (hidem : ∀ i, e i * e i = e i) (hsum : ∑ i ∈ s, e i = 1)
    (tr : A →+ M) (Φ : A) :
    Φ = ∑ i ∈ s, e i * Φ * e i ∧ tr Φ = ∑ i ∈ s, tr (e i * Φ * e i) := by
  have hpiece : ∀ i, e i * Φ * e i = Φ * e i := by
    intro i; rw [hcentral i Φ, mul_assoc, hidem]
  have hdec : Φ = ∑ i ∈ s, e i * Φ * e i := by
    simp_rw [hpiece, ← Finset.mul_sum, hsum, mul_one]
  refine ⟨hdec, ?_⟩
  conv_lhs => rw [hdec]
  exact map_sum tr _ _

end QOU.Archimedean.KnotOperatorSelection
