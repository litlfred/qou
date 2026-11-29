import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.PSeries

/-!
# Multiple zeta values and the stuffle product

For a word `s = (s₁, …, s_k)` of positive integers, the **multiple zeta value** is

  `ζ(s₁, …, s_k) = ∑_{n₁ > n₂ > ⋯ > n_k ≥ 1} n₁^{-s₁} ⋯ n_k^{-s_k}`,

which converges when the word is *admissible*: every `sᵢ ≥ 1` and `s₁ ≥ 2`.

## Main definitions

* `zetaTrunc s N`: the truncated sum over `N ≥ n₁ > ⋯ > n_k ≥ 1`, defined by the recursion
  `ζ_N(s₁, s') = ∑_{n < N} (n + 1)^{-s₁} ζ_n(s')`, `ζ_N(∅) = 1`.
* `Admissible s`: every letter is at least `1` and the first letter is at least `2`.
* `mzv s`: the supremum of the truncations, which is the limit for admissible `s`.
* `stuffle u v`: the quasi-shuffle (harmonic, stuffle) product of two words, as a list of words
  with multiplicity, defined by
  `(a u) ∗ (b v) = a (u ∗ b v) + b (a u ∗ v) + (a + b)(u ∗ v)`.

## Main results

* `zetaTrunc_mul`: the stuffle relation holds exactly for every truncation level `N`.
* `tendsto_zetaTrunc`: for admissible `s`, `ζ_N(s) → ζ(s)`.
* `mzv_mul`: the **stuffle (harmonic product) relation** `ζ(u) ζ(v) = ∑_{w ∈ u ∗ v} ζ(w)` for
  admissible `u, v`.
* `mzv_singleton_two`, `mzv_singleton_four`: `ζ(2) = π²/6`, `ζ(4) = π⁴/90`.
* `mzv_two_two`: `ζ(2, 2) = π⁴/120`, from the stuffle relation `ζ(2)² = 2 ζ(2,2) + ζ(4)`.

The convergence proof uses the bound `ζ_N(s) ≤ C^k N^{δ k}` for words with letters `≥ 1`,
with `C = ∑ (n+1)^{-(1+δ)}`, obtained by comparing each inner `1/n` with `n^{-(1+δ)} N^δ`.
No logarithm or harmonic-number asymptotics are needed.

This file imports only Mathlib.
-/

namespace QOU.MathlibExt.MZV

open Finset Filter Topology Real

/-- The truncated multiple zeta sum `ζ_N(s₁, …, s_k) = ∑_{N ≥ n₁ > ⋯ > n_k ≥ 1} ∏ nᵢ^{-sᵢ}`. -/
noncomputable def zetaTrunc : List ℕ → ℕ → ℝ
  | [], _ => 1
  | s :: l, N => ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n

@[simp] theorem zetaTrunc_nil (N : ℕ) : zetaTrunc [] N = 1 := rfl

theorem zetaTrunc_cons (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) N = ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n := rfl

@[simp] theorem zetaTrunc_cons_zero (s : ℕ) (l : List ℕ) : zetaTrunc (s :: l) 0 = 0 := by
  simp [zetaTrunc_cons]

theorem zetaTrunc_cons_succ (s : ℕ) (l : List ℕ) (N : ℕ) :
    zetaTrunc (s :: l) (N + 1) =
      zetaTrunc (s :: l) N + (1 / ((N : ℝ) + 1) ^ s) * zetaTrunc l N := by
  simp [zetaTrunc_cons, sum_range_succ]

theorem zetaTrunc_nonneg : ∀ (l : List ℕ) (N : ℕ), 0 ≤ zetaTrunc l N
  | [], _ => by simp
  | s :: l, N => by
    rw [zetaTrunc_cons]
    exact sum_nonneg fun n _ => mul_nonneg (by positivity) (zetaTrunc_nonneg l n)

theorem zetaTrunc_monotone (l : List ℕ) : Monotone (zetaTrunc l) := by
  cases l with
  | nil => intro _ _ _; simp
  | cons s l =>
    refine monotone_nat_of_le_succ fun N => ?_
    rw [zetaTrunc_cons_succ]
    have := zetaTrunc_nonneg l N
    have : (0 : ℝ) ≤ 1 / ((N : ℝ) + 1) ^ s := by positivity
    nlinarith

/-! ## The stuffle product -/

/-- The **stuffle** (quasi-shuffle, harmonic) product of two words, as a list of words counted
with multiplicity. -/
def stuffle : List ℕ → List ℕ → List (List ℕ)
  | [], v => [v]
  | a :: u, [] => [a :: u]
  | a :: u, b :: v =>
      (stuffle u (b :: v)).map (a :: ·) ++ (stuffle (a :: u) v).map (b :: ·) ++
        (stuffle u v).map ((a + b) :: ·)
termination_by u v => u.length + v.length

@[simp] theorem stuffle_nil_left (v : List ℕ) : stuffle [] v = [v] := by
  simp [stuffle]

@[simp] theorem stuffle_nil_right (u : List ℕ) : stuffle u [] = [u] := by
  cases u <;> simp [stuffle]

theorem stuffle_cons_cons (a b : ℕ) (u v : List ℕ) :
    stuffle (a :: u) (b :: v) =
      (stuffle u (b :: v)).map (a :: ·) ++ (stuffle (a :: u) v).map (b :: ·) ++
        (stuffle u v).map ((a + b) :: ·) := by
  rw [stuffle]

/-- One step of the truncation, summed over a list of words with a common first letter. -/
private theorem sum_cons_succ (c : ℕ) (ws : List (List ℕ)) (N : ℕ) :
    (ws.map fun w => zetaTrunc (c :: w) (N + 1)).sum =
      (ws.map fun w => zetaTrunc (c :: w) N).sum +
        (1 / ((N : ℝ) + 1) ^ c) * (ws.map fun w => zetaTrunc w N).sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, zetaTrunc_cons_succ]
    ring

/-- **The stuffle relation for truncated sums**: for every `N`,
`ζ_N(u) ζ_N(v) = ∑_{w ∈ u ∗ v} ζ_N(w)`. -/
theorem zetaTrunc_mul (N : ℕ) : ∀ u v : List ℕ,
    zetaTrunc u N * zetaTrunc v N = ((stuffle u v).map fun w => zetaTrunc w N).sum := by
  induction N with
  | zero =>
    intro u v
    rcases u with _ | ⟨a, u⟩
    · simp
    rcases v with _ | ⟨b, v⟩
    · simp
    simp only [stuffle_cons_cons, List.map_append, List.map_map, List.sum_append]
    simp only [Function.comp_def, zetaTrunc_cons_zero]
    simp
  | succ N ih =>
    intro u v
    rcases u with _ | ⟨a, u⟩
    · simp
    rcases v with _ | ⟨b, v⟩
    · simp
    have h0 := ih (a :: u) (b :: v)
    have h1 := ih u (b :: v)
    have h2 := ih (a :: u) v
    have h3 := ih u v
    rw [stuffle_cons_cons, List.map_append, List.map_append, List.map_map, List.map_map,
      List.map_map] at h0 ⊢
    simp only [List.sum_append, Function.comp_def] at h0 ⊢
    rw [sum_cons_succ, sum_cons_succ, sum_cons_succ, zetaTrunc_cons_succ, zetaTrunc_cons_succ,
      ← h1, ← h2, ← h3, pow_add]
    linear_combination h0


/-! ## Convergence -/

/-- A word is **admissible** when every letter is at least `1` and the first is at least `2`. -/
def Admissible (l : List ℕ) : Prop := (∀ s ∈ l, 1 ≤ s) ∧ ∀ s ∈ l.head?, 2 ≤ s

/-- The comparison constant `C(δ) = ∑_{m ≥ 0} (m + 1)^{-(1+δ)}`. -/
noncomputable def compConst (δ : ℝ) : ℝ := ∑' m : ℕ, ((m : ℝ) + 1) ^ (-(1 + δ))

theorem summable_succ_rpow_neg {p : ℝ} (hp : 1 < p) :
    Summable fun m : ℕ => ((m : ℝ) + 1) ^ (-p) := by
  have h : Summable fun n : ℕ => (n : ℝ) ^ (-p) := Real.summable_nat_rpow.mpr (by linarith)
  have := (summable_nat_add_iff 1).mpr h
  simpa [Nat.cast_add, Nat.cast_one] using this

theorem compConst_nonneg (δ : ℝ) : 0 ≤ compConst δ :=
  tsum_nonneg fun _ => by positivity

private theorem key_le {δ : ℝ} (hδ : 0 < δ) {n N : ℕ} (hn : n < N) (k : ℕ) :
    (1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * k) ≤
      ((n : ℝ) + 1) ^ (-(1 + δ)) * (N : ℝ) ^ (δ * ((k : ℝ) + 1)) := by
  have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hnN : (n : ℝ) + 1 ≤ (N : ℝ) := by exact_mod_cast hn
  have h1 : (n : ℝ) ^ (δ * k) ≤ ((n : ℝ) + 1) ^ (δ * k) :=
    rpow_le_rpow (by positivity) (by linarith) (by positivity)
  have h2 : ((n : ℝ) + 1) ^ (δ * ((k : ℝ) + 1)) ≤ (N : ℝ) ^ (δ * ((k : ℝ) + 1)) :=
    rpow_le_rpow hpos.le hnN (by positivity)
  have h3 : (1 / ((n : ℝ) + 1)) * ((n : ℝ) + 1) ^ (δ * k) =
      ((n : ℝ) + 1) ^ (-(1 + δ)) * ((n : ℝ) + 1) ^ (δ * ((k : ℝ) + 1)) := by
    rw [← rpow_add hpos, one_div, ← rpow_neg_one, ← rpow_add hpos]
    congr 1; ring
  calc (1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * k)
      ≤ (1 / ((n : ℝ) + 1)) * ((n : ℝ) + 1) ^ (δ * k) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
    _ = _ := h3
    _ ≤ _ := mul_le_mul_of_nonneg_left h2 (by positivity)

private theorem one_div_pow_le {n s : ℕ} (hs : 1 ≤ s) :
    1 / ((n : ℝ) + 1) ^ s ≤ 1 / ((n : ℝ) + 1) := by
  apply one_div_le_one_div_of_le (by positivity)
  calc ((n : ℝ) + 1) = ((n : ℝ) + 1) ^ 1 := (pow_one _).symm
    _ ≤ _ := pow_le_pow_right₀ (by linarith [n.cast_nonneg (α := ℝ)]) hs

/-- **Polynomial-type bound.** For a word with letters `≥ 1` and any `δ > 0`,
`ζ_N(s) ≤ C(δ)^k N^{δ k}`, where `k` is the length of the word. -/
theorem zetaTrunc_le_rpow {δ : ℝ} (hδ : 0 < δ) : ∀ (l : List ℕ), (∀ s ∈ l, 1 ≤ s) →
    ∀ N : ℕ, zetaTrunc l N ≤ compConst δ ^ l.length * (N : ℝ) ^ (δ * l.length)
  | [], _, N => by simp
  | s :: l, hl, N => by
    have hs : 1 ≤ s := hl s (by simp)
    have ih := zetaTrunc_le_rpow hδ l (fun t ht => hl t (by simp [ht]))
    have hC0 := compConst_nonneg δ
    have hC : ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(1 + δ)) ≤ compConst δ :=
      (summable_succ_rpow_neg (by linarith)).sum_le_tsum _ (fun _ _ => by positivity)
    rw [zetaTrunc_cons]
    calc ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
        ≤ ∑ n ∈ range N, compConst δ ^ l.length *
            (((n : ℝ) + 1) ^ (-(1 + δ)) * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1))) := by
          apply sum_le_sum
          intro n hn
          have hn' : n < N := mem_range.mp hn
          calc (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
              ≤ (1 / ((n : ℝ) + 1)) * (compConst δ ^ l.length * (n : ℝ) ^ (δ * l.length)) :=
                mul_le_mul (one_div_pow_le hs) (ih n) (zetaTrunc_nonneg l n) (by positivity)
            _ = compConst δ ^ l.length * ((1 / ((n : ℝ) + 1)) * (n : ℝ) ^ (δ * l.length)) := by
                ring
            _ ≤ _ := mul_le_mul_of_nonneg_left (key_le hδ hn' _) (by positivity)
      _ = compConst δ ^ l.length * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1)) *
            ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(1 + δ)) := by
          rw [mul_sum]; apply sum_congr rfl; intros; ring
      _ ≤ compConst δ ^ l.length * (N : ℝ) ^ (δ * ((l.length : ℝ) + 1)) * compConst δ :=
          mul_le_mul_of_nonneg_left hC (by positivity)
      _ = compConst δ ^ (s :: l).length * (N : ℝ) ^ (δ * ((s :: l).length : ℕ)) := by
          simp only [List.length_cons, Nat.cast_add, Nat.cast_one, pow_succ]; ring

/-- The truncations of an admissible word are bounded. -/
theorem zetaTrunc_bddAbove {l : List ℕ} (h : Admissible l) : BddAbove (Set.range (zetaTrunc l)) := by
  rcases l with _ | ⟨s, l⟩
  · exact ⟨1, by rintro _ ⟨N, rfl⟩; simp⟩
  obtain ⟨hpos, hhead⟩ := h
  have hs : 2 ≤ s := hhead s (by simp)
  set k := l.length
  set δ : ℝ := 1 / (2 * ((k : ℝ) + 1)) with hδdef
  have hδ : 0 < δ := by positivity
  have hδk : δ * k ≤ 1 / 2 := by
    rw [hδdef, div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)]; linarith
  have ih := zetaTrunc_le_rpow hδ l (fun t ht => hpos t (by simp [ht]))
  have hC0 := compConst_nonneg δ
  have hsum := summable_succ_rpow_neg (p := 3 / 2) (by norm_num)
  refine ⟨compConst δ ^ k * ∑' m : ℕ, ((m : ℝ) + 1) ^ (-(3 / 2 : ℝ)), ?_⟩
  rintro _ ⟨N, rfl⟩
  rw [zetaTrunc_cons]
  calc ∑ n ∈ range N, (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
      ≤ ∑ n ∈ range N, compConst δ ^ k * ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by
        apply sum_le_sum
        intro n _
        have hp : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have h1 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg (α := ℝ)]
        have hx : 1 / ((n : ℝ) + 1) ^ s ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) := by
          rw [rpow_neg hp.le, ← one_div]
          apply one_div_le_one_div_of_le (by positivity)
          rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, rpow_natCast]
          exact pow_le_pow_right₀ h1 hs
        have hy : (n : ℝ) ^ (δ * k) ≤ ((n : ℝ) + 1) ^ (1 / 2 : ℝ) :=
          (rpow_le_rpow (by positivity) (by linarith) (by positivity)).trans
            (rpow_le_rpow_of_exponent_le h1 hδk)
        calc (1 / ((n : ℝ) + 1) ^ s) * zetaTrunc l n
            ≤ ((n : ℝ) + 1) ^ (-(2 : ℝ)) * (compConst δ ^ k * ((n : ℝ) + 1) ^ (1 / 2 : ℝ)) :=
              mul_le_mul hx ((ih n).trans (mul_le_mul_of_nonneg_left hy (by positivity)))
                (zetaTrunc_nonneg l n) (by positivity)
          _ = compConst δ ^ k * ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by
              rw [mul_left_comm, ← rpow_add hp]; norm_num
    _ = compConst δ ^ k * ∑ n ∈ range N, ((n : ℝ) + 1) ^ (-(3 / 2 : ℝ)) := by rw [mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left
        (hsum.sum_le_tsum _ (fun _ _ => by positivity)) (by positivity)

/-- The **multiple zeta value** `ζ(s)`: the supremum of the truncated sums. For an admissible
word this is the limit of the truncations (`tendsto_zetaTrunc`). -/
noncomputable def mzv (l : List ℕ) : ℝ := ⨆ N, zetaTrunc l N

theorem tendsto_zetaTrunc {l : List ℕ} (h : Admissible l) :
    Tendsto (zetaTrunc l) atTop (𝓝 (mzv l)) :=
  tendsto_atTop_ciSup (zetaTrunc_monotone l) (zetaTrunc_bddAbove h)

theorem mzv_nonneg (l : List ℕ) : 0 ≤ mzv l :=
  Real.iSup_nonneg fun N => zetaTrunc_nonneg l N

@[simp] theorem mzv_nil : mzv [] = 1 := by simp [mzv]

/-! ## The stuffle relation for multiple zeta values -/

private theorem pos_of_mem_stuffle : ∀ u v : List ℕ, (∀ s ∈ u, 1 ≤ s) → (∀ s ∈ v, 1 ≤ s) →
    ∀ w ∈ stuffle u v, ∀ s ∈ w, 1 ≤ s := by
  intro u
  induction u with
  | nil => intro v _ hv w hw; simp at hw; subst hw; exact hv
  | cons a u ihu =>
    intro v
    induction v with
    | nil => intro hu _ w hw; simp at hw; subst hw; exact hu
    | cons b v ihv =>
      intro hu hv w hw
      have ha : 1 ≤ a := hu a (by simp)
      have hb : 1 ≤ b := hv b (by simp)
      have hu' : ∀ s ∈ u, 1 ≤ s := fun s hs => hu s (by simp [hs])
      have hv' : ∀ s ∈ v, 1 ≤ s := fun s hs => hv s (by simp [hs])
      rw [stuffle_cons_cons] at hw
      simp only [List.mem_append, List.mem_map] at hw
      rcases hw with (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) | ⟨x, hx, rfl⟩
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · exact ha
        · exact ihu (b :: v) hu' hv x hx s hs
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · exact hb
        · exact ihv hu hv' x hx s hs
      · intro s hs
        rcases List.mem_cons.mp hs with rfl | hs
        · omega
        · exact ihu v hu' hv' x hx s hs

/-- Every word in the stuffle product of two admissible words is admissible. -/
theorem admissible_of_mem_stuffle {u v : List ℕ} (hu : Admissible u) (hv : Admissible v) :
    ∀ w ∈ stuffle u v, Admissible w := by
  intro w hw
  refine ⟨pos_of_mem_stuffle u v hu.1 hv.1 w hw, ?_⟩
  rcases u with _ | ⟨a, u⟩
  · simp at hw; subst hw; exact hv.2
  rcases v with _ | ⟨b, v⟩
  · simp at hw; subst hw; exact hu.2
  have ha : 2 ≤ a := hu.2 a (by simp)
  have hb : 2 ≤ b := hv.2 b (by simp)
  rw [stuffle_cons_cons] at hw
  simp only [List.mem_append, List.mem_map] at hw
  rcases hw with (⟨x, _, rfl⟩ | ⟨x, _, rfl⟩) | ⟨x, _, rfl⟩ <;> intro s hs <;>
    simp at hs <;> omega

/-- **The stuffle (harmonic product) relation.** For admissible words `u, v`,
`ζ(u) ζ(v) = ∑_{w ∈ u ∗ v} ζ(w)`. -/
theorem mzv_mul {u v : List ℕ} (hu : Admissible u) (hv : Admissible v) :
    mzv u * mzv v = ((stuffle u v).map mzv).sum := by
  have h1 := (tendsto_zetaTrunc hu).mul (tendsto_zetaTrunc hv)
  have h2 : Tendsto (fun N => ((stuffle u v).map fun w => zetaTrunc w N).sum) atTop
      (𝓝 ((stuffle u v).map mzv).sum) :=
    tendsto_list_sum _ fun w hw => tendsto_zetaTrunc (admissible_of_mem_stuffle hu hv w hw)
  have h3 : (fun N => zetaTrunc u N * zetaTrunc v N) =
      fun N => ((stuffle u v).map fun w => zetaTrunc w N).sum :=
    funext fun N => zetaTrunc_mul N u v
  rw [h3] at h1
  exact tendsto_nhds_unique h1 h2

/-! ## Depth one and two -/

theorem admissible_singleton {s : ℕ} (hs : 2 ≤ s) : Admissible [s] :=
  ⟨by simp; omega, by simpa using hs⟩

theorem zetaTrunc_singleton (s N : ℕ) :
    zetaTrunc [s] N = ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s := by
  simp [zetaTrunc_cons]

/-- In depth one, `ζ(s) = ∑_{n ≥ 1} n^{-s}`. -/
theorem mzv_singleton_eq_of_hasSum {s : ℕ} (hs : 2 ≤ s) {a : ℝ}
    (h : HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s) a) : mzv [s] = a := by
  refine tendsto_nhds_unique (tendsto_zetaTrunc (admissible_singleton hs)) ?_
  rw [show zetaTrunc [s] = fun N => ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s from
    funext (zetaTrunc_singleton s)]
  exact h.tendsto_sum_nat

private theorem hasSum_shift {s : ℕ} (hs : s ≠ 0) {a : ℝ}
    (h : HasSum (fun n : ℕ => 1 / (n : ℝ) ^ s) a) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s) a := by
  have h' := (hasSum_nat_add_iff (f := fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ s) 1).mpr
    (by simpa [hs] using h)
  simpa [Nat.cast_add, Nat.cast_one] using h'

/-- `ζ(2) = π²/6`. -/
theorem mzv_singleton_two : mzv [2] = π ^ 2 / 6 :=
  mzv_singleton_eq_of_hasSum le_rfl (hasSum_shift (by norm_num) hasSum_zeta_two)

/-- `ζ(4) = π⁴/90`. -/
theorem mzv_singleton_four : mzv [4] = π ^ 4 / 90 :=
  mzv_singleton_eq_of_hasSum (by norm_num) (hasSum_shift (by norm_num) hasSum_zeta_four)

/-- The depth-one stuffle relation `ζ(a) ζ(b) = ζ(a, b) + ζ(b, a) + ζ(a + b)`. -/
theorem mzv_singleton_mul {a b : ℕ} (ha : 2 ≤ a) (hb : 2 ≤ b) :
    mzv [a] * mzv [b] = mzv [a, b] + mzv [b, a] + mzv [a + b] := by
  rw [mzv_mul (admissible_singleton ha) (admissible_singleton hb)]
  simp [stuffle_cons_cons]
  ring

/-- `ζ(2, 2) = π⁴/120`, from `ζ(2)² = 2 ζ(2, 2) + ζ(4)`. -/
theorem mzv_two_two : mzv [2, 2] = π ^ 4 / 120 := by
  have h := mzv_singleton_mul (a := 2) (b := 2) le_rfl le_rfl
  rw [mzv_singleton_two, show (2 : ℕ) + 2 = 4 from rfl, mzv_singleton_four] at h
  linarith

end QOU.MathlibExt.MZV

