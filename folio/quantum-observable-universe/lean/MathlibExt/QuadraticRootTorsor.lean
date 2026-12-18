/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Ring.Idempotent
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The roots of `u² + δu + 1` as a torsor under the idempotents

Let `R` be a commutative ring and `δ ∈ R` with `δ² − 4` a unit. Then `R[q]/(q² + δq + 1)` is a
finite étale `R`-algebra of rank 2, and its `R`-points (the roots of `u² + δu + 1` in `R`) are a
torsor, when non-empty, under the constant group `ℤ/2` over `Spec R`. The `R`-points of that
constant group are the locally constant functions `Spec R → ℤ/2`, i.e. the idempotents of `R`
(Mathlib: `PrimeSpectrum.isIdempotentElemEquivClopens`), with the symmetric-difference law
`e ⊕ f = e + f − 2ef`. This file proves the torsor statement directly, over any commutative ring,
with no `½`, no field and no connectedness hypothesis:

* `IdemGroup R`: idempotents of `R` under `e ⊕ f = e + f − 2ef`, written multiplicatively (unit
  `0`, every element its own inverse); `IdemGroup.map` is functorial in ring maps.
* `QuadRoot δ`: the roots of `u² + δu + 1`.
* `e • u = u − e(2u + δ)`: on the locus `e = 1` this is the swap `u ↦ −u − δ` (the other root,
  `u⁻¹`), on `e = 0` it is the identity (`MulAction`, `smul_val`, `swap_smul_val`).
* `existsUnique_smul_eq`: **if `δ² − 4` is a unit, any two roots differ by exactly one
  idempotent.** The idempotent is `e = (u − v)(2u + δ)/(δ² − 4)`, using `(2u + δ)² = δ² − 4`.
* `QuadRoot.map_smul`: the action is natural in ring maps.
* Over a ring whose only idempotents are `0` and `1` (for instance a domain) the group has two
  elements and the action is `u ↦ u` or the swap (`IdemGroup.eq_one_or_eq_swap`), recovering the
  familiar "two roots, interchanged by `u ↦ −u − δ`".

Sorry-free, generic `CommRing`, no empirical input.

TODO upstream: `Mathlib.RingTheory.Etale.*` — the points of a quadratic étale algebra as a torsor
under the constant group `ℤ/2`; the group `IdemGroup` near `Mathlib.Algebra.Ring.Idempotent`.

## Sources

SGA 1, Exp. I (finite étale covers); Milne, *Étale Cohomology* (1980), I.3 and III.4 (torsors
under finite constant groups); Knus, *Quadratic and Hermitian Forms over Rings* (1991), III.4
(quadratic étale algebras and their discriminant).
-/

-- Ref: [milne2013] §11, torsors under a finite constant group scheme

set_option autoImplicit false

namespace MathlibExt.QuadraticRootTorsor

variable {R S : Type*} [CommRing R] [CommRing S]

/-! ### The group of idempotents -/

/-- The idempotents of `R`, a group under `e ⊕ f = e + f − 2ef` written multiplicatively: the
`R`-points of the constant group `ℤ/2` (locally constant `ℤ/2`-valued functions on `Spec R`). -/
@[ext]
structure IdemGroup (R : Type*) [CommRing R] where
  /-- The idempotent. -/
  val : R
  /-- It is idempotent. -/
  prop : IsIdempotentElem val

namespace IdemGroup

theorem isIdempotentElem_symmDiff {e f : R} (he : IsIdempotentElem e) (hf : IsIdempotentElem f) :
    IsIdempotentElem (e + f - 2 * e * f) := by
  unfold IsIdempotentElem at *
  linear_combination he + (1 + 4 * e ^ 2 - 4 * e) * hf

instance : Mul (IdemGroup R) := ⟨fun e f => ⟨e.val + f.val - 2 * e.val * f.val,
  isIdempotentElem_symmDiff e.prop f.prop⟩⟩
instance : One (IdemGroup R) := ⟨⟨0, IsIdempotentElem.zero⟩⟩
instance : Inv (IdemGroup R) := ⟨fun e => e⟩

@[simp] theorem mul_val (e f : IdemGroup R) : (e * f).val = e.val + f.val - 2 * e.val * f.val :=
  rfl
@[simp] theorem one_val : (1 : IdemGroup R).val = 0 := rfl
@[simp] theorem inv_val (e : IdemGroup R) : e⁻¹.val = e.val := rfl

instance : CommGroup (IdemGroup R) where
  mul_assoc e f g := by ext; simp only [mul_val]; ring
  one_mul e := by ext; simp
  mul_one e := by ext; simp
  inv_mul_cancel e := by
    ext
    have he : e.val * e.val = e.val := e.prop
    simp only [mul_val, inv_val, one_val]
    linear_combination (-2) * he
  mul_comm e f := by ext; simp only [mul_val]; ring

/-- The swap: the idempotent `1`, the nontrivial element of `ℤ/2`. -/
def swap : IdemGroup R := ⟨1, IsIdempotentElem.one⟩

@[simp] theorem swap_val : (swap : IdemGroup R).val = 1 := rfl

/-- Functoriality in ring maps. -/
def map (φ : R →+* S) : IdemGroup R →* IdemGroup S where
  toFun e := ⟨φ e.val, e.prop.map φ⟩
  map_one' := by ext; simp
  map_mul' e f := by ext; simp [map_ofNat]

@[simp] theorem map_val (φ : R →+* S) (e : IdemGroup R) : (map φ e).val = φ e.val := rfl

theorem map_id (e : IdemGroup R) : map (RingHom.id R) e = e := rfl

theorem map_comp {T : Type*} [CommRing T] (φ : R →+* S) (ψ : S →+* T) (e : IdemGroup R) :
    map (ψ.comp φ) e = map ψ (map φ e) := rfl

/-- If `0` and `1` are the only idempotents (e.g. over a domain), the group is `{1, swap}`. -/
theorem eq_one_or_eq_swap (h : ∀ e : R, IsIdempotentElem e → e = 0 ∨ e = 1) (e : IdemGroup R) :
    e = 1 ∨ e = swap := by
  rcases h e.val e.prop with h0 | h1
  · exact Or.inl (IdemGroup.ext h0)
  · exact Or.inr (IdemGroup.ext h1)

end IdemGroup

/-! ### The roots and the action -/

/-- The roots of `u² + δu + 1` in `R`: the `R`-points of `R[q]/(q² + δq + 1)`. -/
@[ext]
structure QuadRoot (δ : R) where
  /-- The root. -/
  val : R
  /-- It is a root. -/
  isRoot : val ^ 2 + δ * val + 1 = 0

namespace QuadRoot

variable {δ : R}

/-- The basic identity: `(2u + δ)² = δ² − 4` for a root `u`. -/
theorem sq_two_mul_add (u : QuadRoot δ) : (2 * u.val + δ) ^ 2 = δ ^ 2 - 4 := by
  linear_combination 4 * u.isRoot

/-- `e • u = u − e(2u + δ)`: the identity where `e = 0`, the swap `u ↦ −u − δ` where `e = 1`. -/
instance : SMul (IdemGroup R) (QuadRoot δ) where
  smul e u := ⟨u.val - e.val * (2 * u.val + δ), by
    have he : e.val * e.val = e.val := e.prop
    linear_combination u.isRoot + (2 * u.val + δ) ^ 2 * he⟩

@[simp] theorem smul_val (e : IdemGroup R) (u : QuadRoot δ) :
    (e • u).val = u.val - e.val * (2 * u.val + δ) := rfl

/-- The swap sends a root to the other root `−u − δ`. -/
theorem swap_smul_val (u : QuadRoot δ) : ((IdemGroup.swap : IdemGroup R) • u).val = -u.val - δ := by
  simp only [smul_val, IdemGroup.swap_val]; ring

instance : MulAction (IdemGroup R) (QuadRoot δ) where
  one_smul u := by ext; simp
  mul_smul e f u := by ext; simp only [smul_val, IdemGroup.mul_val]; ring

variable (hD : IsUnit (δ ^ 2 - 4))
include hD

/-- Where `δ² − 4` is a unit, `2u + δ` is a unit. -/
theorem isUnit_two_mul_add (u : QuadRoot δ) : IsUnit (2 * u.val + δ) := by
  have h : IsUnit ((2 * u.val + δ) * (2 * u.val + δ)) := by rw [← sq, sq_two_mul_add]; exact hD
  exact isUnit_of_mul_isUnit_left h

/-- The action is free. -/
theorem smul_injective (u : QuadRoot δ) : Function.Injective (fun e : IdemGroup R => e • u) := by
  intro e f hef
  have h := congrArg QuadRoot.val hef
  simp only [smul_val, sub_right_inj] at h
  exact IdemGroup.ext ((isUnit_two_mul_add hD u).mul_left_injective h)

/-- **Any two roots differ by exactly one idempotent.** With the free action, the non-empty set
of roots is a torsor under `IdemGroup R`. -/
theorem existsUnique_smul_eq (u v : QuadRoot δ) : ∃! e : IdemGroup R, e • u = v := by
  obtain ⟨D, hDu⟩ := hD
  set Dinv : R := ((D⁻¹ : Rˣ) : R) with hDinv
  have hD1 : (δ ^ 2 - 4) * Dinv = 1 := by rw [← hDu, hDinv, Units.mul_inv]
  have hu := u.isRoot
  have hv := v.isRoot
  have hsq : (2 * u.val + δ) ^ 2 = δ ^ 2 - 4 := by linear_combination 4 * hu
  have hprod : (u.val - v.val) * (u.val + v.val + δ) = 0 := by linear_combination hu - hv
  let e : R := (u.val - v.val) * (2 * u.val + δ) * Dinv
  have hidem : IsIdempotentElem e := by
    show e * e = e
    simp only [e]
    linear_combination (u.val - v.val) ^ 2 * Dinv ^ 2 * hsq + (u.val - v.val) ^ 2 * Dinv * hD1 -
      Dinv * hprod
  refine ⟨⟨e, hidem⟩, ?_, fun f hf => smul_injective ⟨D, hDu⟩ u (hf.trans ?_)⟩
  · ext
    simp only [smul_val, e]
    linear_combination -(u.val - v.val) * Dinv * hsq - (u.val - v.val) * hD1
  · ext
    simp only [smul_val, e]
    linear_combination (u.val - v.val) * Dinv * hsq + (u.val - v.val) * hD1

omit hD in
/-- Roots map to roots along a ring map. -/
def map (φ : R →+* S) (u : QuadRoot δ) : QuadRoot (φ δ) :=
  ⟨φ u.val, by simpa [map_add, map_mul, map_pow] using congrArg φ u.isRoot⟩

omit hD in
@[simp] theorem map_val (φ : R →+* S) (u : QuadRoot δ) : (map φ u).val = φ u.val := rfl

omit hD in
/-- **The action is natural in ring maps.** -/
theorem map_smul (φ : R →+* S) (e : IdemGroup R) (u : QuadRoot δ) :
    map φ (e • u) = IdemGroup.map φ e • map φ u := by
  ext; simp [map_sub, map_mul, map_add, map_ofNat]

end QuadRoot

end MathlibExt.QuadraticRootTorsor
