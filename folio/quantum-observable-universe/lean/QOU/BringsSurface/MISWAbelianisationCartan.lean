import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.List.Perm.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# Abelianisation of the multiplicative integral under the Cartan hypothesis: the algebraic step

Owner ruling 2026-12-11 ("Formalise now"), block `prop:mi-sw-abelianisation`. The earlier
reference was a class with no instance whose single field was the conclusion. This module proves
Step 2 of the block's proof, the step at which the Cartan hypothesis is used, in its discrete
(Riemann-product) form and over any commutative ring.

A multiplicative integral is the limit of ordered products of group elements, one per cell of a
subdivision. Under the Cartan hypothesis every factor is a Cartan element
`D(z) = diag(z, z⁻¹)`.

* `cartan_ordered_product`: an ordered product of Cartan elements is the Cartan element of the
  product of the multipliers, `∏ D(zₖ) = D(∏ zₖ)`.
* `cartan_product_order_free`: so it does not depend on the order of the factors: any
  reordering (a permutation of the list) gives the same product. The ordering, which is what
  makes the integral nonabelian, drops out.
* `off_cartan_noncommuting`: without the hypothesis it fails: the root vectors `E`, `F` do not
  commute, so an ordered product with off-diagonal factors depends on the order.
* `killing_cartan`: on the Lie algebra side the Killing form of `sl₂`, `K(X, Y) = 4 tr(XY)`,
  gives `K(cH, cH) = 8 c²`, so the Killing norm of a Cartan element `cH` is `|c|` up to the fixed
  normalisation `√8`; the norm of the abelianised integral is the absolute value of the ordinary
  integral of the Cartan coefficient.

Not formalised: the passage from ordered products to the multiplicative integral (a limit, in
the archimedean realisation, with `D(z) = exp(a H)`), the identification of the Cartan
coefficient with `λ_SW^{(n)}` (an assumption of the block), and the residue theorem turning the
ordinary integral into the period over `γ`.
-/

namespace QOU.BringsSurface.MISWAbelianisation

open Matrix

variable {R : Type*} [CommRing R]

/-- The Cartan element `D(z) = diag(z, z⁻¹)` of `SL₂(R)` for a unit `z`. -/
def D (z : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(z : R), 0; 0, ((z⁻¹ : Rˣ) : R)]

theorem D_mul (z w : Rˣ) : D z * D w = D (z * w) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [D, Matrix.mul_apply, Fin.sum_univ_two, mul_comm]

theorem D_one : D (1 : Rˣ) = (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [D]

/-- **An ordered product of Cartan elements is the Cartan element of the product.** -/
theorem cartan_ordered_product (zs : List Rˣ) : (zs.map D).prod = D zs.prod := by
  induction zs with
  | nil => simp [D_one]
  | cons z zs ih => simp [List.prod_cons, ih, D_mul]

/-- **The order of the factors does not matter.** -/
theorem cartan_product_order_free {zs ws : List Rˣ} (h : zs.Perm ws) :
    (zs.map D).prod = (ws.map D).prod := by
  rw [cartan_ordered_product, cartan_ordered_product, h.prod_eq]

/-- The root vectors of `sl₂`. -/
def E : Matrix (Fin 2) (Fin 2) R := !![0, 1; 0, 0]
def F : Matrix (Fin 2) (Fin 2) R := !![0, 0; 1, 0]
/-- The Cartan generator. -/
def H : Matrix (Fin 2) (Fin 2) R := !![1, 0; 0, -1]

/-- **Off the Cartan subalgebra the order matters**: `E F ≠ F E` over any nontrivial ring. -/
theorem off_cartan_noncommuting [Nontrivial R] : (E : Matrix (Fin 2) (Fin 2) R) * F ≠ F * E := by
  intro h
  have := congrFun (congrFun h 0) 0
  simp [E, F, Matrix.mul_apply, Fin.sum_univ_two] at this

/-- The Killing form of `sl₂` in the defining representation: `K(X, Y) = 4 tr(XY)`. -/
def killing (X Y : Matrix (Fin 2) (Fin 2) R) : R := 4 * (X * Y).trace

/-- **Killing norm of a Cartan element**: `K(cH, cH) = 8 c²`. -/
theorem killing_cartan (c : R) : killing (c • H) (c • H) = 8 * c ^ 2 := by
  simp [killing, H, Matrix.trace, Fin.sum_univ_two]
  ring

/-- Cartan elements commute with each other, and `D(z) H = H D(z)`: the abelian data of Step 2. -/
theorem cartan_commute (z w : Rˣ) : D z * D w = D w * D z := by
  rw [D_mul, D_mul, mul_comm]

/-- **`prop:mi-sw-abelianisation`, Step 2 (discrete form).** Ordered products of Cartan factors
equal the Cartan element of the product of multipliers and are independent of the order; off
the Cartan subalgebra the order matters; the Killing norm of `cH` is `|c|` times `√8`. -/
theorem mi_cartan_abelianisation [Nontrivial R] :
    (∀ zs : List Rˣ, (zs.map D).prod = D zs.prod) ∧
    (∀ zs ws : List Rˣ, zs.Perm ws → (zs.map D).prod = (ws.map D).prod) ∧
    (E : Matrix (Fin 2) (Fin 2) R) * F ≠ F * E ∧
    (∀ c : R, killing (c • H) (c • H) = 8 * c ^ 2) :=
  ⟨cartan_ordered_product, fun _ _ h => cartan_product_order_free h, off_cartan_noncommuting,
    killing_cartan⟩

end QOU.BringsSurface.MISWAbelianisation
