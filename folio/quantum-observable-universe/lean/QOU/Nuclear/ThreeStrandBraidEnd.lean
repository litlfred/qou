import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The braiding on three strands as module endomorphisms

The standard `U_q(sl₂)` braiding `Ř` on `V ⊗ V`, `V` free of rank two, and its two placements
`T₁ = Ř ⊗ 1`, `T₂ = 1 ⊗ Ř` on `V ⊗ V ⊗ V`, as elements of `Module.End`, with no coordinate matrix.

* `V ⊗ V` is realised as the function module `ι × ι → R` and `V ⊗ V ⊗ V` as `ι × ι × ι → R`.
* `slot12`, `slot23` place an endomorphism of `ι × ι → R` on the first two, respectively the last
  two, tensor factors.  Both are ring homomorphisms that commute with scalars (`slot12_mul`,
  `slot12_one`, `slot12_add`, `slot12_smul`, and the same for `slot23`), so every polynomial
  identity of an endomorphism passes to both placements without a computation on `V ⊗ V ⊗ V`.
* `braidEnd x y` is `Ř` with `x` in the place of `q` and `y` of `q⁻¹`: it scales the two symmetric
  basis vectors by `x`, exchanges the two mixed ones, and adds `(x - y)` on the one in the order
  `(1, 0)`.  It satisfies the Hecke relation `Ř² = (x - y) Ř + 1` when `x * y = 1`
  (`braidEnd_sq`), hence so do `T₁` and `T₂` (`T1End_sq`, `T2End_sq`).

Everything is over a commutative ring; `x * y = 1` is the only hypothesis, used only for the Hecke
relation.

-- Ref: jimbo1986 (Lett. Math. Phys. 11, 247–252), the R-matrix of the vector representation
-/

set_option autoImplicit false

namespace QOU.Nuclear.ThreeStrand

variable {R : Type*} [CommRing R] {ι : Type*}

/-- Place an endomorphism of `ι × ι → R` on the first two factors of `ι × ι × ι → R`. -/
def slot12 (g : Module.End R (ι × ι → R)) : Module.End R (ι × ι × ι → R) where
  toFun f := fun t => g (fun p => f (p.1, p.2, t.2.2)) (t.1, t.2.1)
  map_add' f f' := by
    funext t
    exact congrFun (map_add g (fun p => f (p.1, p.2, t.2.2)) (fun p => f' (p.1, p.2, t.2.2))) _
  map_smul' c f := by
    funext t
    exact congrFun (map_smul g c (fun p => f (p.1, p.2, t.2.2))) _

/-- Place an endomorphism of `ι × ι → R` on the last two factors of `ι × ι × ι → R`. -/
def slot23 (g : Module.End R (ι × ι → R)) : Module.End R (ι × ι × ι → R) where
  toFun f := fun t => g (fun p => f (t.1, p.1, p.2)) (t.2.1, t.2.2)
  map_add' f f' := by
    funext t
    exact congrFun (map_add g (fun p => f (t.1, p.1, p.2)) (fun p => f' (t.1, p.1, p.2))) _
  map_smul' c f := by
    funext t
    exact congrFun (map_smul g c (fun p => f (t.1, p.1, p.2))) _

@[simp] theorem slot12_apply (g : Module.End R (ι × ι → R)) (f : ι × ι × ι → R) (t : ι × ι × ι) :
    slot12 g f t = g (fun p => f (p.1, p.2, t.2.2)) (t.1, t.2.1) := rfl

@[simp] theorem slot23_apply (g : Module.End R (ι × ι → R)) (f : ι × ι × ι → R) (t : ι × ι × ι) :
    slot23 g f t = g (fun p => f (t.1, p.1, p.2)) (t.2.1, t.2.2) := rfl

theorem slot12_one : slot12 (1 : Module.End R (ι × ι → R)) = 1 := by
  ext f t; rfl

theorem slot23_one : slot23 (1 : Module.End R (ι × ι → R)) = 1 := by
  ext f t; rfl

theorem slot12_mul (g h : Module.End R (ι × ι → R)) : slot12 (g * h) = slot12 g * slot12 h := by
  ext f t; rfl

theorem slot23_mul (g h : Module.End R (ι × ι → R)) : slot23 (g * h) = slot23 g * slot23 h := by
  ext f t; rfl

theorem slot12_add (g h : Module.End R (ι × ι → R)) : slot12 (g + h) = slot12 g + slot12 h := by
  ext f t; rfl

theorem slot23_add (g h : Module.End R (ι × ι → R)) : slot23 (g + h) = slot23 g + slot23 h := by
  ext f t; rfl

theorem slot12_smul (c : R) (g : Module.End R (ι × ι → R)) : slot12 (c • g) = c • slot12 g := by
  ext f t; rfl

theorem slot23_smul (c : R) (g : Module.End R (ι × ι → R)) : slot23 (c • g) = c • slot23 g := by
  ext f t; rfl

/-- **The braiding `Ř` on `V ⊗ V`**, `V` of rank two, with `x` for `q` and `y` for `q⁻¹`. -/
def braidEnd (x y : R) : Module.End R (Fin 2 × Fin 2 → R) where
  toFun f := fun p =>
    if p.1 = p.2 then x * f p
    else f (p.2, p.1) + (if p.1 = 1 then (x - y) * f p else 0)
  map_add' f f' := by
    funext p
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' c f := by
    funext p
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

theorem braidEnd_apply (x y : R) (f : Fin 2 × Fin 2 → R) (p : Fin 2 × Fin 2) :
    braidEnd x y f p =
      if p.1 = p.2 then x * f p
      else f (p.2, p.1) + (if p.1 = 1 then (x - y) * f p else 0) := rfl

/-- **Hecke relation for `Ř`:** `Ř² = (x - y) Ř + 1`. -/
theorem braidEnd_sq {x y : R} (hxy : x * y = 1) :
    braidEnd x y * braidEnd x y = (x - y) • braidEnd x y + 1 := by
  ext f p
  obtain ⟨i, j⟩ := p
  fin_cases i <;> fin_cases j <;>
    simp [braidEnd_apply] <;>
    first
      | linear_combination (f (0, 0)) * hxy
      | linear_combination (f (1, 1)) * hxy
      | ring

/-- `T₁ = Ř ⊗ 1` on three strands. -/
def T1End (x y : R) : Module.End R (Fin 2 × Fin 2 × Fin 2 → R) := slot12 (braidEnd x y)

/-- `T₂ = 1 ⊗ Ř` on three strands. -/
def T2End (x y : R) : Module.End R (Fin 2 × Fin 2 × Fin 2 → R) := slot23 (braidEnd x y)

/-- **Hecke relation for `T₁`**, from that of `Ř` and the functoriality of `slot12`. -/
theorem T1End_sq {x y : R} (hxy : x * y = 1) :
    T1End x y * T1End x y = (x - y) • T1End x y + 1 := by
  rw [T1End, ← slot12_mul, braidEnd_sq hxy, slot12_add, slot12_smul, slot12_one]

/-- **Hecke relation for `T₂`**, from that of `Ř` and the functoriality of `slot23`. -/
theorem T2End_sq {x y : R} (hxy : x * y = 1) :
    T2End x y * T2End x y = (x - y) • T2End x y + 1 := by
  rw [T2End, ← slot23_mul, braidEnd_sq hxy, slot23_add, slot23_smul, slot23_one]

end QOU.Nuclear.ThreeStrand
