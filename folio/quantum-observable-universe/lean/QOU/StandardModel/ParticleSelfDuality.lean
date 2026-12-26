import QOU.StandardModel.PhotonElectronDuality

set_option autoImplicit false

/-!
# Particle words and their mirror words on the blocks of `H₃(q)`

The antiparticle word is the mirror word: every crossing is reversed, `σᵢ ↦ σᵢ⁻¹ = σᵢ - h`,
`h = q - q⁻¹`. The setting is `IsBlock`: an algebra with the relations and the trace of the `(2,1)`
block, with no basis chosen.

* `electron_eq_mirror`: the electron word and its mirror are the same element of the block.
* `electron_one_dim`: on the one-dimensional blocks `σ₀, σ₁ ↦ q` and `σ₀, σ₁ ↦ -q⁻¹` they agree
  exactly when `q⁶ = 1`.
* `pow_mirror`, `ladder_mirror`: if the mirror of `σ₀ⁿ` is a multiple of `σ₀ⁿ`, then `q^{4n} = 1`; if
  the mirror of `σ₀ⁿσ₁⁻¹`, `n` even, is a multiple of it, then `h(h² + 3) = 0`.
* `even_pow_conj`: `σ₀^{2k}` is conjugate to its mirror when `h² + 3` is a unit.
* `others_ne_mirror`, `muon_tau_not_conj`: over an ordered ring with `h ≠ 0` no other word treated is
  a multiple of its mirror, and muon and tau are not conjugate to theirs.
* `generators_self_inverse_at_zero`: at `h = 0` every generator is its own inverse, so every word is
  its own mirror.
* `writhe_parity`, `word_neg`, `odd_word_at_zero`, `even_word_at_zero`: the parity of the writhe. The
  sign change `h ↦ -h` multiplies the element of a word by `(-1)^length`; at `h = 0` an odd word has
  trace `0` and an even word has trace `2` or `-1`. So a trace that vanishes for all `h` forces odd
  parity. That is not sufficient: `σ₀` is odd and has trace `h`, and electron and muon both have
  writhe `3`.

The assignment of words to particles is an ansatz of the corpus (`Particles/Words.lean`). The
strand weights, which carry the charge, are not seen by the block.

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §4.2
-/

namespace QOU.StandardModel.ParticleSelfDuality

open QOU.StandardModel.PhotonElectronDuality

section Block

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h q u : R} {a b : A} {τ : A → R}

/-- **The electron word equals its mirror on the block**, and it has square `1`. -/
theorem electron_eq_mirror (H : IsBlock h a b τ) :
    a * b * a = (a - h • (1 : A)) * (b - h • (1 : A)) * (a - h • (1 : A)) ∧
      (a * b * a) * (a * b * a) = 1 := by
  refine ⟨?_, H.electron_sq⟩
  rw [mul_assoc a b a, H.electron_eq]
  simp only [mul_sub, sub_mul, mul_add, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, mul_assoc,
    H.aa, H.aab, H.ba]
  module

/-- On the one-dimensional blocks electron and mirror agree exactly when `q⁶ = 1`. -/
theorem electron_one_dim (hu : q * u = 1) :
    (q * q * q = u * u * u ↔ q ^ 6 = 1) ∧
      (-u * -u * -u = -q * -q * -q ↔ q ^ 6 = 1) := by
  have h3 : q ^ 3 * u ^ 3 = 1 := by rw [← mul_pow, hu, one_pow]
  constructor <;> constructor <;> intro e
  · linear_combination q ^ 3 * e + h3
  · linear_combination u ^ 3 * e - q ^ 3 * h3
  · linear_combination q ^ 3 * e + h3
  · linear_combination u ^ 3 * e - q ^ 3 * h3

/-! ### The other words -/

/-- `σ₀⁻ⁿσ₀ⁿ = 1`. -/
theorem inv_pow_mul_pow (H : IsBlock h a b τ) (n : ℕ) : a ^ n * (a - h • (1 : A)) ^ n = 1 := by
  have hc : Commute a (a - h • (1 : A)) := by
    show a * (a - h • (1 : A)) = (a - h • (1 : A)) * a
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
  rw [← hc.mul_pow, hc.eq, H.a_inv, one_pow]

/-- `σ₀` acts on `σ₀ + q⁻¹` by `q` and on `σ₀ - q` by `-q⁻¹`. -/
theorem eigen (H : IsBlock (q - u) a b τ) (hu : q * u = 1) (n : ℕ) :
    a ^ n * (a + u • (1 : A)) = q ^ n • (a + u • (1 : A)) ∧
      a ^ n * (a - q • (1 : A)) = (-u) ^ n • (a - q • (1 : A)) := by
  have h1 : a * (a + u • (1 : A)) = q • (a + u • (1 : A)) := by
    rw [mul_add, H.aa, mul_smul_comm, mul_one, smul_add, smul_smul, hu]; module
  have h2 : a * (a - q • (1 : A)) = (-u) • (a - q • (1 : A)) := by
    rw [mul_sub, H.aa, mul_smul_comm, mul_one, smul_sub, smul_smul,
      show -u * q = -1 by linear_combination -hu]; module
  induction n with
  | zero => simp
  | succ n ih =>
    constructor
    · rw [pow_succ, mul_assoc, h1, mul_smul_comm, ih.1, smul_smul, pow_succ']
    · rw [pow_succ, mul_assoc, h2, mul_smul_comm, ih.2, smul_smul, pow_succ']

/-- If the mirror of `σ₀ⁿ` is a multiple of `σ₀ⁿ`, then `q^{4n} = 1`. -/
theorem pow_mirror (H : IsBlock (q - u) a b τ) (hu : q * u = 1) {d : R} (hd : (q + u) * d = 1)
    {n : ℕ} {c : R} (e : (a - (q - u) • (1 : A)) ^ n = c • a ^ n) : q ^ (4 * n) = 1 := by
  have h1 : (1 : A) = c • a ^ (2 * n) := by
    rw [← inv_pow_mul_pow H n, e, mul_smul_comm, ← pow_add, two_mul]
  obtain ⟨e1, e2⟩ := eigen H hu (2 * n)
  have t1 : τ (a + u • (1 : A)) = q + u := by rw [H.add, H.smul, H.ta, H.one]; ring
  have t2 : τ (a - q • (1 : A)) = -(q + u) := by rw [H.sub, H.smul, H.ta, H.one]; ring
  have f1 : c * q ^ (2 * n) = 1 := by
    have := congrArg (fun x => τ (x * (a + u • (1 : A)))) h1
    simp only [one_mul, smul_mul_assoc, e1, H.smul, t1] at this
    linear_combination -d * this + (1 - c * q ^ (2 * n)) * hd
  have f2 : c * u ^ (2 * n) = 1 := by
    have := congrArg (fun x => τ (x * (a - q • (1 : A)))) h1
    simp only [one_mul, smul_mul_assoc, e2, H.smul, t2, (even_two_mul n).neg_pow] at this
    linear_combination d * this + (1 - c * u ^ (2 * n)) * hd
  have h3 : q ^ (2 * n) * u ^ (2 * n) = 1 := by rw [← mul_pow, hu, one_pow]
  have h4 : q ^ (4 * n) = q ^ (2 * n) * q ^ (2 * n) := by rw [← pow_add]; congr 1; ring
  rw [h4]
  linear_combination f1 - (q ^ (2 * n)) ^ 2 * f2 + q ^ (2 * n) * c * h3

/-- If the mirror of `σ₀ⁿσ₁⁻¹` is a multiple of it, then `h(h² + 3) = 0`. -/
theorem ladder_mirror (H : IsBlock h a b τ) {n : ℕ} {c : R}
    (e : (a - h • (1 : A)) ^ n * b = c • ladder h a b n) : h * (h ^ 2 + 3) = 0 := by
  have h1 : b = c • (a ^ (2 * n) * (b - h • (1 : A))) := by
    have := congrArg (a ^ n * ·) e
    simp only [ladder, mul_smul_comm] at this
    rwa [← mul_assoc, inv_pow_mul_pow H, one_mul, ← mul_assoc, ← pow_add, ← two_mul] at this
  have hb : (b - h • (1 : A)) * b = 1 := by
    rw [sub_mul, H.bb, smul_mul_assoc, one_mul, add_sub_cancel_left]
  have h2 : h • b + 1 = c • a ^ (2 * n) := by
    rw [← H.bb]; nth_rewrite 1 [h1]
    rw [smul_mul_assoc, mul_assoc, hb, mul_one]
  have h3 : a * (h • b + 1) = (h • b + 1) * a := by
    rw [h2, mul_smul_comm, smul_mul_assoc, ← pow_succ, ← pow_succ']
  have h4 := congrArg (fun x => τ (a * b * x)) h3
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, mul_assoc, H.ba,
    H.aa, H.bb, H.aab, H.bab, mul_sub] at h4
  simp only [H.add, H.sub, H.smul, H.one, H.ta, H.tb, H.tab] at h4
  linear_combination -h4

/-- `P = σ₀σ₁ - σ₁σ₀` carries `σ₀^{2k}` to its mirror, and `P² = -(h² + 3)`. So the words of the pion,
gluon, `W`, `Z` and Higgs boson are conjugate to their mirrors when `h² + 3` is a unit. -/
theorem even_pow_conj (H : IsBlock h a b τ) (k : ℕ) :
    (a * b - b * a) * a ^ (2 * k) = (a - h • (1 : A)) ^ (2 * k) * (a * b - b * a) ∧
      (a * b - b * a) * (a * b - b * a) = -(h ^ 2 + 3) • (1 : A) := by
  have h1 : (a * b - b * a) * a = -(a - h • (1 : A)) * (a * b - b * a) := by
    simp only [neg_mul, mul_sub, sub_mul, smul_mul_assoc, one_mul, mul_assoc, H.aab, H.aa, H.ba,
      mul_add, add_mul, mul_smul_comm, mul_one]
    module
  constructor
  · have h2 : ∀ n : ℕ, (a * b - b * a) * a ^ n = (-(a - h • (1 : A))) ^ n * (a * b - b * a) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, h1, ← mul_assoc, ← pow_succ]
    rw [h2, (even_two_mul k).neg_pow]
  · simp only [mul_sub, sub_mul, mul_assoc, H.bab, H.aab, H.aa, H.bb, H.ba, mul_add,
      add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
    module

/-- The mirror of `σ₀ⁿσ₁⁻¹`, `n` even, has the opposite trace. -/
theorem ladder_trace_mirror (H : IsBlock h a b τ) (k : ℕ) :
    τ ((a - h • (1 : A)) ^ (2 * k) * b) = -τ (ladder h a b (2 * k)) := by
  have hi : (a - h • (1 : A)) * (a - h • (1 : A)) = -h • (a - h • (1 : A)) + 1 := by
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, H.aa]; module
  have r : ∀ n, τ ((a - h • (1 : A)) ^ (n + 2) * b)
      = -h * τ ((a - h • (1 : A)) ^ (n + 1) * b) + τ ((a - h • (1 : A)) ^ n * b) := by
    intro n
    rw [pow_succ', pow_succ', ← mul_assoc, hi, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc,
      one_mul, H.add, H.smul]
  have s := fun n => H.trace_ladder_succ_succ n 1
  simp only [mul_one] at s
  obtain ⟨b0, b1, -, -⟩ := H.trace_ladder_base
  have key : ∀ k : ℕ, τ ((a - h • (1 : A)) ^ (2 * k) * b) = -τ (ladder h a b (2 * k)) ∧
      τ ((a - h • (1 : A)) ^ (2 * k + 1) * b) = τ (ladder h a b (2 * k + 1)) := by
    intro k
    induction k with
    | zero =>
      constructor
      · simp [b0, H.tb]
      · simp only [mul_zero, zero_add, pow_one, b1, sub_mul, smul_mul_assoc, one_mul, H.sub, H.smul,
          H.tab, H.tb]
        ring
    | succ k ih =>
      have e1 : τ ((a - h • (1 : A)) ^ (2 * (k + 1)) * b) = -τ (ladder h a b (2 * (k + 1))) := by
        rw [show 2 * (k + 1) = 2 * k + 2 by ring, r, s, ih.1, ih.2]; ring
      refine ⟨e1, ?_⟩
      rw [show 2 * (k + 1) + 1 = 2 * k + 1 + 2 by ring, r, s, ih.2,
        show 2 * k + 1 + 1 = 2 * (k + 1) by ring, e1]
      ring
  exact (key k).1

/-- At `h = 0` every generator is its own inverse. -/
theorem generators_self_inverse_at_zero (h0 : h = 0) :
    a - h • (1 : A) = a ∧ b - h • (1 : A) = b := by simp [h0]

/-! ### Parity -/

/-- The element of a word on the block. -/
def word (h : R) (a b : A) (w : List (Fin 2 × Bool)) : A :=
  (w.map fun l => match l with
    | (0, true) => a
    | (0, false) => a - h • (1 : A)
    | (1, true) => b
    | (1, false) => b - h • (1 : A)).prod

theorem word_nil : word h a b [] = 1 := rfl

theorem word_cons (l : Fin 2 × Bool) (w : List (Fin 2 × Bool)) :
    word h a b (l :: w) = word h a b [l] * word h a b w := by simp [word]

/-- The number of letters has the parity of the writhe. -/
theorem writhe_parity (w : List (Fin 2 × Bool)) :
    Even ((w.map fun l => if l.2 then (1 : ℤ) else -1).sum - w.length) := by
  induction w with
  | nil => simp
  | cons l w ih =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨i, s⟩ := l
    cases s
    · exact ⟨m - 1, by
        simp only [List.map_cons, List.sum_cons, List.length_cons]; push_cast; linarith⟩
    · exact ⟨m, by
        simp only [List.map_cons, List.sum_cons, List.length_cons]; push_cast; linarith⟩

/-- `-σ₀`, `-σ₁` satisfy the relations of the block for `-h`, with the trace of `ab` unchanged. -/
theorem isBlock_neg (H : IsBlock h a b τ) : IsBlock (-h) (-a) (-b) τ where
  aa := by rw [neg_mul_neg, H.aa]; module
  bb := by rw [neg_mul_neg, H.bb]; module
  ba := by rw [neg_mul_neg, neg_mul_neg, H.ba]; module
  add := H.add
  smul := H.smul
  comm := H.comm
  one := H.one
  ta := by have := H.smul (-1) a; rw [neg_one_smul] at this; rw [this, H.ta]; ring
  tb := by have := H.smul (-1) b; rw [neg_one_smul] at this; rw [this, H.tb]; ring
  tab := by rw [neg_mul_neg, H.tab]

/-- **The sign `h ↦ -h` acts on a word by its parity.** -/
theorem word_neg (w : List (Fin 2 × Bool)) :
    word (-h) (-a) (-b) w = (-1 : R) ^ w.length • word h a b w := by
  induction w with
  | nil => simp [word_nil]
  | cons l w ih =>
    have hl : word (-h) (-a) (-b) [l] = (-1 : R) • word h a b [l] := by
      obtain ⟨i, s⟩ := l
      fin_cases i <;> cases s <;> simp [word] <;> abel
    rw [word_cons, ih, hl, smul_mul_smul_comm, ← word_cons, List.length_cons, pow_succ']

theorem word_at_zero (H : IsBlock h a b τ) (h0 : h = 0) (w : List (Fin 2 × Bool)) :
    (Even w.length → word h a b w = 1 ∨ word h a b w = a * b ∨ word h a b w = b * a) ∧
      (Odd w.length → word h a b w = a ∨ word h a b w = b ∨ word h a b w = a * b * a) := by
  have hA : a * a = 1 := by rw [H.aa, h0, zero_smul, zero_add]
  have hB : b * b = 1 := by rw [H.bb, h0, zero_smul, zero_add]
  have hbr := H.braid
  induction w with
  | nil => simp [word_nil]
  | cons l w ih =>
    have hl : word h a b [l] = a ∨ word h a b [l] = b := by
      obtain ⟨i, s⟩ := l
      fin_cases i <;> cases s <;> simp [word, h0]
    have c1 : ∀ X : A, a * (a * X) = X := fun X => by rw [← mul_assoc, hA, one_mul]
    have c2 : ∀ X : A, b * (b * X) = X := fun X => by rw [← mul_assoc, hB, one_mul]
    have c3 : b * (a * b * a) = a * b := by rw [hbr, mul_assoc, c2]
    rw [word_cons, List.length_cons]
    constructor
    · intro hn
      rcases ih.2 (by rwa [Nat.even_add_one, Nat.not_even_iff_odd] at hn) with e | e | e <;>
        rcases hl with f | f <;> rw [e, f]
      · exact Or.inl hA
      · exact Or.inr (Or.inr rfl)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hB
      · right; right; rw [mul_assoc, c1]
      · right; left; exact c3
    · intro hn
      rcases ih.1 (by rwa [Nat.odd_add_one, Nat.not_odd_iff_even] at hn) with e | e | e <;>
        rcases hl with f | f <;> rw [e, f]
      · left; rw [mul_one]
      · right; left; rw [mul_one]
      · right; left; exact c1 _
      · right; right; rw [hbr, mul_assoc]
      · right; right; rw [mul_assoc]
      · left; exact c2 _

/-- **At `h = 0` every word of odd writhe has trace `0`.** -/
theorem odd_word_at_zero (H : IsBlock h a b τ) (h0 : h = 0) {w : List (Fin 2 × Bool)}
    (hw : Odd w.length) : τ (word h a b w) = 0 := by
  rcases (word_at_zero H h0 w).2 hw with e | e | e <;> rw [e]
  · rw [H.ta, h0]
  · rw [H.tb, h0]
  · exact H.electron_cartan_free.1

/-- **At `h = 0` every word of even writhe has trace `2` or `-1`.** -/
theorem even_word_at_zero (H : IsBlock h a b τ) (h0 : h = 0) {w : List (Fin 2 × Bool)}
    (hw : Even w.length) : τ (word h a b w) = 2 ∨ τ (word h a b w) = -1 := by
  rcases (word_at_zero H h0 w).1 hw with e | e | e <;> rw [e]
  · exact Or.inl H.one
  · exact Or.inr H.tab
  · right; rw [H.comm]; exact H.tab

end Block

/-! ### Over an ordered ring -/

section Ordered

variable {S A : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] [Ring A] [Algebra S A]
  {q u : S} {a b : A} {τ : A → S}

/-- **No other word is a multiple of its mirror when `h ≠ 0`**: not `σ₀ⁿ`, not `σ₀ⁿσ₁⁻¹`, `n ≥ 1`. -/
theorem others_ne_mirror (H : IsBlock (q - u) a b τ) (hu : q * u = 1) {d : S}
    (hd : (q + u) * d = 1) (hh : q - u ≠ 0) {n : ℕ} (hn : n ≠ 0) (c : S) :
    (a - (q - u) • (1 : A)) ^ n ≠ c • a ^ n ∧
      (a - (q - u) • (1 : A)) ^ n * b ≠ c • ladder (q - u) a b n := by
  constructor
  · intro e
    have h1 := pow_mirror H hu hd e
    have h2 : (q ^ 2) ^ (2 * n) = 1 := by rw [← pow_mul]; convert h1 using 2; ring
    have h3 : q ^ 2 = 1 := (pow_eq_one_iff_of_nonneg (sq_nonneg q) (by omega)).mp h2
    exact hh (by linear_combination u * h3 - q * hu)
  · intro e
    exact mul_ne_zero hh (by positivity) (ladder_mirror H e)

/-- **Muon and tau are not conjugate to their mirrors on the block when `h ≠ 0`.** -/
theorem muon_tau_not_conj (H : IsBlock (q - u) a b τ) (hu : q * u = 1) (hh : q - u ≠ 0) (P : Aˣ) :
    ↑P * ladder (q - u) a b 4 * ↑P⁻¹ ≠ (a - (q - u) • (1 : A)) ^ 4 * b ∧
      ↑P * ladder (q - u) a b 6 * ↑P⁻¹ ≠ (a - (q - u) • (1 : A)) ^ 6 * b := by
  obtain ⟨-, -, h4, h6⟩ := other_words_trace_ne_zero H hu hh
  have key : ∀ k : ℕ, τ (ladder (q - u) a b (2 * k)) ≠ 0 →
      ↑P * ladder (q - u) a b (2 * k) * ↑P⁻¹ ≠ (a - (q - u) • (1 : A)) ^ (2 * k) * b := by
    intro k h0 e
    have h1 := congrArg τ e
    rw [ladder_trace_mirror H, H.comm, ← mul_assoc, Units.inv_mul, one_mul] at h1
    exact h0 (by linarith)
  exact ⟨key 2 h4, key 3 h6⟩

end Ordered

end QOU.StandardModel.ParticleSelfDuality
