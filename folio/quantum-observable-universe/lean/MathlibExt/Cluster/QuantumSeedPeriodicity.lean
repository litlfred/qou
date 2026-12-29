import MathlibExt.Cluster.QuantumSeedMutation

/-!
# Alternating mutations of a quantum seed are periodic

If `ε i j * ε j i = -c` with `c ≤ 3`, then `h + 2 = 4, 5, 6, 8` mutations at `i, j, i, j, …` give
back the seed, up to exchanging `i` and `j` when `c = 1`:

* `matSeq_closing` for the exchange matrix;
* `quantum_seed_periodic` for all the coordinates.

The coordinates at which one mutates form a quantum Y-system, and the exponents of any other
coordinate solve its tropical recursion. This is proved for `0 ≤ ε i j`; for the other sign the
sequence of mutations is read backwards.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, formula (16) and Proposition 3.8. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumSeed

open QuantumMutation QuantumRankTwo QuantumYSystem Seed

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {I : Type*} [DecidableEq I]

/-- The sequence `i, j, i, j, …`. -/
def alt (i j : I) : ℕ → I
  | 0 => i
  | n + 1 => alt j i n

/-- The exchange matrices after alternating mutations at `i` and `j`. -/
def matSeq (ε : I → I → ℤ) (i j : I) : ℕ → I → I → ℤ
  | 0 => ε
  | n + 1 => mutE (matSeq ε i j n) (alt i j n)

section

variable {i j : I}

omit [DecidableEq I] in
theorem alt_add_two (i j : I) (n : ℕ) : alt i j (n + 2) = alt i j n := by
  induction n generalizing i j with
  | zero => rfl
  | succ n ih => exact ih j i

omit [DecidableEq I] in
theorem alt_ne (hij : i ≠ j) (n : ℕ) : alt i j (n + 1) ≠ alt i j n := by
  induction n generalizing i j with
  | zero => exact hij.symm
  | succ n ih => exact ih hij.symm

omit [DecidableEq I] in
theorem alt_cases (i j : I) (n : ℕ) :
    alt i j n = i ∧ alt i j (n + 1) = j ∨ alt i j n = j ∧ alt i j (n + 1) = i := by
  induction n generalizing i j with
  | zero => exact Or.inl ⟨rfl, rfl⟩
  | succ n ih =>
    rcases ih i j with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact Or.inr ⟨h', by rw [alt_add_two, h]⟩
    · exact Or.inl ⟨h', by rw [alt_add_two, h]⟩

omit [DecidableEq I] in
theorem ne_alt {l : I} (hi : l ≠ i) (hj : l ≠ j) (n : ℕ) : l ≠ alt i j n := by
  rcases alt_cases i j n with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] <;> assumption

end

variable {m : I → ℤ} {ε : I → I → ℤ} {i j : I} {c : ℕ} {r : ℤ → ℤ} {s : ℤ}

theorem IsSkew.matSeq (h : IsSkew m ε) (i j : I) (n : ℕ) : IsSkew m (matSeq ε i j n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact ih.mutE _

/-- The two entries between `i` and `j`. -/
theorem matSeq_pair (hr : ∀ t, r (t + 2) = r t) (h0 : r s = -ε j i) (h1 : r (s + 1) = ε i j)
    (n : ℕ) : matSeq ε i j n (alt i j n) (alt i j (n + 1)) = r (s + n + 1) ∧
      matSeq ε i j n (alt i j (n + 1)) (alt i j n) = -r (s + n) := by
  induction n with
  | zero => simp only [Nat.cast_zero, add_zero, h0, h1, neg_neg]; exact ⟨rfl, rfl⟩
  | succ n ih =>
    rw [alt_add_two]
    change mutE _ _ _ _ = _ ∧ mutE _ _ _ _ = _
    rw [mutE_left, mutE_right, ih.1, ih.2, neg_neg, Nat.cast_succ, ← add_assoc]
    exact ⟨by rw [add_assoc _ 1 1]; exact (hr _).symm, rfl⟩

/-- The entries from another index: the exponents solve the tropical recursion. -/
theorem matSeq_row (hij : i ≠ j) (hr : ∀ t, r (t + 2) = r t) (h0 : r s = -ε j i)
    (h1 : r (s + 1) = ε i j) (hp : ∀ t, 0 ≤ r t) {l : I} (hi : l ≠ i) (hj : l ≠ j) :
    ∃ a, Tropical r a ∧ ∀ n : ℕ, matSeq ε i j n l (alt i j n) = a (s + n) ∧
      matSeq ε i j n l (alt i j (n + 1)) = -a (s + n - 1) := by
  obtain ⟨a, ha, a0, a1⟩ := exists_tropical r s (ε l i) (ε l j + ε i j * max (ε l i) 0)
  refine ⟨a, ha, fun n => ?_⟩
  induction n with
  | zero =>
    have := ha s
    simp only [Nat.cast_zero, add_zero]
    refine ⟨a0.symm, ?_⟩
    change ε l j = _
    rw [a1, a0, h1] at this
    linarith
  | succ n ih =>
    have h2 := (matSeq_pair (ε := ε) hr h0 h1 n).1
    have h3 := ha (s + n)
    rw [alt_add_two, Nat.cast_succ, ← add_assoc, add_sub_cancel_right]
    change mutE _ _ _ _ = _ ∧ mutE _ _ _ _ = _
    rw [mutE_right, mutE_other _ (ne_alt hi hj n) (alt_ne hij n), ih.1, ih.2, h2]
    refine ⟨?_, rfl⟩
    have := hp (s + n + 1)
    rw [bump, neg_neg, max_eq_left this, max_eq_right (by omega : -r (s + n + 1) ≤ 0)]
    linarith

/-- The entries to another index. -/
theorem matSeq_col (hij : i ≠ j) (hr : ∀ t, r (t + 2) = r t) (h0 : r s = -ε j i)
    (h1 : r (s + 1) = ε i j) (hp : ∀ t, 0 ≤ r t) {l : I} (hi : l ≠ i) (hj : l ≠ j) :
    ∃ b : ℤ → ℤ, (∀ t, b (t + 1) + b (t - 1) = r t * max (b t) 0) ∧
      ∀ n : ℕ, matSeq ε i j n (alt i j n) l = -b (s + n) ∧
        matSeq ε i j n (alt i j (n + 1)) l = b (s + n - 1) := by
  obtain ⟨b, hb', b0, b1⟩ := exists_tropical (fun t => r (t + 1)) s (-ε i l)
    (-ε j l - ε j i * max (-ε i l) 0)
  have hb : ∀ t, b (t + 1) + b (t - 1) = r t * max (b t) 0 := fun t => by
    rw [hb' t]; exact congrArg (· * _) (by rw [← hr t]; exact congrArg r (add_assoc t 1 1))
  refine ⟨b, hb, fun n => ?_⟩
  induction n with
  | zero =>
    have := hb s
    simp only [Nat.cast_zero, add_zero]
    refine ⟨by rw [b0, neg_neg]; rfl, ?_⟩
    change ε j l = _
    rw [b1, b0, h0] at this
    linarith
  | succ n ih =>
    have h2 := (matSeq_pair (ε := ε) hr h0 h1 n).2
    have h3 := hb (s + n)
    rw [alt_add_two, Nat.cast_succ, ← add_assoc, add_sub_cancel_right]
    change mutE _ _ _ _ = _ ∧ mutE _ _ _ _ = _
    rw [mutE_left, mutE_other _ (alt_ne hij n) (ne_alt hi hj n), ih.1, ih.2, h2]
    refine ⟨?_, neg_neg _⟩
    have := hp (s + n)
    simp only [bump, neg_neg]
    rw [max_eq_left this, max_eq_right (by omega : -r (s + n) ≤ 0)]
    linarith

/-- The entries between two other indices. -/
theorem matSeq_rest (hc : OfType c r) (hij : i ≠ j) (h0 : r s = -ε j i)
    (h1 : r (s + 1) = ε i j) (hp : ∀ t, 0 ≤ r t) {l l' : I} (hi : l ≠ i) (hj : l ≠ j)
    (hi' : l' ≠ i) (hj' : l' ≠ j) : matSeq ε i j (coxeterNumber c + 2) l l' = ε l l' := by
  obtain ⟨a, ha, hA⟩ := matSeq_row hij hc.add_two h0 h1 hp hi hj
  obtain ⟨b, hb, hB⟩ := matSeq_col hij hc.add_two h0 h1 hp hi' hj'
  let E : ℤ → ℤ := fun t =>
    Multiplicative.toAdd (shift (fun t => Multiplicative.ofAdd (bump (a t) (b t))) t)
  have hE : ∀ t, E (t + 1) = E t + bump (a t) (b t) := fun t => by
    simp only [E, shift_add_one, toAdd_mul, toAdd_ofAdd]
  have key : ∀ n : ℕ, matSeq ε i j n l l' = ε l l' + E (s + n) - E s := by
    intro n
    induction n with
    | zero => rw [Nat.cast_zero, add_zero, add_sub_cancel_right]; rfl
    | succ n ih =>
      change mutE _ _ _ _ = _
      rw [mutE_other _ (ne_alt hi hj n) (ne_alt hi' hj' n), ih, (hA n).1, (hB n).1, neg_neg,
        Nat.cast_succ, ← add_assoc, hE]
      ring
  rw [key, bump_periodic hc ha hb hE s]
  ring

/-- **The exchange matrix returns after `h + 2` alternating mutations**, up to the permutation
that sends `i` and `j` to the next two terms of the sequence `i, j, i, …`. -/
theorem matSeq_periodic (hε : IsSkew m ε) (hc : OfType c r) (hij : i ≠ j) (h0 : r s = -ε j i)
    (h1 : r (s + 1) = ε i j) (hp : ∀ t, 0 ≤ r t) {σ : I → I}
    (σi : σ i = alt i j (coxeterNumber c + 2)) (σj : σ j = alt i j (coxeterNumber c + 2 + 1))
    (σl : ∀ l, l ≠ i → l ≠ j → σ l = l) (a b : I) :
    matSeq ε i j (coxeterNumber c + 2) (σ a) (σ b) = ε a b := by
  have hd := (hε.matSeq i j (coxeterNumber c + 2)).diag
  have P := matSeq_pair (ε := ε) hc.add_two h0 h1 (coxeterNumber c + 2)
  have hT := hc.periodic
  rw [show s + ((coxeterNumber c + 2 : ℕ) : ℤ) + 1 = s + 1 + period c by ring, hT, hT, h0, h1,
    neg_neg] at P
  have row : ∀ l, l ≠ i → l ≠ j →
      matSeq ε i j (coxeterNumber c + 2) l (σ i) = ε l i ∧
      matSeq ε i j (coxeterNumber c + 2) l (σ j) = ε l j := fun l hi hj => by
    obtain ⟨a, ha, hA⟩ := matSeq_row hij hc.add_two h0 h1 hp hi hj
    have p := ha.periodic hc
    have z := hA 0
    simp only [Nat.cast_zero, add_zero] at z
    rw [σi, σj, (hA _).1, (hA _).2, p s,
      show s + ((coxeterNumber c + 2 : ℕ) : ℤ) - 1 = s - 1 + period c by ring, p, ← z.1, ← z.2]
    exact ⟨rfl, rfl⟩
  have col : ∀ l, l ≠ i → l ≠ j →
      matSeq ε i j (coxeterNumber c + 2) (σ i) l = ε i l ∧
      matSeq ε i j (coxeterNumber c + 2) (σ j) l = ε j l := fun l hi hj => by
    obtain ⟨b, hb, hB⟩ := matSeq_col hij hc.add_two h0 h1 hp hi hj
    have p : Function.Periodic b (period c) := by
      have h2 : Tropical r fun t => b (t + 1) := fun t => by
        have := hb (t + 1)
        rw [add_sub_cancel_right] at this
        dsimp only; rwa [sub_add_cancel]
      intro t
      have := h2.periodic hc (t - 1)
      rwa [show t - 1 + period c + 1 = t + period c by ring, sub_add_cancel] at this
    have z := hB 0
    simp only [Nat.cast_zero, add_zero] at z
    rw [σi, σj, (hB _).1, (hB _).2, p s,
      show s + ((coxeterNumber c + 2 : ℕ) : ℤ) - 1 = s - 1 + period c by ring, p, ← z.1, ← z.2]
    exact ⟨rfl, rfl⟩
  by_cases ai : a = i
  · by_cases bi : b = i
    · rw [ai, bi, hd, hε.diag]
    by_cases bj : b = j
    · rw [ai, bj, σi, σj, P.1]
    rw [ai, σl b bi bj, (col b bi bj).1]
  by_cases aj : a = j
  · by_cases bi : b = i
    · rw [aj, bi, σi, σj, P.2]
    by_cases bj : b = j
    · rw [aj, bj, hd, hε.diag]
    rw [aj, σl b bi bj, (col b bi bj).2]
  rw [σl a ai aj]
  by_cases bi : b = i
  · rw [bi, (row a ai aj).1]
  by_cases bj : b = j
  · rw [bj, (row a ai aj).2]
  rw [σl b bi bj, matSeq_rest hc hij h0 h1 hp ai aj bi bj]

/-! ### The coordinates -/

section Coordinates

variable {q : Rˣ} {x : ℕ → I → Aˣ} {u : ℕ → ℤ → Aˣ}

/-- **The coordinates return after `h + 2` alternating mutations**, for `0 ≤ ε i j`. -/
theorem coord_periodic_of_nonneg (hε : IsSkew m ε) (hc : OfType c r) (hij : i ≠ j)
    (h0 : r s = -ε j i) (h1 : r (s + 1) = ε i j) (hp : ∀ t, 0 ≤ r t)
    (hx : QC q (2 * (ε i j * m j)) (x 0 i) (x 0 j))
    (h : ∀ n, n < coxeterNumber c + 2 →
      IsQMut q m (matSeq ε i j n) (alt i j n) (u n) (x n) (x (n + 1))) {σ : I → I}
    (σi : σ i = alt i j (coxeterNumber c + 2)) (σj : σ j = alt i j (coxeterNumber c + 2 + 1))
    (σl : ∀ l, l ≠ i → l ≠ j → σ l = l) (l : I) :
    x (coxeterNumber c + 2) (σ l) = x 0 l := by
  let κ : Rˣ := q ^ (ε i j * m j)
  let Q : ℤ → Rˣ := fun t => if Even (t - s) then q ^ m i else q ^ m j
  let z : ℤ → Aˣ := fun t => x (t - s).toNat (alt i j (t - s).toNat)
  let v : ℤ → ℤ → Aˣ := fun t => u (t - s).toNat
  have hz : ∀ n : ℕ, z (s + n) = x n (alt i j n) := fun n => by simp [z]
  have hv : ∀ n : ℕ, v (s + n) = u n := fun n => by simp [v]
  have hQ : ∀ n : ℕ, Q (s + n) = q ^ m (alt i j n) := fun n => by
    simp only [Q, add_sub_cancel_left, Int.even_coe_nat]
    induction n using Nat.twoStepInduction with
    | zero => simp [alt]
    | one => simp [alt]
    | more n ih _ => rw [alt_add_two, ← ih]; simp [Nat.even_add]
  have par : ∀ t, r t = r (if Even (t - s) then s else s + 1) := fun t => by
    have hrk : ∀ t k : ℤ, r (t + 2 * k) = r t := fun t k => by
      have : Function.Periodic r 2 := hc.add_two
      rw [mul_comm]; exact this.int_mul k t
    rcases Int.even_or_odd' (t - s) with ⟨k, hk | hk⟩
    · rw [if_pos ⟨k, by omega⟩, show t = s + 2 * k by omega, hrk]
    · rw [if_neg (by rw [Int.not_even_iff_odd]; exact ⟨k, hk⟩), show t = s + 1 + 2 * k by omega,
        hrk]
  have hP : Params Q r κ :=
    { perQ := fun t => by
        have : Even (t + 1 - s) ↔ Even (t - 1 - s) := by
          rw [show t + 1 - s = t - 1 - s + 2 by ring, Int.even_add]; simp
        simp only [Q, this]
      perR := fun t => by rw [← hc.add_two (t - 1)]; congr 1; ring
      pow := fun t => by
        rw [par t]
        by_cases ht : Even (t - s)
        · simp only [Q, if_pos ht, h0, κ]
          rw [← zpow_mul]; congr 1; have := hε.skew i j; linarith
        · simp only [Q, if_neg ht, h1, κ]
          rw [← zpow_mul, mul_comm] }
  have h2T : 2 ≤ coxeterNumber c := by
    have := hc.le; interval_cases c <;> decide
  -- the exchange relation
  have rel : ∀ n : ℕ, n + 2 ≤ coxeterNumber c + 2 →
      z (s + n) * x (n + 2) (alt i j n) = shift (u (n + 1)) (r (s + n + 1)) := fun n hn => by
    have a1 := (h (n + 1) (by omega)).other (alt i j n) (alt_ne hij n).symm
    have a2 := (h n (by omega)).centre
    have a3 := (matSeq_pair (ε := ε) hc.add_two h0 h1 (n + 1)).2
    rw [alt_add_two] at a3
    rw [a1, a2, a3, hz, mul_inv_cancel_left, factor_of_nonpos (by have := hp (s + (n + 1 : ℕ)); omega),
      neg_neg, Nat.cast_succ, add_assoc]
  have hu : ∀ t, s ≤ t → t < s + period c → Factors (Q t) (z t : A) (v t) := fun t t0 t1 => by
    obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = s + n := ⟨(t - s).toNat, by omega⟩
    rw [hQ, hz, hv]
    exact (h n (by simp only [period] at t1; omega)).factors
  have hrel : ∀ t, s < t → t + 1 < s + period c → z (t - 1) * z (t + 1) = shift (v t) (r t) :=
    fun t t0 t1 => by
      obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = s + n + 1 := ⟨(t - s - 1).toNat, by omega⟩
      have e1 := hz (n + 2)
      have e2 := hv (n + 1)
      push_cast at e1 e2
      rw [alt_add_two] at e1
      rw [add_sub_cancel_right, add_assoc, add_assoc, show (1 : ℤ) + 1 = 2 by rfl, e1,
        rel n (by push_cast at t1; omega), ← e2, add_assoc s]
  have hcomm : z s * z (s + 1) = sc A (κ ^ (2 : ℤ)) * (z (s + 1) * z s) := by
    have e0 := hz 0
    have e1 := hz 1
    simp only [Nat.cast_zero, add_zero, Nat.cast_one] at e0 e1
    have a := (h 0 (by omega)).qc hij.symm hx
    have b := (h 0 (by omega)).centre
    change x 1 i = (x 0 i)⁻¹ at b
    change QC q _ (x 1 i) (x 1 j) at a
    rw [b] at a
    have := a.inv_left
    rw [inv_inv, neg_neg] at this
    rw [e0, e1]
    change x 0 i * x 1 j = _ * (x 1 j * x 0 i)
    rw [this, ← zpow_mul]
    congr 3
    ring
  obtain ⟨w1, w2⟩ := window_wrap hc hP hu hrel hcomm
  have t1 : s + (period c - 1) = s + ((coxeterNumber c + 1 : ℕ) : ℤ) := by
    push_cast [period]; ring
  have t2 : s + (period c - 2) = s + (coxeterNumber c : ℤ) := by push_cast [period]; ring
  by_cases li : l = i
  · have h3 := rel (coxeterNumber c) le_rfl
    rw [t1, t2, hv] at w2
    have z0 := hz 0
    rw [Nat.cast_zero, add_zero] at z0
    rw [Nat.cast_succ, ← add_assoc, ← h3, z0] at w2
    rw [li, σi, alt_add_two]
    exact (mul_left_cancel w2).symm
  by_cases lj : l = j
  · have h3 := (h (coxeterNumber c + 1) (by omega)).centre
    have h4 := (h 0 (by omega)).other j hij.symm
    change x 1 j = x 0 j * factor _ _ _ (ε j i) at h4
    have z1 := hz 1
    have v0 := hv 0
    rw [Nat.cast_one] at z1
    rw [Nat.cast_zero, add_zero] at v0
    change z (s + 1) = x 1 j at z1
    have hji : ε j i ≤ 0 := by have := hp s; omega
    rw [t1, hz, z1, h4, v0, h0, factor_of_nonpos hji, ← mul_assoc] at w1
    rw [lj, σj, alt_add_two, h3]
    exact inv_eq_of_mul_eq_one_right (mul_eq_right.1 w1)
  rw [σl l li lj]
  obtain ⟨a, ha, hA⟩ := matSeq_row hij hc.add_two h0 h1 hp li lj
  refine window_periodic hc hP hu hrel hcomm ha (W := fun n => x n l) fun n hn => ?_
  have hn' : n < coxeterNumber c + 2 := by simp only [period] at hn; omega
  (try dsimp only)
  rw [(h n hn').other l (ne_alt li lj n), (hA n).1, hQ, hz, hv]

/-- The commutation relation of the two coordinates at which one mutates. -/
theorem qc_seq (hε : IsSkew m ε) (hij : i ≠ j) (hx : QC q (2 * (ε i j * m j)) (x 0 i) (x 0 j)) {T : ℕ}
    (h : ∀ n, n < T → IsQMut q m (matSeq ε i j n) (alt i j n) (u n) (x n) (x (n + 1))) (n : ℕ)
    (hn : n ≤ T) :
    QC q (2 * (matSeq ε i j n (alt i j n) (alt i j (n + 1)) * m (alt i j (n + 1))))
      (x n (alt i j n)) (x n (alt i j (n + 1))) := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    have := ((h n (by omega)).qc (alt_ne hij n) (ih (by omega))).symm
    rw [alt_add_two]
    change QC q (2 * (mutE _ _ _ _ * _)) _ _
    rw [mutE_right, neg_mul, (hε.matSeq i j n).skew (alt i j (n + 1)) (alt i j n)]
    simpa only [neg_neg] using this

omit [DecidableEq I] in
/-- The sequence `i, j, i, …` read backwards. -/
theorem alt_reverse (i j : I) {T : ℕ} (n : ℕ) (hn : n ≤ T) :
    alt (alt i j (T + 1)) (alt i j T) n = alt i j (T + 1 - n) := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n ih _ =>
    rw [alt_add_two, ih (by omega), show T + 1 - n = T + 1 - (n + 2) + 2 by omega, alt_add_two]

theorem matSeq_reverse (ε : I → I → ℤ) (i j : I) {T : ℕ} (n : ℕ) (hn : n ≤ T) :
    matSeq (matSeq ε i j T) (alt i j (T + 1)) (alt i j T) n = matSeq ε i j (T - n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change mutE _ _ = _
    obtain ⟨k, hk⟩ : ∃ k, T - n = k + 1 := ⟨T - n - 1, by omega⟩
    rw [ih (by omega), alt_reverse i j n (by omega), hk, show T + 1 - n = k + 2 by omega,
      show T - (n + 1) = k by omega, alt_add_two]
    exact mutE_mutE _ _

/-- The permutation of the indices after `h + 2` mutations: `i` and `j` are exchanged in type
`A₂`, where `h + 2 = 5`. -/
def closing (i j : I) (c : ℕ) : Equiv.Perm I := if c = 1 then Equiv.swap i j else 1

theorem closing_spec (i j : I) (hc : c ≤ 3) :
    closing i j c i = alt i j (coxeterNumber c + 2) ∧
      closing i j c j = alt i j (coxeterNumber c + 2 + 1) ∧
      ∀ l, l ≠ i → l ≠ j → closing i j c l = l := by
  interval_cases c
  · exact ⟨rfl, rfl, fun _ _ _ => rfl⟩
  · exact ⟨Equiv.swap_apply_left i j, Equiv.swap_apply_right i j,
      fun l hi hj => Equiv.swap_apply_of_ne_of_ne hi hj⟩
  · exact ⟨rfl, rfl, fun _ _ _ => rfl⟩
  · exact ⟨rfl, rfl, fun _ _ _ => rfl⟩

theorem closing_symm (i j : I) (c : ℕ) : closing j i c = closing i j c := by
  rw [closing, closing, Equiv.swap_comm]

theorem closing_closing (i j : I) (c : ℕ) (l : I) : closing i j c (closing i j c l) = l := by
  unfold closing; split
  · exact Equiv.swap_apply_self i j l
  · rfl

omit [DecidableEq I] in
/-- The numbers `r` for two entries of the matrix. -/
theorem exists_ofType (hε : IsSkew m ε) (hc : c ≤ 3) (h : ε i j * ε j i = -c) (h0 : 0 ≤ ε i j) :
    ∃ r s, OfType c r ∧ r s = -ε j i ∧ r (s + 1) = ε i j ∧ ∀ t, 0 ≤ r t := by
  have h1 : 0 ≤ -ε j i := by
    have := hε.skew i j
    have p := hε.pos i
    by_contra hn
    have : 0 ≤ ε i j * m j := mul_nonneg h0 (hε.pos j).le
    have : 0 < ε j i * m i := mul_pos (by omega) p
    omega
  have hr0 : 0 ≤ r₀ c := by unfold r₀; split <;> norm_num
  let r : ℤ → ℤ := fun t => if Even t then r₀ c else c
  have hr : OfType c r :=
    { le := hc
      even := fun k => if_pos (even_two_mul k)
      odd := fun k => if_neg (by simp) }
  have hp : ∀ t, 0 ≤ r t := fun t => by
    simp only [r]; split
    · exact hr0
    · exact Int.natCast_nonneg c
  have key : (-ε j i = r₀ c ∧ ε i j = c) ∨ (-ε j i = c ∧ ε i j = r₀ c) := by
    have hz : ε i j = 0 ↔ ε j i = 0 := by
      have e := hε.skew i j
      constructor <;> intro hh <;> rw [hh] at e
      · have : ε j i * m i = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_right (hε.pos i).ne'
      · have : ε i j * m j = 0 := by linarith
        exact (mul_eq_zero.1 this).resolve_right (hε.pos j).ne'
    generalize ε i j = a at *
    obtain ⟨b, hb⟩ : ∃ b, ε j i = -b := ⟨-ε j i, by ring⟩
    rw [hb] at h h1 hz ⊢
    rw [neg_neg] at h1 ⊢
    have hab : a * b = c := by linarith
    clear hb hp hr hr0 r h
    interval_cases c
    · have : a = 0 := by
        rcases mul_eq_zero.1 (hab.trans rfl) with e | e
        · exact e
        · exact hz.2 (by omega)
      have hb := hz.1 this
      exact Or.inl ⟨by simp [r₀]; omega, this⟩
    all_goals
      have ha : a ≠ 0 := by rintro rfl; simp at hab
      have hb : b ≠ 0 := by rintro rfl; simp at hab
      have hr : ∀ c : ℕ, c ≠ 0 → r₀ c = 1 := fun c hc => if_neg hc
      have a3 : a ≤ 3 := (le_mul_of_one_le_right h0 (by omega : 1 ≤ b)).trans (by rw [hab]; norm_num)
      have b3 : b ≤ 3 := (le_mul_of_one_le_left h1 (by omega : 1 ≤ a)).trans (by rw [hab]; norm_num)
      rw [hr _ (by norm_num)]
      interval_cases a <;> interval_cases b <;> omega
  rcases key with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · exact ⟨r, 0, hr, by rw [e1]; exact hr.even 0, by rw [e2]; exact hr.odd 0, hp⟩
  · exact ⟨r, 1, hr, by rw [e1]; exact hr.odd 0, by rw [e2]; exact hr.even 1, hp⟩

/-- The two entries at the end of the sequence, for `ε i j ≤ 0`: read backwards, the sequence
starts with a nonnegative entry. -/
theorem reverse_entries (hε : IsSkew m ε) (hcε : ε i j * ε j i = -c) (h0 : ε i j ≤ 0) (T : ℕ) :
    matSeq ε i j T (alt i j (T + 1)) (alt i j T) * matSeq ε i j T (alt i j T) (alt i j (T + 1))
      = -c ∧ 0 ≤ matSeq ε i j T (alt i j (T + 1)) (alt i j T) := by
  let r : ℤ → ℤ := fun t => if Even t then -ε j i else ε i j
  have r2 : ∀ t, r (t + 2) = r t := fun t => by simp [r, Int.even_add]
  have P := matSeq_pair (ε := ε) (i := i) (j := j) (s := 0) r2 (if_pos Even.zero)
    (if_neg (by decide)) T
  have hji : 0 ≤ ε j i := by
    have e := hε.skew i j
    have := mul_nonneg_of_nonpos_of_nonpos h0 (neg_nonpos.2 (hε.pos j).le)
    have := hε.pos i
    by_contra hn
    have := mul_neg_of_neg_of_pos (not_le.1 hn) this
    linarith
  have hrr : ∀ t, r t * r (t + 1) = c ∧ r t ≤ 0 := fun t => by
    simp only [r, Int.even_add_one]
    split
    all_goals simp_all
    all_goals linarith
  rw [P.1, P.2]
  have := hrr (0 + T)
  exact ⟨by linarith [this.1], by linarith [this.2]⟩

theorem closing_reverse (i j : I) (c T : ℕ) :
    closing (alt i j (T + 1)) (alt i j T) c = closing i j c := by
  rcases alt_cases i j T with ⟨e, e'⟩ | ⟨e, e'⟩ <;> rw [e, e']
  exact closing_symm i j c

/-- **The exchange matrix returns** after `h + 2` alternating mutations, up to exchanging `i` and
`j` for `c = 1`. -/
theorem matSeq_closing (hε : IsSkew m ε) (hij : i ≠ j) (hc : c ≤ 3) (hcε : ε i j * ε j i = -c)
    (a b : I) :
    matSeq ε i j (coxeterNumber c + 2) (closing i j c a) (closing i j c b) = ε a b := by
  rcases le_total 0 (ε i j) with h0 | h0
  · obtain ⟨r, s, hr, r0, r1, hp⟩ := exists_ofType hε hc hcε h0
    obtain ⟨σi, σj, σl⟩ := closing_spec i j hc
    exact matSeq_periodic hε hr hij r0 r1 hp σi σj σl a b
  obtain ⟨hc', h0'⟩ := reverse_entries hε hcε h0 (coxeterNumber c + 2)
  have hε' := hε.matSeq i j (coxeterNumber c + 2)
  obtain ⟨r', s, hr, r0, r1, hp⟩ := exists_ofType hε' hc hc' h0'
  obtain ⟨σi, σj, σl⟩ := closing_spec (alt i j (coxeterNumber c + 2 + 1))
    (alt i j (coxeterNumber c + 2)) hc
  have M := matSeq_periodic hε' hr (alt_ne hij _) r0 r1 hp σi σj σl
  rw [closing_reverse, matSeq_reverse ε i j _ le_rfl, Nat.sub_self] at M
  have := M (closing i j c a) (closing i j c b)
  rw [closing_closing, closing_closing] at this
  exact this.symm

/-- **Fock and Goncharov, the relations of Proposition 3.8.** Let `ε i j * ε j i = -c` with
`c ≤ 3`, and mutate a quantum seed alternately at `i` and `j`, `h + 2 = 4, 5, 6, 8` times. All the
coordinates return, up to exchanging `i` and `j` for `c = 1`. Only the commutation relation of the
coordinates `i` and `j` is used. For the exchange matrix see `matSeq_closing`. -/
theorem quantum_seed_periodic (hε : IsSkew m ε) (hij : i ≠ j) (hc : c ≤ 3)
    (hcε : ε i j * ε j i = -c) (hx : QC q (2 * (ε i j * m j)) (x 0 i) (x 0 j))
    (h : ∀ n, n < coxeterNumber c + 2 →
      IsQMut q m (matSeq ε i j n) (alt i j n) (u n) (x n) (x (n + 1))) (l : I) :
    x (coxeterNumber c + 2) (closing i j c l) = x 0 l := by
  rcases le_total 0 (ε i j) with h0 | h0
  · obtain ⟨r, s, hr, r0, r1, hp⟩ := exists_ofType hε hc hcε h0
    obtain ⟨σi, σj, σl⟩ := closing_spec i j hc
    exact coord_periodic_of_nonneg hε hr hij r0 r1 hp hx h σi σj σl l
  -- the other sign: read the sequence backwards
  generalize hT : coxeterNumber c + 2 = T at h ⊢
  obtain ⟨hc', h0'⟩ := reverse_entries hε hcε h0 T
  have hε' := hε.matSeq i j T
  have key := (qc_seq hε hij hx h T le_rfl).symm
  rw [← mul_neg, ← hε'.skew] at key
  obtain ⟨r', s, hr, r0, r1, hp⟩ := exists_ofType hε' hc hc' h0'
  obtain ⟨σi, σj, σl⟩ := closing_spec (alt i j (T + 1)) (alt i j T) hc
  have X := coord_periodic_of_nonneg (q := q) (x := fun n => x (T - n))
    (u := fun n => invFactors (q ^ m (alt i j (T - (n + 1)))) (x (T - (n + 1)) (alt i j (T - (n + 1))))
      (u (T - (n + 1)))) hε' hr (alt_ne hij T) r0 r1 hp key (fun n hn => by
        rw [hT] at hn
        obtain ⟨k, hk⟩ : ∃ k, T - n = k + 1 := ⟨T - n - 1, by omega⟩
        have := (h k (by omega)).symm
        rw [matSeq_reverse ε i j n hn.le, alt_reverse i j n hn.le]
        (try dsimp only)
        rw [hk, show T + 1 - n = k + 2 by omega, show T - (n + 1) = k by omega, alt_add_two]
        exact this) σi σj σl
  rw [closing_reverse, hT] at X
  simp only [Nat.sub_self, Nat.sub_zero] at X
  have := X (closing i j c l)
  rw [closing_closing] at this
  exact this.symm

end Coordinates

end MathlibExt.Cluster.QuantumSeed
