/-
Deck involution `q ↦ q⁻¹` and its three shadows (N5 mirror bit, N32 antiparticle
reading, N66 root sign), plus the quantum-pressure identity.

Ring-first: `R` is any commutative ring, `q : Rˣ`; Hecke generators live in any
`R`-algebra `A`. No division and no order.
-/
import MathlibExt.QuantumSixJ.QInt
import Mathlib.Algebra.Algebra.Basic
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

namespace DeckInvolution

variable {R : Type*} [CommRing R]

/-- `h(q) = q − q⁻¹`. -/
def hq (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)
/-- `δ(q) = q + q⁻¹` (loop value). -/
def dq (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)
/-- Quantum-pressure gap `Q = δ − 2 = (q − 1)²/q`. -/
def pq (q : Rˣ) : R := dq q - 2

/-! ### The deck involution on scalars -/

theorem hq_inv (q : Rˣ) : hq q⁻¹ = - hq q := by simp [hq]
theorem dq_inv (q : Rˣ) : dq q⁻¹ = dq q := by simp [dq, add_comm]
theorem pq_inv (q : Rˣ) : pq q⁻¹ = pq q := by simp [pq, dq_inv]

theorem pq_eq (q : Rˣ) : pq q * (q : R) = ((q : R) - 1) ^ 2 := by
  have h1 : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  simp only [pq, dq]; linear_combination h1

/-- **Quantum pressure fixes `h` up to sign:** `h² = Q (Q + 4)`. -/
theorem hq_sq (q : Rˣ) : hq q ^ 2 = pq q * (pq q + 4) := by
  have h1 : ((q : R)) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp only [hq, pq, dq]; linear_combination (-4 : R) * h1

/-- Equivalently `h² = δ² − 4`: the discriminant of `x² − δx + 1`. -/
theorem hq_sq' (q : Rˣ) : hq q ^ 2 = dq q ^ 2 - 4 := by
  rw [hq_sq]; simp only [pq]; ring

/-! ### N5: the mirror bit is the deck bit on the Hecke relation

`IsHecke c T`: generators `T i` with `T i² = c T i + 1`, the braid relation on
adjacent indices and commutation on distant ones. At `c = h(q)` this is the Hecke
algebra at `q`; at `c = h(q⁻¹) = −c` it is the Hecke algebra at `q⁻¹`. -/

variable {A : Type*} [Ring A] [Algebra R A]

structure IsHecke {n : ℕ} (c : R) (T : Fin n → A) : Prop where
  quad : ∀ i, T i * T i = algebraMap R A c * T i + 1
  braid : ∀ i j : Fin n, (i : ℕ) + 1 = j → T i * T j * T i = T j * T i * T j
  far : ∀ i j : Fin n, (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i → T i * T j = T j * T i

/-- The mirror of a generator, `T − c`. -/
def mir {n : ℕ} (c : R) (T : Fin n → A) : Fin n → A := fun i => T i - algebraMap R A c

theorem mir_mul {n : ℕ} {c : R} {T : Fin n → A} (H : IsHecke c T) (i : Fin n) :
    T i * mir c T i = 1 := by
  simp only [mir, mul_sub, H.quad i, Algebra.commutes]; abel

theorem mul_mir {n : ℕ} {c : R} {T : Fin n → A} (H : IsHecke c T) (i : Fin n) :
    mir c T i * T i = 1 := by
  simp only [mir, sub_mul, H.quad i, Algebra.commutes]; abel

/-- Inverses of a braiding pair braid. -/
theorem braid_inv {a b a' b' : A} (ha : a * a' = 1) (ha' : a' * a = 1)
    (hb : b * b' = 1) (hb' : b' * b = 1) (h : a * b * a = b * a * b) :
    a' * b' * a' = b' * a' * b' := by
  have e1 : a' * b' * a' * (b * a * b) = 1 := by
    rw [← h]
    calc a' * b' * a' * (a * b * a) = a' * b' * (a' * a) * b * a := by simp only [mul_assoc]
      _ = a' * (b' * b) * a := by rw [ha']; simp only [mul_one, mul_assoc]
      _ = 1 := by rw [hb', mul_one, ha']
  have e2 : b * a * b * (b' * a' * b') = 1 := by
    calc b * a * b * (b' * a' * b') = b * a * (b * b') * a' * b' := by simp only [mul_assoc]
      _ = b * (a * a') * b' := by rw [hb]; simp only [mul_one, mul_assoc]
      _ = 1 := by rw [ha, mul_one, hb]
  calc a' * b' * a' = a' * b' * a' * (b * a * b * (b' * a' * b')) := by rw [e2, mul_one]
    _ = a' * b' * a' * (b * a * b) * (b' * a' * b') := by simp only [mul_assoc]
    _ = b' * a' * b' := by rw [e1, one_mul]

/-- **Mirror = deck.** The mirrored generators `T⁻¹ = T − c` satisfy the Hecke
relations at `−c`, i.e. at `q⁻¹` when `c = h(q)`. -/
theorem IsHecke.mir {n : ℕ} {c : R} {T : Fin n → A} (H : IsHecke c T) :
    IsHecke (-c) (mir c T) where
  quad i := by
    have q := H.quad i
    simp only [DeckInvolution.mir, map_neg, sub_mul, mul_sub, neg_mul, q,
      Algebra.commutes]
    abel
  braid i j hij := braid_inv (mir_mul H i) (mul_mir H i) (mir_mul H j) (mul_mir H j)
    (H.braid i j hij)
  far i j hij := by
    simp only [DeckInvolution.mir, sub_mul, mul_sub, H.far i j hij, Algebra.commutes]
    abel

/-- The deck is an involution on generators: mirroring twice returns `T`. -/
theorem mir_mir {n : ℕ} (c : R) (T : Fin n → A) : mir (-c) (mir c T) = T := by
  funext i; simp [mir]

/-- Hecke at `q` gives Hecke at `q⁻¹` by mirroring. -/
theorem IsHecke.deck {n : ℕ} {q : Rˣ} {T : Fin n → A} (H : IsHecke (hq q) T) :
    IsHecke (hq q⁻¹) (DeckInvolution.mir (hq q) T) := by
  rw [hq_inv]; exact H.mir

/-- Markov parameter under the mirror: a linear functional with
`τ (x * T) = z τ x` has `τ (x * T⁻¹) = (z − c) τ x`. The mirror word reads at `q⁻¹`
with the trace parameter shifted by `−h(q)`; equality of the two readings needs the
trace at `q⁻¹` to carry that parameter. -/
theorem markov_mir (τ : A →ₗ[R] R) (c z : R) (t x : A)
    (hz : τ (x * t) = z * τ x) :
    τ (x * (t - algebraMap R A c)) = (z - c) * τ x := by
  rw [mul_sub, map_sub, hz, ← Algebra.commutes, ← Algebra.smul_def, map_smul,
    smul_eq_mul]; ring

/-- **The sl₂ (Jones) Markov trace is mirror-compatible.** Its parameter is
`z(q) = q² / [2]`. The mirror shifts it to `z(q) − h(q)`, which is `z(q⁻¹) = q⁻² / [2]`.
So the mirror word read at `q` equals the word read at `q⁻¹` for this trace. -/
theorem jones_param_deck (q : Rˣ) (z : R) (hz : z * dq q = (q : R) ^ 2) :
    (z - hq q) * dq q⁻¹ = ((q⁻¹ : Rˣ) : R) ^ 2 := by
  rw [dq_inv]; simp only [hq, dq] at hz ⊢
  linear_combination hz

/-- Quantum integer `[n]`: the canonical `qInt` at the loop value `δ = q + q⁻¹`, so
`[n+2] = δ [n+1] − [n]`. -/
def qnum (q : Rˣ) (n : ℕ) : R := MathlibExt.QuantumSixJ.qInt (dq q) n

@[simp] theorem qnum_zero (q : Rˣ) : qnum q 0 = 0 := rfl
@[simp] theorem qnum_one (q : Rˣ) : qnum q 1 = 1 := rfl
theorem qnum_add_two (q : Rˣ) (n : ℕ) :
    qnum q (n + 2) = dq q * qnum q (n + 1) - qnum q n := rfl

theorem qnum_mul_hq (q : Rˣ) : ∀ n, qnum q n * hq q = (q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n
  | 0 => by simp
  | 1 => by simp [hq]
  | (n + 2) => by
    have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have e1 := qnum_mul_hq q (n + 1)
    have e0 := qnum_mul_hq q n
    rw [qnum_add_two]
    simp only [dq, hq] at e1 e0 ⊢
    linear_combination ((q : R) + ((q⁻¹ : Rˣ) : R)) * e1 - e0 +
      (((q : R) ^ n - ((q⁻¹ : Rˣ) : R) ^ n)) * h1

/-- `[n]` is deck-invariant. -/
theorem qnum_inv (q : Rˣ) : ∀ n, qnum q⁻¹ n = qnum q n
  | 0 => rfl
  | 1 => rfl
  | (n + 2) => by
    rw [qnum_add_two, qnum_add_two, dq_inv, qnum_inv q (n + 1), qnum_inv q n]

/-- **The `sl_N` Markov trace is mirror-compatible, for every `N`.** Its parameter is
`z = q^N / [N]`. The mirror shifts it to `z − h`, which is `q^{−N} / [N]`, its value at `q⁻¹`.
So a mirror word read at `q` is the word read at `q⁻¹` for the `sl_N` trace (colour: `N = 3`). -/
theorem slN_param_deck (q : Rˣ) (N : ℕ) (z : R) (hz : z * qnum q N = (q : R) ^ N) :
    (z - hq q) * qnum q⁻¹ N = ((q⁻¹ : Rˣ) : R) ^ N := by
  rw [qnum_inv]
  linear_combination hz - qnum_mul_hq q N

/-- The colour case `N = 3`: `z₃ = q³ / [3]` maps to `q⁻³ / [3]`. -/
theorem sl3_param_deck (q : Rˣ) (z : R) (hz : z * qnum q 3 = (q : R) ^ 3) :
    (z - hq q) * qnum q⁻¹ 3 = ((q⁻¹ : Rˣ) : R) ^ 3 :=
  slN_param_deck q 3 z hz

/-- A product (two-channel) Markov parameter `z₁ z₂` on `W ⊠ V`: the mirror acts on each channel,
and each factor moves to its value at `q⁻¹`, so the product moves to the product at `q⁻¹`. -/
theorem product_param_deck (q : Rˣ) (N₁ N₂ : ℕ) (z₁ z₂ : R)
    (h₁ : z₁ * qnum q N₁ = (q : R) ^ N₁) (h₂ : z₂ * qnum q N₂ = (q : R) ^ N₂) :
    ((z₁ - hq q) * (z₂ - hq q)) * (qnum q⁻¹ N₁ * qnum q⁻¹ N₂) =
      ((q⁻¹ : Rˣ) : R) ^ N₁ * ((q⁻¹ : Rˣ) : R) ^ N₂ := by
  rw [← slN_param_deck q N₁ z₁ h₁, ← slN_param_deck q N₂ z₂ h₂]; ring

/-! ### N12: bar parity is `δ`-parity

The bar involution of a Laurent sum `f = Σ cₙ qⁿ` is `f̄ = Σ cₙ q⁻ⁿ`. Its even part `f + f̄` lies in
`k[δ]` (it descends to the vacuum ring), and its odd part `f − f̄` is `h` times an element of
`k[δ]`. So a bar-even quantity is a polynomial in the loop value, and a bar-odd one carries one
factor of `h = q − q⁻¹`. -/

section Parity

variable {k : Type*} [CommRing k] [Algebra k R]

/-- `k[δ]`, the subalgebra generated by the loop value. -/
abbrev loopAlg (k : Type*) [CommRing k] [Algebra k R] (q : Rˣ) : Subalgebra k R :=
  Algebra.adjoin k {dq q}

theorem dq_mem (q : Rˣ) : dq q ∈ loopAlg k q := Algebra.subset_adjoin rfl

/-- `qⁿ + q⁻ⁿ ∈ k[δ]` (Chebyshev recursion `s_{n+2} = δ s_{n+1} − s_n`). -/
theorem symm_mem (q : Rˣ) : ∀ n : ℕ,
    (q : R) ^ n + ((q⁻¹ : Rˣ) : R) ^ n ∈ loopAlg k q
  | 0 => by
    have : ((q : R) ^ 0 + ((q⁻¹ : Rˣ) : R) ^ 0) = algebraMap k R 2 := by
      rw [map_ofNat]; simp; norm_num
    rw [this]; exact Subalgebra.algebraMap_mem _ _
  | 1 => by simpa [dq] using dq_mem (k := k) q
  | (n + 2) => by
    have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    have e : (q : R) ^ (n + 2) + ((q⁻¹ : Rˣ) : R) ^ (n + 2) =
        dq q * ((q : R) ^ (n + 1) + ((q⁻¹ : Rˣ) : R) ^ (n + 1)) -
          ((q : R) ^ n + ((q⁻¹ : Rˣ) : R) ^ n) := by
      simp only [dq]
      linear_combination (-((q : R) ^ n + ((q⁻¹ : Rˣ) : R) ^ n)) * h1
    rw [e]
    exact Subalgebra.sub_mem _ (Subalgebra.mul_mem _ (dq_mem q) (symm_mem q (n + 1)))
      (symm_mem q n)

/-- `[n] ∈ k[δ]`. -/
theorem qnum_mem (q : Rˣ) : ∀ n : ℕ, qnum q n ∈ loopAlg k q
  | 0 => Subalgebra.zero_mem _
  | 1 => Subalgebra.one_mem _
  | (n + 2) => Subalgebra.sub_mem _ (Subalgebra.mul_mem _ (dq_mem q) (qnum_mem q (n + 1)))
      (qnum_mem q n)

/-- Even part of a monomial: `qᵐ + q⁻ᵐ ∈ k[δ]` for every integer `m`. -/
theorem zsymm_mem (q : Rˣ) (m : ℤ) :
    ((q ^ m : Rˣ) : R) + ((q ^ (-m) : Rˣ) : R) ∈ loopAlg k q := by
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩
  · simpa [zpow_natCast, zpow_neg, inv_pow] using symm_mem (k := k) q n
  · simpa [zpow_natCast, zpow_neg, inv_pow, add_comm] using symm_mem (k := k) q n

/-- Odd part of a monomial: `qᵐ − q⁻ᵐ = h · g` with `g ∈ k[δ]`. -/
theorem zanti_mem (q : Rˣ) (m : ℤ) : ∃ g ∈ loopAlg k q,
    ((q ^ m : Rˣ) : R) - ((q ^ (-m) : Rˣ) : R) = hq q * g := by
  rcases Int.eq_nat_or_neg m with ⟨n, rfl | rfl⟩
  · refine ⟨qnum q n, qnum_mem q n, ?_⟩
    rw [mul_comm, qnum_mul_hq]; simp [zpow_natCast, zpow_neg]
  · refine ⟨-qnum q n, Subalgebra.neg_mem _ (qnum_mem q n), ?_⟩
    rw [mul_neg, mul_comm, qnum_mul_hq]; simp [zpow_natCast, zpow_neg]

/-- A Laurent sum `Σ_{m ∈ s} cₘ qᵐ` and its bar `Σ cₘ q⁻ᵐ`. -/
def lsum (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) : R := ∑ m ∈ s, c m • ((q ^ m : Rˣ) : R)
def lbar (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) : R := ∑ m ∈ s, c m • ((q ^ (-m) : Rˣ) : R)

/-- The bar is the deck: reading a Laurent sum at `q⁻¹` is its bar. -/
theorem lsum_inv (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) : lsum q⁻¹ s c = lbar q s c := by
  simp [lsum, lbar, inv_zpow']

/-- **Bar-even part descends to `k[δ]`.** -/
theorem even_part_mem (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) :
    lsum q s c + lbar q s c ∈ loopAlg k q := by
  rw [lsum, lbar, ← Finset.sum_add_distrib]
  refine Subalgebra.sum_mem _ fun m _ => ?_
  rw [← smul_add]; exact Subalgebra.smul_mem _ (zsymm_mem q m) _

/-- **Bar-odd part is `h` times an element of `k[δ]`.** -/
theorem odd_part_mem (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) :
    ∃ g ∈ loopAlg k q, lsum q s c - lbar q s c = hq q * g := by
  induction s using Finset.induction_on with
  | empty => exact ⟨0, Subalgebra.zero_mem _, by simp [lsum, lbar]⟩
  | insert a s ha ih =>
    obtain ⟨g, hg, e⟩ := ih
    obtain ⟨g₁, hg₁, e₁⟩ := zanti_mem (k := k) q a
    refine ⟨c a • g₁ + g, Subalgebra.add_mem _ (Subalgebra.smul_mem _ hg₁ _) hg, ?_⟩
    have : lsum q (insert a s) c - lbar q (insert a s) c =
        c a • (((q ^ a : Rˣ) : R) - ((q ^ (-a) : Rˣ) : R)) + (lsum q s c - lbar q s c) := by
      simp only [lsum, lbar, Finset.sum_insert ha, smul_sub]; abel
    rw [this, e, e₁, mul_add, mul_smul_comm]

/-- **Parity split.** If `2` is invertible in `k`, a bar-even sum lies in `k[δ]` and a bar-odd sum
is `h` times an element of `k[δ]`. -/
theorem barEven_mem (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) (h2 : IsUnit (2 : k))
    (he : lbar q s c = lsum q s c) : lsum q s c ∈ loopAlg k q := by
  obtain ⟨u, hu⟩ := h2
  have h := Subalgebra.smul_mem _ (even_part_mem (k := k) q s c) (↑u⁻¹ : k)
  rw [he, ← two_smul k, smul_smul, ← hu, Units.inv_mul, one_smul] at h
  exact h

theorem barOdd_mem (q : Rˣ) (s : Finset ℤ) (c : ℤ → k) (h2 : IsUnit (2 : k))
    (ho : lbar q s c = - lsum q s c) : ∃ g ∈ loopAlg k q, lsum q s c = hq q * g := by
  obtain ⟨u, hu⟩ := h2
  obtain ⟨g, hg, e⟩ := odd_part_mem (k := k) q s c
  refine ⟨(↑u⁻¹ : k) • g, Subalgebra.smul_mem _ hg _, ?_⟩
  rw [ho, sub_neg_eq_add, ← two_smul k] at e
  rw [mul_smul_comm, ← e, smul_smul, ← hu, Units.inv_mul, one_smul]

end Parity

/-! ### N66: root-weighted hopping

Symbol `S(q, z) = q z − q⁻¹ z⁻¹` (the hopping is `−i S`). -/

def sym (q z : Rˣ) : R := ((q * z : Rˣ) : R) - (((q * z)⁻¹ : Rˣ) : R)

/-- Deck = particle–hole: `S(q⁻¹, z) = − S(q, z⁻¹)`, i.e. `H(k) ↦ −H(−k)`. -/
theorem sym_deck (q z : Rˣ) : sym q⁻¹ z = - sym q z⁻¹ := by
  simp only [sym, mul_inv_rev, inv_inv, Units.val_mul]; ring

/-- At the corners `z = ±1` the deck flips the sign of the symbol. -/
theorem sym_one (q : Rˣ) : sym q 1 = hq q := by simp [sym, hq]
theorem sym_deck_one (q : Rˣ) : sym q⁻¹ 1 = - sym q 1 := by
  rw [sym_one, sym_one, hq_inv]

/-- **Dispersion from quantum pressure:**
`S(q,z) S(q,z⁻¹) = Q(Q+4) − (z − z⁻¹)²`; with `z = e^{ik}` this is
`E² = Q(Q+4) + 4 sin² k`. -/
theorem sym_mul_sym (q z : Rˣ) :
    sym q z * sym q z⁻¹ = pq q * (pq q + 4) -
      ((z : R) - ((z⁻¹ : Rˣ) : R)) ^ 2 := by
  rw [← hq_sq]
  have hq1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hz1 : (z : R) * ((z⁻¹ : Rˣ) : R) = 1 := z.mul_inv
  simp only [sym, hq, mul_inv_rev, inv_inv, Units.val_mul]
  linear_combination ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2 - 2) * hz1 +
    (2 - (z : R) ^ 2 - ((z⁻¹ : Rˣ) : R) ^ 2) * hq1

/-- The dispersion is deck-invariant: particle and hole have the same gap. -/
theorem sym_mul_sym_deck (q z : Rˣ) :
    sym q⁻¹ z * sym q⁻¹ z⁻¹ = sym q z * sym q z⁻¹ := by
  rw [sym_mul_sym, sym_mul_sym, pq_inv]

end DeckInvolution

