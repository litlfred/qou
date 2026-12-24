import QOU.Observations.QCltMarkovCumulantsAllOrders

/-!
# A uniform bound on every cumulant of the Markov-trace generator sum

Fix a Markov trace `T : MarkovTower δ ε` on the Temperley–Lieb tower over `ℝ`, let
`X_i = e_i − ε`, `S_n = Σ_{i<n} X_i` and `κ_r(S_n) = kap (mom T n) r` (the classical
cumulant of the trace moments, `QCltMarkovCumulantsAllOrders`). With

  `A = max(1, |δ|, |ε|) + |ε|`   (`AB δ ε`),

the main theorem is

* `abs_kap_mom_le`: **for every `n` and every `r ≥ 1`,
  `|κ_r(S_n)| ≤ n · r^r · 2^{r−1} · (r−1)! · A^r`.**
* `abs_kap_mom_le_fmn_shape`: the same, rewritten for `r ≥ 2` as
  `|κ_r(S_n)| ≤ (r−1)! · n · r^{r−2} · (2D)^{r−1} · A^r` with `D = 4`.

No hypothesis on `δ` or `ε` beyond the existence of the Markov trace.

## Comparison with Féray–Méliot–Nikeghbali

`QCltBerryEsseenCited.UniformCumulantBound` (FMN `def:virtual`) asks for
`|κ_r| ≤ N r^{r−2} (2D)^{r−1} A^r` with `r`-independent `D`. The bound here carries an
**extra factor `(r−1)!`**, which no fixed `D` absorbs. So this is **not** the FMN
hypothesis, and nothing here is wired to `UniformCumulantBound`, `FMNCorollary30` or
`fmn_bound_of_affine`. (There is also still no probability measure whose cumulants these
are; see gap (a) in `QCltBerryEsseenCited`.)

Where the factorial is lost: the word count (`r^r ≤ r^{r−2} 4^{r−1}`) already matches
FMN's `r^{r−2}`, and the joint-cumulant bound `|κ(w)| ≤ 2^{r−1}(r−1)! A^r` is a second,
independent factorial. FMN avoid paying twice by bounding each joint cumulant by
`2^{r−1} A^r` times the number of spanning trees of the word's dependency graph and summing
trees and words together. That argument is not formalised here.

## Route

1. *Jones reduction* (`reduces`). Every word in the generators below height `N` equals
   `δ^a` times a word of length `≤ |w| − a` in which the letter `N − 1` occurs at most once
   (`e_N y e_N = δ y e_N` or `= p e_N q`, using only the TL relations).
2. *Traces of generator words* (`tau_ew`). Hence `τ_N(e_{i₁}⋯e_{i_k}) = δ^a ε^b` with
   `a + b ≤ k`, by the Markov property and traciality; so `|τ| ≤ max(1,|δ|,|ε|)^k`.
3. *Moments* (`abs_M_le`). Expanding `X = e − ε` one letter at a time,
   `|τ_N(X_{i₁}⋯X_{i_k})| ≤ A^k`.
4. *Joint cumulants* (`abs_cum_le`, generic). From `|M(w)| ≤ A^{|w|}` and the first-letter
   recursion `cum_cons`, `|κ(a :: l)| ≤ 2^{|l|} |l|! A^{|l|+1}`; the counting of splits by
   the length of their first part is `sum_splits_len`.
5. *Assembly.* `κ_r(S_n) = Σ_{k<n} D_r(k)` (`Kap_split`), and by `D_const` each `D_r(k)`
   is a sum over words on at most `r` letters, so `|D_r(k)| ≤ r^r · 2^{r−1}(r−1)! A^r`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Observations.QCltMarkovCumulantBound

open Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

/-! ## Words in the generators and the Jones reduction -/

section Words

variable {K : Type*} [CommRing K] (δ : K)

/-- The product `e_{i₁} ⋯ e_{i_k}` of a word of generators. -/
noncomputable def ew {N : ℕ} (l : List (Fin N)) : TLFin K δ N := (l.map (e K δ adjFin)).prod

theorem ew_nil {N : ℕ} : ew δ ([] : List (Fin N)) = 1 := rfl

theorem ew_cons {N : ℕ} (a : Fin N) (l : List (Fin N)) :
    ew δ (a :: l) = e K δ adjFin a * ew δ l := by simp [ew]

theorem ew_append {N : ℕ} (l₁ l₂ : List (Fin N)) : ew δ (l₁ ++ l₂) = ew δ l₁ * ew δ l₂ := by
  simp [ew]

theorem commute_ew {N : ℕ} (c : Fin N) (l : List (Fin N)) (h : ∀ x ∈ l, x.val + 2 ≤ c.val) :
    Commute (ew δ l) (e K δ adjFin c) := by
  unfold ew
  refine Commute.list_prod_left _ _ ?_
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
  exact e_commute_fin (Or.inl (h x hx))

end Words

/-! ## Two list lemmas -/

section Lists

variable {α : Type*}

theorem exists_first (p : α → Bool) : ∀ l : List α, 0 < l.countP p →
    ∃ u c v, l = u ++ c :: v ∧ p c = true ∧ ∀ x ∈ u, p x = false
  | [], h => by simp at h
  | b :: l, h => by
    by_cases hb : p b = true
    · exact ⟨[], b, l, rfl, hb, by simp⟩
    · rw [List.countP_cons_of_neg hb] at h
      obtain ⟨u, c, v, rfl, hc, hu⟩ := exists_first p l h
      refine ⟨b :: u, c, v, rfl, hc, ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · simpa using hb
      · exact hu x hx

theorem countP_eq_zero_of_false (p : α → Bool) (u : List α) (hu : ∀ x ∈ u, p x = false) :
    u.countP p = 0 := List.countP_eq_zero.mpr (fun x hx => by simp [hu x hx])

theorem exists_two (p : α → Bool) (l : List α) (h : 2 ≤ l.countP p) :
    ∃ u c y d v, l = u ++ c :: (y ++ d :: v) ∧ p c = true ∧ p d = true ∧
      ∀ x ∈ y, p x = false := by
  obtain ⟨u, c, w, rfl, hc, hu⟩ := exists_first p l (by omega)
  have hw : 0 < w.countP p := by
    rw [List.countP_append, List.countP_cons_of_pos hc, countP_eq_zero_of_false p u hu] at h
    omega
  obtain ⟨y, d, v, rfl, hd, hy⟩ := exists_first p w hw
  exact ⟨u, c, y, d, v, rfl, hc, hd, hy⟩

theorem exists_one (p : α → Bool) (l : List α) (h : l.countP p = 1) :
    ∃ u c v, l = u ++ c :: v ∧ p c = true ∧ (∀ x ∈ u, p x = false) ∧ ∀ x ∈ v, p x = false := by
  obtain ⟨u, c, v, rfl, hc, hu⟩ := exists_first p l (by omega)
  rw [List.countP_append, List.countP_cons_of_pos hc, countP_eq_zero_of_false p u hu] at h
  refine ⟨u, c, v, rfl, hc, hu, fun x hx => ?_⟩
  have := List.countP_eq_zero.mp (by omega : v.countP p = 0) x hx
  simpa using this

end Lists

/-! ## Jones reduction of generator words -/

section Reduction

variable {K : Type*} [CommRing K] (δ : K)

/-- **Reduction at height `N`.** Every generator word whose letters lie below `N` equals
`δ^a` times a word of length `≤ |w| − a`, still below `N`, in which the letter of value
`N − 1` occurs at most once. (Stated in a fixed algebra `TLFin K δ M`.) -/
def Reduces (N : ℕ) : Prop :=
  ∀ {M : ℕ} (w : List (Fin M)), (∀ x ∈ w, x.val < N) →
    ∃ (a : ℕ) (w' : List (Fin M)), ew δ w = δ ^ a • ew δ w' ∧ a + w'.length ≤ w.length ∧
      (∀ x ∈ w', x.val < N) ∧ w'.countP (fun x => decide (x.val + 1 = N)) ≤ 1

theorem reduces_zero : Reduces δ 0 := by
  intro M w hw
  refine ⟨0, w, by simp, by simp, hw, ?_⟩
  rw [countP_eq_zero_of_false _ w (fun x hx => absurd (hw x hx) (Nat.not_lt_zero _))]
  omega

theorem reduces_succ (N : ℕ) (ih : Reduces δ N) : Reduces δ (N + 1) := by
  intro M
  suffices H : ∀ k (w : List (Fin M)), w.length = k → (∀ x ∈ w, x.val < N + 1) →
      ∃ (a : ℕ) (w' : List (Fin M)), ew δ w = δ ^ a • ew δ w' ∧ a + w'.length ≤ w.length ∧
        (∀ x ∈ w', x.val < N + 1) ∧ w'.countP (fun x => decide (x.val + 1 = N + 1)) ≤ 1 from
    fun w hw => H _ w rfl hw
  intro k
  induction k using Nat.strong_induction_on with
  | _ k IH =>
  intro w hk hw
  by_cases hc : w.countP (fun x => decide (x.val + 1 = N + 1)) ≤ 1
  · exact ⟨0, w, by simp, by simp, hw, hc⟩
  obtain ⟨u, c, y, d, v, rfl, hcN, hdN, hy⟩ := exists_two (fun x : Fin M => decide (x.val + 1 = N + 1)) w (by omega)
  simp only [decide_eq_true_eq, decide_eq_false_iff_not] at hcN hdN hy
  have hcd : d = c := Fin.ext (by omega)
  subst hcd
  have hyN : ∀ x ∈ y, x.val < N := fun x hx => by
    have := hw x (by simp [hx]); have := hy x hx; omega
  obtain ⟨b, y', hyeq, hylen, hy'lt, hy'cnt⟩ := ih y hyN
  have hwlen : (u ++ d :: (y ++ d :: v)).length = u.length + y.length + v.length + 2 := by
    simp; omega
  have hwu : ∀ x ∈ u, x.val < N + 1 := fun x hx => hw x (by simp [hx])
  have hwv : ∀ x ∈ v, x.val < N + 1 := fun x hx => hw x (by simp [hx])
  have hsplit : ew δ (u ++ d :: (y ++ d :: v)) = ew δ u * ((e K δ adjFin d) * ew δ y * (e K δ adjFin d)) * ew δ v := by
    simp only [ew_append, ew_cons, mul_assoc]
  rcases Nat.lt_or_ge (y'.countP (fun x => decide (x.val + 1 = N))) 1 with h0 | h1
  · -- the letter `N − 1` does not occur in `y'`: `y'` commutes with `e_d`
    have hcom : Commute (ew δ y') (e K δ adjFin d) := commute_ew δ d y' (fun x hx => by
      have h := List.countP_eq_zero.mp
        (by omega : y'.countP (fun x => decide (x.val + 1 = N)) = 0) x hx
      simp only [decide_eq_true_eq] at h
      have := hy'lt x hx; omega)
    have key : (e K δ adjFin d) * ew δ y * (e K δ adjFin d) = δ ^ (b + 1) • (ew δ y' * (e K δ adjFin d)) := by
      rw [hyeq, mul_smul_comm, smul_mul_assoc, ← hcom.eq, mul_assoc, e_sq', mul_smul_comm,
        smul_smul, pow_succ]
    set w1 := u ++ (y' ++ d :: v)
    have hw1 : ew δ (u ++ d :: (y ++ d :: v)) = δ ^ (b + 1) • ew δ w1 := by
      rw [hsplit, key, mul_smul_comm, smul_mul_assoc]
      simp only [w1, ew_append, ew_cons, mul_assoc]
    have hlen1 : w1.length = u.length + y'.length + v.length + 1 := by simp [w1]; omega
    obtain ⟨a1, w', h1eq, h1len, h1lt, h1cnt⟩ := IH w1.length (by omega) w1 rfl (fun x hx => by
      simp only [w1, List.mem_append, List.mem_cons] at hx
      rcases hx with hx | hx | rfl | hx
      · exact hwu x hx
      · have := hy'lt x hx; omega
      · omega
      · exact hwv x hx)
    refine ⟨b + 1 + a1, w', ?_, ?_, h1lt, h1cnt⟩
    · rw [hw1, h1eq, smul_smul, ← pow_add]
    · omega
  · -- the letter `N − 1` occurs exactly once: `e_d · p e_c q · e_d = p e_d q`
    obtain ⟨p, c, q, rfl, hcv, hp, hq⟩ := exists_one (fun x : Fin M => decide (x.val + 1 = N)) y' (by omega)
    simp only [decide_eq_true_eq, decide_eq_false_iff_not] at hcv hp hq
    have hpN : ∀ x ∈ p, x.val + 2 ≤ d.val := fun x hx => by
      have := hy'lt x (by simp [hx]); have := hp x hx; omega
    have hqN : ∀ x ∈ q, x.val + 2 ≤ d.val := fun x hx => by
      have := hy'lt x (by simp [hx]); have := hq x hx; omega
    have key : (e K δ adjFin d) * ew δ y * (e K δ adjFin d) = δ ^ b • (ew δ p * (e K δ adjFin d) * ew δ q) := by
      rw [hyeq, mul_smul_comm, smul_mul_assoc, ew_append, ew_cons]
      congr 1
      have h1 := (commute_ew δ d p hpN).eq
      have h2 := (commute_ew δ d q hqN).eq
      have hadj : (e K δ adjFin d) * e K δ adjFin c * (e K δ adjFin d) = (e K δ adjFin d) := e_adjacent_fin (Or.inr (by omega))
      calc (e K δ adjFin d) * (ew δ p * (e K δ adjFin c * ew δ q)) * (e K δ adjFin d)
          = ((e K δ adjFin d) * ew δ p) * e K δ adjFin c * (ew δ q * (e K δ adjFin d)) := by simp only [mul_assoc]
        _ = (ew δ p * (e K δ adjFin d)) * e K δ adjFin c * ((e K δ adjFin d) * ew δ q) := by rw [h1, h2]
        _ = ew δ p * ((e K δ adjFin d) * e K δ adjFin c * (e K δ adjFin d)) * ew δ q := by simp only [mul_assoc]
        _ = ew δ p * (e K δ adjFin d) * ew δ q := by rw [hadj]
    set w1 := u ++ (p ++ d :: (q ++ v))
    have hw1 : ew δ (u ++ d :: (y ++ d :: v)) = δ ^ b • ew δ w1 := by
      rw [hsplit, key, mul_smul_comm, smul_mul_assoc]
      simp only [w1, ew_append, ew_cons, mul_assoc]
    have hlen1 : w1.length = u.length + p.length + q.length + v.length + 1 := by
      simp [w1]; omega
    have hlt1 : w1.length < k := by
      rw [← hk]; simp only [List.length_append, List.length_cons] at hlen1 hwlen hylen ⊢; omega
    obtain ⟨a1, w', h1eq, h1len, h1lt, h1cnt⟩ := IH w1.length hlt1 w1 rfl (fun x hx => by
      simp only [w1, List.mem_append, List.mem_cons] at hx
      rcases hx with hx | hx | rfl | hx | hx
      · exact hwu x hx
      · have := hpN x hx; omega
      · omega
      · have := hqN x hx; omega
      · exact hwv x hx)
    refine ⟨b + a1, w', ?_, ?_, h1lt, h1cnt⟩
    · rw [hw1, h1eq, smul_smul, ← pow_add]
    · simp only [List.length_append, List.length_cons] at hlen1 hwlen hylen ⊢; omega

theorem reduces : ∀ N, Reduces δ N
  | 0 => reduces_zero δ
  | N + 1 => reduces_succ δ N (reduces N)

end Reduction

/-! ## The trace of a generator word is a monomial `δ^a ε^b` with `a + b ≤ |w|` -/

section TraceWords

open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovCumulantsAllOrders

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

theorem ew_castSucc (N : ℕ) (l : List (Fin N)) :
    ew δ (l.map Fin.castSucc) = incl δ N (ew δ l) := by
  unfold ew
  rw [map_list_prod, List.map_map, List.map_map]
  congr 1
  exact List.map_congr_left (fun i _ => (incl_e δ N i).symm)

theorem lower_of_lt (N : ℕ) (l : List (Fin (N + 1))) (h : ∀ x ∈ l, x.val < N) :
    ∃ l0 : List (Fin N), l0.map Fin.castSucc = l :=
  exists_map_eq Fin.castSucc l (fun x hx => ⟨⟨x.val, h x hx⟩, Fin.ext rfl⟩)

/-- **Every generator word has trace `δ^a ε^b` with `a + b ≤ |w|`.** -/
theorem tau_ew : ∀ (N : ℕ) (w : List (Fin N)),
    ∃ a b : ℕ, T.τ N (ew δ w) = δ ^ a * ε ^ b ∧ a + b ≤ w.length
  | 0, w => by
    cases w with
    | nil => exact ⟨0, 0, by simp [ew_nil, T.tr_one], by simp⟩
    | cons x _ => exact x.elim0
  | N + 1, w => by
    obtain ⟨a, w', heq, hlen, -, hcnt⟩ := reduces δ (N + 1) w (fun x _ => x.isLt)
    rcases Nat.lt_or_ge (w'.countP (fun x => decide (x.val + 1 = N + 1))) 1 with h0 | h1
    · obtain ⟨l0, rfl⟩ := lower_of_lt N w' (fun x hx => by
        have h := List.countP_eq_zero.mp
          (by omega : w'.countP (fun x => decide (x.val + 1 = N + 1)) = 0) x hx
        simp only [decide_eq_true_eq] at h
        have := x.isLt; omega)
      obtain ⟨a2, b2, h2, hab⟩ := tau_ew N l0
      refine ⟨a + a2, b2, ?_, ?_⟩
      · rw [heq, map_smul, ew_castSucc, T.tr_incl, h2, smul_eq_mul, pow_add]; ring
      · simp only [List.length_map] at hlen; omega
    · obtain ⟨p, c, q, rfl, hc, hp, hq⟩ :=
        exists_one (fun x : Fin (N + 1) => decide (x.val + 1 = N + 1)) w' (by omega)
      simp only [decide_eq_true_eq, decide_eq_false_iff_not] at hc hp hq
      have hcl : c = Fin.last N := Fin.ext (by simp; omega)
      subst hcl
      obtain ⟨l0, hl0⟩ := lower_of_lt N (q ++ p) (fun x hx => by
        have := x.isLt
        rcases List.mem_append.mp hx with hx | hx
        · have := hq x hx; omega
        · have := hp x hx; omega)
      obtain ⟨a2, b2, h2, hab⟩ := tau_ew N l0
      have htr : T.τ (N + 1) (ew δ (p ++ Fin.last N :: q)) = ε * T.τ N (ew δ l0) := by
        rw [ew_append, ew_cons, T.tr_comm, mul_assoc, T.tr_comm, ← ew_append, ← hl0,
          ew_castSucc, ← T.tr_markov N]
      refine ⟨a + a2, b2 + 1, ?_, ?_⟩
      · rw [heq, map_smul, htr, h2, smul_eq_mul, pow_add, pow_succ]; ring
      · have := congrArg List.length hl0
        simp only [List.length_map, List.length_append, List.length_cons] at this hlen
        omega

end TraceWords

/-! ## Moment bound over `ℝ` -/

section MomentBound

open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovCumulantsAllOrders

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- `m = max(1, |δ|, |ε|)`. -/
noncomputable def mB (δ ε : ℝ) : ℝ := max 1 (max |δ| |ε|)

/-- The moment constant `A = max(1, |δ|, |ε|) + |ε|`. -/
noncomputable def AB (δ ε : ℝ) : ℝ := mB δ ε + |ε|

theorem one_le_mB : 1 ≤ mB δ ε := le_max_left _ _

theorem one_le_AB : 1 ≤ AB δ ε := by
  unfold AB; have := one_le_mB (δ := δ) (ε := ε); have := abs_nonneg ε; linarith

theorem abs_tau_ew_le (N : ℕ) (w : List (Fin N)) : |T.τ N (ew δ w)| ≤ mB δ ε ^ w.length := by
  obtain ⟨a, b, h, hab⟩ := tau_ew T N w
  have hm := one_le_mB (δ := δ) (ε := ε)
  have hδ : |δ| ≤ mB δ ε := (le_max_left _ _).trans (le_max_right _ _)
  have hε : |ε| ≤ mB δ ε := (le_max_right _ _).trans (le_max_right _ _)
  rw [h, abs_mul, abs_pow, abs_pow]
  calc |δ| ^ a * |ε| ^ b ≤ mB δ ε ^ a * mB δ ε ^ b :=
        mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hδ a) (pow_le_pow_left₀ (abs_nonneg _) hε b)
          (by positivity) (by positivity)
    _ = mB δ ε ^ (a + b) := by rw [pow_add]
    _ ≤ mB δ ε ^ w.length := pow_le_pow_right₀ hm hab

theorem abs_tau_ew_mul_X (N : ℕ) : ∀ (l u : List (Fin N)),
    |T.τ N (ew δ u * (l.map (X (δ := δ) ε)).prod)| ≤ mB δ ε ^ u.length * AB δ ε ^ l.length
  | [], u => by simpa using abs_tau_ew_le T N u
  | a :: l, u => by
    have hexp : ew δ u * ((a :: l).map (X (δ := δ) ε)).prod
        = ew δ (u ++ [a]) * (l.map (X (δ := δ) ε)).prod
          - ε • (ew δ u * (l.map (X (δ := δ) ε)).prod) := by
      simp only [List.map_cons, List.prod_cons, X, gen, ew_append, ew_cons, ew_nil, mul_one,
        Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc, one_mul, mul_smul_comm,
        mul_assoc]
    rw [hexp, map_sub, map_smul, smul_eq_mul]
    have h1 := abs_tau_ew_mul_X N l (u ++ [a])
    have h2 := abs_tau_ew_mul_X N l u
    simp only [List.length_append, List.length_cons, List.length_nil] at h1 ⊢
    have hm0 : 0 ≤ mB δ ε := le_trans zero_le_one one_le_mB
    calc _ ≤ |T.τ N (ew δ (u ++ [a]) * (l.map (X (δ := δ) ε)).prod)|
            + |ε * T.τ N (ew δ u * (l.map (X (δ := δ) ε)).prod)| := abs_sub _ _
      _ ≤ mB δ ε ^ (u.length + 1) * AB δ ε ^ l.length
            + |ε| * (mB δ ε ^ u.length * AB δ ε ^ l.length) := by
          rw [abs_mul]
          exact add_le_add h1 (mul_le_mul_of_nonneg_left h2 (abs_nonneg _))
      _ = mB δ ε ^ u.length * AB δ ε ^ (l.length + 1) := by
          unfold AB; ring

/-- **Moment bound.** `|τ_N(X_{i₁} ⋯ X_{i_k})| ≤ A^k` with `A = max(1, |δ|, |ε|) + |ε|`. -/
theorem abs_M_le (N : ℕ) (l : List (Fin N)) : |M T N l| ≤ AB δ ε ^ l.length := by
  have := abs_tau_ew_mul_X T N l []
  simpa [ew_nil, M] using this

end MomentBound

/-! ## Joint cumulants of words: a factorial bound from the moment bound -/

section CumBound

open QOU.Observations.QCltMarkovCumulantsAllOrders

variable {ι : Type*}

theorem length_of_mem_splits : ∀ {l : List ι} {p : List ι × List ι}, p ∈ splits l →
    p.1.length + p.2.length = l.length
  | [], p, h => by simp [splits_nil] at h; subst h; simp
  | b :: l, p, h => by
    rw [splits_cons] at h
    simp only [List.mem_append, List.mem_map] at h
    rcases h with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
    · have := length_of_mem_splits hq; simp; omega
    · have := length_of_mem_splits hq; simp; omega

/-- Counting splits by the length of their first part: `C(m, j)` of them have `|u| = j`. -/
theorem sum_splits_len : ∀ (l : List ι) (f : ℕ → ℝ),
    ((splits l).map (fun p => f p.1.length)).sum
      = ∑ j ∈ range (l.length + 1), (l.length.choose j : ℝ) * f j
  | [], f => by simp [splits_nil]
  | b :: l, f => by
    rw [splits_cons, List.map_append, List.sum_append, List.map_map, List.map_map]
    have h1 : ((splits l).map ((fun p : List ι × List ι => f p.1.length) ∘
        fun p => (b :: p.1, p.2))).sum
        = ∑ j ∈ range (l.length + 1), (l.length.choose j : ℝ) * f (j + 1) := by
      rw [← sum_splits_len l (fun j => f (j + 1))]
      congr 1
    have h2 : ((splits l).map ((fun p : List ι × List ι => f p.1.length) ∘
        fun p => (p.1, b :: p.2))).sum
        = ∑ j ∈ range (l.length + 1), (l.length.choose j : ℝ) * f j := by
      rw [← sum_splits_len l f]
      congr 1
    rw [h1, h2, List.length_cons]
    set m := l.length
    rw [Finset.sum_range_succ' _ (m + 1)]
    simp only [Nat.choose_succ_succ', Nat.cast_add, add_mul, Finset.sum_add_distrib,
      Nat.choose_zero_right, Nat.cast_one, one_mul]
    have h3 : ∑ j ∈ range (m + 1), (m.choose j : ℝ) * f j
        = ∑ j ∈ range m, (m.choose (j + 1) : ℝ) * f (j + 1) + f 0 := by
      rw [Finset.sum_range_succ']; simp
    have h4 : ∑ j ∈ range (m + 1), (m.choose (j + 1) : ℝ) * f (j + 1)
        = ∑ j ∈ range m, (m.choose (j + 1) : ℝ) * f (j + 1) := by
      rw [Finset.sum_range_succ, Nat.choose_succ_self]; simp
    rw [h3, h4]; ring

theorem abs_list_sum_le {β : Type*} (L : List β) (f g : β → ℝ) (h : ∀ x ∈ L, |f x| ≤ g x) :
    |(L.map f).sum| ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons x L ih =>
    simp only [List.map_cons, List.sum_cons]
    exact (abs_add_le _ _).trans (add_le_add (h x (by simp))
      (ih (fun y hy => h y (List.mem_cons_of_mem _ hy))))

theorem sum_range_two_pow (m : ℕ) : ∑ j ∈ range m, (2 : ℝ) ^ j = 2 ^ m - 1 := by
  induction m with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, ih, pow_succ]; ring

theorem choose_mul_factorial_le (m j : ℕ) (hj : j ≤ m) :
    (m.choose j : ℝ) * j.factorial ≤ m.factorial := by
  have h := Nat.choose_mul_factorial_mul_factorial hj
  have h1 : m.choose j * j.factorial ≤ m.factorial := by
    calc m.choose j * j.factorial ≤ m.choose j * j.factorial * (m - j).factorial :=
          Nat.le_mul_of_pos_right _ (Nat.factorial_pos _)
      _ = m.factorial := h
  exact_mod_cast h1

/-- **Joint cumulants are factorially bounded by the moments.** If `M [] = 1` and
`|M(w)| ≤ A^|w|` for every word, then `|κ(a :: l)| ≤ 2^|l| · |l|! · A^{|l|+1}`. -/
theorem abs_cum_le (M : List ι → ℝ) (A : ℝ) (hA : 0 ≤ A) (hM : ∀ w, |M w| ≤ A ^ w.length) :
    ∀ (a : ι) (l : List ι),
      |cum M (a :: l)| ≤ 2 ^ l.length * (l.length.factorial : ℝ) * A ^ (l.length + 1) := by
  suffices H : ∀ k (a : ι) (l : List ι), l.length = k →
      |cum M (a :: l)| ≤ 2 ^ l.length * (l.length.factorial : ℝ) * A ^ (l.length + 1) from
    fun a l => H _ a l rfl
  intro k
  induction k using Nat.strong_induction_on with
  | _ k IH =>
  intro a l hk
  set m := l.length with hm
  set g : ℕ → ℝ := fun j => 2 ^ j * (j.factorial : ℝ) with hg
  rw [cum_cons]
  have hS : |((splitsT l).map (fun p => cum M (a :: p.1) * M p.2)).sum|
      ≤ ((splitsT l).map (fun p => g p.1.length * A ^ (m + 1))).sum := by
    refine abs_list_sum_le _ _ _ (fun p hp => ?_)
    have hlt := length_lt_of_mem_splitsT hp
    have hsum := length_of_mem_splits (show p ∈ splits l from List.mem_cons_of_mem _ hp)
    have hc := IH p.1.length (by omega) a p.1 rfl
    rw [abs_mul]
    calc |cum M (a :: p.1)| * |M p.2|
        ≤ (2 ^ p.1.length * (p.1.length.factorial : ℝ) * A ^ (p.1.length + 1)) * A ^ p.2.length :=
          mul_le_mul hc (hM _) (abs_nonneg _) (by positivity)
      _ = g p.1.length * A ^ (m + 1) := by
          rw [hg, mul_assoc, ← pow_add, show p.1.length + 1 + p.2.length = m + 1 by omega]
  have hT : ((splitsT l).map (fun p => g p.1.length)).sum
      ≤ (m.factorial : ℝ) * (2 ^ m - 1) := by
    have e := sum_splits_len l g
    rw [splits, List.map_cons, List.sum_cons] at e
    have hle : ∑ j ∈ range (m + 1), (m.choose j : ℝ) * g j
        ≤ ∑ j ∈ range (m + 1), (m.factorial : ℝ) * 2 ^ j := by
      refine Finset.sum_le_sum (fun j hj => ?_)
      have hj' : j ≤ m := by simp at hj; omega
      have := choose_mul_factorial_le m j hj'
      rw [hg]
      calc (m.choose j : ℝ) * (2 ^ j * j.factorial) = ((m.choose j : ℝ) * j.factorial) * 2 ^ j := by
            ring
        _ ≤ (m.factorial : ℝ) * 2 ^ j := mul_le_mul_of_nonneg_right this (by positivity)
    rw [← Finset.mul_sum, sum_range_two_pow] at hle
    have hgm : g l.length = 2 ^ m * (m.factorial : ℝ) := rfl
    rw [← hm] at e
    rw [hgm] at e
    rw [pow_succ] at hle
    linarith
  have hS' : ((splitsT l).map (fun p => g p.1.length * A ^ (m + 1))).sum
      = ((splitsT l).map (fun p => g p.1.length)).sum * A ^ (m + 1) := by
    rw [List.sum_map_mul_right]
  have hf1 : (1 : ℝ) ≤ m.factorial := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero m)
  have hAm : 0 ≤ A ^ (m + 1) := by positivity
  calc |M (a :: l) - ((splitsT l).map (fun p => cum M (a :: p.1) * M p.2)).sum|
      ≤ |M (a :: l)| + |((splitsT l).map (fun p => cum M (a :: p.1) * M p.2)).sum| :=
        abs_sub _ _
    _ ≤ A ^ (m + 1) + (m.factorial : ℝ) * (2 ^ m - 1) * A ^ (m + 1) := by
        refine add_le_add (by simpa [hm] using hM (a :: l)) ?_
        rw [hS'] at hS
        exact hS.trans (mul_le_mul_of_nonneg_right hT hAm)
    _ ≤ 2 ^ m * (m.factorial : ℝ) * A ^ (m + 1) := by
        have : (1 : ℝ) + m.factorial * (2 ^ m - 1) ≤ 2 ^ m * m.factorial := by nlinarith
        nlinarith

end CumBound

/-! ## Assembly: `|κ_r(S_n)| ≤ n · r^r · 2^{r−1} (r−1)! · A^r` -/

section Assembly

open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantsGeneral

theorem abs_wsum_le {ι : Type*} [Fintype ι] : ∀ (r : ℕ) (f : List ι → ℝ) (B : ℝ),
    (∀ l, l.length = r → |f l| ≤ B) → |wsum r f| ≤ (Fintype.card ι : ℝ) ^ r * B
  | 0, f, B, h => by simpa [wsum] using h [] rfl
  | r + 1, f, B, h => by
    rw [wsum_succ]
    calc |∑ b, wsum r (fun l => f (b :: l))| ≤ ∑ b, |wsum r (fun l => f (b :: l))| :=
          Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _b : ι, (Fintype.card ι : ℝ) ^ r * B :=
          Finset.sum_le_sum (fun b _ => abs_wsum_le r _ B (fun l hl => h (b :: l) (by simp [hl])))
      _ = (Fintype.card ι : ℝ) ^ (r + 1) * B := by
          rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, pow_succ]; ring

variable {δ ε : ℝ} (T : MarkovTower δ ε)

/-- The bound on a single joint cumulant of length `s + 1`. -/
noncomputable def cB (δ ε : ℝ) (s : ℕ) : ℝ := 2 ^ s * (s.factorial : ℝ) * AB δ ε ^ (s + 1)

theorem cB_nonneg (s : ℕ) : 0 ≤ cB δ ε s := by
  unfold cB; have := one_le_AB (δ := δ) (ε := ε); positivity

theorem abs_cum_M_le (N s : ℕ) (l : List (Fin N)) (hl : l.length = s + 1) :
    |cum (M T N) l| ≤ cB δ ε s := by
  cases l with
  | nil => simp at hl
  | cons a l =>
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
    have := abs_cum_le (M T N) (AB δ ε) (le_trans zero_le_one one_le_AB) (abs_M_le T N) a l
    rw [hl] at this
    exact this

theorem abs_D_le_of_le (s k : ℕ) (hk : k ≤ s) :
    |D T (s + 1) k| ≤ ((s + 1 : ℕ) : ℝ) ^ (s + 1) * cB δ ε s := by
  unfold D
  refine (abs_wsum_le (s + 1) _ (cB δ ε s) (fun l hl => ?_)).trans ?_
  · split_ifs
    · exact abs_cum_M_le T _ s l hl
    · simpa using cB_nonneg (δ := δ) (ε := ε) s
  · rw [Fintype.card_fin]
    refine mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) ?_ _) (cB_nonneg s)
    exact_mod_cast (by omega : k + 1 ≤ s + 1)

theorem abs_D_le (s k : ℕ) : |D T (s + 1) k| ≤ ((s + 1 : ℕ) : ℝ) ^ (s + 1) * cB δ ε s := by
  rcases le_total k s with h | h
  · exact abs_D_le_of_le T s k h
  · rw [D_const T s k h]; exact abs_D_le_of_le T s s le_rfl

theorem Kap_eq_sum_D (s : ℕ) : ∀ n, Kap T n (s + 1) = ∑ k ∈ range n, D T (s + 1) k
  | 0 => by simp [Kap, wsum_succ]
  | n + 1 => by rw [Kap_split, Kap_eq_sum_D s n, Finset.sum_range_succ]

/-- **Uniform cumulant bound for the Markov-trace generator sum.** For every Markov trace on
the Temperley–Lieb tower over `ℝ` (no hypothesis on `δ, ε`), every `n` and every `r ≥ 1`,
`|κ_r(S_n)| ≤ n · r^r · 2^{r−1} (r−1)! · A^r` with `A = max(1, |δ|, |ε|) + |ε|`. -/
theorem abs_kap_mom_le (n r : ℕ) (hr : 1 ≤ r) :
    |kap (mom T n) r| ≤
      n * ((r : ℝ) ^ r * 2 ^ (r - 1) * ((r - 1).factorial : ℝ)) * AB δ ε ^ r := by
  obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
  rw [← Kap_eq_kap, Kap_eq_sum_D]
  calc |∑ k ∈ range n, D T (s + 1) k| ≤ ∑ k ∈ range n, |D T (s + 1) k| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _k ∈ range n, ((s + 1 : ℕ) : ℝ) ^ (s + 1) * cB δ ε s :=
        Finset.sum_le_sum (fun k _ => abs_D_le T s k)
    _ = _ := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, cB, Nat.add_sub_cancel]; ring

theorem sq_le_four_pow (r : ℕ) (hr : 1 ≤ r) : (r : ℝ) ^ 2 ≤ 4 ^ (r - 1) := by
  induction r, hr using Nat.le_induction with
  | base => norm_num
  | succ r hr ih =>
    rw [show r + 1 - 1 = (r - 1) + 1 by omega, pow_succ (4 : ℝ) (r - 1)]
    have h1 : (1 : ℝ) ≤ r := by exact_mod_cast hr
    push_cast
    nlinarith

/-- **The same bound in the shape of Féray–Méliot–Nikeghbali `def:virtual`, up to `(r−1)!`.**
With `D = 4` and `A = max(1, |δ|, |ε|) + |ε|`, for `r ≥ 2`:
`|κ_r(S_n)| ≤ (r−1)! · n · r^{r−2} · (2D)^{r−1} · A^r`.
The factor `(r−1)!` is NOT absorbed: `UniformCumulantBound` (FMN) is the case without it. -/
theorem abs_kap_mom_le_fmn_shape (n r : ℕ) (hr : 2 ≤ r) :
    |kap (mom T n) r| ≤
      ((r - 1).factorial : ℝ) *
        ((n : ℝ) * (r : ℝ) ^ (r - 2) * (2 * 4) ^ (r - 1) * AB δ ε ^ r) := by
  refine (abs_kap_mom_le T n r (by omega)).trans (le_of_eq_of_le rfl ?_)
  have hsq := sq_le_four_pow r (by omega)
  have hrr : (r : ℝ) ^ r = (r : ℝ) ^ (r - 2) * (r : ℝ) ^ 2 := by
    rw [← pow_add, show r - 2 + 2 = r by omega]
  have h8 : (2 * 4 : ℝ) ^ (r - 1) = 2 ^ (r - 1) * 4 ^ (r - 1) := mul_pow _ _ _
  rw [hrr, h8]
  have hA : 0 ≤ AB δ ε ^ r := by have := one_le_AB (δ := δ) (ε := ε); positivity
  have hf : (0 : ℝ) ≤ ((r - 1).factorial : ℝ) := by positivity
  have hn : (0 : ℝ) ≤ n := by positivity
  have hp : (0 : ℝ) ≤ (r : ℝ) ^ (r - 2) * 2 ^ (r - 1) := by positivity
  have := mul_le_mul_of_nonneg_left hsq (mul_nonneg (mul_nonneg (mul_nonneg hn hp) hf) hA)
  nlinarith [this]

end Assembly

end QOU.Observations.QCltMarkovCumulantBound
