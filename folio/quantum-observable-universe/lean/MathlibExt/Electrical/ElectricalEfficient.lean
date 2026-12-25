import MathlibExt.Electrical.ElectricalCells
import MathlibExt.Electrical.EfficientPerm

/-!
# Orbits of the electrical group and efficient permutations

Let `x₀, …, x_{2n}` be a path of `2n + 1` independent vectors, `Λ` the span of `x₀, x₂, …, x_{2n}`,
and `g = u_{i₁}(a₁) ⋯ u_{i_ℓ}(a_ℓ)` for a reduced word of an efficient permutation `w`, where the
parameters are not zero divisors. Then `g Λ` has a basis `ℓ₀, …, ℓ_n` in which `ℓ_j` is supported on
the interval `[w(2j), w(2j+1) - 1]` (with `2n` as the right end for `j = n`) and the two end
coordinates are not zero divisors (`hasEnds_evalWord`; places and values of `w` start at `0`).

The places of the leading coordinates of the elements of `g Λ` are therefore `w(0), w(2), …, w(2n)`,
so `g Λ` determines `w` (`eq_of_map_evalWord_eq`), and it determines the parameters
(`map_evalWord_injective`). This is the algebraic content of Theorem 4.5 of Lam and Pylyavskyy; the
source refers to Curtis–Ingerman–Morrow and de Verdière–Gitler–Vertigan for the injectivity.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 4.5. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.Cells

open Equiv ExpBraid
open scoped nonZeroDivisors

variable {K : Type*} [CommRing K] {m : ℕ}

/-! ## The operators in coordinates -/

theorem isPath_coord : IsPath (pathForm K (m + 1)) fun i : Fin m => Pi.single i.castSucc (1 : K) where
  next i j hij := (isPath_single (m + 1)).next i.castSucc j.castSucc hij
  far i j hij := (isPath_single (m + 1)).far i.castSucc j.castSucc hij

/-- `uᵢ(a)` for the path of the `m + 1` unit vectors, `i < m`. -/
def coordExp (K : Type*) [CommRing K] (m : ℕ) (i : Fin m) (a : K) :
    Module.End K (Fin (m + 1) → K) :=
  expGen (pathForm_isAlt (m + 1)) (fun i : Fin m => Pi.single i.castSucc (1 : K)) i a

theorem coordExp_apply (i : Fin m) (a : K) (v : Fin (m + 1) → K) :
    coordExp K m i a v = v + (a * (-1) ^ (i : ℕ) *
      (v i.succ - if (i : ℕ) = 0 then 0 else pad v (i - 1))) • (Pi.single i.castSucc 1 : Fin (m + 1) → K) := by
  have h : pathForm K (m + 1) (Pi.single i.castSucc (1 : K)) v
      = v i.succ - if (i : ℕ) = 0 then 0 else pad v (i - 1) := by
    rw [← (pathForm_isAlt (m + 1)).neg_eq, pathForm_single, neg_sub]
    congr 1
    simp only [pad, LinearMap.coe_mk, AddHom.coe_mk, Fin.coe_castSucc]
    rw [dif_pos (Nat.succ_lt_succ i.2)]; rfl
  simp only [coordExp, expGen_eq, gen, LinearMap.add_apply, Module.End.one_apply,
    LinearMap.smul_apply, ExpBraid.trans_apply, smul_smul, h]

theorem coordExp_of_ne (i : Fin m) (a : K) (v : Fin (m + 1) → K) {k : Fin (m + 1)}
    (hk : (k : ℕ) ≠ i) : coordExp K m i a v k = v k := by
  rw [coordExp_apply, Pi.add_apply, Pi.smul_apply,
    Pi.single_eq_of_ne (fun h => hk (by rw [h]; rfl)), smul_zero, add_zero]

/-- The coordinate `i` of `uᵢ(a) v`, when the coordinates `i` and `i - 1` of `v` are `0`. -/
theorem coordExp_self_of_left (i : Fin m) (a : K) (v : Fin (m + 1) → K)
    (h : ∀ k : Fin (m + 1), (k : ℕ) ≤ i → v k = 0) :
    coordExp K m i a v i.castSucc = a * (-1) ^ (i : ℕ) * v i.succ := by
  have h1 : (if (i : ℕ) = 0 then 0 else pad v ((i : ℕ) - 1)) = 0 := by
    split_ifs with h0
    · rfl
    · simp only [pad, LinearMap.coe_mk, AddHom.coe_mk]
      split_ifs
      · exact h _ (by simp only; omega)
      · rfl
  rw [coordExp_apply, Pi.add_apply, Pi.smul_apply, h _ le_rfl, h1, Pi.single_eq_same, smul_eq_mul]
  ring

/-- The coordinate `i` of `uᵢ(a) v`, when the coordinates `i` and `i + 1` of `v` are `0`. -/
theorem coordExp_self_of_right (i : Fin m) (a : K) (v : Fin (m + 1) → K)
    (h : ∀ k : Fin (m + 1), (i : ℕ) ≤ k → v k = 0) (hi : (i : ℕ) ≠ 0) :
    coordExp K m i a v i.castSucc = -(a * (-1) ^ (i : ℕ) * v ⟨i - 1, by omega⟩) := by
  have h1 : pad v ((i : ℕ) - 1) = v ⟨i - 1, by omega⟩ := by
    simp only [pad, LinearMap.coe_mk, AddHom.coe_mk]
    rw [dif_pos (by omega)]
  rw [coordExp_apply, Pi.add_apply, Pi.smul_apply, h _ le_rfl, h _ (by simp), if_neg hi, h1,
    Pi.single_eq_same, smul_eq_mul]
  ring

/-! ## Submodules with a basis supported on intervals -/

/-- `S` is spanned by vectors `ℓ_j`, where `ℓ_j` is supported on `[bot j, top j - 1]`, and its
coordinates at the two ends are not zero divisors. -/
def HasEnds {ι : Type*} [Fintype ι] (S : Submodule K (Fin (m + 1) → K)) (bot top : ι → ℕ) : Prop :=
  ∃ f : ι → Fin (m + 1) → K, Submodule.span K (Set.range f) = S ∧ ∀ j,
    (∀ k : Fin (m + 1), (k : ℕ) < bot j → f j k = 0) ∧
    (∀ k : Fin (m + 1), (k : ℕ) = bot j → f j k ∈ K⁰) ∧
    (∀ k : Fin (m + 1), top j ≤ k → f j k = 0) ∧
    ∀ k : Fin (m + 1), (k : ℕ) + 1 = top j → f j k ∈ K⁰

variable {ι : Type*} [Fintype ι]

theorem exists_sum {S : Submodule K (Fin (m + 1) → K)} {f : ι → Fin (m + 1) → K}
    (hf : Submodule.span K (Set.range f) = S) {v : Fin (m + 1) → K} (hv : v ∈ S) :
    ∃ c : ι → K, ∀ k, v k = ∑ j, c j * f j k := by
  rw [← hf] at hv
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp hv
  exact ⟨c, fun k => by rw [← hc, Finset.sum_apply]; rfl⟩

/-- The place of the first nonzero coordinate of an element of `S` is one of the `bot j`. -/
theorem HasEnds.exists_bot {S : Submodule K (Fin (m + 1) → K)} {bot top : ι → ℕ}
    (h : HasEnds S bot top) (hb : Function.Injective bot) (hbm : ∀ j, bot j < m + 1)
    {v : Fin (m + 1) → K} (hv : v ∈ S) {a : Fin (m + 1)} (ha : v a ≠ 0)
    (h0 : ∀ k : Fin (m + 1), k < a → v k = 0) : ∃ j, bot j = a := by
  obtain ⟨f, hf, hf'⟩ := h
  obtain ⟨c, hc⟩ := exists_sum hf hv
  have hne : {j | c j ≠ 0}.Nonempty := by
    by_contra hn
    rw [Set.not_nonempty_iff_eq_empty, Set.eq_empty_iff_forall_notMem] at hn
    refine ha ((hc a).trans (Finset.sum_eq_zero fun j _ => ?_))
    rw [show c j = 0 from not_not.mp (hn j), zero_mul]
  obtain ⟨j, hj, hmin⟩ := Set.exists_min_image _ bot (Set.toFinite _) hne
  let b : Fin (m + 1) := ⟨bot j, hbm j⟩
  have h1 : ∀ k : Fin (m + 1), k < b → v k = 0 := fun k hk => by
    rw [hc]
    refine Finset.sum_eq_zero fun j' _ => ?_
    by_cases hj' : c j' = 0
    · rw [hj', zero_mul]
    · rw [(hf' j').1 k (lt_of_lt_of_le (Fin.lt_def.mp hk) (hmin j' hj')), mul_zero]
  have h2 : v b ≠ 0 := by
    rw [hc, Finset.sum_eq_single j]
    · exact fun h => hj ((mul_right_mem_nonZeroDivisors_eq_zero_iff ((hf' j).2.1 b rfl)).mp h)
    · intro j' _ hj'
      by_cases hc' : c j' = 0
      · rw [hc', zero_mul]
      · rw [(hf' j').1 b (lt_of_le_of_ne (hmin j' hc') fun h => hj' (hb h).symm), mul_zero]
    · exact fun h => absurd (Finset.mem_univ _) h
  refine ⟨j, congrArg Fin.val (le_antisymm (not_lt.mp fun h => ha (h1 a h)) ?_ : b = a)⟩
  exact not_lt.mp fun h => h2 (h0 b h)

/-- The place after the last nonzero coordinate of an element of `S` is one of the `top j`. -/
theorem HasEnds.exists_top {S : Submodule K (Fin (m + 1) → K)} {bot top : ι → ℕ}
    (h : HasEnds S bot top) (hb : Function.Injective top) (hbm : ∀ j, 0 < top j ∧ top j ≤ m + 1)
    {v : Fin (m + 1) → K} (hv : v ∈ S) {a : Fin (m + 1)} (ha : v a ≠ 0)
    (h0 : ∀ k : Fin (m + 1), a < k → v k = 0) : ∃ j, top j = a + 1 := by
  obtain ⟨f, hf, hf'⟩ := h
  obtain ⟨c, hc⟩ := exists_sum hf hv
  have hne : {j | c j ≠ 0}.Nonempty := by
    by_contra hn
    rw [Set.not_nonempty_iff_eq_empty, Set.eq_empty_iff_forall_notMem] at hn
    refine ha ((hc a).trans (Finset.sum_eq_zero fun j _ => ?_))
    rw [show c j = 0 from not_not.mp (hn j), zero_mul]
  obtain ⟨j, hj, hmax⟩ := Set.exists_max_image _ top (Set.toFinite _) hne
  have hj1 := hbm j
  let b : Fin (m + 1) := ⟨top j - 1, by omega⟩
  have hb1 : (b : ℕ) + 1 = top j := by simp only [b]; omega
  have h1 : ∀ k : Fin (m + 1), b < k → v k = 0 := fun k hk => by
    rw [hc]
    refine Finset.sum_eq_zero fun j' _ => ?_
    by_cases hj' : c j' = 0
    · rw [hj', zero_mul]
    · have h3 := hmax j' hj'
      have h4 := Fin.lt_def.mp hk
      rw [(hf' j').2.2.1 k (by omega), mul_zero]
  have h2 : v b ≠ 0 := by
    rw [hc, Finset.sum_eq_single j]
    · exact fun h => hj ((mul_right_mem_nonZeroDivisors_eq_zero_iff ((hf' j).2.2.2 b hb1)).mp h)
    · intro j' _ hj'
      by_cases hc' : c j' = 0
      · rw [hc', zero_mul]
      · have h3 : top j' < top j := lt_of_le_of_ne (hmax j' hc') fun h => hj' (hb h)
        rw [(hf' j').2.2.1 b (by omega), mul_zero]
    · exact fun h => absurd (Finset.mem_univ _) h
  have hab : a = b := le_antisymm (not_lt.mp fun h => ha (h1 a h)) (not_lt.mp fun h => h2 (h0 b h))
  exact ⟨j, by rw [hab, hb1]⟩

/-- The effect of `uᵢ(a)` on the ends: `i + 1` becomes `i` in `bot`, and `i` becomes `i + 1` in
`top`. -/
theorem HasEnds.coordExp {S : Submodule K (Fin (m + 1) → K)} {bot top : ι → ℕ}
    (h : HasEnds S bot top) {i : Fin m} (hlt : ∀ j, bot j < top j) (hb : ∀ j, bot j ≠ i)
    (ht : ∀ j, top j ≠ i + 1) {a : K} (ha : a ∈ K⁰) :
    HasEnds (S.map (coordExp K m i a)) (fun j => if bot j = i + 1 then (i : ℕ) else bot j)
      fun j => if top j = i then (i : ℕ) + 1 else top j := by
  obtain ⟨f, hf, hf'⟩ := h
  refine ⟨fun j => Cells.coordExp K m i a (f j), ?_, fun j => ?_⟩
  · rw [← hf, Submodule.map_span, ← Set.range_comp]; rfl
  obtain ⟨h1, h2, h3, h4⟩ := hf' j
  have hsgn : a * (-1) ^ (i : ℕ) ∈ K⁰ :=
    mul_mem ha ((isUnit_one.neg.pow _).mem_nonZeroDivisors)
  have hbj := hb j
  have htj := ht j
  have hj := hlt j
  refine ⟨fun k hk => ?_, fun k hk => ?_, fun k hk => ?_, fun k hk => ?_⟩ <;> beta_reduce at hk ⊢
  · by_cases hki : (k : ℕ) = i
    · obtain rfl : k = i.castSucc := Fin.ext hki
      simp only [Fin.coe_castSucc] at hk
      have hb2 : (i : ℕ) + 1 < bot j := by split_ifs at hk with h <;> omega
      rw [coordExp_self_of_left _ _ _ fun k hk => h1 k (by omega), h1 _ (by simpa using hb2),
        mul_zero]
    · rw [coordExp_of_ne _ _ _ hki]
      exact h1 k (by split_ifs at hk <;> omega)
  · by_cases hki : (k : ℕ) = i
    · obtain rfl : k = i.castSucc := Fin.ext hki
      have hb2 : bot j = i + 1 := by
        by_contra hn; rw [if_neg hn] at hk; exact hbj hk.symm
      rw [coordExp_self_of_left _ _ _ fun k hk => h1 k (by omega)]
      exact mul_mem hsgn (h2 _ (by simp [hb2]))
    · rw [coordExp_of_ne _ _ _ hki]
      exact h2 k (by split_ifs at hk <;> omega)
  · by_cases hki : (k : ℕ) = i
    · obtain rfl : k = i.castSucc := Fin.ext hki
      simp only [Fin.coe_castSucc] at hk
      have ht2 : top j < i := by split_ifs at hk with h <;> omega
      rw [coordExp_self_of_right _ _ _ (fun k hk => h3 k (by omega)) (by omega),
        h3 _ (by simp only; omega), mul_zero, neg_zero]
    · rw [coordExp_of_ne _ _ _ hki]
      exact h3 k (by split_ifs at hk <;> omega)
  · by_cases hki : (k : ℕ) = i
    · obtain rfl : k = i.castSucc := Fin.ext hki
      have ht2 : top j = i := by
        by_contra hn; rw [if_neg hn] at hk; exact htj (by simpa using hk.symm)
      rw [coordExp_self_of_right _ _ _ (fun k hk => h3 k (by omega)) (by omega)]
      rw [← neg_one_mul]
      exact mul_mem isUnit_one.neg.mem_nonZeroDivisors (mul_mem hsgn (h4 _ (by simp only; omega)))
    · rw [coordExp_of_ne _ _ _ hki]
      exact h4 k (by split_ifs at hk <;> omega)

/-! ## The orbit of the span of the even vectors -/

section Efficient

variable {n : ℕ}

/-- The left end `w(2j)`. -/
def botOf (w : Perm (Fin (2 * n + 1))) (j : Fin (n + 1)) : ℕ := w ⟨2 * j, by omega⟩

/-- The right end `w(2j + 1)`, and `2n + 1` for `j = n`. -/
def topOf (w : Perm (Fin (2 * n + 1))) (j : Fin (n + 1)) : ℕ :=
  if h : 2 * (j : ℕ) + 1 < 2 * n + 1 then (w ⟨2 * j + 1, h⟩ : ℕ) else 2 * n + 1

theorem botOf_injective (w : Perm (Fin (2 * n + 1))) : Function.Injective (botOf w) := fun j j' h => by
  have := congrArg Fin.val (w.injective (Fin.ext h))
  exact Fin.ext (by simp only at this; omega)

theorem botOf_lt (w : Perm (Fin (2 * n + 1))) (j : Fin (n + 1)) : botOf w j < 2 * n + 1 := Fin.is_lt _

theorem topOf_injective (w : Perm (Fin (2 * n + 1))) : Function.Injective (topOf w) := fun j j' h => by
  simp only [topOf] at h
  split_ifs at h with h1 h2 h2
  · have := congrArg Fin.val (w.injective (Fin.ext h))
    exact Fin.ext (by simp only at this; omega)
  · exact absurd (w ⟨2 * j + 1, h1⟩).2 (by omega)
  · exact absurd (w ⟨2 * j' + 1, h2⟩).2 (by omega)
  · exact Fin.ext (by omega)

theorem IsEfficient.botOf_lt_topOf {w : Perm (Fin (2 * n + 1))} (h : IsEfficient w)
    (j : Fin (n + 1)) : botOf w j < topOf w j := by
  rw [topOf]
  split_ifs with h1
  · exact h.col _ _ (by simp) rfl
  · exact botOf_lt w j

theorem topOf_le (w : Perm (Fin (2 * n + 1))) (j : Fin (n + 1)) : topOf w j ≤ 2 * n + 1 := by
  rw [topOf]
  split_ifs
  · exact (Fin.is_lt _).le
  · exact le_rfl

/-- The span of the vectors with even index. -/
def evenSpan (K : Type*) [CommRing K] (n : ℕ) : Submodule K (Fin (2 * n + 1) → K) :=
  Submodule.span K (Set.range fun j : Fin (n + 1) => Pi.single ⟨2 * j, by omega⟩ (1 : K))

theorem hasEnds_evenSpan :
    HasEnds (evenSpan K n) (botOf (1 : Perm (Fin (2 * n + 1)))) (topOf 1) := by
  refine ⟨_, rfl, fun j => ⟨fun k hk => ?_, fun k hk => ?_, fun k hk => ?_, fun k hk => ?_⟩⟩
  · exact Pi.single_eq_of_ne (fun h => by rw [h] at hk; simp [botOf] at hk) _
  · rw [show k = ⟨2 * j, by omega⟩ from Fin.ext hk, Pi.single_eq_same]; exact one_mem _
  · refine Pi.single_eq_of_ne (fun h => ?_) _
    have := isEfficient_one.botOf_lt_topOf j
    have hk' := congrArg Fin.val h
    simp only [botOf, Perm.one_apply] at this hk'
    omega
  · have : k = ⟨2 * j, by omega⟩ := Fin.ext (by
      rw [topOf] at hk
      split_ifs at hk
      · simpa using hk
      · simp only; omega)
    rw [this, Pi.single_eq_same]; exact one_mem _

theorem IsEfficient.botOf_ne {w : Perm (Fin (2 * n + 1))} {i : Fin (2 * n)}
    (h : IsEfficient (adj i * w)) (hi : Ascent w i) (j : Fin (n + 1)) : botOf w j ≠ i := fun hj => by
  have h1 : (⟨2 * j, by omega⟩ : Fin (2 * n + 1)) = w⁻¹ i.castSucc := by
    rw [Perm.eq_inv_iff_eq]; exact Fin.ext hj
  have := (h.parity hi).1
  rw [← h1] at this
  simp at this

theorem IsEfficient.topOf_ne {w : Perm (Fin (2 * n + 1))} {i : Fin (2 * n)}
    (h : IsEfficient (adj i * w)) (hi : Ascent w i) (j : Fin (n + 1)) : topOf w j ≠ i + 1 := by
  intro hj
  rw [topOf] at hj
  split_ifs at hj with h2
  · have h1 : (⟨2 * j + 1, h2⟩ : Fin (2 * n + 1)) = w⁻¹ i.succ := by
      rw [Perm.eq_inv_iff_eq]; exact Fin.ext hj
    have := (h.parity hi).2
    rw [← h1] at this
    simp only at this; omega
  · omega

theorem adj_val (i : Fin m) (x : Fin (m + 1)) :
    (adj i x : ℕ) = if (x : ℕ) = i then (i : ℕ) + 1 else if (x : ℕ) = i + 1 then (i : ℕ) else x := by
  split_ifs with h1 h2
  · rw [show x = i.castSucc from Fin.ext h1, adj_castSucc]; rfl
  · rw [show x = i.succ from Fin.ext h2, adj_succ]; rfl
  · rw [adj_of_ne i x h1 h2]

/-- The orbit element of a reduced word of an efficient permutation has the ends `w(2j)`,
`w(2j + 1) - 1`. -/
theorem hasEnds_evalWord {l : List (Fin (2 * n))} {w : Perm (Fin (2 * n + 1))} (hl : IsReduced l w) :
    IsEfficient w → ∀ a : Fin l.length → K, (∀ k, a k ∈ K⁰) →
      HasEnds ((evenSpan K n).map (evalWord (coordExp K (2 * n)) l a)) (botOf w) (topOf w) := by
  induction hl with
  | nil =>
    intro _ _ _
    rw [evalWord, Module.End.one_eq_id, Submodule.map_id]
    exact hasEnds_evenSpan
  | @cons i l w hl hi ih =>
    intro he a ha
    have hw := he.of_adj_mul hi
    have h1 := (ih hw _ fun k => ha k.succ).coordExp hw.botOf_lt_topOf (he.botOf_ne hi)
      (he.topOf_ne hi) (ha ⟨0, Nat.succ_pos _⟩)
    rw [← Submodule.map_comp] at h1
    have h2 : (fun j => if botOf w j = i + 1 then (i : ℕ) else botOf w j) = botOf (adj i * w) := by
      funext j
      have := he.botOf_ne hi j
      rw [botOf] at this ⊢
      rw [botOf, Perm.mul_apply, adj_val, if_neg this]
    have h3 : (fun j => if topOf w j = i then (i : ℕ) + 1 else topOf w j) = topOf (adj i * w) := by
      funext j
      have := he.topOf_ne hi j
      rw [topOf] at this ⊢
      rw [topOf]
      split_ifs at this ⊢ with h4 h5 h5
      · rw [Perm.mul_apply, adj_val, if_pos h5]
      · rw [Perm.mul_apply, adj_val, if_neg h5, if_neg this]
      · omega
      · rfl
    rw [h2, h3] at h1
    exact h1

theorem exists_mem_ends {S : Submodule K (Fin (m + 1) → K)} {bot top : ι → ℕ} (h : HasEnds S bot top)
    (j : ι) : ∃ v ∈ S, (∀ k : Fin (m + 1), (k : ℕ) < bot j → v k = 0) ∧
      (∀ k : Fin (m + 1), (k : ℕ) = bot j → v k ∈ K⁰) ∧
      (∀ k : Fin (m + 1), top j ≤ k → v k = 0) ∧
      ∀ k : Fin (m + 1), (k : ℕ) + 1 = top j → v k ∈ K⁰ := by
  obtain ⟨f, hf, hf'⟩ := h
  exact ⟨f j, hf ▸ Submodule.subset_span ⟨j, rfl⟩, hf' j⟩

variable [Nontrivial K]

/-- The ends determine the efficient permutation. -/
theorem HasEnds.efficient_unique {S : Submodule K (Fin (2 * n + 1) → K)}
    {w w' : Perm (Fin (2 * n + 1))} (hw : IsEfficient w) (hw' : IsEfficient w')
    (h : HasEnds S (botOf w) (topOf w)) (h' : HasEnds S (botOf w') (topOf w')) : w = w' := by
  have key : ∀ {u u' : Perm (Fin (2 * n + 1))}, HasEnds S (botOf u) (topOf u) →
      HasEnds S (botOf u') (topOf u') → ∀ x, (u⁻¹ x : ℕ) % 2 = 0 → (u'⁻¹ x : ℕ) % 2 = 0 := by
    intro u u' h h' x hx
    obtain ⟨v, hv, h1, h2, -, -⟩ := exists_mem_ends h ⟨(u⁻¹ x : ℕ) / 2, by omega⟩
    have hb : botOf u ⟨(u⁻¹ x : ℕ) / 2, by omega⟩ = x := by
      rw [botOf, show (⟨2 * ((u⁻¹ x : ℕ) / 2), by omega⟩ : Fin (2 * n + 1)) = u⁻¹ x from
        Fin.ext (by simp only; omega), Perm.inv_def, Equiv.apply_symm_apply]
    rw [hb] at h1 h2
    obtain ⟨j, hj⟩ := h'.exists_bot (botOf_injective u') (botOf_lt u') hv
      (nonZeroDivisors.ne_zero (h2 x rfl)) fun k hk => h1 k hk
    rw [show u'⁻¹ x = ⟨2 * j, by omega⟩ by rw [Perm.inv_eq_iff_eq]; exact Fin.ext hj.symm]
    simp
  exact hw.eq_of_even hw' fun x => ⟨key h h' x, key h' h x⟩

/-- **Theorem 4.5, second part, in coordinates**: the orbit cells of two efficient permutations are
disjoint. -/
theorem eq_of_map_evalWord_eq {l l' : List (Fin (2 * n))} {w w' : Perm (Fin (2 * n + 1))}
    (hl : IsReduced l w) (hl' : IsReduced l' w') (hw : IsEfficient w) (hw' : IsEfficient w')
    {a : Fin l.length → K} {a' : Fin l'.length → K} (ha : ∀ k, a k ∈ K⁰) (ha' : ∀ k, a' k ∈ K⁰)
    (h : (evenSpan K n).map (evalWord (coordExp K (2 * n)) l a)
      = (evenSpan K n).map (evalWord (coordExp K (2 * n)) l' a')) : w = w' :=
  HasEnds.efficient_unique hw hw' (hasEnds_evalWord hl hw a ha) (h ▸ hasEnds_evalWord hl' hw' a' ha')

omit [Nontrivial K] in
/-- **Theorem 4.5, first part, in coordinates**: the parameters of a reduced word of an efficient
permutation are determined by the orbit element. -/
theorem map_evalWord_injective {l : List (Fin (2 * n))} {w : Perm (Fin (2 * n + 1))}
    (hl : IsReduced l w) : IsEfficient w → ∀ {a a' : Fin l.length → K}, (∀ k, a k ∈ K⁰) →
      (∀ k, a' k ∈ K⁰) → (evenSpan K n).map (evalWord (coordExp K (2 * n)) l a)
        = (evenSpan K n).map (evalWord (coordExp K (2 * n)) l a') → a = a' := by
  induction hl with
  | nil => exact fun _ _ _ _ _ _ => funext fun k => k.elim0
  | @cons i l w hl hi ih =>
    intro he a a' ha ha' h
    have hw := he.of_adj_mul hi
    have hS := hasEnds_evalWord hl hw _ fun k => ha k.succ
    have hS' := hasEnds_evalWord hl hw _ fun k => ha' k.succ
    simp only [evalWord] at h
    set b := a ⟨0, Nat.succ_pos _⟩
    set b' := a' ⟨0, Nat.succ_pos _⟩
    set S := (evenSpan K n).map (evalWord (coordExp K (2 * n)) l fun k => a k.succ)
    set S' := (evenSpan K n).map (evalWord (coordExp K (2 * n)) l fun k => a' k.succ)
    have hadd : ∀ c c' : K, coordExp K (2 * n) i c * coordExp K (2 * n) i c'
        = coordExp K (2 * n) i (c + c') := (symplectic_theorem_4_1 _ isPath_coord).1 i
    have hact : ∀ (c c' : K) (T : Submodule K (Fin (2 * n + 1) → K)),
        (T.map (coordExp K (2 * n) i c')).map (coordExp K (2 * n) i c)
          = T.map (coordExp K (2 * n) i (c + c')) := fun c c' T => by
      rw [← Submodule.map_comp, ← hadd]; rfl
    have hz : coordExp K (2 * n) i 0 = 1 := by rw [coordExp, expGen_eq, zero_smul, add_zero]
    have h1 : S.map (coordExp K (2 * n) i (b - b')) = S' := by
      rw [Module.End.mul_eq_comp, Module.End.mul_eq_comp, Submodule.map_comp, Submodule.map_comp] at h
      have h2 := congrArg (Submodule.map (coordExp K (2 * n) i (-b'))) h
      rw [hact, hact, neg_add_cancel, hz, Module.End.one_eq_id, Submodule.map_id,
        neg_add_eq_sub] at h2
      exact h2
    -- the vector with last coordinate at `i - 1`
    have hp := (he.parity hi).1
    let j : Fin (n + 1) := ⟨(w⁻¹ i.castSucc : ℕ) / 2, by omega⟩
    have hj : topOf w j = i := by
      have h3 : 2 * (j : ℕ) + 1 = (w⁻¹ i.castSucc : ℕ) := by simp only [j]; omega
      rw [topOf, dif_pos (by omega), show (⟨2 * j + 1, by omega⟩ : Fin (2 * n + 1)) = w⁻¹ i.castSucc
        from Fin.ext h3, Perm.inv_def, Equiv.apply_symm_apply]; rfl
    have hi0 : 0 < (i : ℕ) := hj ▸ (Nat.zero_le _).trans_lt (hw.botOf_lt_topOf j)
    obtain ⟨v, hv, -, -, h3, h4⟩ := exists_mem_ends hS j
    rw [hj] at h3 h4
    have hd : b - b' = 0 := by
      by_contra hne
      have hv' : coordExp K (2 * n) i (b - b') v ∈ S' := h1 ▸ Submodule.mem_map_of_mem hv
      obtain ⟨j', hj'⟩ := hS'.exists_top (topOf_injective w)
        (fun j => ⟨(Nat.zero_le _).trans_lt (hw.botOf_lt_topOf j), topOf_le w j⟩) hv'
        (a := i.castSucc) (fun h0 => by
          rw [coordExp_self_of_right i _ v h3 hi0.ne', neg_eq_zero, mul_assoc] at h0
          exact hne ((mul_right_mem_nonZeroDivisors_eq_zero_iff (mul_mem
            (isUnit_one.neg.pow _).mem_nonZeroDivisors (h4 _ (by simp only; omega)))).mp h0))
        fun k hk => by
          have hk' : (i : ℕ) < k := hk
          rw [coordExp_of_ne _ _ _ (by omega), h3 k (by omega)]
      exact he.topOf_ne hi j' hj'
    refine fin_cons_eta l i (sub_eq_zero.mp hd) (ih hw (fun k => ha _) (fun k => ha' _) ?_)
    rw [hd, hz, Module.End.one_eq_id, Submodule.map_id] at h1
    exact h1

end Efficient

end MathlibExt.Electrical.Cells
