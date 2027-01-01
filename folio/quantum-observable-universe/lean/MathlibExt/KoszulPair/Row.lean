import MathlibExt.KoszulPair.Pair
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# The row of classes of the Koszul pair

The Koszul pair of a strand of degree `k` has the symmetric powers `S^p Y` next to the exterior powers `Λ^j Y`. This
file is about the alternating sum of the exterior powers, once each has been given a class in a commutative ring `R`.

* `euler_weight`: if every letter has the weight `s`, the row is `(1 - s)^k`.
* `euler_loop_two`, `euler_odd`: read by loop values the row of degree two is `-q (1 - q⁻¹)²`, and every row of odd
  degree with equal values on dual states is zero.
* `circle`, `circle_eq_sum`, `circle_natural`: the row read by loop values is the torsion `∏ (1 - t κ i)` of a circle
  whose holonomy is `t` times the weights `κ` of the quantum trace.
* `time_weight_iff`: the time operator gives every letter one weight only if `u² = 1`.
* `average_row`: a projection that commutes with the crossings, such as the average over frames, keeps the identity
  `d ∂ + ∂ d = ⟨n⟩` on its part.
* `koszul_torsion_exponent`: how often the number `⟨n⟩` occurs in the torsion of the Koszul complex in degree `n`.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Finset

variable {R : Type*} [CommRing R]

/-- The alternating sum of a Koszul row of degree `k` whose `j`-th exterior power has the class `c j`. -/
def euler (k : ℕ) (c : ℕ → R) : R := ∑ j ∈ range (k + 1), (-1) ^ j * c j

/-- If every letter has the weight `s`, the row is `(1 - s) ^ k`. -/
theorem euler_weight (k : ℕ) (s : R) : euler k (fun j => (k.choose j : R) * s ^ j) = (1 - s) ^ k := by
  rw [euler, show (1 : R) - s = -s + 1 by ring, add_pow]
  refine sum_congr rfl fun j _ => ?_
  rw [neg_pow]; ring

/-- **Self-pairing.** The dual row times the top letter is the row, up to `(-1) ^ k`. -/
theorem dual_row (k : ℕ) (s : Rˣ) :
    (1 - ((s⁻¹ : Rˣ) : R)) ^ k * (s : R) ^ k = (-1) ^ k * (1 - (s : R)) ^ k := by
  rw [← mul_pow, ← mul_pow]; congr 1
  rw [sub_mul, Units.inv_mul]; ring

/-- **Loop values, degree two.** With the loop values `1, q + q⁻¹, 1` the row is `-q (1 - q⁻¹)²`. -/
theorem euler_loop_two (q : Rˣ) :
    euler 2 (fun j => if j = 1 then (q : R) + (q⁻¹ : Rˣ) else 1) = -(q : R) * (1 - ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp [euler, sum_range_succ]
  linear_combination (((q⁻¹ : Rˣ) : R) - 2) * h

/-- **Loop values, odd degree.** A strand of odd degree has `Λ^j` dual to `Λ^(k-j)`. If dual states have equal loop
values, the row is zero. -/
theorem euler_odd {k : ℕ} (hk : Odd k) (c : ℕ → R) (hc : ∀ j ≤ k, c (k - j) = c j) : euler k c = 0 := by
  refine sum_involution (fun j _ => k - j) (fun j hj => ?_) (fun j hj _ h => ?_) (fun j hj => ?_) fun j hj => ?_
  · have hj' : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    rw [hc j hj']
    have hs : ((-1 : R)) ^ (k - j) = -(-1) ^ j := by
      have h2 : ((-1 : R)) ^ j * (-1) ^ j = 1 := by rw [← mul_pow]; simp
      have h1 : ((-1 : R)) ^ j * (-1) ^ (k - j) = -1 := by rw [← pow_add, Nat.add_sub_cancel' hj', hk.neg_one_pow]
      linear_combination (-1 : R) ^ j * h1 - (-1 : R) ^ (k - j) * h2
    rw [hs]; ring
  · have hj' : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    obtain ⟨m, hm⟩ := hk; omega
  · exact mem_range.mpr (by omega)
  · have hj' : j ≤ k := Nat.lt_succ_iff.mp (mem_range.mp hj)
    omega

/-- **Time does not give each letter a weight.** `T` is `θ^n u^(n(n-1))` on `S^n Y` (the twist on symmetric powers).
It is `c^n` for every `n` only if `u² = 1`, that is, only if two letters of `S²Y` meet trivially. -/
theorem time_weight_iff (θ : Rˣ) (u : Rˣ) :
    (∃ c : Rˣ, ∀ n : ℕ, θ ^ n * u ^ (n * (n - 1)) = c ^ n) ↔ u ^ 2 = 1 := by
  constructor
  · rintro ⟨c, h⟩
    have h1 := h 1
    have h2 := h 2
    simp at h1
    subst h1
    simpa using h2
  · intro h
    refine ⟨θ, fun n => ?_⟩
    obtain ⟨m, hm⟩ := Nat.even_mul_pred_self n
    rw [show n * (n - 1) = 2 * m by omega, pow_mul, h, one_pow, mul_one]

/-- The row of `V` with the time operator inserted, for `v² = q`, `T_V = v³`: at `v = 1` it has a factor `v - 1`, and
the cofactor there is `6`. So its zero is simple and it cannot give the square. -/
theorem euler_time_two (v : Rˣ) :
    euler 2 (fun j => if j = 1 then (v : R) ^ 3 * ((v : R) ^ 2 + ((v⁻¹ : Rˣ) : R) ^ 2) else 1)
      = -((v : R) - 1) * ((v : R) ^ 4 + (v : R) ^ 3 + (v : R) ^ 2 + (v : R) + 2) := by
  have h : (v : R) * ((v⁻¹ : Rˣ) : R) = 1 := v.mul_inv
  simp [euler, sum_range_succ]
  linear_combination (-(v : R) * ((v : R) * ((v⁻¹ : Rˣ) : R) + 1)) * h

/-! ### The torsion of a circle, with a charge

`κ i` are the weights of the quantum trace on the letters of `Y`, and `t` is a point of `G_m(R)` acting on the charge.
The Koszul row read by loop values is the torsion `det (1 - t K)` of a circle with holonomy `t K`. -/

/-- The torsion of the circle. -/
def circle {k : ℕ} (κ : Fin k → R) (t : R) : R := ∏ i, (1 - t * κ i)

/-- It is the alternating sum of the exterior powers, whose loop values are the sums over subsets of letters. -/
theorem circle_eq_sum {k : ℕ} (κ : Fin k → R) (t : R) :
    circle κ t = ∑ s : Finset (Fin k), (-t) ^ s.card * ∏ i ∈ s, κ i := by
  have := Finset.prod_one_add (f := fun i => -t * κ i) (s := (univ : Finset (Fin k)))
  simp only [powerset_univ] at this
  rw [circle, ← prod_congr rfl fun i _ => show 1 + -t * κ i = 1 - t * κ i by ring, this]
  exact sum_congr rfl fun s _ => by rw [prod_mul_distrib, prod_const]

/-- It is natural in the ring, the charge included. -/
theorem circle_natural {S : Type*} [CommRing S] (f : R →+* S) {k : ℕ} (κ : Fin k → R) (t : R) :
    f (circle κ t) = circle (fun i => f (κ i)) (f t) := by simp [circle, map_prod]

/-- For `V`: `1 - [2] t + t²`. At `t = 1` it is `-q (1 - q⁻¹)²`. -/
theorem circle_V (q : Rˣ) (t : R) :
    circle ![(q : R), ((q⁻¹ : Rˣ) : R)] t = 1 - ((q : R) + ((q⁻¹ : Rˣ) : R)) * t + t ^ 2 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp [circle, Fin.prod_univ_succ]
  linear_combination t ^ 2 * h

/-- For `W` the neutral letter splits off a factor `1 - t`, and the cofactor at `t = 1` is `-(q - q⁻¹)²`. -/
theorem circle_W (q : Rˣ) (t : R) :
    circle ![(q : R) ^ 2, 1, ((q⁻¹ : Rˣ) : R) ^ 2] t
      = (1 - t) * (1 - ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) * t + t ^ 2) ∧
    1 - ((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) * 1 + 1 ^ 2 = -((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · simp [circle, Fin.prod_univ_succ]
    linear_combination (1 - t) * t ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * h
  · linear_combination (-2 : R) * h

section Average

variable {M : Type*} [AddCommGroup M] [Module R M] {a b : R} {T : ℕ → Module.End R M} {n : ℕ}

/-- **Averaging over frames keeps the row.** Let `E` commute with the crossings. Then it acts on every `K p j`, and
`(E d) ∂ + ∂ (E d) = ⟨n⟩ E`. So where `⟨n⟩` is a unit, the part that `E` projects to is exact as well. -/
theorem average_row (h : Crossings a b T n) (E : Module.End R M) (hE : ∀ i, i + 1 < n → Commute E (T i)) {p j : ℕ}
    (hn : p + 1 + j < n) :
    (mapK E hE (p + 1) (j + 1) (by omega) ∘ₗ d h p (j + 1) (by omega)) ∘ₗ del h p (j + 1) (by omega) +
        del h (p + 1) j hn ∘ₗ (mapK E hE (p + 1 + 1) j (by omega) ∘ₗ d h (p + 1) j hn) =
      bracket a b (p + 1 + (j + 1)) • mapK E hE (p + 1) (j + 1) (by omega) := by
  rw [← LinearMap.comp_assoc (d h (p + 1) j hn), ← mapK_del h E hE hn, LinearMap.comp_assoc, LinearMap.comp_assoc,
    ← LinearMap.comp_add, d_del_add_del_d h hn, LinearMap.comp_smul, LinearMap.comp_id]

end Average

open PowerSeries in
/-- **The torsion of the Koszul complex itself.** `H` is the series of the ranks of `S^n Y`, so `(1 - X)^(m+1) H = 1`.
The number of factors `⟨n⟩` in the torsion, `∑ (-1)^j j rank(S^(n-j) ⊗ Λ^j)`, is the coefficient of
`X (d/dX (1 - X)^(m+1)) H`. It is `-(m+1)` in every degree `n ≥ 1`. -/
theorem koszul_torsion_exponent (m : ℕ) (H : PowerSeries R) (hH : (1 - X) ^ (m + 1) * H = 1) (n : ℕ) :
    coeff (n + 1) (X * (-((m + 1 : ℕ) : PowerSeries R) * (1 - X) ^ m) * H) = -((m + 1 : ℕ) : R) := by
  have h1 : (mk fun _ => (1 : R)) * (1 - X) = 1 := by
    exact PowerSeries.mk_one_mul_one_sub_eq_one R
  have h2 : (1 - X) ^ m * H = mk fun _ => (1 : R) := by
    calc (1 - X) ^ m * H = ((mk fun _ => (1 : R)) * (1 - X)) * ((1 - X) ^ m * H) := by rw [h1, one_mul]
      _ = (mk fun _ => (1 : R)) * ((1 - X) ^ (m + 1) * H) := by ring
      _ = _ := by rw [hH, mul_one]
  rw [show X * (-((m + 1 : ℕ) : PowerSeries R) * (1 - X) ^ m) * H
      = X * (C (-((m + 1 : ℕ) : R)) * ((1 - X) ^ m * H)) by simp; ring, h2, coeff_succ_X_mul, coeff_C_mul]
  simp

end MathlibExt.KoszulPair
