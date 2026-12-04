import MathlibExt.KummerLevels
import MathlibExt.QuantumModularTower

/-!
# Kummer's congruences as a compatible family on the tower `ℚ / p^e ℤ_(p)`

`MathlibExt.KummerLevels` proves, for `p ∤ k, k'` and `(p − 1) ∤ k`, that
`k ≡ k' mod (p − 1) p^{e−1}` implies `ζ*(1 − k) ≡ ζ*(1 − k') mod p^e`, where
`ζ*(1 − k) = −(1 − p^{k−1}) B_k / k` (`zetaReg`). This file places that statement in the tower
language of `MathlibExt.QuantumModularTower`.

* `ideal p e` is the additive subgroup `p^e ℤ_(p) ⊆ ℚ` (rationals `p^e n / d` with `p ∤ d`).
  The subgroups decrease in `e` (`ideal_antitone`).
* `tower p G` is the tower `n ↦ ℚ / p^{n+1} ℤ_(p)` with reduction maps, and with `G` acting
  trivially at every level.
* `tower_invariants_lift`: the transition maps are surjective, so the Mittag-Leffler condition
  holds. `tower_lim1_vanishes`: every sequence is a shift, i.e. `lim¹` of this tower is `0`.
* `kummer_compatible`: let `k n` be exponents with `k (n+1) ≡ k n mod (p − 1) p^n`, a sequence
  converging in `ℤ_p` inside one class mod `p − 1`. Then the classes of `ζ*(1 − k n)` modulo
  `p^{n+1}` form a compatible sequence, a point of the inverse limit
  `lim ℚ / p^{n+1} ℤ_(p) = ℚ_p`: the Kubota–Leopoldt value `L_p(1 − lim k n, ω^{k 0})`.

* `rational_limit_iff_shift`, `kummer_mismatch_mem`: the mismatches `ζ*(1 − k (n+1)) − ζ*(1 − k n)`
  lie in the ideal tower `p^{n+1} ℤ_(p)` with inclusion maps, whose `lim¹` is `ℤ_p / ℤ_(p)`.
  Their `lim¹` class vanishes iff some rational is congruent to every `ζ*(1 − k n)`, i.e. iff
  the Kubota–Leopoldt limit is rational.

## What this does and does not give for the `lim¹` restatement of RH

Over `ℚ` there is no `lim¹` room (PR #11484: finite-dimensional levels are Mittag-Leffler).
The integral room is `ℤ_p / ℤ_(p)`, and Kummer's congruences produce elements of it: a
`p`-adic `ζ`-value that is not rational is a nonzero integral `lim¹` class. At an integer
limit `k* = lim k n` the class is `0`, because the limit is the rational `ζ*(1 − k*)`. At
non-integer `p`-adic `s`, nonvanishing is `p`-adic irrationality of `ζ_p`, which is open in
general; Calegari (2005) and Beukers (2008) prove it for `ζ_2(3)`, `ζ_3(3)`. Those cases sit in
the classes `(p − 1) ∣ k`, outside the range `p ∤ k`, `(p − 1) ∤ k` proved here.

This is not a functional-equation cocycle. The `G`-action here is trivial, and the archimedean
functional equation `s ↦ 1 − s` sends the negative odd integers, where the congruences live,
to the positive even integers. It does not act on this tower, so Kummer's room says nothing
about the critical line.

Sorry-free, axiom-free, no analysis.
-/

namespace QOU.Infra.KummerTower

open QOU.Infra.Kummer QOU.Infra.KummerLevels
open QOU.Infra.QuantumModular QOU.Infra.QuantumModular.Tower

variable (p : ℕ) [hp : Fact p.Prime]

/-- The additive subgroup `p^e ℤ_(p) ⊆ ℚ`: rationals `p^e n / d` with `p ∤ d`. -/
def ideal (e : ℕ) : AddSubgroup ℚ where
  carrier := {x | CongrModPow p e x 0}
  zero_mem' := ⟨0, 1, by
    simpa using (Nat.prime_iff_prime_int.mp hp.out).not_dvd_one, by simp⟩
  add_mem' := by
    rintro x y ⟨n, d, hd, hx⟩ ⟨n', d', hd', hy⟩
    have hpi : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp.out
    have hd0 : (d : ℚ) ≠ 0 := by
      have : d ≠ 0 := by rintro rfl; exact hd (dvd_zero _)
      exact_mod_cast this
    have hd0' : (d' : ℚ) ≠ 0 := by
      have : d' ≠ 0 := by rintro rfl; exact hd' (dvd_zero _)
      exact_mod_cast this
    refine ⟨n * d' + n' * d, d * d', fun h => (hpi.dvd_or_dvd h).elim hd hd', ?_⟩
    rw [sub_zero] at hx hy ⊢
    rw [hx, hy]
    push_cast
    field_simp
  neg_mem' := by
    rintro x ⟨n, d, hd, hx⟩
    refine ⟨-n, d, hd, ?_⟩
    rw [sub_zero] at hx ⊢
    rw [hx]
    push_cast
    ring

theorem mem_ideal_iff (e : ℕ) (a b : ℚ) : a - b ∈ ideal p e ↔ CongrModPow p e a b := by
  show CongrModPow p e (a - b) 0 ↔ _
  simp only [CongrModPow, sub_zero]

/-- `p^{e+1} ℤ_(p) ⊆ p^e ℤ_(p)`. -/
theorem ideal_succ_le (e : ℕ) : ideal p (e + 1) ≤ ideal p e := by
  rintro x ⟨n, d, hd, hx⟩
  refine ⟨p * n, d, hd, ?_⟩
  rw [hx]
  push_cast
  ring

theorem ideal_antitone : Antitone (ideal p) :=
  antitone_nat_of_succ_le (ideal_succ_le p)

/-- The trivial right slash action. -/
def trivialSlash (G : Type*) [Group G] (A : Type*) [AddCommGroup A] : RightSlash G A where
  slash := fun _ => AddMonoidHom.id A
  slash_one := fun _ => rfl
  slash_mul := fun _ _ _ => rfl

/-- Level `n` of the tower: `ℚ / p^{n+1} ℤ_(p)`. -/
abbrev Level (n : ℕ) : Type := ℚ ⧸ ideal p (n + 1)

/-- Reduction `ℚ / p^{n+2} ℤ_(p) → ℚ / p^{n+1} ℤ_(p)`. -/
def reduce (n : ℕ) : Level p (n + 1) →+ Level p n :=
  QuotientAddGroup.map _ _ (AddMonoidHom.id ℚ) (ideal_succ_le p (n + 1))

/-- The tower `n ↦ ℚ / p^{n+1} ℤ_(p)` with trivial `G`-action. -/
def tower (G : Type*) [Group G] : SlashTower G (Level p) where
  S := fun n => trivialSlash G (Level p n)
  p := reduce p
  p_slash := fun _ _ _ => rfl

/-- **Mittag-Leffler.** Every invariant at level `n` lifts to an invariant at level `n + 1`
(the reduction maps are surjective). -/
theorem tower_invariants_lift (G : Type*) [Group G] (n : ℕ) (y : Level p n)
    (_ : IsInvariant ((tower p G).S n) y) :
    ∃ x, IsInvariant ((tower p G).S (n + 1)) x ∧ (tower p G).p n x = y := by
  obtain ⟨r, rfl⟩ := QuotientAddGroup.mk_surjective y
  exact ⟨QuotientAddGroup.mk r, fun _ => rfl, rfl⟩

/-- **`lim¹` of the tower vanishes**: every sequence is a shift `a n − p (a (n+1))`. -/
theorem tower_lim1_vanishes (G : Type*) [Group G] (c : ∀ n, Level p n) :
    ∃ a, IsInvSeq (tower p G) a ∧ c = shift (tower p G) a :=
  shift_surjective_of_surjective (tower p G) (tower_invariants_lift p G) c fun _ _ => rfl

/-- **Kummer's congruences give a point of the inverse limit.** For exponents `k n` in one
admissible class, with `k (n+1) ≡ k n mod (p − 1) p^n`, the classes of `ζ*(1 − k n)` modulo
`p^{n+1}` are compatible. -/
theorem kummer_compatible (G : Type*) [Group G] (k : ℕ → ℕ)
    (h2 : ∀ n, 2 ≤ k n) (hev : ∀ n, Even (k n)) (hφ : ∀ n, ¬ (p - 1) ∣ k n)
    (hpk : ∀ n, ¬ p ∣ k n) (hcong : ∀ n, k (n + 1) ≡ k n [MOD (p - 1) * p ^ n]) :
    IsCompatible (tower p G) fun n => (QuotientAddGroup.mk (zetaReg p (k n)) : Level p n) := by
  intro n
  show (QuotientAddGroup.mk (zetaReg p (k (n + 1))) : Level p n) = QuotientAddGroup.mk _
  rw [QuotientAddGroup.eq_iff_sub_mem, mem_ideal_iff]
  have hc : k (n + 1) ≡ k n [MOD (p - 1) * p ^ (n + 1 - 1)] := by
    simpa using hcong n
  exact kummerCongruence_coprime p (n + 1) (k (n + 1)) (k n) (by omega) (h2 _) (h2 _)
    (hev _) (hev _) (hφ _) (hpk _) (hpk _) hc

/-! ## The integral `lim¹` class of a compatible family

Lift a compatible family to rationals `r n`. Its mismatches `r (n+1) − r n` lie in the ideal
tower `p^{n+1} ℤ_(p)` with inclusion maps. That tower has `lim¹ ≅ ℤ_p / ℤ_(p)` (the same kind
of tower as `ℤ ←×2 ℤ ←×2 ⋯` in `two_adic_not_shift`, PR #11484). The class of the
mismatches vanishes exactly when the `p`-adic limit is a rational number. -/

/-- **The `lim¹` class of the mismatches vanishes iff the limit is rational.** For rationals
`r n`, some `x ∈ ℚ` has `x ≡ r n mod p^{n+1}` for every `n` iff the mismatch sequence
`r (n+1) − r n` is a shift `a n − a (n+1)` of a sequence with `a n ∈ p^{n+1} ℤ_(p)`. -/
theorem rational_limit_iff_shift (r : ℕ → ℚ) :
    (∃ x : ℚ, ∀ n, x - r n ∈ ideal p (n + 1)) ↔
      ∃ a : ℕ → ℚ, (∀ n, a n ∈ ideal p (n + 1)) ∧ ∀ n, r (n + 1) - r n = a n - a (n + 1) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨fun n => x - r n, hx, fun n => by ring⟩
  · rintro ⟨a, ha, hs⟩
    have hconst : ∀ n, r n + a n = r 0 + a 0 := by
      intro n
      induction n with
      | zero => rfl
      | succ n ih => rw [← ih]; linarith [hs n]
    refine ⟨r 0 + a 0, fun n => ?_⟩
    have : r 0 + a 0 - r n = a n := by linarith [hconst n]
    rw [this]
    exact ha n

/-- **Kummer families and integral `lim¹`.** For an admissible sequence of exponents, the
mismatches of `ζ*(1 − k n)` lie in the ideal tower, and their `lim¹` class vanishes iff
some rational is congruent to every `ζ*(1 − k n)` mod `p^{n+1}`, i.e. iff the Kubota–Leopoldt
value at `s = 1 − lim k n` is rational. A `p`-adic irrationality theorem for that value is
exactly a nonzero integral `lim¹` class. -/
theorem kummer_mismatch_mem (k : ℕ → ℕ)
    (h2 : ∀ n, 2 ≤ k n) (hev : ∀ n, Even (k n)) (hφ : ∀ n, ¬ (p - 1) ∣ k n)
    (hpk : ∀ n, ¬ p ∣ k n) (hcong : ∀ n, k (n + 1) ≡ k n [MOD (p - 1) * p ^ n]) (n : ℕ) :
    zetaReg p (k (n + 1)) - zetaReg p (k n) ∈ ideal p (n + 1) := by
  rw [mem_ideal_iff]
  have hc : k (n + 1) ≡ k n [MOD (p - 1) * p ^ (n + 1 - 1)] := by
    simpa using hcong n
  exact kummerCongruence_coprime p (n + 1) (k (n + 1)) (k n) (by omega) (h2 _) (h2 _)
    (hev _) (hev _) (hφ _) (hpk _) (hpk _) hc

end QOU.Infra.KummerTower
