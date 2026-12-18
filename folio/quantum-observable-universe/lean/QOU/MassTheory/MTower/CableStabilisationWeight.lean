import HeckeTemperleyLieb.OcneanuTrace
import HeckeTemperleyLieb.HeckeSandwichReduces

/-!
# Markov stabilisation weight of a two-strand cable on a braided tower

Pure algebra over a commutative ring `R` acting on a ring `A`; no ordering, no square root, no
division, no measured value.

Setting: a Markov trace `T` on a braided tower, `a = g m`, `b = g (m+1)`, `c = g (m+2)` (three
consecutive generators), `q, q⁻¹ = qi` with `q * qi = 1`, and the Hecke quadratic relation
`g k * g k = (q - qi) • g k + 1`. For `y ∈ H (m+1)` put `Z = y * (a + qi)`.  Since
`(a + qi) * a = q • (a + qi)`, the element `a + qi` is the (unnormalised) `q`-symmetriser of the
generator `a`, and `Z` absorbs it: `Z * a = q • Z`.

**Result (`tr_cable_stabilisation`).** The cable word `C = b a c b` (the full twist of the strand
pair `{m+1, m+2}` around the strand at `m`, written on the generators) satisfies

  `tr (Z * C * (c + qi)) = z² q² (q + qi) tr Z`,

where `z` is the Markov parameter. The factor `z²` is the two stabilisations (the new strands `b` and
`c` are traced out); `q² (q + qi) = q³ + qi q²` is the sum of the two surviving terms `q³` (from the
`c`-term, `Z a³ = q³ Z`) and `qi q²` (from the `qi`-term, `Z a² = q² Z`).

**Derivation.** With `Z a = q Z`, and only the braid relations `b a b = a b a`, `c b c = b c b`,
cyclicity of `tr` and Markov stabilisation at levels `m+1`, `m+2` (no far-commutation is used):

* `Z C c = Z a b a c b` (braid, twice). Cycling `b` to the front and stabilising at level `m+2`
  gives `z · tr (Z a b a b)`; `a b a b = a a b a`, cycling `a` to the front and stabilising at level
  `m+1` gives `z² tr (Z a³)`.
* `Z C = Z b a c b`. Cycling and stabilising at `m+2` gives `z · tr (Z b a b) = z · tr (Z a b a)`; one
  more cycle and stabilisation at `m+1` gives `z² tr (Z a²)`.

**Inverse form (`tr_cable_stabilisation_inv`).** The same identity for the inverse cable
`C⁻¹ = g⁻¹(m+1) g⁻¹(m+2) g⁻¹ m g⁻¹(m+1)`:
`tr (Z * C⁻¹ * (c + qi)) = z'² qi² (q + qi) tr Z`, with `z'` the Markov parameter of the inverse
generators.  It is obtained by applying the first result to the *swapped* trace
(`MarkovTrace.swap`: `g ↔ ginv`, `z ↔ zinv`, `q ↔ qi`), which is again a Markov trace on a tower
satisfying the braid relations, using `a + qi = a⁻¹ + q` (`a⁻¹ = a - (q - qi)`) and that
`a⁻¹` and `c⁻¹` commute.

## Literature

* H. Wenzl, "On sequences of projections", C. R. Math. Rep. Acad. Sci. Canada 9 (1987) 5–9, and
  "Hecke algebras of type `A_n` and subfactors", Invent. Math. 92 (1988) 349–383: the Markov trace
  on the Hecke tower `H_n(q)`, its stabilisation property, and the `q`-symmetriser
  (quasi-idempotent) of a row of generators. Keys `[wenzl1987]`, `[wenzl1988]`.
* A. K. Aiston and H. R. Morton, "Idempotents of Hecke algebras of type A", J. Knot Theory Ramifications
  7 (1998) 463–487: the symmetrisers as sums over the parabolic subgroup and their trace calculus.
  Key `[aiston-morton-1997]`.
* C. Kassel and V. Turaev, *Braid Groups*, GTM 247 (2008), chapter 4: Hecke algebras, the
  Ocneanu trace, and the Markov property. Key `[kassel2008]`.

The identities are the algebraic content of the cable (two-strand) Markov stabilisation used in the
colour-weight computations; nothing here depends on a particular value of `z`.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01393699
-- Ref: [kassel2008]
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableStabilisation

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ## The core computation, on abstract elements -/

/-- `(a + qi) * a = q • (a + qi)`, in the form used for `Z = y * (a + qi)`. -/
theorem sym_absorbs (q qi : R) (hqq : q * qi = 1) (a y : A)
    (hqa : a * a = (q - qi) • a + 1) :
    y * (a + algebraMap R A qi) * a = q • (y * (a + algebraMap R A qi)) := by
  have h1 : y * a * a = (q - qi) • (y * a) + y := by
    rw [mul_assoc, hqa, mul_add, mul_smul_comm, mul_one]
  rw [Algebra.algebraMap_eq_smul_one]
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, smul_add,
    smul_smul, hqq, one_smul] at h1 ⊢
  rw [h1, sub_smul]
  abel

/-- **Stabilisation weight of the cable `b a c b` (core form).**  Everything is stated on abstract
elements `a b c y`, with the two Markov stabilisations at levels `m+1` and `m+2` and the two braid
relations as hypotheses. -/
theorem tr_cable_core (T : MarkovTrace R A) (q qi : R) (hqq : q * qi = 1) (m : ℕ)
    (a b c y : A) (hqa : a * a = (q - qi) • a + 1)
    (hbr0 : b * a * b = a * b * a) (hbr1 : c * b * c = b * c * b)
    (ha : a ∈ T.H (m + 1)) (hb : b ∈ T.H (m + 2)) (hy : y ∈ T.H (m + 1))
    (hMb : ∀ x ∈ T.H (m + 1), T.tr (x * b) = T.z * T.tr x)
    (hMc : ∀ x ∈ T.H (m + 2), T.tr (x * c) = T.z * T.tr x) :
    T.tr (y * (a + algebraMap R A qi) * (b * a * c * b) * (c + algebraMap R A qi))
      = T.z ^ 2 * q ^ 2 * (q + qi) * T.tr (y * (a + algebraMap R A qi)) := by
  have hle : T.H (m + 1) ≤ T.H (m + 2) := T.H_mono (by omega)
  have hZ1 : y * (a + algebraMap R A qi) ∈ T.H (m + 1) :=
    Subalgebra.mul_mem _ hy (Subalgebra.add_mem _ ha (Subalgebra.algebraMap_mem _ qi))
  have hZ2 : y * (a + algebraMap R A qi) ∈ T.H (m + 2) := hle hZ1
  have ha2 : a ∈ T.H (m + 2) := hle ha
  generalize hZ : y * (a + algebraMap R A qi) = Z at hZ1 hZ2 ⊢
  have hZa : Z * a = q • Z := by rw [← hZ]; exact sym_absorbs q qi hqq a y hqa
  have hZaa : Z * a * a = q ^ 2 • Z := by rw [hZa, smul_mul_assoc, hZa, smul_smul, sq]
  have hZaaa : Z * a * a * a = q ^ 3 • Z := by
    rw [hZaa, smul_mul_assoc, hZa, smul_smul, ← pow_succ]
  -- the two terms
  have T1 : T.tr (Z * (b * a * c * b) * c) = T.z ^ 2 * T.tr (Z * a * a * a) := by
    have e1 : Z * (b * a * c * b) * c = Z * (a * b * a) * c * b := by
      calc Z * (b * a * c * b) * c = Z * b * a * (c * b * c) := by simp only [mul_assoc]
        _ = Z * b * a * (b * c * b) := by rw [hbr1]
        _ = Z * (b * a * b) * c * b := by simp only [mul_assoc]
        _ = Z * (a * b * a) * c * b := by rw [hbr0]
    have m1 : b * (Z * (a * b * a)) ∈ T.H (m + 2) :=
      Subalgebra.mul_mem _ hb (Subalgebra.mul_mem _ hZ2
        (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ ha2 hb) ha2))
    have m2 : a * (Z * a * a) ∈ T.H (m + 1) :=
      Subalgebra.mul_mem _ ha (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hZ1 ha) ha)
    have e2 : Z * (a * b * a) * b = Z * a * a * b * a := by
      calc Z * (a * b * a) * b = Z * a * (b * a * b) := by simp only [mul_assoc]
        _ = Z * a * (a * b * a) := by rw [hbr0]
        _ = Z * a * a * b * a := by simp only [mul_assoc]
    calc T.tr (Z * (b * a * c * b) * c)
        = T.tr (Z * (a * b * a) * c * b) := by rw [e1]
      _ = T.tr (b * (Z * (a * b * a) * c)) := T.tr_mul_comm _ _
      _ = T.tr (b * (Z * (a * b * a)) * c) := by rw [← mul_assoc]
      _ = T.z * T.tr (b * (Z * (a * b * a))) := hMc _ m1
      _ = T.z * T.tr (Z * (a * b * a) * b) := by rw [T.tr_mul_comm b]
      _ = T.z * T.tr (Z * a * a * b * a) := by rw [e2]
      _ = T.z * T.tr (a * (Z * a * a * b)) := by rw [T.tr_mul_comm _ a]
      _ = T.z * T.tr (a * (Z * a * a) * b) := by simp only [mul_assoc]
      _ = T.z * (T.z * T.tr (a * (Z * a * a))) := by rw [hMb _ m2]
      _ = T.z * (T.z * T.tr (Z * a * a * a)) := by rw [T.tr_mul_comm a]
      _ = T.z ^ 2 * T.tr (Z * a * a * a) := by ring
  have T2 : T.tr (Z * (b * a * c * b)) = T.z ^ 2 * T.tr (Z * a * a) := by
    have m1 : b * (Z * (b * a)) ∈ T.H (m + 2) :=
      Subalgebra.mul_mem _ hb (Subalgebra.mul_mem _ hZ2 (Subalgebra.mul_mem _ hb ha2))
    have m2 : a * (Z * a) ∈ T.H (m + 1) :=
      Subalgebra.mul_mem _ ha (Subalgebra.mul_mem _ hZ1 ha)
    have e3 : Z * (b * a) * b = Z * (a * b * a) := by
      calc Z * (b * a) * b = Z * (b * a * b) := by simp only [mul_assoc]
        _ = Z * (a * b * a) := by rw [hbr0]
    calc T.tr (Z * (b * a * c * b))
        = T.tr (b * (Z * (b * a * c))) := by
          rw [show Z * (b * a * c * b) = Z * (b * a * c) * b by simp only [mul_assoc]]
          exact T.tr_mul_comm _ _
      _ = T.tr (b * (Z * (b * a)) * c) := by simp only [mul_assoc]
      _ = T.z * T.tr (b * (Z * (b * a))) := hMc _ m1
      _ = T.z * T.tr (Z * (b * a) * b) := by rw [T.tr_mul_comm b]
      _ = T.z * T.tr (Z * (a * b * a)) := by rw [e3]
      _ = T.z * T.tr (a * (Z * (a * b))) := by
          rw [show Z * (a * b * a) = Z * (a * b) * a by simp only [mul_assoc]]
          rw [T.tr_mul_comm (Z * (a * b)) a]
      _ = T.z * T.tr (a * (Z * a) * b) := by simp only [mul_assoc]
      _ = T.z * (T.z * T.tr (a * (Z * a))) := by rw [hMb _ m2]
      _ = T.z * (T.z * T.tr (Z * a * a)) := by rw [T.tr_mul_comm a]
      _ = T.z ^ 2 * T.tr (Z * a * a) := by ring
  -- assemble
  rw [Algebra.algebraMap_eq_smul_one, mul_add, mul_smul_comm, mul_one, map_add, map_smul, T1, T2,
    hZaaa, hZaa, map_smul, map_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  ring

/-! ## The cable on a braided tower -/

/-- **Markov stabilisation weight of the cable `b a c b` against the symmetriser `c + qi`.**
With `a = g m`, `b = g (m+1)`, `c = g (m+2)`, `Z = y * (a + qi)` for `y ∈ H (m+1)`:
`tr (Z * (b a c b) * (c + qi)) = z² q² (q + qi) tr Z`. -/
theorem tr_cable_stabilisation (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (m : ℕ)
    (y : A) (hy : y ∈ T.H (m + 1)) :
    T.tr (y * (T.g m + algebraMap R A qi) *
        (T.g (m + 1) * T.g m * T.g (m + 2) * T.g (m + 1)) * (T.g (m + 2) + algebraMap R A qi))
      = T.z ^ 2 * q ^ 2 * (q + qi) * T.tr (y * (T.g m + algebraMap R A qi)) :=
  tr_cable_core T q qi hqq m (T.g m) (T.g (m + 1)) (T.g (m + 2)) y (hq m)
    (BraidedTower.braid m) (BraidedTower.braid (m + 1)) (T.g_mem m) (T.g_mem (m + 1)) hy
    (T.markov (m + 1)) (T.markov (m + 2))

/-! ## The inverse cable -/

/-- The *swapped* Markov trace: positive and negative generators exchanged, `z ↔ zinv`. It is the
same functional on the same tower, so every statement about `T` has a mirror image. -/
def swapTrace (T : MarkovTrace R A) : MarkovTrace R A where
  H := T.H
  H_mono := T.H_mono
  g := T.ginv
  g_mem := T.ginv_mem
  ginv := T.g
  ginv_mem := T.g_mem
  ginv_mul := T.mul_ginv
  mul_ginv := T.ginv_mul
  tr := T.tr
  tr_mul_comm := T.tr_mul_comm
  tr_one := T.tr_one
  z := T.zinv
  zinv := T.z
  markov := T.markov_inv
  markov_inv := T.markov

/-- The inverse of a braid relation: if `b a b = a b a` and the generators are invertible then
`b⁻¹ a⁻¹ b⁻¹ = a⁻¹ b⁻¹ a⁻¹`. -/
theorem inv_braid {a b a' b' : A} (haa : a * a' = 1) (ha'a : a' * a = 1) (hbb : b * b' = 1)
    (hb'b : b' * b = 1) (hbr : b * a * b = a * b * a) : b' * a' * b' = a' * b' * a' := by
  have h1 : (b * a * b) * (b' * a' * b') = 1 := by
    calc (b * a * b) * (b' * a' * b') = b * a * (b * b') * a' * b' := by simp only [mul_assoc]
      _ = b * (a * a') * b' := by rw [hbb, mul_one]; simp only [mul_assoc]
      _ = 1 := by rw [haa, mul_one, hbb]
  have h2 : (a' * b' * a') * (a * b * a) = 1 := by
    calc (a' * b' * a') * (a * b * a) = a' * b' * (a' * a) * b * a := by simp only [mul_assoc]
      _ = a' * (b' * b) * a := by rw [ha'a, mul_one]; simp only [mul_assoc]
      _ = 1 := by rw [hb'b, mul_one, ha'a]
  calc b' * a' * b' = 1 * (b' * a' * b') := (one_mul _).symm
    _ = ((a' * b' * a') * (a * b * a)) * (b' * a' * b') := by rw [h2]
    _ = (a' * b' * a') * ((a * b * a) * (b' * a' * b')) := mul_assoc _ _ _
    _ = (a' * b' * a') * ((b * a * b) * (b' * a' * b')) := by rw [hbr]
    _ = a' * b' * a' := by rw [h1, mul_one]

/-- The inverse generator is again quadratic, with `h ↦ -h`. -/
theorem ginv_quad (T : MarkovTrace R A) (q qi : R)
    (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (k : ℕ) :
    T.ginv k * T.ginv k = (qi - q) • T.ginv k + 1 := by
  rw [T.gen_inv_eq_of_quadratic k _ (hq k)]
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hq k, smul_sub,
    smul_smul]
  module

/-- **Stabilisation weight of the inverse cable.** With the same `Z = y * (a + qi)` and the
symmetriser `c + qi`, the inverse cable `g⁻¹(m+1) g⁻¹(m+2) g⁻¹ m g⁻¹(m+1)` has
`tr (Z * C⁻¹ * (c + qi)) = z'² qi² (q + qi) tr Z`, with `z' = T.zinv` the negative Markov parameter. -/
theorem tr_cable_stabilisation_inv (T : MarkovTrace R A) [BraidedTower T] (q qi : R)
    (hqq : q * qi = 1) (hq : ∀ k, T.g k * T.g k = (q - qi) • T.g k + 1) (m : ℕ)
    (y : A) (hy : y ∈ T.H (m + 1)) :
    T.tr (y * (T.g m + algebraMap R A qi) *
        (T.ginv (m + 1) * T.ginv (m + 2) * T.ginv m * T.ginv (m + 1))
          * (T.g (m + 2) + algebraMap R A qi))
      = T.zinv ^ 2 * qi ^ 2 * (q + qi) * T.tr (y * (T.g m + algebraMap R A qi)) := by
  have hinv : ∀ k, T.ginv k = T.g k - (q - qi) • (1 : A) :=
    fun k => T.gen_inv_eq_of_quadratic k _ (hq k)
  have hS : ∀ k, T.g k + algebraMap R A qi = T.ginv k + algebraMap R A q := by
    intro k
    rw [hinv, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    module
  have hcomm : T.ginv (m + 2) * T.ginv m = T.ginv m * T.ginv (m + 2) := by
    have hf := BraidedTower.far (T := T) (m + 2) m (by omega)
    rw [hinv, hinv]
    simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hf]
    module
  have e : T.ginv (m + 1) * T.ginv (m + 2) * T.ginv m * T.ginv (m + 1)
      = T.ginv (m + 1) * T.ginv m * T.ginv (m + 2) * T.ginv (m + 1) := by
    calc T.ginv (m + 1) * T.ginv (m + 2) * T.ginv m * T.ginv (m + 1)
        = T.ginv (m + 1) * (T.ginv (m + 2) * T.ginv m) * T.ginv (m + 1) := by
          simp only [mul_assoc]
      _ = T.ginv (m + 1) * (T.ginv m * T.ginv (m + 2)) * T.ginv (m + 1) := by rw [hcomm]
      _ = _ := by simp only [mul_assoc]
  have h := tr_cable_core (swapTrace T) qi q (by rw [mul_comm]; exact hqq) m (T.ginv m)
    (T.ginv (m + 1)) (T.ginv (m + 2)) y (ginv_quad T q qi hq m)
    (inv_braid (T.mul_ginv m) (T.ginv_mul m) (T.mul_ginv (m + 1)) (T.ginv_mul (m + 1))
      (BraidedTower.braid m))
    (inv_braid (T.mul_ginv (m + 1)) (T.ginv_mul (m + 1)) (T.mul_ginv (m + 2))
      (T.ginv_mul (m + 2)) (BraidedTower.braid (m + 1)))
    (T.ginv_mem m) (T.ginv_mem (m + 1)) hy (T.markov_inv (m + 1)) (T.markov_inv (m + 2))
  rw [hS m, hS (m + 2), e]
  refine h.trans ?_
  show T.zinv ^ 2 * qi ^ 2 * (qi + q) * _ = _
  rw [add_comm qi q]
  rfl


end QOU.MassTheory.MTower.CableStabilisation
