/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Basic
import Mathlib.Algebra.Algebra.Tower
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Support
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.LinearCombination

/-!
# The polynomial representation of the Khovanov–Lauda–Rouquier algebras

Let `K` be a commutative ring with an action of the symmetric group `S_n` and elements
`x 0, …, x (n - 1)` that the group permutes, whose differences are invertible. The algebra `R(S)` acts on the functions from the words in `S` to `K`.
The idempotent `e w` keeps the value at `w`, the dot `y r` multiplies by `x r`, and the crossing
`ψ r` acts at a word `v` whose letters in places `r`, `r + 1` are `i`, `j`

* by the divided difference `(s f − f) / (x r − x (r + 1))` if `i = j`,
* by exchanging the variables and multiplying by `P i j (x r) (x (r + 1))` if `i ≠ j`.

Here `P i j (u, v) * P j i (v, u) = Q i j (u, v)`. One can take `P i j = Q i j` for `i < j` and `1`
for `i > j`, in some linear order of the labels.

The representation keeps the polynomials. We use a ring in which the differences of the variables
are invertible, because there the divided difference is a product with the inverse `D r (r + 1)`,
and the relations are identities in a commutative ring.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.3.
-/

namespace MathlibExt.KLR

open Equiv

section DivDiff

variable {k : Type*} [CommRing k] {K : Type*} [CommRing K] [Algebra k K]

/-- The divided difference is the quotient that its name says. -/
theorem divDiff_mul_sub (f : ℕ × ℕ →₀ k) (u v w : K) :
    divDiff f u v w * (u - w) = eval₂ f u v - eval₂ f w v := by
  simp only [divDiff, eval₂, Finsupp.sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← smul_sub, smul_mul_assoc]
  congr 1
  rw [← Finset.sum_mul, mul_right_comm, geom_sum₂_mul, sub_mul]

end DivDiff

/-- The two variables of a polynomial exchanged. -/
noncomputable def flip {k : Type*} [CommRing k] (f : ℕ × ℕ →₀ k) : ℕ × ℕ →₀ k := f.mapDomain Prod.swap

theorem eval₂_flip {k : Type*} [CommRing k] {K : Type*} [CommRing K] [Algebra k K]
    (f : ℕ × ℕ →₀ k) (u v : K) : eval₂ (flip f) u v = eval₂ f v u := by
  rw [eval₂, flip, Finsupp.sum_mapDomain_index_inj Prod.swap_injective]
  exact Finsupp.sum_congr fun p _ => by rw [Prod.fst_swap, Prod.snd_swap, mul_comm]

/-- The exchange of the strands `r` and `r + 1`. -/
def sw (n r : ℕ) : Perm (Fin n) :=
  if h : r + 1 < n then swap ⟨r, Nat.lt_of_succ_lt h⟩ ⟨r + 1, h⟩ else 1

theorem sw_of_lt {n r : ℕ} (h : r + 1 < n) :
    sw n r = swap ⟨r, Nat.lt_of_succ_lt h⟩ ⟨r + 1, h⟩ := dif_pos h

theorem sw_mul_self (n r : ℕ) : sw n r * sw n r = 1 := by
  unfold sw; split_ifs <;> simp

theorem sw_braid {n r : ℕ} (hr : r + 1 + 1 < n) :
    sw n (r + 1) * sw n r * sw n (r + 1) = sw n r * sw n (r + 1) * sw n r := by
  rw [sw_of_lt hr, sw_of_lt (Nat.lt_of_succ_lt hr)]
  have h1 := swap_mul_swap_mul_swap (x := (⟨r, by omega⟩ : Fin n)) (y := ⟨r + 1, by omega⟩)
    (z := ⟨r + 1 + 1, hr⟩) (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega)
  have h2 := swap_mul_swap_mul_swap (x := (⟨r + 1 + 1, hr⟩ : Fin n)) (y := ⟨r + 1, by omega⟩)
    (z := ⟨r, by omega⟩) (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega)
  rw [swap_comm (⟨r + 1, _⟩ : Fin n) ⟨r, _⟩, swap_comm (⟨r + 1 + 1, _⟩ : Fin n) ⟨r + 1, _⟩] at h2
  rw [h1, h2, swap_comm]

theorem swapAt_eq {I : Type*} {n r : ℕ} (h : r + 1 < n) (w : Fin n → I) :
    swapAt r h w = w ∘ sw n r := by rw [sw_of_lt h]; rfl

/-- The data of the polynomial representation: a commutative ring with an action of the symmetric
group and variables that the group permutes. The differences of the variables are invertible. -/
structure Vars (U : Type*) [CommRing U] (n : ℕ) (K : Type*) [CommRing K] [Algebra U K] where
  /-- The action of the symmetric group. -/
  act : Perm (Fin n) →* (K →ₐ[U] K)
  /-- The variables. -/
  x : Fin n → K
  act_x : ∀ σ i, act σ (x i) = x (σ i)
  /-- The inverses of the differences. -/
  d : Fin n → Fin n → K
  d_mul : ∀ i j, i ≠ j → d i j * (x i - x j) = 1

namespace Vars

variable {U : Type*} [CommRing U] {n : ℕ} {K : Type*} [CommRing K] [Algebra U K] (V : Vars U n K)

theorem act_act (σ τ : Perm (Fin n)) (z : K) : V.act σ (V.act τ z) = V.act (σ * τ) z := by
  rw [map_mul]; rfl

theorem act_one (z : K) : V.act 1 z = z := by rw [map_one]; rfl

/-- The variable of a strand given by a number. -/
def X (r : ℕ) : K := if h : r < n then V.x ⟨r, h⟩ else 0

theorem X_of_lt {r : ℕ} (h : r < n) : V.X r = V.x ⟨r, h⟩ := dif_pos h

/-- The inverse of the difference of the variables of two strands given by numbers. -/
def D (r s : ℕ) : K := if h : r < n ∧ s < n then V.d ⟨r, h.1⟩ ⟨s, h.2⟩ else 0

theorem D_mul {r s : ℕ} (hr : r < n) (hs : s < n) (h : r ≠ s) :
    V.D r s * (V.X r - V.X s) = 1 := by
  rw [X_of_lt V hr, X_of_lt V hs, D, dif_pos ⟨hr, hs⟩]
  exact V.d_mul _ _ (by simpa using h)

theorem act_d (σ : Perm (Fin n)) {i j : Fin n} (h : i ≠ j) :
    V.act σ (V.d i j) = V.d (σ i) (σ j) := by
  have h1 := congrArg (V.act σ) (V.d_mul i j h)
  rw [map_mul, map_sub, V.act_x, V.act_x, map_one] at h1
  exact left_inv_eq_right_inv h1
    ((mul_comm _ _).trans (V.d_mul _ _ fun h2 => h (σ.injective h2)))

theorem act_D (σ : Perm (Fin n)) {r s r' s' : ℕ} (hr : r < n) (hs : s < n) (h : r ≠ s)
    (hr' : r' < n) (hs' : s' < n) (h1 : σ ⟨r, hr⟩ = ⟨r', hr'⟩) (h2 : σ ⟨s, hs⟩ = ⟨s', hs'⟩) :
    V.act σ (V.D r s) = V.D r' s' := by
  rw [D, D, dif_pos ⟨hr, hs⟩, dif_pos ⟨hr', hs'⟩, act_d V σ (by simpa using h), h1, h2]

theorem D_swap {r s : ℕ} (hr : r < n) (hs : s < n) (h : r ≠ s) : V.D s r = -V.D r s := by
  have h1 := V.D_mul hr hs h
  have h2 := V.D_mul hs hr h.symm
  grind

theorem act_X_left {r : ℕ} (h : r + 1 < n) : V.act (sw n r) (V.X r) = V.X (r + 1) := by
  rw [X_of_lt V (Nat.lt_of_succ_lt h), X_of_lt V h, act_x, sw_of_lt h, swap_apply_left]

theorem act_X_right {r : ℕ} (h : r + 1 < n) : V.act (sw n r) (V.X (r + 1)) = V.X r := by
  rw [X_of_lt V (Nat.lt_of_succ_lt h), X_of_lt V h, act_x, sw_of_lt h, swap_apply_right]

theorem act_X_of_ne {r s : ℕ} (h : r + 1 < n) (h1 : s ≠ r) (h2 : s ≠ r + 1) :
    V.act (sw n r) (V.X s) = V.X s := by
  by_cases hs : s < n
  · rw [X_of_lt V hs, act_x, sw_of_lt h, swap_apply_of_ne_of_ne] <;> simpa [Fin.ext_iff]
  · rw [X, dif_neg hs, map_zero]

theorem act_D_of_ne {r s t : ℕ} (h : r + 1 < n) (hs : s < n) (ht : t < n) (hst : s ≠ t)
    (h1 : s ≠ r) (h2 : s ≠ r + 1) (h3 : t ≠ r) (h4 : t ≠ r + 1) :
    V.act (sw n r) (V.D s t) = V.D s t := by
  refine V.act_D _ hs ht hst hs ht ?_ ?_ <;>
    rw [sw_of_lt h, swap_apply_of_ne_of_ne] <;> simpa [Fin.ext_iff]

theorem act_eval₂ (σ : Perm (Fin n)) (f : ℕ × ℕ →₀ U) (u v : K) :
    V.act σ (eval₂ f u v) = eval₂ f (V.act σ u) (V.act σ v) := map_eval₂ _ _ _ _

end Vars

/-! ## The operators -/

section Operators

variable {U : Type*} [CommRing U] {n : ℕ} {K : Type*} [CommRing K] [Algebra U K] (V : Vars U n K)
variable {I : Type*} [DecidableEq I]
variable (P : I → I → (ℕ × ℕ →₀ U)) (S : Finset (Fin n → I))

/-- `S` is closed under permutation of the letters. -/
def PermClosed (S : Finset (Fin n → I)) : Prop := ∀ (σ : Perm (Fin n)), ∀ w ∈ S, w ∘ σ ∈ S

variable {S} (hS : PermClosed S)

/-- The word `v` read through the permutation `σ`. -/
def wperm (σ : Perm (Fin n)) (v : S) : S := ⟨v.1 ∘ σ, hS σ v.1 v.2⟩

omit [DecidableEq I] in
theorem wperm_wperm (σ τ : Perm (Fin n)) (v : S) :
    wperm hS τ (wperm hS σ v) = wperm hS (σ * τ) v := rfl

omit [DecidableEq I] in
theorem wperm_one (v : S) : wperm hS 1 v = v := rfl

/-- The idempotents. -/
def opE (w : Fin n → I) : Module.End U (S → K) where
  toFun f v := if v.1 = w then f v else 0
  map_add' f g := by ext v; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c f := by ext v; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

/-- The dots. -/
def opY (r : ℕ) : Module.End U (S → K) where
  toFun f v := V.X r * f v
  map_add' f g := by ext v; simp [mul_add]
  map_smul' c f := by ext v; simp

/-- The coefficient of `s f` in the action of a crossing. -/
noncomputable def cA (r : ℕ) (v : S) : K :=
  if h : r + 1 < n then
    if v.1 ⟨r, Nat.lt_of_succ_lt h⟩ = v.1 ⟨r + 1, h⟩ then V.D r (r + 1)
    else eval₂ (P (v.1 ⟨r, Nat.lt_of_succ_lt h⟩) (v.1 ⟨r + 1, h⟩)) (V.X r) (V.X (r + 1))
  else 0

/-- The coefficient of `f` in the action of a crossing. -/
noncomputable def cB (r : ℕ) (v : S) : K :=
  if h : r + 1 < n then
    if v.1 ⟨r, Nat.lt_of_succ_lt h⟩ = v.1 ⟨r + 1, h⟩ then -V.D r (r + 1) else 0
  else 0

/-- The crossings. -/
noncomputable def opΨ (r : ℕ) : Module.End U (S → K) where
  toFun f v := cA V P r v * V.act (sw n r) (f (wperm hS (sw n r) v)) + cB V r v * f v
  map_add' f g := by ext v; simp only [Pi.add_apply, map_add]; ring
  map_smul' c f := by
    ext v; simp only [Pi.smul_apply, map_smul, RingHom.id_apply, smul_add, mul_smul_comm]

@[simp] theorem opE_apply (w : Fin n → I) (f : S → K) (v : S) :
    opE (U := U) w f v = if v.1 = w then f v else 0 := rfl

omit [DecidableEq I] in
@[simp] theorem opY_apply (r : ℕ) (f : S → K) (v : S) : opY V r f v = V.X r * f v := rfl

theorem opΨ_apply (r : ℕ) (f : S → K) (v : S) :
    opΨ V P hS r f v =
      cA V P r v * V.act (sw n r) (f (wperm hS (sw n r) v)) + cB V r v * f v := rfl

variable {r : ℕ} (hr : r + 1 < n)
include hr

omit [DecidableEq I] in
theorem wperm_of_eq {v : S} (h : v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩) :
    wperm hS (sw n r) v = v := by
  refine Subtype.ext (funext fun i => ?_)
  simp only [wperm, Function.comp_apply, sw_of_lt hr]
  by_cases h1 : i = ⟨r, Nat.lt_of_succ_lt hr⟩
  · rw [h1, swap_apply_left, h]
  · by_cases h2 : i = ⟨r + 1, hr⟩
    · rw [h2, swap_apply_right, h]
    · rw [swap_apply_of_ne_of_ne h1 h2]

theorem opΨ_of_eq {v : S} (h : v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩) (f : S → K) :
    opΨ V P hS r f v = V.D r (r + 1) * (V.act (sw n r) (f v) - f v) := by
  rw [opΨ_apply, wperm_of_eq hS hr h, cA, cB, dif_pos hr, dif_pos hr, if_pos h, if_pos h]
  ring

theorem opΨ_of_ne {v : S} (h : v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ ≠ v.1 ⟨r + 1, hr⟩) (f : S → K) :
    opΨ V P hS r f v =
      eval₂ (P (v.1 ⟨r, Nat.lt_of_succ_lt hr⟩) (v.1 ⟨r + 1, hr⟩)) (V.X r) (V.X (r + 1)) *
        V.act (sw n r) (f (wperm hS (sw n r) v)) := by
  rw [opΨ_apply, cA, cB, dif_pos hr, dif_pos hr, if_neg h, if_neg h, zero_mul, add_zero]

variable {Q : I → I → (ℕ × ℕ →₀ U)}

theorem opΨ_comp_opE (w : Fin n → I) :
    opΨ V P hS r * opE w = opE (swapAt r hr w) * opΨ V P hS r := by
  refine LinearMap.ext fun f => funext fun v => ?_
  have key : (wperm hS (sw n r) v).1 = w ↔ v.1 = swapAt r hr w := by
    rw [swapAt_eq]
    constructor
    · rintro rfl; funext i; simp [wperm, ← Perm.mul_apply, sw_mul_self]
    · intro h; funext i; simp [wperm, h, ← Perm.mul_apply, sw_mul_self]
  rw [Module.End.mul_apply, Module.End.mul_apply, opE_apply]
  by_cases h : v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩
  · rw [wperm_of_eq hS hr h] at key
    rw [opΨ_of_eq V P hS hr h, opΨ_of_eq V P hS hr h, opE_apply]
    simp only [key]; split_ifs <;> simp
  · rw [opΨ_of_ne V P hS hr h, opΨ_of_ne V P hS hr h, opE_apply]
    simp only [key]; split_ifs <;> simp

theorem opΨ_opY_far {s : ℕ} (h1 : s ≠ r) (h2 : s ≠ r + 1) :
    opΨ V P hS r * opY V s = opY V s * opΨ V P hS r := by
  refine LinearMap.ext fun f => funext fun v => ?_
  simp only [Module.End.mul_apply, opY_apply, opΨ_apply, map_mul, V.act_X_of_ne hr h1 h2]
  ring

theorem opΨ_opY_succ (f : S → K) (v : S) :
    opΨ V P hS r (opY V (r + 1) f) v - V.X r * opΨ V P hS r f v =
      if v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩ then f v else 0 := by
  have h0 := V.D_mul (Nat.lt_of_succ_lt hr) hr (Nat.succ_ne_self r).symm
  split_ifs with h
  · rw [opΨ_of_eq V P hS hr h, opΨ_of_eq V P hS hr h, opY_apply, map_mul, V.act_X_right hr]
    grind
  · rw [opΨ_of_ne V P hS hr h, opΨ_of_ne V P hS hr h, opY_apply, map_mul, V.act_X_right hr]
    ring

theorem opY_succ_opΨ (f : S → K) (v : S) :
    V.X (r + 1) * opΨ V P hS r f v - opΨ V P hS r (opY V r f) v =
      if v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩ then f v else 0 := by
  have h0 := V.D_mul (Nat.lt_of_succ_lt hr) hr (Nat.succ_ne_self r).symm
  split_ifs with h
  · rw [opΨ_of_eq V P hS hr h, opΨ_of_eq V P hS hr h, opY_apply, map_mul, V.act_X_left hr]
    grind
  · rw [opΨ_of_ne V P hS hr h, opΨ_of_ne V P hS hr h, opY_apply, map_mul, V.act_X_left hr]
    ring

omit [DecidableEq I] in
theorem wperm_left (v : S) :
    (wperm hS (sw n r) v).1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩ := by
  simp [wperm, sw_of_lt hr]

omit [DecidableEq I] in
theorem wperm_right (v : S) :
    (wperm hS (sw n r) v).1 ⟨r + 1, hr⟩ = v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ := by
  simp [wperm, sw_of_lt hr]

omit [DecidableEq I] in
theorem wperm_far {i : ℕ} (hi : i < n) (h1 : i ≠ r) (h2 : i ≠ r + 1) (v : S) :
    (wperm hS (sw n r) v).1 ⟨i, hi⟩ = v.1 ⟨i, hi⟩ := by
  simp only [wperm, Function.comp_apply, sw_of_lt hr]
  rw [swap_apply_of_ne_of_ne] <;> simpa [Fin.ext_iff]

theorem opΨ_sq (hQ0 : ∀ i, Q i i = 0)
    (hP : ∀ i j, i ≠ j → ∀ u v : K, eval₂ (P i j) u v * eval₂ (P j i) v u = eval₂ (Q i j) u v)
    (f : S → K) (v : S) :
    opΨ V P hS r (opΨ V P hS r f) v =
      eval₂ (Q (v.1 ⟨r, Nat.lt_of_succ_lt hr⟩) (v.1 ⟨r + 1, hr⟩)) (V.X r) (V.X (r + 1)) * f v := by
  have h0 := V.D_mul (Nat.lt_of_succ_lt hr) hr (Nat.succ_ne_self r).symm
  by_cases h : v.1 ⟨r, Nat.lt_of_succ_lt hr⟩ = v.1 ⟨r + 1, hr⟩
  · rw [opΨ_of_eq V P hS hr h, opΨ_of_eq V P hS hr h, ← h, hQ0, map_mul, map_sub,
      V.act_act, sw_mul_self, V.act_one]
    have e0 : sw n r ⟨r, Nat.lt_of_succ_lt hr⟩ = ⟨r + 1, hr⟩ := by
      rw [sw_of_lt hr, swap_apply_left]
    have e1 : sw n r ⟨r + 1, hr⟩ = ⟨r, Nat.lt_of_succ_lt hr⟩ := by
      rw [sw_of_lt hr, swap_apply_right]
    rw [(V.act_D _ (Nat.lt_of_succ_lt hr) hr (by omega) hr (Nat.lt_of_succ_lt hr) e0 e1).trans
      (V.D_swap (Nat.lt_of_succ_lt hr) hr (by omega))]
    simp only [eval₂, Finsupp.sum_zero_index, zero_mul]
    ring
  · have h' : (wperm hS (sw n r) v).1 ⟨r, Nat.lt_of_succ_lt hr⟩ ≠
        (wperm hS (sw n r) v).1 ⟨r + 1, hr⟩ := by
      rw [wperm_left hS hr, wperm_right hS hr]; exact Ne.symm h
    rw [opΨ_of_ne V P hS hr h, opΨ_of_ne V P hS hr h', wperm_left hS hr, wperm_right hS hr,
      wperm_wperm, sw_mul_self, wperm_one, map_mul, V.act_act, sw_mul_self, V.act_one,
      V.act_eval₂, V.act_X_left hr, V.act_X_right hr, ← mul_assoc, hP _ _ h]

end Operators

section Braid

variable {U : Type*} [CommRing U] {n : ℕ} {K : Type*} [CommRing K] [Algebra U K] (V : Vars U n K)
variable {I : Type*} [DecidableEq I] (P : I → I → (ℕ × ℕ →₀ U)) {Q : I → I → (ℕ × ℕ →₀ U)}
variable {S : Finset (Fin n → I)} (hS : PermClosed S) {r : ℕ}

omit [DecidableEq I] in
theorem opY_eq_lsmul (r : ℕ) : opY (S := S) V r = Algebra.lsmul U U (S → K) (V.X r) := rfl

omit [DecidableEq I] in
theorem eval₂_opY (f : ℕ × ℕ →₀ U) (a b : ℕ) (g : S → K) (v : S) :
    eval₂ f (opY V a) (opY V b) g v = eval₂ f (V.X a) (V.X b) * g v := by
  rw [opY_eq_lsmul, opY_eq_lsmul, ← map_eval₂]; rfl

omit [DecidableEq I] in
theorem divDiff_opY (f : ℕ × ℕ →₀ U) (a b c : ℕ) (g : S → K) (v : S) :
    divDiff f (opY V a) (opY V b) (opY V c) g v = divDiff f (V.X a) (V.X b) (V.X c) * g v := by
  rw [opY_eq_lsmul, opY_eq_lsmul, opY_eq_lsmul, ← map_divDiff]; rfl

theorem act_braid (hr : r + 1 + 1 < n) (z : K) :
    V.act (sw n (r + 1)) (V.act (sw n r) (V.act (sw n (r + 1)) z)) =
      V.act (sw n r) (V.act (sw n (r + 1)) (V.act (sw n r) z)) := by
  rw [V.act_act, V.act_act, V.act_act, V.act_act, sw_braid hr]

theorem opΨ_braid (hQ0 : ∀ i, Q i i = 0)
    (hP : ∀ i j, i ≠ j → ∀ u v : K, eval₂ (P i j) u v * eval₂ (P j i) v u = eval₂ (Q i j) u v)
    (hr : r + 1 + 1 < n) (f : S → K) (v : S) :
    opΨ V P hS (r + 1) (opΨ V P hS r (opΨ V P hS (r + 1) f)) v -
        opΨ V P hS r (opΨ V P hS (r + 1) (opΨ V P hS r f)) v =
      if v.1 ⟨r, by omega⟩ = v.1 ⟨r + 1 + 1, hr⟩ then
        divDiff (Q (v.1 ⟨r, by omega⟩) (v.1 ⟨r + 1, by omega⟩)) (V.X r) (V.X (r + 1))
          (V.X (r + 1 + 1)) * f v
      else 0 := by
  have hr1 : r + 1 < n := by omega
  have hr0 : r < n := by omega
  have h01 := V.D_mul hr0 hr1 (by omega)
  have h02 := V.D_mul hr0 hr (by omega)
  have h12 := V.D_mul hr1 hr (by omega)
  have a10 := V.act_X_left hr1
  have a11 := V.act_X_right hr1
  have a12 := V.act_X_of_ne (s := r + 1 + 1) hr1 (by omega) (by omega)
  have a20 := V.act_X_of_ne (s := r) hr (by omega) (by omega)
  have a21 := V.act_X_left hr
  have a22 := V.act_X_right hr
  have e0 : sw n r ⟨r, hr0⟩ = ⟨r + 1, hr1⟩ := by rw [sw_of_lt hr1, swap_apply_left]
  have e1 : sw n r ⟨r + 1, hr1⟩ = ⟨r, hr0⟩ := by rw [sw_of_lt hr1, swap_apply_right]
  have e2 : sw n r ⟨r + 1 + 1, hr⟩ = ⟨r + 1 + 1, hr⟩ := by
    rw [sw_of_lt hr1, swap_apply_of_ne_of_ne] <;> (simp [Fin.ext_iff]; try omega)
  have e0' : sw n (r + 1) ⟨r, hr0⟩ = ⟨r, hr0⟩ := by
    rw [sw_of_lt hr, swap_apply_of_ne_of_ne] <;> (simp [Fin.ext_iff]; try omega)
  have e1' : sw n (r + 1) ⟨r + 1, hr1⟩ = ⟨r + 1 + 1, hr⟩ := by rw [sw_of_lt hr, swap_apply_left]
  have e2' : sw n (r + 1) ⟨r + 1 + 1, hr⟩ = ⟨r + 1, hr1⟩ := by rw [sw_of_lt hr, swap_apply_right]
  have b01 : V.act (sw n r) (V.D r (r + 1)) = -V.D r (r + 1) :=
    (V.act_D _ hr0 hr1 (by omega) hr1 hr0 e0 e1).trans (V.D_swap hr0 hr1 (by omega))
  have b12 := V.act_D (sw n r) hr1 hr (by omega) hr0 hr e1 e2
  have b02 := V.act_D (sw n r) hr0 hr (by omega) hr1 hr e0 e2
  have b01' := V.act_D (sw n (r + 1)) hr0 hr1 (by omega) hr0 hr e0' e1'
  have b02' := V.act_D (sw n (r + 1)) hr0 hr (by omega) hr0 hr1 e0' e2'
  have b12' : V.act (sw n (r + 1)) (V.D (r + 1) (r + 1 + 1)) = -V.D (r + 1) (r + 1 + 1) :=
    (V.act_D _ hr1 hr (by omega) hr hr1 e1' e2').trans (V.D_swap hr1 hr (by omega))
  clear e0 e1 e2 e0' e1' e2'
  have l1 := fun u => wperm_left (hS := hS) hr1 u
  have r1 := fun u => wperm_right (hS := hS) hr1 u
  have f1 := fun u => wperm_far (hS := hS) hr1 hr (by omega) (by omega) u
  have l2 := fun u => wperm_left (hS := hS) hr u
  have r2 := fun u => wperm_right (hS := hS) hr u
  have f2 := fun u => wperm_far (hS := hS) hr hr0 (by omega) (by omega) u
  have sq1 : ∀ z, V.act (sw n r) (V.act (sw n r) z) = z := fun z => by
    rw [V.act_act, sw_mul_self, V.act_one]
  have sq2 : ∀ z, V.act (sw n (r + 1)) (V.act (sw n (r + 1)) z) = z := fun z => by
    rw [V.act_act, sw_mul_self, V.act_one]
  have wq1 : ∀ u, wperm hS (sw n r) (wperm hS (sw n r) u) = u := fun u => by
    rw [wperm_wperm, sw_mul_self, wperm_one]
  have wq2 : ∀ u, wperm hS (sw n (r + 1)) (wperm hS (sw n (r + 1)) u) = u := fun u => by
    rw [wperm_wperm, sw_mul_self, wperm_one]
  have wb : ∀ u, wperm hS (sw n (r + 1)) (wperm hS (sw n r) (wperm hS (sw n (r + 1)) u)) =
      wperm hS (sw n r) (wperm hS (sw n (r + 1)) (wperm hS (sw n r) u)) := fun u => by
    simp only [wperm_wperm, sw_braid hr]
  by_cases hab : v.1 ⟨r, hr0⟩ = v.1 ⟨r + 1, hr1⟩
  · by_cases hbc : v.1 ⟨r + 1, hr1⟩ = v.1 ⟨r + 1 + 1, hr⟩
    · -- all three letters equal
      rw [if_pos (hab.trans hbc), ← hab, hQ0]
      simp only [opΨ_of_eq V P hS hr1 hab, opΨ_of_eq V P hS hr hbc, map_mul, b01, b12, b02, b01', b02', b12', map_sub,
        act_braid V hr, sq1, sq2, divDiff, Finsupp.sum_zero_index, zero_mul]
      clear * - h01 h02 h12
      grind
    · -- `a a c`
      have hac : v.1 ⟨r, hr0⟩ ≠ v.1 ⟨r + 1 + 1, hr⟩ := fun h => hbc (hab.symm.trans h)
      rw [if_neg hac]
      have n1 : (wperm hS (sw n (r + 1)) v).1 ⟨r, hr0⟩ ≠
          (wperm hS (sw n (r + 1)) v).1 ⟨r + 1, hr1⟩ := by rw [f2, l2]; exact hac
      have e2 : (wperm hS (sw n r) (wperm hS (sw n (r + 1)) v)).1 ⟨r + 1, hr1⟩ =
          (wperm hS (sw n r) (wperm hS (sw n (r + 1)) v)).1 ⟨r + 1 + 1, hr⟩ := by
        rw [r1, f1, f2, r2, hab]
      simp only [opΨ_of_eq V P hS hr1 hab, opΨ_of_ne V P hS hr hbc, opΨ_of_ne V P hS hr1 n1,
        opΨ_of_eq V P hS hr e2, f2, l2, ← hab, map_mul, b12, b02', map_sub, V.act_eval₂, a10, a11,
        a12, a20, a21, act_braid V hr]
      clear * - h01 h02 h12
      grind
  · by_cases hbc : v.1 ⟨r + 1, hr1⟩ = v.1 ⟨r + 1 + 1, hr⟩
    · -- `a c c`
      have hac : v.1 ⟨r, hr0⟩ ≠ v.1 ⟨r + 1 + 1, hr⟩ := fun h => hab (h.trans hbc.symm)
      rw [if_neg hac]
      have n1 : (wperm hS (sw n r) v).1 ⟨r + 1, hr1⟩ ≠
          (wperm hS (sw n r) v).1 ⟨r + 1 + 1, hr⟩ := by rw [f1, r1]; exact hac
      have e2 : (wperm hS (sw n (r + 1)) (wperm hS (sw n r) v)).1 ⟨r, hr0⟩ =
          (wperm hS (sw n (r + 1)) (wperm hS (sw n r) v)).1 ⟨r + 1, hr1⟩ := by
        rw [l2, f2, f1, l1, hbc]
      simp only [opΨ_of_eq V P hS hr hbc, opΨ_of_ne V P hS hr1 hab, opΨ_of_ne V P hS hr n1,
        opΨ_of_eq V P hS hr1 e2, f1, r1, ← hbc, map_mul, b02, b01', map_sub, V.act_eval₂, a11,
        a12, a20, a21, a22, act_braid V hr]
      clear * - h01 h02 h12
      grind
    · by_cases hac : v.1 ⟨r, hr0⟩ = v.1 ⟨r + 1 + 1, hr⟩
      · -- `a b a`
        rw [if_pos hac]
        have e2 : (wperm hS (sw n (r + 1)) v).1 ⟨r, hr0⟩ =
            (wperm hS (sw n (r + 1)) v).1 ⟨r + 1, hr1⟩ := by rw [f2, l2]; exact hac
        have e1 : (wperm hS (sw n r) v).1 ⟨r + 1, hr1⟩ =
            (wperm hS (sw n r) v).1 ⟨r + 1 + 1, hr⟩ := by rw [f1, r1]; exact hac
        have n2 : (wperm hS (sw n (r + 1)) v).1 ⟨r + 1, hr1⟩ ≠
            (wperm hS (sw n (r + 1)) v).1 ⟨r + 1 + 1, hr⟩ := by rw [l2, r2]; exact Ne.symm hbc
        have n1 : (wperm hS (sw n r) v).1 ⟨r, hr0⟩ ≠
            (wperm hS (sw n r) v).1 ⟨r + 1, hr1⟩ := by rw [l1, r1]; exact Ne.symm hab
        have p1 := hP _ _ hab (V.X r) (V.X (r + 1))
        have p2 := hP _ _ hab (V.X (r + 1 + 1)) (V.X (r + 1))
        have d : divDiff (Q (v.1 ⟨r, hr0⟩) (v.1 ⟨r + 1, hr1⟩)) (V.X r) (V.X (r + 1))
            (V.X (r + 1 + 1)) = V.D r (r + 1 + 1) *
              (eval₂ (Q (v.1 ⟨r, hr0⟩) (v.1 ⟨r + 1, hr1⟩)) (V.X r) (V.X (r + 1)) -
                eval₂ (Q (v.1 ⟨r, hr0⟩) (v.1 ⟨r + 1, hr1⟩)) (V.X (r + 1 + 1)) (V.X (r + 1))) := by
          rw [← divDiff_mul_sub, mul_left_comm, h02, mul_one]
        rw [d, ← p1, ← p2]
        simp only [opΨ_of_ne V P hS hr1 hab, opΨ_of_ne V P hS hr hbc, opΨ_of_eq V P hS hr1 e2,
          opΨ_of_eq V P hS hr e1, opΨ_of_ne V P hS hr1 n1, opΨ_of_ne V P hS hr n2, wq1, wq2, l1, r1,
          l2, r2, ← hac, map_mul, b12, b01', map_sub, V.act_eval₂, a10, a11, a12, a20, a21, a22,
          act_braid V hr, sq1, sq2]
        clear * - h01 h02 h12
        grind
      · -- three different letters
        rw [if_neg hac]
        have n2 : (wperm hS (sw n (r + 1)) v).1 ⟨r, hr0⟩ ≠
            (wperm hS (sw n (r + 1)) v).1 ⟨r + 1, hr1⟩ := by rw [f2, l2]; exact hac
        have n1 : (wperm hS (sw n r) v).1 ⟨r + 1, hr1⟩ ≠
            (wperm hS (sw n r) v).1 ⟨r + 1 + 1, hr⟩ := by rw [f1, r1]; exact hac
        have n21 : (wperm hS (sw n r) (wperm hS (sw n (r + 1)) v)).1 ⟨r + 1, hr1⟩ ≠
            (wperm hS (sw n r) (wperm hS (sw n (r + 1)) v)).1 ⟨r + 1 + 1, hr⟩ := by
          rw [r1, f1, f2, r2]; exact hab
        have n12 : (wperm hS (sw n (r + 1)) (wperm hS (sw n r) v)).1 ⟨r, hr0⟩ ≠
            (wperm hS (sw n (r + 1)) (wperm hS (sw n r) v)).1 ⟨r + 1, hr1⟩ := by
          rw [l2, f2, f1, l1]; exact hbc
        simp only [opΨ_of_ne V P hS hr1 hab, opΨ_of_ne V P hS hr hbc, opΨ_of_ne V P hS hr1 n2,
          opΨ_of_ne V P hS hr n1, opΨ_of_ne V P hS hr n21, opΨ_of_ne V P hS hr1 n12, l1, r1, f1,
          l2, r2, f2, wb, map_mul, V.act_eval₂, a10, a11, a12, a20, a21, a22, act_braid V hr]
        ring

/-- A crossing leaves the coefficients of a distant crossing alone. -/
theorem cA_far {t : ℕ} (hr : r + 1 < n) (ht : t + 1 < n) (h : r + 1 < t ∨ t + 1 < r) (v : S) :
    V.act (sw n r) (cA V P t (wperm hS (sw n r) v)) = cA V P t v := by
  rw [cA, cA, dif_pos ht, dif_pos ht, wperm_far hS hr _ (by omega) (by omega),
    wperm_far hS hr _ (by omega) (by omega)]
  split_ifs
  · exact V.act_D_of_ne hr (by omega) ht (by omega) (by omega) (by omega) (by omega) (by omega)
  · rw [V.act_eval₂, V.act_X_of_ne hr (by omega) (by omega),
      V.act_X_of_ne hr (by omega) (by omega)]

theorem cB_far {t : ℕ} (hr : r + 1 < n) (ht : t + 1 < n) (h : r + 1 < t ∨ t + 1 < r) (v : S) :
    V.act (sw n r) (cB V t (wperm hS (sw n r) v)) = cB V t v := by
  rw [cB, cB, dif_pos ht, dif_pos ht, wperm_far hS hr _ (by omega) (by omega),
    wperm_far hS hr _ (by omega) (by omega)]
  split_ifs
  · rw [map_neg, V.act_D_of_ne hr (by omega) ht (by omega) (by omega) (by omega) (by omega)
      (by omega)]
  · exact map_zero _

theorem opΨ_far {t : ℕ} (h : r + 1 < t) (ht : t + 1 < n) :
    opΨ V P hS r * opΨ V P hS t = opΨ V P hS t * opΨ V P hS r := by
  have hr : r + 1 < n := by omega
  have hc : sw n r * sw n t = sw n t * sw n r := by
    rw [sw_of_lt hr, sw_of_lt ht]
    refine (Perm.Disjoint.commute ?_).eq
    rw [Perm.disjoint_iff_disjoint_support, Perm.support_swap, Perm.support_swap]
    · simp [Finset.disjoint_left, Fin.ext_iff]; omega
    · simp [Fin.ext_iff]
    · simp [Fin.ext_iff]
  refine LinearMap.ext fun f => funext fun v => ?_
  simp only [Module.End.mul_apply, opΨ_apply, map_add, map_mul,
    cA_far V P hS hr ht (Or.inl h), cA_far V P hS ht hr (Or.inr h),
    cB_far V hS hr ht (Or.inl h), cB_far V hS ht hr (Or.inr h), wperm_wperm, V.act_act, hc]
  ring

/-- **The polynomial representation**: the operators satisfy the defining relations. -/
theorem op_relations (hQ0 : ∀ i, Q i i = 0)
    (hP : ∀ i j, i ≠ j → ∀ u v : K, eval₂ (P i j) u v * eval₂ (P j i) v u = eval₂ (Q i j) u v) :
    Relations Q S (opE (U := U) (K := K) (S := S)) (opY V) (opΨ V P hS) where
  e_mul_self w := by
    refine LinearMap.ext fun f => funext fun v => ?_
    simp only [Module.End.mul_apply, opE_apply]; split_ifs <;> rfl
  e_mul_ne u w h := by
    refine LinearMap.ext fun f => funext fun v => ?_
    simp only [Module.End.mul_apply, opE_apply]
    split_ifs with h1 h2
    · exact absurd (h1.symm.trans h2) h
    · rfl
    · rfl
  e_eq_zero w h := by
    refine LinearMap.ext fun f => funext fun v => ?_
    rw [opE_apply, if_neg fun (e : v.1 = w) => h (e ▸ v.2)]; rfl
  sum_e := by
    refine LinearMap.ext fun f => funext fun v => ?_
    rw [LinearMap.sum_apply, Finset.sum_apply]
    simp only [opE_apply]
    rw [Finset.sum_ite_eq S v.1, if_pos v.2]; rfl
  y_comm r s _ _ := by
    refine LinearMap.ext fun f => funext fun v => ?_
    simp only [Module.End.mul_apply, opY_apply]; ring
  y_e r w _ := by
    refine LinearMap.ext fun f => funext fun v => ?_
    simp only [Module.End.mul_apply, opY_apply, opE_apply]; split_ifs <;> simp
  ψ_e r hr w := opΨ_comp_opE V P hS hr w
  ψ_y_far r s hr _ h1 h2 := opΨ_opY_far V P hS hr h1 h2
  ψ_ψ_far r s h hs := opΨ_far V P hS h hs
  ψ_y_succ r hr w := by
    refine LinearMap.ext fun f => funext fun v => ?_
    rw [Module.End.mul_apply, LinearMap.sub_apply, Pi.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, opY_apply, opΨ_opY_succ V P hS hr, opE_apply]
    by_cases h : v.1 = w
    · rw [if_pos h, h]; split_ifs
      · rw [opE_apply, if_pos h]
      · rfl
    · rw [if_neg h, ite_self]; split_ifs
      · rw [opE_apply, if_neg h]
      · rfl
  y_succ_ψ r hr w := by
    refine LinearMap.ext fun f => funext fun v => ?_
    rw [Module.End.mul_apply, LinearMap.sub_apply, Pi.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, opY_apply, opY_succ_opΨ V P hS hr, opE_apply]
    by_cases h : v.1 = w
    · rw [if_pos h, h]; split_ifs
      · rw [opE_apply, if_pos h]
      · rfl
    · rw [if_neg h, ite_self]; split_ifs
      · rw [opE_apply, if_neg h]
      · rfl
  ψ_sq r hr w := by
    refine LinearMap.ext fun f => funext fun v => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, opΨ_sq V P hS hr hQ0 hP, Module.End.mul_apply,
      eval₂_opY, opE_apply]
    by_cases h : v.1 = w
    · rw [h]
    · rw [if_neg h, mul_zero, mul_zero]
  ψ_braid r hr w := by
    refine LinearMap.ext fun f => funext fun v => ?_
    have h1 := opΨ_braid V P hS hQ0 hP hr (opE (U := U) w f) v
    rw [Module.End.mul_apply, LinearMap.sub_apply, Pi.sub_apply]
    refine h1.trans ?_
    by_cases h : v.1 = w
    · rw [h]; split_ifs
      · rw [Module.End.mul_apply, divDiff_opY]
      · rfl
    · rw [opE_apply, if_neg h, mul_zero, ite_self]; split_ifs
      · rw [Module.End.mul_apply, divDiff_opY, opE_apply, if_neg h, mul_zero]
      · rfl

end Braid

end MathlibExt.KLR
