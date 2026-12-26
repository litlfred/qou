import MathlibExt.HochschildSeparableVanishing

/-!
# The Casimir element of a symmetric algebra, and an explicit separability family

Let `A` be an algebra over a commutative ring with a trace form `τ` and dual bases `T_w`, `T'_w`
(`DualBases`). Then `Σ T_w ⊗ T'_w` commutes with `A` (`DualBases.casimir`), the averages
`avg y = Σ T_w y T'_w` are central (`DualBases.avg_central`), and an element of average `1` gives a
separability family (`DualBases.isSeparabilityFamily`).

If `A` is a product of endomorphism algebras of free modules, such an element is
`Σ_λ τ(E_λ) E_λ`, with one diagonal matrix unit `E_λ` in each block (`DualBases.avg_eq_one`). The
formula needs no division, so it can be used over a ring in which the numbers `τ(E_λ)` are not
known to be units.

## Base ring (§7c)

`[CommRing K]`.

-- Ref: [geckpfeiffer2000] §7.1-7.2 (symmetric algebras, Schur elements).
-/

open scoped TensorProduct BigOperators
open Finset

namespace MathlibExt.SymmetricCasimir

variable {K A W : Type*} [CommRing K] [Ring A] [Algebra K A] [Fintype W]

/-- Dual bases of a symmetrising trace form. -/
structure DualBases (τ : A →ₗ[K] K) (T T' : W → A) : Prop where
  cyc : ∀ x y, τ (x * y) = τ (y * x)
  left : ∀ x, ∑ w, τ (x * T' w) • T w = x
  right : ∀ x, ∑ w, τ (T w * x) • T' w = x

variable {τ : A →ₗ[K] K} {T T' : W → A}

theorem DualBases.casimir (h : DualBases τ T T') (x : A) :
    ∑ w, (x * T w) ⊗ₜ[K] T' w = ∑ w, T w ⊗ₜ[K] (T' w * x) := by
  have h1 : ∀ w, (x * T w) ⊗ₜ[K] T' w = ∑ v, τ (x * T w * T' v) • (T v ⊗ₜ[K] T' w) := fun w => by
    conv_lhs => rw [← h.left (x * T w)]
    rw [TensorProduct.sum_tmul]
    rfl
  have h2 : ∀ v, T v ⊗ₜ[K] (T' v * x) = ∑ w, τ (x * T w * T' v) • (T v ⊗ₜ[K] T' w) := fun v => by
    conv_lhs => rw [← h.right (T' v * x)]
    rw [TensorProduct.tmul_sum]
    refine sum_congr rfl fun w _ => ?_
    rw [TensorProduct.tmul_smul, h.cyc (x * T w), h.cyc (T w), mul_assoc]
  simp only [h1, h2]
  exact sum_comm

/-- The averaging map `y ↦ ∑ T_w y T'_w`. -/
def avg (T T' : W → A) (y : A) : A := ∑ w, T w * y * T' w

theorem DualBases.avg_central (h : DualBases τ T T') (x y : A) :
    x * avg T T' y = avg T T' y * x := by
  let F : A ⊗[K] A →ₗ[K] A :=
    TensorProduct.lift ((LinearMap.mul K A).comp (LinearMap.mulRight K y))
  have hF := congrArg F (h.casimir x)
  simp only [map_sum, F, TensorProduct.lift.tmul, LinearMap.comp_apply, LinearMap.mulRight_apply,
    LinearMap.mul_apply'] at hF
  simp only [avg, mul_sum, sum_mul, mul_assoc] at hF ⊢
  exact hF

open MathlibExt.HochschildSeparableVanishing in
/-- An element of average one gives a separability family. -/
theorem DualBases.isSeparabilityFamily (h : DualBases τ T T') {z : A} (hz : avg T T' z = 1) :
    IsSeparabilityFamily (R := K) (fun w => T w * z) T' where
  sum_mul := hz
  comm x := by
    have hF := congrArg (TensorProduct.map (LinearMap.mulRight K z) LinearMap.id) (h.casimir x)
    simpa only [map_sum, TensorProduct.map_tmul, LinearMap.mulRight_apply, LinearMap.id_apply,
      mul_assoc] using hF

section Split

variable {L : Type*} [DecidableEq L] {J : L → Type*} [∀ l, DecidableEq (J l)] (e : A ≃ₐ[K] ∀ l, Module.End K (J l → K))

/-- The elementary operator `e_t ↦ e_s`. -/
def elem {j : Type*} [DecidableEq j] (s t : j) : Module.End K (j → K) :=
  (LinearMap.proj t).smulRight (Pi.single s 1)

theorem elem_apply {j : Type*} [DecidableEq j] (s t : j) (v : j → K) :
    elem s t v = v t • (Pi.single s 1 : j → K) := rfl

theorem elem_mul_mul {j : Type*} [DecidableEq j] (a s t b : j) (X : Module.End K (j → K)) :
    elem a s * X * elem t b = (X (Pi.single t 1) s) • elem a b := by
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, elem_apply, map_smul, LinearMap.smul_apply]
  exact smul_comm _ _ _

theorem elem_mul_elem {j : Type*} [DecidableEq j] (a s b : j) :
    (elem a s : Module.End K (j → K)) * elem s b = elem a b := by
  refine LinearMap.ext fun v => ?_
  simp [elem_apply]

theorem sum_elem {j : Type*} [Fintype j] [DecidableEq j] :
    ∑ s, (elem s s : Module.End K (j → K)) = 1 := by
  refine LinearMap.ext fun v => ?_
  funext i
  simp [LinearMap.sum_apply, elem_apply, Finset.sum_apply, Pi.single_apply]

/-- The matrix unit of block `l`, in `A`. -/
def unit (l : L) (s t : J l) : A := e.symm (Pi.single l (elem s t))

theorem unit_mul_mul (l : L) (a s t b : J l) (x : A) :
    unit e l a s * x * unit e l t b = (e x l (Pi.single t 1) s) • unit e l a b := by
  apply e.injective
  rw [map_mul, map_mul, map_smul, unit, unit, unit, e.apply_symm_apply, e.apply_symm_apply,
    e.apply_symm_apply]
  funext m
  rcases eq_or_ne m l with rfl | hm
  · simp only [Pi.mul_apply, Pi.single_eq_same, Pi.smul_apply, elem_mul_mul]
  · simp only [Pi.mul_apply, Pi.single_eq_of_ne hm, Pi.smul_apply, smul_zero, mul_zero]

theorem unit_mul_unit (l : L) (a s b : J l) : unit e l a s * unit e l s b = unit e l a b := by
  rw [unit, unit, unit, ← map_mul, ← Pi.single_mul, elem_mul_elem]

theorem unit_mul_mul_ne {l m : L} (h : l ≠ m) (a s : J l) (t b : J m) (x : A) :
    unit e l a s * x * unit e m t b = 0 := by
  apply e.injective
  rw [map_mul, map_mul, map_zero, unit, unit, e.apply_symm_apply, e.apply_symm_apply]
  funext k
  rcases eq_or_ne k l with rfl | hk
  · simp only [Pi.mul_apply, Pi.single_eq_of_ne h, mul_zero, Pi.zero_apply]
  · simp only [Pi.mul_apply, Pi.single_eq_of_ne hk, zero_mul, Pi.zero_apply]

theorem sum_unit [Fintype L] [∀ l, Fintype (J l)] : ∑ l, ∑ s, unit e l s s = 1 := by
  apply e.injective
  simp only [map_sum, map_one, unit, e.apply_symm_apply]
  have h : ∀ l, ∑ s : J l, (Pi.single l (elem s s) : ∀ l, Module.End K (J l → K))
      = Pi.single l 1 := fun l => by
    rw [← sum_elem]
    exact (map_sum (LinearMap.single K (fun l => Module.End K (J l → K)) l) _ _).symm
  simp only [h]
  exact Finset.univ_sum_single 1

/-- `τ(E) · avg E · E = E` for a diagonal unit `E`. -/
theorem DualBases.avg_unit_mul (h : DualBases τ T T') (l : L) (t : J l) :
    τ (unit e l t t) • (avg T T' (unit e l t t) * unit e l t t) = unit e l t t := by
  set E := unit e l t t with hE
  have hEE : E * E = E := unit_mul_unit e l t t t
  have hr : ∀ x, E * x * E = (e x l (Pi.single t 1) t) • E := unit_mul_mul e l t t t t
  have h1 : avg T T' E * E = ∑ w, ((e (T w) l (Pi.single t 1) t) * (e (T' w) l (Pi.single t 1) t)) • E := by
    conv_lhs => rw [← hEE, ← mul_assoc, ← h.avg_central]
    rw [avg, mul_sum, sum_mul]
    refine sum_congr rfl fun w _ => ?_
    rw [mul_smul, ← hr (T' w), ← smul_mul_assoc, ← smul_mul_assoc, ← hr (T w)]
    simp only [mul_assoc, hEE]
  have h2 : ∀ x, τ E * e x l (Pi.single t 1) t = τ (E * x) := fun x => by
    rw [mul_comm, ← smul_eq_mul, ← map_smul, ← hr, h.cyc, ← mul_assoc, hEE]
  have h3 : ∑ w, τ E * ((e (T w) l (Pi.single t 1) t) * (e (T' w) l (Pi.single t 1) t)) = 1 := by
    have hE1 : e E l (Pi.single t 1) t = 1 := by
      simp [hE, unit, elem_apply]
    have h4 := congrArg (fun x => e x l (Pi.single t 1) t) (h.left E)
    simp only [map_sum, map_smul, Finset.sum_apply, LinearMap.sum_apply, Pi.smul_apply,
      LinearMap.smul_apply, smul_eq_mul, hE1] at h4
    refine (sum_congr rfl fun w _ => ?_).trans h4
    rw [mul_left_comm, h2, mul_comm]
  rw [h1, ← sum_smul, smul_smul, mul_sum, h3, one_smul]

/-- **An explicit element of average one**, for a symmetric algebra that is a product of
endomorphism algebras of free modules: take one diagonal unit `E` in each block and add up the
`τ(E) E`. No division occurs. -/
theorem DualBases.avg_eq_one [Fintype L] [∀ l, Fintype (J l)] (h : DualBases τ T T') (t : ∀ l, J l) :
    avg T T' (∑ l, τ (unit e l (t l) (t l)) • unit e l (t l) (t l)) = 1 := by
  set z := ∑ l, τ (unit e l (t l) (t l)) • unit e l (t l) (t l) with hz
  have hadd : avg T T' z = ∑ l, τ (unit e l (t l) (t l)) • avg T T' (unit e l (t l) (t l)) := by
    simp only [avg, hz, mul_sum, sum_mul, mul_smul_comm, smul_mul_assoc, smul_sum]
    exact sum_comm
  have key : ∀ m (s : J m), avg T T' z * unit e m s s = unit e m s s := fun m s => by
    have h0 : ∀ l, l ≠ m → avg T T' (unit e l (t l) (t l)) * unit e m s s = 0 := fun l hl => by
      rw [avg, sum_mul]
      refine sum_eq_zero fun w _ => ?_
      rw [mul_assoc (T w), mul_assoc (T w), unit_mul_mul_ne e hl, mul_zero]
    rw [hadd, sum_mul, sum_eq_single m (fun l _ hl => by rw [smul_mul_assoc, h0 l hl, smul_zero])
      (fun hm => absurd (mem_univ m) hm)]
    set U := unit e m (t m) (t m) with hU
    calc (τ U • avg T T' U) * unit e m s s
        = τ U • (avg T T' U * unit e m s (t m) * unit e m (t m) s) := by
          rw [smul_mul_assoc, mul_assoc, unit_mul_unit]
      _ = τ U • (unit e m s (t m) * U * avg T T' U * unit e m (t m) s) := by
          rw [← h.avg_central, hU, unit_mul_unit]
      _ = unit e m s (t m) * (τ U • (avg T T' U * U)) * unit e m (t m) s := by
          rw [mul_smul_comm, smul_mul_assoc, ← h.avg_central U, mul_assoc (unit e m s (t m))]
      _ = unit e m s s := by rw [hU, h.avg_unit_mul, unit_mul_unit, unit_mul_unit]
  calc avg T T' z = avg T T' z * ∑ l, ∑ s, unit e l s s := by rw [sum_unit, mul_one]
    _ = 1 := by simp only [mul_sum, key]; exact sum_unit e

end Split

end MathlibExt.SymmetricCasimir
