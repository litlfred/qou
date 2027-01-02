import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.Tactic.Group
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith

/-!
# Two orbifold groups that act on few strands only through commuting elements

Let `K = π₁(X)` for Bring's surface `X`. An `A₅`-equivariant map `K → B_n` whose image does not
commute needs, for `n ≤ 29`, one of the following on a single tube with `k` strands.

* Five tubes with `k ≤ 5`. The stabiliser of a tube is the group of a torus with one cone point of
  order two: generators `s, g, c` with `[s, g] c = 1` and `c² = 1`.
* Six tubes with `k ≤ 4`. The stabiliser is the group of a sphere with cone points `2, 2, 5, 5`:
  generators `a, b, c, d` with `a² = b² = c⁵ = d⁵ = 1` and `a b c d = 1`.

This file proves the group theory that excludes both.

* `cone_eq_one`: if a homomorphism to a commutative group detects the elements of order two, the cone
  element of the torus group goes to `1`, because it is a commutator; so `s` and `g` commute. In
  `B_k` modulo its centre the exponent sum modulo `k (k − 1)` detects all torsion
  (`exponent_detects_delta`, `exponent_detects_epsilon` for the two kinds of periodic braids).
* `sphere_image`: if there is no element of order five, `c` and `d` go to `1`, and `b = a`. So the
  image has at most two elements.
* `dihedral_cone_eq_one`, `dihedral_commuting`: the same for the infinite dihedral group, which
  records how two tubes of equal size are exchanged.
* `tube_count`: the arithmetic of the orbits.

The facts on braid groups (canonical reduction systems, periodic braids, centralisers) are not here.
-/

set_option autoImplicit false

namespace MathlibExt.TorusOrbifold

section Cone

variable {Q M : Type*} [Group Q] [CommGroup M]

/-- The cone element of a torus with one cone point of order two is a commutator, so it dies wherever
a map to a commutative group detects the elements of order two. Then the handle elements commute. -/
theorem cone_eq_one (E : Q →* M) (hE : ∀ x : Q, x ^ 2 = 1 → E x = 1 → x = 1) {s g c : Q}
    (h : s * g * s⁻¹ * g⁻¹ * c = 1) (hc : c ^ 2 = 1) : c = 1 ∧ s * g = g * s := by
  have h1 : E c = 1 := by
    have := congrArg E h
    simpa [mul_comm, mul_left_comm] using this
  have h2 := hE c hc h1
  refine ⟨h2, ?_⟩
  rw [h2, mul_one] at h
  calc s * g = s * g * s⁻¹ * g⁻¹ * (g * s) := by group
    _ = g * s := by rw [h, one_mul]

/-- A sphere with cone points `2, 2, 5, 5`, mapped to a group with no element of order five: both
generators of order five go to `1` and the two of order two become equal. -/
theorem sphere_image (h5 : ∀ x : Q, x ^ 5 = 1 → x = 1) {a b c d : Q} (ha : a ^ 2 = 1)
    (hc : c ^ 5 = 1) (hd : d ^ 5 = 1) (h : a * b * c * d = 1) : c = 1 ∧ d = 1 ∧ b = a := by
  have hc1 := h5 c hc
  have hd1 := h5 d hd
  refine ⟨hc1, hd1, ?_⟩
  rw [hc1, hd1, mul_one, mul_one] at h
  have haa : a * a = 1 := by rw [← sq, ha]
  exact mul_left_cancel (h.trans haa.symm)

/-- So the image of the sphere group has at most two elements. -/
theorem sphere_image_le (h5 : ∀ x : Q, x ^ 5 = 1 → x = 1) {a b c d : Q} (ha : a ^ 2 = 1)
    (hc : c ^ 5 = 1) (hd : d ^ 5 = 1) (h : a * b * c * d = 1) :
    Subgroup.closure ({a, b, c, d} : Set Q) ≤ Subgroup.zpowers a := by
  obtain ⟨rfl, rfl, rfl⟩ := sphere_image h5 ha hc hd h
  rw [Subgroup.closure_le]
  rintro x (rfl | rfl | rfl | rfl)
  · exact Subgroup.mem_zpowers _
  · exact Subgroup.mem_zpowers _
  · exact Subgroup.one_mem _
  · exact Subgroup.one_mem _

end Cone

/-! ## The exponent sum detects periodic braids -/

/-- `δ^j`, of exponent sum `j (k − 1)`, is central once that is a multiple of `k (k − 1)`, the exponent
sum of the full twist `δ^k`. -/
theorem exponent_detects_delta {k : ℕ} (hk : 2 ≤ k) (j : ℤ) :
    ((k : ℤ) * (k - 1)) ∣ j * (k - 1) ↔ (k : ℤ) ∣ j := by
  have h : ((k : ℤ) - 1) ≠ 0 := by omega
  exact mul_dvd_mul_iff_right h

/-- `ε^j`, of exponent sum `j k`, is central once that is a multiple of `k (k − 1)`, the exponent sum
of the full twist `ε^{k−1}`. -/
theorem exponent_detects_epsilon {k : ℕ} (hk : 2 ≤ k) (j : ℤ) :
    ((k : ℤ) * (k - 1)) ∣ j * k ↔ ((k : ℤ) - 1) ∣ j := by
  have h : (k : ℤ) ≠ 0 := by omega
  rw [mul_comm (k : ℤ) _]
  exact mul_dvd_mul_iff_right h

/-- On at most four strands the orders `k` and `k − 1` of `δ` and `ε` are prime to five. -/
theorem no_order_five {k : ℕ} (h2 : 2 ≤ k) (h4 : k ≤ 4) :
    Nat.Coprime 5 k ∧ Nat.Coprime 5 (k - 1) := by
  interval_cases k <;> decide

/-! ## Two exchanged tubes -/

private theorem int_double {i : ℤ} (h : i + i = 0) : i = 0 := by omega

private theorem int_opp {i b : ℤ} (h : i + b = i - b) : b = 0 := by omega

private theorem int_swap {i b : ℤ} (h : b - i = i - b) : b = i := by omega

/-- In the infinite dihedral group a commutator of order two is trivial. -/
theorem dihedral_cone_eq_one (s g c : DihedralGroup 0) (h : s * g * s⁻¹ * g⁻¹ * c = 1)
    (hc : c ^ 2 = 1) : c = 1 := by
  rcases c with i | i
  · rw [sq, DihedralGroup.r_mul_r, DihedralGroup.one_def] at hc
    have h2 : i = 0 := int_double (DihedralGroup.r.inj hc)
    rw [h2, DihedralGroup.one_def]
  · exfalso
    rw [DihedralGroup.one_def] at h
    rcases s with a | a <;> rcases g with b | b <;>
      simp only [DihedralGroup.inv_r, DihedralGroup.inv_sr, DihedralGroup.r_mul_r,
        DihedralGroup.r_mul_sr, DihedralGroup.sr_mul_r, DihedralGroup.sr_mul_sr] at h <;>
      cases h

/-- Two commuting elements of the infinite dihedral group, one of them a reflection: the other is `1`
or the same reflection. -/
theorem dihedral_commuting (i : ZMod 0) (g : DihedralGroup 0)
    (h : DihedralGroup.sr i * g = g * DihedralGroup.sr i) : g = 1 ∨ g = DihedralGroup.sr i := by
  rcases g with b | b
  · left
    rw [DihedralGroup.sr_mul_r, DihedralGroup.r_mul_sr] at h
    have h2 : b = 0 := int_opp (DihedralGroup.sr.inj h)
    rw [h2, DihedralGroup.one_def]
  · right
    rw [DihedralGroup.sr_mul_sr, DihedralGroup.sr_mul_sr] at h
    have h2 : b = i := int_swap (DihedralGroup.r.inj h)
    rw [h2]

/-- A group of tube braids whose commutators are seen by `p`, and whose image under `p` commutes, is
commutative. -/
theorem commute_of_image {S P : Type*} [Group S] [Group P] (p : S →* P) (G : Subgroup S)
    (hinj : ∀ x ∈ ⁅G, G⁆, p x = 1 → x = 1) (hp : ∀ x ∈ G, ∀ y ∈ G, p x * p y = p y * p x) :
    ∀ x ∈ G, ∀ y ∈ G, x * y = y * x := by
  intro x hx y hy
  refine commutatorElement_eq_one_iff_mul_comm.1 (hinj _ (Subgroup.commutator_mem_commutator hx hy) ?_)
  rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
  exact hp x hx y hy

/-! ## The arithmetic of the orbits -/

/-- An orbit of `s` tubes, where `s` divides `60` and is not `2`, `3` or `4` (`A₅` has no subgroup of
those indices), with `k` strands each on at most `29` strands: either one tube, or `k ≤ 2`, or five
tubes of at most five strands, or six tubes of at most four. -/
theorem tube_count {s k : ℕ} (hs : s ∣ 60) (h2 : s ≠ 2) (h3 : s ≠ 3) (h4 : s ≠ 4) (h : s * k ≤ 29) :
    s = 1 ∨ k ≤ 2 ∨ (s = 5 ∧ k ≤ 5) ∨ (s = 6 ∧ k ≤ 4) := by
  by_cases hk : k ≤ 2
  · exact Or.inr (Or.inl hk)
  have hs9 : s ≤ 9 := by nlinarith
  have hs0 : s ≠ 0 := by rintro rfl; omega
  interval_cases s <;> omega

end MathlibExt.TorusOrbifold
