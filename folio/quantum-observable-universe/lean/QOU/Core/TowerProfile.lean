import QOU.Core.CutAtlas
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.TowerProfile — one framing for every transcendental family

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:10–21:14Z):
"Liouville type growth? or the P≠NP transcendental type growth? ... can we put all of
these families into one consistent framing? ... so we can characterize expected rate
growth and boundary: next term the rate is just as fast."

**Framing.** Every transcendental quantity is a q-tower in adelic form
(`AdelicStep`) with a *profile*:

1. the **denominators** `Dₙ` of its rational stages (`TowerProfile`: `sₙ = pₙ/Dₙ`);
2. its **rate** `rₙ` (the one archimedean input, `AdelicStep.rate`);
3. for a function, its **coefficient scale** and **atlas** (patches, excluded set,
   jumps: `QOU.Core.Atlas.CutAtlas`);
4. its **gap set** (which stages move) and the **cost** of a stage.

The families of `Bridges/` are regions of the profile:

* **Exponential periods** (`Bridges/Exponential/`): `Dₙ` of factorial size, rate
  `|x|ⁿ/n!` (`FactorialScale`).
* **Periods** (`Bridges/Periods/`): `Dₙ` of geometric size (`lcm(1..n)^w`), geometric
  rate (`GeometricScale`).
* **Gamma** (`Bridges/Gamma/`): the T1 interpolation of the factorial; rate `~1/n`,
  meromorphic atlas with discrete excluded set `−ℕ`.
* **Liouville** (`Bridges/Liouville/`): the rate beats every power of the denominator
  (`LiouvilleScale`). Here transcendence is a **theorem on cuts**
  (`not_root_of_liouvilleScale`): no governing conjecture is needed. The only open
  input can be the gap set: a gap set defined by a question (P vs NP) gives a
  *rational or Liouville* dichotomy, since a finite gap set leaves the stages
  eventually constant (rational) and an infinite one gives infinitely many distinct
  stages at Liouville speed.

**Liouville on cuts** (`not_root_of_liouvilleScale`, human statement): *if the
stages `pₙ/Dₙ` of a located cut take infinitely many values and the tail rate
satisfies `C · rₙ · Dₙᵈ < 1` eventually for every `d` and `C`, then no nonzero
integer polynomial vanishes on the cut* (`Agree (P(sₙ)) 0` fails). The proof is
Liouville's: `Dₙᵈ P(pₙ/Dₙ)` is an integer, so `P(sₙ) ≠ 0` forces
`|P(sₙ)| ≥ Dₙ⁻ᵈ`, while `|P(sₙ)| ≤ L rₙ` by the Lipschitz bound of `P` on a box
(`exists_lipschitz`). All over `ℚ`; no `ℝ`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.Profile

open QOU.Core.ArchimedeanStep QOU.Core.Atlas Polynomial Finset

/-! ## Polynomials over `ℚ` are Lipschitz on boxes -/

theorem pow_sub_pow_le (M : ℚ) (hM : 0 ≤ M) :
    ∀ k : ℕ, ∃ L : ℚ, 0 ≤ L ∧ ∀ a b : ℚ, |a| ≤ M → |b| ≤ M →
      |a ^ k - b ^ k| ≤ L * |a - b| := by
  intro k
  induction k with
  | zero => exact ⟨0, le_rfl, fun a b _ _ => by simp⟩
  | succ k ih =>
    obtain ⟨L, hL0, hL⟩ := ih
    refine ⟨M * L + M ^ k, by positivity, fun a b ha hb => ?_⟩
    have e : a ^ (k + 1) - b ^ (k + 1) = a * (a ^ k - b ^ k) + b ^ k * (a - b) := by ring
    rw [e]
    calc |a * (a ^ k - b ^ k) + b ^ k * (a - b)|
        ≤ |a| * |a ^ k - b ^ k| + |b| ^ k * |a - b| := by
          refine (abs_add_le _ _).trans (le_of_eq ?_)
          rw [abs_mul, abs_mul, abs_pow]
      _ ≤ M * (L * |a - b|) + M ^ k * |a - b| := by
          gcongr
          · exact hL a b ha hb
      _ = (M * L + M ^ k) * |a - b| := by ring

/-- **Lipschitz on a box.** Every `P : ℚ[X]` satisfies
`|P(a) − P(b)| ≤ L |a − b|` on `|a|, |b| ≤ M`. -/
theorem exists_lipschitz (P : ℚ[X]) (M : ℚ) (hM : 0 ≤ M) :
    ∃ L : ℚ, 0 ≤ L ∧ ∀ a b : ℚ, |a| ≤ M → |b| ≤ M →
      |P.eval a - P.eval b| ≤ L * |a - b| := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨L₁, h₁0, h₁⟩ := hp
    obtain ⟨L₂, h₂0, h₂⟩ := hq
    refine ⟨L₁ + L₂, by positivity, fun a b ha hb => ?_⟩
    rw [eval_add, eval_add]
    calc |p.eval a + q.eval a - (p.eval b + q.eval b)|
        = |(p.eval a - p.eval b) + (q.eval a - q.eval b)| := by ring_nf
      _ ≤ |p.eval a - p.eval b| + |q.eval a - q.eval b| := abs_add_le _ _
      _ ≤ L₁ * |a - b| + L₂ * |a - b| := add_le_add (h₁ a b ha hb) (h₂ a b ha hb)
      _ = (L₁ + L₂) * |a - b| := by ring
  | monomial k c =>
    obtain ⟨L, hL0, hL⟩ := pow_sub_pow_le M hM k
    refine ⟨|c| * L, by positivity, fun a b ha hb => ?_⟩
    rw [eval_monomial, eval_monomial, ← mul_sub, abs_mul, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hL a b ha hb) (abs_nonneg c)

/-! ## Integer polynomials at a rational point -/

/-- `qᵈ · P(p/q)` is an integer, `d = natDegree P`. -/
theorem den_pow_mul_eval_int (P : ℤ[X]) (p : ℤ) (q : ℕ) (hq : 0 < q) :
    ∃ z : ℤ, (q : ℚ) ^ P.natDegree * (P.map (Int.castRingHom ℚ)).eval ((p : ℚ) / q) = z := by
  have hq' : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  refine ⟨∑ i ∈ range (P.natDegree + 1), P.coeff i * p ^ i * (q : ℤ) ^ (P.natDegree - i), ?_⟩
  rw [eval_eq_sum_range' (n := P.natDegree + 1)]
  · rw [Finset.mul_sum]
    push_cast
    refine Finset.sum_congr rfl fun i hi => ?_
    have hi' : i ≤ P.natDegree := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    rw [coeff_map, eq_intCast, div_pow]
    have : (q : ℚ) ^ P.natDegree = (q : ℚ) ^ (P.natDegree - i) * (q : ℚ) ^ i := by
      rw [← pow_add, Nat.sub_add_cancel hi']
    rw [this, div_eq_mul_inv]
    have hqi : (q : ℚ) ^ i * ((q : ℚ) ^ i)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hq')
    linear_combination ((P.coeff i : ℚ) * (p : ℚ) ^ i * (q : ℚ) ^ (P.natDegree - i)) * hqi
  · exact (natDegree_map_le).trans_lt (Nat.lt_succ_self _)

/-- **Liouville's lower bound.** If `P(p/q) ≠ 0` then `|P(p/q)| ≥ 1/qᵈ`. -/
theorem one_div_le_abs_eval (P : ℤ[X]) (p : ℤ) (q : ℕ) (hq : 0 < q)
    (hne : (P.map (Int.castRingHom ℚ)).eval ((p : ℚ) / q) ≠ 0) :
    1 / (q : ℚ) ^ P.natDegree ≤ |(P.map (Int.castRingHom ℚ)).eval ((p : ℚ) / q)| := by
  obtain ⟨z, hz⟩ := den_pow_mul_eval_int P p q hq
  have hqd : (0 : ℚ) < (q : ℚ) ^ P.natDegree := by positivity
  have hz0 : z ≠ 0 := by
    rintro rfl
    simp only [Int.cast_zero, mul_eq_zero] at hz
    rcases hz with h | h
    · exact hqd.ne' h
    · exact hne h
  have hz1 : (1 : ℚ) ≤ |(z : ℚ)| := by
    have : (1 : ℤ) ≤ |z| := Int.one_le_abs hz0
    exact_mod_cast this
  have h := congrArg abs hz
  rw [abs_mul, abs_of_pos hqd] at h
  rw [div_le_iff₀ hqd, mul_comm, h]
  exact hz1

/-! ## Tower profiles -/

variable {R : Type*} [CommRing R]

/-- **The profile of a tower**: its realised stages written `pₙ/Dₙ`. -/
structure TowerProfile (S : AdelicStep R ℚ) where
  /-- Numerators. -/
  num : ℕ → ℤ
  /-- Denominators `Dₙ`. -/
  den : ℕ → ℕ
  den_pos : ∀ n, 0 < den n
  stage_eq : ∀ n, S.realStage n = (num n : ℚ) / den n

/-- Factorial-size denominators (exponential periods). -/
def FactorialScale {S : AdelicStep R ℚ} (T : TowerProfile S) : Prop :=
  ∃ K : ℕ, ∀ n, T.den n ≤ K ^ n * n.factorial

/-- Geometric-size denominators (periods). -/
def GeometricScale {S : AdelicStep R ℚ} (T : TowerProfile S) : Prop :=
  ∃ K : ℕ, ∀ n, T.den n ≤ K ^ n

/-- **Liouville scale**: the rate beats every power of the denominator,
eventually `C · rₙ · Dₙᵈ < 1` for every `d` and `C`. -/
def LiouvilleScale {S : AdelicStep R ℚ} (T : TowerProfile S) : Prop :=
  ∀ (d : ℕ) (C : ℚ), ∃ N, ∀ n, N ≤ n → C * S.rate n * (T.den n : ℚ) ^ d < 1

/-- The stages of an adelic step are bounded. -/
theorem stage_bounded (S : AdelicStep R ℚ) : ∀ n, |S.realStage n| ≤ |S.realStage 0| + S.rate 0 := by
  intro n
  have h := S.tail 0 n (Nat.zero_le n)
  calc |S.realStage n| = |(S.realStage n - S.realStage 0) + S.realStage 0| := by ring_nf
    _ ≤ |S.realStage n - S.realStage 0| + |S.realStage 0| := abs_add_le _ _
    _ ≤ S.rate 0 + |S.realStage 0| := add_le_add_right h _
    _ = _ := add_comm _ _

/-- If `P` vanishes on the cut, then `|P(sₙ)| ≤ L rₙ`. -/
theorem abs_eval_le_of_agree (S : AdelicStep R ℚ) (P : ℚ[X]) {L : ℚ}
    (hL : ∀ a b : ℚ, |a| ≤ |S.realStage 0| + S.rate 0 → |b| ≤ |S.realStage 0| + S.rate 0 →
      |P.eval a - P.eval b| ≤ L * |a - b|) (hL0 : 0 ≤ L)
    (hP : Agree (fun n => P.eval (S.realStage n)) (fun _ => 0)) (n : ℕ) :
    |P.eval (S.realStage n)| ≤ L * S.rate n := by
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨N, hN⟩ := hP ε hε
  set m := max n N
  have h1 : |P.eval (S.realStage m)| ≤ ε := by simpa using hN m (le_max_right _ _)
  have h2 := hL (S.realStage n) (S.realStage m) (stage_bounded S n) (stage_bounded S m)
  have h3 := S.tail n m (le_max_left _ _)
  rw [abs_sub_comm] at h3
  calc |P.eval (S.realStage n)|
      = |(P.eval (S.realStage n) - P.eval (S.realStage m)) + P.eval (S.realStage m)| := by
        ring_nf
    _ ≤ |P.eval (S.realStage n) - P.eval (S.realStage m)| + |P.eval (S.realStage m)| :=
        abs_add_le _ _
    _ ≤ L * |S.realStage n - S.realStage m| + ε := add_le_add h2 h1
    _ ≤ L * S.rate n + ε := by gcongr; exact h3

/-- **Liouville on cuts.** A located cut whose stages take infinitely many
values (`Function.Injective S.realStage`) at Liouville speed is not a root of
any nonzero integer polynomial. -/
theorem not_root_of_liouvilleScale (S : AdelicStep R ℚ) (T : TowerProfile S)
    (hL : LiouvilleScale T) (hinj : Function.Injective S.realStage)
    (P : ℤ[X]) (hP0 : P ≠ 0) :
    ¬ Agree (fun n => (P.map (Int.castRingHom ℚ)).eval (S.realStage n)) (fun _ => 0) := by
  intro hP
  set Q := P.map (Int.castRingHom ℚ)
  have hQ0 : Q ≠ 0 := (Polynomial.map_ne_zero_iff (RingHom.injective_int _)).mpr hP0
  set M := |S.realStage 0| + S.rate 0
  have hM : 0 ≤ M := (abs_nonneg _).trans (stage_bounded S 0)
  obtain ⟨L, hL0, hLip⟩ := exists_lipschitz Q M hM
  obtain ⟨N, hN⟩ := hL P.natDegree L
  have hzero : ∀ n, N ≤ n → Q.eval (S.realStage n) = 0 := by
    intro n hn
    by_contra hne
    have hlow := one_div_le_abs_eval P (T.num n) (T.den n) (T.den_pos n)
      (by rw [← T.stage_eq n]; exact hne)
    rw [← T.stage_eq n] at hlow
    have hup := abs_eval_le_of_agree S Q hLip hL0 hP n
    have hD : (0 : ℚ) < (T.den n : ℚ) ^ P.natDegree := by
      have := T.den_pos n; positivity
    have h1 : 1 ≤ L * S.rate n * (T.den n : ℚ) ^ P.natDegree := by
      rw [div_le_iff₀ hD] at hlow
      nlinarith
    exact absurd (hN n hn) (not_lt.mpr h1)
  have hmem : ∀ k : ℕ, S.realStage (N + k) ∈ (Q.roots.toFinset : Set ℚ) := by
    intro k
    rw [Finset.mem_coe, Multiset.mem_toFinset, mem_roots hQ0, IsRoot.def]
    exact hzero (N + k) (Nat.le_add_right N k)
  have hinj' : Function.Injective fun k : ℕ => S.realStage (N + k) :=
    fun a b h => by simpa using hinj h
  exact Set.infinite_of_injective_forall_mem hinj' hmem (Q.roots.toFinset.finite_toSet)

end QOU.Core.Profile
