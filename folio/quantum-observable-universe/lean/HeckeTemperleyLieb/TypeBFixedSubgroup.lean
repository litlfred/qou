import HeckeTemperleyLieb.DiagramFixedSubgroup
import HeckeTemperleyLieb.PermLength
import HeckeTemperleyLieb.SymmetricCoxeter

/-!
# The centraliser of the longest element of `S_n` is the Coxeter group of type `B`

Let `n = N + 1`. The reversal of the diagram of type `A_N`, `s_i ↦ s_{N-1-i}` (labels from `0`),
is conjugation by the longest element `w₀` of `S_n`, the permutation `x ↦ N - x`
(`foldW_rev_eq_conj`). So its fixed subgroup is the centraliser of `w₀`
(`fixedW_eq_centralizer`).

**Theorem** (`typeB`). The centraliser of `w₀` in `S_n` is a Coxeter group of type `B_m`,
`m = ⌊n/2⌋`. Its simple reflections are the longest elements of the orbits of the reversal
(`typeB_simple`): `s_k s_{N-1-k}` for `k < m - 1`, and for the last one `s_{m-1}` if `n` is even
and `s_{m-1} s_m s_{m-1}` if `n` is odd.

**Theorem** (`length_eq_sum_typeB`). The length of `S_n` on the centraliser is the weight function
with the weights `typeBWeight`: `2` on the first `m - 1` simple reflections, and `1` or `3` on the
last one, for `n` even or odd. For `m ≥ 2` they are not all equal.

## Proof

`QOU.IwahoriHecke.Generic.fixedCoxeterSystem` gives the Coxeter system. What is left are the orders
of the products of two generators. They are products in subgroups of type `A₁`, `A₂`, `A₃`, `A₄`:
the orders are `2` for `|k - l| ≥ 2`, `3` for neighbours away from the end, and `4` for the last
two, since a Coxeter element of `S₄` has order `4`, and likewise in `S₅` for
`(s₃ s₀) (s₁ s₂ s₁)`.

No base ring occurs.

-- Ref: [lusztig2003] Sec. 16.2
-- Ref: [bourbaki1968] Ch. IV §1
-/

set_option autoImplicit false

namespace QOU.IwahoriHecke.Generic

open CoxeterMatrix QOU.Hecke.SymmetricCoxeter QOU.IwahoriHecke.CoxeterCriterion
open QOU.Hecke.Inversions (permCox_simple)

/-! ## Orders in small symmetric groups -/

section Orders

variable {G : Type*} [Group G]

/-- In a group with involutions `a, c, a'` that satisfy the relations of type `A₃`, the product
`(a' a) c` has fourth power `1`. -/
theorem pow_four_A3 {a c a' : G} (ha : a * a = 1) (hc : c * c = 1) (ha' : a' * a' = 1)
    (h1 : (a * c) ^ 3 = 1) (h2 : (c * a') ^ 3 = 1) (h3 : (a * a') ^ 2 = 1) :
    (a' * a * c) ^ 4 = 1 := by
  have inv : ∀ {x y : G} (m : ℕ), x * x = 1 → y * y = 1 → (x * y) ^ m = 1 → (y * x) ^ m = 1 :=
    fun m hx hy h => by rw [mul_eq_inv hx hy, inv_pow, h, inv_one]
  have hl : (CoxeterMatrix.A 3).IsLiftable ![a, c, a'] := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [An_val, ha, hc, ha', h1, h2, h3, inv 3 ha hc h1,
      inv 3 hc ha' h2, inv 2 ha ha' h3]
  let φ := (permCoxeterSystem 3).lift ⟨_, hl⟩
  have e : ∀ i, φ ((permCoxeterSystem 3).simple i) = ![a, c, a'] i :=
    (permCoxeterSystem 3).lift_apply_simple hl
  have h : ((permCoxeterSystem 3).simple 2 * (permCoxeterSystem 3).simple 0
      * (permCoxeterSystem 3).simple 1) ^ 4 = 1 := by
    rw [permCox_simple, permCox_simple, permCox_simple]
    decide
  have h' := congrArg φ h
  rw [map_pow, map_mul, map_mul, e, e, e, map_one] at h'
  exact h'

/-- In a group with involutions `a, c, c', a'` that satisfy the relations of type `A₄`, the product
`(a' a) (c c' c)` has fourth power `1`. -/
theorem pow_four_A4 {a c c' a' : G} (ha : a * a = 1) (hc : c * c = 1) (hc' : c' * c' = 1)
    (ha' : a' * a' = 1) (h1 : (a * c) ^ 3 = 1) (h2 : (c * c') ^ 3 = 1) (h3 : (c' * a') ^ 3 = 1)
    (h4 : (a * c') ^ 2 = 1) (h5 : (c * a') ^ 2 = 1) (h6 : (a * a') ^ 2 = 1) :
    (a' * a * (c * c' * c)) ^ 4 = 1 := by
  have inv : ∀ {x y : G} (m : ℕ), x * x = 1 → y * y = 1 → (x * y) ^ m = 1 → (y * x) ^ m = 1 :=
    fun m hx hy h => by rw [mul_eq_inv hx hy, inv_pow, h, inv_one]
  have hl : (CoxeterMatrix.A 4).IsLiftable ![a, c, c', a'] := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [An_val, ha, hc, hc', ha', h1, h2, h3, h4, h5, h6,
      inv 3 ha hc h1, inv 3 hc hc' h2, inv 3 hc' ha' h3, inv 2 ha hc' h4, inv 2 hc ha' h5,
      inv 2 ha ha' h6]
  let φ := (permCoxeterSystem 4).lift ⟨_, hl⟩
  have e : ∀ i, φ ((permCoxeterSystem 4).simple i) = ![a, c, c', a'] i :=
    (permCoxeterSystem 4).lift_apply_simple hl
  have h : ((permCoxeterSystem 4).simple 3 * (permCoxeterSystem 4).simple 0
      * ((permCoxeterSystem 4).simple 1 * (permCoxeterSystem 4).simple 2
        * (permCoxeterSystem 4).simple 1)) ^ 4 = 1 := by
    simp only [permCox_simple]
    decide
  have h' := congrArg φ h
  rw [map_pow, map_mul, map_mul, map_mul, map_mul, e, e, e, e, map_one] at h'
  exact h'

/-- An element that commutes with two elements commutes with their alternating products. -/
theorem commute_altEnd {a b x : G} (ha : Commute x a) (hb : Commute x b) (k : ℕ) :
    Commute x (altEnd a b k) := by
  induction k generalizing a b with
  | zero => exact Commute.one_right x
  | succ k ih => exact (ih hb ha).mul_right ha

end Orders

variable (N : ℕ)

/-! ## The reversal of the diagram -/

/-- The reversal preserves the Coxeter matrix of type `A`. -/
theorem An_rev (i j : Fin N) : CoxeterMatrix.A N (Fin.revPerm i) (Fin.revPerm j) = CoxeterMatrix.A N i j := by
  simp only [Fin.revPerm_apply, An_val, Fin.val_rev]
  split_ifs <;> first | rfl | omega

/-- The reversal is an involution. -/
theorem rev_rev (i : Fin N) : Fin.revPerm (Fin.revPerm i) = i := by simp

/-- **The fold is conjugation by the longest element** `w₀ : x ↦ N - x`. -/
theorem foldW_rev_eq_conj (x : Equiv.Perm (Fin (N + 1))) :
    foldW (permCoxeterSystem N) (An_rev N) x = Fin.revPerm * x * Fin.revPerm⁻¹ := by
  have h : foldW (permCoxeterSystem N) (An_rev N) = (MulAut.conj Fin.revPerm).toMonoidHom := by
    refine (permCoxeterSystem N).ext_simple fun i => ?_
    rw [foldW_simple, permCox_simple, permCox_simple]
    show _ = Fin.revPerm * s N i * Fin.revPerm⁻¹
    rw [s, s, ← Equiv.swap_apply_apply, Equiv.swap_comm]
    simp [Fin.rev_castSucc, Fin.rev_succ]
  rw [h]; rfl

/-- **The fixed subgroup is the centraliser of the longest element.** -/
theorem fixedW_eq_centralizer : fixedW (permCoxeterSystem N) (An_rev N)
    = Subgroup.centralizer {(Fin.revPerm : Equiv.Perm (Fin (N + 1)))} := by
  ext x
  rw [mem_fixedW, foldW_rev_eq_conj, mul_inv_eq_iff_eq_mul, Subgroup.mem_centralizer_singleton_iff]
  first | rfl | exact eq_comm

/-! ## The orbits -/

/-- The representative of the orbit `k`. -/
def orbitRep (k : Fin ((N + 1) / 2)) : Fin N := ⟨k, by omega⟩

/-- The weight of the simple reflection `k`: the length of the longest element of the orbit. -/
def typeBWeight (k : Fin ((N + 1) / 2)) : ℕ :=
  if (k : ℕ) + 1 < (N + 1) / 2 then 2 else if N % 2 = 1 then 1 else 3

/-- The bond between the two elements of an orbit is the weight. -/
theorem An_orbitRep (k : Fin ((N + 1) / 2)) :
    CoxeterMatrix.A N (orbitRep N k) (Fin.revPerm (orbitRep N k)) = typeBWeight N k := by
  have := k.2
  simp only [Fin.revPerm_apply, An_val, Fin.val_rev, orbitRep, typeBWeight]
  split_ifs <;> first | rfl | omega

/-- The labels `k < ⌊n/2⌋` list the orbits of the reversal. -/
theorem isOrbitList_orbitRep : IsOrbitList (CoxeterMatrix.A N) Fin.revPerm (orbitRep N) where
  finite k := by rw [An_orbitRep, typeBWeight]; split_ifs <;> omega
  injective k l h := by
    have := k.2; have := l.2
    simp only [orbitRep, Fin.revPerm_apply, Fin.ext_iff, Fin.val_rev] at h ⊢
    omega
  surjective i _ := by
    have := i.2
    simp only [orbitRep, Fin.revPerm_apply, Fin.ext_iff, Fin.val_rev]
    by_cases h : (i : ℕ) < (N + 1) / 2
    · exact ⟨⟨i, h⟩, Or.inl rfl⟩
    · exact ⟨⟨N - (i + 1), by omega⟩, Or.inr (by simp; omega)⟩

/-! ## The orders of the products -/

local notation "cs" => permCoxeterSystem N

/-- A simple reflection moves the first of its two points up. -/
theorem simple_up {i : Fin N} {x y : Fin (N + 1)} (hx : (x : ℕ) = i) (hy : (y : ℕ) = i + 1) :
    (cs).simple i x = y := by
  rw [permCox_simple, s, show x = i.castSucc from Fin.ext hx, Equiv.swap_apply_left]
  exact (Fin.ext hy).symm

/-- A simple reflection moves the second of its two points down. -/
theorem simple_down {i : Fin N} {x y : Fin (N + 1)} (hx : (x : ℕ) = i + 1) (hy : (y : ℕ) = i) :
    (cs).simple i x = y := by
  rw [permCox_simple, s, show x = i.succ from Fin.ext hx, Equiv.swap_apply_right]
  exact (Fin.ext hy).symm

/-- A simple reflection fixes every other point. -/
theorem simple_fix {i : Fin N} {x : Fin (N + 1)} (h1 : (x : ℕ) ≠ i) (h2 : (x : ℕ) ≠ i + 1) :
    (cs).simple i x = x := by
  rw [permCox_simple, s]
  exact Equiv.swap_apply_of_ne_of_ne (fun h => h1 (congrArg Fin.val h))
    (fun h => h2 (congrArg Fin.val h))

/-- The generator of the orbit `k`, away from the end: two commuting reflections. -/
theorem longest_of_lt {k : Fin ((N + 1) / 2)} (hk : (k : ℕ) + 1 < (N + 1) / 2) :
    longest cs Fin.revPerm (orbitRep N k)
      = (cs).simple (Fin.revPerm (orbitRep N k)) * (cs).simple (orbitRep N k) := by
  rw [longest, An_orbitRep, typeBWeight, if_pos hk]
  simp [altEnd]

/-- The last generator for even `n`: one reflection. -/
theorem longest_last_even {k : Fin ((N + 1) / 2)} (hk : (k : ℕ) + 1 = (N + 1) / 2)
    (hN : N % 2 = 1) : longest cs Fin.revPerm (orbitRep N k) = (cs).simple (orbitRep N k) := by
  rw [longest, An_orbitRep, typeBWeight, if_neg (by omega), if_pos hN]
  simp [altEnd]

/-- The last generator for odd `n`: the longest element of a subgroup `S₃`. -/
theorem longest_last_odd {k : Fin ((N + 1) / 2)} (hk : (k : ℕ) + 1 = (N + 1) / 2)
    (hN : N % 2 = 0) : longest cs Fin.revPerm (orbitRep N k)
      = (cs).simple (orbitRep N k) * (cs).simple (Fin.revPerm (orbitRep N k))
        * (cs).simple (orbitRep N k) := by
  rw [longest, An_orbitRep, typeBWeight, if_neg (by omega), if_neg (by omega)]
  simp [altEnd]

/-- The relation between two simple reflections with labels at distance at least two. -/
theorem far {i j : Fin N} (h : (i : ℕ) + 2 ≤ j) : Commute ((cs).simple i) ((cs).simple j) := by
  have h1 := (cs).simple_mul_simple_pow i j
  rw [An_val, if_neg (by omega), if_neg (by omega)] at h1
  exact comm_of_sq_one ((cs).simple_mul_simple_self i) ((cs).simple_mul_simple_self j) h1

/-- The relation between neighbours. -/
theorem near {i j : Fin N} (h : (i : ℕ) + 1 = j) :
    ((cs).simple i * (cs).simple j) ^ 3 = 1 := by
  have h1 := (cs).simple_mul_simple_pow i j
  rwa [An_val, if_neg (by omega), if_pos (by omega)] at h1

/-- Orbits at distance at least two: the product has order two. -/
theorem sq_far {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 2 ≤ l) :
    (longest cs Fin.revPerm (orbitRep N k) * longest cs Fin.revPerm (orbitRep N l)) ^ 2 = 1 := by
  have := k.2; have := l.2
  have c : Commute (longest cs Fin.revPerm (orbitRep N k))
      (longest cs Fin.revPerm (orbitRep N l)) := by
    refine commute_altEnd (commute_altEnd ?_ ?_ _).symm (commute_altEnd ?_ ?_ _).symm _
    · exact (far N (by simp [orbitRep]; omega)).symm
    · exact far N (by simp [orbitRep, Fin.val_rev]; omega)
    · exact (far N (by simp [orbitRep, Fin.val_rev]; omega)).symm
    · exact far N (by simp [orbitRep, Fin.val_rev]; omega)
  rw [c.mul_pow, pow_two, pow_two, longest_mul_self, longest_mul_self, one_mul]

/-- Neighbouring orbits away from the end: the product has order three. -/
theorem cube_near {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 1 = l) (hl : (l : ℕ) + 1 < (N + 1) / 2) :
    (longest cs Fin.revPerm (orbitRep N k) * longest cs Fin.revPerm (orbitRep N l)) ^ 3 = 1 := by
  rw [longest_of_lt N (by omega), longest_of_lt N hl]
  have h1 := near N (i := orbitRep N k) (j := orbitRep N l) (by simp [orbitRep]; omega)
  have h2 := near N (i := Fin.revPerm (orbitRep N l)) (j := Fin.revPerm (orbitRep N k))
    (by simp [orbitRep, Fin.val_rev]; omega)
  have c1 : Commute ((cs).simple (orbitRep N k)) ((cs).simple (Fin.revPerm (orbitRep N l))) :=
    far N (by simp [orbitRep, Fin.val_rev]; omega)
  have c2 : Commute ((cs).simple (orbitRep N k)) ((cs).simple (Fin.revPerm (orbitRep N k))) :=
    far N (by simp [orbitRep, Fin.val_rev]; omega)
  have c3 : Commute ((cs).simple (orbitRep N l)) ((cs).simple (Fin.revPerm (orbitRep N l))) :=
    far N (by simp [orbitRep, Fin.val_rev]; omega)
  have c4 : Commute ((cs).simple (orbitRep N l)) ((cs).simple (Fin.revPerm (orbitRep N k))) :=
    far N (by simp [orbitRep, Fin.val_rev]; omega)
  have q := (cs).simple_mul_simple_self
  have h2' : ((cs).simple (Fin.revPerm (orbitRep N k))
      * (cs).simple (Fin.revPerm (orbitRep N l))) ^ 3 = 1 := by
    rw [mul_eq_inv (q _) (q _), inv_pow, h2, inv_one]
  have e : (cs).simple (Fin.revPerm (orbitRep N k)) * (cs).simple (orbitRep N k)
        * ((cs).simple (Fin.revPerm (orbitRep N l)) * (cs).simple (orbitRep N l))
      = (cs).simple (Fin.revPerm (orbitRep N k)) * (cs).simple (Fin.revPerm (orbitRep N l))
        * ((cs).simple (orbitRep N k) * (cs).simple (orbitRep N l)) :=
    c1.mul_mul_mul_comm _ _
  have c : Commute ((cs).simple (Fin.revPerm (orbitRep N k))
      * (cs).simple (Fin.revPerm (orbitRep N l)))
      ((cs).simple (orbitRep N k) * (cs).simple (orbitRep N l)) :=
    ((c2.symm.mul_right c4.symm).mul_left (c1.symm.mul_right c3.symm))
  rw [e, c.mul_pow, h2', h1, one_mul]

/-- The last two orbits: the fourth power of the product is one. -/
theorem pow_four_last {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 1 = l)
    (hl : (l : ℕ) + 1 = (N + 1) / 2) :
    (longest cs Fin.revPerm (orbitRep N k) * longest cs Fin.revPerm (orbitRep N l)) ^ 4 = 1 := by
  have q := (cs).simple_mul_simple_self
  rw [longest_of_lt N (by omega)]
  have h1 := near N (i := orbitRep N k) (j := orbitRep N l) (by simp [orbitRep]; omega)
  have h6 := (far N (i := orbitRep N k) (j := Fin.revPerm (orbitRep N k))
    (by simp [orbitRep, Fin.val_rev]; omega))
  have sq : ∀ {i j : Fin N}, Commute ((cs).simple i) ((cs).simple j) →
      ((cs).simple i * (cs).simple j) ^ 2 = 1 := fun c => by
    rw [c.mul_pow, pow_two, pow_two, q, q, one_mul]
  rcases Nat.mod_two_eq_zero_or_one N with hN | hN
  · rw [longest_last_odd N hl hN]
    exact pow_four_A4 (q _) (q _) (q _) (q _) h1
      (near N (by simp [orbitRep, Fin.val_rev]; omega))
      (near N (by simp [orbitRep, Fin.val_rev]; omega))
      (sq (far N (by simp [orbitRep, Fin.val_rev]; omega)))
      (sq (far N (by simp [orbitRep, Fin.val_rev]; omega))) (sq h6)
  · rw [longest_last_even N hl hN]
    exact pow_four_A3 (q _) (q _) (q _) h1
      (near N (by simp [orbitRep, Fin.val_rev]; omega)) (sq h6)

/-- The values of the generator of the last orbit but one that are needed to see that it does not
commute with the last one: `l ↦ l - 1` and `N - l ↦ N - l + 1`. -/
theorem longest_apply {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 1 = l)
    (hl : (l : ℕ) + 1 = (N + 1) / 2) {p x y z : Fin (N + 1)} (hp : (p : ℕ) = k)
    (hx : (x : ℕ) = l) (hy : (y : ℕ) = N - k - 1) (hz : (z : ℕ) = N - k) :
    longest cs Fin.revPerm (orbitRep N k) x = p ∧
      longest cs Fin.revPerm (orbitRep N k) y = z := by
  have hkr : ((orbitRep N k : Fin N) : ℕ) = k := rfl
  have hkr' : ((Fin.revPerm (orbitRep N k) : Fin N) : ℕ) = N - (k + 1) := by
    simp [orbitRep, Fin.val_rev]
  rw [longest_of_lt N (by omega)]
  constructor
  · have h1 : (cs).simple (orbitRep N k) x = p := simple_down N (by omega) (by omega)
    have h2 : (cs).simple (Fin.revPerm (orbitRep N k)) p = p :=
      simple_fix N (by omega) (by omega)
    rw [Equiv.Perm.mul_apply, h1, h2]
  · have h1 : (cs).simple (orbitRep N k) y = y := simple_fix N (by omega) (by omega)
    have h2 : (cs).simple (Fin.revPerm (orbitRep N k)) y = z :=
      simple_up N (by omega) (by omega)
    rw [Equiv.Perm.mul_apply, h1, h2]

/-- The values of the generator of the last orbit: it exchanges `l` and `N - l`, and fixes
`l - 1`. -/
theorem longest_last_apply {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 1 = l)
    (hl : (l : ℕ) + 1 = (N + 1) / 2) {p x y : Fin (N + 1)} (hp : (p : ℕ) = k)
    (hx : (x : ℕ) = l) (hy : (y : ℕ) = N - k - 1) :
    longest cs Fin.revPerm (orbitRep N l) x = y ∧
      longest cs Fin.revPerm (orbitRep N l) p = p := by
  have hlr : ((orbitRep N l : Fin N) : ℕ) = l := rfl
  have hlr' : ((Fin.revPerm (orbitRep N l) : Fin N) : ℕ) = N - (l + 1) := by
    simp [orbitRep, Fin.val_rev]
  have hlp : (cs).simple (orbitRep N l) p = p := simple_fix N (by omega) (by omega)
  rcases Nat.mod_two_eq_zero_or_one N with hN | hN
  · obtain ⟨q, hq⟩ : ∃ q : Fin (N + 1), (q : ℕ) = l + 1 := ⟨⟨l + 1, by omega⟩, rfl⟩
    rw [longest_last_odd N hl hN]
    have h1 : (cs).simple (orbitRep N l) x = q := simple_up N (by omega) (by omega)
    have h2 : (cs).simple (Fin.revPerm (orbitRep N l)) q = y :=
      simple_up N (by omega) (by omega)
    have h3 : (cs).simple (orbitRep N l) y = y := simple_fix N (by omega) (by omega)
    have h4 : (cs).simple (Fin.revPerm (orbitRep N l)) p = p :=
      simple_fix N (by omega) (by omega)
    constructor
    · rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, h1, h2, h3]
    · rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hlp, h4, hlp]
  · rw [longest_last_even N hl hN]
    exact ⟨simple_up N (by omega) (by omega), hlp⟩

/-- The last two orbits: the square of the product is not one. -/
theorem sq_last_ne {k l : Fin ((N + 1) / 2)} (h : (k : ℕ) + 1 = l)
    (hl : (l : ℕ) + 1 = (N + 1) / 2) :
    (longest cs Fin.revPerm (orbitRep N k) * longest cs Fin.revPerm (orbitRep N l)) ^ 2 ≠ 1 := by
  intro h2
  have hc := comm_of_sq_one (longest_mul_self cs Fin.revPerm (orbitRep N k))
    (longest_mul_self cs Fin.revPerm (orbitRep N l)) h2
  obtain ⟨p, hp⟩ : ∃ p : Fin (N + 1), (p : ℕ) = k := ⟨⟨k, by omega⟩, rfl⟩
  obtain ⟨x, hx⟩ : ∃ x : Fin (N + 1), (x : ℕ) = l := ⟨⟨l, by omega⟩, rfl⟩
  obtain ⟨y, hy⟩ : ∃ y : Fin (N + 1), (y : ℕ) = N - k - 1 := ⟨⟨N - k - 1, by omega⟩, rfl⟩
  obtain ⟨z, hz⟩ : ∃ z : Fin (N + 1), (z : ℕ) = N - k := ⟨⟨N - k, by omega⟩, rfl⟩
  obtain ⟨h3, h4⟩ := longest_apply N h hl hp hx hy hz
  obtain ⟨h5, h6⟩ := longest_last_apply N h hl hp hx hy
  have hv := congrArg (fun g : Equiv.Perm (Fin (N + 1)) => g x) hc
  simp only [Equiv.Perm.mul_apply, h3, h4, h5, h6] at hv
  have := congrArg Fin.val hv
  omega

/-- **The matrix of the fixed subgroup is the Coxeter matrix of type `B`.** -/
theorem orderMatrix_eq : (isLengthSystem_fixed cs (An_rev N) (rev_rev N)
    (isOrbitList_orbitRep N)).orderMatrix = CoxeterMatrix.B ((N + 1) / 2) := by
  set S := isLengthSystem_fixed cs (An_rev N) (rev_rev N) (isOrbitList_orbitRep N) with hS
  have hB : ∀ k l : Fin ((N + 1) / 2), CoxeterMatrix.B ((N + 1) / 2) k l
      = if k = l then 1 else if (k : ℕ) = (N + 1) / 2 - 1 ∧ (l : ℕ) = (N + 1) / 2 - 2
        ∨ (l : ℕ) = (N + 1) / 2 - 1 ∧ (k : ℕ) = (N + 1) / 2 - 2 then 4
        else if (l : ℕ) + 1 = k ∨ (k : ℕ) + 1 = l then 3 else 2 := fun _ _ => rfl
  have key : ∀ k l : Fin ((N + 1) / 2), (k : ℕ) < l →
      S.orderMatrix k l = CoxeterMatrix.B ((N + 1) / 2) k l := by
    intro k l hkl
    have hk := k.2; have hl := l.2
    have hne : k ≠ l := fun h => by rw [h] at hkl; omega
    have hone := S.orderMatrix.off_diagonal k l hne
    change orderOf (fixedGen cs (An_rev N) (rev_rev N) (orbitRep N) k
      * fixedGen cs (An_rev N) (rev_rev N) (orbitRep N) l) ≠ 1 at hone
    show orderOf (fixedGen cs (An_rev N) (rev_rev N) (orbitRep N) k
      * fixedGen cs (An_rev N) (rev_rev N) (orbitRep N) l) = _
    rw [← Subgroup.orderOf_coe] at hone ⊢
    change orderOf (longest cs Fin.revPerm (orbitRep N k)
      * longest cs Fin.revPerm (orbitRep N l)) ≠ 1 at hone
    show orderOf (longest cs Fin.revPerm (orbitRep N k)
      * longest cs Fin.revPerm (orbitRep N l)) = _
    have hone' := fun h => hone (orderOf_eq_one_iff.mpr h)
    rw [hB, if_neg hne]
    by_cases h2 : (k : ℕ) + 2 ≤ l
    · rw [if_neg (by omega), if_neg (by omega)]
      exact orderOf_eq_prime (sq_far N h2) hone'
    · by_cases h3 : (l : ℕ) + 1 < (N + 1) / 2
      · rw [if_neg (by omega), if_pos (by omega)]
        haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
        exact orderOf_eq_prime (cube_near N (by omega) h3) hone'
      · rw [if_pos (by omega)]
        exact orderOf_eq_prime_pow (p := 2) (n := 1)
          (by simpa using sq_last_ne N (k := k) (l := l) (by omega) (by omega))
          (by simpa using pow_four_last N (k := k) (l := l) (by omega) (by omega))
  apply CoxeterMatrix.ext
  funext k l
  rcases lt_trichotomy (k : ℕ) l with h | h | h
  · exact key k l h
  · obtain rfl := Fin.ext h
    exact (S.orderMatrix.diagonal k).trans ((CoxeterMatrix.B _).diagonal k).symm
  · exact (S.orderMatrix.symmetric k l).trans ((key l k h).trans ((CoxeterMatrix.B _).symmetric l k))

/-! ## The theorems -/

/-- Transport of a Coxeter system along an equality of matrices. -/
def castSystem {B W : Type*} [Group W] {M M' : CoxeterMatrix B} (h : M = M')
    (c : CoxeterSystem M W) : CoxeterSystem M' W := h ▸ c

/-- The transport does not change the simple reflections. -/
theorem castSystem_simple {B W : Type*} [Group W] {M M' : CoxeterMatrix B} (h : M = M')
    (c : CoxeterSystem M W) : (castSystem h c).simple = c.simple := by subst h; rfl

/-- **Theorem.** The centraliser of the longest element of `S_{N+1}` is a Coxeter group of type
`B_m`, `m = ⌊(N+1)/2⌋`. -/
noncomputable def typeB : CoxeterSystem (CoxeterMatrix.B ((N + 1) / 2))
    (Subgroup.centralizer {(Fin.revPerm : Equiv.Perm (Fin (N + 1)))}) :=
  (castSystem (orderMatrix_eq N) (fixedCoxeterSystem cs (An_rev N) (rev_rev N)
    (isOrbitList_orbitRep N))).map (MulEquiv.subgroupCongr (fixedW_eq_centralizer N))

/-- The simple reflections are the longest elements of the orbits of the reversal. -/
theorem typeB_simple (k : Fin ((N + 1) / 2)) :
    ((typeB N).simple k : Equiv.Perm (Fin (N + 1)))
      = longest cs Fin.revPerm (orbitRep N k) := by
  rw [typeB, CoxeterSystem.map_simple, castSystem_simple]
  exact fixedCoxeterSystem_simple (rev_rev N) (isOrbitList_orbitRep N) k

/-- **Lusztig's weights.** Along a reduced word of the group of type `B`, the length in `S_{N+1}`
is the sum of the weights: `2` for each letter but the last one of the diagram, which has weight
`1` for even `N + 1` and `3` for odd `N + 1`. -/
theorem length_eq_sum_typeB {l : List (Fin ((N + 1) / 2))} (hl : (typeB N).IsReduced l) :
    (cs).length ((typeB N).wordProd l : Equiv.Perm (Fin (N + 1)))
      = (l.map (typeBWeight N)).sum := by
  set F := fixedCoxeterSystem cs (An_rev N) (rev_rev N) (isOrbitList_orbitRep N) with hF
  let e := MulEquiv.subgroupCongr (fixedW_eq_centralizer N)
  have hs : ∀ k, (typeB N).simple k = e (F.simple k) := fun k => by
    rw [typeB, CoxeterSystem.map_simple, castSystem_simple]
  have hw : ∀ l, (typeB N).wordProd l = e (F.wordProd l) := fun l => by
    induction l with
    | nil => simp
    | cons k l ih => rw [CoxeterSystem.wordProd_cons, ih, hs, ← map_mul, F.wordProd_cons]
  have hred : F.IsReduced l := by
    obtain ⟨l', hr', he⟩ := F.exists_isReduced (F.wordProd l)
    have hl' : l'.length = F.length (F.wordProd l) := by rw [he]; exact hr'.symm
    have h1 := (typeB N).length_wordProd_le l'
    rw [hw, ← he, ← hw, hl] at h1
    have h2 := F.length_wordProd_le l
    rw [CoxeterSystem.IsReduced]
    omega
  rw [hw]
  refine (length_eq_sum_weights (rev_rev N) (isOrbitList_orbitRep N) hred).trans ?_
  simp only [An_orbitRep]

universe u v w

/-- **The fixed subgroup of a diagram involution**, in one statement.

1. For every Coxeter system, every involution `f` of its diagram and every list `r` of the orbits
   that generate finite subgroups, the subgroup fixed by the fold is a Coxeter group on the longest
   elements of the orbits, and the length along a reduced word is the sum of their lengths
   `M i (f i)`.
2. For `S_{N+1}` and the reversal, the fold is conjugation by the longest element, and the fixed
   subgroup, its centraliser, is of type `B` with the weights `typeBWeight`. -/
-- Ref: [leitner2026] prop:diagram-fold-fixed-subgroup
-- Ref: [lusztig2003] Sec. 16.2
theorem fixed_subgroup_of_diagram_involution :
    (∀ {B : Type u} {W : Type v} {K : Type w} [Group W] {M : CoxeterMatrix B}
      (c : CoxeterSystem M W) {f : Equiv.Perm B} (hf : ∀ i j, M (f i) (f j) = M i j)
      {r : K → B}, (∀ i, f (f i) = i) → IsOrbitList M f r →
      ∃ (M' : CoxeterMatrix K) (c' : CoxeterSystem M' (fixedW c hf)),
        (∀ k, (c'.simple k : W) = longest c f (r k)) ∧
        ∀ l, c'.IsReduced l → c.length (c'.wordProd l : W)
          = (l.map fun k => M (r k) (f (r k))).sum) ∧
    ∀ N : ℕ, (∀ x, foldW (permCoxeterSystem N) (An_rev N) x
        = Fin.revPerm * x * Fin.revPerm⁻¹) ∧
      ∃ c' : CoxeterSystem (CoxeterMatrix.B ((N + 1) / 2))
          (Subgroup.centralizer {(Fin.revPerm : Equiv.Perm (Fin (N + 1)))}),
        (∀ k, (c'.simple k : Equiv.Perm (Fin (N + 1)))
          = longest (permCoxeterSystem N) Fin.revPerm (orbitRep N k)) ∧
        ∀ l, c'.IsReduced l → (permCoxeterSystem N).length (c'.wordProd l : Equiv.Perm _)
          = (l.map (typeBWeight N)).sum :=
  ⟨fun c _ hf _ h2 hr => ⟨_, fixedCoxeterSystem c hf h2 hr, fixedCoxeterSystem_simple h2 hr,
      fun _ => length_eq_sum_weights h2 hr⟩,
    fun N => ⟨foldW_rev_eq_conj N, typeB N, typeB_simple N, fun _ => length_eq_sum_typeB N⟩⟩

end QOU.IwahoriHecke.Generic
