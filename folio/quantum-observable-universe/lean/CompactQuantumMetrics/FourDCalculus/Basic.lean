import CompactQuantumMetrics.OqSU2ModularNakayama
import Mathlib.Algebra.Module.Pi
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset

set_option autoImplicit false

/-!
# Left-invariant one-forms of the four-dimensional calculus on `O_q(SL_2)`

`R` is a commutative ring, `q` a unit, `A = O_q(SL_2)` with matrix coefficients `u i j`. The free
module on an index type `I` is `I → R`; `I × J` indexes the tensor product.

* `Corep I`: matrix coefficients `U i' i : A` of a coaction `e_i ↦ ∑ e_i' ⊗ U i' i`;
  `coE` is the fundamental one, `coT` the tensor product.
* `Act I`: a right action of the generators, `v ◁ u i j`. `actP`, `actM` are the two actions on
  the fundamental module read off from the crossing `cr = q + cup cap` and from its inverse
  `cri = q⁻¹ + cup cap` by `v ⊗ e_j ↦ ∑ e_i ⊗ (v ◁ u i j)`; `actT` is the tensor product,
  `(x ⊗ y) ◁ u i j = ∑ k, (x ◁ u i k) ⊗ (y ◁ u k j)`.
* `V = E₊ ⊗ E₋`: the left-invariant one-forms. `IsHom` says that a linear map commutes with the
  action and with the coaction, i.e. is the left-invariant part of a morphism of bicovariant
  bimodules.
* `sig`: Woronowicz's braiding `σ (v ⊗ w) = ∑ w₀ ⊗ (v ◁ w₁)`.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R]

/-- One strand, with basis `e₀, e₁` written `𝟎, 𝟏`. -/
abbrev E := Bool
/-- Two strands. -/
abbrev P := E × E

scoped notation "𝟎" => false
scoped notation "𝟏" => true

/-- Tensor product of linear maps between free modules. -/
def tmap {I J I' J' : Type*} (S : (I → R) →ₗ[R] (I' → R)) (T : (J → R) →ₗ[R] (J' → R)) :
    (I × J → R) →ₗ[R] (I' × J' → R) where
  toFun t := fun x => S (fun i => T (fun j => t (i, j)) x.2) x.1
  map_add' s t := by
    funext x
    have : (fun i => T (fun j => (s + t) (i, j)) x.2) =
        (fun i => T (fun j => s (i, j)) x.2) + fun i => T (fun j => t (i, j)) x.2 := by
      funext i
      have h : (fun j => (s + t) (i, j)) = (fun j => s (i, j)) + fun j => t (i, j) := rfl
      rw [h, map_add]; rfl
    simp only [this, map_add]; rfl
  map_smul' c t := by
    funext x
    have : (fun i => T (fun j => (c • t) (i, j)) x.2) =
        c • (fun i => T (fun j => t (i, j)) x.2) := by
      funext i
      have h : (fun j => (c • t) (i, j)) = c • fun j => t (i, j) := rfl
      rw [h, map_smul]; rfl
    simp only [this, map_smul]; rfl

theorem tmap_apply {I J I' J' : Type*} (S : (I → R) →ₗ[R] (I' → R))
    (T : (J → R) →ₗ[R] (J' → R)) (t : I × J → R) (x : I' × J') :
    tmap S T t x = S (fun i => T (fun j => t (i, j)) x.2) x.1 := rfl

variable (q : Rˣ)

/-- The invariant vector `e₀ ⊗ e₁ − q e₁ ⊗ e₀`. -/
def cup : P → R
  | (𝟎, 𝟏) => 1
  | (𝟏, 𝟎) => -(q : R)
  | _ => 0

/-- The invariant form, normalised by `(cap ⊗ 1)(1 ⊗ cup) = 1`. -/
def cap : (P → R) →ₗ[R] R where
  toFun t := t (𝟏, 𝟎) - ((q⁻¹ : Rˣ) : R) * t (𝟎, 𝟏)
  map_add' s t := by simp only [Pi.add_apply]; ring
  map_smul' c t := by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cap_apply (t : P → R) : cap q t = t (𝟏, 𝟎) - ((q⁻¹ : Rˣ) : R) * t (𝟎, 𝟏) := rfl

/-- `a + cup cap` on two strands. -/
def crA (a : R) : (P → R) →ₗ[R] (P → R) := a • LinearMap.id + (cap q).smulRight (cup q)

theorem crA_apply (a : R) (t : P → R) (x : P) :
    crA q a t x = a * t x + (t (𝟏, 𝟎) - ((q⁻¹ : Rˣ) : R) * t (𝟎, 𝟏)) * cup q x := by
  simp [crA, cap_apply]

/-- The crossing and its inverse. -/
def cr : (P → R) →ₗ[R] (P → R) := crA q (q : R)
def cri : (P → R) →ₗ[R] (P → R) := crA q ((q⁻¹ : Rˣ) : R)

/-! ### Coactions and actions -/

/-- Matrix coefficients of a coaction of `O_q(SL_2)` on the free module on `I`. -/
abbrev Corep (I : Type*) := I → I → OqSU2 R q
/-- Operators `v ↦ v ◁ u i j` on the free module on `I`. -/
abbrev Act (R : Type*) [CommRing R] (I : Type*) := E → E → ((I → R) →ₗ[R] (I → R))

/-- The generators `u i j`. -/
noncomputable def u : Corep q E
  | 𝟎, 𝟎 => α q
  | 𝟎, 𝟏 => β q
  | 𝟏, 𝟎 => γ q
  | 𝟏, 𝟏 => δ q

noncomputable def coT {I J : Type*} (U : Corep q I) (W : Corep q J) : Corep q (I × J) :=
  fun x y => U x.1 y.1 * W x.2 y.2

/-- The action read off from `v ⊗ e_j ↦ ∑ e_i ⊗ (v ◁ u i j)`. -/
def actC (c : (P → R) →ₗ[R] (P → R)) : Act R E := fun i j =>
  { toFun := fun v k => c (fun x => if x.2 = j then v x.1 else 0) (i, k)
    map_add' := fun v w => by
      funext k
      have : (fun x : P => if x.2 = j then (v + w) x.1 else 0) =
        (fun x : P => if x.2 = j then v x.1 else 0) + fun x : P => if x.2 = j then w x.1 else 0 := by
        funext x; by_cases h : x.2 = j <;> simp [h]
      simp only [this, map_add]; rfl
    map_smul' := fun a v => by
      funext k
      have : (fun x : P => if x.2 = j then (a • v) x.1 else 0) =
        a • (fun x : P => if x.2 = j then v x.1 else 0) := by
        funext x; by_cases h : x.2 = j <;> simp [h]
      simp only [this, map_smul]; rfl }

theorem actC_apply (c : (P → R) →ₗ[R] (P → R)) (i j k : E) (v : E → R) :
    actC c i j v k = c (fun x => if x.2 = j then v x.1 else 0) (i, k) := rfl

def actT {I J : Type*} (a : Act R I) (b : Act R J) : Act R (I × J) := fun i j =>
  ∑ k : E, tmap (a i k) (b k j)

theorem actT_apply {I J : Type*} (a : Act R I) (b : Act R J) (i j : E) (t : I × J → R)
    (x : I × J) : actT a b i j t x = tmap (a i 𝟎) (b 𝟎 j) t x + tmap (a i 𝟏) (b 𝟏 j) t x := by
  simp [actT, add_comm]

/-- The space of left-invariant one-forms. -/
abbrev V := P
def actV : Act R V := actT (actC (cr q)) (actC (cri q))
noncomputable def coV : Corep q V := coT q (u q) (u q)

/-- Basis vectors of a free module. -/
def sg {I : Type*} [DecidableEq I] (k : I) : I → R := fun x => if x = k then 1 else 0

@[simp] theorem sg_self {I : Type*} [DecidableEq I] (k : I) : (sg k : I → R) k = 1 := by simp [sg]
theorem sg_ne {I : Type*} [DecidableEq I] {k x : I} (h : x ≠ k) : (sg k : I → R) x = 0 := by
  simp [sg, h]

/-- `T` is a map of comodules. -/
def IsColin {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]
    (U : Corep q I) (W : Corep q J) (T : (I → R) →ₗ[R] (J → R)) : Prop :=
  ∀ (y : J) (x : I), ∑ x', T (sg x') y • U x' x = ∑ y', T (sg x) y' • W y y'

/-- Left-invariant part of a morphism of bicovariant bimodules. -/
structure IsHom {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]
    (a : Act R I) (U : Corep q I) (b : Act R J) (W : Corep q J)
    (T : (I → R) →ₗ[R] (J → R)) : Prop where
  act : ∀ i j v, T (a i j v) = b i j (T v)
  coact : IsColin q U W T

/-- Woronowicz's braiding `σ (v ⊗ w) = ∑ w₀ ⊗ (v ◁ w₁)`. -/
def sig : (V × V → R) →ₗ[R] (V × V → R) where
  toFun t := fun x => ∑ j : V, actV q x.1.2 j.2 (actV q x.1.1 j.1 (fun v => t (v, j))) x.2
  map_add' s t := by
    funext x
    simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    have : (fun v => s (v, j) + t (v, j)) = (fun v => s (v, j)) + fun v => t (v, j) := rfl
    rw [this, map_add, map_add]; rfl
  map_smul' c t := by
    funext x
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have : (fun v => c * t (v, j)) = c • fun v => t (v, j) := rfl
    rw [this, map_smul, map_smul]; rfl

theorem sig_apply (t : V × V → R) (x : V × V) : sig q t x =
    ∑ j : V, actV q x.1.2 j.2 (actV q x.1.1 j.1 (fun v => t (v, j))) x.2 := rfl

/-! ### Tables of the action on one-forms -/

section Tables
variable (v : V → R)
local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- The operators `v ↦ v ◁ u i j` on one-forms, entry by entry. -/
theorem actV_apply (i j : E) (k : V) : actV q i j v k =
    match i, j, k with
    | 𝟎, 𝟎, (𝟎, 𝟎) => v (𝟎, 𝟎)
    | 𝟎, 𝟎, (𝟎, 𝟏) => q * v (𝟎, 𝟏)
    | 𝟎, 𝟎, (𝟏, 𝟎) => p * v (𝟏, 𝟎) - (q - p) ^ 2 * v (𝟎, 𝟏)
    | 𝟎, 𝟎, (𝟏, 𝟏) => v (𝟏, 𝟏)
    | 𝟎, 𝟏, (𝟎, _) => 0
    | 𝟎, 𝟏, (𝟏, 𝟎) => (q - p) * v (𝟎, 𝟎)
    | 𝟎, 𝟏, (𝟏, 𝟏) => p * (q - p) * v (𝟎, 𝟏)
    | 𝟏, 𝟎, (_, 𝟏) => 0
    | 𝟏, 𝟎, (𝟎, 𝟎) => -(q - p) * v (𝟎, 𝟏)
    | 𝟏, 𝟎, (𝟏, 𝟎) => -q * (q - p) * v (𝟏, 𝟏)
    | 𝟏, 𝟏, (𝟎, 𝟎) => v (𝟎, 𝟎)
    | 𝟏, 𝟏, (𝟎, 𝟏) => p * v (𝟎, 𝟏)
    | 𝟏, 𝟏, (𝟏, 𝟎) => q * v (𝟏, 𝟎)
    | 𝟏, 𝟏, (𝟏, 𝟏) => v (𝟏, 𝟏) := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨k1, k2⟩ := k
  cases i <;> cases j <;> cases k1 <;> cases k2 <;>
    simp [actV, actT_apply, tmap_apply, actC_apply, cr, cri, crA_apply, cup] <;> grind

end Tables

end QOU.FourDCalculus
