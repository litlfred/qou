import MathlibExt.Cluster.QuantumYSystemRays

/-!
# Every product of mutation factors of a finite type Y-system is periodic

A Y-system of finite type has `r` alternating between `1` and `c`, `c ≤ 3` (or `0` and `0`), and
`h + 2 = 4, 5, 6, 8` for `c = 0, 1, 2, 3`.

* `Tropical.periodic`, `YSystem.periodic`: the tropical solutions and the Y-system have period
  `h + 2`.
* `Tropical.ray_induction`: every tropical solution is a sum, without cancellation of signs, of
  solutions that start with `-1, 0`.
* `closed_of_tropical`: hence the product of the mutation factors over one period is `1`, for every
  tropical solution; the rays are the identities of `QuantumYSystemRays`.
* `bump_periodic`: the changes of a further entry of the exchange matrix add up to `0`.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumYSystem

open QuantumMutation QuantumRankTwo

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {Q : ℤ → Rˣ} {r : ℤ → ℤ} {κ : Rˣ} {x : ℤ → Aˣ} {u : ℤ → ℤ → Aˣ} {a b g : ℤ → ℤ}

/-! ### The tropical recursion -/

/-- The numbers `r` of a finite type: `0, 0` for `c = 0`, and `1, c` for `c = 1, 2, 3`. -/
def r₀ (c : ℕ) : ℤ := if c = 0 then 0 else 1

/-- `r` alternates between `r₀ c` at even and `c` at odd indices. -/
structure OfType (c : ℕ) (r : ℤ → ℤ) : Prop where
  le : c ≤ 3
  even : ∀ k, r (2 * k) = r₀ c
  odd : ∀ k, r (2 * k + 1) = c

/-- The period `h + 2`. -/
abbrev period (c : ℕ) : ℤ := (coxeterNumber c + 2 : ℕ)

/-- Nine consecutive values of a tropical solution. -/
theorem Tropical.window (ha : Tropical r a) (hr : ∀ t, r (t + 2) = r t) (s : ℤ) {p q : ℤ}
    (hp : r s = p) (hq : r (s + 1) = q) :
    a (s + 2) = p * max (a (s + 1)) 0 - a s ∧
    a (s + 3) = q * max (a (s + 2)) 0 - a (s + 1) ∧
    a (s + 4) = p * max (a (s + 3)) 0 - a (s + 2) ∧
    a (s + 5) = q * max (a (s + 4)) 0 - a (s + 3) ∧
    a (s + 6) = p * max (a (s + 5)) 0 - a (s + 4) ∧
    a (s + 7) = q * max (a (s + 6)) 0 - a (s + 5) ∧
    a (s + 8) = p * max (a (s + 7)) 0 - a (s + 6) ∧
    a (s + 9) = q * max (a (s + 8)) 0 - a (s + 7) := by
  have e2 : r (s + 2) = p := by rw [hr, hp]
  have e4 : r (s + 4) = p := by rw [← e2, ← hr (s + 2)]; congr 1; ring
  have e6 : r (s + 6) = p := by rw [← e4, ← hr (s + 4)]; congr 1; ring
  have e8 : r (s + 8) = p := by rw [← e6, ← hr (s + 6)]; congr 1; ring
  have e3 : r (s + 3) = q := by rw [← hq, ← hr (s + 1)]; congr 1; ring
  have e5 : r (s + 5) = q := by rw [← e3, ← hr (s + 3)]; congr 1; ring
  have e7 : r (s + 7) = q := by rw [← e5, ← hr (s + 5)]; congr 1; ring
  have e9 : r (s + 9) = q := by rw [← e7, ← hr (s + 7)]; congr 1; ring
  have w : ∀ j m n : ℤ, m = j - 1 → n = j + 1 →
      a (s + n) = r (s + n) * max (a (s + j)) 0 - a (s + m) := by
    rintro j m n rfl rfl
    have := ha (s + j)
    rw [show s + (j + 1) = s + j + 1 by ring, show s + (j - 1) = s + j - 1 by ring]
    linarith
  have w1 := w 1 0 2 (by norm_num) (by norm_num)
  rw [add_zero] at w1
  rw [← e2, ← e3]
  refine ⟨w1, w 2 1 3 (by norm_num) (by norm_num), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [w 3 2 4 (by norm_num) (by norm_num), e4, e2]
  · rw [w 4 3 5 (by norm_num) (by norm_num), e5, e3]
  · rw [w 5 4 6 (by norm_num) (by norm_num), e6, e2]
  · rw [w 6 5 7 (by norm_num) (by norm_num), e7, e3]
  · rw [w 7 6 8 (by norm_num) (by norm_num), e8, e2]
  · rw [w 8 7 9 (by norm_num) (by norm_num), e9, e3]

theorem OfType.add_two {c : ℕ} (h : OfType c r) (t : ℤ) : r (t + 2) = r t := by
  rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
  · rw [show 2 * k + 2 = 2 * (k + 1) by ring, h.even, h.even]
  · rw [show 2 * k + 1 + 2 = 2 * (k + 1) + 1 by ring, h.odd, h.odd]

theorem OfType.add_two' {c : ℕ} (h : OfType c r) (t : ℤ) : r (t + 1 + 1) = r t := by
  rw [add_assoc]; exact h.add_two t

theorem OfType.pair {c : ℕ} (h : OfType c r) (s : ℤ) :
    r s = r₀ c ∧ r (s + 1) = c ∨ r s = c ∧ r (s + 1) = r₀ c := by
  rcases Int.even_or_odd' s with ⟨k, rfl | rfl⟩
  · exact Or.inl ⟨h.even k, h.odd k⟩
  · exact Or.inr ⟨h.odd k, by rw [show 2 * k + 1 + 1 = 2 * (k + 1) by ring, h.even]⟩

/-- The six cases: the values of `r` at `s` and `s + 1`, and the period. -/
theorem OfType.cases {c : ℕ} (h : OfType c r) (s : ℤ) :
    r s = 0 ∧ r (s + 1) = 0 ∧ period c = 4 ∨ r s = 1 ∧ r (s + 1) = 1 ∧ period c = 5 ∨
    r s = 1 ∧ r (s + 1) = 2 ∧ period c = 6 ∨ r s = 2 ∧ r (s + 1) = 1 ∧ period c = 6 ∨
    r s = 1 ∧ r (s + 1) = 3 ∧ period c = 8 ∨ r s = 3 ∧ r (s + 1) = 1 ∧ period c = 8 := by
  have hc := h.le
  have hp := h.pair s
  interval_cases c <;> simp only [r₀, period, coxeterNumber] at * <;> norm_num at * <;> omega

/-- **Tropical periodicity.** -/
theorem Tropical.periodic {c : ℕ} (h : OfType c r) (ha : Tropical r a) :
    Function.Periodic a (period c) := by
  intro s
  rcases h.cases s with ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ |
      ⟨h0, h1, hT⟩ <;>
    obtain ⟨w2, w3, w4, w5, w6, w7, w8, -⟩ := ha.window h.add_two s h0 h1 <;>
    rw [hT] <;> clear hT h0 h1 h <;> omega

/-- A solution without negative values is `0`. -/
theorem Tropical.eq_zero {c : ℕ} (h : OfType c r) (ha : Tropical r a) (h0 : ∀ t, 0 ≤ a t) (s : ℤ) :
    a s = 0 := by
  have n0 := h0 s
  have n1 := h0 (s + 1)
  have n2 := h0 (s + 2)
  have n3 := h0 (s + 3)
  have n4 := h0 (s + 4)
  have n5 := h0 (s + 5)
  have n6 := h0 (s + 6)
  have n7 := h0 (s + 7)
  rcases h.cases s with ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩ |
      ⟨h0, h1, -⟩ <;>
    obtain ⟨w2, w3, w4, w5, w6, w7, -, -⟩ := ha.window h.add_two s h0 h1 <;>
    simp only [max_eq_left n1, max_eq_left n2, max_eq_left n3, max_eq_left n4, max_eq_left n5,
      max_eq_left n6] at w2 w3 w4 w5 w6 w7 <;> omega

/-- `0 ≤ a t, 0 ≤ b t` or `a t ≤ 0, b t ≤ 0`, for every `t`. -/
def SameSign (a b : ℤ → ℤ) : Prop := ∀ t, 0 ≤ a t ∧ 0 ≤ b t ∨ a t ≤ 0 ∧ b t ≤ 0

/-- A ray at `s` can be split off from a solution that is negative at `s`. -/
theorem Tropical.sameSign {c : ℕ} (h : OfType c r) (ha : Tropical r a) (hg : Tropical r g) {s : ℤ}
    (hs : a s < 0) (g0 : g s = -1) (g1 : g (s + 1) = 0) : SameSign (fun t => a t - g t) g := by
  intro t
  have hT0 : 0 < period c := by simp only [period]; positivity
  obtain ⟨k, n, hk0, hk, rfl⟩ : ∃ k n : ℤ, 0 ≤ k ∧ k < period c ∧ t = s + k + n * period c :=
    ⟨(t - s) % period c, (t - s) / period c, Int.emod_nonneg _ hT0.ne', Int.emod_lt_of_pos _ hT0, by
      have := Int.emod_add_mul_ediv (t - s) (period c); linarith⟩
  have pa := (ha.periodic h).int_mul n (s + k)
  have pg := (hg.periodic h).int_mul n (s + k)
  change 0 ≤ a _ - g _ ∧ 0 ≤ g _ ∨ a _ - g _ ≤ 0 ∧ g _ ≤ 0
  rw [Int.cast_id] at pa pg
  rw [pa, pg]
  clear pa pg hT0
  rcases h.cases s with ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ |
      ⟨h0, h1, hT⟩ <;>
    obtain ⟨w2, w3, w4, w5, w6, w7, -, -⟩ := ha.window h.add_two s h0 h1 <;>
    obtain ⟨v2, v3, v4, v5, v6, v7, -, -⟩ := hg.window h.add_two s h0 h1 <;>
    rw [hT] at hk <;> clear hT h0 h1 h <;> rw [g1, g0] at v2 <;> rw [v2, g1] at v3 <;>
    norm_num at v2 v3 <;> rw [v3, v2] at v4 <;> norm_num at v4 <;> rw [v4, v3] at v5 <;>
    norm_num at v5 <;> rw [v5, v4] at v6 <;> norm_num at v6 <;> rw [v6, v5] at v7 <;>
    norm_num at v7 <;>
    interval_cases k <;> (try rw [add_zero]) <;> omega

/-- A solution with given values at `s` and `s + 1`. -/
theorem exists_tropical (r : ℤ → ℤ) (s y z : ℤ) : ∃ g, Tropical r g ∧ g s = y ∧ g (s + 1) = z := by
  let e : ℤ → Equiv.Perm (ℤ × ℤ) := fun t =>
    { toFun := fun v => (v.2, r (s + t + 2) * max v.2 0 - v.1)
      invFun := fun v => (r (s + t + 2) * max v.1 0 - v.2, v.1)
      left_inv := fun v => by ext <;> simp
      right_inv := fun v => by ext <;> simp }
  let P : ℤ → ℤ × ℤ := fun t => (shift (fun t => (e t)⁻¹) t)⁻¹ (y, z)
  have hP : ∀ t, P (t + 1) = e t (P t) := fun t => by
    change (shift (fun t => (e t)⁻¹) (t + 1))⁻¹ (y, z) = _
    rw [shift_add_one, mul_inv_rev, inv_inv]; rfl
  have h0 : P 0 = (y, z) := by
    change (shift (fun t => (e t)⁻¹) 0)⁻¹ (y, z) = _; rw [shift_zero]; rfl
  have h2 : ∀ t, (P t).2 = (P (t + 1)).1 := fun t => by rw [hP]; rfl
  refine ⟨fun t => (P (t - s)).1, fun t => ?_, by simp [h0], ?_⟩
  · have e1 := hP (t - 1 - s)
    have e2 := h2 (t - s)
    have e3 := h2 (t - 1 - s)
    rw [show t - 1 - s + 1 = t - s by ring] at e1 e3
    rw [show t - s + 1 = t + 1 - s by ring] at e2
    change (P (t + 1 - s)).1 + (P (t - 1 - s)).1 = r (t + 1) * max (P (t - s)).1 0
    rw [← e2, e1]
    change r (s + (t - 1 - s) + 2) * max (P (t - 1 - s)).2 0 - (P (t - 1 - s)).1 + _ = _
    rw [e3, show s + (t - 1 - s) + 2 = t + 1 by ring, sub_add_cancel, e1]
  · change (P (s + 1 - s)).1 = z
    rw [show s + 1 - s = 0 + 1 by ring, ← h2, h0]

/-! ### Periodicity of the sequence itself -/

theorem Params.translate (hp : Params Q r κ) (s : ℤ) :
    Params (fun t => Q (t + s)) (fun t => r (t + s)) κ where
  perQ t := by
    rw [show t + 1 + s = t + s + 1 by ring, hp.perQ]; congr 1; ring
  perR t := by
    rw [show t + 1 + s = t + s + 1 by ring, hp.perR]; congr 1; ring
  pow t := hp.pow (t + s)

theorem YSystem.translate (h : YSystem Q r κ x u) (s : ℤ) :
    YSystem (fun t => Q (t + s)) (fun t => r (t + s)) κ (fun t => x (t + s)) fun t => u (t + s) where
  factors t := h.factors (t + s)
  rel t := by
    have := h.rel (t + s)
    rwa [show t + s - 1 = t - 1 + s by ring, show t + s + 1 = t + 1 + s by ring] at this
  comm t := by
    have := h.comm (t + s)
    rwa [show t + s + 1 = t + 1 + s by ring] at this

theorem Tropical.translate (ha : Tropical r a) (s : ℤ) :
    Tropical (fun t => r (t + s)) fun t => a (t + s) := by
  intro t
  have := ha (t + s)
  rwa [show t + s - 1 = t - 1 + s by ring, show t + s + 1 = t + 1 + s by ring] at this

theorem IsProd.translate {W : ℤ → Aˣ} (hW : IsProd Q x u a W) (s : ℤ) :
    IsProd (fun t => Q (t + s)) (fun t => x (t + s)) (fun t => u (t + s)) (fun t => a (t + s))
      fun t => W (t + s) := by
  intro t
  have := hW (t + s)
  rwa [show t + s + 1 = t + 1 + s by ring] at this

/-- **Lemma 3.9** for a Y-system. -/
theorem YSystem.periodic {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) (h : YSystem Q r κ x u) :
    Function.Periodic x (period c) := by
  intro s
  rcases Nat.eq_zero_or_pos c with rfl | hc0
  · have hr : ∀ t, r t = 0 := fun t => by
      rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
      · rw [hc.even]; rfl
      · rw [hc.odd]; rfl
    have e1 := h.rel (s + 1)
    have e2 := h.rel (s + 3)
    rw [hr, shift_zero, show s + 1 - 1 = s by ring, show s + 1 + 1 = s + 2 by ring] at e1
    rw [hr, shift_zero, show s + 3 - 1 = s + 2 by ring, show s + 3 + 1 = s + 4 by ring] at e2
    change x (s + 4) = x s
    rw [eq_inv_of_mul_eq_one_left e1, eq_inv_of_mul_eq_one_right e2]
  · have hy := h.isYSystem hp hc0.ne' (by rw [show (0 : ℤ) = 2 * 0 by rfl, hc.even, r₀, if_neg hc0.ne'])
      (by rw [show (1 : ℤ) = 2 * 0 + 1 by rfl, hc.odd])
    exact QuantumRankTwo.periodic hc.le hy s

theorem Params.periodic {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) :
    Function.Periodic Q (period c) := by
  intro s
  have hc3 := hc.le
  interval_cases c
  · exact hp.Q_add s 2
  · have hr : ∀ t, r t = 1 := fun t => by
      rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
      · rw [hc.even]; rfl
      · rw [hc.odd]; rfl
    have e : ∀ t, Q t = κ := fun t => by rw [← hp.pow t, hr, zpow_one]
    rw [e, e]
  · exact hp.Q_add s 3
  · exact hp.Q_add s 4

theorem YSystem.u_periodic {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) (h : YSystem Q r κ x u) :
    Function.Periodic u (period c) := by
  intro s
  funext i
  ext
  rw [h.val_u, h.val_u, h.periodic hc hp s, hp.periodic hc s]

/-! ### Rays -/

section Base

variable {W : ℤ → Aˣ}

theorem ray_even {c : ℕ} (hc0 : c ≠ 0) (hc : OfType c r) (hp : Params Q r κ)
    (h : YSystem Q r κ x u) (hg : Tropical r g) (g0 : g 0 = -1) (g1 : g 1 = 0)
    (hW : IsProd Q x u g W) : W (period c) = W 0 := by
  have h0 : r 0 = 1 := by rw [show (0 : ℤ) = 2 * 0 by rfl, hc.even, r₀, if_neg hc0]
  have h1 : r 1 = c := by rw [show (1 : ℤ) = 2 * 0 + 1 by rfl, hc.odd]
  obtain ⟨v2, v3, v4, v5, v6, v7, v8, -⟩ := hg.window hc.add_two 0 h0 h1
  simp only [zero_add] at v2 v3 v4 v5 v6 v7 v8
  rw [g1, g0] at v2
  have w1 : W 1 = _ := hW 0
  have w2 : W 2 = _ := hW 1
  have w3 : W 3 = _ := hW 2
  have w4 : W 4 = _ := hW 3
  have w5 : W 5 = _ := hW 4
  have w6 : W 6 = _ := hW 5
  have w7 : W 7 = _ := hW 6
  have w8 : W 8 = _ := hW 7
  have hx := h.periodic hc hp (-1)
  have hc3 := hc.le
  rw [g0] at w1
  rw [g1, factor_zero, mul_one] at w2
  interval_cases c
  · exact absurd rfl hc0
  · norm_num at v2; rw [v2, g1] at v3; norm_num at v3; rw [v3, v2] at v4; norm_num at v4
    change x 4 = x (-1) at hx
    have key := even_one hp h h0 h1 hx
    change W 5 = W 0
    rw [w5, v4, factor_zero, mul_one, w4, w3, w2, w1, v2, v3, mul_assoc, mul_assoc,
      ← mul_assoc (factor _ _ _ _)]
    exact mul_eq_left.2 key
  · norm_num at v2; rw [v2, g1] at v3; norm_num at v3; rw [v3, v2] at v4; norm_num at v4
    rw [v4, v3] at v5; norm_num at v5
    change x 5 = x (-1) at hx
    have key := even_two hp h h0 h1 hx
    change W 6 = W 0
    rw [w6, v5, factor_zero, mul_one, w5, w4, w3, w2, w1, v2, v3, v4]
    refine Eq.trans ?_ (mul_eq_left.2 key)
    simp only [mul_assoc]; rfl
  · norm_num at v2; rw [v2, g1] at v3; norm_num at v3; rw [v3, v2] at v4; norm_num at v4
    rw [v4, v3] at v5; norm_num at v5; rw [v5, v4] at v6; norm_num at v6
    rw [v6, v5] at v7; norm_num at v7
    change x 7 = x (-1) at hx
    have key := even_three hp h h0 h1 hx
    change W 8 = W 0
    rw [w8, v7, factor_zero, mul_one, w7, w6, w5, w4, w3, w2, w1, v2, v3, v4, v5, v6]
    refine Eq.trans ?_ (mul_eq_left.2 key)
    simp only [mul_assoc]; rfl

theorem ray_odd {c : ℕ} (hc2 : 2 ≤ c) (hc : OfType c r) (hp : Params Q r κ)
    (h : YSystem Q r κ x u) (hg : Tropical r g) (g0 : g (-1) = -1) (g1 : g 0 = 0)
    (hW : IsProd Q x u g W) : W (-1 + period c) = W (-1) := by
  have h0 : r 0 = 1 := by rw [show (0 : ℤ) = 2 * 0 by rfl, hc.even, r₀, if_neg (by omega)]
  have h1 : r 1 = c := by rw [show (1 : ℤ) = 2 * 0 + 1 by rfl, hc.odd]
  have hm : r (-1) = c := by rw [show (-1 : ℤ) = 2 * (-1) + 1 by rfl, hc.odd]
  obtain ⟨v2, v3, v4, v5, v6, v7, -, -⟩ := hg.window hc.add_two (-1) hm h0
  norm_num at v2 v3 v4 v5 v6 v7
  rw [g1, g0] at v2
  have w0 : W (-1 + 1) = _ := hW (-1)
  rw [neg_add_cancel] at w0
  have w1 : W 1 = _ := hW 0
  have w2 : W 2 = _ := hW 1
  have w3 : W 3 = _ := hW 2
  have w4 : W 4 = _ := hW 3
  have w5 : W 5 = _ := hW 4
  have w6 : W 6 = _ := hW 5
  have w7 : W 7 = _ := hW 6
  have hc3 := hc.le
  rw [g0] at w0
  rw [g1, factor_zero, mul_one] at w1
  interval_cases c
  · norm_num at v2; rw [v2, g1] at v3; norm_num at v3; rw [v3, v2] at v4; norm_num at v4
    rw [v4, v3] at v5; norm_num at v5
    have key := odd_two hp h h0 h1
    change W 5 = W (-1)
    rw [w5, v5, factor_zero, mul_one, w4, w3, w2, w1, w0, v2, v3, v4]
    refine Eq.trans ?_ (mul_eq_left.2 key)
    simp only [mul_assoc]
  · norm_num at v2; rw [v2, g1] at v3; norm_num at v3; rw [v3, v2] at v4; norm_num at v4
    rw [v4, v3] at v5; norm_num at v5; rw [v5, v4] at v6; norm_num at v6
    rw [v6, v5] at v7; norm_num at v7
    have key := odd_three hp h h0 h1
    change W 7 = W (-1)
    rw [w7, v7, factor_zero, mul_one, w6, w5, w4, w3, w2, w1, w0, v2, v3, v4, v5, v6]
    refine Eq.trans ?_ (mul_eq_left.2 key)
    simp only [mul_assoc]

theorem ray_zero (hc : OfType 0 r) (hp : Params Q r κ)
    (h : YSystem Q r κ x u) (hg : Tropical r g) {s : ℤ} (g0 : g s = -1) (g1 : g (s + 1) = 0)
    (hW : IsProd Q x u g W) : W (s + 4) = W s := by
  have hr : ∀ t, r t = 0 := fun t => by
    rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
    · rw [hc.even]; rfl
    · rw [hc.odd]; rfl
  obtain ⟨v2, v3, -, -, -, -, -, -⟩ := hg.window hc.add_two s (hr _) (hr _)
  rw [g0] at v2
  rw [g1] at v3
  have w1 := hW s
  have w2 := hW (s + 1)
  have w3 := hW (s + 2)
  have w4 := hW (s + 3)
  rw [add_assoc] at w2 w3 w4
  norm_num at v2 v3 w2 w3 w4
  rw [g0] at w1
  rw [g1, factor_zero, mul_one] at w2
  rw [v3, factor_zero, mul_one] at w4
  rw [w4, w3, w2, w1, v2, mul_assoc]
  refine mul_eq_left.2 ?_
  have e1 := h.rel (s + 1)
  rw [hr, shift_zero, show s + 1 - 1 = s by ring, show s + 1 + 1 = s + 2 by ring] at e1
  have hx : x (s + 2) = (x s)⁻¹ := (eq_inv_of_mul_eq_one_right e1)
  have hQ : Q (s + 2) = Q s := by simpa using hp.Q_add s 1
  have hu : u (s + 2) (-1) = sc A (Q s)⁻¹ * (x s)⁻¹ * u s 0 := by
    ext
    rw [h.val_u, hx, hQ, Units.val_mul, Units.val_mul, sc_val, h.val_u, smul_mul_assoc, mul_add,
      mul_smul_comm, Units.inv_mul, smul_add, smul_smul, mul_one]
    norm_num [add_comm]
  rw [factor_of_nonpos (by norm_num), neg_neg, shift_one, factor_of_nonneg_aux (by norm_num),
    shift_neg_one, hu, hQ, hx]
  norm_num
  group

end Base

/-- **The product of the factors along a ray is periodic.** -/
theorem closed_of_ray {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) (hg : Tropical r g) {s : ℤ}
    (g0 : g s = -1) (g1 : g (s + 1) = 0) : Closed A Q r κ (period c) g := by
  intro x u h W hW
  refine hW.periodic (s := s) (hp.periodic hc) (h.periodic hc hp) (h.u_periodic hc hp)
    (hg.periodic hc) ?_
  rcases Nat.eq_zero_or_pos c with rfl | hc0
  · exact ray_zero hc hp h hg g0 g1 hW
  -- translation by an even number keeps the type
  have tr : ∀ k : ℤ, OfType c fun t => r (t + 2 * k) := fun k =>
    ⟨hc.le, fun j => by rw [← hc.even (j + k)]; congr 1; ring,
      fun j => by rw [← hc.odd (j + k)]; congr 1; ring⟩
  rcases Int.even_or_odd' s with ⟨k, rfl | rfl⟩
  · have := ray_even hc0.ne' (tr k) (hp.translate _) (h.translate _) (hg.translate (2 * k))
      (by simpa using g0) (by simpa [add_comm] using g1) (hW.translate _)
    simpa [add_comm] using this
  · rcases Nat.lt_or_ge c 2 with h2 | h2
    · -- type `A₂`: all indices are alike
      obtain rfl : c = 1 := by omega
      have hr : ∀ t, r t = 1 := fun t => by
        rcases Int.even_or_odd' t with ⟨k, rfl | rfl⟩
        · rw [hc.even]; rfl
        · rw [hc.odd]; rfl
      have := ray_even one_ne_zero (r := fun t => r (t + (2 * k + 1)))
        ⟨by norm_num, fun j => by rw [hr]; rfl, fun j => by rw [hr]; rfl⟩ (hp.translate _)
        (h.translate _) (hg.translate (2 * k + 1))
        (by simpa using g0) (by simpa [add_comm] using g1) (hW.translate _)
      simpa [add_comm] using this
    · have e : -1 + 2 * (k + 1) = 2 * k + 1 := by ring
      have e' : 0 + 2 * (k + 1) = 2 * k + 1 + 1 := by ring
      have := ray_odd h2 (tr (k + 1)) (hp.translate _) (h.translate _) (hg.translate (2 * (k + 1)))
        (by rw [e, g0]) (by rw [e', g1]) (hW.translate _)
      rwa [show -1 + period c + 2 * (k + 1) = 2 * k + 1 + period c by ring, e] at this

/-- **Every solution of the tropical recursion is a sum of rays** of equal signs, as an induction
principle. -/
theorem Tropical.ray_induction {c : ℕ} (hc : OfType c r) {P : (ℤ → ℤ) → Prop}
    (zero : P fun _ => 0)
    (ray : ∀ g s, Tropical r g → g s = -1 → g (s + 1) = 0 → P g)
    (add : ∀ a g, P a → P g → Tropical r a → Tropical r g → SameSign a g → P fun t => a t + g t)
    (ha : Tropical r a) : P a := by
  -- induction on the sum of the negative values over one period
  have hT0 : 0 < period c := by simp only [period]; positivity
  let N : (ℤ → ℤ) → ℕ := fun a => ∑ t ∈ Finset.range (coxeterNumber c + 2), (-a t).toNat
  induction hn : N a using Nat.strong_induction_on generalizing a with
  | _ n ih =>
    by_cases h0 : ∀ t, 0 ≤ a t
    · have : a = fun _ => 0 := funext fun t => ha.eq_zero hc h0 t
      rw [this]; exact zero
    · push_neg at h0
      obtain ⟨s, hs⟩ := h0
      obtain ⟨g, hg, g0, g1⟩ := exists_tropical r s (-1) 0
      have hss := ha.sameSign hc hg hs g0 g1
      have hb : Tropical r fun t => a t - g t := by
        intro t
        have e1 := ha t
        have e2 := hg t
        have e3 : max (a t) 0 = max (a t - g t) 0 + max (g t) 0 := by
          rcases hss t with ⟨p, q⟩ | ⟨p, q⟩ <;> dsimp only at p <;> omega
        rw [e3, mul_add, ← e2] at e1
        change a (t + 1) - g (t + 1) + (a (t - 1) - g (t - 1)) = _
        linarith
      have hN : N a = N (fun t => a t - g t) + N g := by
        simp only [N]
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun t _ => ?_
        rcases hss t with ⟨p, q⟩ | ⟨p, q⟩ <;> dsimp only at p <;> omega
      have hNg : 0 < N g := by
        have hm := Int.emod_nonneg s hT0.ne'
        have hl := Int.emod_lt_of_pos s hT0
        have hv : g (s % period c) = -1 := by
          have := (hg.periodic hc).int_mul (s / period c) (s % period c)
          rw [Int.cast_id, mul_comm, Int.emod_add_mul_ediv, g0] at this
          exact this.symm
        refine Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨(s % period c).toNat, ?_, ?_⟩
        · rw [Finset.mem_range]; simp only [period] at hl hm ⊢; omega
        · rw [Int.toNat_of_nonneg hm, hv]; norm_num
      have := add _ _ (ih _ (by omega) hb rfl) (ray g s hg g0 g1) hb hg hss
      simpa using this

/-- **The product of the mutation factors is periodic**, for every solution of the tropical
recursion and every Y-system of finite type. -/
theorem closed_of_tropical {c : ℕ} (hc : OfType c r) (hp : Params Q r κ) (ha : Tropical r a) :
    Closed A Q r κ (period c) a :=
  ha.ray_induction hc (Closed.zero _) (fun _ _ hg g0 g1 => closed_of_ray hc hp hg g0 g1)
    fun _ _ h1 h2 _ hg hs => h1.add hp h2 hg hs

/-- The change of a matrix entry in one mutation, as a function of the two exponents. -/
def bump (a b : ℤ) : ℤ := max a 0 * max (-b) 0 - max (-a) 0 * max b 0

theorem bump_neg_one (b : ℤ) : bump (-1) b = -max b 0 := by simp [bump]
theorem bump_zero (b : ℤ) : bump 0 b = 0 := by simp [bump]
theorem bump_one (b : ℤ) : bump 1 b = max (-b) 0 := by simp [bump]
theorem bump_two (b : ℤ) : bump 2 b = 2 * max (-b) 0 := by simp [bump]
theorem bump_three (b : ℤ) : bump 3 b = 3 * max (-b) 0 := by simp [bump]

/-- The positive and negative parts of an integer, by its sign. -/
theorem max_parts (x : ℤ) : (max x 0 = x ∧ max (-x) 0 = 0 ∧ 0 ≤ x) ∨
    (max x 0 = 0 ∧ max (-x) 0 = -x ∧ x ≤ 0) := by omega

private theorem bumps_four {x0 x1 x2 : ℤ}
    (w2 : x2 = 0 * max x1 0 - x0) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [q2]; clear p2 q2
  all_goals omega

private theorem bumps_five {x0 x1 x2 x3 : ℤ}
    (w2 : x2 = 1 * max x1 0 - x0)
    (w3 : x3 = 1 * max x2 0 - x1) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 + bump 1 x3 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [p2] at w3; clear p2
  all_goals rw [q2]; clear q2
  all_goals obtain ⟨p3, q3, s3⟩ | ⟨p3, q3, s3⟩ := max_parts x3
  all_goals rw [q3]; clear p3 q3
  all_goals omega

private theorem bumps_six {x0 x1 x2 x3 x4 : ℤ}
    (w2 : x2 = 2 * max x1 0 - x0)
    (w3 : x3 = 1 * max x2 0 - x1)
    (w4 : x4 = 2 * max x3 0 - x2) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 + bump 2 x3 + bump 1 x4 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [p2] at w3; clear p2
  all_goals rw [q2]; clear q2
  all_goals obtain ⟨p3, q3, s3⟩ | ⟨p3, q3, s3⟩ := max_parts x3
  all_goals rw [p3] at w4; clear p3
  all_goals rw [q3]; clear q3
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p4, q4, s4⟩ | ⟨p4, q4, s4⟩ := max_parts x4
  all_goals rw [q4]; clear p4 q4
  all_goals omega

private theorem bumps_six' {x0 x1 x2 x3 x4 : ℤ}
    (w2 : x2 = 1 * max x1 0 - x0)
    (w3 : x3 = 2 * max x2 0 - x1)
    (w4 : x4 = 1 * max x3 0 - x2) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 + bump 1 x3 + bump 1 x4 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [p2] at w3; clear p2
  all_goals rw [q2]; clear q2
  all_goals obtain ⟨p3, q3, s3⟩ | ⟨p3, q3, s3⟩ := max_parts x3
  all_goals rw [p3] at w4; clear p3
  all_goals rw [q3]; clear q3
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p4, q4, s4⟩ | ⟨p4, q4, s4⟩ := max_parts x4
  all_goals rw [q4]; clear p4 q4
  all_goals omega

private theorem bumps_eight {x0 x1 x2 x3 x4 x5 x6 : ℤ}
    (w2 : x2 = 3 * max x1 0 - x0)
    (w3 : x3 = 1 * max x2 0 - x1)
    (w4 : x4 = 3 * max x3 0 - x2)
    (w5 : x5 = 1 * max x4 0 - x3)
    (w6 : x6 = 3 * max x5 0 - x4) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 + bump 3 x3 + bump 2 x4 + bump 3 x5 + bump 1 x6 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [p2] at w3; clear p2
  all_goals rw [q2]; clear q2
  all_goals obtain ⟨p3, q3, s3⟩ | ⟨p3, q3, s3⟩ := max_parts x3
  all_goals rw [p3] at w4; clear p3
  all_goals rw [q3]; clear q3
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p4, q4, s4⟩ | ⟨p4, q4, s4⟩ := max_parts x4
  all_goals rw [p4] at w5; clear p4
  all_goals rw [q4]; clear q4
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p5, q5, s5⟩ | ⟨p5, q5, s5⟩ := max_parts x5
  all_goals rw [p5] at w6; clear p5
  all_goals rw [q5]; clear q5
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p6, q6, s6⟩ | ⟨p6, q6, s6⟩ := max_parts x6
  all_goals rw [q6]; clear p6 q6
  all_goals omega

private theorem bumps_eight' {x0 x1 x2 x3 x4 x5 x6 : ℤ}
    (w2 : x2 = 1 * max x1 0 - x0)
    (w3 : x3 = 3 * max x2 0 - x1)
    (w4 : x4 = 1 * max x3 0 - x2)
    (w5 : x5 = 3 * max x4 0 - x3)
    (w6 : x6 = 1 * max x5 0 - x4) :
    bump (-1) x0 + bump 0 x1 + bump 1 x2 + bump 1 x3 + bump 2 x4 + bump 1 x5 + bump 1 x6 = 0 := by
  simp only [bump_neg_one, bump_zero, bump_one, bump_two, bump_three]
  obtain ⟨p0, q0, s0⟩ | ⟨p0, q0, s0⟩ := max_parts x0
  all_goals rw [p0]; clear p0 q0
  all_goals obtain ⟨p1, q1, s1⟩ | ⟨p1, q1, s1⟩ := max_parts x1
  all_goals rw [p1] at w2; clear p1
  all_goals clear q1
  all_goals obtain ⟨p2, q2, s2⟩ | ⟨p2, q2, s2⟩ := max_parts x2
  all_goals rw [p2] at w3; clear p2
  all_goals rw [q2]; clear q2
  all_goals obtain ⟨p3, q3, s3⟩ | ⟨p3, q3, s3⟩ := max_parts x3
  all_goals rw [p3] at w4; clear p3
  all_goals rw [q3]; clear q3
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p4, q4, s4⟩ | ⟨p4, q4, s4⟩ := max_parts x4
  all_goals rw [p4] at w5; clear p4
  all_goals rw [q4]; clear q4
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p5, q5, s5⟩ | ⟨p5, q5, s5⟩ := max_parts x5
  all_goals rw [p5] at w6; clear p5
  all_goals rw [q5]; clear q5
  all_goals try (exfalso; omega)
  all_goals obtain ⟨p6, q6, s6⟩ | ⟨p6, q6, s6⟩ := max_parts x6
  all_goals rw [q6]; clear p6 q6
  all_goals omega

/-- The bumps along a ray add up to zero over one period. -/
theorem bump_sum_ray {r : ℤ → ℤ} {c : ℕ} (hc : OfType c r) {g b : ℤ → ℤ} (hg : Tropical r g)
    (hb' : Tropical (fun t => r (t + 1)) b) {s : ℤ} (g0 : g s = -1) (g1 : g (s + 1) = 0) :
    ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (g (s + n)) (b (s + n)) = 0 := by
  have e4 : coxeterNumber c + 2 = 4 → bump (g s) (b s) + bump (g (s + 1)) (b (s + 1)) +
        bump (g (s + 2)) (b (s + 2)) + bump (g (s + 3)) (b (s + 3)) = 0 →
      ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (g (s + n)) (b (s + n)) = 0 := fun h h' => by
    rw [h, ← h']
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.cast_ofNat, Nat.cast_zero,
      Nat.cast_one, add_zero, zero_add]
  have e5 : coxeterNumber c + 2 = 5 → bump (g s) (b s) + bump (g (s + 1)) (b (s + 1)) +
        bump (g (s + 2)) (b (s + 2)) + bump (g (s + 3)) (b (s + 3)) + bump (g (s + 4)) (b (s +
        4)) = 0 →
      ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (g (s + n)) (b (s + n)) = 0 := fun h h' => by
    rw [h, ← h']
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.cast_ofNat, Nat.cast_zero,
      Nat.cast_one, add_zero, zero_add]
  have e6 : coxeterNumber c + 2 = 6 → bump (g s) (b s) + bump (g (s + 1)) (b (s + 1)) +
        bump (g (s + 2)) (b (s + 2)) + bump (g (s + 3)) (b (s + 3)) + bump (g (s + 4)) (b (s +
        4)) + bump (g (s + 5)) (b (s + 5)) = 0 →
      ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (g (s + n)) (b (s + n)) = 0 := fun h h' => by
    rw [h, ← h']
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.cast_ofNat, Nat.cast_zero,
      Nat.cast_one, add_zero, zero_add]
  have e8 : coxeterNumber c + 2 = 8 → bump (g s) (b s) + bump (g (s + 1)) (b (s + 1)) +
        bump (g (s + 2)) (b (s + 2)) + bump (g (s + 3)) (b (s + 3)) + bump (g (s + 4)) (b (s +
        4)) + bump (g (s + 5)) (b (s + 5)) + bump (g (s + 6)) (b (s + 6)) + bump (g (s +
        7)) (b (s + 7)) = 0 →
      ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (g (s + n)) (b (s + n)) = 0 := fun h h' => by
    rw [h, ← h']
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.cast_ofNat, Nat.cast_zero,
      Nat.cast_one, add_zero, zero_add]
  have hT := hc.cases s
  have wg := hg.window hc.add_two s rfl rfl
  have wb := hb'.window (fun t => by rw [add_right_comm, hc.add_two]) s rfl rfl
  rw [hc.add_two' s] at wb
  have hc3 := hc.le
  rcases hT with ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ | ⟨h0, h1, hT⟩ |
      ⟨h0, h1, hT⟩ <;> rw [h0, h1] at wg wb <;>
    obtain ⟨v2, v3, v4, v5, v6, v7, -, -⟩ := wg <;>
    obtain ⟨w2, w3, w4, w5, w6, w7, -, -⟩ := wb <;>
    rw [g1, g0] at v2 <;> rw [v2, g1] at v3 <;>
    norm_num at v2 v3 <;> rw [v3, v2] at v4 <;> norm_num at v4 <;> rw [v4, v3] at v5 <;>
    norm_num at v5 <;> rw [v5, v4] at v6 <;> norm_num at v6 <;> rw [v6, v5] at v7 <;>
    norm_num at v7
  · exact e4 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, bumps_four w2, bump_zero, add_zero])
  · exact e5 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, v4, bumps_five w2 w3, bump_zero, add_zero])
  · exact e6 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, v4, v5, bumps_six w2 w3 w4, bump_zero, add_zero])
  · exact e6 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, v4, v5, bumps_six' w2 w3 w4, bump_zero, add_zero])
  · exact e8 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, v4, v5, v6, v7, bumps_eight w2 w3 w4 w5 w6, bump_zero, add_zero])
  · exact e8 (by exact_mod_cast hT) (by
      rw [g0, g1, v2, v3, v4, v5, v6, v7, bumps_eight' w2 w3 w4 w5 w6, bump_zero, add_zero])

/-- **The changes of a matrix entry over one period add up to `0`**: `a` solves the tropical
recursion for `r` and `b` the one for `r` moved by one index. -/
theorem bump_periodic {c : ℕ} (hc : OfType c r) (ha : Tropical r a) {b : ℤ → ℤ}
    (hb : ∀ t, b (t + 1) + b (t - 1) = r t * max (b t) 0) {E : ℤ → ℤ}
    (hE : ∀ t, E (t + 1) = E t + bump (a t) (b t)) (t : ℤ) : E (t + period c) = E t := by
  have hb' : Tropical (fun t => r (t + 1)) b := fun t => by
    dsimp only; rw [hc.add_two' t]; exact hb t
  have hbp : Function.Periodic b (period c) := by
    have h1 : Tropical r fun t => b (t + 1) := by
      have := hb'.translate 1
      simpa only [hc.add_two'] using this
    intro t
    have := h1.periodic hc (t - 1)
    rwa [show t - 1 + period c + 1 = t + period c by ring, sub_add_cancel] at this
  let S : (ℤ → ℤ) → ℤ → ℤ := fun a t =>
    ∑ n ∈ Finset.range (coxeterNumber c + 2), bump (a (t + n)) (b (t + n))
  have key : Tropical r a ∧ ∀ t, S a t = 0 := by
    refine ha.ray_induction (P := fun a => Tropical r a ∧ ∀ t, S a t = 0) hc ?_ ?_ ?_
    · exact ⟨fun t => by simp, fun t => by simp [S, bump]⟩
    · intro g s hg g0 g1
      refine ⟨hg, ?_⟩
      -- the sum does not depend on the first index
      have hs : ∀ t, S g (t + 1) = S g t := fun t => by
        have e1 := Finset.sum_range_succ (fun n : ℕ => bump (g (t + n)) (b (t + n)))
          (coxeterNumber c + 2)
        have e2 := Finset.sum_range_succ' (fun n : ℕ => bump (g (t + n)) (b (t + n)))
          (coxeterNumber c + 2)
        have e3 := hg.periodic hc t
        have e4 := hbp t
        have e5 : S g (t + 1) = ∑ n ∈ Finset.range (coxeterNumber c + 2),
            bump (g (t + (n + 1 : ℕ))) (b (t + (n + 1 : ℕ))) :=
          Finset.sum_congr rfl fun n _ => by push_cast; rw [add_assoc, add_comm (1 : ℤ)]
        rw [e1] at e2
        simp only [Nat.cast_zero, add_zero] at e2
        change _ + bump (g (t + period c)) (b (t + period c)) = _ at e2
        rw [e3, e4] at e2
        rw [e5]; exact (add_right_cancel e2).symm
      have hc0 : S g s = 0 := bump_sum_ray hc hg hb' g0 g1
      have hk : ∀ k : ℤ, S g (s + k) = 0 := fun k => by
        induction k using Int.induction_on with
        | zero => rw [add_zero, hc0]
        | succ i ih => rw [← add_assoc, hs, ih]
        | pred i ih => rw [← ih, ← hs (s + (-i - 1))]; congr 1; ring
      intro t
      have := hk (t - s)
      rwa [add_sub_cancel] at this
    · rintro a g ⟨h1, h1'⟩ ⟨h2, h2'⟩ - - hss
      have hm : ∀ t, max (a t + g t) 0 = max (a t) 0 + max (g t) 0 ∧
          max (-(a t + g t)) 0 = max (-a t) 0 + max (-g t) 0 := fun t => by
        rcases hss t with ⟨p, q⟩ | ⟨p, q⟩ <;> omega
      refine ⟨fun t => ?_, fun t => ?_⟩
      · dsimp only
        rw [(hm t).1, mul_add, ← h1 t, ← h2 t]; ring
      · suffices e : S (fun t => a t + g t) t = S a t + S g t by rw [e, h1', h2', add_zero]
        simp only [S]
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun n _ => ?_
        rw [bump, bump, bump, (hm _).1, (hm _).2]; ring
  have hsum : ∀ n : ℕ, E (t + n) = E t + ∑ k ∈ Finset.range n, bump (a (t + k)) (b (t + k)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, Nat.cast_succ, ← add_assoc, hE, ih, add_assoc]
  have := hsum (coxeterNumber c + 2)
  rw [show ∑ k ∈ Finset.range (coxeterNumber c + 2), bump (a (t + k)) (b (t + k)) = 0
    from key.2 t, add_zero] at this
  exact this

end MathlibExt.Cluster.QuantumYSystem
