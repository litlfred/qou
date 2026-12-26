import HeckeTemperleyLieb.FunctionOperators
import HeckeTemperleyLieb.JonesThreeBraid

/-!
# Knots that are not closed 3-braids

`√t = s` with `s⁴ = −1`, that is `t = s²` with `t² = −1`: for complex numbers, `t = ±i`. If a knot is the closure of a 3-braid,
its Jones polynomial has `V² = 1` there (`jones_sq_eq_one`), and its Conway polynomial has `(∇² − 1)(∇² − 9) = 0`
(`conway_three_braid_knot`). So an integer value of `∇` is `±1` or `±3`, and a knot with `|∇| > 3` at `t = i` is not the closure
of a 3-braid: Jones 1985, Corollary 23 (`ne_three_braid_of_norm`).

The Jones polynomial of a closed 3-braid is a combination of a character and the trace of the reduced Burau matrix
(`jones_eq_burau_trace`). At `s⁴ = −1` the character drops out. The Burau matrices of `σ₀` and `σ₁`, with eigenvalues `1` and
`x`, `x² = −1`, then generate a finite group of `96` elements. Together with the permutation of the braid they stay in a list
of `96` pairs (`states`), and for the pairs whose permutation has no fixed point the square of the trace is the
determinant. Both facts are checked on the list.

Cited result: s0273-0979-1985-15304-2#corollary:23 (closed-braid form)
-/

namespace QOU.LinkCarrier

open Equiv QOU.SchurWeyl.MarkovTraceAtOne

variable {R : Type*} [CommRing R]

/-! ## The reduced Burau matrices -/

/-- The reduced Burau matrix of `σ₀`, with eigenvalues `1` and `x`. -/
def burau₀ (x : Rˣ) : (Op R (Fin 2))ˣ where
  val := op2 (x : R) 1 0 1
  inv := op2 (↑x⁻¹ : R) (-↑x⁻¹) 0 1
  val_inv := by rw [op2_mul, ← op2_one]; refine op2_congr ?_ ?_ ?_ ?_ <;> simp
  inv_val := by rw [op2_mul, ← op2_one]; refine op2_congr ?_ ?_ ?_ ?_ <;> simp

/-- The reduced Burau matrix of `σ₁`. -/
def burau₁ (x : Rˣ) : (Op R (Fin 2))ˣ where
  val := op2 1 0 (-(x : R)) x
  inv := op2 1 0 1 (↑x⁻¹ : R)
  val_inv := by rw [op2_mul, ← op2_one]; refine op2_congr ?_ ?_ ?_ ?_ <;> simp
  inv_val := by rw [op2_mul, ← op2_one]; refine op2_congr ?_ ?_ ?_ ?_ <;> simp

theorem burau_braid (x : Rˣ) : burau₀ x * burau₁ x * burau₀ x = burau₁ x * burau₀ x * burau₁ x := by
  ext1
  simp only [Units.val_mul, burau₀, burau₁]
  simp only [op2_mul]
  refine op2_congr ?_ ?_ ?_ ?_ <;> ring

/-- The reduced Burau representation on three strands. -/
def burau (x : Rˣ) : Braid 2 →* (Op R (Fin 2))ˣ :=
  lift ![burau₀ x, burau₁ x]
    (fun i j h => by
      obtain ⟨rfl, rfl⟩ : i = 0 ∧ j = 1 := by constructor <;> ext <;> simp <;> omega
      exact burau_braid x)
    (fun i j h => by omega)

theorem burau_σ0 (x : Rˣ) : burau x (σ 0) = burau₀ x := lift_σ _ _ _ _
theorem burau_σ1 (x : Rˣ) : burau x (σ 1) = burau₁ x := lift_σ _ _ _ _

theorem det_burau (x : Rˣ) (b : Braid 2) :
    (burau x b : Op R (Fin 2)).det = ↑(x ^ Multiplicative.toAdd (writhe 2 b)) := by
  have h : (Units.map (LinearMap.det : Op R (Fin 2) →* R)).comp (burau x) = (zpowersHom Rˣ x).comp (writhe 2) :=
    hom_ext fun i => by
      ext1
      simp only [MonoidHom.comp_apply, writhe_σ, zpowersHom_apply, toAdd_ofAdd, zpow_one, Units.coe_map]
      change (burau x (σ i) : Op R (Fin 2)).det = x
      fin_cases i
      · change (burau x (σ 0) : Op R (Fin 2)).det = x
        rw [burau_σ0]; simp [burau₀, det_op2]
      · change (burau x (σ 1) : Op R (Fin 2)).det = x
        rw [burau_σ1]; simp [burau₁, det_op2]
  exact congrArg Units.val (DFunLike.congr_fun h b)

variable {s : Rˣ}

theorem burau_skein (s : Rˣ) (i : Fin 2) :
    (s : R) • (burau (-s⁻¹ ^ 2) (σ i) : Op R (Fin 2)) - (↑s⁻¹ : R) • ↑(burau (-s⁻¹ ^ 2) (σ i))⁻¹
      = ((s : R) - ↑s⁻¹) • (1 : Op R (Fin 2)) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have e : (↑(-s⁻¹ ^ 2 : Rˣ) : R) = -(↑s⁻¹ : R) ^ 2 := by simp only [Units.val_neg, Units.val_pow_eq_pow_val]
  have e' : (↑(-s⁻¹ ^ 2 : Rˣ)⁻¹ : R) = -(s : R) ^ 2 := by
    rw [inv_neg, inv_pow, inv_inv]; simp only [Units.val_neg, Units.val_pow_eq_pow_val]
  fin_cases i
  · change (s : R) • (burau (-s⁻¹ ^ 2) (σ 0) : Op R (Fin 2)) - (↑s⁻¹ : R) • ↑(burau (-s⁻¹ ^ 2) (σ 0))⁻¹ = _
    rw [burau_σ0]
    change (s : R) • op2 (↑(-s⁻¹ ^ 2 : Rˣ) : R) 1 0 1
      - (↑s⁻¹ : R) • op2 (↑(-s⁻¹ ^ 2 : Rˣ)⁻¹ : R) (-↑(-s⁻¹ ^ 2 : Rˣ)⁻¹) 0 1 = _
    rw [e, e']
    rw [op2_smul, op2_smul, op2_sub, ← op2_one, op2_smul]
    refine op2_congr ?_ ?_ ?_ ?_
    · linear_combination ((s : R) - ↑s⁻¹) * hi
    · linear_combination -(s : R) * hi
    · ring
    · ring
  · change (s : R) • (burau (-s⁻¹ ^ 2) (σ 1) : Op R (Fin 2)) - (↑s⁻¹ : R) • ↑(burau (-s⁻¹ ^ 2) (σ 1))⁻¹ = _
    rw [burau_σ1]
    change (s : R) • op2 1 0 (-(↑(-s⁻¹ ^ 2 : Rˣ) : R)) (↑(-s⁻¹ ^ 2 : Rˣ))
      - (↑s⁻¹ : R) • op2 1 0 1 (↑(-s⁻¹ ^ 2 : Rˣ)⁻¹ : R) = _
    rw [e, e']
    rw [op2_smul, op2_smul, op2_sub, ← op2_one, op2_smul]
    refine op2_congr ?_ ?_ ?_ ?_
    · ring
    · ring
    · linear_combination (↑s⁻¹ : R) * hi
    · linear_combination ((s : R) - ↑s⁻¹) * hi

theorem burau_trace_skein (s : Rˣ) (β γ : Braid 2) (i : Fin 2) :
    (s : R) * LinearMap.trace R _ (burau (-s⁻¹ ^ 2) (β * σ i * γ) : Op R (Fin 2))
      - (↑s⁻¹ : R) * LinearMap.trace R _ (burau (-s⁻¹ ^ 2) (β * (σ i)⁻¹ * γ) : Op R (Fin 2))
      = ((s : R) - ↑s⁻¹) * LinearMap.trace R _ (burau (-s⁻¹ ^ 2) (β * γ) : Op R (Fin 2)) := by
  have h := congrArg (fun M : Op R (Fin 2) =>
    LinearMap.trace R _ ((burau (-s⁻¹ ^ 2) β : Op R (Fin 2)) * M * (burau (-s⁻¹ ^ 2) γ : Op R (Fin 2)))) (burau_skein s i)
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul, smul_eq_mul] at h
  simpa only [_root_.map_mul, _root_.map_inv, Units.val_mul, sub_mul] using h

theorem Increasing.trace_burau (x : Rˣ) {k : ℕ} {w : Braid 2} (h : Increasing 2 k w) :
    LinearMap.trace R _ (burau x w : Op R (Fin 2)) = if k = 0 then 2 else if k = 1 then 1 + (x : R) else x := by
  have t0 : (burau x (σ 0) : Op R (Fin 2)) = op2 (x : R) 1 0 1 := by rw [burau_σ0]; rfl
  have t1 : (burau x (σ 1) : Op R (Fin 2)) = op2 1 0 (-(x : R)) x := by rw [burau_σ1]; rfl
  have c1 : Fin.last 1 = (1 : Fin 2) := rfl
  rcases h.succ_cases with ⟨v, hv, rfl⟩ | ⟨_, v, rfl, hv, rfl⟩ <;>
    rcases hv.succ_cases with ⟨u, hu, rfl⟩ | ⟨_, u, rfl, hu, rfl⟩ <;> obtain ⟨rfl, rfl⟩ := hu.eq_one <;>
    simp [σlast, c1, t0, t1, trace_op2, op2_mul, ← op2_one, add_comm, one_add_one_eq_two, -Fin.reduceLast]

/-- **The Jones polynomial of a closed 3-braid by the Burau trace**, at every unit `√t = s`: with exponent sum `e`,
`t^{−e} V = (t + t⁻¹) (−s)^{−e} + s^e tr ψ(b)`, where `ψ` is the reduced Burau representation at `x = −t⁻¹`. -/
theorem jones_eq_burau_trace {V : BraidClosure → R} (hV : IsJones s V) (b : Braid 2) :
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 b)) : R) * V (close ⟨2, b⟩)
      = ((s : R) ^ 2 + (↑s⁻¹ : R) ^ 2) * ↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 2 b))
        + ↑(s ^ Multiplicative.toAdd (writhe 2 b)) * LinearMap.trace R _ (burau (-s⁻¹ ^ 2) b : Op R (Fin 2)) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have e : (↑(-s⁻¹ ^ 2 : Rˣ) : R) = -(↑s⁻¹ : R) ^ 2 := by simp only [Units.val_neg, Units.val_pow_eq_pow_val]
  rw [← sub_eq_zero]
  refine BraidSkein.eq_zero_of_increasing (s := s) (g := fun b =>
    (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 b)) : R) * V (close ⟨2, b⟩)
      - (((s : R) ^ 2 + (↑s⁻¹ : R) ^ 2) * ↑((-s⁻¹) ^ Multiplicative.toAdd (writhe 2 b))
        + ↑(s ^ Multiplicative.toAdd (writhe 2 b)) * LinearMap.trace R _ (burau (-s⁻¹ ^ 2) b : Op R (Fin 2)))) ?_ ?_ ?_ b
  · intro β γ i
    have h1 := hV.skein 2 β γ i
    have h2 := burau_trace_skein s β γ i
    have i1 : ((s⁻¹ ^ 2)⁻¹ : Rˣ) = s ^ 2 := by group
    simp only [writhe_cross, writhe_cross_inv, zpow_add_one, zpow_sub_one, Units.val_mul, i1, inv_neg, inv_inv, Units.val_neg]
    set F := (↑((s⁻¹ ^ 2) ^ Multiplicative.toAdd (writhe 2 (β * γ))) : R)
    set G := (↑(s ^ Multiplicative.toAdd (writhe 2 (β * γ))) : R)
    linear_combination F * h1 - G * h2
  · intro i _ y
    have : LinearMap.trace R _ (burau (-s⁻¹ ^ 2) (σ i * y) : Op R (Fin 2))
        = LinearMap.trace R _ (burau (-s⁻¹ ^ 2) (y * σ i) : Op R (Fin 2)) := by
      rw [_root_.map_mul, _root_.map_mul, Units.val_mul, Units.val_mul, LinearMap.trace_mul_comm]
    simp only [writhe_mul_comm _ y, close_mul_comm _ y, this]
  · intro k w hw
    beta_reduce
    rw [hw.jones hV, hw.trace_burau, hw.writhe_eq]
    have := hw.le
    interval_cases k <;> simp only [zpow_natCast, Units.val_pow_eq_pow_val, Units.val_neg]
    · norm_num; linear_combination 2 * hi
    · norm_num; linear_combination (s : R) * hi
    · norm_num; ring

/-! ## The finite list -/

/-- A pair of a matrix `(a + a' x, b + b' x; c + c' x, d + d' x)` with integers `a, …, d'`, and a permutation of three points
given by its values. -/
structure State where
  (a a' b b' c c' d d' : ℤ)
  (p q r : ℕ)
  deriving DecidableEq

/-- The pairs that occur. -/
def states : List State :=
  [⟨-1, -1, 0, 1, -1, 0, 0, 0, 2, 1, 0⟩, ⟨-1, -1, 0, 1, -1, 0, 0, 1, 1, 2, 0⟩,
    ⟨-1, -1, 0, 1, -1, 0, 1, 0, 1, 2, 0⟩, ⟨-1, -1, 0, 1, -1, 0, 1, 1, 2, 1, 0⟩,
    ⟨-1, 0, 0, 0, -1, 0, 0, 1, 0, 2, 1⟩, ⟨-1, 0, 0, 0, -1, 1, 1, 0, 0, 1, 2⟩,
    ⟨-1, 0, 0, 0, 0, 0, -1, 0, 0, 1, 2⟩, ⟨-1, 0, 0, 0, 0, 1, 0, -1, 0, 2, 1⟩,
    ⟨-1, 0, 0, 1, -1, 0, 1, 1, 2, 0, 1⟩, ⟨-1, 0, 0, 1, -1, 1, 1, 0, 1, 0, 2⟩, ⟨-1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 2⟩,
    ⟨-1, 0, 0, 1, 0, 1, 0, 0, 2, 0, 1⟩, ⟨-1, 0, 1, 0, -1, 0, 0, 0, 2, 0, 1⟩, ⟨-1, 0, 1, 0, -1, 1, 1, 0, 1, 0, 2⟩,
    ⟨-1, 0, 1, 0, 0, 0, 0, -1, 1, 0, 2⟩, ⟨-1, 0, 1, 0, 0, 1, 1, -1, 2, 0, 1⟩,
    ⟨-1, 0, 1, 1, -1, 0, 1, 0, 0, 2, 1⟩, ⟨-1, 0, 1, 1, -1, 1, 1, 0, 0, 1, 2⟩, ⟨-1, 0, 1, 1, 0, 0, 1, 0, 0, 1, 2⟩,
    ⟨-1, 0, 1, 1, 0, 1, 1, 0, 0, 2, 1⟩, ⟨-1, 1, 1, 0, 0, 1, 0, -1, 1, 2, 0⟩, ⟨-1, 1, 1, 0, 0, 1, 0, 0, 2, 1, 0⟩,
    ⟨-1, 1, 1, 0, 0, 1, 1, -1, 2, 1, 0⟩, ⟨-1, 1, 1, 0, 0, 1, 1, 0, 1, 2, 0⟩,
    ⟨0, -1, -1, 0, -1, -1, 0, 1, 1, 0, 2⟩, ⟨0, -1, -1, 0, -1, 0, 0, 0, 2, 0, 1⟩,
    ⟨0, -1, -1, 0, 0, -1, -1, 1, 2, 0, 1⟩, ⟨0, -1, -1, 0, 0, 0, -1, 0, 1, 0, 2⟩,
    ⟨0, -1, -1, 1, -1, -1, 0, 1, 0, 1, 2⟩, ⟨0, -1, -1, 1, -1, 0, 0, 1, 0, 2, 1⟩,
    ⟨0, -1, -1, 1, 0, -1, 0, 1, 0, 2, 1⟩, ⟨0, -1, -1, 1, 0, 0, 0, 1, 0, 1, 2⟩,
    ⟨0, -1, 0, 0, -1, -1, 0, 1, 0, 1, 2⟩, ⟨0, -1, 0, 0, -1, 0, 1, 0, 0, 2, 1⟩,
    ⟨0, -1, 0, 0, 0, -1, -1, 0, 0, 2, 1⟩, ⟨0, -1, 0, 0, 0, 0, 0, -1, 0, 1, 2⟩,
    ⟨0, -1, 0, 1, -1, -1, 0, 1, 1, 0, 2⟩, ⟨0, -1, 0, 1, -1, 0, 1, 1, 2, 0, 1⟩,
    ⟨0, -1, 0, 1, 0, -1, 0, 0, 2, 0, 1⟩, ⟨0, -1, 0, 1, 0, 0, 1, 0, 1, 0, 2⟩, ⟨0, 0, -1, 0, -1, 0, 0, 1, 1, 2, 0⟩,
    ⟨0, 0, -1, 0, 0, -1, -1, 1, 2, 1, 0⟩, ⟨0, 0, -1, 0, 0, 1, 0, 0, 2, 1, 0⟩,
    ⟨0, 0, -1, 0, 1, 0, -1, 0, 1, 2, 0⟩, ⟨0, 0, 0, -1, -1, 0, 0, 0, 2, 1, 0⟩,
    ⟨0, 0, 0, -1, 0, -1, -1, 0, 1, 2, 0⟩, ⟨0, 0, 0, -1, 0, 1, 0, -1, 1, 2, 0⟩,
    ⟨0, 0, 0, -1, 1, 0, -1, -1, 2, 1, 0⟩, ⟨0, 0, 0, 1, -1, 0, 1, 1, 2, 1, 0⟩, ⟨0, 0, 0, 1, 0, -1, 0, 1, 1, 2, 0⟩,
    ⟨0, 0, 0, 1, 0, 1, 1, 0, 1, 2, 0⟩, ⟨0, 0, 0, 1, 1, 0, 0, 0, 2, 1, 0⟩, ⟨0, 0, 1, 0, -1, 0, 1, 0, 1, 2, 0⟩,
    ⟨0, 0, 1, 0, 0, -1, 0, 0, 2, 1, 0⟩, ⟨0, 0, 1, 0, 0, 1, 1, -1, 2, 1, 0⟩, ⟨0, 0, 1, 0, 1, 0, 0, -1, 1, 2, 0⟩,
    ⟨0, 1, 0, -1, 0, 0, -1, 0, 1, 0, 2⟩, ⟨0, 1, 0, -1, 0, 1, 0, 0, 2, 0, 1⟩,
    ⟨0, 1, 0, -1, 1, 0, -1, -1, 2, 0, 1⟩, ⟨0, 1, 0, -1, 1, 1, 0, -1, 1, 0, 2⟩, ⟨0, 1, 0, 0, 0, 0, 0, 1, 0, 1, 2⟩,
    ⟨0, 1, 0, 0, 0, 1, 1, 0, 0, 2, 1⟩, ⟨0, 1, 0, 0, 1, 0, -1, 0, 0, 2, 1⟩, ⟨0, 1, 0, 0, 1, 1, 0, -1, 0, 1, 2⟩,
    ⟨0, 1, 1, -1, 0, 0, 0, -1, 0, 1, 2⟩, ⟨0, 1, 1, -1, 0, 1, 0, -1, 0, 2, 1⟩,
    ⟨0, 1, 1, -1, 1, 0, 0, -1, 0, 2, 1⟩, ⟨0, 1, 1, -1, 1, 1, 0, -1, 0, 1, 2⟩, ⟨0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 2⟩,
    ⟨0, 1, 1, 0, 0, 1, 1, -1, 2, 0, 1⟩, ⟨0, 1, 1, 0, 1, 0, 0, 0, 2, 0, 1⟩, ⟨0, 1, 1, 0, 1, 1, 0, -1, 1, 0, 2⟩,
    ⟨1, -1, -1, 0, 0, -1, -1, 0, 1, 2, 0⟩, ⟨1, -1, -1, 0, 0, -1, -1, 1, 2, 1, 0⟩,
    ⟨1, -1, -1, 0, 0, -1, 0, 0, 2, 1, 0⟩, ⟨1, -1, -1, 0, 0, -1, 0, 1, 1, 2, 0⟩,
    ⟨1, 0, -1, -1, 0, -1, -1, 0, 0, 2, 1⟩, ⟨1, 0, -1, -1, 0, 0, -1, 0, 0, 1, 2⟩,
    ⟨1, 0, -1, -1, 1, -1, -1, 0, 0, 1, 2⟩, ⟨1, 0, -1, -1, 1, 0, -1, 0, 0, 2, 1⟩,
    ⟨1, 0, -1, 0, 0, -1, -1, 1, 2, 0, 1⟩, ⟨1, 0, -1, 0, 0, 0, 0, 1, 1, 0, 2⟩,
    ⟨1, 0, -1, 0, 1, -1, -1, 0, 1, 0, 2⟩, ⟨1, 0, -1, 0, 1, 0, 0, 0, 2, 0, 1⟩,
    ⟨1, 0, 0, -1, 0, -1, 0, 0, 2, 0, 1⟩, ⟨1, 0, 0, -1, 0, 0, 0, -1, 1, 0, 2⟩,
    ⟨1, 0, 0, -1, 1, -1, -1, 0, 1, 0, 2⟩, ⟨1, 0, 0, -1, 1, 0, -1, -1, 2, 0, 1⟩,
    ⟨1, 0, 0, 0, 0, -1, 0, 1, 0, 2, 1⟩, ⟨1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 2⟩, ⟨1, 0, 0, 0, 1, -1, -1, 0, 0, 1, 2⟩,
    ⟨1, 0, 0, 0, 1, 0, 0, -1, 0, 2, 1⟩, ⟨1, 1, 0, -1, 1, 0, -1, -1, 2, 1, 0⟩,
    ⟨1, 1, 0, -1, 1, 0, -1, 0, 1, 2, 0⟩, ⟨1, 1, 0, -1, 1, 0, 0, -1, 1, 2, 0⟩, ⟨1, 1, 0, -1, 1, 0, 0, 0, 2, 1, 0⟩]

/-- Right multiplication by the pair of `σ₀`, where `x² = −1`. -/
def State.mul₀ (z : State) : State :=
  ⟨-z.a', z.a, z.a + z.b, z.a' + z.b', -z.c', z.c, z.c + z.d, z.c' + z.d', z.q, z.p, z.r⟩

/-- Right multiplication by the pair of `σ₁`. -/
def State.mul₁ (z : State) : State :=
  ⟨z.a + z.b', z.a' - z.b, -z.b', z.b, z.c + z.d', z.c' - z.d, -z.d', z.d, z.p, z.r, z.q⟩

/-- Right multiplication by the inverse of the pair of `σ₀`. -/
def State.div₀ (z : State) : State :=
  ⟨z.a', -z.a, z.b - z.a', z.b' + z.a, z.c', -z.c, z.d - z.c', z.d' + z.c, z.q, z.p, z.r⟩

/-- Right multiplication by the inverse of the pair of `σ₁`. -/
def State.div₁ (z : State) : State :=
  ⟨z.a + z.b, z.a' + z.b', z.b', -z.b, z.c + z.d, z.c' + z.d', z.d', -z.d, z.p, z.r, z.q⟩

theorem states_closed : ∀ z ∈ states, z.mul₀ ∈ states ∧ z.mul₁ ∈ states ∧ z.div₀ ∈ states ∧ z.div₁ ∈ states := by
  decide +kernel

/-- For a permutation without a fixed point the square of the trace is the determinant. -/
theorem states_trace : ∀ z ∈ states, z.p ≠ 0 → z.q ≠ 1 → z.r ≠ 2 →
    (z.a + z.d) ^ 2 - (z.a' + z.d') ^ 2 = z.a * z.d - z.a' * z.d' - (z.b * z.c - z.b' * z.c') ∧
      2 * (z.a + z.d) * (z.a' + z.d') = z.a * z.d' + z.a' * z.d - (z.b * z.c' + z.b' * z.c) := by
  decide +kernel

/-- The state `z` stands for the matrix `M` and the permutation `π`. -/
structure State.Rep (x : R) (z : State) (M : Op R (Fin 2)) (π : Perm (Fin 3)) : Prop where
  mat : M = op2 ((z.a : R) + z.a' * x) (z.b + z.b' * x) (z.c + z.c' * x) (z.d + z.d' * x)
  p : (π 0 : ℕ) = z.p
  q : (π 1 : ℕ) = z.q
  r : (π 2 : ℕ) = z.r

theorem exists_state {x : Rˣ} (hx : (x : R) ^ 2 = -1) (b : Braid 2) :
    ∃ z ∈ states, z.Rep (x : R) (burau x b) (permHom 2 b) := by
  have hxi : (↑x⁻¹ : R) = -x := by
    have := Units.mul_inv x
    linear_combination (↑x⁻¹ : R) * hx - (x : R) * this
  have s0 : (genPerm (0 : Fin 2)) = swap 0 1 := rfl
  have s1 : (genPerm (1 : Fin 2)) = swap 1 2 := rfl
  have i0 : (swap (0 : Fin 3) 1) 0 = 1 ∧ (swap (0 : Fin 3) 1) 1 = 0 ∧ (swap (0 : Fin 3) 1) 2 = 2 := by decide
  have i1 : (swap (1 : Fin 3) 2) 0 = 0 ∧ (swap (1 : Fin 3) 2) 1 = 2 ∧ (swap (1 : Fin 3) 2) 2 = 1 := by decide
  have hb : b ∈ Subgroup.closure (Set.range (σ : Fin 2 → Braid 2)) := by
    rw [show Subgroup.closure (Set.range (σ : Fin 2 → Braid 2)) = ⊤ from PresentedGroup.closure_range_of _]; trivial
  induction hb using Subgroup.closure_induction_right with
  | one =>
    refine ⟨⟨1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 2⟩, by decide +kernel, ?_, ?_, ?_, ?_⟩
    · rw [_root_.map_one, Units.val_one, ← op2_one]; refine op2_congr ?_ ?_ ?_ ?_ <;> simp
    all_goals rw [_root_.map_one (permHom 2)]; rfl
  | mul_right y hy g hg ih =>
    obtain ⟨i, rfl⟩ := hg
    obtain ⟨z, hz, hM, hp, hq, hr⟩ := ih
    obtain ⟨c0, c1, -, -⟩ := states_closed z hz
    fin_cases i
    · refine ⟨z.mul₀, c0, ?_, ?_, ?_, ?_⟩
      · change (burau x (y * σ 0) : Op R (Fin 2)) = _
        rw [_root_.map_mul, Units.val_mul, hM, burau_σ0]
        change _ * op2 (x : R) 1 0 1 = _
        rw [op2_mul]
        simp only [State.mul₀, Int.cast_add, Int.cast_neg]
        refine op2_congr ?_ ?_ ?_ ?_
        · linear_combination (z.a' : R) * hx
        · linear_combination (0 : R) * hx
        · linear_combination (z.c' : R) * hx
        · linear_combination (0 : R) * hx
      · change ((permHom 2 (y * σ 0)) 0 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s0, Perm.mul_apply, i0.1, hq]; rfl
      · change ((permHom 2 (y * σ 0)) 1 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s0, Perm.mul_apply, i0.2.1, hp]; rfl
      · change ((permHom 2 (y * σ 0)) 2 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s0, Perm.mul_apply, i0.2.2, hr]; rfl
    · refine ⟨z.mul₁, c1, ?_, ?_, ?_, ?_⟩
      · change (burau x (y * σ 1) : Op R (Fin 2)) = _
        rw [_root_.map_mul, Units.val_mul, hM, burau_σ1]
        change _ * op2 1 0 (-(x : R)) x = _
        rw [op2_mul]
        simp only [State.mul₁, Int.cast_add, Int.cast_sub, Int.cast_neg]
        refine op2_congr ?_ ?_ ?_ ?_
        · linear_combination -(z.b' : R) * hx
        · linear_combination (z.b' : R) * hx
        · linear_combination -(z.d' : R) * hx
        · linear_combination (z.d' : R) * hx
      · change ((permHom 2 (y * σ 1)) 0 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s1, Perm.mul_apply, i1.1, hp]; rfl
      · change ((permHom 2 (y * σ 1)) 1 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s1, Perm.mul_apply, i1.2.1, hr]; rfl
      · change ((permHom 2 (y * σ 1)) 2 : ℕ) = _
        rw [_root_.map_mul, permHom_σ, s1, Perm.mul_apply, i1.2.2, hq]; rfl
  | mul_inv_cancel y hy g hg ih =>
    obtain ⟨i, rfl⟩ := hg
    obtain ⟨z, hz, hM, hp, hq, hr⟩ := ih
    obtain ⟨-, -, c0, c1⟩ := states_closed z hz
    fin_cases i
    · refine ⟨z.div₀, c0, ?_, ?_, ?_, ?_⟩
      · change (burau x (y * (σ 0)⁻¹) : Op R (Fin 2)) = _
        rw [_root_.map_mul, _root_.map_inv, Units.val_mul, hM, burau_σ0]
        change _ * op2 (↑x⁻¹ : R) (-↑x⁻¹) 0 1 = _
        rw [op2_mul, hxi]
        simp only [State.div₀, Int.cast_add, Int.cast_sub, Int.cast_neg]
        refine op2_congr ?_ ?_ ?_ ?_
        · linear_combination -(z.a' : R) * hx
        · linear_combination (z.a' : R) * hx
        · linear_combination -(z.c' : R) * hx
        · linear_combination (z.c' : R) * hx
      · change ((permHom 2 (y * (σ 0)⁻¹)) 0 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s0, swap_inv, Perm.mul_apply, i0.1, hq]; rfl
      · change ((permHom 2 (y * (σ 0)⁻¹)) 1 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s0, swap_inv, Perm.mul_apply, i0.2.1, hp]; rfl
      · change ((permHom 2 (y * (σ 0)⁻¹)) 2 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s0, swap_inv, Perm.mul_apply, i0.2.2, hr]; rfl
    · refine ⟨z.div₁, c1, ?_, ?_, ?_, ?_⟩
      · change (burau x (y * (σ 1)⁻¹) : Op R (Fin 2)) = _
        rw [_root_.map_mul, _root_.map_inv, Units.val_mul, hM, burau_σ1]
        change _ * op2 1 0 1 (↑x⁻¹ : R) = _
        rw [op2_mul, hxi]
        simp only [State.div₁, Int.cast_add, Int.cast_neg]
        refine op2_congr ?_ ?_ ?_ ?_
        · linear_combination (0 : R) * hx
        · linear_combination -(z.b' : R) * hx
        · linear_combination (0 : R) * hx
        · linear_combination -(z.d' : R) * hx
      · change ((permHom 2 (y * (σ 1)⁻¹)) 0 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s1, swap_inv, Perm.mul_apply, i1.1, hp]; rfl
      · change ((permHom 2 (y * (σ 1)⁻¹)) 1 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s1, swap_inv, Perm.mul_apply, i1.2.1, hr]; rfl
      · change ((permHom 2 (y * (σ 1)⁻¹)) 2 : ℕ) = _
        rw [_root_.map_mul, _root_.map_inv, permHom_σ, s1, swap_inv, Perm.mul_apply, i1.2.2, hq]; rfl

/-! ## Corollary 23 -/

/-- The permutation of a braid whose closure is a knot has no fixed point, on two or more strands. -/
theorem permHom_ne_of_knot {m : ℕ} {b : Braid (m + 1)} (hb : components (close ⟨m + 1, b⟩) = 1) (i : Fin (m + 2)) :
    permHom (m + 1) b i ≠ i := fun h => by
  have h1 : Nat.card (Quotient (Perm.SameCycle.setoid (permHom (m + 1) b))) = 1 := hb
  have h2 := (Nat.card_eq_one_iff_unique.1 h1).1
  obtain ⟨j, hj⟩ := exists_ne i
  have h3 : (permHom (m + 1) b).SameCycle i j :=
    Quotient.exact (Subsingleton.elim (⟦i⟧ : Quotient (Perm.SameCycle.setoid (permHom (m + 1) b))) ⟦j⟧)
  exact hj (h3.eq_of_left h).symm

/-- For a 3-braid whose closure is a knot, and `x² = −1`, the square of the Burau trace is the Burau determinant. -/
theorem burau_trace_sq {x : Rˣ} (hx : (x : R) ^ 2 = -1) {b : Braid 2} (hb : components (close ⟨2, b⟩) = 1) :
    LinearMap.trace R _ (burau x b : Op R (Fin 2)) ^ 2 = ↑(x ^ Multiplicative.toAdd (writhe 2 b)) := by
  obtain ⟨z, hz, hM, hp, hq, hr⟩ := exists_state hx b
  have n := permHom_ne_of_knot (m := 1) hb
  obtain ⟨h1, h2⟩ := states_trace z hz (fun h => n 0 (Fin.ext (hp.trans h))) (fun h => n 1 (Fin.ext (hq.trans h)))
    (fun h => n 2 (Fin.ext (hr.trans h)))
  have h1' := congrArg (Int.cast : ℤ → R) h1
  have h2' := congrArg (Int.cast : ℤ → R) h2
  push_cast at h1' h2'
  rw [← det_burau, hM, trace_op2, det_op2]
  linear_combination h1' + (x : R) * h2' + (((z.a' : R) + z.d') ^ 2 - z.a' * z.d' + z.b' * z.c') * hx

/-- **The Jones polynomial at `t = ±i` of a knot which is a closed 3-braid is `±1`**, in every commutative ring with
`(√t)⁴ = −1`. -/
theorem jones_sq_eq_one {V : BraidClosure → R} (hV : IsJones s V) (hs : (s : R) ^ 4 = -1) {b : Braid 2}
    (hb : components (close ⟨2, b⟩) = 1) : V (close ⟨2, b⟩) ^ 2 = 1 := by
  have hu : s ^ 4 = -1 := Units.ext (by simpa using hs)
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hx : (↑(-s⁻¹ ^ 2 : Rˣ) : R) ^ 2 = -1 := by
    have : (-s⁻¹ ^ 2 : Rˣ) ^ 2 = -1 := by rw [neg_sq, ← pow_mul, inv_pow, hu, inv_neg, inv_one]
    simpa using congrArg Units.val this
  have h0 : (s : R) ^ 2 + (↑s⁻¹ : R) ^ 2 = 0 := by
    linear_combination (↑s⁻¹ : R) ^ 2 * hs - (s : R) ^ 2 * ((s : R) * ↑s⁻¹ + 1) * hi
  have h := jones_eq_burau_trace hV b
  have ht := burau_trace_sq hx hb
  rw [h0, zero_mul, zero_add] at h
  obtain ⟨k, hk⟩ := even_iff_two_dvd.1 (even_writhe_of_knot hb)
  rw [hk] at h ht
  have k1 : (((s⁻¹ ^ 2) ^ (2 * k)) ^ 2 : Rˣ) = 1 := by
    have : (((s⁻¹ ^ 2) ^ (2 * k)) ^ 2 : Rˣ) = ((s ^ 4) ^ 2) ^ (-k) := by group
    rw [this, hu]; simp
  have k2 : ((s ^ (2 * k)) ^ 2 : Rˣ) * (-s⁻¹ ^ 2) ^ (2 * k) = 1 := by
    rw [(even_two_mul k).neg_zpow]; group
  have k1' := congrArg Units.val k1
  have k2' := congrArg Units.val k2
  simp only [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_one] at k1' k2'
  have h' := congrArg (· ^ 2) h
  simp only [mul_pow] at h'
  rw [k1', ht, k2', one_mul] at h'
  exact h'

/-- **The Conway polynomial at `t = ±i` of a knot which is a closed 3-braid** satisfies `(∇² − 1)(∇² − 9) = 0`, in every
commutative ring with `(√t)⁴ = −1`. For a knot, `∇` at `z = √t − 1/√t` is the Alexander polynomial at `t`. -/
theorem conway_three_braid_knot {V D : BraidClosure → R} (hV : IsJones s V) (hD : IsConway s D) (hs : (s : R) ^ 4 = -1)
    {b : Braid 2} (hb : components (close ⟨2, b⟩) = 1) :
    (D (close ⟨2, b⟩) ^ 2 - 1) * (D (close ⟨2, b⟩) ^ 2 - 9) = 0 := by
  have hu : s ^ 4 = -1 := Units.ext (by simpa using hs)
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have h0 : (s : R) ^ 2 + (↑s⁻¹ : R) ^ 2 = 0 := by
    linear_combination (↑s⁻¹ : R) ^ 2 * hs - (s : R) ^ 2 * ((s : R) * ↑s⁻¹ + 1) * hi
  have hv := jones_sq_eq_one hV hs hb
  have h := jones_three_braid hV hD b
  obtain ⟨k, hk⟩ := even_iff_two_dvd.1 (even_writhe_of_knot hb)
  rw [hk] at h
  have k4 : ((s ^ (2 * k)) ^ 4 : Rˣ) = 1 := by
    have : ((s ^ (2 * k)) ^ 4 : Rˣ) = ((s ^ 4) ^ 2) ^ k := by group
    rw [this, hu]; simp
  have k3 : (-s⁻¹ : Rˣ) ^ (2 * k) = (s ^ (2 * k)) ^ 3 := by
    rw [(even_two_mul k).neg_zpow, inv_zpow, inv_eq_iff_mul_eq_one, ← pow_succ', k4]
  have k2 : ((s⁻¹ ^ 2) ^ (2 * k) : Rˣ) = (s ^ (2 * k)) ^ 2 := by
    rw [← mul_right_inj ((s ^ (2 * k)) ^ 2), ← pow_add, k4]; group
  rw [k3, k2] at h
  have k4' := congrArg Units.val k4
  simp only [Units.val_pow_eq_pow_val, Units.val_one] at h k4'
  set u := (↑(s ^ (2 * k)) : R)
  set v := V (close ⟨2, b⟩)
  have hd : D (close ⟨2, b⟩) = u + u ^ 3 - u ^ 2 * v := by
    linear_combination h + (u ^ 3 - D (close ⟨2, b⟩)) * h0
  have h2 : D (close ⟨2, b⟩) ^ 2 = 2 * (1 + u ^ 2) * (1 - u * v) + 1 := by
    rw [hd]; linear_combination (u ^ 2 + 2 - 2 * u * v + v ^ 2) * k4' + hv
  rw [h2]
  linear_combination 4 * (1 - 2 * u * v + u ^ 2 * v ^ 2 + 2 * v ^ 2) * k4' + 8 * (u ^ 2 + 1) * hv

/-- In an integral domain, the value is `±1` or `±3`. -/
theorem conway_three_braid_knot_cases [IsDomain R] {V D : BraidClosure → R} (hV : IsJones s V) (hD : IsConway s D)
    (hs : (s : R) ^ 4 = -1) {b : Braid 2} (hb : components (close ⟨2, b⟩) = 1) :
    (D (close ⟨2, b⟩) = 1 ∨ D (close ⟨2, b⟩) = -1) ∨ D (close ⟨2, b⟩) = 3 ∨ D (close ⟨2, b⟩) = -3 := by
  rcases mul_eq_zero.1 (conway_three_braid_knot hV hD hs hb) with h | h
  · exact .inl (sq_eq_sq_iff_eq_or_eq_neg.1 (by linear_combination h))
  · exact .inr (sq_eq_sq_iff_eq_or_eq_neg.1 (by linear_combination h))

/-- **Jones 1985, Corollary 23, for closed braids.** If the Alexander polynomial of a knot at `t = i` has absolute value more
than `3`, the knot is not the closure of a 3-braid. It holds in every normed domain with `(√t)⁴ = −1`; for the complex
numbers `√t` is a primitive eighth root of unity.

Cited result: s0273-0979-1985-15304-2#corollary:23 -/
theorem ne_three_braid_of_norm {R : Type*} [NormedCommRing R] [NormOneClass R] [IsDomain R] {s : Rˣ} {V D : BraidClosure → R}
    (hV : IsJones s V) (hD : IsConway s D) (hs : (s : R) ^ 4 = -1) {c : BraidClosure} (hc : components c = 1)
    (h : 3 < ‖D c‖) (b : Braid 2) : c ≠ close ⟨2, b⟩ := by
  rintro rfl
  have h3 : ‖(3 : R)‖ ≤ 3 := by
    have := norm_add₃_le (a := (1 : R)) (b := 1) (c := 1)
    rw [norm_one] at this
    norm_num at this
    exact this
  rcases conway_three_braid_knot_cases hV hD hs hc with (e | e) | e | e <;> rw [e] at h
  · rw [norm_one] at h; linarith
  · rw [norm_neg, norm_one] at h; linarith
  · linarith
  · rw [norm_neg] at h; linarith

end QOU.LinkCarrier
