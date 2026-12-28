import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic

/-!
# `SU(2) × SU(2)` in `SU(4)`

A state with two two-valued labels is a function `ψ (s, t)` on `Fin 2 × Fin 2`. A linear map `f`
of `Fin 2 → R` acts on the first label, a linear map `g` on the second, and `kron f g` does both:
it is the tensor product `f ⊗ g` on functions of two labels.

* `SU R ι`: the linear maps of `ι → R` of determinant one that preserve `∑ i, star (x i) * y i`.
* `kron_mem_SU`: over a commutative star ring, `kron` maps `SU(2) × SU(2)` to `SU(4)`.
* `kron_mul`: `kron` respects products.
* `kron_eq_one_iff`: over a domain and for determinant one, `kron f g = 1` only for `f = g = ±1`.
* `cycle`: the linear map that fixes one basis state and permutes the other three in a cycle.
  It lies in `SU(4)` (`cycle_mem_SU`) and is not of the form `kron f g` (`cycle_ne_kron`).
-/

set_option autoImplicit false

namespace MathlibExt.KroneckerSLTwo

/-- The linear maps of `ι → R` that preserve `∑ i, star (x i) * y i` and have determinant one. -/
def SU (R ι : Type*) [CommRing R] [StarRing R] [Fintype ι] : Set (Module.End R (ι → R)) :=
  {f | (∀ x y, ∑ i, star (f x i) * f y i = ∑ i, star (x i) * y i) ∧ LinearMap.det f = 1}

section Ring

variable {R : Type*} [CommRing R]

/-- `f` acting on the first label. -/
def left (f : Module.End R (Fin 2 → R)) : Module.End R (Fin 2 × Fin 2 → R) where
  toFun ψ p := f (fun s => ψ (s, p.2)) p.1
  map_add' ψ φ := by ext p; exact congrFun (f.map_add (fun s => ψ (s, p.2)) fun s => φ (s, p.2)) p.1
  map_smul' c ψ := by ext p; exact congrFun (f.map_smul c fun s => ψ (s, p.2)) p.1

/-- Exchange of the two labels. -/
def flip : (Fin 2 × Fin 2 → R) ≃ₗ[R] (Fin 2 × Fin 2 → R) :=
  LinearEquiv.funCongrLeft R R (Equiv.prodComm (Fin 2) (Fin 2))

/-- `g` acting on the second label. -/
def right (g : Module.End R (Fin 2 → R)) : Module.End R (Fin 2 × Fin 2 → R) where
  toFun ψ p := g (fun t => ψ (p.1, t)) p.2
  map_add' ψ φ := by ext p; exact congrFun (g.map_add (fun t => ψ (p.1, t)) fun t => φ (p.1, t)) p.2
  map_smul' c ψ := by ext p; exact congrFun (g.map_smul c fun t => ψ (p.1, t)) p.2

/-- `f` on the first label and `g` on the second: the tensor product `f ⊗ g`. -/
def kron (f g : Module.End R (Fin 2 → R)) : Module.End R (Fin 2 × Fin 2 → R) := left f * right g

theorem left_mul (f f' : Module.End R (Fin 2 → R)) : left (f * f') = left f * left f' := rfl

theorem right_mul (g g' : Module.End R (Fin 2 → R)) : right (g * g') = right g * right g' := rfl

/-- Maps on different labels commute. -/
theorem left_right_comm (f g : Module.End R (Fin 2 → R)) : left f * right g = right g * left f := by
  refine LinearMap.ext fun ψ => funext fun p => ?_
  have hf : ∀ (x : Fin 2 → R) i, f x i = ∑ k, x k * f (Pi.single k 1) i := fun x i => by
    conv_lhs => rw [pi_eq_sum_univ' x, map_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul]; rfl
  have hg : (fun t => f (fun s => ψ (s, t)) p.1)
      = ∑ k, f (Pi.single k 1) p.1 • fun t => ψ (k, t) := by
    ext t; rw [hf, Finset.sum_apply]
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _
  change f (fun s => g (fun t => ψ (s, t)) p.2) p.1 = g (fun t => f (fun s => ψ (s, t)) p.1) p.2
  rw [hf, hg, map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_smul]; exact mul_comm _ _

/-- The product rule `(f ⊗ g)(f' ⊗ g') = ff' ⊗ gg'`. -/
theorem kron_mul (f f' g g' : Module.End R (Fin 2 → R)) :
    kron (f * f') (g * g') = kron f g * kron f' g' := by
  unfold kron
  rw [left_mul, right_mul, mul_assoc, mul_assoc, ← mul_assoc (left f'), left_right_comm f' g,
    mul_assoc]

theorem det_right (g : Module.End R (Fin 2 → R)) :
    LinearMap.det (right g) = LinearMap.det g * LinearMap.det g := by
  have h := LinearMap.det_conj (right g) (LinearEquiv.curry R R (Fin 2) (Fin 2))
  have hp := LinearMap.det_pi fun _ : Fin 2 => g
  rw [Fin.prod_univ_two] at hp
  exact h.symm.trans hp

theorem det_left (f : Module.End R (Fin 2 → R)) :
    LinearMap.det (left f) = LinearMap.det f * LinearMap.det f := by
  rw [← det_right, ← LinearMap.det_conj (right f) (flip (R := R))]; rfl

theorem kron_apply_mul (f g : Module.End R (Fin 2 → R)) (x y : Fin 2 → R) (i j : Fin 2) :
    kron f g (fun p => x p.1 * y p.2) (i, j) = f x i * g y j := by
  change f (fun s => g (x s • y) j) i = _
  have h : (fun s => g (x s • y) j) = g y j • x := by
    ext s; rw [map_smul]; exact mul_comm _ _
  rw [h, map_smul]; exact mul_comm _ _

end Ring

section Star

variable {R : Type*} [CommRing R] [StarRing R]

/-- `f ⊗ g` lies in `SU(4)` for `f, g ∈ SU(2)`. -/
theorem kron_mem_SU {f g : Module.End R (Fin 2 → R)} (hf : f ∈ SU R (Fin 2))
    (hg : g ∈ SU R (Fin 2)) : kron f g ∈ SU R (Fin 2 × Fin 2) := by
  refine ⟨fun x y => ?_, by rw [kron, map_mul, det_left, det_right, hf.2, hg.2]; simp⟩
  have hl : ∀ x y : Fin 2 × Fin 2 → R,
      ∑ p, star (left f x p) * left f y p = ∑ p, star (x p) * y p := fun x y => by
    rw [Fintype.sum_prod_type_right, Fintype.sum_prod_type_right]
    exact Finset.sum_congr rfl fun t _ => hf.1 (fun s => x (s, t)) fun s => y (s, t)
  have hr : ∑ p, star (right g x p) * right g y p = ∑ p, star (x p) * y p := by
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
    exact Finset.sum_congr rfl fun s _ => hg.1 (fun t => x (s, t)) fun t => y (s, t)
  exact (hl _ _).trans hr

end Star

section Domain

variable {R : Type*} [CommRing R]

/-- The basis state with labels `k, l`. -/
theorem single_mul (k l : Fin 2) : (fun p : Fin 2 × Fin 2 =>
    (Pi.single k 1 : Fin 2 → R) p.1 * (Pi.single l 1 : Fin 2 → R) p.2) = Pi.single (k, l) 1 := by
  ext ⟨i, j⟩
  fin_cases k <;> fin_cases l <;> fin_cases i <;> fin_cases j <;> simp

theorem kron_single (f g : Module.End R (Fin 2 → R)) (i j k l : Fin 2) :
    f (Pi.single k 1) i * g (Pi.single l 1) j = kron f g (Pi.single (k, l) 1) (i, j) := by
  rw [← single_mul, kron_apply_mul]

/-- A linear map with vanishing off-diagonal and equal diagonal entries is a scalar. -/
theorem eq_smul_one {f : Module.End R (Fin 2 → R)} (h01 : f (Pi.single 1 1) 0 = 0)
    (h10 : f (Pi.single 0 1) 1 = 0) (h11 : f (Pi.single 1 1) 1 = f (Pi.single 0 1) 0) :
    f = f (Pi.single 0 1) 0 • (1 : Module.End R (Fin 2 → R)) := by
  refine LinearMap.pi_ext' fun k => LinearMap.ext_ring (funext fun i => ?_)
  fin_cases k <;> fin_cases i <;> simp [h01, h10, h11]

variable [IsDomain R]

/-- **`f ⊗ g = 1` with `det f = 1` only for `f = g = 1` or `f = g = -1`.** -/
theorem kron_eq_one_iff {f g : Module.End R (Fin 2 → R)} (hf : LinearMap.det f = 1) :
    kron f g = 1 ↔ (f = 1 ∧ g = 1) ∨ (f = -1 ∧ g = -1) := by
  constructor
  · intro h
    have e : ∀ i j k l, f (Pi.single k 1) i * g (Pi.single l 1) j
        = (Pi.single (k, l) 1 : Fin 2 × Fin 2 → R) (i, j) :=
      fun i j k l => by rw [kron_single, h]; rfl
    have h00 := e 0 0 0 0
    have h01 := e 0 1 0 1
    have h10 := e 1 0 1 0
    have b01 := e 0 0 0 1
    have b10 := e 0 1 0 0
    have a01 := e 0 0 1 0
    have a10 := e 1 0 0 0
    rw [Pi.single_eq_same] at h00 h01 h10
    rw [Pi.single_eq_of_ne (by decide)] at b01 b10 a01 a10
    have ha := left_ne_zero_of_mul_eq_one h00
    have hb := right_ne_zero_of_mul_eq_one h00
    have hF := eq_smul_one ((mul_eq_zero.mp a01).resolve_right hb) ((mul_eq_zero.mp a10).resolve_right hb)
      (mul_right_cancel₀ hb (h10.trans h00.symm))
    have hG := eq_smul_one ((mul_eq_zero.mp b01).resolve_left ha) ((mul_eq_zero.mp b10).resolve_left ha)
      (mul_left_cancel₀ ha (h01.trans h00.symm))
    rw [hF, LinearMap.det_smul, map_one, mul_one, Module.finrank_fin_fun, sq] at hf
    rcases mul_self_eq_one_iff.mp hf with h1 | h1
    · rw [h1, one_mul] at h00
      exact Or.inl ⟨by rw [hF, h1, one_smul], by rw [hG, h00, one_smul]⟩
    · have h2 : g (Pi.single 0 1) 0 = -1 := by rw [h1] at h00; linear_combination -h00
      exact Or.inr ⟨by rw [hF, h1]; ext; simp, by rw [hG, h2]; ext; simp⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact LinearMap.ext fun ψ => funext fun p => neg_neg (ψ p)

end Domain

/-- The permutation of the four states that fixes `(0,0)` and sends
`(0,1) → (1,0) → (1,1) → (0,1)`. -/
def cyc : Equiv.Perm (Fin 2 × Fin 2) :=
  Equiv.swap (0, 1) (1, 0) * Equiv.swap (1, 0) (1, 1)

/-- The linear map `ψ ↦ ψ ∘ cyc`. -/
def cycle (R : Type*) [CommRing R] : Module.End R (Fin 2 × Fin 2 → R) := LinearMap.funLeft R R cyc

/-- A three-cycle is `(ab)²` for two transpositions `a, b`, so its determinant is
`det(a²) det(b²) = 1`. -/
theorem det_cycle (R : Type*) [CommRing R] : LinearMap.det (cycle R) = 1 := by
  let S (a b : Fin 2 × Fin 2) : Module.End R (Fin 2 × Fin 2 → R) :=
    LinearMap.funLeft R R (Equiv.swap a b)
  have hS : ∀ a b, S a b * S a b = 1 := fun a b =>
    LinearMap.ext fun ψ => funext fun p => congrArg ψ (Equiv.swap_apply_self a b p)
  have hd : ∀ a b, LinearMap.det (S a b) * LinearMap.det (S a b) = 1 := fun a b => by
    rw [← map_mul, hS, map_one]
  have hc : cycle R = S (0, 1) (1, 0) * S (1, 0) (1, 1) * (S (0, 1) (1, 0) * S (1, 0) (1, 1)) := by
    refine LinearMap.ext fun ψ => funext fun p => congrArg ψ ?_
    revert p; decide
  rw [hc, map_mul, map_mul]
  linear_combination LinearMap.det (S (1, 0) (1, 1)) * LinearMap.det (S (1, 0) (1, 1))
    * hd (0, 1) (1, 0) + hd (1, 0) (1, 1)

theorem cycle_mem_SU (R : Type*) [CommRing R] [StarRing R] : cycle R ∈ SU R (Fin 2 × Fin 2) :=
  ⟨fun x y => Equiv.sum_comp cyc fun p => star (x p) * y p, det_cycle R⟩

/-- **The map `cycle` is not a tensor product.** -/
theorem cycle_ne_kron {R : Type*} [CommRing R] [IsDomain R] (f g : Module.End R (Fin 2 → R)) :
    kron f g ≠ cycle R := by
  intro h
  have e : ∀ i j k l, f (Pi.single k 1) i * g (Pi.single l 1) j
      = (Pi.single (k, l) 1 : Fin 2 × Fin 2 → R) (cyc (i, j)) :=
    fun i j k l => by rw [kron_single, h]; rfl
  have h1 := e 0 0 0 0
  have h2 := e 0 1 1 0
  have h3 := e 0 1 0 0
  rw [show cyc (0, 0) = (0, 0) by decide, Pi.single_eq_same] at h1
  rw [show cyc (0, 1) = (1, 0) by decide, Pi.single_eq_same] at h2
  rw [show cyc (0, 1) = (1, 0) by decide, Pi.single_eq_of_ne (by decide)] at h3
  exact (mul_ne_zero (left_ne_zero_of_mul_eq_one h1) (right_ne_zero_of_mul_eq_one h2)) h3

/-- **`SU(2) × SU(2)` in `SU(4)`.** `R` is a domain with an involution, for example `ℂ`.

1. `(f, g) ↦ f ⊗ g` maps `SU(2) × SU(2)` to `SU(4)` and respects products.
2. `f ⊗ g = 1` only for `(f, g) = (1, 1)` and `(-1, -1)`.
3. Not every element of `SU(4)` is of this form. -/
-- Ref: [leitner2026] prop:spin-isospin-group-in-su4
theorem su2_su2_in_su4 (R : Type*) [CommRing R] [IsDomain R] [StarRing R] :
    (∀ f ∈ SU R (Fin 2), ∀ g ∈ SU R (Fin 2), kron f g ∈ SU R (Fin 2 × Fin 2)) ∧
    (∀ f f' g g' : Module.End R (Fin 2 → R), kron (f * f') (g * g') = kron f g * kron f' g') ∧
    (∀ f ∈ SU R (Fin 2), ∀ g ∈ SU R (Fin 2),
      kron f g = 1 ↔ (f = 1 ∧ g = 1) ∨ (f = -1 ∧ g = -1)) ∧
    ∃ U ∈ SU R (Fin 2 × Fin 2), ∀ f g : Module.End R (Fin 2 → R), kron f g ≠ U :=
  ⟨fun _ hf _ hg => kron_mem_SU hf hg, kron_mul, fun _ hf _ _ => kron_eq_one_iff hf.2,
    cycle R, cycle_mem_SU R, cycle_ne_kron⟩

end MathlibExt.KroneckerSLTwo
