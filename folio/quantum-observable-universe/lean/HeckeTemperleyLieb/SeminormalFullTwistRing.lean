import HeckeTemperleyLieb.MurphyProductTwist

/-!
# The full twist on the seminormal modules, over a commutative ring

Let `K` be a commutative ring and `q` a unit of `K` for which every `1 - q^m`, `m ≠ 0`, is a unit
(`GenericUnits`; over a field: `q` is not a root of unity). On the seminormal module of a shape `μ`
with `N` boxes the full twist `Δ²` of `H_N(q)` acts by the scalar `q^{2c(μ)}`, where `c(μ)` is the
content sum (`rep_fullTwist`), and its inverse by the inverse scalar (`rep_of_mul_eq_one`). The full
twist is a unit for every unit `q` (`isUnit_fullTwist`).

*Proof.* `Δ²` is the product of the Jucys–Murphy elements (`fullTwist_eq_murphyProd`), and these are
diagonal with entries `q^{2 content}` (`seminormalRepOf_qJM`). ∎

-- Ref: [ram1997] A. Ram, Seminormal representations of Weyl groups and Iwahori–Hecke algebras,
--      (3.20), Theorem 3.22.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SeminormalFullTwistRing

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.FullTwist (fullTwist fullTwist_succ)
open QOU.Mathlib (StandardYoungTableau)

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The scalar `q^{2c(μ)}`, a unit. -/
def scal (μ : YoungDiagram) : Kˣ := q ^ (2 * ∑ c ∈ μ.cells, cellContent c)

section Block

variable {q} (hq : GenericUnits (q : K)) {μ : YoungDiagram} {n : ℕ} (hN : μ.cells.card = n + 1)

/-- The seminormal representation of `μ` for the unit `q`. -/
noncomputable abbrev rep : Hecke K q (q⁻¹ : Kˣ) n →ₐ[K] Module.End K (StandardYoungTableau μ → K) :=
  seminormalRepEndOf (q : K) ((q⁻¹ : Kˣ) : K) q.mul_inv hq n hN

theorem rzpow_unit (m : ℤ) : rzpow (q : K) m = ((q ^ m : Kˣ) : K) := by
  rw [rzpow_eq_units q.isUnit]; congr 2; ext; rfl

/-- The Jucys–Murphy elements are diagonal. -/
theorem rep_qJM_apply {k : ℕ} (hk : k ≤ n) (v : StandardYoungTableau μ → K) (T : StandardYoungTableau μ) :
    rep hq hN (qJM K q (q⁻¹ : Kˣ) n k) v T = ((q ^ (2 * cellContent (cellOf T (k + 1))) : Kˣ) : K) * v T := by
  rw [← rzpow_unit]
  have h := seminormalRepOf_qJM (q : K) ((q⁻¹ : Kˣ) : K) q.mul_inv hq n hN k hk
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf (q : K) _ _ hq n hN _) v T = _
  rw [h]
  change ∑ S, jmDiagValR (q : K) (k + 1) T S * v S = _
  rw [Finset.sum_eq_single T (fun S _ hS => by simp [jmDiagValR, hS.symm]) (by simp)]
  simp [jmDiagValR]

theorem rep_fullTwist_partial (v : StandardYoungTableau μ → K) (T : StandardYoungTableau μ) : ∀ k ≤ n,
    rep hq hN (fullTwist K q (q⁻¹ : Kˣ) n k) v T
      = ((q ^ (2 * ∑ j ∈ Finset.range (k + 1), cellContent (cellOf T (j + 1))) : Kˣ) : K) * v T := by
  intro k
  induction k generalizing v with
  | zero =>
    intro hk
    rw [FullTwist.fullTwist_eq_murphyProd K _ _ n 0 hk, murphyProd, rep_qJM_apply hq hN hk]
    simp
  | succ k ih =>
    intro hk
    rw [fullTwist_succ K _ _ n hk, map_mul, Module.End.mul_apply, ih _ (by omega), rep_qJM_apply hq hN hk,
      ← mul_assoc, ← Units.val_mul, ← zpow_add, Finset.sum_range_succ (n := k + 1), mul_add]

/-- **The full twist acts on the seminormal module of `μ` by `q^{2c(μ)}`.** -/
theorem rep_fullTwist : rep hq hN (fullTwist K q (q⁻¹ : Kˣ) n n) = (scal q μ : K) • 1 := by
  refine LinearMap.ext fun v => funext fun T => ?_
  rw [rep_fullTwist_partial hq hN v T n le_rfl, sum_cellOf_range T hN fun c => cellContent c]
  rfl

/-- An inverse of the full twist acts by the inverse scalar. -/
theorem rep_of_mul_eq_one {y : Hecke K q (q⁻¹ : Kˣ) n} (hy : fullTwist K q (q⁻¹ : Kˣ) n n * y = 1) :
    rep hq hN y = (((scal q μ)⁻¹ : Kˣ) : K) • 1 := by
  have h := congrArg (rep hq hN) hy
  rw [map_mul, map_one, rep_fullTwist, smul_mul_assoc, one_mul] at h
  rw [← h, smul_smul, Units.inv_mul, one_smul]

end Block

variable (K) in
/-- The full twist is a unit of the Hecke algebra. -/
theorem isUnit_fullTwist (n : ℕ) : ∀ k ≤ n, IsUnit (fullTwist K q (q⁻¹ : Kˣ) n k) := by
  have hJ : ∀ k ≤ n, IsUnit (qJM K (q : K) (q⁻¹ : Kˣ) n k) := fun k hk =>
    ⟨⟨_, _, qJM_mul_qJMInv K _ _ n q.mul_inv k hk, qJMInv_mul_qJM K _ _ n q.mul_inv k hk⟩, rfl⟩
  intro k
  induction k with
  | zero => intro hk; rw [FullTwist.fullTwist_eq_murphyProd K _ _ n 0 hk]; exact hJ 0 hk
  | succ k ih => intro hk; rw [fullTwist_succ K _ _ n hk]; exact (ih (by omega)).mul (hJ _ hk)

end QOU.SchurWeyl.SeminormalFullTwistRing
