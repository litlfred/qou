import HeckeTemperleyLieb.RTL.JonesWenzlAbsorb

/-!
# Jones–Wenzl projectors on blocks of strands

Strands come in blocks of `k + 1`; the generators inside block `a` are `e (a(k+1) + i)`,
`1 ≤ i ≤ k`. `pBlocks δ e k nb` is the product over the first `nb` blocks of the Jones–Wenzl
projector of each block, `p_{k+1}` of the shifted family `i ↦ e (a(k+1) + i)`.

* `TLRelUpTo.shift`: a shifted family satisfies the TL relations on the generators it keeps.
* `p_commute_of`: `p_n` commutes with whatever commutes with `e 1, …, e (n−1)`. No relation used.
* `mul_pBlocks_of_kill`, `pBlocks_mul_of_kill`: `pBlocks` fixes what the in-block cups kill, on
  either side (from `p_mul_of_kill`; no relation and no genericity).
* `commute_cup_pBlock`, `pBlock_kill`, `commute_cup_pBlocks`, `kill_pBlocks`: the in-block cups
  kill `pBlocks` on both sides, given the TL relations and the Chebyshev numbers `Δ_j`, `j ≤ k`,
  units; `isIdempotentElem_pBlocks`: then `pBlocks` is an idempotent.
* `le_pBlocks`: every `f` that the in-block cups kill on both sides satisfies
  `pBlocks f = f = f pBlocks`. With `kill_pBlocks`, `pBlocks` is the largest idempotent the
  in-block cups kill.
* `Δ_qint_pos`, `isUnit_Δ_pos`: at loop `q + qi` with `q qi = 1`,
  `Δ_k (q − qi) = q^{k+1} − qi^{k+1}`, so `Δ_k` is a unit when `q^{k+1} − qi^{k+1}` is.
-/

namespace RTL

namespace JW

variable {𝕜 A : Type*} [CommRing 𝕜] [Ring A] [Algebra 𝕜 A] {δ : 𝕜} {e : ℕ → A} {M : ℕ}

/-- A shifted family `i ↦ e (o + i)` satisfies the TL relations on `1, …, N` when `o + N ≤ M`. -/
theorem TLRelUpTo.shift (h : TLRelUpTo δ e M) (o N : ℕ) (hN : o + N ≤ M) :
    TLRelUpTo δ (fun i => e (o + i)) N where
  sq i h1 h2 := h.sq (o + i) (by omega) (by omega)
  up i h1 h2 := h.up (o + i) (by omega) (by omega)
  down i h1 h2 := h.down (o + i) (by omega) (by omega)
  far i j h1 h2 h3 := h.far (o + i) (o + j) (by omega) (by omega) (by omega)

/-- `p_n` commutes with every `y` that commutes with `e 1, …, e (n − 1)`. -/
theorem p_commute_of {y : A} : ∀ n : ℕ, (∀ i, 1 ≤ i → i < n → Commute (e i) y) →
    Commute (p δ e n) y
  | 0, _ => by simp [p]
  | 1, _ => by simp [p]
  | k + 2, h => by
    have ih := p_commute_of (k + 1) (fun i h1 h2 => h i h1 (by omega))
    exact ih.sub_left (((ih.mul_left (h (k + 1) (by omega) (by omega))).mul_left ih).smul_left _)

/-- The Jones–Wenzl projector of block `a` (blocks of `k + 1` strands). -/
noncomputable def pBlock (δ : 𝕜) (e : ℕ → A) (k a : ℕ) : A :=
  p δ (fun i => e (a * (k + 1) + i)) (k + 1)

/-- The product of the block projectors of the first `nb` blocks. -/
noncomputable def pBlocks (δ : 𝕜) (e : ℕ → A) (k : ℕ) : ℕ → A
  | 0 => 1
  | nb + 1 => pBlocks δ e k nb * pBlock δ e k nb

/-- `x` is killed on the left by the cups inside the first `nb` blocks. -/
def KillsLeft (e : ℕ → A) (k nb : ℕ) (x : A) : Prop :=
  ∀ a, a < nb → ∀ i, 1 ≤ i → i ≤ k → e (a * (k + 1) + i) * x = 0

/-- `x` is killed on the right by the cups inside the first `nb` blocks. -/
def KillsRight (e : ℕ → A) (k nb : ℕ) (x : A) : Prop :=
  ∀ a, a < nb → ∀ i, 1 ≤ i → i ≤ k → x * e (a * (k + 1) + i) = 0

/-- `pBlocks` fixes, on the left, what the in-block cups kill on the left. -/
theorem pBlocks_mul_of_kill {k : ℕ} {x : A} :
    ∀ nb, KillsLeft e k nb x → pBlocks δ e k nb * x = x
  | 0, _ => by simp [pBlocks]
  | nb + 1, h => by
    rw [pBlocks, mul_assoc, pBlock, p_mul_of_kill (k + 1) (fun i h1 h2 => h nb (by omega) i h1 (by omega)),
      pBlocks_mul_of_kill nb (fun a ha i h1 h2 => h a (by omega) i h1 h2)]

/-- `pBlocks` fixes, on the right, what the in-block cups kill on the right. -/
theorem mul_pBlocks_of_kill {k : ℕ} {x : A} :
    ∀ nb, KillsRight e k nb x → x * pBlocks δ e k nb = x
  | 0, _ => by simp [pBlocks]
  | nb + 1, h => by
    rw [pBlocks, ← mul_assoc, mul_pBlocks_of_kill nb (fun a ha i h1 h2 => h a (by omega) i h1 h2),
      pBlock, mul_p_of_kill (k + 1) (fun i h1 h2 => h nb (by omega) i h1 (by omega))]

/-- **`pBlocks` absorbs what the in-block cups kill.** An `f` that the in-block cups kill on both
sides satisfies `pBlocks f = f = f pBlocks`; no idempotence of `f` and no relation is needed.
Together with `kill_pBlocks` this makes `pBlocks` the largest idempotent the cups kill. -/
theorem le_pBlocks {k nb : ℕ} {f : A} (hl : KillsLeft e k nb f) (hr : KillsRight e k nb f) :
    pBlocks δ e k nb * f = f ∧ f * pBlocks δ e k nb = f :=
  ⟨pBlocks_mul_of_kill nb hl, mul_pBlocks_of_kill nb hr⟩


/-- At the loop `δ = q + qi` with `q qi = 1`: `Δ_k (q − qi) = q^{k+1} − qi^{k+1}`, i.e.
`Δ_k = [k+1]_q`. -/
theorem Δ_qint_pos {q qi : 𝕜} (hq : q * qi = 1) : ∀ k, Δ (q + qi) k * (q - qi) =
    q ^ (k + 1) - qi ^ (k + 1) := by
  have key : ∀ k, (Δ (q + qi) k * (q - qi) = q ^ (k + 1) - qi ^ (k + 1)) ∧
      (Δ (q + qi) (k + 1) * (q - qi) = q ^ (k + 2) - qi ^ (k + 2)) := by
    intro k
    induction k with
    | zero => refine ⟨by simp [Δ], ?_⟩; simp only [Δ]; ring
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      show ((q + qi) * Δ (q + qi) (k + 1) - Δ (q + qi) k) * (q - qi) = _
      rw [sub_mul, mul_assoc, ih.2, ih.1]
      linear_combination (q ^ (k + 1) - qi ^ (k + 1)) * hq
  exact fun k => (key k).1

/-- `Δ_k (q + qi)` is a unit when `q^{k+1} − qi^{k+1}` is (ring-first: no field, no division). -/
theorem isUnit_Δ_pos {q qi : 𝕜} (hq : q * qi = 1) (k : ℕ) (h : IsUnit (q ^ (k + 1) - qi ^ (k + 1))) :
    IsUnit (Δ (q + qi) k) :=
  isUnit_of_mul_isUnit_left (x := Δ (q + qi) k) (y := q - qi) (by rw [Δ_qint_pos hq k]; exact h)

variable (h : TLRelUpTo δ e M)
include h

/-- Generators of different blocks commute. -/
theorem commute_cup_pBlock {k a b i : ℕ} (hab : a ≠ b) (h1 : 1 ≤ i) (h2 : i ≤ k)
    (hM : (max a b + 1) * (k + 1) ≤ M + 1) :
    Commute (e (b * (k + 1) + i)) (pBlock δ e k a) := by
  refine (p_commute_of (k + 1) fun j hj1 hj2 => ?_).symm
  rcases Nat.lt_or_gt_of_ne hab with hlt | hlt
  · have : a * (k + 1) + j + 2 ≤ b * (k + 1) + i := by
      have := Nat.mul_le_mul_right (k + 1) (show a + 1 ≤ b by omega); rw [add_mul] at this; omega
    have hb : b * (k + 1) + i ≤ M := by
      have := Nat.mul_le_mul_right (k + 1) (show b + 1 ≤ max a b + 1 by omega); rw [add_mul] at this; omega
    exact h.far _ _ (by omega) this hb
  · have : b * (k + 1) + i + 2 ≤ a * (k + 1) + j := by
      have := Nat.mul_le_mul_right (k + 1) (show b + 1 ≤ a by omega); rw [add_mul] at this; omega
    have ha : a * (k + 1) + j ≤ M := by
      have := Nat.mul_le_mul_right (k + 1) (show a + 1 ≤ max a b + 1 by omega); rw [add_mul] at this; omega
    exact (h.far _ _ (by omega) this ha).symm

/-- The cups of a block kill its projector, given the Chebyshev numbers up to `k` are units. -/
theorem pBlock_kill {k a i : ℕ} (hΔ : ∀ j ≤ k, IsUnit (Δ δ j)) (h1 : 1 ≤ i) (h2 : i ≤ k)
    (hM : (a + 1) * (k + 1) ≤ M + 1) :
    e (a * (k + 1) + i) * pBlock δ e k a = 0 ∧ pBlock δ e k a * e (a * (k + 1) + i) = 0 := by
  have hs := h.shift (a * (k + 1)) k (by rw [add_mul] at hM; omega)
  exact ((jw hs hΔ).1 k le_rfl).kill i h1 h2

/-- A cup of block `b` commutes with the projectors of the blocks before it. -/
theorem commute_cup_pBlocks {k b i : ℕ} (h1 : 1 ≤ i) (h2 : i ≤ k)
    (hM : (b + 1) * (k + 1) ≤ M + 1) :
    ∀ nb, nb ≤ b → Commute (e (b * (k + 1) + i)) (pBlocks δ e k nb)
  | 0, _ => by simp [pBlocks]
  | nb + 1, hnb => by
    rw [pBlocks]
    exact (commute_cup_pBlocks h1 h2 hM nb (by omega)).mul_right
      (commute_cup_pBlock h (by omega) h1 h2 (by rwa [max_eq_right (by omega)]))

/-- The in-block cups kill `pBlocks` on both sides. -/
theorem kill_pBlocks {k : ℕ} (hΔ : ∀ j ≤ k, IsUnit (Δ δ j)) :
    ∀ nb, nb * (k + 1) ≤ M + 1 → KillsLeft e k nb (pBlocks δ e k nb) ∧
      KillsRight e k nb (pBlocks δ e k nb)
  | 0, _ => ⟨fun a ha => absurd ha (Nat.not_lt_zero _), fun a ha => absurd ha (Nat.not_lt_zero _)⟩
  | nb + 1, hM => by
    have hM' : nb * (k + 1) ≤ M + 1 := le_trans (Nat.mul_le_mul_right _ (Nat.le_succ nb)) hM
    obtain ⟨ihL, ihR⟩ := kill_pBlocks hΔ nb hM'
    refine ⟨fun a ha i h1 h2 => ?_, fun a ha i h1 h2 => ?_⟩
    · rw [pBlocks, ← mul_assoc]
      rcases Nat.lt_or_ge a nb with hlt | hge
      · rw [ihL a hlt i h1 h2, zero_mul]
      · obtain rfl : a = nb := by omega
        rw [(commute_cup_pBlocks h h1 h2 hM a le_rfl).eq, mul_assoc,
          (pBlock_kill h hΔ h1 h2 hM).1, mul_zero]
    · rw [pBlocks, mul_assoc]
      rcases Nat.lt_or_ge a nb with hlt | hge
      · have hab : (max nb a + 1) * (k + 1) ≤ M + 1 := by rwa [max_eq_left hlt.le]
        rw [← (commute_cup_pBlock h (Nat.ne_of_gt hlt) h1 h2 hab).eq, ← mul_assoc,
          ihR a hlt i h1 h2, zero_mul]
      · obtain rfl : a = nb := by omega
        rw [(pBlock_kill h hΔ h1 h2 hM).2, mul_zero]

/-- **`pBlocks` is an idempotent.** -/
theorem isIdempotentElem_pBlocks {k nb : ℕ} (hΔ : ∀ j ≤ k, IsUnit (Δ δ j))
    (hM : nb * (k + 1) ≤ M + 1) : IsIdempotentElem (pBlocks δ e k nb) :=
  pBlocks_mul_of_kill nb (kill_pBlocks h hΔ nb hM).1

end JW

end RTL
