import QOU.Observations.QCltMarkovTopWindow

/-!
# The joint moment of a pair word at `ε = 1/δ`

Setting as in `QCltMarkovTopWindow`: `T : MarkovTower δ ε`, `X_i = e_i − ε`, and
`M T N l = τ_N(X_{l₁} ⋯ X_{l_r})`. A *pair word* on `Fin (m + 1)` is a word in which every
index occurs exactly twice; its letters are the endpoints of `m + 1` chords, and the chords of
`i` and `i + 1` *cross* when their letters interleave (`crosses`).

## Main results

* `M_top_chord`: **removing the top chord.** At `δ ε = 1`, if the top index `t` occurs twice
  in `w` and its neighbour `s = t − 1` twice or not at all, then
  `M(w) = (β − χ) · M(w without t)` with `β = 1 − ε²` and `χ = 1` if the chords of `s` and `t`
  cross, `0` otherwise.
* `M_pair`: **the pair-word moment formula.** For a pair word `w` on `Fin (m + 1)`,
  `τ(X_w) = β ∏_{i < m} (β − χ_i(w))`, `χ_i(w) = 1` iff the chords of `i` and `i + 1` cross.

## Route

No conditional expectation is needed. Rotate `w` cyclically to `t · v · t · a` with `v, a`
free of `t`. If `v` contains no `s` or both `s`, one of `X_v`, `X_a` has letters at distance
`≥ 2` from `t` and commutes with `X_t`, and `τ(ι(x) X_t²) = β τ(x)` (`tau_incl_mul_top_sq`).
If `v` contains one `s`, the letters around it commute with `X_t` and the middle collapses:
`e_t X_s e_t = (1 − δε) e_t = 0`, so `X_t X_s X_t = −ε(e_t X_s + X_s e_t) + ε² X_s`, and the
Markov property gives `−ε² τ`. Induction on the number of chords finishes.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovTopWindow

open Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantSlopeSharp

/-! ## List lemmas -/

section Lists

variable {α : Type*} [DecidableEq α]

/-- Split a list at the first occurrence of `a`. -/
theorem split_first (a : α) : ∀ l : List α, a ∈ l → ∃ u r, l = u ++ a :: r ∧ a ∉ u
  | [], h => absurd h (List.not_mem_nil)
  | b :: l, h => by
    by_cases hb : b = a
    · exact ⟨[], l, by simp [hb], List.not_mem_nil⟩
    · have hl : a ∈ l := by
        rcases List.mem_cons.mp h with h | h
        · exact absurd h.symm hb
        · exact h
      obtain ⟨u, r, rfl, hu⟩ := split_first a l hl
      exact ⟨b :: u, r, rfl, by simp [Ne.symm hb, hu]⟩

/-- On a list free of `t`, filtering for `s` or `t` keeps the copies of `s`. -/
theorem filter_or_eq_replicate (s t : α) (l : List α) (ht : t ∉ l) :
    l.filter (fun x => decide (x = s) || decide (x = t)) = List.replicate (l.count s) s := by
  rw [← List.filter_eq]
  refine List.filter_congr (fun x hx => ?_)
  have : x ≠ t := fun h => ht (h ▸ hx)
  simp [this]

/-- **The crossing criterion.** In `u t v t z` with `t` only at the two marked places and `s`
occurring twice, the chords of `s` and `t` cross iff `v` contains exactly one `s`. -/
theorem crosses_iff_aux (s t : α) (hst : s ≠ t) (u v z : List α) (hu : t ∉ u) (hv : t ∉ v)
    (hz : t ∉ z) (hs : u.count s + v.count s + z.count s = 2) :
    ((u ++ t :: (v ++ t :: z)).filter (fun x => decide (x = s) || decide (x = t))
        == [s, t, s, t] ||
      (u ++ t :: (v ++ t :: z)).filter (fun x => decide (x = s) || decide (x = t))
        == [t, s, t, s]) = decide (v.count s = 1) := by
  rw [List.filter_append, List.filter_cons, List.filter_append, List.filter_cons,
    filter_or_eq_replicate s t u hu, filter_or_eq_replicate s t v hv,
    filter_or_eq_replicate s t z hz]
  have hts : t ≠ s := Ne.symm hst
  simp only [decide_true, Bool.or_true, if_true]
  generalize u.count s = a at hs
  generalize v.count s = b at hs
  generalize z.count s = c at hs
  have ha : a ≤ 2 := by omega
  have hb : b ≤ 2 := by omega
  have hc : c ≤ 2 := by omega
  interval_cases a <;> interval_cases b <;> interval_cases c <;>
    first | omega | simp [List.replicate, hst, hts]

end Lists

/-! ## Crossing under maps and filters -/

theorem crosses_map {k n : ℕ} (f : Fin k → Fin n) (hf : Function.Injective f)
    (l : List (Fin k)) (a b : Fin k) : crosses (l.map f) (f a) (f b) = crosses l a b := by
  simp only [crosses]
  rw [List.filter_map]
  have hp : ((fun x => decide (x = f a) || decide (x = f b)) ∘ f)
      = (fun x => decide (x = a) || decide (x = b)) := by
    funext x; simp [hf.eq_iff]
  rw [hp]
  set L := l.filter (fun x => decide (x = a) || decide (x = b))
  have h1 : (L.map f == [f a, f b, f a, f b]) = (L == [a, b, a, b]) := by
    rw [show [f a, f b, f a, f b] = [a, b, a, b].map f from rfl, Bool.eq_iff_iff, beq_iff_eq,
      beq_iff_eq]
    exact (List.map_injective_iff.mpr hf).eq_iff
  have h2 : (L.map f == [f b, f a, f b, f a]) = (L == [b, a, b, a]) := by
    rw [show [f b, f a, f b, f a] = [b, a, b, a].map f from rfl, Bool.eq_iff_iff, beq_iff_eq,
      beq_iff_eq]
    exact (List.map_injective_iff.mpr hf).eq_iff
  rw [h1, h2]

theorem crosses_filter {k : ℕ} (p : Fin k → Bool) (l : List (Fin k)) (a b : Fin k)
    (ha : p a = true) (hb : p b = true) : crosses (l.filter p) a b = crosses l a b := by
  simp only [crosses]
  rw [List.filter_filter]
  have : l.filter (fun x => (decide (x = a) || decide (x = b)) && p x)
      = l.filter (fun x => decide (x = a) || decide (x = b)) := by
    refine List.filter_congr (fun x _ => ?_)
    by_cases h1 : x = a
    · subst h1; simp [ha]
    · by_cases h2 : x = b
      · subst h2; simp [hb]
      · simp [h1, h2]
  rw [this]

/-! ## Algebra at the top of the tower -/

section Tower

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- A word free of the top index is the inclusion of a word one level down. -/
theorem lower_prod (n : ℕ) : ∀ l : List (Fin (n + 1)), (∀ x ∈ l, x ≠ Fin.last n) →
    ∃ y : TLFin K δ n, (l.map (X (δ := δ) ε)).prod = incl δ n y
  | [], _ => ⟨1, by simp⟩
  | b :: l, h => by
    obtain ⟨y, hy⟩ := lower_prod n l (fun x hx => h x (List.mem_cons_of_mem _ hx))
    have hb := h b (List.mem_cons_self ..)
    refine ⟨X ε (b.castPred hb) * y, ?_⟩
    rw [List.map_cons, List.prod_cons, hy, map_mul, incl_X, Fin.castSucc_castPred]

/-- A word at index distance `≥ 2` from the top commutes with `X_top`. -/
theorem commute_prod_top (n : ℕ) (l : List (Fin (n + 1))) (h : ∀ x ∈ l, x.val + 2 ≤ n) :
    Commute (l.map (X (δ := δ) ε)).prod (X ε (Fin.last n)) :=
  Commute.list_prod_left _ _ (fun z hz => by
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
    exact commute_X x _ (by simpa using h x hx))

/-- Non-crossing top chord, left factor commuting: `τ(X_t ι(p) X_t ι(q)) = β τ(p q)`. -/
theorem tau_top_comm_left (n : ℕ) (p q : TLFin K δ n)
    (hp : Commute (incl δ n p) (X ε (Fin.last n))) :
    T.τ (n + 1) (X ε (Fin.last n) * (incl δ n p * (X ε (Fin.last n) * incl δ n q)))
      = (δ * ε - ε ^ 2) * T.τ n (p * q) := by
  have h : X ε (Fin.last n) * (incl δ n p * (X ε (Fin.last n) * incl δ n q))
      = incl δ n p * (X (δ := δ) ε (Fin.last n) * X ε (Fin.last n)) * incl δ n q := by
    rw [← mul_assoc (X ε (Fin.last n)) (incl δ n p), ← hp.eq]; simp only [mul_assoc]
  rw [h, T.tr_comm, ← mul_assoc, ← map_mul, tau_incl_mul_top_sq, T.tr_comm]

/-- Non-crossing top chord, right factor commuting: `τ(X_t ι(p) X_t ι(q)) = β τ(p q)`. -/
theorem tau_top_comm_right (n : ℕ) (p q : TLFin K δ n)
    (hq : Commute (incl δ n q) (X ε (Fin.last n))) :
    T.τ (n + 1) (X ε (Fin.last n) * (incl δ n p * (X ε (Fin.last n) * incl δ n q)))
      = (δ * ε - ε ^ 2) * T.τ n (p * q) := by
  have h : X ε (Fin.last n) * (incl δ n p * (X ε (Fin.last n) * incl δ n q))
      = X (δ := δ) ε (Fin.last n) * (incl δ n (p * q) * X ε (Fin.last n)) := by
    rw [← hq.eq, map_mul]; simp only [mul_assoc]
  rw [h, T.tr_comm, mul_assoc, tau_incl_mul_top_sq]

/-- `X_t X_s X_t = −ε(e_t X_s + X_s e_t) + ε² X_s` for adjacent `s = t − 1`, at `δε = 1`. -/
theorem X_top_sandwich (hε : δ * ε = 1) (m : ℕ) :
    X (δ := δ) ε (Fin.last (m + 1)) * X ε (Fin.last m).castSucc * X ε (Fin.last (m + 1))
      = -ε • (gen (Fin.last (m + 1)) * X ε (Fin.last m).castSucc
          + X ε (Fin.last m).castSucc * gen (δ := δ) (Fin.last (m + 1)))
        + ε ^ 2 • X ε (Fin.last m).castSucc := by
  have h1 : gen (δ := δ) (Fin.last (m + 1)) * gen (Fin.last m).castSucc
      * gen (Fin.last (m + 1)) = gen (Fin.last (m + 1)) := e_adjacent_fin (Or.inr (by simp))
  have h2 : gen (δ := δ) (Fin.last (m + 1)) * gen (Fin.last (m + 1))
      = δ • gen (Fin.last (m + 1)) := e_sq' δ _
  have key : X (δ := δ) ε (Fin.last (m + 1)) * X ε (Fin.last m).castSucc
        * X ε (Fin.last (m + 1))
      = -ε • (gen (Fin.last (m + 1)) * X ε (Fin.last m).castSucc
          + X ε (Fin.last m).castSucc * gen (δ := δ) (Fin.last (m + 1)))
        + ε ^ 2 • X ε (Fin.last m).castSucc + (1 - δ * ε) • gen (δ := δ) (Fin.last (m + 1)) := by
    simp only [X, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
      mul_smul_comm, one_mul, mul_one]
    rw [h1, h2]
    module
  rw [key, hε, sub_self, zero_smul, add_zero]

/-- `τ(X_t X_s X_t ι(b)) = −ε² τ(X_s b)` at `δε = 1`. -/
theorem tau_sandwich_incl (hε : δ * ε = 1) (m : ℕ) (b : TLFin K δ (m + 1)) :
    T.τ (m + 2) (X (δ := δ) ε (Fin.last (m + 1)) * X ε (Fin.last m).castSucc
        * X ε (Fin.last (m + 1)) * incl δ (m + 1) b)
      = -ε ^ 2 * T.τ (m + 1) (X ε (Fin.last m) * b) := by
  have hs : X (δ := δ) ε (Fin.last m).castSucc = incl δ (m + 1) (X ε (Fin.last m)) :=
    (incl_X _ _).symm
  rw [X_top_sandwich hε, hs]
  have hm1 : T.τ (m + 2) (gen (Fin.last (m + 1)) * incl δ (m + 1) (X ε (Fin.last m))
      * incl δ (m + 1) b) = ε * T.τ (m + 1) (X ε (Fin.last m) * b) := by
    rw [mul_assoc, ← map_mul, T.tr_comm]; exact T.tr_markov _ _
  have hm2 : T.τ (m + 2) (incl δ (m + 1) (X ε (Fin.last m)) * gen (Fin.last (m + 1))
      * incl δ (m + 1) b) = ε * T.τ (m + 1) (X ε (Fin.last m) * b) := by
    rw [T.tr_comm, ← mul_assoc, ← map_mul, T.tr_markov, T.tr_comm]
  have hm3 : T.τ (m + 2) (incl δ (m + 1) (X ε (Fin.last m)) * incl δ (m + 1) b)
      = T.τ (m + 1) (X ε (Fin.last m) * b) := by
    rw [← map_mul, T.tr_incl]
  rw [add_mul, smul_mul_assoc, smul_mul_assoc, add_mul, map_add, map_smul, map_smul,
    map_add, hm1, hm2, hm3, smul_eq_mul, smul_eq_mul]
  ring

/-- Crossing top chord: `τ(X_t P₁ X_s P₂ X_t Q) = −ε² τ(P₁ X_s P₂ Q)`. -/
theorem tau_top_cross (hε : δ * ε = 1) (m : ℕ) (p₁ p₂ q : TLFin K δ (m + 1))
    (h₁ : Commute (incl δ (m + 1) p₁) (X ε (Fin.last (m + 1))))
    (h₂ : Commute (incl δ (m + 1) p₂) (X ε (Fin.last (m + 1)))) :
    T.τ (m + 2) (X (δ := δ) ε (Fin.last (m + 1)) * (incl δ (m + 1) p₁
        * (X ε (Fin.last m).castSucc * (incl δ (m + 1) p₂
          * (X ε (Fin.last (m + 1)) * incl δ (m + 1) q)))))
      = -ε ^ 2 * T.τ (m + 2) (incl δ (m + 1) p₁ * (X ε (Fin.last m).castSucc
          * (incl δ (m + 1) p₂ * incl δ (m + 1) q))) := by
  set Xt := X (δ := δ) ε (Fin.last (m + 1))
  set Xs := X (δ := δ) ε (Fin.last m).castSucc
  set P₁ := incl δ (m + 1) p₁
  set P₂ := incl δ (m + 1) p₂
  set Q := incl δ (m + 1) q
  have hl : Xt * (P₁ * (Xs * (P₂ * (Xt * Q)))) = P₁ * (Xt * Xs * Xt * (P₂ * Q)) := by
    rw [← mul_assoc Xt P₁, ← h₁.eq, mul_assoc P₁, ← mul_assoc P₂ Xt, h₂.eq]
    simp only [mul_assoc]
  have hb : P₂ * Q * P₁ = incl δ (m + 1) (p₂ * q * p₁) := by simp [P₁, P₂, Q, map_mul]
  have hs : Xs = incl δ (m + 1) (X ε (Fin.last m)) := (incl_X _ _).symm
  have lhs : T.τ (m + 2) (Xt * (P₁ * (Xs * (P₂ * (Xt * Q)))))
      = T.τ (m + 2) (Xt * Xs * Xt * incl δ (m + 1) (p₂ * q * p₁)) := by
    rw [hl, T.tr_comm, ← hb]; simp only [mul_assoc]
  have rhs : T.τ (m + 2) (P₁ * (Xs * (P₂ * Q)))
      = T.τ (m + 1) (X ε (Fin.last m) * (p₂ * q * p₁)) := by
    rw [T.tr_comm, hs, ← T.tr_incl (m + 1) (X ε (Fin.last m) * (p₂ * q * p₁))]
    simp only [P₁, P₂, Q, map_mul, mul_assoc]
  rw [lhs, rhs, tau_sandwich_incl T hε]

/-- In `u t v t z`, the chords of `s` and `t` cross iff `v` has exactly one `s`. -/
theorem crosses_split {k : ℕ} (s t : Fin k) (hst : s ≠ t) (u v z : List (Fin k)) (hu : t ∉ u)
    (hv : t ∉ v) (hz : t ∉ z) (hs : u.count s + v.count s + z.count s = 2) :
    crosses (u ++ t :: (v ++ t :: z)) s t = decide (v.count s = 1) := by
  simp only [crosses]
  exact crosses_iff_aux s t hst u v z hu hv hz hs

/-- Crossing chords are present: `crosses l a b → a ∈ l`. -/
theorem mem_of_crosses {k : ℕ} {l : List (Fin k)} {a b : Fin k} (h : crosses l a b = true) :
    a ∈ l := by
  simp only [crosses, Bool.or_eq_true, beq_iff_eq] at h
  rcases h with h | h
  · have : a ∈ l.filter (fun x => decide (x = a) || decide (x = b)) := by rw [h]; simp
    exact List.mem_of_mem_filter this
  · have : a ∈ l.filter (fun x => decide (x = a) || decide (x = b)) := by rw [h]; simp
    exact List.mem_of_mem_filter this

theorem crosses_of_not_mem {k : ℕ} {l : List (Fin k)} {a : Fin k} (b : Fin k) (h : a ∉ l) :
    crosses l a b = false := by
  cases hc : crosses l a b
  · rfl
  · exact absurd (mem_of_crosses hc) h

theorem filter_ne_of_not_mem {k : ℕ} (t : Fin k) (l : List (Fin k)) (h : t ∉ l) :
    l.filter (fun x => decide (x ≠ t)) = l :=
  List.filter_eq_self.mpr (fun x hx => by
    simp only [ne_eq, decide_eq_true_eq]; rintro rfl; exact h hx)

/-- **Removing the top chord.** At `δε = 1`, if the top index `t` occurs twice in `w` and
`s = t − 1` occurs twice or not at all, then `M(w) = (β − χ) M(w ∖ t)`, `β = 1 − ε²`,
`χ = 1` iff the chords cross. -/
theorem M_top_chord (hε : δ * ε = 1) (m : ℕ) (w : List (Fin (m + 2)))
    (ht : w.count (Fin.last (m + 1)) = 2)
    (hs : w.count (Fin.last m).castSucc = 0 ∨ w.count (Fin.last m).castSucc = 2) :
    M T (m + 2) w = (1 - ε ^ 2 -
        if crosses w (Fin.last m).castSucc (Fin.last (m + 1)) then 1 else 0)
      * M T (m + 2) (w.filter (fun x => decide (x ≠ Fin.last (m + 1)))) := by
  set t := Fin.last (m + 1) with ht_def
  set s := (Fin.last m).castSucc with hs_def
  have hst : s ≠ t := by simp [s, t, Fin.ext_iff]
  have hts : t ≠ s := Ne.symm hst
  obtain ⟨u, r, rfl, hu⟩ := split_first t w (List.count_pos_iff.mp (by omega))
  have hr : r.count t = 1 := by
    simp only [List.count_append, List.count_cons_self, List.count_eq_zero.mpr hu] at ht
    omega
  obtain ⟨v, z, rfl, hv⟩ := split_first t r (List.count_pos_iff.mp (by omega))
  have hz : t ∉ z := by
    intro h
    have := List.count_pos_iff.mpr h
    simp only [List.count_append, List.count_cons_self, List.count_eq_zero.mpr hv] at hr
    omega
  have hcnt : u.count s + v.count s + z.count s = 0 ∨ u.count s + v.count s + z.count s = 2 := by
    simp only [List.count_append, List.count_cons, beq_iff_eq, hts, if_false,
      add_zero] at hs
    omega
  have hcr : crosses (u ++ t :: (v ++ t :: z)) s t = decide (v.count s = 1) := by
    rcases hcnt with h | h
    · rw [crosses_of_not_mem t (fun hm => by
        have := List.count_pos_iff.mpr hm
        simp only [List.count_append, List.count_cons, beq_iff_eq, hts, if_false,
          add_zero] at this
        omega)]
      simp only [show v.count s = 0 by omega]; rfl
    · exact crosses_split s t hst u v z hu hv hz h
  rw [hcr]
  have hf : (u ++ t :: (v ++ t :: z)).filter (fun x => decide (x ≠ t)) = u ++ (v ++ z) := by
    rw [List.filter_append, List.filter_cons_of_neg (by simp), List.filter_append,
      List.filter_cons_of_neg (by simp), filter_ne_of_not_mem t u hu,
      filter_ne_of_not_mem t v hv, filter_ne_of_not_mem t z hz]
  rw [hf, M_append_comm, M_append_comm T _ u]
  simp only [List.append_assoc, List.cons_append]
  have hzu : t ∉ z ++ u := by simp [hz, hu]
  obtain ⟨q, hq⟩ := lower_prod (δ := δ) (ε := ε) (m + 1)
      (z ++ u) (fun x hx h => hzu (by subst h; exact hx))
  have hq' : (z.map (X (δ := δ) ε)).prod * (u.map (X (δ := δ) ε)).prod = incl δ (m + 1) q := by
    rw [← List.prod_append, ← List.map_append]; exact hq
  have hlo : ∀ l : List (Fin (m + 2)), s ∉ l → t ∉ l → ∀ x ∈ l, x.val + 2 ≤ m + 1 :=
    fun l hs' ht' x hx => by
      have h1 : x ≠ s := fun h => hs' (h ▸ hx)
      have h2 : x ≠ t := fun h => ht' (h ▸ hx)
      have := x.isLt
      simp only [ne_eq, Fin.ext_iff, s, t, Fin.coe_castSucc, Fin.val_last] at h1 h2
      omega
  have hv2 : v.count s ≤ 2 := by omega
  rcases (show v.count s = 0 ∨ v.count s = 1 ∨ v.count s = 2 by omega) with h0 | h1 | h2
  · -- no `s` inside the top chord
    obtain ⟨pv, hpv⟩ := lower_prod (δ := δ) (ε := ε) (m + 1)
      v (fun x hx h => hv (by subst h; exact hx))
    have hc := commute_prod_top (δ := δ) (ε := ε) (m + 1) v
      (hlo v (List.count_eq_zero.mp h0) hv)
    rw [hpv] at hc
    have e := tau_top_comm_left T (m + 1) pv q hc
    simp only [M, List.map_cons, List.prod_cons, List.map_append, List.prod_append, hpv, hq']
    refine Eq.trans e ?_
    rw [← map_mul, T.tr_incl, h0, hε]
    simp
  · -- one `s` inside: the chords cross
    obtain ⟨v₁, v₂, rfl, hv₁⟩ := split_first s v (List.count_pos_iff.mp (by omega))
    have hv₂ : s ∉ v₂ := by
      intro h
      have := List.count_pos_iff.mpr h
      simp only [List.count_append, List.count_cons_self, List.count_eq_zero.mpr hv₁] at h1
      omega
    have hv₁t : t ∉ v₁ := fun h => hv (by simp [h])
    have hv₂t : t ∉ v₂ := fun h => hv (by simp [h])
    obtain ⟨p₁, hp₁⟩ := lower_prod (δ := δ) (ε := ε) (m + 1)
      v₁ (fun x hx h => hv₁t (by subst h; exact hx))
    obtain ⟨p₂, hp₂⟩ := lower_prod (δ := δ) (ε := ε) (m + 1)
      v₂ (fun x hx h => hv₂t (by subst h; exact hx))
    have hc₁ := commute_prod_top (δ := δ) (ε := ε) (m + 1) v₁ (hlo v₁ hv₁ hv₁t)
    have hc₂ := commute_prod_top (δ := δ) (ε := ε) (m + 1) v₂ (hlo v₂ hv₂ hv₂t)
    rw [hp₁] at hc₁
    rw [hp₂] at hc₂
    have e := tau_top_cross T hε m p₁ p₂ q hc₁ hc₂
    simp only [M, List.map_cons, List.prod_cons, List.map_append, List.prod_append, hp₁, hp₂,
      mul_assoc]
    rw [hq']
    refine Eq.trans e ?_
    rw [h1]
    simp only [decide_true, if_true]
    rw [show (1 : K) - ε ^ 2 - 1 = -ε ^ 2 by ring]
  · -- both `s` inside: the right factor commutes
    have h0 : (z ++ u).count s = 0 := by simp only [List.count_append]; omega
    obtain ⟨pv, hpv⟩ := lower_prod (δ := δ) (ε := ε) (m + 1)
      v (fun x hx h => hv (by subst h; exact hx))
    have hc := commute_prod_top (δ := δ) (ε := ε) (m + 1) (z ++ u)
      (hlo (z ++ u) (List.count_eq_zero.mp h0) hzu)
    rw [hq] at hc
    have e := tau_top_comm_right T (m + 1) pv q hc
    simp only [M, List.map_cons, List.prod_cons, List.map_append, List.prod_append, hpv, hq']
    refine Eq.trans e ?_
    rw [← map_mul, T.tr_incl, h2, hε]
    simp

/-- **The pair-word moment formula.** At `δε = 1`, with `β = 1 − ε²`, for a pair word `w` on
`Fin (m + 1)`: `τ(X_w) = β ∏_{i < m} (β − χ_i(w))`, where `χ_i(w) = 1` iff the chords of `i` and
`i + 1` cross. -/
theorem M_pair (hε : δ * ε = 1) : ∀ (m : ℕ) (w : List (Fin (m + 1))), (∀ i, w.count i = 2) →
    M T (m + 1) w = (1 - ε ^ 2) *
      ∏ i : Fin m, (1 - ε ^ 2 - if crosses w i.castSucc i.succ then 1 else 0)
  | 0, w, hw => by
    have hlen : w.length = 2 := by rw [← sum_count_eq_length]; simp [hw]
    obtain ⟨a, b, rfl⟩ := List.length_eq_two.mp hlen
    obtain rfl : a = 0 := Fin.ext (by have := a.isLt; simp only [Fin.val_zero]; omega)
    obtain rfl : b = 0 := Fin.ext (by have := b.isLt; simp only [Fin.val_zero]; omega)
    simp only [M, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
      tau_X_sq, hε, Finset.univ_eq_empty, Finset.prod_empty]
  | m + 1, w, hw => by
    rw [M_top_chord T hε m w (hw _) (Or.inr (hw _))]
    set t := Fin.last (m + 1)
    obtain ⟨w', hw'⟩ := exists_map_eq Fin.castSucc (w.filter (fun x => decide (x ≠ t)))
      (fun x hx => ⟨x.castPred (by simpa using (List.mem_filter.mp hx).2),
        Fin.castSucc_castPred _ _⟩)
    have hc : ∀ i : Fin (m + 1), w'.count i = 2 := fun i => by
      rw [← List.count_map_of_injective _ _ (Fin.castSucc_injective _), hw',
        List.count_filter (by simp [t, Fin.castSucc_lt_last i |>.ne]), hw]
    have hx : ∀ a b : Fin (m + 1), crosses w' a b = crosses w a.castSucc b.castSucc :=
      fun a b => by
        rw [← crosses_map Fin.castSucc (Fin.castSucc_injective _), hw',
          crosses_filter _ _ _ _ (by simp [t, Fin.castSucc_lt_last a |>.ne])
            (by simp [t, Fin.castSucc_lt_last b |>.ne])]
    rw [← hw', M_castSucc, M_pair hε m w' hc, Fin.prod_univ_castSucc, Fin.succ_last]
    simp only [hx, Fin.succ_castSucc]
    ring

end Tower

end QOU.Observations.QCltMarkovTopWindow
