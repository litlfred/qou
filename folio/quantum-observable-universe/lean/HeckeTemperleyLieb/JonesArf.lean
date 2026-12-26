import HeckeTemperleyLieb.JonesKnotModEight
import HeckeTemperleyLieb.JonesFourBraid

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Jones 1985, Theorem 19 and Corollary 20: the Arf invariant of a knot is `W_K(i)`

A braid word with letters `σ_{col 0}^{±1}, …, σ_{col (n−1)}^{±1}` on `m + 1` strands gives a surface with boundary the closed braid:
`m + 1` disks, one for each strand, and for each letter `j` a half-twisted band between the disks `col j` and `col j + 1`. Its first
homology has as elements the assignments `x` of coefficients to the bands with sum zero over the bands between each two
neighbouring disks (`IsCycle`). The linking number of `x` with the push-off of `y` is the Seifert form (`seifert`)

`θ(x, y) = ∑_{j < k} x_j y_k [col j = col k or col j = col k + 1] + ∑_{letters σ⁻¹} x_j y_j`.

In this file that formula is the definition of `θ`. `HeckeTemperleyLieb.SeifertDeterminant` proves that it has the property of a Seifert
form for every braid word: `det(s⁻¹ θ − s θᵀ)` on the homology is the Alexander polynomial.

The Arf invariant of the knot is that of the quadratic form `x ↦ θ(x, x)` on the homology modulo `2`: the value which the form takes
more often (`arf`).

* `cliff_col_zero`: the matrix of a braid in the Clifford algebra is the sum over all assignments `x` modulo `2`, with sign
  `(−1)^{θ(x, x)}`.
* `gaussSum_knot`: for a knot, with `n = m + 2g` letters, `∑_x (−1)^{θ(x, x)} = 2^g (1 − 2 W_K(i))`, over the homology modulo `2`.
* `jones_theorem_19`: the Arf invariant is `W_K(i)`.
* `jones_corollary_20`: `Δ_K(−1)` is `1` modulo `8` if the Arf invariant is `0`, and `5` if it is `1`.
-/

namespace QOU.LinkCarrier

open Equiv QOU.SchurWeyl.MarkovTraceAtOne

/-! ## The Seifert form of a braid word -/

section Seifert

variable {m n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool)

/-- The braid of a word: the letter `j` is `σ_{col j}`, or its inverse if `neg j`. -/
def arrayBraid : Braid m := (List.ofFn fun j => if neg j then (σ (col j))⁻¹ else σ (col j)).prod

/-- The coefficients of the Seifert form. -/
def seifertCoeff (j k : Fin n) : ℕ :=
  if j = k then (if neg j then 1 else 0) else if j < k ∧ ((col j : ℕ) = col k ∨ (col j : ℕ) = col k + 1) then 1 else 0

/-- The Seifert form of the surface of a braid word, on assignments of coefficients to its bands. -/
def seifert {A : Type*} [CommRing A] (x y : Fin n → A) : A := ∑ j, ∑ k, (seifertCoeff col neg j k : A) * (x j * y k)

/-- The first homology of the surface: over the bands between each two neighbouring disks the coefficients have sum zero. -/
def IsCycle {A : Type*} [CommRing A] (x : Fin n → A) : Prop := ∀ i, ∑ j, (if col j = i then x j else 0) = 0

instance : DecidablePred (IsCycle col (A := ZMod 2)) := fun _ => inferInstanceAs (Decidable (∀ _, _))

/-- The number of homology classes modulo `2` at which the quadratic form `θ(x, x)` has the value `a`. -/
def arfCount (a : ZMod 2) : ℕ := (Finset.univ.filter fun x : Fin n → ZMod 2 => IsCycle col x ∧ seifert col neg x x = a).card

/-- **The Arf invariant**: the value which the quadratic form `θ(x, x)` on the homology modulo `2` takes more often. -/
def arf : ℤ := if arfCount col neg 1 < arfCount col neg 0 then 0 else 1

/-- The Gauss sum `∑ (−1)^{θ(x, x)}` over the homology modulo `2`. -/
def gaussSum : ℤ := ∑ x : Fin n → ZMod 2, if IsCycle col x then sgn ℤ (seifert col neg x x) else 0

theorem gaussSum_eq : gaussSum col neg = arfCount col neg 0 - arfCount col neg 1 := by
  have h2 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
  rw [gaussSum, arfCount, arfCount, Finset.card_filter, Finset.card_filter, Nat.cast_sum, Nat.cast_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  by_cases h : IsCycle col x
  · rcases h2 (seifert col neg x x) with e | e <;> simp [h, e, sgn]
  · simp [h]

/-- The boundary, as a vector of the disks. -/
def bdry (x : Fin n → ZMod 2) : Vec m := ∑ j, x j • (unitVec (col j).castSucc + unitVec (col j).succ)

theorem bdry_eq_zero (x : Fin n → ZMod 2) : bdry col x = 0 ↔ IsCycle col x := by
  constructor
  · intro h i
    have h1 := congrArg (pre i.succ) h
    rw [bdry, map_sum, map_zero] at h1
    refine Eq.trans (Finset.sum_congr rfl fun j _ => ?_) h1
    have h2 : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
    have h3 : pre i.succ (unitVec (col j).castSucc + unitVec (col j).succ) = if col j = i then 1 else 0 := by
      rw [map_add, pre_unitVec, pre_unitVec]
      simp only [Fin.lt_def, Fin.coe_castSucc, Fin.val_succ, Fin.ext_iff]
      rcases lt_trichotomy ((col j : ℕ)) i with h | h | h
      · rw [if_pos (by omega), if_pos (by omega), if_neg (by omega)]; decide
      · rw [if_pos (by omega), if_neg (by omega), if_pos (by omega)]; decide
      · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]; decide
    rcases h2 (x j) with e | e
    · rw [e, zero_smul, map_zero, ite_self]
    · rw [e, one_smul, h3]
  · intro h
    have h1 : bdry col x = ∑ i, (∑ j, if col j = i then x j else 0) • (unitVec i.castSucc + unitVec i.succ : Vec m) := by
      simp only [Finset.sum_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.sum_eq_single (col j)]
      · rw [if_pos rfl]
      · intro i _ hi; rw [if_neg (Ne.symm hi), zero_smul]
      · simp
    rw [h1]
    exact Finset.sum_eq_zero fun i _ => by rw [h i, zero_smul]

end Seifert

section Step

variable {m n : ℕ} (col : Fin (n + 1) → Fin m) (neg : Fin (n + 1) → Bool)

theorem arrayBraid_succ : arrayBraid col neg = (if neg 0 then (σ (col 0))⁻¹ else σ (col 0)) * arrayBraid (Fin.tail col) (Fin.tail neg) := by
  rw [arrayBraid, List.ofFn_succ, List.prod_cons]; rfl

theorem bdry_cons (a : ZMod 2) (x : Fin n → ZMod 2) :
    bdry col (Fin.cons a x) = a • (unitVec (col 0).castSucc + unitVec (col 0).succ) + bdry (Fin.tail col) x := by
  rw [bdry, Fin.sum_univ_succ]; rfl

theorem seifert_cons (a : ZMod 2) (x : Fin n → ZMod 2) :
    seifert col neg (Fin.cons a x : Fin (n + 1) → ZMod 2) (Fin.cons a x) = a * ((if neg 0 then 1 else 0) + coord (col 0).castSucc (bdry (Fin.tail col) x))
      + seifert (Fin.tail col) (Fin.tail neg) x x := by
  have ha : a * a = a := by revert a; decide
  have h1 : ∀ j k : Fin n, seifertCoeff col neg j.succ k.succ = seifertCoeff (Fin.tail col) (Fin.tail neg) j k := fun j k => by
    simp only [seifertCoeff, Fin.succ_inj, Fin.succ_lt_succ_iff]; rfl
  have h2 : ∀ j : Fin n, seifertCoeff col neg j.succ 0 = 0 := fun j => by
    rw [seifertCoeff, if_neg (Fin.succ_ne_zero j), if_neg fun h => absurd h.1 (Fin.not_lt_zero _)]
  have h3 : seifertCoeff col neg 0 0 = if neg 0 then 1 else 0 := if_pos rfl
  have h4 : coord (col 0).castSucc (bdry (Fin.tail col) x) = ∑ k : Fin n, (seifertCoeff col neg 0 k.succ : ZMod 2) * x k := by
    rw [bdry, map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    have h5 : ∀ b : ZMod 2, b = 0 ∨ b = 1 := by decide
    have h6 := coord_pair (col 0).castSucc (Fin.tail col k)
    have h7 : (seifertCoeff col neg 0 k.succ : ZMod 2)
        = if ((col 0).castSucc : ℕ) = Fin.tail col k ∨ ((col 0).castSucc : ℕ) = Fin.tail col k + 1 then 1 else 0 := by
      rw [seifertCoeff, if_neg (Fin.succ_ne_zero k).symm]
      simp only [Fin.succ_pos, true_and, Fin.coe_castSucc, Fin.tail]
      split_ifs <;> simp
    rcases h5 (x k) with e | e
    · rw [e, zero_smul, map_zero, mul_zero]
    · rw [e, one_smul, h6, h7, mul_one]
  simp only [seifert, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ, h1, h2, h3, h4]
  simp only [Nat.cast_zero, zero_mul, zero_add]
  have h8 : ∑ k : Fin n, (seifertCoeff col neg 0 k.succ : ZMod 2) * (a * x k)
      = a * ∑ k : Fin n, (seifertCoeff col neg 0 k.succ : ZMod 2) * x k := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
  rw [h8, ha]
  split_ifs
  · simp; ring
  · simp

end Step

variable {R : Type*} [CommRing R] {s : Rˣ} {h : R} (hs : Root s h) {m : ℕ}

/-- **The coefficients at `0` of the operator of a braid**: the sum over the assignments `x` with boundary `S`, with sign `(−1)^{θ(x, x)}`. -/
theorem cliff_col_zero {n : ℕ} : ∀ (col : Fin n → Fin m) (neg : Fin n → Bool) (S : Vec m),
    ent (cliff hs m (arrayBraid col neg) : Op R (Vec m)) S 0
      = cval s h ^ n * ∑ x : Fin n → ZMod 2, if S = bdry col x then sgn R (seifert col neg x x) else 0 := by
  induction n with
  | zero =>
    intro col neg S
    rw [arrayBraid, List.ofFn_zero, List.prod_nil, _root_.map_one, Units.val_one, pow_zero, one_mul, Fintype.sum_unique, ent_one]
    simp [bdry, seifert, sgn_zero]
  | succ n ih =>
    intro col neg S
    have key : ∀ F : (Fin (n + 1) → ZMod 2) → R, ∑ x, F x = ∑ x : Fin n → ZMod 2, F (Fin.cons 0 x) + ∑ x : Fin n → ZMod 2, F (Fin.cons 1 x) :=
      fun F => by
        rw [← (Fin.consEquiv fun _ => ZMod 2).sum_comp, Fintype.sum_prod_type]
        exact Fin.sum_univ_two (fun a : Fin 2 => ∑ x : Fin n → ZMod 2, F (Fin.cons (α := fun _ => ZMod 2) (a : ZMod 2) x))
    set p : Vec m := unitVec (col 0).castSucc + unitVec (col 0).succ with hp
    have h1 : (cliff hs m (if neg 0 then (σ (col 0))⁻¹ else σ (col 0)) : Op R (Vec m))
        = cval s h • (1 + sgn R (if neg 0 then 1 else 0) • omega R (col 0)) := by
      split_ifs
      · rw [cliff_σ_inv, sgn_one, neg_one_smul, sub_eq_add_neg]
      · rw [cliff_σ, sgn_zero, one_smul]
    rw [arrayBraid_succ, cliff_mul, h1, smul_mul_assoc, ent_smul, add_mul, one_mul, ent_add, smul_mul_assoc,
      ent_smul, omega, weyl_mul, ih, ih, key, pow_succ', ← hp]
    simp only [bdry_cons, seifert_cons, zero_smul, zero_add, zero_mul, one_smul, one_mul, ← hp]
    rw [mul_assoc, mul_add (cval s h ^ n), Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
    congr 2
    refine Finset.sum_congr rfl fun x _ => ?_
    have h2 : S + p = bdry (Fin.tail col) x ↔ S = p + bdry (Fin.tail col) x := by
      rw [add_comm p]; exact ⟨fun h => vec_add_eq.1 h.symm, fun h => (vec_add_eq.1 h).symm⟩
    by_cases h3 : S + p = bdry (Fin.tail col) x
    · rw [if_pos h3, if_pos (h2.1 h3), h3, sgn_add, sgn_add]; ring
    · rw [if_neg h3, if_neg fun h => h3 (h2.2 h)]; ring

theorem cliff_zero_zero {n : ℕ} (col : Fin n → Fin m) (neg : Fin n → Bool) :
    ent (cliff hs m (arrayBraid col neg) : Op R (Vec m)) 0 0 = cval s h ^ n * (gaussSum col neg : R) := by
  rw [cliff_col_zero, gaussSum, Int.cast_sum]
  congr 1
  refine Finset.sum_congr rfl fun x _ => ?_
  have h1 : (0 : Vec m) = bdry col x ↔ IsCycle col x := by rw [eq_comm, bdry_eq_zero]
  have h2 : ∀ a : ZMod 2, ((sgn ℤ a : ℤ) : R) = sgn R a := fun a => by unfold sgn; split_ifs <;> simp
  by_cases h3 : IsCycle col x
  · rw [if_pos h3, if_pos (h1.2 h3), h2]
  · rw [if_neg h3, if_neg fun h => h3 (h1.1 h), Int.cast_zero]

/-! ## Words of a knot -/

/-- Every braid is the braid of a word. -/
theorem exists_word (b : Braid m) : ∃ (n : ℕ) (col : Fin n → Fin m) (neg : Fin n → Bool), arrayBraid col neg = b := by
  have key : ∃ l : List (Fin m × Bool), (l.map fun a => if a.2 then (σ a.1)⁻¹ else σ a.1).prod = b := by
    induction b using braid_induction with
    | hσ i => exact ⟨[(i, false)], by simp⟩
    | h1 => exact ⟨[], rfl⟩
    | hmul x y hx hy =>
      obtain ⟨l, rfl⟩ := hx
      obtain ⟨l', rfl⟩ := hy
      exact ⟨l ++ l', by rw [List.map_append, List.prod_append]⟩
    | hinv x hx =>
      obtain ⟨l, rfl⟩ := hx
      refine ⟨(l.map fun a => (a.1, !a.2)).reverse, ?_⟩
      rw [List.prod_inv_reverse, List.map_reverse, List.map_map, List.map_map]
      congr 2
      refine List.map_congr_left fun a _ => ?_
      rcases a with ⟨i, _ | _⟩ <;> simp
  obtain ⟨l, hl⟩ := key
  refine ⟨l.length, fun j => (l.get j).1, fun j => (l.get j).2, ?_⟩
  rw [← hl, arrayBraid]
  congr 1
  conv_rhs => rw [← List.ofFn_get l, List.map_ofFn]
  rfl

theorem writhe_word {n : ℕ} : ∀ (col : Fin n → Fin m) (neg : Fin n → Bool),
    (-1 : ℤˣ) ^ Multiplicative.toAdd (writhe m (arrayBraid col neg)) = (-1) ^ n := by
  induction n with
  | zero => intro col neg; rw [arrayBraid, List.ofFn_zero, List.prod_nil, _root_.map_one, toAdd_one, zpow_zero, pow_zero]
  | succ n ih =>
    intro col neg
    rw [arrayBraid_succ, _root_.map_mul, toAdd_mul, zpow_add, ih, pow_succ']
    congr 1
    split_ifs <;> simp [writhe_σ]

/-- In a word of a knot every generator occurs. -/
theorem col_surjective {n : ℕ} {col : Fin n → Fin m} {neg : Fin n → Bool} (hb : components (close ⟨m, arrayBraid col neg⟩) = 1) :
    Function.Surjective col := by
  intro i
  by_contra hi
  have hi' : ∀ j, col j ≠ i := fun j h => hi ⟨j, h⟩
  have key : ∀ (n : ℕ) (col : Fin n → Fin m) (neg : Fin n → Bool), (∀ j, col j ≠ i) → ∀ k : Fin (m + 1),
      ((permHom m (arrayBraid col neg) k : ℕ) ≤ i ↔ (k : ℕ) ≤ i) := by
    intro n
    induction n with
    | zero => intro col neg _ k; rw [arrayBraid, List.ofFn_zero, List.prod_nil, _root_.map_one, Perm.one_apply]
    | succ n ih =>
      intro col neg hc k
      have h0 : permHom m (if neg 0 then (σ (col 0))⁻¹ else σ (col 0)) = genPerm (col 0) := by
        split_ifs
        · rw [_root_.map_inv, permHom_σ]; exact inv_eq_of_mul_eq_one_left (genPerm_mul_self _)
        · exact permHom_σ _ _
      rw [arrayBraid_succ, _root_.map_mul, Perm.mul_apply, h0, ← ih (Fin.tail col) (Fin.tail neg) (fun j => hc j.succ) k, genPerm_apply]
      have h1 : (col 0 : ℕ) ≠ i := fun h => hc 0 (Fin.ext h)
      split_ifs with h2 h3
      · rw [h2, Fin.val_succ, Fin.coe_castSucc]; omega
      · rw [h3, Fin.val_succ, Fin.coe_castSucc]; omega
      · rfl
  have h1 := const_of_knot hb (fun k => decide ((k : ℕ) ≤ i)) (fun j => by simp only [key n col neg hi' j]) 0 (Fin.last m)
  have h2 : ¬ (m ≤ (i : ℕ)) := by omega
  simp [h2] at h1

/-- A word of a knot on `m + 1` strands has `m + 2g` letters, with `g` the genus of its surface. -/
theorem exists_genus {n : ℕ} {col : Fin n → Fin m} {neg : Fin n → Bool} (hb : components (close ⟨m, arrayBraid col neg⟩) = 1) :
    ∃ g, n = m + 2 * g := by
  have h1 : m ≤ n := by simpa using Fintype.card_le_of_surjective _ (col_surjective hb)
  have h2 := writhe_word col neg
  rw [neg_one_zpow_writhe_of_knot hb] at h2
  have h3 : Even n ↔ Even m := by
    have e : ∀ k : ℕ, (-1 : ℤˣ) ^ k = 1 ↔ Even k := fun k => by
      rcases Nat.even_or_odd k with h | h
      · simp [h, h.neg_one_pow]
      · rw [h.neg_one_pow]; simp [Nat.not_even_iff_odd.2 h]
    rw [← e, ← e, h2]
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h1
  rw [Nat.even_add] at h3
  have h4 : Even k := by tauto
  obtain ⟨g, rfl⟩ := h4
  exact ⟨g, by ring⟩

open LaurentPolynomial

variable {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V)

include hV in
/-- **The Gauss sum of the Seifert form of a knot**: `∑ (−1)^{θ(x, x)} = 2^g (1 − 2 W_K(i))`, for a braid word with `m + 2g` letters
on `m + 1` strands. -/
theorem gaussSum_knot {g : ℕ} {col : Fin (m + 2 * g) → Fin m} {neg : Fin (m + 2 * g) → Bool}
    {w : ℤ[T;T⁻¹]} (hw : 1 - V (close ⟨m, arrayBraid col neg⟩) = ofT ((1 - T 1) * (1 - T 3) * w)) {a : ℤ} (ha : evalI w = a) :
    gaussSum col neg = 2 ^ g * (1 - 2 * a) := by
  obtain ⟨U, hU, -⟩ := existsUnique_isJones qroot
  have h1 := jones_eq_cliff qroot_root hU (arrayBraid col neg)
  rw [cliff_zero_zero] at h1
  have h2 := jones_eq_W hV hw hU
  have h3 : ((qroot ^ 2 : QRingˣ) : QRing) ^ 2 = -1 := by rw [Units.val_pow_eq_pow_val, ← pow_mul, qroot_root.four]
  rw [eval_eq_evalI h3, ha] at h2
  have h4 := qroot_root.four
  have h5 : U (close ⟨m, arrayBraid col neg⟩) = 1 - 2 * a := by
    rw [h2]
    simp only [Zsqrtd.re_intCast, Zsqrtd.im_intCast, Int.cast_zero, zero_mul, add_zero]
    linear_combination -(a : QRing) * ((qroot : QRing) ^ 4 - (qroot : QRing) ^ 2 - 1) * h4
  have h6 : -((qroot : QRing) + ↑qroot⁻¹) * cval qroot (algebraMap ℚ QRing (1 / 2)) = 1 := by
    unfold cval; linear_combination algebraMap ℚ QRing (1 / 2) * qroot_root.delta_sq + qroot_root.half
  have h7 := qroot_root.cval_sq
  rw [h5, pow_add, ← mul_assoc, ← mul_assoc, ← mul_pow, h6, one_pow, one_mul, pow_mul] at h1
  have h8 : ((gaussSum col neg - 2 ^ g * (1 - 2 * a) : ℤ) : QRing) + ((0 : ℤ) : QRing) * (qroot : QRing) ^ 2 = 0 := by
    push_cast
    rw [h1, ← mul_assoc, ← mul_pow, h7]; ring
  exact sub_eq_zero.1 (quart_indep h8).1

include hV in
/-- **Jones 1985, Theorem 19, on closed braids: the Arf invariant of a knot is `W_K(i)`**, for every braid word of the knot. -/
theorem jones_theorem_19 {n : ℕ} {col : Fin n → Fin m} {neg : Fin n → Bool} (hb : components (close ⟨m, arrayBraid col neg⟩) = 1)
    {w : ℤ[T;T⁻¹]} (hw : 1 - V (close ⟨m, arrayBraid col neg⟩) = ofT ((1 - T 1) * (1 - T 3) * w)) : evalI w = arf col neg := by
  obtain ⟨g, rfl⟩ := exists_genus hb
  have hp : (0 : ℤ) < 2 ^ g := by positivity
  rcases jonesW_gauss hV hb hw with h | h
  · have h1 := gaussSum_knot hV hw (a := 0) (by rw [h]; simp)
    rw [gaussSum_eq] at h1
    rw [h, arf, if_pos (by omega)]; simp
  · have h1 := gaussSum_knot hV hw (a := 1) (by rw [h]; simp)
    rw [gaussSum_eq] at h1
    rw [h, arf, if_neg (by omega)]; simp

/-- The Arf invariant depends only on the knot, not on the braid word. -/
theorem arf_eq_of_close_eq {m m' n n' : ℕ} {col : Fin n → Fin m} {neg : Fin n → Bool} {col' : Fin n' → Fin m'} {neg' : Fin n' → Bool}
    (hb : components (close ⟨m, arrayBraid col neg⟩) = 1) (he : close ⟨m, arrayBraid col neg⟩ = close ⟨m', arrayBraid col' neg'⟩) :
    arf col neg = arf col' neg' := by
  obtain ⟨V, hV⟩ := exists_isJones_laurent
  obtain ⟨w, hw, -⟩ := existsUnique_jonesW hV hb
  have h1 := jones_theorem_19 hV hb hw
  rw [he] at hb hw
  rw [jones_theorem_19 hV hb hw] at h1
  exact (congrArg Zsqrtd.re h1).symm

/-- **Jones 1985, Corollary 20, on closed braids** (Levine): for a knot, `Δ(−1)` is an integer which is `1` modulo `8` if the Arf
invariant is `0`, and `5` modulo `8` if it is `1`. Here `D` is the Conway polynomial at `√t = s`, `s² = −1`. -/
theorem jones_corollary_20 {n : ℕ} {col : Fin n → Fin m} {neg : Fin n → Bool} (hb : components (close ⟨m, arrayBraid col neg⟩) = 1)
    {D : BraidClosure → GaussianInt} (hD : IsConway gaussI D) :
    ∃ k : ℤ, D (close ⟨m, arrayBraid col neg⟩) = k ∧ ((arf col neg = 0 ∧ k % 8 = 1) ∨ (arf col neg = 1 ∧ k % 8 = 5)) := by
  obtain ⟨V, hV⟩ := exists_isJones_laurent
  obtain ⟨w, hw, -⟩ := existsUnique_jonesW hV hb
  obtain ⟨k, h1, h2⟩ := conway_knot_mod_eight hV hb hw
  have h3 := jones_theorem_19 hV hb hw
  refine ⟨k, h1 (by decide) hD, h2.imp (fun h => ⟨?_, h.2⟩) fun h => ⟨?_, h.2⟩⟩
  · rw [h.1] at h3; exact (congrArg Zsqrtd.re h3).symm
  · rw [h.1] at h3; exact (congrArg Zsqrtd.re h3).symm

/-- The Arf invariant of the trefoil is `1`. -/
theorem arf_trefoil : arf (m := 1) ![0, 0, 0] ![false, false, false] = 1 := by decide

/-- The Arf invariant of the figure-eight knot is `1`. -/
theorem arf_figureEight : arf (m := 2) ![0, 1, 0, 1] ![false, true, false, true] = 1 := by decide

/-- The Arf invariant of the torus knot `T(2, 7)` is `0`. -/
theorem arf_seven : arf (m := 1) ![0, 0, 0, 0, 0, 0, 0] (fun _ => false) = 0 := by decide +kernel

end QOU.LinkCarrier
