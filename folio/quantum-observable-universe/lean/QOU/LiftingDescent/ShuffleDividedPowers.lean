import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge

/-!
# Divided powers in the shuffle algebra, and what they force on integral characters

Bean `qou-wka6` (DP-7). For a nonempty word `u`, the `k`-th shuffle power `u ⧢ ⋯ ⧢ u` is `k!`
times an integer combination of words. The list `shufflePow a v k` of words realises that
quotient for `u = a v`: since every word of the shuffle power starts with `a`,

  `u^{[0]} = 1`,  `u^{[k+1]} = a · (v ⧢ u^{[k]})`.

* `sum_shuffleEval_comm`: `⟨S, u ⧢ (v ⧢ w)⟩ = ⟨S, v ⧢ (u ⧢ w)⟩`, for every `S`.
* `sum_shuffleEval_shufflePow`: `u ⧢ u^{[k]} = (k + 1) u^{[k+1]}`, tested against every `S`.
* `IsShuffleGroupLike.pow_eq`: a shuffle character `S` satisfies `S(u)^k = k! · ⟨S, u^{[k]}⟩`.
* `IsShuffleGroupLike.eq_zero_of_int`: **a shuffle character with integer values on all words
  vanishes on every nonempty word.** Indeed `k!` divides `S(u)^k` for every `k`, and `k!`
  outgrows `|S(u)|^k`.

So a group-like series with integer coefficients is `1`: the exponential of a nonzero Lie series
always has denominators, whatever the Lie series is. No analysis is used; everything is a finite
sum, and the last step compares integers.
-/

set_option autoImplicit false

namespace QOU.Torsion.ChenMultiplicativeIntegralBridge

section ShuffleDP

variable {α R : Type*} [CommRing R]

/-- Total value of `T` on a list of words. -/
def listEval (T : List α → R) (L : List (List α)) : R := (L.map T).sum

theorem listEval_append (T : List α → R) (L M : List (List α)) :
    listEval T (L ++ M) = listEval T L + listEval T M := by
  simp [listEval]

theorem listEval_add (T U : List α → R) (L : List (List α)) :
    listEval (fun w => T w + U w) L = listEval T L + listEval U L := by
  simp [listEval, List.sum_map_add]

theorem listEval_map (T : List α → R) (f : List α → List α) (L : List (List α)) :
    listEval T (L.map f) = listEval (fun w => T (f w)) L := by
  simp [listEval, Function.comp_def]

theorem listEval_flatMap (T : List α → R) (f : List α → List (List α)) (L : List (List α)) :
    listEval T (L.flatMap f) = listEval (fun w => listEval T (f w)) L := by
  induction L with
  | nil => simp [listEval]
  | cons w L ih =>
    rw [List.flatMap_cons, listEval_append, ih]; simp [listEval]

theorem listEval_mul_left (c : R) (T : List α → R) (L : List (List α)) :
    listEval (fun w => c * T w) L = c * listEval T L := by
  simp [listEval, List.sum_map_mul_left]

/-- The shuffle pairing is commutative. -/
theorem shuffleEval_comm : ∀ (S : List α → R) (u v : List α),
    shuffleEval S u v = shuffleEval S v u
  | S, [], v => by simp
  | S, a :: u, [] => by simp
  | S, a :: u, b :: v => by
    rw [shuffleEval_cons_cons, shuffleEval_cons_cons, shuffleEval_comm _ u (b :: v),
      shuffleEval_comm _ (a :: u) v, add_comm]
termination_by _ u v => u.length + v.length

theorem shuffleEval_nil (S : List α → R) : shuffleEval S [] = S :=
  funext fun v => shuffleEval_nil_left S v

/-- `⟨S, u ⧢ (v ⧢ w)⟩`. -/
def shuffleEval₃ (S : List α → R) (u v w : List α) : R := listEval (shuffleEval S u) (shuffles v w)

theorem shuffleEval₃_cons (S : List α → R) (a b c : α) (u v w : List α) :
    shuffleEval₃ S (a :: u) (b :: v) (c :: w) =
      shuffleEval₃ (sigShift a S) u (b :: v) (c :: w) +
        shuffleEval₃ (sigShift b S) (a :: u) v (c :: w) +
          shuffleEval₃ (sigShift c S) (a :: u) (b :: v) w := by
  simp only [shuffleEval₃, shuffles, listEval_append, listEval_map, shuffleEval_cons_cons,
    listEval_add]
  ring

/-- **Exchange**: `⟨S, u ⧢ (v ⧢ w)⟩ = ⟨S, v ⧢ (u ⧢ w)⟩`. -/
theorem sum_shuffleEval_comm : ∀ (S : List α → R) (u v w : List α),
    shuffleEval₃ S u v w = shuffleEval₃ S v u w
  | S, [], v, w => by
    simp [shuffleEval₃, shuffles, listEval, shuffleEval_nil]; rfl
  | S, a :: u, [], w => by
    simp [shuffleEval₃, shuffles, listEval, shuffleEval_nil]; rfl
  | S, a :: u, b :: v, [] => by
    simpa [shuffleEval₃, shuffles, listEval] using shuffleEval_comm S (a :: u) (b :: v)
  | S, a :: u, b :: v, c :: w => by
    rw [shuffleEval₃_cons, shuffleEval₃_cons, sum_shuffleEval_comm _ u (b :: v) (c :: w),
      sum_shuffleEval_comm _ (a :: u) v (c :: w), sum_shuffleEval_comm _ (a :: u) (b :: v) w]
    ring
termination_by _ u v w => u.length + v.length + w.length

/-- The divided shuffle power `u^{[k]}` of `u = a v`, as a list of words. -/
def shufflePow (a : α) (v : List α) : ℕ → List (List α)
  | 0 => [[]]
  | k + 1 => ((shufflePow a v k).flatMap (shuffles v)).map (a :: ·)

theorem listEval_shufflePow_succ (T : List α → R) (a : α) (v : List α) (k : ℕ) :
    listEval T (shufflePow a v (k + 1)) =
      listEval (shuffleEval (sigShift a T) v) (shufflePow a v k) := by
  rw [shufflePow, listEval_map, listEval_flatMap]; rfl

/-- **`u ⧢ u^{[k]} = (k + 1) · u^{[k+1]}`**, against every `S`. -/
theorem sum_shuffleEval_shufflePow (a : α) (v : List α) (k : ℕ) :
    ∀ S : List α → R, listEval (shuffleEval S (a :: v)) (shufflePow a v k) =
      ((k : R) + 1) * listEval S (shufflePow a v (k + 1)) := by
  induction k with
  | zero =>
    intro S
    rw [listEval_shufflePow_succ]
    simp [shufflePow, listEval, sigShift]
  | succ k ih =>
    intro S
    have h1 : listEval (shuffleEval S (a :: v)) (shufflePow a v (k + 1)) =
        listEval (shuffleEval (sigShift a S) v) (shufflePow a v (k + 1)) +
          listEval (fun w => shuffleEval₃ (sigShift a S) (a :: v) v w) (shufflePow a v k) := by
      conv_lhs => rw [shufflePow, listEval_map]
      simp only [shuffleEval_cons_cons, listEval_add]
      congr 1
      · rw [shufflePow, listEval_map]
      · rw [listEval_flatMap]; rfl
    have h2 : listEval (fun w => shuffleEval₃ (sigShift a S) (a :: v) v w) (shufflePow a v k) =
        listEval (shuffleEval (shuffleEval (sigShift a S) v) (a :: v)) (shufflePow a v k) := by
      congr 1; funext w
      rw [sum_shuffleEval_comm]; rfl
    rw [h1, h2, ih, ← listEval_shufflePow_succ S a v (k + 1)]
    push_cast; ring

/-- **A shuffle character on divided powers**: `S(u)^k = k! · ⟨S, u^{[k]}⟩`. -/
theorem IsShuffleGroupLike.pow_eq {S : List α → R} (hS : IsShuffleGroupLike S) (a : α)
    (v : List α) (k : ℕ) :
    S (a :: v) ^ k = (k.factorial : R) * listEval S (shufflePow a v k) := by
  induction k with
  | zero => simp [shufflePow, listEval, hS.1]
  | succ k ih =>
    have h := sum_shuffleEval_shufflePow a v k S
    have h' : listEval (shuffleEval S (a :: v)) (shufflePow a v k) =
        S (a :: v) * listEval S (shufflePow a v k) := by
      rw [← listEval_mul_left]; congr 1; funext w; exact hS.2 _ _
    rw [h'] at h
    rw [pow_succ', ih, mul_left_comm, h, Nat.factorial_succ]
    push_cast; ring

end ShuffleDP

/-- An integer all of whose powers `n^k` are divisible by `k!` is `0`. -/
theorem int_eq_zero_of_factorial_dvd_pow {n : ℤ} (h : ∀ k : ℕ, (k.factorial : ℤ) ∣ n ^ k) :
    n = 0 := by
  by_contra hn
  obtain ⟨p, hp, hprime⟩ := Nat.exists_infinite_primes (n.natAbs + 1)
  have h1 : (p : ℤ) ∣ n ^ p :=
    (Int.natCast_dvd_natCast.2 (Nat.dvd_factorial hprime.pos le_rfl)).trans (h p)
  have h2 : p ∣ n.natAbs := Int.natCast_dvd.1 ((Nat.prime_iff_prime_int.1 hprime).dvd_of_dvd_pow h1)
  have := Nat.le_of_dvd (Int.natAbs_pos.2 hn) h2
  omega

/-- **An integer-valued shuffle character is trivial**: it vanishes on every nonempty word. -/
theorem IsShuffleGroupLike.eq_zero_of_int {α : Type*} {S : List α → ℤ}
    (hS : IsShuffleGroupLike S) (a : α) (v : List α) : S (a :: v) = 0 :=
  int_eq_zero_of_factorial_dvd_pow fun k => ⟨_, by exact_mod_cast hS.pow_eq a v k⟩

/-- **Bundle for `prop:integral-shuffle-character-trivial`** (items 1–3):
(1) `u ⧢ u^{[k]} = (k + 1) · u^{[k+1]}` against every `S`; (2) a shuffle character satisfies
`S(u)^k = k! · ⟨S, u^{[k]}⟩`; (3) an integer-valued shuffle character vanishes on every nonempty
word. -/
theorem integral_shuffle_character_trivial {α : Type*} :
    (∀ (R : Type*) [CommRing R] (a : α) (v : List α) (k : ℕ) (S : List α → R),
        listEval (shuffleEval S (a :: v)) (shufflePow a v k) =
          ((k : R) + 1) * listEval S (shufflePow a v (k + 1))) ∧
    (∀ (R : Type*) [CommRing R] (S : List α → R), IsShuffleGroupLike S →
        ∀ (a : α) (v : List α) (k : ℕ),
          S (a :: v) ^ k = (k.factorial : R) * listEval S (shufflePow a v k)) ∧
    (∀ S : List α → ℤ, IsShuffleGroupLike S → ∀ (a : α) (v : List α), S (a :: v) = 0) :=
  ⟨fun _ _ a v k S => sum_shuffleEval_shufflePow a v k S,
   fun _ _ _ hS a v k => hS.pow_eq a v k,
   fun _ hS a v => hS.eq_zero_of_int a v⟩

end QOU.Torsion.ChenMultiplicativeIntegralBridge
