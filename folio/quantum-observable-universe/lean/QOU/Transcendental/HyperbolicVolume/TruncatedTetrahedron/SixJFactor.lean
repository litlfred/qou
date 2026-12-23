import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.FactorialGrowth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Statement

/-!
# The square of the 6j-symbol near a root of unity

For a tetrahedron of hyperbolic type, the factor `r^n - r⁻ⁿ`, which vanishes at `r = exp(πi/n)`,
occurs exactly once in each factorial `{Tᵢ + 1}!` and `{z + 1}!` of the `6j`-symbol, up to factors
that make the term vanish. It is split off here, and the remaining sum has terms of one phase.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Proposition 3.7 and the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset

/-- `{1} ⋯ {k}` with `{j} = r^j - r⁻ʲ`, without the factor `{n}`. -/
noncomputable def cFact (n : ℕ) (r : ℂ) (k : ℕ) : ℂ :=
  ∏ j ∈ range k, if j + 1 = n then 1 else r ^ (j + 1) - (r ^ (j + 1))⁻¹

/-- Half the perimeter of a triple. -/
def halfSum (x : Fin 3 → ℕ) : ℕ := (∑ j, x j) / 2

/-- Half the excess of the triangle inequality. -/
def excess (x : Fin 3 → ℕ) (i : Fin 3) : ℕ := (∑ j, x j - 2 * x i) / 2

/-- Half the sum of a quadruple. -/
def quadSum (c : Fin 6 → ℕ) (i : Fin 3) : ℕ := (∑ j, c (square i j)) / 2

/-- The range of the sum in the `6j`-symbol. -/
def racahRange (c : Fin 6 → ℕ) : Finset ℕ :=
  (range (quadSum c 0 + 1)).filter fun z =>
    (∀ i, halfSum (c ∘ triple i) ≤ z) ∧ ∀ i, z ≤ quadSum c i

theorem qFact_lt {n k : ℕ} (hk : k < n) (r : ℂ) :
    qFact r k = cFact n r k / (r - r⁻¹) ^ k := by
  rw [qFact, cFact, prod_div_distrib, prod_const, card_range]
  congr 1
  exact prod_congr rfl fun j hj => (if_neg (by have := mem_range.1 hj; omega)).symm

theorem qFact_ge {n k : ℕ} (hn : 0 < n) (hk : n ≤ k) (r : ℂ) :
    qFact r k = (r ^ n - (r ^ n)⁻¹) * cFact n r k / (r - r⁻¹) ^ k := by
  rw [qFact, cFact, prod_div_distrib, prod_const, card_range,
    ← mul_prod_erase _ _ (mem_range.2 (by omega : n - 1 < k)),
    ← mul_prod_erase (range k) (fun j => if j + 1 = n then (1 : ℂ) else _)
      (mem_range.2 (by omega : n - 1 < k))]
  rw [show n - 1 + 1 = n by omega, if_pos rfl, one_mul]
  congr 2
  exact prod_congr rfl fun j hj => (if_neg (by have := (mem_erase.1 hj).1; omega)).symm

theorem sum_excess {x : Fin 3 → ℕ} (hx : Admissible x) : ∑ i, excess x i = halfSum x := by
  obtain ⟨⟨m, hm⟩, h⟩ := hx
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp only [excess, halfSum, Fin.sum_univ_three] at *
  omega

theorem triangleSq_eq {n : ℕ} (hn : 0 < n) {x : Fin 3 → ℕ} (hx : Admissible x)
    (h1 : ∀ i, excess x i < n) (h2 : n ≤ halfSum x + 1) {r : ℂ} (hr : r - r⁻¹ ≠ 0) :
    triangleSq r x = (r - r⁻¹) * (r ^ n - (r ^ n)⁻¹)⁻¹ *
      ((∏ i, cFact n r (excess x i)) / cFact n r (halfSum x + 1)) := by
  have h : ∏ i, qFact r (excess x i) = (∏ i, cFact n r (excess x i)) / (r - r⁻¹) ^ halfSum x := by
    rw [← sum_excess hx, ← prod_pow_eq_pow_sum, ← prod_div_distrib]
    exact prod_congr rfl fun i _ => qFact_lt (h1 i) r
  change (∏ i, qFact r (excess x i)) / qFact r (halfSum x + 1) = _
  rw [h, qFact_ge hn h2, pow_succ]
  clear h
  generalize r - r⁻¹ = d at *
  field_simp

/-- The term of the sum in the `6j`-symbol, without the vanishing factor. -/
noncomputable def racahTerm (n : ℕ) (r : ℂ) (c : Fin 6 → ℕ) (z : ℕ) : ℂ :=
  (-1) ^ z * cFact n r (z + 1) / ((∏ i, cFact n r (z - halfSum (c ∘ triple i))) *
    ∏ i, cFact n r (quadSum c i - z))

theorem sum_half {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i)) :
    ∑ i, halfSum (c ∘ triple i) = ∑ i, quadSum c i ∧
      ∀ i j, halfSum (c ∘ triple i) ≤ quadSum c j := by
  have h0 := hc 0
  have h1 := hc 1
  have h2 := hc 2
  have h3 := hc 3
  simp only [Admissible, Fin.forall_fin_succ, Fin.sum_univ_succ, triple, square, halfSum,
    quadSum, Function.comp] at *
  simp at *
  omega

theorem sum_sub {T : Fin 4 → ℕ} {Q : Fin 3 → ℕ} {z : ℕ} (h : ∑ i, T i = ∑ i, Q i)
    (h1 : ∀ i, T i ≤ z) (h2 : ∀ i, z ≤ Q i) : ∑ i, (z - T i) + ∑ i, (Q i - z) = z := by
  have a0 := h1 0
  have a1 := h1 1
  have a2 := h1 2
  have a3 := h1 3
  have b0 := h2 0
  have b1 := h2 1
  have b2 := h2 2
  simp only [Fin.sum_univ_four, Fin.sum_univ_three] at *
  omega

theorem racah_eq {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i))
    (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) {r : ℂ} (hr : r - r⁻¹ ≠ 0) :
    racah r c = (r - r⁻¹)⁻¹ * (r ^ n - (r ^ n)⁻¹) * ∑ z ∈ racahRange c, racahTerm n r c z := by
  change ∑ z ∈ racahRange c, (-1) ^ z * qFact r (z + 1) /
    ((∏ i, qFact r (z - halfSum (c ∘ triple i))) * ∏ i, qFact r (quadSum c i - z)) = _
  rw [mul_sum]
  refine sum_congr rfl fun z hz => ?_
  obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
  have e1 : ∀ i, qFact r (z - halfSum (c ∘ triple i)) =
      cFact n r (z - halfSum (c ∘ triple i)) / (r - r⁻¹) ^ (z - halfSum (c ∘ triple i)) :=
    fun i => qFact_lt (by have := h2 i 0; have := hz2 0; have := h1 i; omega) r
  have e2 : ∀ i, qFact r (quadSum c i - z) =
      cFact n r (quadSum c i - z) / (r - r⁻¹) ^ (quadSum c i - z) :=
    fun i => qFact_lt (by have := h2 0 i; have := hz1 0; have := h1 0; omega) r
  have e3 := sum_sub (sum_half hc).1 hz1 hz2
  simp only [e1, e2]
  rw [qFact_ge hn (by have := h1 0; have := hz1 0; omega), prod_div_distrib, prod_div_distrib,
    prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, div_mul_div_comm, ← pow_add, e3, racahTerm, pow_succ]
  clear e1 e2 e3
  generalize r - r⁻¹ = d at *
  generalize r ^ n - (r ^ n)⁻¹ = u
  generalize (∏ i, cFact n r (z - halfSum (c ∘ triple i))) *
    ∏ i, cFact n r (quadSum c i - z) = w
  generalize cFact n r (z + 1) = v
  field_simp

/-- **The square of the `6j`-symbol**, with the vanishing factor split off. -/
theorem sixJSq_eq {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i))
    (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) {r : ℂ} (hr : r - r⁻¹ ≠ 0)
    (hr' : r ^ n - (r ^ n)⁻¹ ≠ 0) :
    sixJSq r c = ((r - r⁻¹) ^ 2 * (∏ i, (∏ j, cFact n r (excess (c ∘ triple i) j)) /
      cFact n r (halfSum (c ∘ triple i) + 1)) *
        ((Complex.I ^ (∑ i, c i))⁻¹ * ∑ z ∈ racahRange c, racahTerm n r c z) ^ 2) *
          ((r ^ n - (r ^ n)⁻¹)⁻¹) ^ 2 := by
  rw [sixJSq, racah_eq hn hc h1 h2 hr,
    prod_congr rfl fun i _ => triangleSq_eq hn (hc i) (h3 i) (h1 i) hr, prod_mul_distrib,
    prod_const, card_univ, Fintype.card_fin]
  generalize r - r⁻¹ = d at *
  generalize r ^ n - (r ^ n)⁻¹ = u at *
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
