import HeckeTemperleyLieb.OcneanuTrace
import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# Hecke generators as transition operators (`prop:hecke-markov-transition`)

* **(i)** `spectral_idempotents`: in any `R`-algebra, an element `σ` with
  `σ² = (q - q⁻¹) σ + 1`, where `q * qi = 1` and `q + qi` is a unit with inverse
  `c`, has orthogonal idempotents `e₊ = c(σ + qi)`, `e₋ = c(q - σ)` with
  `e₊ + e₋ = 1` and `σ = q e₊ - qi e₋`.
* **(ii)** `transition_probabilities`, `transition_rowStochastic`,
  `transition_braid_defect`: `p₊ = q²/(q²+1)`, `p₋ = 1/(q²+1)` sum to `1` and
  are non-negative over an ordered commutative ring (`p₊ = q² c₂`, `p₋ = c₂`
  with `c₂ (q² + 1) = 1`); `K = p₊ · 1 + p₋ · P_s` is
  row-stochastic for every permutation matrix `P_s`; and for any `s₁, s₂` with
  `s₁² = s₂² = 1` and `s₁s₂s₁ = s₂s₁s₂`,
  `K₁K₂K₁ - K₂K₁K₂ = p₊² p₋ (s₁ - s₂)`. For `s₁ ≠ s₂` and `p₊² p₋ ≠ 0` this
  is non-zero (`transition_not_braid`).
* **(iii)** `markov_memoryless`: the Markov stabilisation property of a Markov
  (Ocneanu) trace `T`.
* **(iv)** `trace_distinct_generators`: a word in which each generator occurs
  at most once, in any order, has trace `z^ℓ`; and `trace_s0s1s0`: with the
  Hecke quadratic relation, `tr(σ₀σ₁σ₀) = h z² + z`.

Ring-first (§7c); the order structure enters only in the non-negativity of
`p₊, p₋`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
-/

namespace QOU.MassTheory.Backing.HeckeMarkovTransition

open QOU.MathlibExt.OcneanuTrace

/-! ## (i) Spectral idempotents -/

section Idempotents

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `a·1 + b·σ`. -/
def lin (σ : A) (a b : R) : A := algebraMap R A a + b • σ

theorem lin_mul (σ : A) (h : R) (hσ : σ * σ = h • σ + 1) (a b c d : R) :
    lin σ a b * lin σ c d = lin σ (a * c + b * d) (a * d + b * c + b * d * h) := by
  simp only [lin, Algebra.algebraMap_eq_smul_one, add_mul, mul_add, smul_mul_assoc,
    mul_smul_comm, one_mul, mul_one, hσ, smul_add, smul_smul, add_smul]
  module

theorem lin_congr (σ : A) {a b a' b' : R} (ha : a = a') (hb : b = b') :
    lin σ a b = lin σ a' b' := by rw [ha, hb]

theorem lin_add (σ : A) (a b c d : R) :
    lin σ a b + lin σ c d = lin σ (a + c) (b + d) := by
  simp only [lin, map_add, add_smul]; abel

theorem lin_sub (σ : A) (a b c d : R) :
    lin σ a b - lin σ c d = lin σ (a - c) (b - d) := by
  simp only [lin, map_sub, sub_smul]; abel

theorem lin_smul (σ : A) (r a b : R) : r • lin σ a b = lin σ (r * a) (r * b) := by
  simp only [lin, Algebra.algebraMap_eq_smul_one, smul_add, smul_smul]

theorem lin_one (σ : A) : lin σ (1 : R) 0 = 1 := by simp [lin]
theorem lin_zero (σ : A) : lin σ (0 : R) 0 = 0 := by simp [lin]
theorem lin_sigma (σ : A) : lin σ (0 : R) 1 = σ := by simp [lin]

/-- **(i) Spectral idempotents** (`prop:hecke-markov-transition`). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem spectral_idempotents (σ : A) (q qi c : R) (hq : q * qi = 1)
    (hc : c * (q + qi) = 1) (hσ : σ * σ = (q - qi) • σ + 1) :
    let ep := lin σ (c * qi) c
    let em := lin σ (c * q) (-c)
    ep + em = 1 ∧ ep * ep = ep ∧ em * em = em ∧ ep * em = 0 ∧ em * ep = 0 ∧
      σ = q • ep - qi • em := by
  intro ep em
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [ep, em]; rw [lin_add, ← lin_one (R := R) σ]
    apply lin_congr
    · linear_combination hc
    · ring
  · simp only [ep]; rw [lin_mul σ _ hσ]
    apply lin_congr
    · linear_combination (c * qi) * hc - (c * c) * hq
    · linear_combination c * hc
  · simp only [em]; rw [lin_mul σ _ hσ]
    apply lin_congr
    · linear_combination (c * q) * hc - (c * c) * hq
    · linear_combination (-c) * hc
  · simp only [ep, em]; rw [lin_mul σ _ hσ, ← lin_zero (R := R) σ]
    apply lin_congr
    · linear_combination (c * c) * hq
    · ring
  · simp only [ep, em]; rw [lin_mul σ _ hσ, ← lin_zero (R := R) σ]
    apply lin_congr
    · linear_combination (c * c) * hq
    · ring
  · simp only [ep, em]; rw [lin_smul, lin_smul, lin_sub]
    refine (lin_sigma (R := R) σ).symm.trans ?_
    apply lin_congr
    · ring
    · linear_combination -hc

end Idempotents

/-! ## (ii) Transition probabilities and the transition operator -/

section Transition

/-- **(ii) Transition probabilities**: with `c₂ (q² + 1) = 1` (so `c₂ = 1/(q²+1)`),
`p₊ = q² c₂` and `p₋ = c₂` sum to `1` and are non-negative, over any ordered
commutative ring (ring first, §7c: the division is the unit hypothesis on `q² + 1`). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem transition_probabilities {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q c₂ : R) (hc₂ : c₂ * (q ^ 2 + 1) = 1) :
    q ^ 2 * c₂ + c₂ = 1 ∧ 0 ≤ q ^ 2 * c₂ ∧ 0 ≤ c₂ := by
  have hpos : 0 < q ^ 2 + 1 := by positivity
  have hc : 0 < c₂ := pos_of_mul_pos_left (by rw [hc₂]; exact one_pos) hpos.le
  exact ⟨by linear_combination hc₂, mul_nonneg (sq_nonneg q) hc.le, hc.le⟩

/-- **(ii) Row-stochasticity**: `K = p₊ · 1 + p₋ · P_s` has row sums `p₊ + p₋`
for every permutation matrix `P_s` (`P_s k l = 1` iff `s k = l`), hence `1`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem transition_rowStochastic {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]
    [DecidableEq ι] (s : Equiv.Perm ι) (a b : R) (hab : a + b = 1) (i : ι) :
    ∑ j, (a • (1 : Matrix ι ι R)
      + b • Matrix.of (fun k l => if s k = l then (1 : R) else 0)) i j = 1 := by
  simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.of_apply,
    Finset.sum_add_distrib, smul_eq_mul, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq, Finset.sum_ite_eq]
  simpa using hab

/-- **(ii) Braid defect** (`prop:hecke-markov-transition`): for involutions
`s₁, s₂` with `s₁s₂s₁ = s₂s₁s₂`, `Kᵢ = a + b sᵢ` satisfy
`K₁K₂K₁ - K₂K₁K₂ = a² b (s₁ - s₂)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem transition_braid_defect {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (a b : R) (x y : A) (hx : x * x = 1) (hy : y * y = 1) (hxy : x * y * x = y * x * y) :
    (a • 1 + b • x) * (a • 1 + b • y) * (a • 1 + b • x)
      - (a • 1 + b • y) * (a • 1 + b • x) * (a • 1 + b • y)
      = (a ^ 2 * b) • (x - y) := by
  have hxy' : x * (y * x) = y * (x * y) := by simp only [← mul_assoc, hxy]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
    mul_assoc, hx, hy, hxy']
  module

/-- The defect is non-zero when `s₁ ≠ s₂` and `a² b` is a non-zero-divisor on
`s₁ - s₂` (e.g. `a, b > 0` over an ordered ring acting on permutation
matrices). -/
theorem transition_not_braid {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (a b : R) (x y : A) (hx : x * x = 1) (hy : y * y = 1) (hxy : x * y * x = y * x * y)
    (hne : (a ^ 2 * b) • (x - y) ≠ 0) :
    (a • 1 + b • x) * (a • 1 + b • y) * (a • 1 + b • x)
      ≠ (a • 1 + b • y) * (a • 1 + b • x) * (a • 1 + b • y) := by
  intro h
  apply hne
  rw [← transition_braid_defect a b x y hx hy hxy, h, sub_self]

end Transition

/-! ## (iii), (iv) The Markov trace -/

section Trace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- **(iii) Memorylessness** (`prop:hecke-markov-transition`): for `x` in the
`n`-th algebra of the tower, `tr(x σₙ) = z tr(x)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem markov_memoryless (T : MarkovTrace R A) (n : ℕ) (x : A) (hx : x ∈ T.H n) :
    T.tr (x * T.g n) = T.z * T.tr x :=
  T.markov n x hx

theorem prod_mem_of_lt (T : MarkovTrace R A) (m : ℕ) :
    ∀ l : List ℕ, (∀ i ∈ l, i < m) → (l.map T.g).prod ∈ T.H m := by
  intro l hl
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons, List.prod_cons]
    refine (T.H m).mul_mem ?_ (ih fun j hj => hl j (List.mem_cons_of_mem _ hj))
    exact T.H_mono (Nat.succ_le_of_lt (hl i (List.mem_cons_self))) (T.g_mem i)

/-- **(iv) Factorisation for words with distinct generators**
(`prop:hecke-markov-transition`): if each generator occurs at most once, in
any order, then `tr(σ_{i₁} ⋯ σ_{i_ℓ}) = z^ℓ`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem trace_distinct_generators (T : MarkovTrace R A) :
    ∀ m : ℕ, ∀ l : List ℕ, l.Nodup → (∀ i ∈ l, i < m) →
      T.tr (l.map T.g).prod = T.z ^ l.length := by
  intro m
  induction m with
  | zero =>
    intro l _ hl
    cases l with
    | nil => simp [T.tr_one]
    | cons i l => exact absurd (hl i List.mem_cons_self) (Nat.not_lt_zero _)
  | succ m ih =>
    intro l hnd hl
    by_cases hm : m ∈ l
    · obtain ⟨l₁, l₂, rfl⟩ := List.append_of_mem hm
      have hnd' := List.nodup_middle.mp hnd
      rw [List.nodup_cons] at hnd'
      obtain ⟨hnotin, hnd12⟩ := hnd'
      have hlt : ∀ i ∈ l₂ ++ l₁, i < m := by
        intro i hi
        have hi' : i ∈ l₁ ++ m :: l₂ := by
          rcases List.mem_append.mp hi with h | h <;> simp [h]
        have hne : i ≠ m := by
          rintro rfl; exact hnotin (List.mem_append.mpr ((List.mem_append.mp hi).symm))
        exact lt_of_le_of_ne (Nat.lt_succ_iff.mp (hl i hi')) hne
      have hmem := prod_mem_of_lt T m (l₂ ++ l₁) hlt
      have key := ih (l₂ ++ l₁) (List.nodup_append_comm.mp hnd12) hlt
      simp only [List.map_append, List.prod_append, List.map_cons, List.prod_cons] at key hmem ⊢
      rw [← mul_assoc, T.tr_mul_comm, ← mul_assoc, T.markov m _ hmem, key]
      simp only [List.length_append, List.length_cons]
      ring
    · exact ih l hnd fun i hi => lt_of_le_of_ne (Nat.lt_succ_iff.mp (hl i hi))
        (fun h => hm (h ▸ hi))

/-- **(iv) A repeated generator breaks the factorisation**: with the Hecke
quadratic relation `σ₀² = h σ₀ + 1`, `tr(σ₀σ₁σ₀) = h z² + z`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem trace_s0s1s0 (T : MarkovTrace R A) (h : R)
    (hq0 : T.g 0 * T.g 0 = h • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 1 * T.g 0) = h * T.z ^ 2 + T.z := by
  have hmem : h • T.g 0 + 1 ∈ T.H 1 :=
    (T.H 1).add_mem ((T.H 1).smul_mem (T.g_mem 0) h) (T.H 1).one_mem
  rw [T.tr_mul_comm, ← mul_assoc, hq0, T.markov 1 _ hmem, map_add, map_smul,
    T.tr_gen, T.tr_one, smul_eq_mul]
  ring

/-- **Hecke generators as transition operators** (`prop:hecke-markov-transition`),
parts (i)–(iv) over a commutative ring: spectral idempotents; `p₊ + p₋ = 1`
(with `c₂ = 1/(q²+1)`) and the braid defect of `Kᵢ = p₊ + p₋ sᵢ`; Markov
memorylessness; `tr = z^ℓ` on words with distinct generators and
`tr(σ₀σ₁σ₀) = h z² + z`. Non-negativity of `p₊, p₋` over an ordered ring is
`transition_probabilities`, row-stochasticity `transition_rowStochastic`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/hecke-markov-transition.md
theorem hecke_markov_transition (T : MarkovTrace R A) (σ : A) (q qi c c₂ : R)
    (hq : q * qi = 1) (hc : c * (q + qi) = 1) (hc₂ : c₂ * (q ^ 2 + 1) = 1)
    (hσ : σ * σ = (q - qi) • σ + 1) (x y : A) (hx : x * x = 1) (hy : y * y = 1)
    (hxy : x * y * x = y * x * y)
    (hq0 : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    (let ep := lin σ (c * qi) c
     let em := lin σ (c * q) (-c)
     ep + em = 1 ∧ ep * ep = ep ∧ em * em = em ∧ ep * em = 0 ∧ em * ep = 0 ∧
       σ = q • ep - qi • em) ∧
    q ^ 2 * c₂ + c₂ = 1 ∧
    ((q ^ 2 * c₂) • 1 + c₂ • x) * ((q ^ 2 * c₂) • 1 + c₂ • y) * ((q ^ 2 * c₂) • 1 + c₂ • x)
      - ((q ^ 2 * c₂) • 1 + c₂ • y) * ((q ^ 2 * c₂) • 1 + c₂ • x) * ((q ^ 2 * c₂) • 1 + c₂ • y)
      = ((q ^ 2 * c₂) ^ 2 * c₂) • (x - y) ∧
    (∀ n : ℕ, ∀ a ∈ T.H n, T.tr (a * T.g n) = T.z * T.tr a) ∧
    (∀ m : ℕ, ∀ l : List ℕ, l.Nodup → (∀ i ∈ l, i < m) →
      T.tr (l.map T.g).prod = T.z ^ l.length) ∧
    T.tr (T.g 0 * T.g 1 * T.g 0) = (q - qi) * T.z ^ 2 + T.z :=
  ⟨spectral_idempotents σ q qi c hq hc hσ, by linear_combination hc₂,
    transition_braid_defect _ _ x y hx hy hxy, markov_memoryless T,
    trace_distinct_generators T, trace_s0s1s0 T _ hq0⟩

end Trace

end QOU.MassTheory.Backing.HeckeMarkovTransition
