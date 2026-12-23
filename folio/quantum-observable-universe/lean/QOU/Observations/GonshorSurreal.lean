import MathlibExt.SurrealNumbers.SignExpansion
import MathlibExt.SurrealNumbers.Dyadic
import QOU.Observations.HoefsmitBridge

/-!
# The value of a finite sign word is its surreal number

`gonshor w : ℚ` is computed by a walk on the rational numbers. Here it is proved that this number,
in the field of surreal numbers, is the value of the sign expansion `w`:

* `birthday_gonshor`: `gonshor w` is born on day `|w|`;
* `gonshor_bijective_dyadic`: `w ↦ gonshor w` is a bijection onto the dyadic rationals `m / 2ᵏ`;
* `birthday_half_add_le`: for numbers `x`, `y` with a finite birthday, the midpoint `(x + y) / 2`
  is born by day `b(x) + b(y) + 1`;
* `birthday_hoefsmitGonshor`: the number of a standard tableau with at most two rows and `n` boxes
  is born on day `n - 1`.

The proof follows the walk. After the word `w` the current value is the value of the expansion `w`,
its lower bound is the largest earlier value on the left and its upper bound is the least earlier
value on the right. A step without a bound on its side adds `±1`, which is the cut `{N | }` or
`{ | -N}`; every other step goes to the midpoint of two neighbours `a / 2ᵏ`, `(a + 1) / 2ᵏ`.

-- Ref: [gonshor1986] Ch. 2 and Theorem 4.2; [conway1976] Theorem 12.
-/

set_option autoImplicit false

open Ordinal MathlibExt.SurrealNumbers

universe u

namespace QOU.AppendixSurreals

/-- The signs of a finite word as a function on the ordinals (`-` after its end). -/
noncomputable def wordSign (w : List Sign) (β : Ordinal.{u}) : Bool :=
  open Classical in decide (∃ n : ℕ, β = n ∧ w[n]? = some Sign.plus)

@[simp] theorem wordSign_natCast (w : List Sign) (n : ℕ) :
    wordSign w (n : Ordinal.{u}) = true ↔ w[n]? = some Sign.plus := by
  simp only [wordSign, decide_eq_true_eq]
  exact ⟨fun ⟨m, hm, h⟩ => by rwa [Nat.cast_inj.1 hm], fun h => ⟨n, rfl, h⟩⟩

theorem wordSign_append (w : List Sign) (s : Sign) {n : ℕ} (h : n < w.length) :
    wordSign (w ++ [s]) (n : Ordinal.{u}) = wordSign w n := by
  rw [Bool.eq_iff_iff, wordSign_natCast, wordSign_natCast, List.getElem?_append_left h]

theorem wordSign_append_length (w : List Sign) (s : Sign) :
    wordSign (w ++ [s]) (w.length : Ordinal.{u}) = true ↔ s = Sign.plus := by
  rw [wordSign_natCast]; simp

/-- The value of the first `n` signs of `w`. -/
noncomputable def wv (w : List Sign) (n : ℕ) : Surreal.{u} := value (wordSign w) n

theorem wv_append (w : List Sign) (s : Sign) {n : ℕ} (h : n ≤ w.length) :
    wv.{u} (w ++ [s]) n = wv w n := by
  refine value_congr fun β hβ => ?_
  obtain ⟨m, rfl⟩ := lt_omega0.1 (hβ.trans (nat_lt_omega0 n))
  exact wordSign_append w s ((Nat.cast_lt.1 hβ).trans_le h)

/-- The current value is the simplest number on the right side of all earlier values. -/
theorem wv_eq {ι κ : Type u} {w : List Sign} {n : ℕ} {x : Surreal.{u}} {L : ι → Surreal.{u}}
    {R : κ → Surreal.{u}} (h : IsCut x L R)
    (h₁ : ∀ i, ∃ k < n, wordSign w (k : Ordinal.{u}) = true ∧ L i ≤ wv w k)
    (h₂ : ∀ j, ∃ k < n, wordSign w (k : Ordinal.{u}) = false ∧ wv w k ≤ R j)
    (h₃ : ∀ k < n, wordSign w (k : Ordinal.{u}) = true → wv w k < x)
    (h₄ : ∀ k < n, wordSign w (k : Ordinal.{u}) = false → x < wv w k) : wv w n = x := by
  have nat : ∀ i : (n : Ordinal.{u}).toType, ∃ k < n, ix i = (k : Ordinal.{u}) := fun i => by
    obtain ⟨k, hk⟩ := lt_omega0.1 ((ix_lt i).trans (nat_lt_omega0 n))
    exact ⟨k, Nat.cast_lt.1 (hk ▸ ix_lt i), hk⟩
  refine (isCut_value (wordSign w) n).eq_of h (fun i => ?_) (fun i => ?_) (fun i => ?_) fun j => ?_
  · obtain ⟨k, hk, e⟩ := nat i.1
    rw [e]; exact h₃ k hk (e ▸ i.2)
  · obtain ⟨k, hk, e⟩ := nat i.1
    rw [e]; exact h₄ k hk (e ▸ i.2)
  · obtain ⟨k, hk, hs, hL⟩ := h₁ i
    exact hL.trans_lt (value_lt_of_true (Nat.cast_lt.2 hk) hs)
  · obtain ⟨k, hk, hs, hR⟩ := h₂ j
    exact (value_lt_of_false (Nat.cast_lt.2 hk) hs).trans_le hR

/-- What the walk knows after the word `w`. -/
structure Follows (w : List Sign) (st : GonshorState) : Prop where
  value : wv.{u} w w.length = st.value
  lo : st.hasLo = true → ∃ k < w.length, wordSign w (k : Ordinal.{u}) = true ∧ wv.{u} w k = st.lo
  hi : st.hasHi = true → ∃ k < w.length, wordSign w (k : Ordinal.{u}) = false ∧ wv.{u} w k = st.hi
  le_lo : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = true →
    st.hasLo = true ∧ wv.{u} w k ≤ st.lo
  hi_le : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = false →
    st.hasHi = true ∧ (st.hi : Surreal.{u}) ≤ wv w k
  /-- Without an upper bound the value is a natural number, one more than the lower bound. -/
  noHi : st.hasHi = false → ∃ N : ℕ, st.value = N ∧ (st.hasLo = false → N = 0) ∧
    (st.hasLo = true → st.lo = N - 1)
  noLo : st.hasLo = false → ∃ N : ℕ, st.value = -N ∧ (st.hasHi = false → N = 0) ∧
    (st.hasHi = true → st.hi = -N + 1)
  /-- With both bounds these are neighbours of some level, and the value is their midpoint. -/
  both : st.hasLo = true → st.hasHi = true → ∃ (a : ℤ) (k : ℕ), st.lo = a / 2 ^ k ∧
    st.hi = (a + 1) / 2 ^ k ∧ st.value = (2 * a + 1) / 2 ^ (k + 1)

theorem follows_nil : Follows.{u} [] GonshorState.init where
  value := by
    have := wv_eq.{u} (w := []) (n := 0) isCut_zero (fun i => i.elim) (fun i => i.elim)
      (fun k hk => absurd hk (Nat.not_lt_zero k)) (fun k hk => absurd hk (Nat.not_lt_zero k))
    simpa [GonshorState.init] using this
  lo := by simp [GonshorState.init]
  hi := by simp [GonshorState.init]
  le_lo := by simp
  hi_le := by simp
  noHi := fun _ => ⟨0, by simp [GonshorState.init], fun _ => rfl, by simp [GonshorState.init]⟩
  noLo := fun _ => ⟨0, by simp [GonshorState.init], fun _ => rfl, by simp [GonshorState.init]⟩
  both := by simp [GonshorState.init]

/-- One step `+` of the walk. -/
theorem Follows.plus {w : List Sign} {st : GonshorState} (h : Follows.{u} w st) :
    Follows.{u} (w ++ [Sign.plus]) (st.step Sign.plus) := by
  have hlen : (w ++ [Sign.plus]).length = w.length + 1 := by simp
  have old : ∀ k < w.length, wv.{u} (w ++ [Sign.plus]) k = wv w k := fun k hk =>
    wv_append w _ hk.le
  have olds : ∀ k < w.length, wordSign (w ++ [Sign.plus]) (k : Ordinal.{u}) = wordSign w k :=
    fun k hk => wordSign_append w _ hk
  have new : wv.{u} (w ++ [Sign.plus]) w.length = st.value := (wv_append w _ le_rfl).trans h.value
  have news : wordSign (w ++ [Sign.plus]) (w.length : Ordinal.{u}) = true :=
    (wordSign_append_length w _).2 rfl
  have below : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = true →
      wv.{u} w k < st.value := fun k hk hs => by
    rw [← h.value]; exact value_lt_of_true (Nat.cast_lt.2 hk) hs
  have above : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = false →
      (st.value : Surreal.{u}) < wv w k := fun k hk hs => by
    rw [← h.value]; exact value_lt_of_false (Nat.cast_lt.2 hk) hs
  -- the cut of the new value, from its two (or one) nearest options
  have cut : ∀ {κ : Type u} {x : ℚ} {R : κ → Surreal.{u}},
      IsCut (x : Surreal.{u}) (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u})) R →
      (∀ j, ∃ k < w.length, wordSign w (k : Ordinal.{u}) = false ∧ wv.{u} w k ≤ R j) →
      (∀ k < w.length, wordSign w (k : Ordinal.{u}) = false → (x : Surreal.{u}) < wv w k) →
      wv.{u} (w ++ [Sign.plus]) (w.length + 1) = x := fun {κ x R} hc hR hx => by
    refine wv_eq hc (fun _ => ⟨w.length, Nat.lt_succ_self _, news, new.ge⟩) (fun j => ?_)
      (fun k hk hs => ?_) fun k hk hs => ?_
    · obtain ⟨k, hk, hs, hle⟩ := hR j
      exact ⟨k, Nat.lt_succ_of_lt hk, by rw [olds k hk, hs], by rw [old k hk]; exact hle⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [old k hk]
        exact (below k hk (olds k hk ▸ hs)).trans (hc.left_lt ⟨⟩)
      · rw [new]; exact hc.left_lt ⟨⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [old k hk]; exact hx k hk (olds k hk ▸ hs)
      · simp [news] at hs
  have le_lo : ∀ k < w.length + 1, wordSign (w ++ [Sign.plus]) (k : Ordinal.{u}) = true →
      wv.{u} (w ++ [Sign.plus]) k ≤ st.value := fun k hk hs => by
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
    · rw [old k hk]; exact (below k hk (olds k hk ▸ hs)).le
    · exact new.le
  have hi_le : ∀ k < w.length + 1, wordSign (w ++ [Sign.plus]) (k : Ordinal.{u}) = false →
      st.hasHi = true ∧ (st.hi : Surreal.{u}) ≤ wv (w ++ [Sign.plus]) k := fun k hk hs => by
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
    · rw [old k hk]; exact h.hi_le k hk (olds k hk ▸ hs)
    · simp [news] at hs
  by_cases hhi : st.hasHi = true
  · -- to the midpoint of the value and the upper bound
    obtain ⟨a, k, hv, hh⟩ : ∃ (a : ℤ) (k : ℕ), st.value = a / 2 ^ k ∧ st.hi = (a + 1) / 2 ^ k := by
      by_cases hlo : st.hasLo = true
      · obtain ⟨a, k, -, h₂, h₃⟩ := h.both hlo hhi
        refine ⟨2 * a + 1, k + 1, by push_cast; exact h₃, ?_⟩
        rw [h₂, pow_succ]; push_cast; field_simp; ring
      · obtain ⟨N, h₁, -, h₃⟩ := h.noLo (by simpa using hlo)
        exact ⟨-N, 0, by simp [h₁], by simp [h₃ hhi]⟩
    have hmid : (st.value + st.hi) / 2 = (2 * a + 1) / 2 ^ (k + 1) := by
      rw [hv, hh, pow_succ]; field_simp; ring
    have hc : IsCut (((st.value + st.hi) / 2 : ℚ) : Surreal.{u})
        (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u}))
        (fun _ : PUnit.{u + 1} => (st.hi : Surreal.{u})) := by
      rw [hmid, hv, hh]; push_cast; exact isCut_midpoint k a
    have hst : st.step Sign.plus = ⟨(st.value + st.hi) / 2, st.value, st.hi, true, true⟩ := by
      simp [GonshorState.step, hhi]
    rw [hst]
    obtain ⟨j, hj, hjs, hjv⟩ := h.hi hhi
    refine ⟨?_, fun _ => ⟨w.length, by simp, news, new⟩, fun _ => ⟨j, by simp; omega, ?_, ?_⟩,
      ?_, ?_, by simp, by simp, fun _ _ => ⟨a, k, hv, hh, hmid⟩⟩
    · rw [hlen]
      exact cut hc (fun _ => ⟨j, hj, hjs, hjv.le⟩) fun k hk hs =>
        (hc.lt_right ⟨⟩).trans_le (h.hi_le k hk hs).2
    · rw [olds j hj, hjs]
    · rw [old j hj, hjv]
    · rw [hlen]; exact fun k hk hs => ⟨rfl, le_lo k hk hs⟩
    · rw [hlen]; exact fun k hk hs => ⟨rfl, (hi_le k hk hs).2⟩
  · -- one more than the value
    have hhi' : st.hasHi = false := by simpa using hhi
    obtain ⟨N, hv, -, -⟩ := h.noHi hhi'
    have none : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = true := fun k hk => by
      by_contra hs
      exact hhi (h.hi_le k hk (Bool.eq_false_of_not_eq_true hs)).1
    have hc : IsCut ((st.value + 1 : ℚ) : Surreal.{u})
        (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u}))
        (PEmpty.elim : PEmpty.{u + 1} → Surreal.{u}) := by
      rw [hv]; push_cast; exact isCut_natCast_succ N
    have hst : st.step Sign.plus = ⟨st.value + 1, st.value, 0, true, false⟩ := by
      simp [GonshorState.step, hhi']
    rw [hst]
    refine ⟨?_, fun _ => ⟨w.length, by simp, news, new⟩, by simp, ?_, ?_,
      fun _ => ⟨N + 1, by simp [hv], by simp, by simp [hv]⟩, by simp, by simp⟩
    · rw [hlen]
      exact cut hc (fun j => j.elim) fun k hk hs => by simp [none k hk] at hs
    · rw [hlen]; exact fun k hk hs => ⟨rfl, le_lo k hk hs⟩
    · rw [hlen]; exact fun k hk hs => absurd (hi_le k hk hs).1 hhi

/-- One step `-` of the walk. -/
theorem Follows.minus {w : List Sign} {st : GonshorState} (h : Follows.{u} w st) :
    Follows.{u} (w ++ [Sign.minus]) (st.step Sign.minus) := by
  have hlen : (w ++ [Sign.minus]).length = w.length + 1 := by simp
  have old : ∀ k < w.length, wv.{u} (w ++ [Sign.minus]) k = wv w k := fun k hk =>
    wv_append w _ hk.le
  have olds : ∀ k < w.length, wordSign (w ++ [Sign.minus]) (k : Ordinal.{u}) = wordSign w k :=
    fun k hk => wordSign_append w _ hk
  have new : wv.{u} (w ++ [Sign.minus]) w.length = st.value :=
    (wv_append w _ le_rfl).trans h.value
  have news : wordSign (w ++ [Sign.minus]) (w.length : Ordinal.{u}) = false := by
    exact Bool.eq_false_of_not_eq_true ((wordSign_append_length.{u} w Sign.minus).not.2 (by simp))
  have below : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = true →
      wv.{u} w k < st.value := fun k hk hs => by
    rw [← h.value]; exact value_lt_of_true (Nat.cast_lt.2 hk) hs
  have above : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = false →
      (st.value : Surreal.{u}) < wv w k := fun k hk hs => by
    rw [← h.value]; exact value_lt_of_false (Nat.cast_lt.2 hk) hs
  have cut : ∀ {ι : Type u} {x : ℚ} {L : ι → Surreal.{u}},
      IsCut (x : Surreal.{u}) L (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u})) →
      (∀ j, ∃ k < w.length, wordSign w (k : Ordinal.{u}) = true ∧ L j ≤ wv.{u} w k) →
      (∀ k < w.length, wordSign w (k : Ordinal.{u}) = true → wv w k < (x : Surreal.{u})) →
      wv.{u} (w ++ [Sign.minus]) (w.length + 1) = x := fun {ι x L} hc hL hx => by
    refine wv_eq hc (fun j => ?_) (fun _ => ⟨w.length, Nat.lt_succ_self _, news, new.le⟩)
      (fun k hk hs => ?_) fun k hk hs => ?_
    · obtain ⟨k, hk, hs, hle⟩ := hL j
      exact ⟨k, Nat.lt_succ_of_lt hk, by rw [olds k hk, hs], by rw [old k hk]; exact hle⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [old k hk]; exact hx k hk (olds k hk ▸ hs)
      · simp [news] at hs
    · rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [old k hk]
        exact (hc.lt_right ⟨⟩).trans (above k hk (olds k hk ▸ hs))
      · rw [new]; exact hc.lt_right ⟨⟩
  have hi_le : ∀ k < w.length + 1, wordSign (w ++ [Sign.minus]) (k : Ordinal.{u}) = false →
      (st.value : Surreal.{u}) ≤ wv (w ++ [Sign.minus]) k := fun k hk hs => by
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
    · rw [old k hk]; exact (above k hk (olds k hk ▸ hs)).le
    · exact new.ge
  have le_lo : ∀ k < w.length + 1, wordSign (w ++ [Sign.minus]) (k : Ordinal.{u}) = true →
      st.hasLo = true ∧ wv.{u} (w ++ [Sign.minus]) k ≤ st.lo := fun k hk hs => by
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
    · rw [old k hk]; exact h.le_lo k hk (olds k hk ▸ hs)
    · simp [news] at hs
  by_cases hlo : st.hasLo = true
  · -- to the midpoint of the lower bound and the value
    obtain ⟨a, k, hh, hv⟩ : ∃ (a : ℤ) (k : ℕ), st.lo = a / 2 ^ k ∧ st.value = (a + 1) / 2 ^ k := by
      by_cases hhi : st.hasHi = true
      · obtain ⟨a, k, h₁, -, h₃⟩ := h.both hlo hhi
        refine ⟨2 * a, k + 1, ?_, by push_cast; exact h₃⟩
        rw [h₁, pow_succ]; push_cast; field_simp
      · obtain ⟨N, h₁, -, h₃⟩ := h.noHi (by simpa using hhi)
        exact ⟨N - 1, 0, by simp [h₃ hlo], by simp [h₁]⟩
    have hmid : (st.lo + st.value) / 2 = (2 * a + 1) / 2 ^ (k + 1) := by
      rw [hv, hh, pow_succ]; field_simp; ring
    have hc : IsCut (((st.lo + st.value) / 2 : ℚ) : Surreal.{u})
        (fun _ : PUnit.{u + 1} => (st.lo : Surreal.{u}))
        (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u})) := by
      rw [hmid, hv, hh]; push_cast; exact isCut_midpoint k a
    have hst : st.step Sign.minus = ⟨(st.lo + st.value) / 2, st.lo, st.value, true, true⟩ := by
      simp [GonshorState.step, hlo]
    rw [hst]
    obtain ⟨j, hj, hjs, hjv⟩ := h.lo hlo
    refine ⟨?_, fun _ => ⟨j, by simp; omega, ?_, ?_⟩, fun _ => ⟨w.length, by simp, news, new⟩,
      ?_, ?_, by simp, by simp, fun _ _ => ⟨a, k, hh, hv, hmid⟩⟩
    · rw [hlen]
      exact cut hc (fun _ => ⟨j, hj, hjs, hjv.ge⟩) fun k hk hs =>
        (h.le_lo k hk hs).2.trans_lt (hc.left_lt ⟨⟩)
    · rw [olds j hj, hjs]
    · rw [old j hj, hjv]
    · rw [hlen]; exact fun k hk hs => ⟨rfl, (le_lo k hk hs).2⟩
    · rw [hlen]; exact fun k hk hs => ⟨rfl, hi_le k hk hs⟩
  · -- one less than the value
    have hlo' : st.hasLo = false := by simpa using hlo
    obtain ⟨N, hv, -, -⟩ := h.noLo hlo'
    have none : ∀ k < w.length, wordSign w (k : Ordinal.{u}) = false := fun k hk => by
      by_contra hs
      exact hlo (h.le_lo k hk (Bool.eq_true_of_not_eq_false hs)).1
    have hc : IsCut ((st.value - 1 : ℚ) : Surreal.{u})
        (PEmpty.elim : PEmpty.{u + 1} → Surreal.{u})
        (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u})) := by
      obtain ⟨z, hz⟩ := exists_isCut (PEmpty.elim : PEmpty.{u + 1} → Surreal.{u})
        (fun _ : PUnit.{u + 1} => (st.value : Surreal.{u})) fun i => i.elim
      have hn := (isCut_natCast_succ.{u} N).neg
      have e : ((st.value - 1 : ℚ) : Surreal.{u}) = -((N : Surreal.{u}) + 1) := by
        rw [hv]; push_cast; ring
      have hzv := hz.lt_right ⟨⟩
      have hnv := hn.lt_right ⟨⟩
      rw [hv] at hzv
      push_cast at hzv
      have : z = ((st.value - 1 : ℚ) : Surreal.{u}) := by
        rw [e]
        refine hz.eq_of hn (fun i => i.elim) (fun _ => ?_) (fun i => i.elim) fun _ => hzv
        rw [hv]; push_cast; exact hnv
      rw [← this]; exact hz
    have hst : st.step Sign.minus = ⟨st.value - 1, 0, st.value, false, true⟩ := by
      simp [GonshorState.step, hlo']
    rw [hst]
    refine ⟨?_, by simp, fun _ => ⟨w.length, by simp, news, new⟩, ?_, ?_, by simp,
      fun _ => ⟨N + 1, by simp [hv]; ring, by simp, by simp [hv]⟩, by simp⟩
    · rw [hlen]
      exact cut hc (fun j => j.elim) fun k hk hs => by simp [none k hk] at hs
    · rw [hlen]; exact fun k hk hs => absurd (le_lo k hk hs).1 hlo
    · rw [hlen]; exact fun k hk hs => ⟨rfl, hi_le k hk hs⟩

theorem follows (w : List Sign) :
    Follows.{u} w (w.foldl GonshorState.step GonshorState.init) := by
  induction w using List.reverseRecOn with
  | nil => exact follows_nil
  | append_singleton w s ih =>
    rw [List.foldl_append]
    cases s
    · exact ih.plus
    · exact ih.minus

/-- The rational number computed by the walk is the value of the sign expansion `w`. -/
theorem gonshor_eq_value (w : List Sign) :
    (gonshor w : Surreal.{u}) = value (wordSign w) (w.length : Ordinal.{u}) :=
  (follows w).value.symm

/-- **The value of a finite sign word is born on the day of its length.** -/
theorem birthday_gonshor (w : List Sign) :
    birthday (gonshor w : Surreal.{u}) = (w.length : Ordinal.{u}) := by
  rw [gonshor_eq_value, birthday_value]

/-- **The surreal numbers with a finite birthday are the values of the finite sign words**, and
the birthday is the length of the word. -/
theorem exists_gonshor_eq {x : Surreal.{u}} (hx : birthday x < ω) :
    ∃ w : List Sign, (gonshor w : Surreal.{u}) = x := by
  obtain ⟨n, hn⟩ := lt_omega0.1 hx
  obtain ⟨s, hs⟩ := exists_value_eq x
  refine ⟨List.ofFn fun i : Fin n => if s (i : ℕ) = true then Sign.plus else Sign.minus, ?_⟩
  rw [gonshor_eq_value, List.length_ofFn, ← hs, hn]
  refine value_congr fun β hβ => ?_
  obtain ⟨m, rfl⟩ := lt_omega0.1 (hβ.trans (nat_lt_omega0 n))
  have hm : m < n := Nat.cast_lt.1 hβ
  rw [Bool.eq_iff_iff, wordSign_natCast, List.getElem?_ofFn]
  simp [hm]

theorem gonshor_dyadic (w : List Sign) : ∃ (m : ℤ) (k : ℕ), gonshor w = m / 2 ^ k := by
  have h := follows.{0} w
  rw [gonshor]
  set st := w.foldl GonshorState.step GonshorState.init
  by_cases hhi : st.hasHi = true
  · by_cases hlo : st.hasLo = true
    · obtain ⟨a, k, -, -, hv⟩ := h.both hlo hhi
      exact ⟨2 * a + 1, k + 1, by push_cast; exact hv⟩
    · obtain ⟨N, hv, -⟩ := h.noLo (by simpa using hlo)
      exact ⟨-N, 0, by simp [hv]⟩
  · obtain ⟨N, hv, -⟩ := h.noHi (by simpa using hhi)
    exact ⟨N, 0, by simp [hv]⟩

theorem gonshor_inj {w w' : List Sign} (h : gonshor w = gonshor w') : w = w' := by
  have hl : w.length = w'.length := by
    have := congrArg (fun q : ℚ => birthday (q : Surreal.{0})) h
    simpa only [birthday_gonshor, Nat.cast_inj] using this
  have hv : value (wordSign w) (w.length : Ordinal.{0}) = value (wordSign w') w.length := by
    rw [← gonshor_eq_value, h, gonshor_eq_value, hl]
  refine List.ext_getElem hl fun n h₁ h₂ => ?_
  have := value_inj hv n (Nat.cast_lt.2 h₁)
  rw [Bool.eq_iff_iff, wordSign_natCast, wordSign_natCast, List.getElem?_eq_getElem h₁,
    List.getElem?_eq_getElem h₂, Option.some_inj, Option.some_inj] at this
  cases e : w[n] <;> cases e' : w'[n] <;> simp_all

/-- **Conway and Gonshor: the finite sign words are the dyadic rationals**, each exactly once. -/
theorem gonshor_bijective_dyadic : Function.Bijective fun w : List Sign =>
    (⟨gonshor w, gonshor_dyadic w⟩ : {q : ℚ // ∃ (m : ℤ) (k : ℕ), q = m / 2 ^ k}) := by
  refine ⟨fun w w' h => gonshor_inj (Subtype.ext_iff.1 h), ?_⟩
  rintro ⟨q, m, k, rfl⟩
  obtain ⟨w, hw⟩ := exists_gonshor_eq (birthday_dyadic_lt_omega0.{0} m k)
  refine ⟨w, Subtype.ext ?_⟩
  have : (gonshor w : Surreal.{0}) = ((m / 2 ^ k : ℚ) : Surreal.{0}) := by
    rw [hw]; push_cast; rfl
  exact_mod_cast this

/-! ## Halving -/

/-- Halving a number with a finite birthday costs at most one day. -/
theorem birthday_half_le {x : Surreal.{u}} (hx : birthday x < ω) :
    birthday (x / 2) ≤ birthday x + 1 := by
  induction x using birthday_induction with
  | h x ih =>
  obtain ⟨w, rfl⟩ := exists_gonshor_eq hx
  have h := follows.{u} w
  have hb := birthday_gonshor.{u} w
  rw [hb] at hx ⊢
  -- halves of natural numbers
  have nat : ∀ N : ℕ, birthday ((N : Surreal.{u}) / 2) ≤ (N : Ordinal.{u}) + 1 := fun N => by
    obtain ⟨M, rfl | rfl⟩ := N.even_or_odd'
    · have : ((2 * M : ℕ) : Surreal.{u}) / 2 = M := by push_cast; ring
      rw [this, birthday_natCast]
      exact_mod_cast (by omega : M ≤ 2 * M + 1)
    · have hc := isCut_midpoint.{u} 0 M
      have : ((2 * M + 1 : ℕ) : Surreal.{u}) / 2 = (2 * (M : ℤ) + 1) / 2 ^ (0 + 1) := by
        push_cast; ring
      rw [this]
      refine hc.birthday_le_of_lt (fun _ => ?_) fun _ => ?_
      · have : ((M : ℤ) : Surreal.{u}) / 2 ^ 0 = M := by simp
        rw [this, birthday_natCast]
        exact_mod_cast (by omega : M < 2 * M + 1 + 1)
      · have : (((M : ℤ) : Surreal.{u}) + 1) / 2 ^ 0 = (M + 1 : ℕ) := by simp
        rw [this, birthday_natCast]
        exact_mod_cast (by omega : M + 1 < 2 * M + 1 + 1)
  rw [gonshor] at hb ih ⊢
  set st := w.foldl GonshorState.step GonshorState.init
  by_cases hhi : st.hasHi = true
  · by_cases hlo : st.hasLo = true
    · obtain ⟨a, k, hl, hh, hv⟩ := h.both hlo hhi
      obtain ⟨i, hi, -, hi'⟩ := h.lo hlo
      obtain ⟨j, hj, -, hj'⟩ := h.hi hhi
      have bi : birthday (st.lo : Surreal.{u}) = i := by rw [← hi', wv, birthday_value]
      have bj : birthday (st.hi : Surreal.{u}) = j := by rw [← hj', wv, birthday_value]
      have hc := isCut_midpoint.{u} (k + 1) a
      have e : (st.value : Surreal.{u}) / 2 = (2 * a + 1) / 2 ^ (k + 1 + 1) := by
        rw [hv, pow_succ _ (k + 1)]; push_cast; field_simp
      rw [e]
      refine hc.birthday_le_of_lt (fun _ => ?_) fun _ => ?_
      · have e' : (a : Surreal.{u}) / 2 ^ (k + 1) = st.lo / 2 := by
          rw [hl, pow_succ]; push_cast; field_simp
        rw [e']
        refine (ih _ (by rw [bi, hb]; exact_mod_cast hi) (by rw [bi]; exact nat_lt_omega0 i)).trans_lt
          ?_
        rw [bi]; exact_mod_cast Nat.succ_lt_succ hi
      · have e' : ((a : Surreal.{u}) + 1) / 2 ^ (k + 1) = st.hi / 2 := by
          rw [hh, pow_succ]; push_cast; field_simp
        rw [e']
        refine (ih _ (by rw [bj, hb]; exact_mod_cast hj) (by rw [bj]; exact nat_lt_omega0 j)).trans_lt
          ?_
        rw [bj]; exact_mod_cast Nat.succ_lt_succ hj
    · obtain ⟨N, hv, -⟩ := h.noLo (by simpa using hlo)
      have e : (st.value : Surreal.{u}) = -(N : Surreal.{u}) := by rw [hv]; push_cast; rfl
      rw [e, birthday_neg, birthday_natCast] at hb
      rw [e, neg_div, birthday_neg, ← hb]
      exact nat N
  · obtain ⟨N, hv, -⟩ := h.noHi (by simpa using hhi)
    have e : (st.value : Surreal.{u}) = (N : Surreal.{u}) := by rw [hv]; push_cast; rfl
    rw [e, birthday_natCast] at hb
    rw [e, ← hb]
    exact nat N

/-- **The midpoint of two numbers with finite birthdays.** The bound fails without this condition:
`ω / 2` is born on day `ω · 2`. -/
theorem birthday_half_add_le {x y : Surreal.{u}} (hx : birthday x < ω) (hy : birthday y < ω) :
    birthday ((x + y) / 2) ≤ Ordinal.nadd (birthday x) (birthday y) + 1 :=
  (birthday_half_le (birthday_add_lt_omega0 hx hy)).trans
    (add_le_add_right (birthday_add_le x y) 1)

/-! ## Tableaux -/

/-- **The surreal number of a standard tableau with at most two rows and `n` boxes is born on day
`n - 1`** (day `0` for `n = 0`). -/
theorem birthday_hoefsmitGonshor {n : ℕ} (t : StandardTwoRowTableau n) :
    birthday (hoefsmitGonshor n t : Surreal.{u}) = ((n - 1 : ℕ) : Ordinal.{u}) := by
  rw [hoefsmitGonshor, birthday_gonshor, (hoefsmitSurrealSignSeq_length n t).1]

/-- Different tableaux with `n` boxes have different surreal numbers. -/
theorem hoefsmitGonshor_surreal_injective (n : ℕ) : Function.Injective
    fun t : StandardTwoRowTableau n => (hoefsmitGonshor n t : Surreal.{u}) := fun _ _ h =>
  hoefsmitGonshor_injective n (Rat.cast_injective h)

end QOU.AppendixSurreals
