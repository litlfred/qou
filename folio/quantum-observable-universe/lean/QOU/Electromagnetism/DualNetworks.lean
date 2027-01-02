import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Group.Embedding
import QOU.Electromagnetism.StarPlaquetteField
import QOU.Electromagnetism.GenericChargeVertex
import Mathlib.Data.Nat.Choose.Sum

/-!
# Light as a network: the algebra

Companion of `docs/audits/2027-01-02-dual-networks-lean.md`.

1. `line_time`: a time operator that is a scalar `t n` on every tensor power `Lⁿ` of a line and is
   balanced, `t (a + b) = t a · t b · λ^{ab}` with `λ` the full turn of two lines, has
   `t n = gⁿ u^{n²}` whenever `u² = λ` and `g u = t 1`. If moreover `t (-1) = t 1` (the time of the
   dual is the dual of the time), then `g² = 1` (`dual_time_sign`).
2. `one_loop`: two parallel edges, `(r₁ + r₂)(r₁ (n − m)² + r₂ m²) = ((r₁ + r₂) m − r₁ n)² + r₁ r₂ n²`.
3. `thomson`: on a finite network, a flux whose voltage drops `r_e i_e` come from a potential has
   energy `E(i + z) = E(i) + E(z)` for every flux `z` without divergence; over an ordered ring with
   positive resistances it is the unique flux of least energy (`thomson_unique`).
4. `Resistance` section: exact cleared potentials on the tetrahedron, two joined tetrahedra
   (bipyramid) and the triangular prism, and planar duality `R_e + R*_e = 1` for the dual pairs.
6. `div_static_smul`: the static field equation of the star plaquette action is linear.
5. `gauss_shift`: `Σ_m u^{-m² + 2mn} = u^{n²} Σ_k u^{-k²}` for a finite set of charges shifted by `n`.
-/

namespace QOU.Electromagnetism.DualNetworks

open Finset

section LineTime

variable {M : Type*} [CommGroup M]

theorem time_zero (t : ℤ → M) (lam : M) (h : ∀ a b, t (a + b) = t a * t b * lam ^ (a * b)) :
    t 0 = 1 := by
  have := h 0 0
  simp only [add_zero, mul_zero, zpow_zero, mul_one] at this
  exact (mul_eq_left.mp this.symm)

/-- A balanced function with `d 1 = 1` and no full turn is `1` everywhere. -/
theorem hom_one (d : ℤ → M) (h : ∀ a b, d (a + b) = d a * d b) (h1 : d 1 = 1) (n : ℤ) :
    d n = 1 := by
  induction n using Int.induction_on with
  | zero => have := h 0 0; simp only [add_zero] at this; exact (mul_eq_left.mp this.symm)
  | succ n ih => rw [h, ih, h1, mul_one]
  | pred n ih =>
    have := h (-(n : ℤ) - 1) 1
    rw [show -(n : ℤ) - 1 + 1 = -n by ring, ih, h1, mul_one] at this
    exact this.symm

/-- `gⁿ u^{n²}` is balanced with full turn `u²`. -/
theorem gauss_balanced (u g : M) (a b : ℤ) :
    g ^ (a + b) * u ^ ((a + b) ^ 2) = g ^ a * u ^ (a ^ 2) * (g ^ b * u ^ (b ^ 2)) * (u ^ 2) ^ (a * b) := by
  rw [← zpow_natCast, ← zpow_mul, show (a + b) ^ 2 = a ^ 2 + b ^ 2 + (2 : ℕ) * (a * b) by push_cast; ring,
    zpow_add, zpow_add, zpow_add]
  ac_rfl

theorem ratio_aux (x y l X Y : M) : x * y * l * (X * Y * l)⁻¹ = x * X⁻¹ * (y * Y⁻¹) := by
  rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right, mul_inv_rev]; ac_rfl

/-- **Time on the powers of a line.** -/
theorem line_time (t : ℤ → M) (lam u g : M) (h : ∀ a b, t (a + b) = t a * t b * lam ^ (a * b))
    (hu : u ^ 2 = lam) (hg : g * u = t 1) (n : ℤ) : t n = g ^ n * u ^ (n ^ 2) := by
  set f : ℤ → M := fun n => g ^ n * u ^ (n ^ 2)
  have hd := hom_one (fun n => t n * (f n)⁻¹)
    (fun a b => by
      simp only [f]; rw [h, gauss_balanced u g a b, hu, ratio_aux])
    (by
      show t 1 * (g ^ (1 : ℤ) * u ^ ((1 : ℤ) ^ 2))⁻¹ = 1
      rw [← hg]; simp)
  exact mul_inv_eq_one.mp (hd n)

/-- **The dual line.** If the time of `L*` equals that of `L`, the sign `g` squares to one. -/
theorem dual_time_sign (t : ℤ → M) (lam u g : M)
    (h : ∀ a b, t (a + b) = t a * t b * lam ^ (a * b)) (hu : u ^ 2 = lam) (hg : g * u = t 1)
    (hdual : t (-1) = t 1) : g ^ 2 = 1 := by
  rw [line_time t lam u g h hu hg, line_time t lam u g h hu hg 1] at hdual
  have h1 : g⁻¹ * u = g * u := by simpa [zpow_neg_one] using hdual
  have h2 : g⁻¹ = g := mul_right_cancel h1
  rw [sq]; nth_rewrite 2 [← h2]; exact mul_inv_cancel g


/-- **No root needed.** If the time of `L*` equals that of `L`, balance alone gives
`t(1)² = λ` and `t(n) = t(1)^{n²}`: an edge of charge `n` costs exactly `n²` times the time of `L`. -/
theorem line_time_square (t : ℤ → M) (lam : M) (h : ∀ a b, t (a + b) = t a * t b * lam ^ (a * b))
    (hdual : t (-1) = t 1) : t 1 ^ 2 = lam ∧ ∀ n, t n = t 1 ^ (n ^ 2) := by
  have h1 := h 1 (-1)
  rw [show (1 : ℤ) + -1 = 0 by norm_num, time_zero t lam h, hdual, show (1 : ℤ) * -1 = -1 by norm_num,
    zpow_neg_one] at h1
  have hsq : t 1 ^ 2 = lam := by
    rw [sq]; exact (mul_inv_eq_one.mp h1.symm)
  refine ⟨hsq, fun n => ?_⟩
  have := line_time t lam (t 1) 1 h hsq (one_mul _) n
  simpa using this

end LineTime

section OneLoop

variable {R : Type*} [CommRing R]

/-- **One loop: completion of the square.** -/
theorem one_loop (r₁ r₂ n m : R) :
    (r₁ + r₂) * (r₁ * (n - m) ^ 2 + r₂ * m ^ 2) = ((r₁ + r₂) * m - r₁ * n) ^ 2 + r₁ * r₂ * n ^ 2 := by
  ring

/-- At the minimum the voltages of the two branches agree: the parallel law. -/
theorem one_loop_parallel (r₁ r₂ n m : R) (hm : (r₁ + r₂) * m = r₁ * n) :
    r₂ * m = r₁ * (n - m) := by linear_combination hm

end OneLoop

section Thomson

variable {R : Type*} [CommRing R] {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]

/-- The divergence of a flux `z` at a vertex: what enters minus what leaves. -/
def div (head tail : E → V) (z : E → R) (v : V) : R :=
  (∑ e, if head e = v then z e else 0) - ∑ e, if tail e = v then z e else 0

/-- The energy `Σ r_e z_e²`. -/
def energy (r z : E → R) : R := ∑ e, r e * z e ^ 2

/-- A gradient pairs with a flux through its divergence. -/
theorem gradient_pairing (head tail : E → V) (p : V → R) (z : E → R) :
    ∑ e, (p (head e) - p (tail e)) * z e = ∑ v, p v * div head tail z v := by
  simp only [div, mul_sub, Finset.mul_sum, sub_mul, Finset.sum_sub_distrib]
  congr 1
  · rw [Finset.sum_comm]; congr 1; ext e
    simp only [mul_ite, mul_zero]; rw [Finset.sum_ite_eq]; simp
  · rw [Finset.sum_comm]; congr 1; ext e
    simp only [mul_ite, mul_zero]; rw [Finset.sum_ite_eq]; simp

/-- **Thomson's principle, cleared.** -/
theorem thomson (head tail : E → V) (r i z : E → R) (p : V → R)
    (hi : ∀ e, r e * i e = p (head e) - p (tail e)) (hz : ∀ v, div head tail z v = 0) :
    energy r (fun e => i e + z e) = energy r i + energy r z := by
  have cross : ∑ e, r e * i e * z e = 0 := by
    rw [show (∑ e, r e * i e * z e) = ∑ e, (p (head e) - p (tail e)) * z e from
      Finset.sum_congr rfl (fun e _ => by rw [hi])]
    rw [gradient_pairing]; simp [hz]
  simp only [energy]
  rw [← sub_eq_zero]
  have : ∑ e, r e * (i e + z e) ^ 2 - (∑ e, r e * i e ^ 2 + ∑ e, r e * z e ^ 2)
      = 2 * ∑ e, r e * i e * z e := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl (fun e _ => by ring)
  rw [this, cross, mul_zero]

omit [Fintype V] in
/-- Two fluxes with the same divergence differ by a flux without divergence. -/
theorem div_sub (head tail : E → V) (i j : E → R) (v : V) :
    div head tail (fun e => j e - i e) v = div head tail j v - div head tail i v := by
  simp only [div]
  have h1 : ∀ e, (if head e = v then j e - i e else 0)
      = (if head e = v then j e else 0) - (if head e = v then i e else 0) := by
    intro e; split_ifs <;> ring
  have h2 : ∀ e, (if tail e = v then j e - i e else 0)
      = (if tail e = v then j e else 0) - (if tail e = v then i e else 0) := by
    intro e; split_ifs <;> ring
  simp only [h1, h2, Finset.sum_sub_distrib]; ring

/-- **Uniqueness.** Over an ordered ring with positive resistances, a flux with the same divergence
and no more energy than the potential flux is the potential flux. -/
theorem thomson_unique {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (head tail : E → V) (r i j : E → S) (p : V → S) (hr : ∀ e, 0 < r e)
    (hi : ∀ e, r e * i e = p (head e) - p (tail e))
    (hdiv : ∀ v, div head tail j v = div head tail i v) (hle : energy r j ≤ energy r i) :
    j = i := by
  set z : E → S := fun e => j e - i e
  have hz : ∀ v, div head tail z v = 0 := fun v => by rw [div_sub, hdiv, sub_self]
  have hj : j = fun e => i e + z e := by funext e; simp [z]
  have ht := thomson head tail r i z p hi hz
  rw [← hj] at ht
  have hz0 : energy r z ≤ 0 := by linarith
  have hnn : ∀ e ∈ (univ : Finset E), 0 ≤ r e * z e ^ 2 := fun e _ => by
    have := hr e; positivity
  have hsum : energy r z = 0 := le_antisymm hz0 (Finset.sum_nonneg hnn)
  have each := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 hsum
  funext e
  have h0 := each e (mem_univ e)
  have : z e ^ 2 = 0 := by
    rcases mul_eq_zero.1 h0 with h | h
    · exact absurd h (hr e).ne'
    · exact h
  have : z e = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  simpa [z, sub_eq_zero] using this

end Thomson

section Resistance

/-- The graph Laplacian `(L ψ)_v = Σ_{edges at v} (ψ v − ψ w)` of an edge list, over `ℤ`. -/
def lap {n : ℕ} (E : List (Fin n × Fin n)) (ψ : Fin n → ℤ) (v : Fin n) : ℤ :=
  (E.map fun e => (if e.1 = v then ψ v - ψ e.2 else 0) + (if e.2 = v then ψ v - ψ e.1 else 0)).sum

/-- A unit current in at `a` and out at `b`, times `k`. -/
def src {n : ℕ} (k : ℤ) (a b v : Fin n) : ℤ := k * ((if v = a then 1 else 0) - (if v = b then 1 else 0))

def K4 : List (Fin 4 × Fin 4) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
/-- Two tetrahedra joined along the triangle `0 1 2`; tips `3`, `4`. -/
def bipyramid : List (Fin 5 × Fin 5) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4)]
/-- The triangular prism, the planar dual of the bipyramid. -/
def prism : List (Fin 6 × Fin 6) := [(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]

/-- Tetrahedron, any edge: `R = 2/4 = 1/2`. -/
theorem K4_edge : (∀ v, lap K4 ![2, 0, 1, 1] v = src 4 0 1 v) ∧ (2 - 0 : ℤ) * 2 = 1 * 4 := by
  refine ⟨?_, by norm_num⟩; decide

/-- Bipyramid, rim edge `01`: `R = 2/5`. -/
theorem bipyramid_rim : (∀ v, lap bipyramid ![2, 0, 1, 1, 1] v = src 5 0 1 v) := by decide

/-- Bipyramid, spoke `03`: `R = 7/15`. -/
theorem bipyramid_spoke : (∀ v, lap bipyramid ![7, 4, 4, 0, 5] v = src 15 0 3 v) := by decide

/-- Prism, triangle edge `01`: `R = 8/15`. -/
theorem prism_triangle : (∀ v, lap prism ![8, 0, 4, 5, 3, 4] v = src 15 0 1 v) := by decide

/-- Prism, rung `03`: `R = 3/5`. -/
theorem prism_rung : (∀ v, lap prism ![3, 2, 2, 0, 1, 1] v = src 5 0 3 v) := by decide

/-- **Planar duality for the dual pairs**, cleared: rim with rung, `2/5 + 3/5 = 1`, and spoke with
triangle edge, `7/15 + 8/15 = 1`; the tetrahedron is self-dual, `1/2 + 1/2 = 1`. -/
theorem dual_pairs :
    (2 - 0 : ℤ) * 5 + (3 - 0) * 5 = 5 * 5 ∧ (7 - 0 : ℤ) * 15 + (8 - 0) * 15 = 15 * 15 ∧
      (2 - 0 : ℤ) * 4 + (2 - 0) * 4 = 4 * 4 := by norm_num

end Resistance

section GaussShift

variable {R : Type*} [CommRing R]

/-- **The shift of charges.** -/
theorem gauss_shift (u : Rˣ) (n : ℤ) (S : Finset ℤ) :
    ∑ m ∈ S.map (addRightEmbedding n), ((u ^ (-m ^ 2 + 2 * m * n) : Rˣ) : R)
      = ((u ^ (n ^ 2) : Rˣ) : R) * ∑ k ∈ S, ((u ^ (-k ^ 2) : Rˣ) : R) := by
  rw [Finset.sum_map, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun k _ => ?_)
  simp only [addRightEmbedding_apply]
  rw [← Units.val_mul, ← zpow_add]
  congr 2; ring

end GaussShift

section FieldLinear

open QOU.Electromagnetism.StarPlaquetteField in
/-- **The field equation is linear:** `div (static (c · φ)) = c · div (static φ)`. Used for the far
field of links with resistance `r` (`StarPlaquetteResistance`). -/
theorem div_static_smul {R Λ : Type*} [CommRing R] [AddCommGroup Λ] (p : Fin 5 → Λ)
    (c : R) (φ : Λ → R) (a : Fin 5) (x : Λ) :
    StarPlaquetteField.div p (static (fun y => c * φ y)) a x
      = c * StarPlaquetteField.div p (static φ) a x := by
  simp only [StarPlaquetteField.div, F, static, Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  split_ifs <;> ring

end FieldLinear

section EvenStates

variable {ι R : Type*} [DecidableEq ι] [CommRing R] (c : ι → R)

/-- The alternating sums of the charge over the subsets of `s`. -/
theorem alt_sum_charge (s : Finset ι) (hs : 2 ≤ s.card) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card * ∑ a ∈ t, c a = 0 := by
  induction s using Finset.induction_on with
  | empty => simp at hs
  | insert i s hi ih =>
    rw [sum_powerset_insert hi]
    have hne : s.Nonempty := by
      rw [← Finset.card_pos]; rw [card_insert_of_notMem hi] at hs; omega
    have h0 : ∑ t ∈ s.powerset, (-1 : R) ^ t.card = 0 := by
      have := congrArg (Int.cast : ℤ → R) (Finset.sum_powerset_neg_one_pow_card_of_nonempty (x := s) hne)
      push_cast at this; exact this
    have e : ∀ t ∈ s.powerset, (-1 : R) ^ (insert i t).card * ∑ a ∈ insert i t, c a
        = -((-1 : R) ^ t.card * c i) - (-1 : R) ^ t.card * ∑ a ∈ t, c a := fun t ht => by
      have hit : i ∉ t := fun h => hi (mem_powerset.1 ht h)
      rw [card_insert_of_notMem hit, sum_insert hit, pow_succ]; ring
    rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.sum_mul, h0,
      zero_mul, neg_zero, zero_sub]
    by_cases h2 : 2 ≤ s.card
    · rw [ih h2, neg_zero, add_zero]
    · have h1 : s.card = 1 := by rw [card_insert_of_notMem hi] at hs; have := hne.card_pos; omega
      obtain ⟨j, rfl⟩ := Finset.card_eq_one.1 h1
      rw [show ({j} : Finset ι) = insert j ∅ from rfl, sum_powerset_insert (Finset.notMem_empty j)]
      simp

/-- The alternating sum of the squared charge vanishes for three letters or more. -/
theorem alt_sum_sq_charge (s : Finset ι) (hs : 3 ≤ s.card) :
    ∑ t ∈ s.powerset, (-1 : R) ^ t.card * (∑ a ∈ t, c a) ^ 2 = 0 := by
  induction s using Finset.induction_on with
  | empty => simp at hs
  | insert i s hi ih =>
    rw [sum_powerset_insert hi]
    have hs2 : 2 ≤ s.card := by rw [card_insert_of_notMem hi] at hs; omega
    have hne : s.Nonempty := by rw [← Finset.card_pos]; omega
    have h0 : ∑ t ∈ s.powerset, (-1 : R) ^ t.card = 0 := by
      have := congrArg (Int.cast : ℤ → R) (Finset.sum_powerset_neg_one_pow_card_of_nonempty (x := s) hne)
      push_cast at this; exact this
    have e : ∀ t ∈ s.powerset, (-1 : R) ^ (insert i t).card * (∑ a ∈ insert i t, c a) ^ 2
        = -((-1 : R) ^ t.card * c i ^ 2) - 2 * c i * ((-1 : R) ^ t.card * ∑ a ∈ t, c a)
          - (-1 : R) ^ t.card * (∑ a ∈ t, c a) ^ 2 := fun t ht => by
      have hit : i ∉ t := fun h => hi (mem_powerset.1 ht h)
      rw [card_insert_of_notMem hit, sum_insert hit, pow_succ]; ring
    rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib,
      ← Finset.sum_mul, h0, ← Finset.mul_sum, alt_sum_charge c s hs2]
    by_cases h3 : 3 ≤ s.card
    · rw [ih h3]; ring
    · have h2 : s.card = 2 := by omega
      obtain ⟨j, k, hjk, rfl⟩ := Finset.card_eq_two.1 h2
      rw [show ({j, k} : Finset ι) = insert j (insert k ∅) from rfl,
        sum_powerset_insert (by simpa using hjk), sum_powerset_insert (Finset.notMem_empty k)]
      simp

/-- **The even states carry half**, for three letters or more:
`8 Σ_{even} Q² = 2ⁿ (Σ c² + (Σ c)²)`. -/
theorem sum_sq_even (s : Finset ι) (hs : 3 ≤ s.card) :
    8 * ∑ t ∈ s.powerset with Even t.card, (∑ a ∈ t, c a) ^ 2
      = 2 ^ s.card * (∑ a ∈ s, c a ^ 2 + (∑ a ∈ s, c a) ^ 2) := by
  have key : 2 * ∑ t ∈ s.powerset with Even t.card, (∑ a ∈ t, c a) ^ 2
      = ∑ t ∈ s.powerset, (∑ a ∈ t, c a) ^ 2
        + ∑ t ∈ s.powerset, (-1 : R) ^ t.card * (∑ a ∈ t, c a) ^ 2 := by
    rw [Finset.sum_filter, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun t _ => ?_
    rcases Nat.even_or_odd t.card with h | h
    · simp only [h, ↓reduceIte, h.neg_one_pow]; ring
    · have h' : ¬ Even t.card := Nat.not_even_iff_odd.2 h
      simp only [h', ↓reduceIte, h.neg_one_pow]; ring
  rw [alt_sum_sq_charge c s hs, add_zero] at key
  rw [← GenericChargeVertex.sum_sq_exterior c s]; linear_combination 4 * key

/-- **The instance `V + W*`**, charges `3·(1, 0, −1/3, −1/3, −1/3)`: total `0`, squares `12`, and
the even states `48 = 9 · 16/3`. -/
theorem vw_instance :
    (∑ a : Fin 5, ![3, 0, -1, -1, -1] a : ℤ) = 0 ∧ (∑ a : Fin 5, (![3, 0, -1, -1, -1] a : ℤ) ^ 2) = 12 ∧
      ∑ t ∈ (Finset.univ : Finset (Fin 5)).powerset with Even t.card,
        (∑ a ∈ t, (![3, 0, -1, -1, -1] a : ℤ)) ^ 2 = 48 := by
  refine ⟨by decide, by decide, by decide⟩

end EvenStates

section BoundTime

variable {M : Type*} [CommGroup M]

/-- **The time of a product of exterior powers of two bound strands.** The strands cross themselves
with the factors `s q` and `−s q⁻¹`, their curls are `s q^d` and `s q^e`, and a full turn of the two
is `s²`. Balance gives, on `Λᵃ W ⊗ Λᵇ V` (degree `e` for `W`, `d` for `V`), the scalar
`τ = (s qᵉ)ᵃ (s q^d)ᵇ (s q⁻¹)^{a(a−1)+b(b−1)} s^{2ab}`. If `s^{d+e} q = 1`, its `(d+e)`-th power is
`q^{(d+e)(e a + d b − a(a−1) − b(b−1)) − (a+b)²}`. The formula for `τ` is the premise; this is the
algebra. -/
theorem bound_time (s q : M) (d e a b : ℕ) (hs : s ^ (d + e) * q = 1) :
    ((s * q ^ e) ^ a * (s * q ^ d) ^ b * (s * q⁻¹) ^ (a * (a - 1) + b * (b - 1)) * s ^ (2 * a * b))
        ^ (d + e)
      = q ^ (((d + e : ℕ) : ℤ) * ((e * a + d * b : ℕ) - (a * (a - 1) + b * (b - 1) : ℕ)) - ((a + b : ℕ) : ℤ) ^ 2) := by
  have hsq : s ^ (d + e) = q⁻¹ := eq_inv_of_mul_eq_one_left hs
  have e1 : ((s * q ^ e) ^ a * (s * q ^ d) ^ b * (s * q⁻¹) ^ (a * (a - 1) + b * (b - 1)) * s ^ (2 * a * b))
      = s ^ ((a + b) ^ 2) * q ^ (((e * a + d * b : ℕ) : ℤ) - ((a * (a - 1) + b * (b - 1) : ℕ) : ℤ)) := by
    have hab : a + b + (a * (a - 1) + b * (b - 1)) + 2 * a * b = (a + b) ^ 2 := by
      rcases a with _ | a <;> rcases b with _ | b <;> simp <;> ring
    rw [← hab, mul_pow, mul_pow, mul_pow, inv_pow, pow_add, pow_add, pow_add]
    rw [zpow_sub, zpow_natCast, zpow_natCast, ← pow_mul, ← pow_mul]
    simp only [mul_comm e a, mul_comm d b, pow_add]
    ac_rfl
  have key : ∀ (z : ℤ) (N : ℕ), (s ^ N * q ^ z) ^ (d + e) = q ^ (((d + e : ℕ) : ℤ) * z - N) := by
    intro z N
    rw [mul_pow, ← pow_mul, mul_comm N, pow_mul, hsq, inv_pow, ← zpow_natCast (q ^ z) (d + e),
      ← zpow_mul, ← zpow_natCast q N, ← zpow_neg, ← zpow_add]
    congr 1; ring
  rw [e1, key]; congr 1

/-- **Instance `d = 2`, `e = 3`:** the six multiplets of one generation have
`T⁵ = q⁰, q¹⁶, q²¹, q⁹, q⁶, q¹⁴` on `(a, b) = (0,0), (2,0), (1,1), (3,1), (0,2), (2,2)`. -/
theorem generation_exponents :
    [(0, 0), (2, 0), (1, 1), (3, 1), (0, 2), (2, 2)].map
        (fun p : ℕ × ℕ => (5 : ℤ) * ((3 * p.1 + 2 * p.2 : ℕ) - (p.1 * (p.1 - 1) + p.2 * (p.2 - 1) : ℕ))
          - ((p.1 + p.2 : ℕ) : ℤ) ^ 2)
      = [0, 16, 21, 9, 6, 14] := by decide

/-- The single strands: `T_W^{d+e} = q^{e(d+e)−1}`, `T_V^{d+e} = q^{d(d+e)−1}`; at `2, 3`: `q¹⁴`, `q⁹`. -/
theorem strand_time (s q : M) (d e : ℕ) (hs : s ^ (d + e) * q = 1) :
    (s * q ^ e) ^ (d + e) = q ^ ((e * (d + e) : ℕ) - 1 : ℤ) ∧
      (s * q ^ d) ^ (d + e) = q ^ ((d * (d + e) : ℕ) - 1 : ℤ) := by
  have hsq : s ^ (d + e) = q⁻¹ := eq_inv_of_mul_eq_one_left hs
  constructor <;>
  · rw [mul_pow, hsq, ← pow_mul, zpow_sub, zpow_natCast, zpow_one, mul_comm _ (d + e)]
    simp only [mul_comm (d + e)]; rw [mul_comm]

end BoundTime

section PairBeside

variable {R : Type*} [CommRing R]

/-- **A pair beside an edge.** An edge of charge `n` with a pair of charge `Q` running beside it in
either direction: `U^{−(n−Q)²} + U^{−(n+Q)²} = U^{−n²} U^{−Q²} (U^{2Qn} + U^{−2Qn})`. So the sum with
weight `w` for the pair is `U^{−n²}(1 + w'(U^{2Qn} + U^{−2Qn}))` with `w' = w U^{−Q²}`. -/
theorem pair_beside (U : Rˣ) (n Q : ℤ) :
    ((U ^ (-(n - Q) ^ 2) : Rˣ) : R) + ((U ^ (-(n + Q) ^ 2) : Rˣ) : R)
      = ((U ^ (-n ^ 2) : Rˣ) : R) * ((U ^ (-Q ^ 2) : Rˣ) : R)
        * (((U ^ (2 * Q * n) : Rˣ) : R) + ((U ^ (-(2 * Q * n)) : Rˣ) : R)) := by
  have h1 : U ^ (-(n - Q) ^ 2) = U ^ (-n ^ 2) * U ^ (-Q ^ 2) * U ^ (2 * Q * n) := by
    rw [← zpow_add, ← zpow_add]; congr 1; ring
  have h2 : U ^ (-(n + Q) ^ 2) = U ^ (-n ^ 2) * U ^ (-Q ^ 2) * U ^ (-(2 * Q * n)) := by
    rw [← zpow_add, ← zpow_add]; congr 1; ring
  rw [h1, h2, mul_add]; simp only [Units.val_mul]

end PairBeside

section TwoThreeMove

/-- **(i) Faces, 2 → 3.** The inner face before the move has flux `φ`; after it the three new faces
have fluxes `xᵢ + z`, with `z` the phase of the new edge, summed. The outer faces cancel. If for all
`φ` and all `x₀, x₁, x₂` the weight `W φ` equals `C` times the sum, then `W` is constant. The
independence of `φ` and the `xᵢ` is a property of the figure: the inner face shares no relation with
the three new faces. -/
theorem face_two_three {Φ R : Type*} [AddCommGroup Φ] [Fintype Φ] [CommRing R]
    (W W₀ W₁ W₂ : Φ → R) (C : R)
    (h : ∀ φ x₀ x₁ x₂, W φ = C * ∑ z, W₀ (x₀ + z) * W₁ (x₁ + z) * W₂ (x₂ + z)) (φ φ' : Φ) :
    W φ = W φ' := by
  rw [h φ 0 0 0, h φ' 0 0 0]

/-- **(ii) Faces, 2 → 4** (four dimensions). All four faces carry the same weight `W ≥ 0` over a
finite group of phases. If the sum over `z` of `∏ᵢ W(xᵢ + z)` does not depend on the `xᵢ`, then `W` is
constant. Proof: at `(0, 0, a, a)` and `(0, 0, 0, 0)` the sums agree, so
`Σ_z (W(z)² − W(z+a)²)² = 0`. A finite group of phases is enough; no charge parts are used. -/
theorem face_two_four {Φ S : Type*} [AddCommGroup Φ] [Fintype Φ] [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (W : Φ → S) (hW : ∀ x, 0 ≤ W x) (K : S)
    (h : ∀ x₀ x₁ x₂ x₃, ∑ z, W (x₀ + z) * W (x₁ + z) * W (x₂ + z) * W (x₃ + z) = K) (a b : Φ) :
    W a = W b := by
  have sq : ∀ c, ∀ z, W z ^ 2 = W (c + z) ^ 2 := by
    intro c
    have h0 := h 0 0 0 0
    have hc := h 0 0 c c
    simp only [zero_add] at h0 hc
    have hsum : ∑ z, (W z ^ 2 - W (c + z) ^ 2) ^ 2 = 0 := by
      have e : ∀ z, (W z ^ 2 - W (c + z) ^ 2) ^ 2
          = W z * W z * W z * W z - 2 * (W z * W z * W (c + z) * W (c + z))
            + W (c + z) * W (c + z) * W (c + z) * W (c + z) := fun z => by ring
      simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
      have shift : ∑ z, W (c + z) * W (c + z) * W (c + z) * W (c + z) = ∑ z, W z * W z * W z * W z :=
        Fintype.sum_equiv (Equiv.addLeft c) _ _ (fun z => rfl)
      rw [shift, h0, hc]; ring
    intro z
    have := (Finset.sum_eq_zero_iff_of_nonneg (fun z _ => sq_nonneg _)).1 hsum z (Finset.mem_univ z)
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
    linarith
  have e := sq (b - a) a
  rw [show b - a + a = b by abel] at e
  exact (pow_left_inj₀ (hW a) (hW b) two_ne_zero).1 e

/-- **(iii) Edges.** Over any commutative group of phases, with values in a commutative group: if
`f(a − b) G(a) H(b) = K(a) K'(b)` for all `a, b`, then `f(x + y) f(0) = f(x) f(y)`, so `f` is a
constant times a character: one fixed charge. `G, H, K, K'` collect the nine old edges and the corner
factors. -/
theorem edge_two_three {A M : Type*} [AddCommGroup A] [CommGroup M] (f G H K K' : A → M)
    (h : ∀ a b, f (a - b) * G a * H b = K a * K' b) (x y : A) :
    f (x + y) * f 0 = f x * f y := by
  have hf : ∀ a b, f (a - b) = K a * K' b * (G a)⁻¹ * (H b)⁻¹ := fun a b => by
    rw [← h a b, mul_right_comm (f (a - b) * G a) (H b), mul_inv_cancel_right, mul_inv_cancel_right]
  have e1 := hf x (-y); have e2 := hf 0 0; have e3 := hf x 0; have e4 := hf 0 (-y)
  rw [sub_neg_eq_add] at e1
  rw [sub_self] at e2
  rw [sub_zero] at e3
  rw [zero_sub, neg_neg] at e4
  rw [e1, e2, e3, e4]; ac_rfl

end TwoThreeMove

end QOU.Electromagnetism.DualNetworks
