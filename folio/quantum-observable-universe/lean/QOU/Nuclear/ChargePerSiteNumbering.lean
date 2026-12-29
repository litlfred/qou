import Mathlib.GroupTheory.Perm.Fin
import QOU.Nuclear.LevelAverageCharge

/-!
# A charge per site, and words, for `q² ≠ 1`

`n + 1` nucleons on sites are one braid word, one isospin doublet each. A placement is the set of
sites that hold a proton. `crossing` gives the entries of the Hecke crossing of the neighbours
`i, i + 1` on placements, with `h = q − q⁻¹`: a factor `q` on equal neighbours, and the block
`[[h, 1], [1, 0]]` on a proton and a neutron. Everything is over a commutative ring.

* `carries_iff`: the crossing carries the proton number of one site to that of its neighbour exactly
  when `h = 0`.
* `double_entry`: two crossings of the same pair bring both strands back, and still mix the two
  placements, with entry `h`.
* `free_of_double`: an energy that is a number on each placement, and does not change under the double
  crossings, is the same on all placements with the same number of protons (`h` not a zero divisor).
* `coulomb_const`: so a Coulomb energy summed over pairs of sites is allowed only if every pair of
  sites has the same potential.

Reading: the double crossings replace one word of the nucleus by another, by the ruling that no
physical quantity depends on the word. At `h = 0` they do nothing, and there is no condition.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ChargePerSiteNumbering

open Finset QOU.Nuclear.ChargePlacementMirrorLaw QOU.Nuclear.LevelAverageCharge

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Exchange of the neighbours `i, i + 1`. -/
def nb (i : Fin n) : Equiv.Perm (Fin (n + 1)) := Equiv.swap i.castSucc i.succ

/-- Entries of the crossing of the sites `i, i + 1`. -/
def crossing (q h : R) (i : Fin n) (a b : Finset (Fin (n + 1))) : R :=
  if (i.castSucc ∈ a ↔ i.succ ∈ a) then (if a = b then q else 0)
  else (if a = b ∧ i.castSucc ∈ a then h else 0) + if move (nb i) a = b then 1 else 0

theorem mem_left (i : Fin n) (a : Finset (Fin (n + 1))) :
    i.castSucc ∈ move (nb i) a ↔ i.succ ∈ a := by
  have := mem_move (nb i) a i.succ
  rwa [nb, Equiv.swap_apply_right] at this

theorem mem_right (i : Fin n) (a : Finset (Fin (n + 1))) :
    i.succ ∈ move (nb i) a ↔ i.castSucc ∈ a := by
  have := mem_move (nb i) a i.castSucc
  rwa [nb, Equiv.swap_apply_left] at this

/-- Exchanging two equal neighbours changes nothing. -/
theorem move_of_iff {i : Fin n} {a : Finset (Fin (n + 1))} (h : i.castSucc ∈ a ↔ i.succ ∈ a) :
    move (nb i) a = a := by
  ext x
  by_cases h1 : x = i.castSucc
  · rw [h1, mem_left, h]
  by_cases h2 : x = i.succ
  · rw [h2, mem_right, h]
  have := mem_move (nb i) a x
  rwa [nb, Equiv.swap_apply_of_ne_of_ne h1 h2] at this

/-- Proton number of a site. -/
def num (x : Fin (n + 1)) (a : Finset (Fin (n + 1))) : R := if x ∈ a then 1 else 0

/-- **The crossing carries the proton number of a site to its neighbour exactly when `h = 0`.** -/
theorem carries_iff (q h : R) (i : Fin n) :
    (∀ a b, crossing q h i a b * num i.castSucc b = num i.succ a * crossing q h i a b) ↔ h = 0 := by
  have hne : i.succ ≠ i.castSucc := (Fin.castSucc_lt_succ (i := i)).ne'
  constructor
  · intro H
    have hm : move (nb i) {i.castSucc} ≠ ({i.castSucc} : Finset (Fin (n + 1))) := fun e => by
      have := (mem_right i {i.castSucc}).2 (mem_singleton_self _)
      rw [e, mem_singleton] at this
      exact hne this
    simpa [crossing, num, hne, hm] using H {i.castSucc} {i.castSucc}
  · rintro rfl a b
    unfold crossing num
    by_cases hc : (i.castSucc ∈ a ↔ i.succ ∈ a)
    · by_cases hab : a = b
      · subst hab; simp [hc]
      · simp [hc, hab]
    · by_cases hab : move (nb i) a = b
      · subst hab; simp [hc, mem_left]
      · simp [hc, hab]

/-- **The double crossing mixes the two placements, with entry `h`.** -/
theorem double_entry (q h : R) (i : Fin n) {a : Finset (Fin (n + 1))} (h1 : i.castSucc ∈ a)
    (h2 : i.succ ∉ a) :
    ∑ c, crossing q h i a c * crossing q h i c (move (nb i) a) = h := by
  have hc : ¬(i.castSucc ∈ a ↔ i.succ ∈ a) := fun e => h2 (e.1 h1)
  have hm : a ≠ move (nb i) a := fun e => h2 ((mem_left i a).1 (e ▸ h1))
  have hb : ¬(i.castSucc ∈ move (nb i) a ↔ i.succ ∈ move (nb i) a) := by
    rw [mem_left, mem_right]; exact fun e => h2 (e.2 h1)
  have hz : crossing q h i (move (nb i) a) (move (nb i) a) = 0 := by
    have : move (nb i) (move (nb i) a) ≠ move (nb i) a := fun e => hm ((move _).injective e).symm
    simp [crossing, mem_left, mem_right, h1, h2, this]
  rw [sum_eq_single a]
  · simp [crossing, h1, h2, hm, hm.symm]
  · intro c _ hca
    by_cases hcm : c = move (nb i) a
    · rw [hcm, hz, mul_zero]
    · have : crossing q h i a c = 0 := by
        simp [crossing, h1, h2, Ne.symm hca, Ne.symm hcm]
      rw [this, zero_mul]
  · simp

/-- **An energy per placement that the double crossings do not change is the same on all placements
with the same number of protons.** -/
theorem free_of_double {q h : R} (hh : ∀ x, h * x = 0 → x = 0)
    (D : Finset (Fin (n + 1)) → R)
    (H : ∀ (i : Fin n) a b, D a * (∑ c, crossing q h i a c * crossing q h i c b) =
      (∑ c, crossing q h i a c * crossing q h i c b) * D b) : Free D := by
  have step : ∀ (i : Fin n) a, i.castSucc ∈ a → i.succ ∉ a → D (move (nb i) a) = D a := by
    intro i a h1 h2
    have := H i a (move (nb i) a)
    rw [double_entry q h i h1 h2] at this
    exact sub_eq_zero.1 (hh _ (by linear_combination -this))
  have invol : ∀ (i : Fin n) a, move (nb i) (move (nb i) a) = a := by
    intro i a
    rw [move_move, nb, ← Equiv.Perm.mul_def, Equiv.swap_mul_self]
    ext x; simp [move, Equiv.Perm.one_def, Equiv.refl_symm, Equiv.refl_apply]
  have gen : ∀ (i : Fin n) a, D (move (nb i) a) = D a := by
    intro i a
    by_cases h1 : i.castSucc ∈ a <;> by_cases h2 : i.succ ∈ a
    · rw [move_of_iff (by simp [h1, h2])]
    · exact step i a h1 h2
    · have := step i (move (nb i) a) ((mem_left i a).2 h2) (fun e => h1 ((mem_right i a).1 e))
      rw [invol] at this
      exact this.symm
    · rw [move_of_iff (by simp [h1, h2])]
  intro σ
  have hσ : σ ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hσ using Submonoid.closure_induction with
  | mem x hx => obtain ⟨i, rfl⟩ := hx; exact gen i
  | one => intro c; congr 1; ext x; simp [move, Equiv.Perm.one_def, Equiv.refl_symm, Equiv.refl_apply]
  | mul x y _ _ hx hy =>
    intro c
    rw [Equiv.Perm.mul_def, ← move_move, hx, hy]

/-- **A Coulomb energy over pairs of sites is independent of the word only if every pair of sites has
the same potential.** -/
theorem coulomb_const {q h : R} (hh : ∀ x, h * x = 0 → x = 0) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (V : Fin (n + 1) → Fin (n + 1) → R) (hV : ∀ i j, V i j = V j i) (h0 : ∀ i, V i i = 0)
    (H : ∀ (i : Fin n) a b, ordE V a * (∑ c, crossing q h i a c * crossing q h i c b) =
      (∑ c, crossing q h i a c * crossing q h i c b) * ordE V b)
    {i j k l : Fin (n + 1)} (hij : i ≠ j) (hkl : k ≠ l) : V i j = V k l := by
  have pair : ∀ {x y : Fin (n + 1)}, x ≠ y → ordE V {x, y} = 2 * V x y := by
    intro x y hxy
    simp only [ordE, sum_pair hxy, h0, hV y x]; ring
  have := eq_of_card_eq (free_of_double hh (ordE V) H) (c := {i, j}) (d := {k, l})
    (by rw [card_pair hij, card_pair hkl])
  rw [pair hij, pair hkl] at this
  exact sub_eq_zero.1 (h2 _ (by linear_combination this))

end QOU.Nuclear.ChargePerSiteNumbering
