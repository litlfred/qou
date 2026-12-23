import QOU.StandardModel.PhotonElectronDuality

set_option autoImplicit false

/-!
# Particle words against their mirror words on the `(2,1)` block

The antiparticle of a word is its mirror word, every crossing reversed, with dual strand weights
(`def:antiparticle`). This file compares the two words as matrices on the `(2,1)` block of `H₃(q)`;
the strand weights, which carry the charge, are not seen here.

* `electron_eq_mirror`: the electron and its mirror are the same matrix.
* `electron_one_dim`: on the two one-dimensional blocks they act by `q³` against `q⁻³` and by
  `-q⁻³` against `-q³`.
* `s1_pow_mirror`, `ladder_mirror`: if the mirror of `σ₀ⁿ` or of `σ₀ⁿσ₁⁻¹` is a scalar multiple
  of the word, then `q^{4n} = 1`. Over an ordered ring with `h ≠ 0` this is impossible for `n ≥ 1`
  (`others_ne_mirror`).
* `s1_even_pow_conj`: `σ₀^{2k}` is conjugate on the block to its mirror; `ladder_trace_mirror`:
  for even `n` the trace of `σ₀ⁿσ₁⁻¹` changes sign, so muon and tau are not (`muon_tau_not_conj`).
* `det_word`, `word_neg`, `odd_word_at_zero`, `even_word_at_zero`: the parity of a word, which is the
  parity of its writhe. The determinant is `(-1)^length`; the sign change `(q, q⁻¹) ↦ (-q, -q⁻¹)`,
  that is `h ↦ -h`, multiplies the matrix by `(-1)^length`; at `h = 0` an odd word has trace `0`
  and an even word has trace `2` or `-1`. So trace zero for all `h` forces odd parity. It is not
  sufficient: `σ₀` is odd and has trace `h`, and electron and muon both have writhe `3`.
* `generators_self_inverse_at_zero`: at `h = 0` each generator is its own inverse, so every word
  equals its mirror.

-- Ref: [leitner2026] def:antiparticle, prop:electron-higgs-conjugation
-/

namespace QOU.StandardModel.ParticleSelfDuality

open Matrix QOU.MassTheory.PhotonCartanSplit QOU.StandardModel.PhotonElectronDuality

section Ring

variable {R : Type*} [CommRing R] {q u b : R}

theorem s1inv_eq : s1inv q u = !![u, 0; 0, -q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s1inv, s1] <;> ring

theorem s1inv_pow (n : ℕ) : s1inv q u ^ n = !![u ^ n, 0; 0, (-q) ^ n] := by
  rw [s1inv_eq]
  induction n with
  | zero => ext i j; fin_cases i <;> fin_cases j <;> simp
  | succ n ih =>
    rw [pow_succ, ih]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, pow_succ]

theorem mul_s1inv (hu : q * u = 1) : s1 q u * s1inv q u = 1 := mul_eq_one_comm.mp (s1inv_mul hu)

/-- The electron word squares to `1` on the block. -/
theorem electron_sq (hu : q * u = 1) (hb : (q + u) * b = 1) :
    electron q u b * electron q u b = 1 := by
  have ht := (electron_cartan_free (b := b) hu hb).1
  have hd : (electron q u b).det = -1 := by
    rw [electron, det_mul, det_mul, s2_det hu hb]
    simp [s1, det_fin_two]; linear_combination (q * u + 1) * hu
  rw [trace_fin_two] at ht
  rw [det_fin_two] at hd
  have h11 : electron q u b 1 1 = -electron q u b 0 0 := by linear_combination ht
  rw [h11] at hd
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, h11] <;>
    first | ring1 | linear_combination (-1 : R) * hd

/-- **On the block the electron is its own mirror.** -/
theorem electron_eq_mirror (hu : q * u = 1) (hb : (q + u) * b = 1) :
    s1inv q u * s2inv q u b * s1inv q u = electron q u b := by
  have h1 : s1inv q u * s2inv q u b * s1inv q u * electron q u b = 1 := by
    rw [electron]
    calc s1inv q u * s2inv q u b * s1inv q u * (s1 q u * s2 q u b * s1 q u)
        = s1inv q u * (s2inv q u b * (s1inv q u * s1 q u) * s2 q u b) * s1 q u := by
          simp only [mul_assoc]
      _ = 1 := by rw [s1inv_mul hu, mul_one, s2inv_mul hu hb, mul_one, s1inv_mul hu]
  calc _ = s1inv q u * s2inv q u b * s1inv q u * (electron q u b * electron q u b) := by
        rw [electron_sq hu hb, mul_one]
    _ = electron q u b := by rw [← mul_assoc, h1, one_mul]

/-- On the one-dimensional blocks `σᵢ ↦ q` and `σᵢ ↦ -q⁻¹` the electron and its mirror are mutually
inverse scalars, equal exactly when `q⁶ = 1`. -/
theorem electron_one_dim (hu : q * u = 1) :
    (q * q * q = u * u * u ↔ q ^ 6 = 1) ∧ ((-u) * (-u) * (-u) = (-q) * (-q) * (-q) ↔ q ^ 6 = 1) := by
  have h3 : q ^ 3 * u ^ 3 = 1 := by rw [← mul_pow, hu, one_pow]
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · linear_combination q ^ 3 * h + h3
  · linear_combination u ^ 3 * h - q ^ 3 * h3
  · linear_combination q ^ 3 * h + h3
  · linear_combination u ^ 3 * h - q ^ 3 * h3

private theorem pow_four (hu : q * u = 1) {n : ℕ} {c : R} (h1 : u ^ n = c * q ^ n)
    (h2 : q ^ n = c * u ^ n) : q ^ (4 * n) = 1 := by
  have h : q ^ n * u ^ n = 1 := by rw [← mul_pow, hu, one_pow]
  have e : q ^ (4 * n) = (q ^ n) ^ 4 := by rw [← pow_mul, mul_comm]
  rw [e]
  generalize q ^ n = x at *
  generalize u ^ n = y at *
  have c1 : c = y ^ 2 := by linear_combination (-c) * h - y * h1
  have c2 : c = x ^ 2 := by linear_combination (-c) * h - x * h2
  have : x ^ 2 = y ^ 2 := c2.symm.trans c1
  linear_combination x ^ 2 * this + (x * y + 1) * h

/-- If the mirror of `σ₀ⁿ` is a multiple of `σ₀ⁿ`, then `q^{4n} = 1`. -/
theorem s1_pow_mirror (hu : q * u = 1) {n : ℕ} {c : R} (h : s1inv q u ^ n = c • s1 q u ^ n) :
    q ^ (4 * n) = 1 := by
  rw [s1inv_pow, s1_pow] at h
  have h0 : u ^ n = c * q ^ n := by simpa using congrFun (congrFun h 0) 0
  have h1 : (-q) ^ n = c * (-u) ^ n := by simpa using congrFun (congrFun h 1) 1
  refine pow_four hu h0 ?_
  have hs : ((-1 : R) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; simp
  rw [neg_pow q, neg_pow u] at h1
  linear_combination (-1) ^ n * h1 - (q ^ n - c * u ^ n) * hs

/-- If the mirror of `σ₀ⁿσ₁⁻¹` is a multiple of `σ₀ⁿσ₁⁻¹` and `[3]` is not a zero divisor, then
`q^{4n} = 1`. -/
theorem ladder_mirror (hu : q * u = 1) (hb : (q + u) * b = 1)
    (h3 : ∀ x : R, x * (q ^ 2 + 1 + u ^ 2) = 0 → x = 0) {n : ℕ} {c : R}
    (h : s1inv q u ^ n * s2 q u b = c • ladder q u b n) : q ^ (4 * n) = 1 := by
  rw [ladder, s1inv_pow, s1_pow] at h
  have h0 : u ^ n * ((q ^ 2 + 1 + u ^ 2) * b) = c * (q ^ n * ((q ^ 2 + 1 + u ^ 2) * b)) := by
    simpa [s2, s2inv, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun h 0) 1
  have h1 : (-q) ^ n * b = c * ((-u) ^ n * b) := by
    simpa [s2, s2inv, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun h 1) 0
  refine pow_four (c := c) hu (sub_eq_zero.mp (h3 _ ?_)) ?_
  · linear_combination (q + u) * h0 - (u ^ n - c * q ^ n) * (q ^ 2 + 1 + u ^ 2) * hb
  · have h2 : (-q) ^ n = c * (-u) ^ n := by
      linear_combination (q + u) * h1 - ((-q) ^ n - c * (-u) ^ n) * hb
    have hs : ((-1 : R) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; simp
    rw [neg_pow q, neg_pow u] at h2
    linear_combination (-1) ^ n * h2 - (q ^ n - c * u ^ n) * hs

/-- **Mesons and bosons:** `σ₀^{2k}` is conjugate on the block to its mirror, by the exchange of the
two basis vectors. -/
theorem s1_even_pow_conj (k : ℕ) :
    !![(0 : R), 1; 1, 0] * !![(0 : R), 1; 1, 0] = 1 ∧
      !![(0 : R), 1; 1, 0] * s1 q u ^ (2 * k) * !![(0 : R), 1; 1, 0] = s1inv q u ^ (2 * k) := by
  rw [s1_pow, s1inv_pow, pow_mul (-u), pow_mul (-q), neg_sq, neg_sq, ← pow_mul, ← pow_mul]
  constructor <;>
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- For even `n` the trace of `σ₀ⁿσ₁⁻¹` and that of its mirror are opposite. -/
theorem ladder_trace_mirror (hb : (q + u) * b = 1) (k : ℕ) :
    (s1inv q u ^ (2 * k) * s2 q u b).trace = -(ladder q u b (2 * k)).trace := by
  rw [ladder, s1inv_pow, s1_pow, pow_mul (-u), pow_mul (-q), neg_sq, neg_sq, ← pow_mul, ← pow_mul]
  simp [s2, s2inv, trace_fin_two]
  linear_combination (u ^ (2 * k) + q ^ (2 * k)) * (q - u) * hb

/-- **At `h = 0` each generator is its own inverse**, so every word equals its mirror. -/
theorem generators_self_inverse_at_zero (h0 : q - u = 0) :
    s1inv q u = s1 q u ∧ s2inv q u b = s2 q u b := by
  constructor
  · rw [s1inv, h0, zero_smul, sub_zero]
  · rw [s2_eq, h0, zero_smul, add_zero]

/-! ### Parity -/

/-- The matrix of a word on the block. -/
def word (q u b : R) (w : List (Fin 2 × Bool)) : Matrix (Fin 2) (Fin 2) R :=
  (w.map fun l => match l with
    | (0, true) => s1 q u
    | (0, false) => s1inv q u
    | (1, true) => s2 q u b
    | (1, false) => s2inv q u b).prod

theorem word_nil : word q u b [] = 1 := rfl

theorem word_cons (l : Fin 2 × Bool) (w : List (Fin 2 × Bool)) :
    word q u b (l :: w) = word q u b [l] * word q u b w := by simp [word]

/-- The number of letters has the parity of the writhe. -/
theorem writhe_parity (w : List (Fin 2 × Bool)) :
    Even ((w.map fun l => if l.2 then (1 : ℤ) else -1).sum - w.length) := by
  induction w with
  | nil => simp
  | cons l w ih =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨i, s⟩ := l
    cases s
    · exact ⟨m - 1, by simp only [List.map_cons, List.sum_cons, List.length_cons]; push_cast; linarith⟩
    · exact ⟨m, by simp only [List.map_cons, List.sum_cons, List.length_cons]; push_cast; linarith⟩

/-- The determinant of a word is the sign of its writhe parity. -/
theorem det_word (hu : q * u = 1) (hb : (q + u) * b = 1) (w : List (Fin 2 × Bool)) :
    (word q u b w).det = (-1) ^ w.length := by
  induction w with
  | nil => simp [word_nil]
  | cons l w ih =>
    rw [word_cons, det_mul, ih, List.length_cons, pow_succ']
    congr 1
    have h2 := s2_det (b := b) hu hb
    have h1 : (s1 q u).det = -1 := by simp [s1, det_fin_two]; linear_combination hu
    obtain ⟨i, s⟩ := l
    fin_cases i <;> cases s <;> simp only [word, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil, mul_one, Fin.zero_eta, Fin.mk_one]
    · simp [s1inv_eq, det_fin_two]; linear_combination hu
    · exact h1
    · have h := congrArg det (s2_mul_inv (b := b) hu hb)
      rw [det_mul, h2, det_one] at h; linear_combination -h
    · exact h2

/-- **The sign `h ↦ -h` acts on a word by its parity.** -/
theorem word_neg (w : List (Fin 2 × Bool)) :
    word (-q) (-u) (-b) w = (-1 : R) ^ w.length • word q u b w := by
  induction w with
  | nil => simp [word_nil]
  | cons l w ih =>
    have hl : word (-q) (-u) (-b) [l] = (-1 : R) • word q u b [l] := by
      obtain ⟨i, s⟩ := l
      fin_cases i <;> cases s <;>
        · ext i j
          fin_cases i <;> fin_cases j <;> simp [word, s1, s1inv, s2, s2inv] <;> ring
    rw [word_cons, ih, hl, smul_mul_smul_comm, ← word_cons, List.length_cons, pow_succ']

theorem word_at_zero (hu : q * u = 1) (hb : (q + u) * b = 1) (h0 : q - u = 0)
    (w : List (Fin 2 × Bool)) :
    (Even w.length → word q u b w = 1 ∨ word q u b w = s1 q u * s2 q u b ∨
        word q u b w = s2 q u b * s1 q u) ∧
      (Odd w.length → word q u b w = s1 q u ∨ word q u b w = s2 q u b ∨
        word q u b w = s1 q u * s2 q u b * s1 q u) := by
  have hA : s1 q u * s1 q u = 1 := by rw [s1_quad hu, h0, zero_smul, zero_add]
  have hB : s2 q u b * s2 q u b = 1 := by rw [s2_quad hu hb, h0, zero_smul, zero_add]
  have hbr := braid (b := b) hu hb
  obtain ⟨iA, iB⟩ := generators_self_inverse_at_zero (b := b) h0
  induction w with
  | nil => simp [word_nil]
  | cons l w ih =>
    have hl : word q u b [l] = s1 q u ∨ word q u b [l] = s2 q u b := by
      obtain ⟨i, s⟩ := l
      fin_cases i <;> cases s <;> simp [word, iA, iB]
    have c1 : ∀ X : Matrix (Fin 2) (Fin 2) R, s1 q u * (s1 q u * X) = X := fun X => by
      rw [← mul_assoc, hA, one_mul]
    have c2 : ∀ X : Matrix (Fin 2) (Fin 2) R, s2 q u b * (s2 q u b * X) = X := fun X => by
      rw [← mul_assoc, hB, one_mul]
    have c3 : s2 q u b * (s1 q u * s2 q u b * s1 q u) = s1 q u * s2 q u b := by
      rw [hbr, mul_assoc, c2]
    rw [word_cons, List.length_cons]
    constructor
    · intro h
      rcases ih.2 (by rwa [Nat.even_add_one, Nat.not_even_iff_odd] at h) with e | e | e <;>
        rcases hl with f | f <;> rw [e, f]
      · exact Or.inl hA
      · exact Or.inr (Or.inr rfl)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hB
      · right; right; rw [mul_assoc, c1]
      · right; left; exact c3
    · intro h
      rcases ih.1 (by rwa [Nat.odd_add_one, Nat.not_odd_iff_even] at h) with e | e | e <;>
        rcases hl with f | f <;> rw [e, f]
      · left; rw [mul_one]
      · right; left; rw [mul_one]
      · right; left; exact c1 _
      · right; right; rw [hbr, mul_assoc]
      · right; right; rw [mul_assoc]
      · left; exact c2 _

/-- **At `h = 0` every word of odd writhe has trace `0`.** -/
theorem odd_word_at_zero (hu : q * u = 1) (hb : (q + u) * b = 1) (h0 : q - u = 0)
    {w : List (Fin 2 × Bool)} (hw : Odd w.length) : (word q u b w).trace = 0 := by
  rcases (word_at_zero hu hb h0 w).2 hw with e | e | e <;> rw [e]
  · rw [trace_s1, h0]
  · rw [s2_trace hu hb, h0]
  · exact (electron_cartan_free hu hb).1

/-- **At `h = 0` every word of even writhe has trace `2` or `-1`.** -/
theorem even_word_at_zero (hu : q * u = 1) (hb : (q + u) * b = 1) (h0 : q - u = 0)
    {w : List (Fin 2 × Bool)} (hw : Even w.length) :
    (word q u b w).trace = 2 ∨ (word q u b w).trace = -1 := by
  rcases (word_at_zero hu hb h0 w).1 hw with e | e | e <;> rw [e]
  · left; simp
  · right; exact trace_s1_s2 hu hb
  · right; rw [trace_mul_comm]; exact trace_s1_s2 hu hb

end Ring

section Ordered

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {q u b : S}

/-- **Away from `h = 0` no other word is a multiple of its mirror**: not `σ₀ⁿ` (neutrino, pion,
gluon, `W`, `Z`, Higgs boson), not `σ₀ⁿσ₁⁻¹` (muon, tau), for any `n ≥ 1`. -/
theorem others_ne_mirror (hu : q * u = 1) (hb : (q + u) * b = 1) (hh : q - u ≠ 0) {n : ℕ}
    (hn : n ≠ 0) (c : S) :
    s1inv q u ^ n ≠ c • s1 q u ^ n ∧ s1inv q u ^ n * s2 q u b ≠ c • ladder q u b n := by
  have key : q ^ (4 * n) ≠ 1 := by
    intro h
    rw [show 4 * n = 2 * (2 * n) by ring, pow_mul] at h
    have h2 : q ^ 2 = 1 := (pow_eq_one_iff_of_nonneg (sq_nonneg q) (by omega)).mp h
    exact hh (by linear_combination u * h2 - q * hu)
  refine ⟨fun h => key (s1_pow_mirror hu h), fun h => key (ladder_mirror hu hb ?_ h)⟩
  intro x hx
  exact (mul_eq_zero.mp hx).resolve_right (by positivity)

/-- **Muon and tau are not conjugate to their mirrors** on the block. -/
theorem muon_tau_not_conj (hu : q * u = 1) (hb : (q + u) * b = 1) (hh : q - u ≠ 0)
    (P : (Matrix (Fin 2) (Fin 2) S)ˣ) :
    (P : Matrix (Fin 2) (Fin 2) S) * ladder q u b 4 * (P⁻¹ : (Matrix (Fin 2) (Fin 2) S)ˣ)
        ≠ s1inv q u ^ 4 * s2 q u b ∧
      (P : Matrix (Fin 2) (Fin 2) S) * ladder q u b 6 * (P⁻¹ : (Matrix (Fin 2) (Fin 2) S)ˣ)
        ≠ s1inv q u ^ 6 * s2 q u b := by
  obtain ⟨-, -, h4, h6⟩ := other_words_trace_ne_zero hu hb hh
  have go : ∀ k : ℕ, (ladder q u b (2 * k)).trace ≠ 0 →
      (P : Matrix (Fin 2) (Fin 2) S) * ladder q u b (2 * k) * (P⁻¹ : (Matrix (Fin 2) (Fin 2) S)ˣ)
        ≠ s1inv q u ^ (2 * k) * s2 q u b := by
    intro k hk h
    have ht := congrArg trace h
    rw [trace_mul_comm, ← mul_assoc, Units.inv_mul, one_mul, ladder_trace_mirror hb] at ht
    exact hk (by linarith)
  exact ⟨go 2 h4, go 3 h6⟩

end Ordered

end QOU.StandardModel.ParticleSelfDuality
