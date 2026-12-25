import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Tactic.LinearCombination

/-!
# Logarithmic derivatives of units, and triangular changes of variables

For a derivation `D` of a commutative ring `A`, the logarithmic derivative of a unit `u` is
`D u · u⁻¹` (`logD`). It turns products into sums and powers into multiples
(`logD_mul`, `logD_zpow`), with no logarithm in sight.

Garoufalidis–Yoon (arXiv 2411.03801, proof of Lemma 4.8) change variables from the region
variables `x_1, …, x_n` of a 2-bridge diagram to shape parameters `z_1 = x_1`,
`z_i = (x_i / x_{i-1})^{±1}`, and use that the Jacobian `∂(z)/∂(x)` is `± z_1 ⋯ z_n / x_1 ⋯ x_n`.
The logarithmic Jacobian of a family of units `G_i` along derivations `D_j` is the linear map
`v ↦ (∑_j D_j log G_i · v_j)_i` (`logJac`). In logarithmic form the statement above is that the
logarithmic Jacobian of `z` along the derivations `x_j ∂_j` has determinant `± 1`. We prove the
general statement (`det_logJac_triangular`): if `z_i = x_i^{e_i} · w_i` with `w_i` free of
`x_i, x_{i+1}, …`, this map is lower triangular with diagonal `e_i`, so its determinant is
`∏ e_i`. Everything is over a commutative ring.
-/

set_option autoImplicit false

namespace OneLoopTorsion

variable {k A : Type*} [CommRing k] [CommRing A] [Algebra k A]

/-- The logarithmic derivative `D u · u⁻¹` of a unit. -/
def logD (D : Derivation k A A) (u : Aˣ) : A := D u * ↑u⁻¹

lemma logD_mul (D : Derivation k A A) (u v : Aˣ) : logD D (u * v) = logD D u + logD D v := by
  simp only [logD, Units.val_mul, Derivation.leibniz, smul_eq_mul, _root_.mul_inv_rev, Units.val_mul]
  have hu : (u : A) * ↑u⁻¹ = 1 := Units.mul_inv u
  have hv : (v : A) * ↑v⁻¹ = 1 := Units.mul_inv v
  linear_combination (D v * ↑v⁻¹) * hu + (D u * ↑u⁻¹) * hv

lemma logD_one (D : Derivation k A A) : logD D 1 = 0 := by
  simp [logD]

lemma logD_inv (D : Derivation k A A) (u : Aˣ) : logD D u⁻¹ = -logD D u := by
  have h := logD_mul D u u⁻¹
  rw [mul_inv_cancel, logD_one] at h
  linear_combination -h

lemma logD_zpow (D : Derivation k A A) (u : Aˣ) (n : ℤ) : logD D (u ^ n) = n * logD D u := by
  induction n using Int.induction_on with
  | zero => simp [logD_one]
  | succ n ih => rw [zpow_add_one, logD_mul, ih]; push_cast; ring
  | pred n ih => rw [zpow_sub_one, logD_mul, ih, logD_inv]; push_cast; ring

lemma logD_smul (a : A) (D : Derivation k A A) (u : Aˣ) : logD (a • D) u = a * logD D u := by
  rw [logD, logD, Derivation.smul_apply, smul_eq_mul, mul_assoc]

/-- The logarithmic Jacobian of the units `G_i` along the derivations `D_j`, as the linear map
`v ↦ (∑_j D_j log G_i · v_j)_i`. -/
def logJac {n p : Type*} [Fintype p] (d : p → Derivation k A A) (G : n → Aˣ) :
    (p → A) →ₗ[A] n → A :=
  LinearMap.pi fun i => ∑ j, logD (d j) (G i) • LinearMap.proj j

lemma logJac_apply {n p : Type*} [Fintype p] (d : p → Derivation k A A) (G : n → Aˣ)
    (v : p → A) (i : n) : logJac d G v i = ∑ j, logD (d j) (G i) * v j := by
  simp [logJac]

lemma logJac_single {n p : Type*} [Fintype p] [DecidableEq p] (d : p → Derivation k A A)
    (G : n → Aˣ) (i : n) (j : p) : logJac d G (Pi.single j 1) i = logD (d j) (G i) := by
  rw [logJac_apply, Finset.sum_eq_single j]
  · rw [Pi.single_eq_same, mul_one]
  · intro l _ hl; rw [Pi.single_eq_of_ne hl, mul_zero]
  · intro h; exact absurd (Finset.mem_univ j) h

lemma toMatrix'_eq_single {n p : Type*} [Fintype p] [DecidableEq p] (f : (p → A) →ₗ[A] n → A)
    (i : n) (j : p) : LinearMap.toMatrix' f i j = f (Pi.single j 1) i := by
  rw [LinearMap.toMatrix'_apply]
  (try exact congrArg (fun v => f v i) (funext fun l => (Pi.single_apply j 1 l).symm))

variable {m : Type*} [Fintype m] [DecidableEq m] [LinearOrder m]

/-- **Triangular changes of variables.** Let `∂_j x_l = δ_{jl}` and `z_i = x_i^{e_i} w_i` with
`∂_j w_i = 0` for `j ≥ i`. Then the logarithmic Jacobian of `z` along the `x_j ∂_j` has
determinant `∏ e_i`. -/
theorem det_logJac_triangular (d : m → Derivation k A A) (x z w : m → Aˣ) (e : m → ℤ)
    (hd : ∀ j l, d j (x l) = if j = l then 1 else 0) (hz : ∀ i, z i = x i ^ e i * w i)
    (hw : ∀ i j, i ≤ j → d j (w i) = 0) :
    LinearMap.det (logJac (fun j => (x j : A) • d j) z) = ∏ i, (e i : A) := by
  have hentry : ∀ i j, i ≤ j → LinearMap.toMatrix' (logJac (fun j => (x j : A) • d j) z) i j =
      if i = j then (e i : A) else 0 := by
    intro i j hij
    rw [toMatrix'_eq_single, logJac_single, logD_smul, hz, logD_mul, logD_zpow]
    have hw0 : logD (d j) (w i) = 0 := by rw [logD, hw i j hij, zero_mul]
    rw [hw0, add_zero, logD, hd j i]
    by_cases h : i = j
    · subst h
      simp only [if_true, one_mul]
      rw [mul_left_comm, Units.mul_inv, mul_one]
    · rw [if_neg (Ne.symm h), if_neg h]; ring
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' _).det_of_lowerTriangular
    fun i j (hij : i < j) => by rw [hentry i j hij.le, if_neg hij.ne]]
  exact Finset.prod_congr rfl fun i _ => by rw [hentry i i le_rfl, if_pos rfl]

end OneLoopTorsion
