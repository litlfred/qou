import MathlibExt.PBWCrystal.Saito
import MathlibExt.PBWCrystal.TypeG2Adjoint

/-!
# Saito's theorem in type `G₂`, for the word `(1,2,1,2,1,2)`

For a label `c = (a, b, c, d, e, g)` (of `F₁, F₁₂, F₁₁₂₂₂, F₁₂₂, F₁₂₂₂, F₂`) put
`ε₂(c) = max (b, b + 3c - 3a, 3c + 2d - b - 3a, 2d + 3e - b - 3a, g + d + 3e - b - 3a)` (`eps`), and let `R c` be the label obtained as follows (`R`). If the
last maximum is the fifth number, add one `F₂`; if it is the fourth, replace one `F₁₂₂` by `F₁₂₂₂`; the third, one `F₁₁₂₂₂` by two `F₁₂₂`; the
second, two `F₁₂` by `F₁₁₂₂₂` if `b ≥ d + 2`, and one `F₁₂` by `F₁₂₂` if `b = d + 1`; the first, one `F₁` by `F₁₂`.

**Theorem** (`f1_lead`). `f̃₂ B_c ≡ B_{R c}` modulo `q`.

**Theorem** (`saito_B`; Saito 1994, Theorem 4.1.2, for `G₂` and the word `(1,2,1,2,1,2)`). The `S`-span of the PBW basis `B` is `L(∞)`, and the classes of its elements
modulo `q` are the elements of `B(∞)`, each once.

*Proof.* The first theorem is the string lemma (`StringData.f_lead`) for the matrix of `e'₂` found in `TypeG2Adjoint`. Its hypotheses are inequalities
between the exponents of `q` in the matrix entries and the values of `ε₂`. There is one family of exceptional labels, those with `b = d` for which the second and
third numbers are maximal; they are reached from `F₂` instead of `e'₂` (`stringData`). For the second theorem, `f̃₁` adds one to `a` (`f0_B`), and every label
other than zero is `f̃₁` or `f̃₂` of a smaller one. ∎

-- Ref: Saito, *PBW basis of quantized universal enveloping algebras*, Publ. RIMS 30 (1994), Theorem 4.1.2
-/

namespace QuantumWeight.PBWCrystal.G2

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K] {q : Kˣ}

local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

/-! ### The combinatorial rule -/

/-- The string length `ε₂`. -/
def eps : Dat → ℕ := fun (a, b, c, d, e, g) =>
  (max ((b : ℤ)) (max ((b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ)) (max (3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ)) (max (2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ)) ((g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ))))) : ℤ).toNat

theorem eps_spec (a b c d e g : ℕ) : (b : ℤ) ≤ eps (a, b, c, d, e, g) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ eps (a, b, c, d, e, g) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ eps (a, b, c, d, e, g) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ eps (a, b, c, d, e, g) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ eps (a, b, c, d, e, g) ∧
    ((eps (a, b, c, d, e, g) : ℤ) = (b : ℤ) ∨ (eps (a, b, c, d, e, g) : ℤ) = (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∨ (eps (a, b, c, d, e, g) : ℤ) = 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∨ (eps (a, b, c, d, e, g) : ℤ) = 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∨ (eps (a, b, c, d, e, g) : ℤ) = (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ)) := by
  simp only [eps]
  omega

/-- The rule for `f̃₂`. -/
def R : Dat → Dat := fun (a, b, c, d, e, g) =>
  if (b : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) then (a, b, c, d, e, g + 1)
  else if (b : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) then (a, b, c, d - 1, e + 1, g)
  else if (b : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) then (a, b, c - 1, d + 2, e, g)
  else if (b : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) then if d + 2 ≤ b then (a, b - 2, c + 1, d, e, g) else (a, b - 1, c, d + 1, e, g)
  else (a - 1, b + 1, c, d, e, g)

/-- The cases of the rule. -/
def RSpec (z y : Dat) : Prop :=
  match z, y with
  | (a, b, c, d, e, g), (a', b', c', d', e', g') =>
    ((b : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ a' = a ∧ b' = b ∧ c' = c ∧ d' = d ∧ e' = e ∧ g' = g + 1) ∨
    ((b : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ≤ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ a' = a ∧ b' = b ∧ c' = c ∧ d = d' + 1 ∧ e' = e + 1 ∧ g' = g) ∨
    ((b : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ≤ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) ∧ a' = a ∧ b' = b ∧ c = c' + 1 ∧ d' = d + 2 ∧ e' = e ∧ g' = g) ∨
    ((b : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ d + 2 ≤ b ∧ a' = a ∧ b = b' + 2 ∧ c' = c + 1 ∧ d' = d ∧ e' = e ∧ g' = g) ∨
    ((b : ℤ) ≤ (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) ∧ b < d + 2 ∧ a' = a ∧ b = b' + 1 ∧ c' = c ∧ d' = d + 1 ∧ e' = e ∧ g' = g) ∨
    ((b : ℤ) + 3 * (c : ℤ) - 3 * (a : ℤ) < (b : ℤ) ∧ 3 * (c : ℤ) + 2 * (d : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) ∧ 2 * (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) ∧ (g : ℤ) + (d : ℤ) + 3 * (e : ℤ) - (b : ℤ) - 3 * (a : ℤ) < (b : ℤ) ∧ a = a' + 1 ∧ b' = b + 1 ∧ c' = c ∧ d' = d ∧ e' = e ∧ g' = g)

theorem R_spec (z : Dat) : RSpec z (R z) := by
  obtain ⟨a, b, c, d, e, g⟩ := z
  simp only [R]
  split_ifs <;> simp only [RSpec]
  · refine Or.inl ?_
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inl ?_)
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inl ?_))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inr (Or.inl ?_)))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_))))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (?_)))))
    and_intros <;> first | trivial | omega

theorem R_unique {z y : Dat} (h : RSpec z y) : y = R z := by
  have h1 := R_spec z
  revert h1
  generalize R z = w
  obtain ⟨a, b, c, d, e, g⟩ := z; obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a₂, b₂, c₂, d₂, e₂, g₂⟩ := w
  intro h1
  simp only [RSpec] at h h1
  simp only [Prod.mk.injEq]
  rcases h with h | h | h | h | h | h <;> rcases h1 with h1 | h1 | h1 | h1 | h1 | h1 <;> omega

theorem eps_R (z : Dat) : eps (R z) = eps z + 1 := by
  have h := R_spec z
  revert h
  generalize R z = y
  obtain ⟨a, b, c, d, e, g⟩ := z; obtain ⟨a', b', c', d', e', g'⟩ := y
  intro h
  have h1 := eps_spec a b c d e g
  have h2 := eps_spec a' b' c' d' e' g'
  simp only [RSpec] at h
  rcases h with h | h | h | h | h | h <;> omega

theorem R_inj : Function.Injective R := by
  intro z w hzw
  have h := R_spec z
  have h1 := R_spec w
  rw [← hzw] at h1
  revert h h1
  generalize R z = y
  obtain ⟨a, b, c, d, e, g⟩ := z; obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a₂, b₂, c₂, d₂, e₂, g₂⟩ := w
  intro h h1
  simp only [RSpec] at h h1
  simp only [Prod.mk.injEq]
  rcases h with h | h | h | h | h | h <;> rcases h1 with h1 | h1 | h1 | h1 | h1 | h1 <;> omega

theorem R_surj (y : Dat) (hy : eps y ≠ 0) : ∃ z, y = R z := by
  obtain ⟨a, b, c, d, e, g⟩ := y
  have h := eps_spec a b c d e g
  have key : ∃ z, RSpec z (a, b, c, d, e, g) := by
    by_cases h0 : (eps (a, b, c, d, e, g) : ℤ) = b
    · exact ⟨(a + 1, b - 1, c, d, e, g), by
        simp only [RSpec]
        refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (?_)))))
        and_intros <;> first | trivial | omega⟩
    by_cases h1 : (eps (a, b, c, d, e, g) : ℤ) = b + 3 * c - 3 * a
    · exact ⟨(a, b + 2, c - 1, d, e, g), by
        simp only [RSpec]
        refine Or.inr (Or.inr (Or.inr (Or.inl ?_)))
        and_intros <;> first | trivial | omega⟩
    by_cases h2 : (eps (a, b, c, d, e, g) : ℤ) = 3 * c + 2 * d - b - 3 * a
    · by_cases h3 : d = b + 1
      · exact ⟨(a, b + 1, c, d - 1, e, g), by
          simp only [RSpec]
          refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_))))
          and_intros <;> first | trivial | omega⟩
      · exact ⟨(a, b, c + 1, d - 2, e, g), by
          simp only [RSpec]
          refine Or.inr (Or.inr (Or.inl ?_))
          and_intros <;> first | trivial | omega⟩
    by_cases h3 : (eps (a, b, c, d, e, g) : ℤ) = 2 * d + 3 * e - b - 3 * a
    · exact ⟨(a, b, c, d + 1, e - 1, g), by
        simp only [RSpec]
        refine Or.inr (Or.inl ?_)
        and_intros <;> first | trivial | omega⟩
    · exact ⟨(a, b, c, d, e, g - 1), by
        simp only [RSpec]
        refine Or.inl ?_
        and_intros <;> first | trivial | omega⟩
  obtain ⟨z, hz⟩ := key
  exact ⟨z, R_unique hz⟩

/-! ### The bounds on the entries -/

section Bounds

variable {S : Subring K} (hS : AtZero S q)
include hS

theorem v_mem {n : ℤ} (hn : 0 ≤ n) : v q n ∈ S := by
  obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hn
  simpa [v] using S.pow_mem hS.mem m

theorem v_sm {n : ℤ} (hn : 1 ≤ n) : Sm S q (v q n) := by
  refine ⟨v q (n - 1), v_mem hS (by omega), ?_⟩
  rw [← v_one, v_mul]; congr 1; ring

omit hS in
theorem pow_v (k : ℕ) : (q : K) ^ k = v q k := by simp [v]

/-- `u ≡ 1` modulo `q`. -/
def One (S : Subring K) (q : Kˣ) (u : K) : Prop := Sm S q (u - 1)

omit hS in
theorem One.one : One S q (1 : K) := by rw [One, sub_self]; exact Sm.zero
theorem One.mem {u : K} (h : One S q u) : u ∈ S := by simpa using S.add_mem (Sm.mem hS h) S.one_mem
theorem One.mul {u w : K} (h : One S q u) (h' : One S q w) : One S q (u * w) := by
  have := (Sm.mul_right h (h'.mem hS)).add h'
  rw [One]; convert this using 1; ring
theorem One.pow {u : K} (h : One S q u) (n : ℕ) : One S q (u ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact One.one
  | succ n ih => rw [pow_succ]; exact ih.mul hS h
theorem One.inv {u : K} (h : One S q u) : IsUnit u ∧ One S q (Ring.inverse u) := by
  obtain ⟨s, hs, h1⟩ := h
  obtain ⟨w, hw, h2⟩ := hS.inv s hs
  have h3 : u * w = 1 := by rw [← h2]; linear_combination w * h1
  have h4 : IsUnit u := IsUnit.of_mul_eq_one (a := _) w h3
  refine ⟨h4, ?_⟩
  have h5 : Ring.inverse u = w := h4.mul_left_cancel (by rw [Ring.mul_inverse_cancel _ h4, h3])
  rw [h5]
  exact ⟨-(w * s), S.neg_mem (S.mul_mem hw hs), by linear_combination h3 - w * h1⟩
theorem one_v {n : ℤ} (hn : 1 ≤ n) : One S q (1 - v q n) := by
  rw [One]; convert (v_sm hS hn).neg using 1; ring
theorem One.po {r : ℤ} (hr : 1 ≤ r) (n : ℕ) : One S q (po (v q r) n) := by
  induction n with
  | zero => exact One.one
  | succ n ih =>
    refine ih.mul hS ?_
    rw [v_pow]
    exact one_v hS (by push_cast; nlinarith)

theorem one_den (c : Dat) : One S q (den q c) := by
  have h6 := One.po hS (r := 6) (by norm_num)
  have h2 := One.po hS (r := 2) (by norm_num)
  exact (((((h6 _).mul hS (h2 _)).mul hS (h6 _)).mul hS (h2 _)).mul hS (h6 _)).mul hS (h2 _)

theorem one_nrm (c : Dat) : One S q (nrm q c) :=
  (((one_v hS (by norm_num)).pow hS _).mul hS ((one_v hS (by norm_num)).pow hS _)).mul hS ((one_den hS c).inv hS).2

/-- An entry of `e'₂` is `qⁿ` times an element of `1 + qS`. -/
theorem ent_stp {y d : Dat} {n : ℤ} (h : Stp y d n) : ∃ u, One S q u ∧ ent q y d = v q n * u := by
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := d
  simp only [Stp] at h
  rw [ent, toZ, toZ, P2_apply]
  simp only [dl, Prod.mk.injEq]
  have h12 : One S q (1 + v q 2) := by rw [One, add_sub_cancel_left]; exact v_sm hS (by norm_num)
  rcases h with h | h | h | h | h | h
  · refine ⟨1 - v q (6 * a), one_v hS (by omega), ?_⟩
    rw [if_pos (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), h.2.2.2.2.2.2]
    ring
  · refine ⟨(1 + v q 2) * (1 - v q (2 * b)), h12.mul hS (one_v hS (by omega)), ?_⟩
    rw [if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), h.2.2.2.2.2.2]
    ring
  · refine ⟨(1 - v q (2 * b - 2)) * (1 - v q (2 * b)), (one_v hS (by omega)).mul hS (one_v hS (by omega)), ?_⟩
    rw [if_neg (by omega), if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), h.2.2.2.2.2.2]
    ring
  · refine ⟨1 - v q (6 * c), one_v hS (by omega), ?_⟩
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega), if_neg (by omega), if_neg (by omega), h.2.2.2.2.2.2]
    ring
  · refine ⟨1 - v q (2 * d), one_v hS (by omega), ?_⟩
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega), if_neg (by omega), h.2.2.2.2.2.2]
    ring
  · refine ⟨1, One.one, ?_⟩
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos (by omega), h.2.2.2.2.2.2]
    ring

theorem ent_mem {y d : Dat} (k : ℕ) (h : ∀ n, Stp y d n → 0 ≤ k + n) : (q : K) ^ k * ent q y d ∈ S := by
  by_cases h1 : ∃ n, Stp y d n
  · obtain ⟨n, h1⟩ := h1
    obtain ⟨u, hu, h2⟩ := ent_stp hS h1
    rw [h2, pow_v, ← mul_assoc, v_mul]
    exact S.mul_mem (v_mem hS (h n h1)) (hu.mem hS)
  · rw [ent_eq_zero fun n hn => h1 ⟨n, hn⟩, mul_zero]; exact S.zero_mem

theorem ent_sm {y d : Dat} (k : ℕ) (h : ∀ n, Stp y d n → 1 ≤ k + n) : Sm S q ((q : K) ^ k * ent q y d) := by
  by_cases h1 : ∃ n, Stp y d n
  · obtain ⟨n, h1⟩ := h1
    obtain ⟨u, hu, h2⟩ := ent_stp hS h1
    rw [h2, pow_v, ← mul_assoc, v_mul]
    exact (v_sm hS (h n h1)).mul_right (hu.mem hS)
  · rw [ent_eq_zero fun n hn => h1 ⟨n, hn⟩, mul_zero]; exact Sm.zero

theorem ent_one {y d : Dat} (k : ℕ) (h : Stp y d (-k)) : One S q ((q : K) ^ k * ent q y d) := by
  obtain ⟨u, hu, h2⟩ := ent_stp hS h
  rw [h2, pow_v, ← mul_assoc, v_mul, add_neg_cancel, v_zero, one_mul]; exact hu

end Bounds

/-! ### The inequalities -/

/-- The exceptional labels: `b = d`, and the second and third numbers are maximal. -/
def Exc (y : Dat) : Prop := y.2.1 = y.2.2.2.1 ∧ (eps y : ℤ) = y.2.1 + 3 * y.2.2.1 - 3 * y.1

theorem low {y d : Dat} {n : ℤ} (h : Stp y d n) : 0 ≤ eps y + n ∧ (eps d = eps y → 1 ≤ eps y + n) := by
  obtain ⟨a', b', c', d', e', g'⟩ := y; obtain ⟨a, b, c, d, e, g⟩ := d
  have h1 := eps_spec a' b' c' d' e' g'
  have h2 := eps_spec a b c d e g
  simp only [Stp] at h
  rcases h with h | h | h | h | h | h <;> omega

theorem step_R (z : Dat) : Stp (R z) z (-eps z) := by
  have h := R_spec z
  revert h
  generalize R z = y
  obtain ⟨a, b, c, d, e, g⟩ := z; obtain ⟨a', b', c', d', e', g'⟩ := y
  intro h
  have h1 := eps_spec a b c d e g
  simp only [RSpec] at h
  simp only [Stp]
  rcases h with h | h | h | h | h | h
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (?_)))))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ?_))))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inr (Or.inl ?_)))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inr (Or.inl ?_))
    and_intros <;> first | trivial | omega
  · refine Or.inr (Or.inl ?_)
    and_intros <;> first | trivial | omega
  · refine Or.inl ?_
    and_intros <;> first | trivial | omega

theorem good_R {z d : Dat} {n : ℤ} (hy : ¬ Exc (R z)) (h : Stp (R z) d n) :
    0 ≤ eps z + n ∧ (d ≠ z → eps d = eps z → 1 ≤ eps z + n) := by
  have h0 := R_spec z
  have h3 := eps_R z
  revert h0 hy h h3
  generalize R z = y
  obtain ⟨a, b, c, d', e, g⟩ := z; obtain ⟨a', b', c', d₁, e', g'⟩ := y; obtain ⟨a₂, b₂, c₂, d₂, e₂, g₂⟩ := d
  intro hy h h0 h3
  have h1 := eps_spec a b c d' e g
  have h2 := eps_spec a₂ b₂ c₂ d₂ e₂ g₂
  have h4 := eps_spec a' b' c' d₁ e' g'
  simp only [RSpec] at h0
  simp only [Stp] at h
  simp only [Exc] at hy
  simp only [ne_eq, Prod.mk.injEq]
  rcases h with h | h | h | h | h | h <;> rcases h0 with h0 | h0 | h0 | h0 | h0 | h0 <;> omega

theorem exc_R {z c : Dat} {n : ℤ} (hy : Exc (R z)) (h : Stp c z n) :
    0 ≤ eps z + n ∧ (c ≠ R z → eps c = eps z + 1 → 1 ≤ eps z + n) := by
  have h0 := R_spec z
  have h3 := eps_R z
  revert h0 hy h3
  generalize R z = y
  obtain ⟨a, b, c', d', e, g⟩ := z; obtain ⟨a', b', c₁, d₁, e', g'⟩ := y; obtain ⟨a₂, b₂, c₂, d₂, e₂, g₂⟩ := c
  intro hy h0 h3
  have h1 := eps_spec a b c' d' e g
  have h2 := eps_spec a₂ b₂ c₂ d₂ e₂ g₂
  have h4 := eps_spec a' b' c₁ d₁ e' g'
  simp only [RSpec] at h0
  simp only [Stp] at h
  simp only [Exc] at hy
  simp only [ne_eq, Prod.mk.injEq]
  rcases h with h | h | h | h | h | h <;> rcases h0 with h0 | h0 | h0 | h0 | h0 | h0 <;> omega

/-! ### The string data -/

section Main

variable {S : Subring K} (hS : AtZero S q) (hn : IsUnit (br q 1)) (k : ∀ i, KashiwaraOps cartan q i)

/-- Left multiplication by `F₂`. -/
noncomputable abbrev F2 (q : Kˣ) : Module.End K (Uq q) := Algebra.lmul K (Uq q) (x2 q)

theorem dp_F2 (n : ℕ) (u : Uq q) : dp q (F2 q) n u = dp q (x2 q) n * u := by
  rw [F2, ← dp_map]; rfl

/-- The basis `B`. -/
noncomputable abbrev bas (hS : AtZero S q) (hn : IsUnit (br q 1)) : Module.Basis Dat K (Uq q) := (coords (isUnit_qInt hS) hn).basis

theorem adj (x y : Dat) : br q 1 * ((bas hS hn).repr (F2 q (bas hS hn x)) y * nrm q y) = br q 1 * (ent q y x * nrm q x) := by
  have hu := isUnit_qInt hS
  have h1 := F_B hu hn x y
  have h2 := T2_den (q := q) x y
  have h3 := Ring.mul_inverse_cancel _ ((one_den hS x).inv hS).1
  have h4 := Ring.mul_inverse_cancel _ ((one_den hS y).inv hS).1
  have h5 : F2 q (bas hS hn x) = x2 q * B q x := by rw [Coords.basis_apply]; rfl
  rw [h5, ← mul_assoc, h1, nrm, nrm]
  by_cases h : ∃ n, Stp y x n
  · obtain ⟨n, h⟩ := h
    rw [(wt_stp h).1, (wt_stp h).2, pow_succ]
    generalize Ring.inverse (den q x) = ix at *
    generalize Ring.inverse (den q y) = iy at *
    linear_combination (1 - v q 6) ^ (wt x).1 * (1 - v q 2) ^ (wt x).2 *
      (ix * iy * h2 - T2 q (dl (toZ x)) (toZ y) * (1 - v q 2) * iy * h3 + br q 1 * ent q y x * ix * h4)
  · have h : ∀ n, ¬ Stp y x n := fun n hn => h ⟨n, hn⟩
    rw [T2_eq_zero h, ent_eq_zero h]; ring

/-- **The string lemma applies** to `F₂`, `e'₂` and the PBW basis `B`. -/
theorem stringData : StringData S q (bas hS hn) (nrm q) (F2 q) (k 1).e eps R wt (0, 1) Prod.snd := by
  have hu := isUnit_qInt hS
  have hE : ∀ y d, (bas hS hn).repr ((k 1).e (bas hS hn y)) d = ent q y d := fun y d => by
    rw [Coords.basis_apply]; exact e_B hu hn (k 1) y d
  have hw : ∀ {y d n}, Stp y d n → wt y = wt d + (0, 1) := fun h => Prod.ext (wt_stp h).1 (wt_stp h).2
  have ha : ∀ x y, (bas hS hn).repr (F2 q (bas hS hn x)) y * nrm q y = ent q y x * nrm q x := fun x y => hn.mul_left_cancel (adj hS hn x y)
  refine
    { norm := one_nrm hS
      adj := fun x y => by rw [hE, ha]
      ht_add := fun μ => rfl
      add_inj := fun μ ν h => add_right_cancel h
      wt_E := fun y d h => ?_
      wt_R := fun x => hw (step_R x)
      eps_R := eps_R
      inj := R_inj
      surj := R_surj
      low := fun y d => by rw [hE]; exact ent_mem hS _ fun n h => (low h).1
      low' := fun y d h => by rw [hE]; exact ent_sm hS _ fun n h1 => (low h1).2 h
      top := fun z => ?_ }
  · rw [hE] at h
    by_contra h1
    exact h (ent_eq_zero fun n h2 => h1 (hw h2))
  · by_cases hy : Exc (R z)
    · right
      have h1 : ∀ c, (q : K) ^ eps z * (bas hS hn).repr (F2 q (bas hS hn z)) c =
          (q : K) ^ eps z * ent q c z * (nrm q z * Ring.inverse (nrm q c)) := fun c => by
        have h2 := Ring.mul_inverse_cancel _ ((one_nrm hS c).inv hS).1
        linear_combination (q : K) ^ eps z * (Ring.inverse (nrm q c) * ha z c - (bas hS hn).repr (F2 q (bas hS hn z)) c * h2)
      have h2 : ∀ c, One S q (nrm q z * Ring.inverse (nrm q c)) := fun c => (one_nrm hS z).mul hS ((one_nrm hS c).inv hS).2
      refine ⟨fun c => ?_, fun c hc hc' => ?_, ?_⟩
      · rw [h1]; exact S.mul_mem (ent_mem hS _ fun n h => (exc_R hy h).1) ((h2 c).mem hS)
      · rw [h1]; exact (ent_sm hS _ fun n h => (exc_R hy h).2 hc hc').mul_right ((h2 c).mem hS)
      · rw [h1]; exact (ent_one hS _ (step_R z)).mul hS (h2 _)
    · left
      refine ⟨fun d => ?_, fun d hd hd' => ?_, ?_⟩
      · rw [hE]; exact ent_mem hS _ fun n h => (good_R hy h).1
      · rw [hE]; exact ent_sm hS _ fun n h => (good_R hy h).2 hd hd'
      · rw [hE]; exact ent_one hS _ (step_R z)

include hS hn in
/-- Kashiwara's operators for `F₂` as string operators. -/
theorem strings : ∃ e, Strings q (F2 q) (k 1).e (k 1).f e := by
  have hu := isUnit_qInt hS
  have hself : ∀ x, (k 1).e (x2 q * x) = x + 𝐩 ^ 2 • (x2 q * (k 1).e x) := fun x => by
    have := (k 1).e_F_mul 1 x; rw [if_pos rfl, ← chi, chi11] at this; exact this
  have hoth : ∀ x, (k 1).e (x1 q * x) = ((q ^ 3 : Kˣ) : K) • (x1 q * (k 1).e x) := fun x => by
    have := (k 1).e_F_mul 0 x; rw [if_neg (by decide), zero_add, ← chi, chi10] at this; exact this
  let eq : Dat ≃ ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
    ⟨fun m => (m.2.2.2.2.2, m.2.2.2.2.1, m.2.2.2.1, m.2.2.1, m.2.1, m.1),
      fun m => (m.2.2.2.2.2, m.2.2.2.2.1, m.2.2.2.1, m.2.2.1, m.2.1, m.1), fun _ => rfl, fun _ => rfl⟩
  refine exists_strings hu hself ((coords' hu hn).basis.reindex eq) (fun n m => ?_) (fun m => ?_) fun n u h => ?_
  · rw [dp_F2]; simp [B', eq]
  · simpa [B', eq] using e1_vanish hu (k 1).e_one hself hoth m.2.2.2.2 m.2.2.2.1 m.2.2.1 m.2.1 m.1
  · rw [dp_F2, dp_F2]
    have := (k 1).f_dp n u h
    rwa [show q ^ cartan.d 1 = q from pow_one q] at this

include hS hn

/-- **`f̃₂` on the PBW basis**: `f̃₂ B_c ≡ B_{R c}` modulo `q`. -/
theorem f1_lead (c : Dat) : Lead S q (B q) wt ((k 1).f (B q c)) (R c) := by
  obtain ⟨e, H⟩ := strings hS hn k
  have h := (stringData hS hn k).f_lead' H hS c
  have h1 : (bas hS hn : Dat → Uq q) = B q := funext fun c => Coords.basis_apply _ c
  rwa [h1] at h

omit hS hn in
theorem wt_finite (μ : ℕ × ℕ) : {c | wt c = μ}.Finite := by
  obtain ⟨m, n⟩ := μ
  refine ((Set.finite_Iic m).prod ((Set.finite_Iic m).prod ((Set.finite_Iic m).prod ((Set.finite_Iic m).prod
    ((Set.finite_Iic m).prod (Set.finite_Iic n)))))).subset ?_
  rintro ⟨a, b, c, d, e, g⟩ h
  simp only [Set.mem_setOf_eq, wt, Prod.mk.injEq] at h
  simp only [Set.mem_prod, Set.mem_Iic]
  omega

/-- `f̃₁` and `f̃₂` map leading terms to leading terms. -/
theorem lead_f (i : Fin 2) {θ : Uq q} {c : Dat} (h : Lead S q (B q) wt θ c) :
    ∃ c', Lead S q (B q) wt ((k i).f θ) c' ∧ (i = 0 → c' = (c.1 + 1, c.2)) ∧ (i = 1 → c' = R c) := by
  have hu := isUnit_qInt hS
  fin_cases i
  · refine ⟨(c.1 + 1, c.2), h.shift hS (k 0).f (fun c => (c.1 + 1, c.2)) (fun d hd => ?_) (fun d _ => ?_),
      fun _ => rfl, fun h => absurd h (by decide)⟩
    · have h1 := congrArg Prod.fst hd; have h2 := congrArg Prod.snd hd
      simp only [wt] at h1 h2 ⊢; exact Prod.ext (by simp only; omega) (by simp only; omega)
    · have h1 := f0_B hu (k 0) d.1 d.2.1 d.2.2.1 d.2.2.2.1 d.2.2.2.2.1 d.2.2.2.2.2
      exact h1 ▸ Cong.refl _ _
  · refine ⟨R c, ?_, fun h => absurd h (by decide), fun _ => rfl⟩
    have hR : ∀ c, wt (R c) = wt c + (0, 1) := (stringData hS hn k).wt_R
    refine (Cong.map (k 1).f (L' := Lh S (B q) wt (wt (R c))) ?_ h).trans (f1_lead hS hn k c)
    refine map_span _ ?_
    rintro _ ⟨d, hd, rfl⟩
    have h1 := (f1_lead hS hn k d).mem hS (B_mem_Lh S _ _ _)
    rwa [hR, show wt d = wt c from hd, ← hR] at h1

/-- **Saito's theorem in type `G₂`** for the PBW basis of the word `(1,2,1,2,1,2)`. -/
theorem saito_B [Nontrivial K] : latt S (B q) = Linf S (fun i => (k i).f) 1 ∧
    Set.BijOn (fun c => cls S q (fun i => (k i).f) 1 (B q c)) Set.univ (Binf S q (fun i => (k i).f) 1) := by
  have hu := isUnit_qInt hS
  have h1 : Lead S q (B q) wt 1 (0, 0, 0, 0, 0, 0) := by
    have : B q (0, 0, 0, 0, 0, 0) = 1 := by simp [B]
    rw [← this]; exact Cong.refl _ _
  refine crystal_of_lead hS wt_finite (coords hu hn).linearIndependent (fun w => ?_) (fun c => ?_)
  · induction w with
    | nil => exact ⟨_, h1⟩
    | cons i w ih =>
      obtain ⟨c, hc⟩ := ih
      obtain ⟨c', h, -⟩ := lead_f hS hn k i hc
      exact ⟨c', h⟩
  · induction hm : (wt c).1 + (wt c).2 using Nat.strong_induction_on generalizing c with
    | _ m ih =>
    by_cases ha : c.1 = 0
    · by_cases he : eps c = 0
      · obtain ⟨a, b, c, d, e, g⟩ := c
        have h2 := eps_spec a b c d e g
        simp only at ha
        obtain rfl : b = 0 := by omega
        obtain rfl : c = 0 := by omega
        obtain rfl : d = 0 := by omega
        obtain rfl : e = 0 := by omega
        obtain rfl : g = 0 := by omega
        subst ha
        exact ⟨[], h1⟩
      · obtain ⟨z, rfl⟩ := R_surj c he
        have h2 := wt_stp (step_R z)
        obtain ⟨w, hw⟩ := ih ((wt z).1 + (wt z).2) (by omega) z rfl
        obtain ⟨c', h3, -, h4⟩ := lead_f hS hn k 1 hw
        rw [h4 rfl] at h3
        exact ⟨1 :: w, h3⟩
    · obtain ⟨a, r⟩ := c
      obtain ⟨a, rfl⟩ := Nat.exists_eq_succ_of_ne_zero ha
      obtain ⟨w, hw⟩ := ih ((wt (a, r)).1 + (wt (a, r)).2) (by simp only [wt] at hm ⊢; omega) (a, r) rfl
      obtain ⟨c', h3, h4, -⟩ := lead_f hS hn k 0 hw
      rw [h4 rfl] at h3
      exact ⟨0 :: w, h3⟩

end Main

end QuantumWeight.PBWCrystal.G2
