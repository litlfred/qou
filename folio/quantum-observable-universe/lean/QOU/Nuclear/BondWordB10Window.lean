import QOU.Nuclear.BondWordB10Module42

/-!
# `B10` passes reading 3 exactly on one window

Bean `qou-qfnb`. Reading 3 asks that the character of every two-row shape `μ ⊢ m`, `m = 1, …, 6`, be
non-negative on the deuteron `F · bond` after the conditional expectation onto `H_m(q)`. `Reading3`
lists the fifteen conditions. For `q ≥ 1`, in any strictly ordered commutative ring with
`q · qi = 1` and `z (q² + 1) = q³`:

| Word | Reading 3 holds exactly when | Lower end | Upper end |
|---|---|---|---|
| `B10` | `r ≤ q ≤ r'`, `p33 (r²) = 0`, `s5 (r'²) = 0` | 1.107134 to 1.107135 | 1.587885 to 1.587886 |
| reverse | `r ≤ q ≤ ρ`, `r32 (r²) = 0`, `nc31 (ρ²) = 0` | 1.104127 to 1.104128 | 1.426743 to 1.426744 |

These are `b10_reading3_iff` and `b10rev_reading3_iff`. `b10_passes` and `b10rev_passes` say the same
with integers in place of roots, so they apply in `ℚ` too. The lower ends come from `(3,3)` on six
strands and `(3,2)` on five, the upper ends from `(5)` on five strands and `(3,1)` on four.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondWordB10Characters

open QOU.SchurWeyl QOU.SchurWeyl.OcneanuExpectationHecke

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q qi z r r' ρ : K}

/-- **Reading 3** for the deuteron with bond word `w`: every two-row character on one to six strands
is non-negative. -/
structure Reading3 (hq : q * qi = 1) (z : K) (w : Hecke K q qi 5) : Prop where
  c1 : 0 ≤ symR q qi 0 (x1 q qi z w)
  c2 : 0 ≤ symR q qi 1 (x2 q qi z w)
  c11 : 0 ≤ sgnR q qi (x2 q qi z w)
  c3 : 0 ≤ symR q qi 2 (x3 q qi z w)
  c21 : 0 ≤ char21 hq (x3 q qi z w)
  c4 : 0 ≤ symR q qi 3 (x4 q qi z w)
  c31 : 0 ≤ char31 hq (x4 q qi z w)
  c22 : 0 ≤ char22 hq (x4 q qi z w)
  c5 : 0 ≤ rep5 q qi (condExp q qi z 4 (free6 q qi * w))
  c41 : 0 ≤ char41 hq (condExp q qi z 4 (free6 q qi * w))
  c32 : 0 ≤ char32 hq (condExp q qi z 4 (free6 q qi * w))
  c6 : 0 ≤ symR q qi 5 (free6 q qi * w)
  c51 : 0 ≤ char51 hq (free6 q qi * w)
  c42 : 0 ≤ char42 hq (free6 q qi * w)
  c33 : 0 ≤ char33 hq (free6 q qi * w)

section Aux

theorem symR_vtx (hq : q * qi = 1) (n i : ℕ) (h : i + 1 < n) :
    symR q qi n (vtx q qi n i h) = 1 := by
  have e : ∀ j, symR q qi n (Hecke.σ K q qi n j) = q := fun j => Hecke.lift_σ ..
  simp only [vtx, Hecke.σInv, map_mul, map_sub, map_smul, map_one, e, smul_eq_mul]
  linear_combination hq

/-- A character times powers of `q` and `q² + 1` has the sign of its numerator. -/
theorem nonneg_of_closed (h1 : 1 ≤ q) {k j : ℕ} {x N : K}
    (h : q ^ k * ((q ^ 2 + 1) ^ j * x) = N) (hN : 0 < N) : 0 ≤ x := by
  have hq0 : 0 < q := by linarith
  rw [← mul_assoc] at h
  exact (nonneg_iff_of_mul_eq (by positivity) h).2 hN.le

theorem nonneg_of_closed0 (h1 : 1 ≤ q) {k : ℕ} {x N : K} (h : q ^ k * x = N) (hN : 0 < N) :
    0 ≤ x := by
  have hq0 : 0 < q := by linarith
  exact (nonneg_iff_of_mul_eq (by positivity) h).2 hN.le

/-- Bounds on `q²` from integer bounds on `10⁶ q`. -/
theorem sq_bounds (h1 : 1 ≤ q) {a b : ℕ} (ha : (a : K) ≤ 10 ^ 6 * q) (hb : 10 ^ 6 * q ≤ b) :
    (a : K) ^ 2 ≤ 10 ^ 12 * q ^ 2 ∧ 10 ^ 12 * q ^ 2 ≤ (b : K) ^ 2 := by
  have x := le_sq_of_le ha
  have y := sq_le_of_le h1 hb
  constructor <;> linarith

end Aux

/-- The `B10` characters inside the window: the two that set its ends are hypotheses. -/
theorem b10_reading3_of (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (ha : 1107134 ≤ 10 ^ 6 * q) (hb : 10 ^ 6 * q ≤ 1587886) 
    (h33 : 0 ≤ p33 (q ^ 2)) (h5 : 0 ≤ s5 (q ^ 2)) :
    Reading3 hq z (b10 q qi 5 (by omega)) := by
  obtain ⟨b1, b2⟩ := sq_bounds h1 (a := 1107134) (b := 1587886) (by rw [Nat.cast_ofNat]; exact ha)
    (by rw [Nat.cast_ofNat]; exact hb)
  norm_num at b1 b2
  have t0 : 6 ≤ 5 * q ^ 2 := by linarith
  have t1 : 5 * q ^ 2 ≤ 13 := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact nonneg_of_closed h1 (closed_b1 hq hz) (nb1_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b2 hq hz) (nb2_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b11 hq hz) (nb11_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b3 hq hz) (nb3_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b21 hq hz) (nb21_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b4 hq hz) (nb4_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b31 hq hz) (nb31_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_b22 hq hz) (nb22_pos t0 t1)
  · rw [← incl_b10]
    exact (nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10 hq))).2 h5
  · exact nonneg_of_closed h1 (closed_b41 hq hz) (nb41_pos t0 t1)
  · have h := trace32_b10 hq hz
    rw [← mul_assoc] at h
    exact (nonneg_iff_of_mul_eq (by positivity) h).2 (p32_pos (by linarith)).le
  · simp only [free6, b10, map_mul, map_pow, symR_vtx hq, one_pow, one_mul]
    exact zero_le_one
  · exact nonneg_of_closed0 h1 (closed_b51 hq) (nb51_pos t0 t1)
  · exact nonneg_of_closed0 h1 (closed_b42 hq) (nb42_pos t0 t1)
  · exact (nonneg_iff_of_mul_eq (by positivity) (trace33_b10 hq)).2 h33

/-- The reverse characters inside the window: the two that set its ends are hypotheses. -/
theorem b10rev_reading3_of (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (ha : 1104127 ≤ 10 ^ 6 * q) (hb : 10 ^ 6 * q ≤ 1426744) 
    (h32 : 0 ≤ r32 (q ^ 2)) (h31 : 0 ≤ nc31 (q ^ 2)) :
    Reading3 hq z (b10rev q qi 5 (by omega)) := by
  obtain ⟨b1, b2⟩ := sq_bounds h1 (a := 1104127) (b := 1426744) (by rw [Nat.cast_ofNat]; exact ha)
    (by rw [Nat.cast_ofNat]; exact hb)
  norm_num at b1 b2
  have t0 : 18 ≤ 15 * q ^ 2 := by linarith
  have t1 : 15 * q ^ 2 ≤ 31 := by linarith
  have t2 : 17 ≤ 14 * q ^ 2 := by linarith
  have t3 : 14 * q ^ 2 ≤ 29 := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact nonneg_of_closed h1 (closed_c1 hq hz) (nc1_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_c2 hq hz) (nc2_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_c11 hq hz) (nc11_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_c3 hq hz) (nc3_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_c21 hq hz) (nc21_pos t0 t1)
  · exact nonneg_of_closed h1 (closed_c4 hq hz) (nc4_pos t0 t1)
  · have h := closed_c31 hq hz
    rw [← mul_assoc] at h
    exact (nonneg_iff_of_mul_eq (by positivity) h).2 h31
  · exact nonneg_of_closed h1 (closed_c22 hq hz) (nc22_pos t0 t1)
  · rw [← incl_b10rev]
    exact (nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10rev hq))).2
      (s5_pos h1 (by linarith)).le
  · exact nonneg_of_closed h1 (closed_c41 hq hz) (nc41_pos t0 t1)
  · have h := trace32_b10rev hq hz
    rw [← mul_assoc] at h
    exact (nonneg_iff_of_mul_eq (by positivity) h).2 h32
  · simp only [free6, b10rev, map_mul, map_pow, symR_vtx hq, one_pow, one_mul]
    exact zero_le_one
  · exact nonneg_of_closed0 h1 (closed_c51 hq) (nc51_pos t0 t1)
  · exact nonneg_of_closed0 h1 (closed_c42 hq) (nc42_pos t0 t1)
  · exact nonneg_of_closed0 h1 (trace33_b10rev hq) (r33_pos t2 t3)

/-- **`B10` passes reading 3 exactly for `r ≤ q ≤ r'`.** -/
theorem b10_reading3_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (hr : 1 ≤ r) (h0 : p33 (r ^ 2) = 0) (hr' : 1 ≤ r') (h0' : s5 (r' ^ 2) = 0) :
    Reading3 hq z (b10 q qi 5 (by omega)) ↔ r ≤ q ∧ q ≤ r' := by
  constructor
  · intro h
    exact b10_window hq hz h1 hr h0 hr' h0' h.c33 h.c5
  · rintro ⟨h, h'⟩
    have a := (p33_root_bracket hr h0).1
    have b := (s5_root_bracket hr' h0').2
    exact b10_reading3_of hq hz h1 (by linarith) (by linarith) ((p33_nonneg_iff h1 hr h0).2 h)
      ((s5_nonneg_iff h1 hr' h0').2 h')

/-- **`B10` passes** at every `q` from 1.107135 to 1.587885. -/
theorem b10_passes (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (h : 1107135 ≤ 10 ^ 6 * q) (h' : 10 ^ 6 * q ≤ 1587885) :
    Reading3 hq z (b10 q qi 5 (by omega)) := by
  have h1 : 1 ≤ q := one_le_of_le (n := 1107135) (by norm_num) (by rw [Nat.cast_ofNat]; exact h)
  exact b10_reading3_of hq hz h1 (by linarith) (by linarith) (p33_pos h).le (s5_pos h1 h').le

theorem q_sq_le (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1587886) : 5 * q ^ 2 ≤ 13 := by
  have := sq_le_of_le h1 (n := 1587886) (by rw [Nat.cast_ofNat]; exact h)
  norm_num at this
  linarith

/-- **The reverse word passes reading 3 exactly for `r ≤ q ≤ ρ`.** Its upper end `ρ` is set by the
`(3,1)` character on four strands, and is below the one of `B10`. -/
theorem b10rev_reading3_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (hr : 1 ≤ r) (hr2 : 2 * r ≤ 3) (h0 : r32 (r ^ 2) = 0) (hρ : 1 ≤ ρ) (hρ2 : 5 * ρ ^ 2 ≤ 13)
    (h0' : nc31 (ρ ^ 2) = 0) :
    Reading3 hq z (b10rev q qi 5 (by omega)) ↔ r ≤ q ∧ q ≤ ρ := by
  have b := nc31_root_bracket hρ hρ2 h0'
  have sq : ∀ {t : K}, 1 ≤ t → 1 ≤ t ^ 2 := fun ht => one_le_pow₀ ht
  constructor
  · intro h
    have h5 : 10 ^ 6 * q < 1587886 := by
      by_contra hn
      have := h.c5
      rw [← incl_b10rev,
        nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10rev hq))] at this
      exact absurd (s5_neg (not_lt.1 hn)) (not_lt.2 this)
    have h31 := h.c31
    have hc := closed_c31 hq hz
    rw [← mul_assoc] at hc
    rw [nonneg_iff_of_mul_eq (by positivity) hc,
      nc31_nonneg_iff (sq h1) (q_sq_le h1 h5.le) (sq hρ) hρ2 h0'] at h31
    have hqρ : q ≤ ρ := (pow_le_pow_iff_left₀ (by linarith) (by linarith) two_ne_zero).1 h31
    exact ⟨(trace32_b10rev_nonneg_iff hq hz h1 (by linarith) hr hr2 h0).1 h.c32, hqρ⟩
  · rintro ⟨h, h'⟩
    have a := (r32_root_bracket hr hr2 h0).1
    have hq2 : 5 * q ^ 2 ≤ 13 := q_sq_le h1 (by linarith)
    exact b10rev_reading3_of hq hz h1 (by linarith) (by linarith)
      ((r32_nonneg_iff h1 (by linarith) hr hr2 h0).2 h)
      ((nc31_nonneg_iff (sq h1) hq2 (sq hρ) hρ2 h0').2 (pow_le_pow_left₀ (by linarith) h' 2))

/-- **The reverse word passes** at every `q` from 1.104128 to 1.426743. -/
theorem b10rev_passes (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (h : 1104128 ≤ 10 ^ 6 * q) (h' : 10 ^ 6 * q ≤ 1426743) :
    Reading3 hq z (b10rev q qi 5 (by omega)) := by
  have h1 : 1 ≤ q := one_le_of_le (n := 1104128) (by norm_num) (by rw [Nat.cast_ofNat]; exact h)
  exact b10rev_reading3_of hq hz h1 (by linarith) (by linarith) (r32_pos h (by linarith)).le
    (nc31_pos h1 h').le

end QOU.Nuclear.BondWordB10Characters
