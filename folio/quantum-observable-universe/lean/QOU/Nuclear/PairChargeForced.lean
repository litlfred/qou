import QOU.Nuclear.ChargePerSiteNumbering

/-!
# Which charge observables of sites survive the choice of word

`ChargePerSiteNumbering` reads the charge as a number on each placement of the protons, and finds a
conflict with independence of the word when `q² ≠ 1`. Here the charge observables are not given by a
formula. They are elements of any ring that contains the crossings `s i`, with
`s i * s i = h * s i + 1`, and only their behaviour is asked for:

1. *Covariance.* The crossing `s i` exchanges the strands at the sites `i, i + 1`, so it carries the
   observable of a set of sites to that of the exchanged set.
2. *Independence of the word.* Each observable commutes with every double crossing.
3. *Count.* The observables of all ordered pairs of different sites add up to a given total `T`.

* `commute_crossing`: 2 gives commutation with the crossings themselves, if `h` can be cancelled.
* `const`: 1 and 2 then make the observable the same on every orbit of the sites.
* `pair_forced`: with 3, `A(A−1)` times the observable of a pair is `T`.
* `energy_forced`: so `A(A−1)` times the energy `∑ V i j · P i j` is `(∑ V i j) · T`, for every `V`.
* `site_forced`: the same for single sites.

At `h = 0` double crossings are trivial, 2 is empty, and nothing is forced. Not claimed: that the
model contains such observables.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PairChargeForced

open Finset QOU.Nuclear.ChargePerSiteNumbering

variable {A : Type*} [Ring A] {n : ℕ} {h : A} {s : Fin n → A}

/-- The crossings satisfy the Hecke relation, and `h` is central. -/
structure Crossings (h : A) (s : Fin n → A) : Prop where
  sq : ∀ i, s i * s i = h * s i + 1
  central : ∀ x, h * x = x * h

/-- Commuting with a double crossing gives commuting with the crossing, if `h` can be cancelled. -/
theorem commute_crossing (hs : Crossings h s) (hh : ∀ x : A, h * x = 0 → x = 0) (i : Fin n) {x : A}
    (hx : s i * s i * x = x * (s i * s i)) : s i * x = x * s i := by
  rw [hs.sq, add_mul, mul_add, one_mul, mul_one, add_left_inj, mul_assoc, ← mul_assoc x h,
    ← hs.central x, mul_assoc] at hx
  exact sub_eq_zero.1 (hh _ (by rw [mul_sub, hx, sub_self]))

/-- A crossing can be cancelled on the right. -/
theorem cancel (hs : Crossings h s) (i : Fin n) {x y : A} (hxy : x * s i = y * s i) : x = y := by
  have key : ∀ z : A, z * s i * (s i - h) = z := fun z => by
    rw [mul_assoc, mul_sub, hs.sq, ← hs.central, add_sub_cancel_left, mul_one]
  rw [← key x, ← key y, hxy]

/-- **Covariance and independence of the word make an observable the same on every orbit.** `X` is
any kind of set of sites, moved by the exchanges. -/
theorem const {X : Type*} [MulAction (Equiv.Perm (Fin (n + 1))) X] (hs : Crossings h s)
    (hh : ∀ x : A, h * x = 0 → x = 0) (P : X → A)
    (cov : ∀ i x, s i * P x = P (nb i • x) * s i)
    (word : ∀ i x, s i * s i * P x = P x * (s i * s i)) (g : Equiv.Perm (Fin (n + 1))) (x : X) :
    P (g • x) = P x := by
  have hg : g ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hg using Submonoid.closure_induction generalizing x with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    exact cancel hs i ((cov i x).symm.trans (commute_crossing hs hh i (word i x)))
  | one => rw [one_smul]
  | mul y z _ _ hy hz => rw [mul_smul, hy, hz]

/-- The observables of all pairs of different sites are equal. -/
theorem pair_const (hs : Crossings h s) (hh : ∀ x : A, h * x = 0 → x = 0)
    (P : Fin (n + 1) × Fin (n + 1) → A) (cov : ∀ i x, s i * P x = P (nb i • x) * s i)
    (word : ∀ i x, s i * s i * P x = P x * (s i * s i)) {i j k l : Fin (n + 1)} (hij : i ≠ j)
    (hkl : k ≠ l) : P (i, j) = P (k, l) := by
  let g : Equiv.Perm (Fin (n + 1)) := Equiv.swap (Equiv.swap i k j) l * Equiv.swap i k
  have hk : Equiv.swap i k j ≠ k := fun e => hij
    ((Equiv.swap i k).injective (by rw [Equiv.swap_apply_left, e]))
  have hg : g • (i, j) = (k, l) := by
    refine Prod.ext ?_ ?_
    · show Equiv.swap (Equiv.swap i k j) l (Equiv.swap i k i) = k
      rw [Equiv.swap_apply_left]
      exact Equiv.swap_apply_of_ne_of_ne hk.symm hkl
    · exact Equiv.swap_apply_left _ _
  rw [← hg, const hs hh P cov word]

/-- **Each pair is forced:** `A(A−1) · P i j = T`, with `T` the sum of the observables over all
ordered pairs of different sites. -/
theorem pair_forced (hs : Crossings h s) (hh : ∀ x : A, h * x = 0 → x = 0)
    (P : Fin (n + 1) × Fin (n + 1) → A) (cov : ∀ i x, s i * P x = P (nb i • x) * s i)
    (word : ∀ i x, s i * s i * P x = P x * (s i * s i)) {x : Fin (n + 1) × Fin (n + 1)}
    (hx : x ∈ univ.offDiag) : ((n + 1) * n) • P x = ∑ y ∈ univ.offDiag, P y := by
  have hc : (univ : Finset (Fin (n + 1))).offDiag.card = (n + 1) * n := by
    rw [offDiag_card, card_univ, Fintype.card_fin, ← Nat.mul_sub_one, Nat.add_sub_cancel]
  rw [← hc, ← sum_const]
  exact sum_congr rfl fun y hy =>
    pair_const hs hh P cov word (mem_offDiag.1 hx).2.2 (mem_offDiag.1 hy).2.2

/-- **The energy is forced,** for every pair potential `V`. -/
theorem energy_forced (hs : Crossings h s) (hh : ∀ x : A, h * x = 0 → x = 0)
    (P : Fin (n + 1) × Fin (n + 1) → A) (cov : ∀ i x, s i * P x = P (nb i • x) * s i)
    (word : ∀ i x, s i * s i * P x = P x * (s i * s i)) (V : Fin (n + 1) × Fin (n + 1) → A) :
    ((n + 1) * n) • ∑ x ∈ univ.offDiag, V x * P x =
      (∑ x ∈ univ.offDiag, V x) * ∑ x ∈ univ.offDiag, P x := by
  rw [smul_sum, sum_mul]
  exact sum_congr rfl fun x hx => by
    rw [← mul_smul_comm, pair_forced hs hh P cov word hx]

/-- **Single sites:** `A · Q i` is the total charge. -/
theorem site_forced (hs : Crossings h s) (hh : ∀ x : A, h * x = 0 → x = 0) (Q : Fin (n + 1) → A)
    (cov : ∀ i x, s i * Q x = Q (nb i x) * s i)
    (word : ∀ i x, s i * s i * Q x = Q x * (s i * s i)) (i : Fin (n + 1)) :
    (n + 1) • Q i = ∑ j, Q j := by
  have hc : ∀ j, Q i = Q j := fun j => by
    rw [← Equiv.swap_apply_left i j]
    exact (const hs hh Q cov word (Equiv.swap i j) i).symm
  rw [← sum_congr rfl fun j _ => hc j, sum_const, card_univ, Fintype.card_fin]

end QOU.Nuclear.PairChargeForced
