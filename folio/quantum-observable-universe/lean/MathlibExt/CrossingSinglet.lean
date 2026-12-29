import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A crossing seen by the singlet of a strand and its dual

`V` has basis `e_0, …, e_{N-1}`. Three strands are written on `V ⊗ V ⊗ V*`: a passing strand, and the two strands of a
pair. A vector is its table of coefficients `f a b c`.

* `wt`, `qn`: the weights `q^(N-1-2b)` and their sum `[N]`, with `[N]² - 1 = [N-1] [N+1]`.
* `cross`: the crossing of the first two strands, with `cross² = h cross + 1`, `h = q - q⁻¹`.
* `sing`: the projector on the singlet of the pair. It has trace `1` over the pair (`trace_sing`).
* `sing_cross_sing`: `E x E = (q^N / [N]) E`, for every `N`.

Everything is over a commutative ring in which `q` and `[N]` are units, with inverses `p` and `e`.
-/

namespace MathlibExt.CrossingSinglet

open Finset

variable {R : Type*} [CommRing R]

/-- The weight `q^(N-1-2b)` of the basis vector `e_b`, written with `p = q⁻¹`. -/
def wt (q p : R) (N b : ℕ) : R := q ^ (N - 1 - b) * p ^ b

/-- The quantum integer `[N]`, the sum of the weights. -/
def qn (q p : R) (N : ℕ) : R := ∑ b ∈ range N, wt q p N b

theorem qn_zero (q p : R) : qn q p 0 = 0 := by simp [qn]

/-- `[N+1] = q [N] + q⁻ᴺ`. -/
theorem qn_succ (q p : R) (N : ℕ) : qn q p (N + 1) = q * qn q p N + p ^ N := by
  unfold qn wt
  rw [sum_range_succ, mul_sum]
  congr 1
  · refine sum_congr rfl fun b hb => ?_
    have : N + 1 - 1 - b = (N - 1 - b) + 1 := by have := mem_range.1 hb; omega
    rw [this, pow_succ]; ring
  · simp

/-- `h [N] = q^N - q⁻ᴺ`. -/
theorem step_mul_qn (q p : R) (N : ℕ) : (q - p) * qn q p N = q ^ N - p ^ N := by
  induction N with
  | zero => simp [qn_zero]
  | succ N ih => rw [qn_succ]; linear_combination q * ih

/-- `[N]² - 1 = [N-1] [N+1]`. -/
theorem qn_sq_sub_one {q p : R} (h : q * p = 1) (N : ℕ) :
    qn q p (N + 1) ^ 2 - 1 = qn q p N * qn q p (N + 2) := by
  have e1 := step_mul_qn q p N
  have e2 : q ^ N * p ^ N = 1 := by rw [← mul_pow, h, one_pow]
  rw [qn_succ q p (N + 1), qn_succ q p N, pow_succ p N]
  linear_combination (p ^ N) * e1 + e2

/-- **Closing one strand of a crossing gives the scalar `q^N`.** The first term is the crossing of equal letters. -/
theorem close_crossing {q p : R} (h : q * p = 1) {N a : ℕ} (ha : a < N) :
    q * wt q p N a + (q - p) * ∑ b ∈ range a, wt q p N b = q ^ N := by
  induction a with
  | zero =>
    obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    simp [wt, pow_succ, mul_comm]
  | succ a ih =>
    have ih := ih (by omega)
    rw [sum_range_succ]
    have e : wt q p N a = q * (q * wt q p N (a + 1)) := by
      unfold wt
      have : N - 1 - a = (N - 1 - (a + 1)) + 1 := by omega
      rw [this, pow_succ, pow_succ]
      linear_combination (-(q ^ (N - 1 - (a + 1)) * q * p ^ a)) * h
    have e' : p * wt q p N a = q * wt q p N (a + 1) := by
      rw [e]; linear_combination (q * wt q p N (a + 1)) * h
    linear_combination ih - e'

/-! ### The operators on three strands -/

/-- Coefficient tables of vectors in `V ⊗ V ⊗ V*`. -/
abbrev Tab (R : Type*) (N : ℕ) := Fin N → Fin N → Fin N → R

/-- The crossing of the first two strands: `e_a e_a ↦ q e_a e_a`, and for `a < b`, `e_a e_b ↦ e_b e_a` and
`e_b e_a ↦ e_a e_b + h e_b e_a`. -/
def cross (q p : R) (N : ℕ) : Module.End R (Tab R N) where
  toFun f a b c := if a = b then q * f a a c else f b a c + if b < a then (q - p) * f a b c else 0
  map_add' f g := by funext a b c; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' r f := by funext a b c; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- The projector on the singlet of the last two strands; `e` stands for `1/[N]`. -/
def sing (q p e : R) (N : ℕ) : Module.End R (Tab R N) where
  toFun f a b c := if b = c then e * ∑ d : Fin N, wt q p N d * f a d d else 0
  map_add' f g := by
    funext a b c; simp only [Pi.add_apply, mul_add, sum_add_distrib]; split_ifs <;> ring
  map_smul' r f := by
    funext a b c; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_left_comm _ r, ← mul_sum]
    split_ifs <;> ring

theorem cross_sq {q p : R} (h : q * p = 1) (N : ℕ) :
    cross q p N * cross q p N = (q - p) • cross q p N + 1 := by
  ext f a b c
  simp only [cross, Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rcases lt_trichotomy a b with hab | rfl | hab
  · simp [hab.ne, hab.ne', hab, not_lt.2 hab.le]; ring
  · simp only [if_true]; linear_combination (f a a c) * h
  · simp [hab.ne, hab.ne', hab, not_lt.2 hab.le]; ring

theorem sum_wt (q p : R) (N : ℕ) : ∑ d : Fin N, wt q p N d = qn q p N :=
  Fin.sum_univ_eq_sum_range (fun d => wt q p N d) N

theorem sing_sq {q p e : R} {N : ℕ} (he : e * qn q p N = 1) :
    sing q p e N * sing q p e N = sing q p e N := by
  ext f a b c
  simp only [sing, Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk, if_true]
  split_ifs
  · rw [← sum_mul, sum_wt, ← mul_assoc, he, one_mul]
  · rfl

/-- **The crossing seen by the singlet.** `E x E = (q^N/[N]) E`. -/
theorem sing_cross_sing {q p e : R} (h : q * p = 1) (N : ℕ) :
    sing q p e N * cross q p N * sing q p e N = (e * q ^ N) • sing q p e N := by
  ext f a b c
  simp only [sing, cross, Module.End.mul_apply, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, Pi.smul_apply,
    smul_eq_mul, if_true]
  by_cases hbc : b = c
  · simp only [hbc, if_true]
    generalize e * ∑ d : Fin N, wt q p N d * f a d d = F
    have key : ∑ d : Fin N, wt q p N d * (if a = d then q * (if a = d then F else 0)
        else (if a = d then e * ∑ x : Fin N, wt q p N x * f d x x else 0) + if d < a then (q - p) * F else 0) =
        q ^ N * F := by
      have : ∀ d : Fin N, wt q p N d * (if a = d then q * (if a = d then F else 0)
          else (if a = d then e * ∑ x : Fin N, wt q p N x * f d x x else 0) + if d < a then (q - p) * F else 0) =
          (if a = d then q * wt q p N d * F else 0) + (if (d : ℕ) < a then wt q p N d else 0) * ((q - p) * F) := by
        intro d
        rcases lt_trichotomy a d with hd | rfl | hd
        · simp [hd.ne, not_lt.2 hd.le]
        · simp; ring
        · simp [hd.ne', hd]
      rw [sum_congr rfl fun d _ => this d, sum_add_distrib, sum_ite_eq, if_pos (mem_univ _), ← sum_mul,
        Fin.sum_univ_eq_sum_range (fun d => if d < (a : ℕ) then wt q p N d else 0) N, ← sum_filter]
      have hf : (range N).filter (· < (a : ℕ)) = range a := by
        ext d; simp only [mem_filter, mem_range]; have := a.2; omega
      rw [hf]
      linear_combination F * close_crossing h a.2
    rw [key]; ring
  · simp [hbc]

/-- The table of `e_a ⊗ e_b ⊗ e_c*`. -/
def tab {N : ℕ} (a b c : Fin N) : Tab R N := fun a' b' c' => if a' = a ∧ b' = b ∧ c' = c then 1 else 0

/-- The projector on the singlet has trace `1` over the pair, for each state of the passing strand. -/
theorem trace_sing {q p e : R} {N : ℕ} (he : e * qn q p N = 1) (a : Fin N) :
    ∑ b, ∑ c, sing q p e N (tab a b c) a b c = 1 := by
  have : ∀ b c : Fin N, sing q p e N (tab a b c) a b c = if b = c then e * wt q p N b else 0 := by
    intro b c
    simp only [sing, tab, LinearMap.coe_mk, AddHom.coe_mk, true_and]
    split_ifs with hbc
    · subst hbc; simp
    · rfl
  simp only [this, sum_ite_eq, mem_univ, if_true, ← mul_sum, sum_wt, he]

end MathlibExt.CrossingSinglet
