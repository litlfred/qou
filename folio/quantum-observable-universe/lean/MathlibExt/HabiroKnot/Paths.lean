import MathlibExt.KashaevJones.ColouredJones

/-!
# The coloured Jones polynomial as a sum over paths

The operator of a crossing on `V_N ⊗ V_N` sends `e_k ⊗ e_l` to `∑_n c(k, l, n) e_{l-n} ⊗ e_{k+n}`. For a word in the braid
generators the entries of the operator are therefore sums over paths of index vectors `f : ℕ → ℕ`, where `f j` is the index at
the position `j`. At each crossing one index goes up by `n` and the other goes down by `n`, and the two change places.

The coefficient `c(k, l, n)` depends on `N` only through `r^N`, so it makes sense for an integer `ν` in place of `N` (`co`).
The range `0 ≤ k < K` of the indices is a second, independent parameter. `amp r ν K w f g` is the sum over the paths of the word
`w` that start at `f`, of the product of the coefficients and of `g` at the end point. Two facts hold for `ν = N`.

* `amp_eq_zero`: an index below `N` stays below `N` along its strand. The coefficient of a step from `k < N` to `k + n ≥ N`
  contains the factor `[N-1-k-t]` with `t = N-1-k`, which is `0`.
* `amp_restrict`: so for a start vector with all indices below `N` the bound `K ≥ N` does not matter.
* `amp_shift`: for paths on which all indices are at least `N`, put `k = k' + N`. Then `N` turns into `-N`, up to a change of
  the basis vectors `e_{k'}` by the factors `[k'+N]!/[k']!`.

-- Ref: [habiro2008] Section 6.2, formula (6.5)
-/

namespace MathlibExt.HabiroKnot

open Finset MathlibExt.KashaevJones

variable {R : Type*} [CommRing R] (r : Rˣ)

/-- `s^z - s^{-z}`, `s = r²`. -/
def num (z : ℤ) : R := zp r (2 * z) - zp r (-2 * z)

theorem num_zero : num r 0 = 0 := by simp [num]

theorem num_neg (z : ℤ) : num r (-z) = -num r z := by
  rw [num, num, show 2 * -z = -2 * z by ring, show -2 * -z = 2 * z by ring]; ring

/-- `2k - ν + 1`. -/
def wz (ν : ℤ) (k : ℕ) : ℤ := 2 * k - ν + 1

/-- The coefficient `c(k, l, n)`, with an integer `ν` in place of `N`. -/
def co (ν : ℤ) (k l n : ℕ) : R :=
  zp r (wz ν l * wz ν k + n * (wz ν l - wz ν k) - n * n - n) * sBinom r l n *
    ∏ t ∈ range n, num r (ν - 1 - (k + t : ℕ))

theorem co_nat (N k l n : ℕ) : co r N k l n = jc r N k l n := rfl

theorem co_eq_zero {N k l n : ℕ} (hk : k < N) (h : N ≤ k + n) : co r N k l n = 0 := by
  rw [co, prod_eq_zero (i := N - 1 - k) (mem_range.2 (by omega)), mul_zero]
  rw [show (N : ℤ) - 1 - (k + (N - 1 - k) : ℕ) = 0 by omega, num_zero]

/-- A crossing: its position, and `true` for `σ`, `false` for `σ⁻¹`. -/
abbrev Cr := ℕ × Bool

/-- The position of the index that goes up. -/
def src (c : Cr) : ℕ := if c.2 then c.1 else c.1 + 1

/-- The position of the index that goes down. -/
def tgt (c : Cr) : ℕ := if c.2 then c.1 + 1 else c.1

theorem src_ne_tgt (c : Cr) : src c ≠ tgt c := by unfold src tgt; split_ifs <;> omega

/-- The sign of a crossing. -/
def sgn (c : Cr) : ℤ := if c.2 then 1 else -1

/-- `r` at a positive crossing, `r⁻¹` at a negative one. -/
def rs (c : Cr) : Rˣ := if c.2 then r else r⁻¹

/-- The index at `p` goes up by `n` and moves to `q`, the one at `q` goes down by `n` and moves to `p`. -/
def mv (p q n : ℕ) (f : ℕ → ℕ) (j : ℕ) : ℕ := if j = p then f q - n else if j = q then f p + n else f j

/-- The sum over the paths of a word. -/
def amp (ν : ℤ) (K : ℕ) : List Cr → (ℕ → ℕ) → ((ℕ → ℕ) → R) → R
  | [], f, g => g f
  | c :: w, f, g => ∑ n ∈ range (f (tgt c) + 1), if f (src c) + n < K then
      co (rs r c) ν (f (src c)) (f (tgt c)) n * amp ν K w (mv (src c) (tgt c) n f) g else 0

/-- Where a strand ends. -/
def prm : List Cr → Equiv.Perm ℕ
  | [] => 1
  | c :: w => prm w * Equiv.swap c.1 (c.1 + 1)

theorem swap_eq (c : Cr) : Equiv.swap c.1 (c.1 + 1) = Equiv.swap (src c) (tgt c) := by
  unfold src tgt; split_ifs
  · rfl
  · exact Equiv.swap_comm _ _

/-- **An index below `N` stays below `N`.** -/
theorem amp_eq_zero {N K : ℕ} : ∀ (w : List Cr) (f : ℕ → ℕ) (g : (ℕ → ℕ) → R) (j : ℕ), f j < N →
    (∀ f', f' (prm w j) < N → g f' = 0) → amp r N K w f g = 0
  | [], f, g, j, hj, hg => hg f hj
  | c :: w, f, g, j, hj, hg => by
    rw [amp]
    refine sum_eq_zero fun n hn => ?_
    split_ifs
    swap
    · rfl
    have hpq := src_ne_tgt c
    by_cases hz : f (src c) < N ∧ N ≤ f (src c) + n
    · rw [co_eq_zero _ hz.1 hz.2, zero_mul]
    rw [amp_eq_zero w _ g (Equiv.swap (src c) (tgt c) j) ?_ ?_, mul_zero]
    · by_cases h1 : j = src c
      · subst h1
        rw [Equiv.swap_apply_left, mv, if_neg hpq.symm, if_pos rfl]; omega
      · by_cases h2 : j = tgt c
        · subst h2
          rw [Equiv.swap_apply_right, mv, if_pos rfl]; omega
        · rw [Equiv.swap_apply_of_ne_of_ne h1 h2, mv, if_neg h1, if_neg h2]; exact hj
    · intro f' hf'
      refine hg f' ?_
      rwa [prm, swap_eq, Equiv.Perm.mul_apply]

theorem prm_lt {m : ℕ} : ∀ (w : List Cr), (∀ c ∈ w, c.1 + 1 < m) → ∀ j < m, prm w j < m
  | [], _, _, hj => hj
  | c :: w, hw, j, hj => by
    have hc := hw c (List.mem_cons_self ..)
    rw [prm, Equiv.Perm.mul_apply]
    refine prm_lt w (fun c hc => hw c (List.mem_cons_of_mem _ hc)) _ ?_
    rw [Equiv.swap_apply_def]; split_ifs <;> omega

/-- **The bound `K ≥ N` does not matter for a start vector below `N`.** -/
theorem amp_restrict {N K : ℕ} (hK : N ≤ K) : ∀ (w : List Cr) (f : ℕ → ℕ) (g : (ℕ → ℕ) → R), (∀ j, f j < N) →
    amp r N K w f g = amp r N N w f g
  | [], _, _, _ => rfl
  | c :: w, f, g, hf => by
    rw [amp, amp]
    refine sum_congr rfl fun n _ => ?_
    by_cases h : f (src c) + n < N
    · rw [if_pos h, if_pos (h.trans_le hK), amp_restrict hK w _ g fun j => ?_]
      unfold mv; split_ifs
      · have := hf (tgt c); omega
      · exact h
      · exact hf j
    · rw [if_neg h, co_eq_zero _ (hf _) (by omega), zero_mul, ite_self]

theorem amp_congr (ν : ℤ) (K : ℕ) : ∀ (w : List Cr) (f : ℕ → ℕ) {g g' : (ℕ → ℕ) → R}, (∀ f, g f = g' f) →
    amp r ν K w f g = amp r ν K w f g'
  | [], f, _, _, h => h f
  | c :: w, f, _, _, h => by
    rw [amp, amp]; exact sum_congr rfl fun n _ => by rw [amp_congr ν K w _ h]

theorem amp_smul (ν : ℤ) (K : ℕ) (a : R) : ∀ (w : List Cr) (f : ℕ → ℕ) (g : (ℕ → ℕ) → R),
    amp r ν K w f (fun f' => a * g f') = a * amp r ν K w f g
  | [], _, _ => rfl
  | c :: w, f, g => by
    rw [amp, amp, mul_sum]
    refine sum_congr rfl fun n _ => ?_
    rw [amp_smul ν K a w]; split_ifs <;> ring

/-! ### Change of the ground ring -/

section Map

variable {S : Type*} [CommRing S] (φ : R →+* S)

theorem map_num (z : ℤ) : φ (num r z) = num (Units.map φ.toMonoidHom r) z := by
  rw [num, num, map_sub, map_zp, map_zp]

theorem map_co (ν : ℤ) (k l n : ℕ) : φ (co r ν k l n) = co (Units.map φ.toMonoidHom r) ν k l n := by
  simp only [co, map_mul, map_prod, map_zp, map_sBinom, map_num]

theorem map_rs (c : Cr) : Units.map φ.toMonoidHom (rs r c) = rs (Units.map φ.toMonoidHom r) c := by
  unfold rs; split_ifs <;> simp

theorem map_amp (ν : ℤ) (K : ℕ) : ∀ (w : List Cr) (f : ℕ → ℕ) (g : (ℕ → ℕ) → R),
    φ (amp r ν K w f g) = amp (Units.map φ.toMonoidHom r) ν K w f (fun f => φ (g f))
  | [], _, _ => rfl
  | c :: w, f, g => by
    rw [amp, amp, map_sum]
    refine sum_congr rfl fun n _ => ?_
    split_ifs
    · rw [map_mul, map_co, map_rs, map_amp ν K w]
    · exact map_zero φ

end Map

/-! ### The shift `k = k' + N` -/

/-- `[k+N]!/[k]!`. -/
def gam (N k : ℕ) : R := ∏ t ∈ range N, num r (k + t + 1 : ℕ)

theorem sFact_num (n : ℕ) : sFact r n = ∏ t ∈ range n, num r (t + 1 : ℕ) := by
  rw [sFact]; exact prod_congr rfl fun t _ => by rw [num]; push_cast; ring_nf

theorem gam_mul (N k : ℕ) : gam r N k * sFact r k = sFact r (k + N) := by
  rw [sFact_num, sFact_num, prod_range_add, mul_comm, gam]

theorem prod_neg_num (k N n : ℕ) (a : ℤ) (h : a = N) :
    (∏ t ∈ range n, num r (-a - 1 - (k + t : ℕ))) * sFact r (k + N) = (-1) ^ n * sFact r (k + N + n) := by
  rw [sFact_num, sFact_num, prod_range_add _ (k + N) n]
  have : ∏ t ∈ range n, num r (-a - 1 - (k + t : ℕ)) = (-1) ^ n * ∏ t ∈ range n, num r (k + N + t + 1 : ℕ) := by
    rw [← card_range n, ← prod_const, card_range, ← prod_mul_distrib]
    refine prod_congr rfl fun t _ => ?_
    rw [neg_one_mul, ← num_neg]; congr 1; push_cast; rw [h]; ring
  rw [this]; ring

theorem co_shift_of_regular (hr : ∀ n, IsRegular (sFact r n)) (N : ℕ) {k l n : ℕ} (h : n ≤ l) :
    co r N (k + N) (l + N) n * (gam r N (l - n) * gam r N (k + n)) = co r (-N) k l n * (gam r N k * gam r N l) := by
  have h1 := sBinom_fact r (by omega : n ≤ l + N)
  have h2 := sBinom_fact r h
  have h3 := gam_mul r N (l - n)
  have h4 := gam_mul r N (k + n)
  have h5 := gam_mul r N l
  have h6 := gam_mul r N k
  have h7 := prod_neg_num r k N n N rfl
  have h8 := prod_neg_num r k 0 n 0 rfl
  rw [show l + N - n = l - n + N by omega] at h1
  rw [add_zero] at h8
  rw [show k + N + n = k + n + N by omega] at h7
  have e1 : co r N (k + N) (l + N) n = zp r (wz (-N) l * wz (-N) k + n * (wz (-N) l - wz (-N) k) - n * n - n) *
      sBinom r (l + N) n * ∏ t ∈ range n, num r (-0 - 1 - (k + t : ℕ)) := by
    rw [co]
    congr 1
    · congr 2; simp only [wz]; push_cast; ring
    · refine prod_congr rfl fun t _ => ?_
      congr 1; push_cast; ring
  rw [e1, co]
  generalize zp r _ = z
  generalize ∏ t ∈ range n, num r (-0 - 1 - (k + t : ℕ)) = p at *
  generalize ∏ t ∈ range n, num r (-(N : ℤ) - 1 - (k + t : ℕ)) = p' at *
  apply (hr n).left; apply (hr (l - n)).left; apply (hr (k + n)).left; apply (hr k).left
  dsimp only
  trans z * (-1) ^ n * sFact r (l + N) * sFact r (k + n + N) * sFact r (k + n)
  · rw [← h1, ← h3, ← h4]
    linear_combination (z * sBinom r (l + N) n * sFact r n * gam r N (l - n) * sFact r (l - n) * gam r N (k + n) *
      sFact r (k + n)) * h8
  · rw [← h5, ← h2]
    linear_combination -(z * sBinom r l n * sFact r n * sFact r (l - n) * gam r N l * sFact r (k + n)) *
      (h7 + p' * h6)

theorem co_shift (N : ℕ) {k l n : ℕ} (h : n ≤ l) :
    co r N (k + N) (l + N) n * (gam r N (l - n) * gam r N (k + n)) = co r (-N) k l n * (gam r N k * gam r N l) := by
  have h1 := congrArg (spec r) (co_shift_of_regular tU tU_regular N h (k := k))
  have h2 : ∀ k, spec r (gam tU N k) = gam r N k := fun k => by
    rw [gam, map_prod]; simp only [map_num, spec_tU]; rfl
  simpa only [map_mul, map_co, spec_tU, h2] using h1

/-- The change of basis on the positions below `m`. -/
def gau (N m : ℕ) (f : ℕ → ℕ) : R := ∏ j ∈ range m, (gam r N (f j))

theorem gau_mv (N m : ℕ) {p q : ℕ} (hpq : p ≠ q) (hp : p < m) (hq : q < m) (n : ℕ) (f : ℕ → ℕ) :
    ∃ a, gau r N m (mv p q n f) = a * (gam r N (f q - n) * gam r N (f p + n)) ∧
      gau r N m f = a * (gam r N (f p) * gam r N (f q)) := by
  have hp' : p ∈ range m := mem_range.2 hp
  have hq' : q ∈ (range m).erase p := mem_erase.2 ⟨hpq.symm, mem_range.2 hq⟩
  refine ⟨∏ j ∈ ((range m).erase p).erase q, gam r N (f j), ?_, ?_⟩
  · rw [gau, ← mul_prod_erase _ _ hp', ← mul_prod_erase _ _ hq']
    rw [prod_congr rfl (g := fun j => gam r N (f j)) fun j hj => ?_]
    · simp only [mv, if_pos, if_neg hpq.symm]; ring
    · have h1 := mem_erase.1 hj
      have h2 := mem_erase.1 h1.2
      rw [mv, if_neg h2.1, if_neg h1.1]
  · rw [gau, ← mul_prod_erase _ _ hp', ← mul_prod_erase _ _ hq']; ring

theorem gam_rs (N k : ℕ) (c : Cr) : gam (rs r c) N k = (if c.2 then 1 else (-1) ^ N) * gam r N k := by
  unfold rs
  split_ifs
  · rw [one_mul]
  · rw [gam, gam, ← card_range N, ← prod_const, card_range, ← prod_mul_distrib]
    refine prod_congr rfl fun t _ => ?_
    simp only [num, zp, inv_zpow', neg_mul, neg_neg]; ring

theorem co_shift_rs (N : ℕ) (c : Cr) {k l n : ℕ} (h : n ≤ l) :
    co (rs r c) N (k + N) (l + N) n * (gam r N (l - n) * gam r N (k + n)) =
      co (rs r c) (-N) k l n * (gam r N k * gam r N l) := by
  have h1 := co_shift (rs r c) N h (k := k)
  simp only [gam_rs] at h1
  have h2 : (if c.2 then (1 : R) else (-1) ^ N) * (if c.2 then 1 else (-1) ^ N) = 1 := by
    split_ifs
    · rw [one_mul]
    · rw [← mul_pow]; simp
  linear_combination (if c.2 then (1 : R) else (-1) ^ N) * (if c.2 then 1 else (-1) ^ N) * h1 +
    (co (rs r c) (-N) k l n * (gam r N k * gam r N l) - co (rs r c) N (k + N) (l + N) n *
      (gam r N (l - n) * gam r N (k + n))) * ((if c.2 then (1 : R) else (-1) ^ N) * (if c.2 then 1 else (-1) ^ N) + 1) * h2

/-- **The shift**: on paths with all indices at least `N`, the parameter `N` turns into `-N`. -/
theorem amp_shift (N K m : ℕ) : ∀ (w : List Cr), (∀ c ∈ w, c.1 + 1 < m) → ∀ (f : ℕ → ℕ) (g h : (ℕ → ℕ) → R),
    (∀ f', ∀ j < m, f' j < N → g f' = 0) → (∀ f', g (fun j => f' j + N) = gau r N m f' * h f') →
      amp r N (K + N) w (fun j => f j + N) g = gau r N m f * amp r (-N) K w f h
  | [], _, f, _, _, _, hh => hh f
  | c :: w, hw, f, g, h, hg, hh => by
    have hc := hw c (List.mem_cons_self ..)
    have hp : src c < m := by unfold src; split_ifs <;> omega
    have hq : tgt c < m := by unfold tgt; split_ifs <;> omega
    rw [amp, amp, show f (tgt c) + N + 1 = f (tgt c) + 1 + N by omega, sum_range_add]
    rw [sum_eq_zero (s := range N) fun n hn => ?_, add_zero, mul_sum]
    · refine sum_congr rfl fun n hn => ?_
      have hn : n ≤ f (tgt c) := by have := mem_range.1 hn; omega
      by_cases hk : f (src c) + n < K
      swap
      · rw [if_neg hk, if_neg (by omega), mul_zero]
      rw [if_pos hk, if_pos (by omega)]
      have e1 : mv (src c) (tgt c) n (fun j => f j + N) = fun j => mv (src c) (tgt c) n f j + N := by
        funext j; simp only [mv]; split_ifs <;> omega
      rw [e1, amp_shift N K m w (fun c hc => hw c (List.mem_cons_of_mem _ hc)) _ g h hg hh]
      obtain ⟨a, h1, h2⟩ := gau_mv r N m (src_ne_tgt c) hp hq n f
      rw [h1, h2]
      linear_combination a * amp r (-N) K w (mv (src c) (tgt c) n f) h * co_shift_rs r N c hn (k := f (src c))
    · split_ifs
      swap
      · rfl
      rw [amp_eq_zero r w _ g (src c) ?_ fun f' h' => hg f' _
        (prm_lt w (fun c hc => hw c (List.mem_cons_of_mem _ hc)) _ hp) h', mul_zero]
      have := mem_range.1 hn; simp only [mv, if_pos]; omega

end MathlibExt.HabiroKnot
