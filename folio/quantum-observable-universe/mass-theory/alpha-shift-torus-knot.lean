import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# α_shift of the torus braid β_{p,k} — maximality

`prop:alpha-shift-torus-knot`.  The alternating channel `V_{(1^p)}` has
character `(−q⁻¹)^{k(p−1)}`, pole order `k(p−1)` (`alternating_character`).
Every other channel has pole order `< k(p−1)` because the full twist
`Δ² = γ^p` acts on `V_λ` by `q^{2c(λ)}` and the content sum `c(λ)` is
uniquely minimal at `(1^p)` (`contentSum2_bound`), so `(1^p)` is the unique
maximiser (`alpha_shift_torus_knot`).  The valuation bound from the full
twist (`hFT`) is a hypothesis: the seminormal Hecke modules and Puiseux
valuations are not formalised here.
-/

namespace QOU.BraidKnot.AlphaShiftTorus

/-- The closed form `k(p − 1)` of the shift exponent. -/
def alphaShift (p k : ℕ) : ℕ := k * (p - 1)


/-- Twice the content sum, `2 c(λ) = Σ_{boxes (i,j)} 2(j − i)`, of the diagram
    with rows `l = [λ₀, λ₁, …]` (row `0` first). -/
def contentSum2 : List ℕ → ℤ
  | [] => 0
  | a :: t => (a : ℤ) * ((a : ℤ) - 1) + contentSum2 t - 2 * (t.sum : ℤ)

/-- **Content-sum bound.**  For a diagram with nonempty rows and `p` boxes,
    `2 c(λ) + p(p−1) ≥ 0`, with equality iff every row has one box
    (`λ = (1^p)`). -/
theorem contentSum2_bound (l : List ℕ) (hpos : ∀ a ∈ l, 1 ≤ a) :
    0 ≤ contentSum2 l + (l.sum : ℤ) * ((l.sum : ℤ) - 1) ∧
      (contentSum2 l + (l.sum : ℤ) * ((l.sum : ℤ) - 1) = 0 ↔ ∀ a ∈ l, a = 1) := by
  induction l with
  | nil => simp [contentSum2]
  | cons a t ih =>
    have ha : 1 ≤ a := hpos a List.mem_cons_self
    obtain ⟨ih1, ih2⟩ := ih (fun b hb => hpos b (List.mem_cons_of_mem a hb))
    have key : contentSum2 (a :: t) + ((a :: t).sum : ℤ) * (((a :: t).sum : ℤ) - 1) =
        (contentSum2 t + (t.sum : ℤ) * ((t.sum : ℤ) - 1)) +
          2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) := by
      simp only [contentSum2, List.sum_cons]; push_cast; ring
    have ha' : (1 : ℤ) ≤ a := by exact_mod_cast ha
    have hs : (0 : ℤ) ≤ t.sum := by positivity
    have hinc : 0 ≤ 2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) := by
      have : (0 : ℤ) ≤ (a : ℤ) - 1 := by linarith
      positivity
    rw [key]
    refine ⟨by linarith, ?_⟩
    constructor
    · intro h0
      have h1 : contentSum2 t + (t.sum : ℤ) * ((t.sum : ℤ) - 1) = 0 := by linarith
      have h2 : 2 * ((a : ℤ) - 1) * ((a : ℤ) + (t.sum : ℤ)) = 0 := by linarith
      have hpos2 : (0 : ℤ) < (a : ℤ) + (t.sum : ℤ) := by linarith
      have ha1 : (a : ℤ) = 1 := by
        rcases mul_eq_zero.mp h2 with h | h
        · rcases mul_eq_zero.mp h with h | h
          · norm_num at h
          · linarith
        · linarith
      intro b hb
      rcases List.mem_cons.mp hb with rfl | hb
      · exact_mod_cast ha1
      · exact ih2.mp h1 b hb
    · intro hall
      have ha1 : a = 1 := hall a List.mem_cons_self
      have h1 := ih2.mpr (fun b hb => hall b (List.mem_cons_of_mem a hb))
      rw [h1, ha1]; push_cast; ring

/-- The single-column diagram `(1^p)` has `2 c = −p(p−1)`. -/
theorem contentSum2_column (p : ℕ) :
    contentSum2 (List.replicate p 1) = -((p : ℤ) * ((p : ℤ) - 1)) := by
  have h := (contentSum2_bound (List.replicate p 1)
    (fun a ha => by rw [List.eq_of_mem_replicate ha])).2.mpr
    (fun a ha => List.eq_of_mem_replicate ha)
  simp only [List.sum_replicate, smul_eq_mul, mul_one] at h
  linarith

open LaurentPolynomial in
/-- **Item 1 (the alternating channel).**  On `V_{(1^p)}` every `σ_i` acts
    by `−q⁻¹`, so the character of the word `β_{p,k}` of length `k(p−1)` is
    the single monomial `(−1)^{k(p−1)} q^{−k(p−1)}`: pole order `k(p−1)`. -/
theorem alternating_character (p k : ℕ) :
    (-(T (-1) : LaurentPolynomial ℤ)) ^ (k * (p - 1)) =
      C ((-1 : ℤ) ^ (k * (p - 1))) * T (-((k * (p - 1) : ℕ) : ℤ)) := by
  rw [neg_pow, T_pow, mul_neg_one, map_pow, map_neg, map_one]

/-- **Item 2 (unique maximiser).**  Channels `ι` (one per `λ ⊢ p`, shape
    `shape λ` with nonempty rows and `p` boxes, distinct shapes), pole orders
    `ord λ = ord⁻_{q=0} χ_λ(β_{p,k})`.  Hypotheses:
    * (FT) the full-twist valuation bound: `Δ² = γ^p` acts on `V_λ` by
      `q^{2c(λ)}`, so every eigenvalue of `γ` has valuation `2c(λ)/p` and
      `p · ord λ ≤ −k · 2c(λ)` (`hFT`);
    * the alternating channel `λ₀ = (1^p)` has pole order `k(p−1)` (`halt`,
      the exponent of `alternating_character`).
    Then every other channel has pole order `< k(p−1)`, so `(1^p)` is the
    unique maximiser and `α_shift(β_{p,k}) = k(p−1)`. -/
-- Ref: [leitner2026] prop:alpha-shift-torus-knot
theorem alpha_shift_torus_knot {ι : Type*} (p k : ℕ) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (shape : ι → List ℕ) (hrows : ∀ l, ∀ a ∈ shape l, 1 ≤ a)
    (hsum : ∀ l, (shape l).sum = p) (ord : ι → ℚ) (l₀ : ι)
    (hl₀ : shape l₀ = List.replicate p 1)
    (hinj : ∀ l, shape l = shape l₀ → l = l₀)
    (hFT : ∀ l, (p : ℚ) * ord l ≤ -((k : ℚ) * (contentSum2 (shape l) : ℚ)))
    (halt : ord l₀ = ((k * (p - 1) : ℕ) : ℚ)) :
    (∀ l, l ≠ l₀ → ord l < ((k * (p - 1) : ℕ) : ℚ)) ∧
      (∀ l, ord l ≤ ord l₀) ∧ ord l₀ = ((k * (p - 1) : ℕ) : ℚ) := by
  have hstrict : ∀ l, l ≠ l₀ → ord l < ((k * (p - 1) : ℕ) : ℚ) := by
    intro l hl
    obtain ⟨hD, hDeq⟩ := contentSum2_bound (shape l) (hrows l)
    have hne : contentSum2 (shape l) + ((shape l).sum : ℤ) * (((shape l).sum : ℤ) - 1) ≠ 0 := by
      intro h0
      apply hl
      apply hinj
      have hall := hDeq.mp h0
      have hrep : shape l = List.replicate (shape l).length 1 :=
        List.eq_replicate_iff.mpr ⟨rfl, hall⟩
      have hlen : (shape l).sum = (shape l).length := by
        conv_lhs => rw [hrep]
        simp [List.sum_replicate]
      rw [hl₀, ← hsum l, hlen]
      exact hrep
    rw [hsum l] at hD hne
    have hDpos : 0 < contentSum2 (shape l) + (p : ℤ) * ((p : ℤ) - 1) := lt_of_le_of_ne hD (Ne.symm hne)
    have hDq : (0 : ℚ) < (contentSum2 (shape l) : ℚ) + (p : ℚ) * ((p : ℚ) - 1) := by
      exact_mod_cast hDpos
    have hpq : (0 : ℚ) < p := by exact_mod_cast hp
    have hkq : (0 : ℚ) < k := by exact_mod_cast hk
    have hcast : (((k * (p - 1) : ℕ) : ℚ)) = (k : ℚ) * ((p : ℚ) - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub hp, Nat.cast_one]
    rw [hcast]
    have h1 := hFT l
    by_contra hcon
    push_neg at hcon
    have : (p : ℚ) * ((k : ℚ) * ((p : ℚ) - 1)) ≤ (p : ℚ) * ord l :=
      mul_le_mul_of_nonneg_left hcon hpq.le
    nlinarith [mul_pos hkq hDq]
  refine ⟨hstrict, fun l => ?_, halt⟩
  by_cases hl : l = l₀
  · rw [hl]
  · rw [halt]; exact (hstrict l hl).le

/-- The maximal pole order equals the closed form `alphaShift p k`. -/
theorem alphaShift_eq_max_pole_order {ι : Type*} (p k : ℕ) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (shape : ι → List ℕ) (hrows : ∀ l, ∀ a ∈ shape l, 1 ≤ a)
    (hsum : ∀ l, (shape l).sum = p) (ord : ι → ℚ) (l₀ : ι)
    (hl₀ : shape l₀ = List.replicate p 1)
    (hinj : ∀ l, shape l = shape l₀ → l = l₀)
    (hFT : ∀ l, (p : ℚ) * ord l ≤ -((k : ℚ) * (contentSum2 (shape l) : ℚ)))
    (halt : ord l₀ = ((k * (p - 1) : ℕ) : ℚ)) :
    (∀ l, ord l ≤ (alphaShift p k : ℚ)) ∧ ord l₀ = (alphaShift p k : ℚ) := by
  obtain ⟨-, hmax, h0⟩ := alpha_shift_torus_knot p k hp hk shape hrows hsum ord l₀ hl₀ hinj hFT halt
  exact ⟨fun l => (hmax l).trans h0.le, h0⟩

end QOU.BraidKnot.AlphaShiftTorus
