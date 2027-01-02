import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Powerset
import Mathlib.Logic.Equiv.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One nucleon per site: a lower bound on the energy of hopping

Nucleons sit on finitely many sites. A nucleon carries one of four labels (two spins, two isospins), and no two nucleons on
one site carry the same label. A label hops along a bond with size `t`, and every pair of nucleons on one site costs `U`.

`energy_ge`: with as many nucleons as sites, at most twelve bonds at a site (the face-centred cubic case) and `U ≥ 72 t`,
every state has energy at least `-4 t` per site.

How it works. A hop joins two configurations, so it is at most a weighted sum of their two squares. The weight is `1` on a
configuration with one nucleon on each end of the bond and `9` on the other one (`wt_pair`). A bond with one nucleon on each
end then pays `2` (`bond_weight`). On any other bond the weights are paid for by the cost of its two ends, where an empty site
also counts as a cost: with as many nucleons as sites, every empty site is matched by a pair elsewhere (`sum_excess_le`).

The sign of a hop is arbitrary (`σ`, between `-1` and `1`), so the exchange signs of fermions are included and nothing depends
on an order of the sites. The bonds' own binding energy is not part of `energy`. Any ordered commutative ring.
The general bound `-288 t²/U` per site, on paper in `docs/audits/2026-12-23-hop-size-and-on-site-cost.md`, equals `-4 t` at
`U = 72 t`. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PackedHopBound

/-! ## One bond -/

/-- Cost index of a site that holds the labels `a`: pairs on the site, plus one if it is empty. -/
def excess (a : Finset (Fin 4)) : ℕ := a.card.choose 2 + if a = ∅ then 1 else 0

/-- One nucleon on each end of the bond. -/
def Packed (a b : Finset (Fin 4)) : Prop := a.card = 1 ∧ b.card = 1

instance (a b : Finset (Fin 4)) : Decidable (Packed a b) := by unfold Packed; infer_instance

/-- The labels of one end after the label `l` has been exchanged with the other end `b`. -/
def after (l : Fin 4) (a b : Finset (Fin 4)) : Finset (Fin 4) :=
  Finset.univ.filter fun k => if k = l then k ∈ b else k ∈ a

/-- The label `l` can hop: exactly one end holds it. -/
def CanHop (l : Fin 4) (a b : Finset (Fin 4)) : Prop := ¬(l ∈ a ↔ l ∈ b)

instance (l : Fin 4) (a b : Finset (Fin 4)) : Decidable (CanHop l a b) := by
  unfold CanHop; infer_instance

/-- Hops that end in a packed bond. -/
def toPacked (a b : Finset (Fin 4)) : ℕ :=
  (Finset.univ.filter fun l => CanHop l a b ∧ Packed (after l a b) (after l b a)).card

/-- All other hops. -/
def toOther (a b : Finset (Fin 4)) : ℕ :=
  (Finset.univ.filter fun l => CanHop l a b ∧ ¬Packed (after l a b) (after l b a)).card

/-- A packed bond has at most two hops, and both leave the packed states. -/
theorem packed_hops : ∀ a b : Finset (Fin 4), Packed a b → toPacked a b = 0 ∧ toOther a b ≤ 2 := by
  decide

/-- On every other bond the hops are paid for by the cost index. -/
theorem unpacked_hops : ∀ a b : Finset (Fin 4), ¬Packed a b →
    3 * toPacked a b + toOther a b ≤ 3 * (excess a + excess b) := by
  decide

theorem packed_leaves : ∀ (l : Fin 4) (a b : Finset (Fin 4)), CanHop l a b → Packed a b →
    ¬Packed (after l a b) (after l b a) := by
  decide

/-- Weight of a hop: `1` from a packed bond, `9` into one, `3` otherwise. -/
def wt (l : Fin 4) (a b : Finset (Fin 4)) : ℕ :=
  if Packed a b then 1 else if Packed (after l a b) (after l b a) then 9 else 3

theorem after_after : ∀ (l : Fin 4) (a b : Finset (Fin 4)),
    after l (after l a b) (after l b a) = a := by
  decide

theorem canHop_after : ∀ (l : Fin 4) (a b : Finset (Fin 4)),
    CanHop l (after l a b) (after l b a) ↔ CanHop l a b := by
  decide

/-- The weights of a hop and of its reverse. -/
theorem wt_pair : ∀ (l : Fin 4) (a b : Finset (Fin 4)), CanHop l a b →
    (wt l a b = 1 ∧ wt l (after l a b) (after l b a) = 9) ∨
    (wt l a b = 9 ∧ wt l (after l a b) (after l b a) = 1) ∨
    (wt l a b = 3 ∧ wt l (after l a b) (after l b a) = 3) := by
  decide

/-- **One bond.** The weights of all hops on a bond are at most `2` plus nine times the cost index. -/
theorem bond_weight : ∀ a b : Finset (Fin 4),
    (∑ l : Fin 4, if CanHop l a b then wt l a b else 0) ≤ 2 + 9 * (excess a + excess b) := by
  decide

/-! ## Configurations on the sites -/

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- The labels that the configuration `c` has on the site `x`. -/
def occ (c : Finset (S × Fin 4)) (x : S) : Finset (Fin 4) := Finset.univ.filter fun l => (x, l) ∈ c

/-- Exchange of the label `l` between the sites `x` and `y`. -/
def move (x y : S) (l : Fin 4) : Finset (S × Fin 4) ≃ Finset (S × Fin 4) :=
  Equiv.finsetCongr (Equiv.swap (x, l) (y, l))

omit [Fintype S] in
theorem mem_move (x y : S) (l : Fin 4) (c : Finset (S × Fin 4)) (z : S × Fin 4) :
    z ∈ move x y l c ↔ Equiv.swap (x, l) (y, l) z ∈ c := by
  unfold move
  rw [Equiv.finsetCongr_apply, Finset.mem_map_equiv, Equiv.symm_swap]

omit [Fintype S] in
theorem move_move (x y : S) (l : Fin 4) (c : Finset (S × Fin 4)) :
    move x y l (move x y l c) = c := by
  ext z
  rw [mem_move, mem_move, Equiv.swap_apply_self]

omit [Fintype S] in
theorem occ_move_left (x y : S) (l : Fin 4) (c : Finset (S × Fin 4)) :
    occ (move x y l c) x = after l (occ c x) (occ c y) := by
  ext k
  simp only [occ, after, Finset.mem_filter, Finset.mem_univ, true_and, mem_move]
  by_cases hk : k = l
  · subst hk; simp
  · rw [Equiv.swap_apply_of_ne_of_ne (by simp [hk]) (by simp [hk]), ite_eq_right hk]

omit [Fintype S] in
theorem occ_move_right (x y : S) (l : Fin 4) (c : Finset (S × Fin 4)) :
    occ (move x y l c) y = after l (occ c y) (occ c x) := by
  ext k
  simp only [occ, after, Finset.mem_filter, Finset.mem_univ, true_and, mem_move]
  by_cases hk : k = l
  · subst hk; simp
  · rw [Equiv.swap_apply_of_ne_of_ne (by simp [hk]) (by simp [hk]), ite_eq_right hk]

theorem card_eq_sum_occ (c : Finset (S × Fin 4)) : c.card = ∑ x, (occ c x).card := by
  have h := Finset.card_eq_sum_card_fiberwise (s := c) (t := Finset.univ) (f := Prod.fst)
    (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _))
  rw [h]
  refine Finset.sum_congr rfl fun x _ => ?_
  refine Finset.card_bij' (fun z _ => z.2) (fun l _ => (x, l)) ?_ ?_ ?_ ?_
  · rintro ⟨y, l⟩ hz
    simp only [Finset.mem_filter] at hz
    obtain ⟨hz, rfl⟩ := hz
    simpa [occ] using hz
  · intro l hl; simpa [occ] using hl
  · rintro ⟨y, l⟩ hz
    simp only [Finset.mem_filter] at hz
    obtain ⟨_, rfl⟩ := hz
    rfl
  · intro l _; rfl

/-- Pairs of nucleons that share a site. -/
def pairs (c : Finset (S × Fin 4)) : ℕ := ∑ x, (occ c x).card.choose 2

/-- With as many nucleons as sites, empty sites are at most as many as pairs on one site. -/
theorem sum_excess_le {c : Finset (S × Fin 4)} (h : c.card = Fintype.card S) :
    ∑ x, excess (occ c x) ≤ 2 * pairs c := by
  have key : ∀ a : Finset (Fin 4), excess a + a.card ≤ 2 * a.card.choose 2 + 1 := by decide
  have h1 := Finset.sum_le_sum fun (x : S) (_ : x ∈ Finset.univ) => key (occ c x)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← card_eq_sum_occ, h, ← Finset.mul_sum] at h1
  simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at h1
  unfold pairs
  omega

/-! ## The energy -/

section Energy

variable {R : Type*} [CommRing R]

/-- Hopping energy of the amplitudes `ψ`. Every bond in `B` lets each label hop with size `t` and a
sign or phase factor `σ`, which may depend on the configuration. -/
def hopEnergy (B : Finset (S × S)) (t : R) (σ : S × S → Fin 4 → Finset (S × Fin 4) → R)
    (ψ : Finset (S × Fin 4) → R) : R :=
  ∑ b ∈ B, ∑ l : Fin 4, ∑ c : Finset (S × Fin 4),
    if CanHop l (occ c b.1) (occ c b.2) then t * σ b l c * ψ c * ψ (move b.1 b.2 l c) else 0

/-- Hopping energy plus the cost `U` of every pair of nucleons on one site. -/
def energy (B : Finset (S × S)) (t U : R) (σ : S × S → Fin 4 → Finset (S × Fin 4) → R)
    (ψ : Finset (S × Fin 4) → R) : R :=
  hopEnergy B t σ ψ + U * ∑ c, (pairs c : R) * ψ c ^ 2

/-- The squared length of `ψ`. -/
def normSq (ψ : Finset (S × Fin 4) → R) : R := ∑ c, ψ c ^ 2

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- One hop against its weights. -/
theorem hop_ge {σ a b : R} (h1 : -1 ≤ σ) (h2 : σ ≤ 1) {v w : ℕ}
    (h : (v = 1 ∧ w = 9) ∨ (v = 9 ∧ w = 1) ∨ (v = 3 ∧ w = 3)) :
    -((v : R) * a ^ 2 + (w : R) * b ^ 2) ≤ 6 * (σ * a * b) := by
  have hs : 0 ≤ 1 - σ ^ 2 := by nlinarith
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · push_cast; nlinarith [sq_nonneg (a + 3 * σ * b), mul_nonneg hs (sq_nonneg b)]
  · push_cast; nlinarith [sq_nonneg (b + 3 * σ * a), mul_nonneg hs (sq_nonneg a)]
  · push_cast; nlinarith [sq_nonneg (a + σ * b), mul_nonneg hs (sq_nonneg b)]

/-- One bond and one label, summed over all configurations. -/
theorem bond_label_ge (x y : S) (l : Fin 4) {t : R} (ht : 0 ≤ t)
    {s : Finset (S × Fin 4) → R} (h1 : ∀ c, -1 ≤ s c) (h2 : ∀ c, s c ≤ 1)
    (ψ : Finset (S × Fin 4) → R) :
    -(t * ∑ c, ((if CanHop l (occ c x) (occ c y) then wt l (occ c x) (occ c y) else 0 : ℕ) : R) *
        ψ c ^ 2) ≤
      3 * ∑ c, if CanHop l (occ c x) (occ c y) then t * s c * ψ c * ψ (move x y l c) else 0 := by
  set f : Finset (S × Fin 4) → R := fun c =>
    ((if CanHop l (occ c x) (occ c y) then wt l (occ c x) (occ c y) else 0 : ℕ) : R) * ψ c ^ 2
    with hf
  have hre : ∑ c, f (move x y l c) = ∑ c, f c := Equiv.sum_comp (move x y l) f
  have hpt : ∀ c, -(t * (f c + f (move x y l c))) ≤
      6 * (if CanHop l (occ c x) (occ c y) then t * s c * ψ c * ψ (move x y l c) else 0) := by
    intro c
    simp only [hf, occ_move_left, occ_move_right, canHop_after]
    by_cases hc : CanHop l (occ c x) (occ c y)
    · simp only [ite_eq_left hc]
      have := mul_le_mul_of_nonneg_left
        (hop_ge (a := ψ c) (b := ψ (move x y l c)) (h1 c) (h2 c) (wt_pair l _ _ hc)) ht
      linarith
    · simp [hc]
  have hsum := Finset.sum_le_sum fun c (_ : c ∈ Finset.univ) => hpt c
  rw [Finset.sum_neg_distrib, ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_add_distrib, hre] at hsum
  linarith

/-- A sum over bonds of a quantity at the two ends, when a site has at most twelve bonds. -/
theorem sum_bonds_le {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12)
    (g : S → ℕ) : ∑ b ∈ B, (g b.1 + g b.2) ≤ 12 * ∑ x, g x := by
  have e1 : ∑ b ∈ B, g b.1 = ∑ x, (B.filter fun b => b.1 = x).card * g x := by
    rw [← Finset.sum_fiberwise B Prod.fst]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_congr rfl (g := fun _ => g x) fun b hb => by rw [(Finset.mem_filter.1 hb).2]]
    simp
  have e2 : ∑ b ∈ B, g b.2 = ∑ x, (B.filter fun b => b.2 = x).card * g x := by
    rw [← Finset.sum_fiberwise B Prod.snd]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_congr rfl (g := fun _ => g x) fun b hb => by rw [(Finset.mem_filter.1 hb).2]]
    simp
  rw [Finset.sum_add_distrib, e1, e2, ← Finset.sum_add_distrib, Finset.mul_sum]
  exact Finset.sum_le_sum fun x _ => by
    rw [← add_mul]; exact Nat.mul_le_mul_right _ (hB x)

theorem card_bonds_le {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12) :
    B.card ≤ 6 * Fintype.card S := by
  have h := sum_bonds_le hB fun _ => 1
  simp only [Finset.sum_const, smul_eq_mul, Finset.card_univ] at h
  omega

/-- **The packed bound.** As many nucleons as sites, at most twelve bonds at a site, and a cost
`U ≥ 72 t` of sharing a site: then no state is lower than `-4 t` per site. -/
theorem energy_ge {B : Finset (S × S)}
    (hB : ∀ x, (B.filter fun b => b.1 = x).card + (B.filter fun b => b.2 = x).card ≤ 12)
    {t U : R} (ht : 0 ≤ t) (hU : 72 * t ≤ U) {σ : S × S → Fin 4 → Finset (S × Fin 4) → R}
    (h1 : ∀ b l c, -1 ≤ σ b l c) (h2 : ∀ b l c, σ b l c ≤ 1) {ψ : Finset (S × Fin 4) → R}
    (hψ : ∀ c, ψ c ≠ 0 → c.card = Fintype.card S) :
    -(4 * t * Fintype.card S * normSq ψ) ≤ energy B t U σ ψ := by
  set W : Finset (S × Fin 4) → ℕ := fun c =>
    ∑ b ∈ B, ∑ l : Fin 4, if CanHop l (occ c b.1) (occ c b.2) then wt l (occ c b.1) (occ c b.2) else 0
    with hW
  have hhop : -(t * ∑ c, (W c : R) * ψ c ^ 2) ≤ 3 * hopEnergy B t σ ψ := by
    have e : ∑ c, (W c : R) * ψ c ^ 2 = ∑ b ∈ B, ∑ l : Fin 4, ∑ c,
        ((if CanHop l (occ c b.1) (occ c b.2) then wt l (occ c b.1) (occ c b.2) else 0 : ℕ) : R) *
          ψ c ^ 2 := by
      simp only [hW, Nat.cast_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun b _ => Finset.sum_comm
    unfold hopEnergy
    rw [e]
    simp only [Finset.mul_sum (s := B), Finset.mul_sum (s := (Finset.univ : Finset (Fin 4))),
      ← Finset.sum_neg_distrib]
    exact Finset.sum_le_sum fun b _ => Finset.sum_le_sum fun l _ =>
      bond_label_ge b.1 b.2 l ht (h1 b l) (h2 b l) ψ
  have hWc : ∀ c : Finset (S × Fin 4), c.card = Fintype.card S →
      W c ≤ 12 * Fintype.card S + 216 * pairs c := by
    intro c hc
    have a1 : W c ≤ ∑ b ∈ B, (2 + 9 * (excess (occ c b.1) + excess (occ c b.2))) :=
      Finset.sum_le_sum fun b _ => bond_weight _ _
    have a2 := sum_bonds_le hB fun x => excess (occ c x)
    have a3 := card_bonds_le hB
    have a4 := sum_excess_le hc
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, smul_eq_mul] at a1
    omega
  have hfin : t * ∑ c, (W c : R) * ψ c ^ 2 ≤
      12 * t * Fintype.card S * normSq ψ + 3 * (U * ∑ c, (pairs c : R) * ψ c ^ 2) := by
    unfold normSq
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun c _ => ?_
    by_cases hc : ψ c = 0
    · simp [hc]
    · have h3 : (W c : R) ≤ 12 * Fintype.card S + 216 * pairs c := by
        exact_mod_cast hWc c (hψ c hc)
      have h4 := mul_le_mul_of_nonneg_left h3 ht
      have h5 := mul_le_mul_of_nonneg_right hU (Nat.cast_nonneg (α := R) (pairs c))
      have h6 : t * (W c : R) ≤ 12 * t * Fintype.card S + 3 * (U * pairs c) := by linarith
      have := mul_le_mul_of_nonneg_right h6 (sq_nonneg (ψ c))
      linarith
  unfold energy
  linarith

end Energy

end QOU.Nuclear.PackedHopBound
