import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Int.Order.Units
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Sign.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The intersection form of the conjugate surface of a bipartite ribbon graph

A bipartite graph is given by its edges `E` and the end points `s : E → W` (white) and
`t : E → B` (black); parallel edges are allowed. A ribbon structure is a cyclic order of the edges
at every vertex. It is given here by ranks `r : E → ℤ`, different for the edges at one vertex: the
cyclic order is the one in which the edges follow each other by increasing rank, and the first
follows the last.

Goncharov and Kenyon compute the intersection form on `H₁` of the conjugate surface from the
graph: `ε(z, z') = ∑_v sgn(v) δ_v(z, z')`, where the local pairing `δ_v` takes the value `1/2` on
two consecutive corners at `v`. In terms of the ranks,
`2 δ_v(z, z') = ∑_{x < y at v} (z_x z'_y - z_y z'_x)` (`starPairing`).

* `cycles s t`: the lattice `H₁` of the graph, all chains with total weight zero at each vertex;
* `form`: the form `ε` on it, with integral values (`two_mul_form`);
* `form_self`: it is alternating;
* `form_face`: the class of a quadrilateral face pairs with a cycle as the total weight of the cycle
  on the four sides.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), section 8, Lemma 8.1, Definition 8.2. [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.ConjugateSurface

open Finset

variable {E V W B : Type*} [Fintype E] [DecidableEq E] [DecidableEq V] [DecidableEq W]
  [DecidableEq B]

/-- Twice the sum over the vertices `v` of the local pairing `δ_v`. -/
def starPairing (f : E → V) (r : E → ℤ) (n m : E → ℤ) : ℤ :=
  ∑ x, ∑ y, if f x = f y then n x * m y * (r y - r x).sign else 0

/-- The total weight at the vertex `v` is zero. -/
def Closed (f : E → V) (n : E → ℤ) : Prop := ∀ v, (∑ x, if f x = v then n x else 0) = 0

/-- The edges at one vertex have different ranks. -/
def Ranked (f : E → V) (r : E → ℤ) : Prop := ∀ x y, f x = f y → r x = r y → x = y

omit [DecidableEq E] in
theorem star_add_left (f : E → V) (r n n' m : E → ℤ) :
    starPairing f r (n + n') m = starPairing f r n m + starPairing f r n' m := by
  simp only [starPairing, ← sum_add_distrib]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
  split_ifs <;> simp [add_mul]

omit [DecidableEq E] in
theorem star_swap (f : E → V) (r n m : E → ℤ) : starPairing f r n m = -starPairing f r m n := by
  rw [starPairing, starPairing, sum_comm, ← sum_neg_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [← sum_neg_distrib]
  refine sum_congr rfl fun y _ => ?_
  simp only [eq_comm (a := f y)]
  split_ifs
  · rw [← neg_sub (r y) (r x), Int.sign_neg]; ring
  · simp

omit [DecidableEq E] in
theorem star_add_right (f : E → V) (r n m m' : E → ℤ) :
    starPairing f r n (m + m') = starPairing f r n m + starPairing f r n m' := by
  rw [star_swap, star_add_left, star_swap f r m, star_swap f r m']; ring

omit [DecidableEq E] in
theorem star_self (f : E → V) (r n : E → ℤ) : starPairing f r n n = 0 := by
  have := star_swap f r n n
  linarith

/-- The local contributions add up to an even number, up to a term that does not depend on the
end points. -/
theorem star_parity {f : E → V} {r : E → ℤ} (hr : Ranked f r) {n m : E → ℤ} (hm : Closed f m) :
    ∃ k, starPairing f r n m = 2 * k - ∑ x, n x * m x := by
  have h0 : ∑ x, ∑ y, (if f x = f y then n x * m y else 0) = 0 := by
    refine sum_eq_zero fun x _ => ?_
    have := hm (f x)
    simp only [eq_comm (b := f x)] at this
    simp only [← mul_ite_zero, ← mul_sum, this, mul_zero]
  have h1 : ∑ x, n x * m x = ∑ x, ∑ y, if f x = f y then n x * m y * (if y = x then 1 else 0)
      else 0 := by
    refine sum_congr rfl fun x _ => ?_
    rw [sum_eq_single x (fun y _ h => by simp [h]) (by simp)]
    simp
  have h2 : ∀ x y, ∃ k, (if f x = f y then n x * m y * (r y - r x).sign else 0)
      + (if f x = f y then n x * m y * (if y = x then 1 else 0) else 0)
      - (if f x = f y then n x * m y else 0) = 2 * k := by
    intro x y
    by_cases h : f x = f y
    · simp only [if_pos h]
      by_cases hxy : y = x
      · exact ⟨0, by simp [hxy]⟩
      · have hne : r y - r x ≠ 0 := fun e => hxy (hr y x h.symm (by linarith))
        rcases lt_or_gt_of_ne hne with e | e
        · exact ⟨-(n x * m y), by rw [Int.sign_eq_neg_one_of_neg e, if_neg hxy]; ring⟩
        · exact ⟨0, by rw [Int.sign_eq_one_of_pos e, if_neg hxy]; ring⟩
    · exact ⟨0, by simp [h]⟩
  choose k hk using h2
  refine ⟨∑ x, ∑ y, k x y, ?_⟩
  have h3 : starPairing f r n m + ∑ x, n x * m x
      - ∑ x, ∑ y, (if f x = f y then n x * m y else 0) = 2 * ∑ x, ∑ y, k x y := by
    rw [h1, starPairing, ← sum_add_distrib, ← sum_sub_distrib, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [← sum_add_distrib, ← sum_sub_distrib, mul_sum]
    exact sum_congr rfl fun y _ => hk x y
  linarith

/-- In the cyclic order at their common vertex, the edge `j` follows the edge `i`. -/
def Next (f : E → V) (r : E → ℤ) (i j : E) : Prop :=
  f i = f j ∧ i ≠ j ∧
    ((r i < r j ∧ ∀ y, f y = f i → r y ≤ r i ∨ r j ≤ r y) ∨ ∀ y, f y = f i → r j ≤ r y ∧ r y ≤ r i)

/-- A corner pairs with a chain as minus the weight of the chain on its two edges. -/
theorem star_corner {f : E → V} {r : E → ℤ} (hr : Ranked f r) {i j : E} (h : Next f r i j)
    {m : E → ℤ} (hm : Closed f m) :
    starPairing f r (Pi.single j 1 - Pi.single i 1) m = -(m i + m j) := by
  obtain ⟨hij, hne, h⟩ := h
  have e1 : ∀ x, starPairing f r (Pi.single x 1) m = ∑ y, if f y = f x then m y * (r y - r x).sign else 0 := by
    intro x
    rw [starPairing, sum_eq_single x (fun z _ hz => sum_eq_zero fun y _ => by simp [hz]) (by simp)]
    exact sum_congr rfl fun y _ => by simp [eq_comm]
  have e2 : starPairing f r (Pi.single j 1 - Pi.single i 1) m
      = starPairing f r (Pi.single j 1) m - starPairing f r (Pi.single i 1) m := by
    have := star_add_left f r (Pi.single j 1 - Pi.single i 1) (Pi.single i 1) m
    rw [sub_add_cancel] at this
    linarith
  have e3 : ∀ x, f x = f i → m x = ∑ y, if f y = f i then m y * (if y = x then 1 else 0) else 0 := by
    intro x hx
    rw [sum_eq_single x (fun y _ h => by simp [h]) (by simp)]
    simp [hx]
  have hs : ∀ y, f y = f i → (y = i → r y = r i) ∧ (y ≠ i → r y ≠ r i) ∧ (y ≠ j → r y ≠ r j) :=
    fun y hy => ⟨fun e => by rw [e], fun e e' => e (hr y i hy e'),
      fun e e' => e (hr y j (hy.trans hij) e')⟩
  have hrij : r i ≠ r j := fun e => hne (hr i j hij e)
  rw [e2, e1, e1, ← hij]
  rcases h with ⟨hlt, h⟩ | h
  · rw [e3 i rfl, e3 j hij.symm, ← sum_sub_distrib, ← sum_add_distrib, ← sum_neg_distrib]
    refine sum_congr rfl fun y _ => ?_
    by_cases hy : f y = f i
    · simp only [if_pos hy]
      by_cases hyi : y = i
      · subst hyi
        rw [if_neg hne, sub_self, Int.sign_eq_neg_one_of_neg (sub_neg.2 hlt)]; simp
      · by_cases hyj : y = j
        · subst hyj
          rw [if_neg hyi, sub_self, Int.sign_eq_one_of_pos (sub_pos.2 hlt)]; simp
        · obtain ⟨-, h1, h2⟩ := hs y hy
          rw [if_neg hyi, if_neg hyj]
          rcases h y hy with h' | h'
          · have h3 := lt_of_le_of_ne h' (h1 hyi)
            rw [Int.sign_eq_neg_one_of_neg (sub_neg.2 h3),
              Int.sign_eq_neg_one_of_neg (sub_neg.2 (h3.trans hlt))]; simp
          · have h3 := lt_of_le_of_ne h' (h2 hyj).symm
            rw [Int.sign_eq_one_of_pos (sub_pos.2 h3),
              Int.sign_eq_one_of_pos (sub_pos.2 (hlt.trans h3))]; simp
    · simp [hy]
  · have h0 : (2 : ℤ) * ∑ y, (if f y = f i then m y else 0) = 0 := by rw [hm (f i), mul_zero]
    have key : ∑ y, (if f y = f i then m y * (r y - r j).sign else 0)
        - ∑ y, (if f y = f i then m y * (r y - r i).sign else 0) + (m i + m j)
        = 2 * ∑ y, (if f y = f i then m y else 0) := by
      rw [e3 i rfl, e3 j hij.symm, ← sum_sub_distrib, ← sum_add_distrib, ← sum_add_distrib, mul_sum]
      refine sum_congr rfl fun y _ => ?_
      by_cases hy : f y = f i
      · simp only [if_pos hy]
        obtain ⟨-, h1, h2⟩ := hs y hy
        obtain ⟨h3, h4⟩ := h y hy
        have hlt : r j < r i := lt_of_le_of_ne (h i rfl).1 hrij.symm
        by_cases hyi : y = i
        · subst hyi
          rw [if_neg hne, sub_self, Int.sign_eq_one_of_pos (sub_pos.2 hlt)]; simp; ring
        · by_cases hyj : y = j
          · subst hyj
            rw [if_neg hyi, sub_self, Int.sign_eq_neg_one_of_neg (sub_neg.2 hlt)]; simp; ring
          · rw [if_neg hyi, if_neg hyj,
              Int.sign_eq_one_of_pos (sub_pos.2 (lt_of_le_of_ne h3 (h2 hyj).symm)),
              Int.sign_eq_neg_one_of_neg (sub_neg.2 (lt_of_le_of_ne h4 (h1 hyi)))]; simp; ring
      · simp [hy]
    linarith

/-! ## The form on the cycles -/

omit [DecidableEq E] in
theorem Closed.neg {f : E → V} {x : E → ℤ} (h : Closed f x) : Closed f (-x) := by
  intro v
  have e : (∑ y, if f y = v then (-x) y else 0) = -∑ y, if f y = v then x y else 0 := by
    rw [← sum_neg_distrib]
    exact sum_congr rfl fun y _ => by split_ifs <;> simp
  rw [e, h v, neg_zero]

/-- The cycles of the graph: the chains with total weight zero at every vertex. -/
def cycles (s : E → W) (t : E → B) : AddSubgroup (E → ℤ) where
  carrier := {z | Closed s z ∧ Closed t z}
  zero_mem' := by constructor <;> intro v <;> simp
  add_mem' := by
    rintro x y ⟨h1, h2⟩ ⟨h3, h4⟩
    constructor <;> intro v
    · have := h1 v; have := h3 v
      simp only [Pi.add_apply, ite_add_zero, sum_add_distrib]; linarith
    · have := h2 v; have := h4 v
      simp only [Pi.add_apply, ite_add_zero, sum_add_distrib]; linarith
  neg_mem' := fun h => ⟨h.1.neg, h.2.neg⟩

variable {s : E → W} {t : E → B} {r r' : E → ℤ}

theorem even_star_sub_star (hr : Ranked s r) (hr' : Ranked t r') (n m : cycles s t) :
    ∃ k, starPairing s r n m - starPairing t r' n m = 2 * k := by
  obtain ⟨k, hk⟩ := star_parity hr (n := n) m.2.1
  obtain ⟨k', hk'⟩ := star_parity hr' (n := n) m.2.2
  exact ⟨k - k', by rw [hk, hk']; ring⟩

/-- The intersection form of the conjugate surface: `ε = ∑ δ_v` over the white vertices minus
`∑ δ_v` over the black vertices. -/
def form (hr : Ranked s r) (hr' : Ranked t r') : cycles s t →+ cycles s t →+ ℤ :=
  AddMonoidHom.mk' (fun n => AddMonoidHom.mk' (fun m => (starPairing s r n m - starPairing t r' n m) / 2)
    fun m m' => by
      obtain ⟨k, hk⟩ := even_star_sub_star hr hr' n m
      obtain ⟨k', hk'⟩ := even_star_sub_star hr hr' n m'
      (try dsimp only)
      rw [AddSubgroup.coe_add, star_add_right, star_add_right]
      omega) fun n n' => by
    refine AddMonoidHom.ext fun m => ?_
    obtain ⟨k, hk⟩ := even_star_sub_star hr hr' n m
    obtain ⟨k', hk'⟩ := even_star_sub_star hr hr' n' m
    simp only [AddMonoidHom.mk'_apply, AddMonoidHom.add_apply, AddSubgroup.coe_add, star_add_left]
    omega

theorem two_mul_form (hr : Ranked s r) (hr' : Ranked t r') (n m : cycles s t) :
    2 * form hr hr' n m = starPairing s r n m - starPairing t r' n m := by
  obtain ⟨k, hk⟩ := even_star_sub_star hr hr' n m
  change 2 * ((starPairing s r n m - starPairing t r' n m) / 2) = _
  omega

theorem form_self (hr : Ranked s r) (hr' : Ranked t r') (n : cycles s t) :
    form hr hr' n n = 0 := by
  have := two_mul_form hr hr' n n
  rw [star_self, star_self] at this
  omega

/-- The edges `c, e, d, b` are the sides of a face, in the order in which its boundary passes them
with the face on the left. The boundary goes along `c` from white to black. -/
structure IsFace (s : E → W) (t : E → B) (r r' : E → ℤ) (b c d e : E) : Prop where
  cb : Next s r c b
  ec : Next t r' e c
  de : Next s r d e
  bd : Next t r' b d

/-- The boundary of the face, with the edges oriented from white to black. -/
def faceChain (b c d e : E) : E → ℤ :=
  Pi.single d 1 + Pi.single c 1 - (Pi.single b 1 + Pi.single e 1)

/-- **The class of a quadrilateral face pairs with a cycle as its total weight on the four sides.**
-/
theorem form_face (hr : Ranked s r) (hr' : Ranked t r') {b c d e : E}
    (hf : IsFace s t r r' b c d e) (w z : cycles s t) (hw : (w : E → ℤ) = faceChain b c d e) :
    form hr hr' w z = (z : E → ℤ) b + (z : E → ℤ) c + (z : E → ℤ) d + (z : E → ℤ) e := by
  have key := two_mul_form hr hr' w z
  have neg : ∀ {V : Type _} [DecidableEq V] (f : E → V) (ρ : E → ℤ) (i j : E),
      starPairing f ρ (Pi.single i 1 - Pi.single j 1) z = -starPairing f ρ (Pi.single j 1 - Pi.single i 1) z := by
    intro V _ f ρ i j
    have := star_add_left f ρ (Pi.single i 1 - Pi.single j 1) (Pi.single j 1 - Pi.single i 1) z
    rw [sub_add_sub_cancel, sub_self] at this
    have h0 : starPairing f ρ 0 z = 0 := by simp [starPairing]
    linarith
  have h1 : (w : E → ℤ) = (Pi.single c 1 - Pi.single b 1) + (Pi.single d 1 - Pi.single e 1) := by
    rw [hw, faceChain]; abel
  have h2 : (w : E → ℤ) = (Pi.single c 1 - Pi.single e 1) + (Pi.single d 1 - Pi.single b 1) := by
    rw [hw, faceChain]; abel
  have k1 : starPairing s r w z = (z : E → ℤ) c + (z : E → ℤ) b + ((z : E → ℤ) d + (z : E → ℤ) e) := by
    rw [h1, star_add_left, neg s r c b, neg s r d e, star_corner hr hf.cb z.2.1,
      star_corner hr hf.de z.2.1]
    ring
  have k2 : starPairing t r' w z = -((z : E → ℤ) e + (z : E → ℤ) c) - ((z : E → ℤ) b + (z : E → ℤ) d) := by
    rw [h2, star_add_left, star_corner hr' hf.ec z.2.2, star_corner hr' hf.bd z.2.2]
    ring
  rw [k1, k2] at key
  linarith

end MathlibExt.Cluster.ConjugateSurface
