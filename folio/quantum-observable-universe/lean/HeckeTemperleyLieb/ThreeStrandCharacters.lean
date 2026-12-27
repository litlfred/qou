/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.Sl3JimboTower
import HeckeTemperleyLieb.HeckeWedderburn3Ring

/-!
# Weighted traces on three strands are character sums, for every number of colours

Let `H₃(q)` act on `V^{⊗3}`, `V = R^d`, by the Jimbo braiding (`jHom`), and let `k₀, …, k_{d−1}` be arbitrary elements of the
commutative ring `R`. The trace of `x` weighted by `k ⊗ k ⊗ k` is

`h₃(k) χ⁽³⁾(x) + s₍₂,₁₎(k) χ⁽²,¹⁾(x) + e₃(k) χ⁽¹,¹,¹⁾(x)`,

where the characters are the traces of the three irreducible representations (`rho`) and the coefficients are the Schur
polynomials, as sums over semistandard tableaux.

* `wtrace_eq_characters`: the formula, for every `x`.
* `characters_word`: the characters of `Σ cᵢ wordᵢ` in the six coefficients `cᵢ`.
* `wtrace_two`, `wtrace_three`: two and three colours with the weights `(q⁻¹, q)` and `(q⁻², 1, q²)`.
* `wtrace_eq_trace`, `tr2_eq_trace`: the sums over diagonal entries used here are traces of linear maps.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.ThreeStrandCharacters

open Finset QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3JimboTower QOU.SchurWeyl.HeckeWedderburn3Ring

variable {R : Type*} [CommRing R] {d : ℕ}

section Schur

/-- `h₃(k)`: the sum over the rows `a ≤ b ≤ c`. -/
def schur3 (k : Fin d → R) : R := ∑ a, ∑ b, ∑ c, if a ≤ b ∧ b ≤ c then k a * k b * k c else 0

/-- `s₍₂,₁₎(k)`: the sum over the semistandard tableaux with first row `a ≤ b` and second row `c > a`. -/
def schur21 (k : Fin d → R) : R := ∑ a, ∑ b, ∑ c, if a ≤ b ∧ a < c then k a * k b * k c else 0

/-- `e₃(k)`: the sum over the columns `a < b < c`. -/
def schur111 (k : Fin d → R) : R := ∑ a, ∑ b, ∑ c, if a < b ∧ b < c then k a * k b * k c else 0

/-- The sum over the triples of a given shape. -/
def sum3 (k : Fin d → R) (F : Fin d → Fin d → Fin d → R) : R := ∑ a, ∑ b, ∑ c, k a * k b * k c * F a b c

theorem sum3_congr (k : Fin d → R) {F G : Fin d → Fin d → Fin d → R} (h : ∀ a b c, F a b c = G a b c) :
    sum3 k F = sum3 k G := by rw [show F = G from funext fun a => funext fun b => funext fun c => h a b c]

theorem sum3_add (k : Fin d → R) (F G : Fin d → Fin d → Fin d → R) :
    sum3 k (fun a b c => F a b c + G a b c) = sum3 k F + sum3 k G := by
  simp only [sum3, mul_add, sum_add_distrib]

theorem sum3_mul (k : Fin d → R) (r : R) (F : Fin d → Fin d → Fin d → R) :
    sum3 k (fun a b c => r * F a b c) = r * sum3 k F := by
  simp only [sum3, mul_sum]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => by ring

theorem sum3_swap₁ (k : Fin d → R) (F : Fin d → Fin d → Fin d → R) : sum3 k F = sum3 k fun a b c => F b a c := by
  rw [sum3, sum_comm]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => by ring

theorem sum3_swap₂ (k : Fin d → R) (F : Fin d → Fin d → Fin d → R) : sum3 k F = sum3 k fun a b c => F a c b := by
  rw [sum3, sum_congr rfl fun a _ => sum_comm]
  exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => by ring

/-- The sum over `a = b = c`. -/
def s₀ (k : Fin d → R) : R := sum3 k fun a b c => if a = b ∧ b = c then 1 else 0
/-- The sum over `a = b < c`. -/
def s₁ (k : Fin d → R) : R := sum3 k fun a b c => if a = b ∧ b < c then 1 else 0
/-- The sum over `a < b = c`. -/
def s₂ (k : Fin d → R) : R := sum3 k fun a b c => if a < b ∧ b = c then 1 else 0
/-- The sum over `a < b < c`. -/
def s₃ (k : Fin d → R) : R := sum3 k fun a b c => if a < b ∧ b < c then 1 else 0

theorem s_def (k : Fin d → R) : sum3 k (fun a b c => if a = b ∧ b = c then 1 else 0) = s₀ k ∧
    sum3 k (fun a b c => if a = b ∧ b < c then 1 else 0) = s₁ k ∧
    sum3 k (fun a b c => if a < b ∧ b = c then 1 else 0) = s₂ k ∧
    sum3 k (fun a b c => if a < b ∧ b < c then 1 else 0) = s₃ k := ⟨rfl, rfl, rfl, rfl⟩

theorem schur3_eq (k : Fin d → R) : schur3 k = s₀ k + s₁ k + s₂ k + s₃ k := by
  rw [s₀, s₁, s₂, s₃, ← sum3_add, ← sum3_add, ← sum3_add]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => ?_
  simp only [Fin.lt_def, Fin.le_def, Fin.ext_iff]
  split_ifs <;> first | (exfalso; omega) | ring

theorem schur111_eq (k : Fin d → R) : schur111 k = s₃ k :=
  sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => (mul_boole _ _).symm

/-- Of the tableaux of shape `(2,1)` those with `a < c < b` are exchanged with `a < b < c`. -/
theorem schur21_eq (k : Fin d → R) : schur21 k = s₁ k + s₂ k + 2 * s₃ k := by
  have h1 : s₃ k = sum3 k fun a b c => if a < c ∧ c < b then 1 else 0 := sum3_swap₂ _ _
  rw [two_mul]
  nth_rw 2 [h1]
  rw [s₁, s₂, s₃, ← sum3_add, ← sum3_add, ← sum3_add]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => sum_congr rfl fun c _ => ?_
  simp only [Fin.lt_def, Fin.le_def, Fin.ext_iff]
  split_ifs <;> first | (exfalso; omega) | ring

/-- The other orders of a triple give the same sums. -/
theorem s₁_perm (k : Fin d → R) : sum3 k (fun a b c => if a = c ∧ c < b then 1 else 0) = s₁ k ∧
    sum3 k (fun a b c => if b = c ∧ c < a then 1 else 0) = s₁ k :=
  ⟨(sum3_swap₂ _ _).symm, ((sum3_swap₂ _ _).trans (sum3_swap₁ _ _)).symm⟩

theorem s₂_perm (k : Fin d → R) : sum3 k (fun a b c => if b < a ∧ a = c then 1 else 0) = s₂ k ∧
    sum3 k (fun a b c => if c < a ∧ a = b then 1 else 0) = s₂ k :=
  ⟨(sum3_swap₁ _ _).symm, ((sum3_swap₁ _ _).trans (sum3_swap₂ _ _)).symm⟩

theorem s₃_perm (k : Fin d → R) : sum3 k (fun a b c => if a < c ∧ c < b then 1 else 0) = s₃ k ∧
    sum3 k (fun a b c => if b < a ∧ a < c then 1 else 0) = s₃ k ∧
    sum3 k (fun a b c => if c < a ∧ a < b then 1 else 0) = s₃ k ∧
    sum3 k (fun a b c => if b < c ∧ c < a then 1 else 0) = s₃ k ∧
    sum3 k (fun a b c => if c < b ∧ b < a then 1 else 0) = s₃ k :=
  ⟨(sum3_swap₂ _ _).symm, (sum3_swap₁ _ _).symm, ((sum3_swap₁ _ _).trans (sum3_swap₂ _ _)).symm,
    ((sum3_swap₂ _ _).trans (sum3_swap₁ _ _)).symm,
    ((sum3_swap₂ _ _).trans ((sum3_swap₁ _ _).trans (sum3_swap₂ _ _))).symm⟩

theorem sum3_one (k : Fin d → R) : sum3 k (fun _ _ _ => 1) =
    s₀ k + 3 * (s₁ k + s₂ k) + 6 * s₃ k := by
  have h : sum3 k (fun _ _ _ => 1) =
      1 * sum3 k (fun a b c => if a = b ∧ b = c then 1 else 0)
        + 1 * sum3 k (fun a b c => if a = b ∧ b < c then 1 else 0)
        + 1 * sum3 k (fun a b c => if a = c ∧ c < b then 1 else 0)
        + 1 * sum3 k (fun a b c => if b = c ∧ c < a then 1 else 0)
        + 1 * sum3 k (fun a b c => if a < b ∧ b = c then 1 else 0)
        + 1 * sum3 k (fun a b c => if b < a ∧ a = c then 1 else 0)
        + 1 * sum3 k (fun a b c => if c < a ∧ a = b then 1 else 0)
        + 1 * sum3 k (fun a b c => if a < b ∧ b < c then 1 else 0)
        + 1 * sum3 k (fun a b c => if a < c ∧ c < b then 1 else 0)
        + 1 * sum3 k (fun a b c => if b < a ∧ a < c then 1 else 0)
        + 1 * sum3 k (fun a b c => if c < a ∧ a < b then 1 else 0)
        + 1 * sum3 k (fun a b c => if b < c ∧ c < a then 1 else 0)
        + 1 * sum3 k (fun a b c => if c < b ∧ b < a then 1 else 0) := by
    simp only [← sum3_mul, ← sum3_add]
    refine sum3_congr _ fun a b c => ?_
    simp only [Fin.lt_def, Fin.ext_iff]
    rcases lt_trichotomy (a : ℕ) b with h1 | h1 | h1 <;> rcases lt_trichotomy (b : ℕ) c with h2 | h2 | h2 <;>
      rcases lt_trichotomy (a : ℕ) c with h3 | h3 | h3 <;>
      first | (exfalso; omega) | (simp (disch := omega) only [if_pos, if_neg]; ring)
  rw [h, (s₁_perm k).1, (s₁_perm k).2, (s₂_perm k).1, (s₂_perm k).2, (s₃_perm k).1, (s₃_perm k).2.1,
    (s₃_perm k).2.2.1, (s₃_perm k).2.2.2.1, (s₃_perm k).2.2.2.2]
  simp only [s_def k]
  ring

variable (q qi : R)

theorem sum3_D₁ (k : Fin d → R) : sum3 k (fun a b _ => jimboDiag q qi a b) =
    q * s₀ k + (q + (q - qi)) * (s₁ k + s₂ k) + 3 * (q - qi) * s₃ k := by
  have h : sum3 k (fun a b _ => jimboDiag q qi a b) =
      q * sum3 k (fun a b c => if a = b ∧ b = c then 1 else 0)
        + q * sum3 k (fun a b c => if a = b ∧ b < c then 1 else 0)
        + q * sum3 k (fun a b c => if c < a ∧ a = b then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < b ∧ b = c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a = c ∧ c < b then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < b ∧ b < c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < c ∧ c < b then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if c < a ∧ a < b then 1 else 0) := by
    simp only [← sum3_mul, ← sum3_add]
    refine sum3_congr _ fun a b c => ?_
    simp only [jimboDiag, Fin.lt_def, Fin.ext_iff]
    rcases lt_trichotomy (a : ℕ) b with h1 | h1 | h1 <;> rcases lt_trichotomy (b : ℕ) c with h2 | h2 | h2 <;>
      rcases lt_trichotomy (a : ℕ) c with h3 | h3 | h3 <;>
      first | (exfalso; omega) | (simp (disch := omega) only [if_pos, if_neg]; ring)
  rw [h, (s₂_perm k).2, (s₁_perm k).1, (s₃_perm k).1, (s₃_perm k).2.2.1]
  simp only [s_def k]
  ring

theorem sum3_D₂ (k : Fin d → R) : sum3 k (fun _ b c => jimboDiag q qi b c) =
    q * s₀ k + (q + (q - qi)) * (s₁ k + s₂ k) + 3 * (q - qi) * s₃ k := by
  have h : sum3 k (fun _ b c => jimboDiag q qi b c) =
      q * sum3 k (fun a b c => if a = b ∧ b = c then 1 else 0)
        + q * sum3 k (fun a b c => if a < b ∧ b = c then 1 else 0)
        + q * sum3 k (fun a b c => if b = c ∧ c < a then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a = b ∧ b < c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if b < a ∧ a = c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < b ∧ b < c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if b < a ∧ a < c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if b < c ∧ c < a then 1 else 0) := by
    simp only [← sum3_mul, ← sum3_add]
    refine sum3_congr _ fun a b c => ?_
    simp only [jimboDiag, Fin.lt_def, Fin.ext_iff]
    rcases lt_trichotomy (a : ℕ) b with h1 | h1 | h1 <;> rcases lt_trichotomy (b : ℕ) c with h2 | h2 | h2 <;>
      rcases lt_trichotomy (a : ℕ) c with h3 | h3 | h3 <;>
      first | (exfalso; omega) | (simp (disch := omega) only [if_pos, if_neg]; ring)
  rw [h, (s₁_perm k).2, (s₂_perm k).1, (s₃_perm k).2.1, (s₃_perm k).2.2.2.1]
  simp only [s_def k]
  ring

theorem sum3_D₃ (k : Fin d → R) : sum3 k (fun a b c => if a = b then 0 else jimboDiag q qi a c) =
    q * (s₁ k + s₂ k) + (q - qi) * (s₂ k + 3 * s₃ k) := by
  have h : sum3 k (fun a b c => if a = b then 0 else jimboDiag q qi a c) =
      q * sum3 k (fun a b c => if a = c ∧ c < b then 1 else 0)
        + q * sum3 k (fun a b c => if b < a ∧ a = c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < b ∧ b = c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < b ∧ b < c then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if a < c ∧ c < b then 1 else 0)
        + (q - qi) * sum3 k (fun a b c => if b < a ∧ a < c then 1 else 0) := by
    simp only [← sum3_mul, ← sum3_add]
    refine sum3_congr _ fun a b c => ?_
    simp only [jimboDiag, Fin.lt_def, Fin.ext_iff]
    rcases lt_trichotomy (a : ℕ) b with h1 | h1 | h1 <;> rcases lt_trichotomy (b : ℕ) c with h2 | h2 | h2 <;>
      rcases lt_trichotomy (a : ℕ) c with h3 | h3 | h3 <;>
      first | (exfalso; omega) | (simp (disch := omega) only [if_pos, if_neg]; ring)
  rw [h, (s₁_perm k).1, (s₂_perm k).1, (s₃_perm k).1, (s₃_perm k).2.1]
  simp only [s_def k]
  ring

theorem sum3_DD (k : Fin d → R) : sum3 k (fun a b c => jimboDiag q qi a b * jimboDiag q qi b c) =
    q ^ 2 * s₀ k + q * (q - qi) * (s₁ k + s₂ k) + (q - qi) ^ 2 * s₃ k := by
  rw [s₀, s₁, s₂, s₃, ← sum3_add, ← sum3_mul, ← sum3_mul, ← sum3_mul, ← sum3_add, ← sum3_add]
  refine sum3_congr _ fun a b c => ?_
  simp only [jimboDiag, Fin.lt_def, Fin.ext_iff]
  split_ifs <;> first | (exfalso; omega) | ring

theorem sum3_DDD (k : Fin d → R) : sum3 k (fun a b c => jimboDiag q qi a b ^ 2 * jimboDiag q qi b c) =
    q ^ 3 * s₀ k + q ^ 2 * (q - qi) * s₁ k + (q - qi) ^ 2 * q * s₂ k + (q - qi) ^ 3 * s₃ k := by
  rw [s₀, s₁, s₂, s₃, ← sum3_mul, ← sum3_mul, ← sum3_mul, ← sum3_mul, ← sum3_add, ← sum3_add, ← sum3_add]
  refine sum3_congr _ fun a b c => ?_
  simp only [jimboDiag, Fin.lt_def, Fin.ext_iff]
  split_ifs <;> first | (exfalso; omega) | ring

end Schur

section Trace

variable {q qi : R}

/-- The trace weighted by `k ⊗ ⋯ ⊗ k`. -/
def wtrace {n : ℕ} (k : Fin d → R) : Module.End R (V R n d) →ₗ[R] R where
  toFun A := ∑ c : ColorConfig n d, (∏ m, k (c m)) * A (δ c) c
  map_add' A B := by simp only [LinearMap.add_apply, Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' r A := by
    simp only [LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun c _ => by ring

/-- It is the trace of `A` followed by the diagonal map `δ_c ↦ (∏ k_{cᵢ}) δ_c`. -/
theorem wtrace_eq_trace {n : ℕ} (k : Fin d → R) (A : Module.End R (V R n d)) :
    wtrace k A = LinearMap.trace R (V R n d) (LinearMap.pi (fun c => (∏ m, k (c m)) • LinearMap.proj c) * A) := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R (ColorConfig n d))]
  change _ = ∑ i, LinearMap.toMatrix _ _ _ i i
  refine sum_congr rfl fun c _ => ?_
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]
  rfl

/-- Three colours in a row. -/
def tri3 (a b c : Fin d) : ColorConfig 2 d := ![a, b, c]

theorem wtrace_eq (k : Fin d → R) (A : Module.End R (V R 2 d)) :
    wtrace k A = sum3 k fun a b c => A (δ (tri3 a b c)) (tri3 a b c) := by
  let e : (Fin d × Fin d × Fin d) ≃ ColorConfig 2 d :=
    { toFun := fun p => tri3 p.1 p.2.1 p.2.2
      invFun := fun c => (c 0, c 1, c 2)
      left_inv := fun p => rfl
      right_inv := fun c => funext fun i => by fin_cases i <;> rfl }
  change ∑ c, _ = _
  rw [← e.sum_comp, Fintype.sum_prod_type, sum3]
  refine sum_congr rfl fun a _ => ?_
  rw [Fintype.sum_prod_type]
  refine sum_congr rfl fun b _ => sum_congr rfl fun c _ => ?_
  rw [Fin.prod_univ_three]
  rfl

theorem swap_zero (a b c : Fin d) : swapAt 0 (tri3 a b c) = tri3 b a c := by
  funext i; rw [swapAt_apply']; fin_cases i <;> rfl

theorem swap_one (a b c : Fin d) : swapAt 1 (tri3 a b c) = tri3 a c b := by
  funext i; rw [swapAt_apply']; fin_cases i <;> rfl

theorem s0 (a b c : Fin d) : jEnd R q qi d (0 : Fin 2) (δ (tri3 a b c)) =
    jimboDiag q qi a b • δ (tri3 a b c) + if a = b then 0 else δ (tri3 b a c) := by
  rw [jEnd_single, swap_zero]; rfl

theorem s1 (a b c : Fin d) : jEnd R q qi d (1 : Fin 2) (δ (tri3 a b c)) =
    jimboDiag q qi b c • δ (tri3 a b c) + if b = c then 0 else δ (tri3 a c b) := by
  rw [jEnd_single, swap_one]; rfl

theorem tri3_eq (a b c x y z : Fin d) : tri3 a b c = tri3 x y z ↔ a = x ∧ b = y ∧ c = z :=
  ⟨fun h => ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩, fun h => by rw [h.1, h.2.1, h.2.2]⟩

theorem D_eq (a b : Fin d) : jimboDiag q qi a b = if a = b then q else if a < b then q - qi else 0 := rfl

theorem diag_one (a b c : Fin d) : (1 : Module.End R (V R 2 d)) (δ (tri3 a b c)) (tri3 a b c) = 1 := by simp

theorem diag_s0 (a b c : Fin d) :
    jEnd R q qi d (0 : Fin 2) (δ (tri3 a b c)) (tri3 a b c) = jimboDiag q qi a b := by
  rw [s0]
  by_cases h : a = b
  · simp [h]
  · simp [h, tri3_eq]

theorem diag_s1 (a b c : Fin d) :
    jEnd R q qi d (1 : Fin 2) (δ (tri3 a b c)) (tri3 a b c) = jimboDiag q qi b c := by
  rw [s1]
  by_cases h : b = c
  · simp [h]
  · simp [h, tri3_eq]

theorem diag_s01 (a b c : Fin d) :
    (jEnd R q qi d (0 : Fin 2) * jEnd R q qi d 1 : Module.End R (V R 2 d)) (δ (tri3 a b c)) (tri3 a b c) =
      jimboDiag q qi a b * jimboDiag q qi b c := by
  rw [Module.End.mul_apply, s1, map_add, map_smul, s0]
  by_cases h : b = c <;> by_cases h1 : a = b <;> by_cases h2 : a = c <;>
    simp_all [tri3_eq, s0, mul_comm]

theorem diag_s10 (a b c : Fin d) :
    (jEnd R q qi d (1 : Fin 2) * jEnd R q qi d 0 : Module.End R (V R 2 d)) (δ (tri3 a b c)) (tri3 a b c) =
      jimboDiag q qi a b * jimboDiag q qi b c := by
  rw [Module.End.mul_apply, s0, map_add, map_smul, s1]
  by_cases h : b = c <;> by_cases h1 : a = b <;> by_cases h2 : a = c <;>
    simp_all [tri3_eq, s1, mul_comm]

theorem diag_s010 (a b c : Fin d) :
    (jEnd R q qi d (0 : Fin 2) * jEnd R q qi d 1 * jEnd R q qi d 0 : Module.End R (V R 2 d)) (δ (tri3 a b c)) (tri3 a b c) =
      jimboDiag q qi a b ^ 2 * jimboDiag q qi b c + if a = b then 0 else jimboDiag q qi a c := by
  rw [Module.End.mul_apply, Module.End.mul_apply, s0]
  by_cases h1 : a = b
  · subst h1
    rw [if_pos rfl, if_pos rfl, add_zero, map_smul, s1, map_smul, map_add, map_smul, s0]
    by_cases h : a = c
    · subst h; simp; ring
    · simp [h, s0, tri3_eq, Ne.symm h]; ring
  · rw [if_neg h1, if_neg h1, map_add, map_smul, s1, s1, map_add, map_smul, map_add, map_smul,
      map_add, map_smul, s0, s0]
    by_cases h : b = c <;> by_cases h2 : a = c <;>
      simp_all [s0, tri3_eq, eq_comm] <;> ring

/-- The six words. -/
theorem wtrace_word (hqi : q * qi = 1) (k : Fin d → R) (i : Fin 6) :
    wtrace k (jHom R hqi 2 d (word q qi i)) = ![s₀ k + 3 * (s₁ k + s₂ k) + 6 * s₃ k,
      q * s₀ k + (q + (q - qi)) * (s₁ k + s₂ k) + 3 * (q - qi) * s₃ k,
      q * s₀ k + (q + (q - qi)) * (s₁ k + s₂ k) + 3 * (q - qi) * s₃ k,
      q ^ 2 * s₀ k + q * (q - qi) * (s₁ k + s₂ k) + (q - qi) ^ 2 * s₃ k,
      q ^ 2 * s₀ k + q * (q - qi) * (s₁ k + s₂ k) + (q - qi) ^ 2 * s₃ k,
      q ^ 3 * s₀ k + q ^ 2 * (q - qi) * s₁ k + (q - qi) ^ 2 * q * s₂ k + (q - qi) ^ 3 * s₃ k +
        (q * (s₁ k + s₂ k) + (q - qi) * (s₂ k + 3 * s₃ k))] i := by
  fin_cases i
  · change wtrace k (jHom R hqi 2 d 1) = _
    rw [map_one, wtrace_eq, sum3_congr k diag_one]; exact sum3_one k
  · change wtrace k (jHom R hqi 2 d (Hecke.σ R q qi 2 0)) = _
    rw [jHom_σ, wtrace_eq, sum3_congr k diag_s0]; exact sum3_D₁ q qi k
  · change wtrace k (jHom R hqi 2 d (Hecke.σ R q qi 2 1)) = _
    rw [jHom_σ, wtrace_eq, sum3_congr k diag_s1]; exact sum3_D₂ q qi k
  · change wtrace k (jHom R hqi 2 d (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1)) = _
    rw [map_mul, jHom_σ, jHom_σ, wtrace_eq, sum3_congr k diag_s01]; exact sum3_DD q qi k
  · change wtrace k (jHom R hqi 2 d (Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0)) = _
    rw [map_mul, jHom_σ, jHom_σ, wtrace_eq, sum3_congr k diag_s10]; exact sum3_DD q qi k
  · change wtrace k (jHom R hqi 2 d (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 * Hecke.σ R q qi 2 0)) = _
    rw [map_mul (jHom R hqi 2 d), map_mul (jHom R hqi 2 d), jHom_σ, jHom_σ, wtrace_eq,
      sum3_congr k diag_s010, sum3_add, sum3_DDD, sum3_D₃]
    rfl

/-- The trace of an endomorphism of `R²`. -/
def tr2 : Module.End R (R × R) →ₗ[R] R where
  toFun f := (f (1, 0)).1 + (f (0, 1)).2
  map_add' f g := by simp only [LinearMap.add_apply, Prod.fst_add, Prod.snd_add]; ring
  map_smul' r f := by simp only [LinearMap.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring

theorem tr2_eq_trace (f : Module.End R (R × R)) : tr2 f = LinearMap.trace R (R × R) f := by
  rw [LinearMap.trace_eq_matrix_trace R (Module.Basis.finTwoProd R) f]
  change _ = ∑ i, LinearMap.toMatrix _ _ f i i
  simp [Fin.sum_univ_two, LinearMap.toMatrix_apply, tr2]

/-- The characters of the three irreducible representations on the six words. -/
theorem rho_word (hqi : q * qi = 1) (i : Fin 6) : (rho q qi hqi (word q qi i)).1 = ![1, q, q, q ^ 2, q ^ 2, q ^ 3] i ∧
    tr2 (rho q qi hqi (word q qi i)).2.1 = ![2, q - qi, q - qi, -1, -1, 0] i ∧
    (rho q qi hqi (word q qi i)).2.2 = ![1, -qi, -qi, qi ^ 2, qi ^ 2, -qi ^ 3] i := by
  fin_cases i <;> refine ⟨?_, ?_, ?_⟩ <;> simp [word, gen, tr2] <;>
    first | done | ring1 | linear_combination -2 * hqi | linear_combination (qi - q) * hqi

/-- **Weighted traces on three strands are character sums**, for every number `d` of colours and all weights `k`. -/
theorem wtrace_eq_characters (hqi : q * qi = 1) (k : Fin d → R) (x : Hecke R q qi 2) :
    wtrace k (jHom R hqi 2 d x) = schur3 k * (rho q qi hqi x).1 + schur21 k * tr2 (rho q qi hqi x).2.1 +
      schur111 k * (rho q qi hqi x).2.2 := by
  obtain ⟨c, rfl⟩ := linearCombination_word_surjective (q := q) (qi := qi) x
  have h : ∀ i, wtrace k (jHom R hqi 2 d (word q qi i)) = schur3 k * (rho q qi hqi (word q qi i)).1 +
      schur21 k * tr2 (rho q qi hqi (word q qi i)).2.1 + schur111 k * (rho q qi hqi (word q qi i)).2.2 := fun i => by
    rw [wtrace_word, (rho_word hqi i).1, (rho_word hqi i).2.1, (rho_word hqi i).2.2, schur3_eq, schur21_eq, schur111_eq]
    fin_cases i <;> simp
    · ring
    · ring
    · ring
    · linear_combination -(s₁ k + s₂ k + 2 * s₃ k) * hqi
    · linear_combination -(s₁ k + s₂ k + 2 * s₃ k) * hqi
    · linear_combination (-q * s₁ k + (qi - 2 * q) * s₂ k + 3 * (qi - q) * s₃ k) * hqi
  rw [Fintype.linearCombination_apply]
  simp only [map_sum, map_smul, h, Prod.fst_sum, Prod.snd_sum, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_sum,
    ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by ring

/-- The characters of `x = Σ cᵢ wordᵢ` in its six coefficients. -/
theorem characters_word (hqi : q * qi = 1) (c : Fin 6 → R) :
    (rho q qi hqi (∑ i, c i • word q qi i)).1 = c 0 + (c 1 + c 2) * q + (c 3 + c 4) * q ^ 2 + c 5 * q ^ 3 ∧
    tr2 (rho q qi hqi (∑ i, c i • word q qi i)).2.1 = 2 * c 0 + (q - qi) * (c 1 + c 2) - (c 3 + c 4) ∧
    (rho q qi hqi (∑ i, c i • word q qi i)).2.2 =
      c 0 - (c 1 + c 2) * qi + (c 3 + c 4) * qi ^ 2 - c 5 * qi ^ 3 := by
  have h1 := fun i => (rho_word hqi i).1
  have h2 := fun i => (rho_word hqi i).2.1
  have h3 := fun i => (rho_word hqi i).2.2
  simp only [map_sum, map_smul, Prod.fst_sum, Prod.snd_sum, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, h1, h2, h3]
  refine ⟨?_, ?_, ?_⟩ <;> simp [Fin.sum_univ_six] <;> ring

/-- Two colours, `k = (q⁻¹, q)`: the weights are `[4]`, `[2]` and `0`. -/
theorem wtrace_two (hqi : q * qi = 1) (x : Hecke R q qi 2) :
    wtrace ![qi, q] (jHom R hqi 2 2 x) = (q + qi) * ((q + qi) ^ 2 - 2) * (rho q qi hqi x).1 +
      (q + qi) * tr2 (rho q qi hqi x).2.1 := by
  have h3 : schur3 ![qi, q] = (q + qi) * ((q + qi) ^ 2 - 2) := by
    simp [schur3, Fin.sum_univ_two]
    linear_combination -2 * (q + qi) * hqi
  have h21 : schur21 ![qi, q] = q + qi := by
    simp [schur21, Fin.sum_univ_two]
    linear_combination (q + qi) * hqi
  have h111 : schur111 ![qi, q] = 0 := by simp [schur111, Fin.sum_univ_two]
  rw [wtrace_eq_characters, h3, h21, h111, zero_mul, add_zero]

/-- Three colours, `k = (q⁻², 1, q²)`: the weights are the quantum dimensions of the decuplet, the octet and the singlet. -/
theorem wtrace_three (hqi : q * qi = 1) (x : Hecke R q qi 2) :
    wtrace ![qi ^ 2, 1, q ^ 2] (jHom R hqi 2 3 x) =
      ((q - qi) ^ 2 + 2) * ((q - qi) ^ 4 + 5 * (q - qi) ^ 2 + 5) * (rho q qi hqi x).1 +
      (q + qi) ^ 2 * ((q - qi) ^ 2 + 2) * tr2 (rho q qi hqi x).2.1 + (rho q qi hqi x).2.2 := by
  have h3 : schur3 ![qi ^ 2, 1, q ^ 2] = ((q - qi) ^ 2 + 2) * ((q - qi) ^ 4 + 5 * (q - qi) ^ 2 + 5) := by
    simp [schur3, Fin.sum_univ_three]
    linear_combination (6 * qi ^ 4 - 14 * qi ^ 3 * q + 20 * qi ^ 2 * q ^ 2 + 14 * qi ^ 2 - 14 * qi * q ^ 3 -
      21 * qi * q + 6 * q ^ 4 + 14 * q ^ 2 + 9) * hqi
  have h21 : schur21 ![qi ^ 2, 1, q ^ 2] = (q + qi) ^ 2 * ((q - qi) ^ 2 + 2) := by
    simp [schur21, Fin.sum_univ_three]
    linear_combination (qi ^ 3 * q + qi ^ 2 + qi * q ^ 3 + 4 * qi * q + q ^ 2) * hqi
  have h111 : schur111 ![qi ^ 2, 1, q ^ 2] = 1 := by
    simp [schur111, Fin.sum_univ_three]
    rw [← mul_pow, mul_comm qi q, hqi, one_pow]
  rw [wtrace_eq_characters, h3, h21, h111, one_mul]

end Trace

end HeckeTemperleyLieb.ThreeStrandCharacters
