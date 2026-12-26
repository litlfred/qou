import MathlibExt.Electrical.Kron
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Star–mesh elimination, and Kron reduction along a tower of coefficient rings

## Star–mesh (Kennelly)

Eliminating one vertex `u` from a connected network is Kron reduction onto `V ∖ {u}`, and its
conductances are given by the star–mesh formula

  `c'(a,b) = c(a,b) + c(a,u) c(u,b) / d_u`,  `d_u = Σ_{y ≠ u} c(u,y)`   (`kron_erase`).

For a vertex of degree three this is Kennelly's Y–Δ transform, the move behind the
Lam–Pylyavskyy electrical (star–triangle) relation in `QOU.GrobnerShirshov.ElectricalTL`.

## Coefficient towers

The formula is a polynomial in the conductances and `d_u⁻¹`, so it makes sense over any
commutative ring once `d_u` is a unit, and it commutes with every ring homomorphism
(`starMesh_map`). Applied to the reductions `A⟦t⟧ → A⟦t⟧ ⧸ (t^{k+1})` and to the transition maps
between consecutive levels, this says that **eliminating a vertex and truncating in `t` commute**:
the levels of a network over `A⟦t⟧` form an inverse system that is compatible with Kron
reduction, as soon as the constant term of `d_u` is a unit of `A` (`isUnit_degree_of_constantCoeff`).

`liouville_of_green` is a convenience for explicit graphs: a Green function (`Δ g_z = 1_z − 1/n`
for every `z`) forces the Liouville property, with no path argument.

## References

* A. E. Kennelly, *The equivalence of triangles and three-pointed stars in conducting networks*,
  Electrical World and Engineer 34 (1899) 413–414.
* E. B. Curtis, D. Ingerman, J. A. Morrow, Linear Algebra Appl. 283 (1998) 115–150.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015)
  1401–1418.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K)

/-- **Liouville from a Green function.** -/
theorem liouville_of_green (hG : ∀ z : V, ∃ g : V → K,
    N.lap g = fun w => (if w = z then 1 else 0) - 1 / (Fintype.card V : K)) : N.Liouville := by
  intro φ hφ x y
  have key : ∀ z, φ z = (1 / (Fintype.card V : K)) * ∑ w, φ w := by
    intro z
    obtain ⟨g, hg⟩ := hG z
    have := N.green_symm g φ
    rw [hφ, hg] at this
    simp only [Pi.zero_apply, mul_zero, sum_const_zero, mul_sub, mul_ite, mul_one, mul_zero,
      sum_sub_distrib, sum_ite_eq', mem_univ, if_true] at this
    rw [← sum_mul] at this
    linarith
  rw [key x, key y]

variable (hL : N.Liouville)

/-- **Star–mesh elimination.** Kron reduction onto `V ∖ {u}`. -/
theorem kron_erase (hN : N.Connected) (u : V) (hS : (univ.erase u).Nonempty)
    (hd : 0 < ∑ y ∈ univ.erase u, N.c u y) (a b : (univ.erase u : Finset V)) (hab : a ≠ b) :
    (N.kron hL hS hN).c a b
      = N.c a b + N.c a u * N.c u b / ∑ y ∈ univ.erase u, N.c u y := by
  set d := ∑ y ∈ univ.erase u, N.c u y
  have hau : (a : V) ≠ u := (mem_erase.1 a.2).1
  have hbu : (b : V) ≠ u := (mem_erase.1 b.2).1
  have hab' : (a : V) ≠ b := Subtype.coe_injective.ne hab
  set ψ : V → K := fun y => if y = u then N.c u b / d else delta (b : V) y with hψ
  have hext : N.ebasis hL hS b = ψ := by
    refine N.hext_unique hL hS (fun x hx => ?_) (fun x hx => ?_)
    · simp [hψ, (mem_erase.1 hx).1]
    · have hxu : x = u := by
        by_contra h; exact hx (mem_erase.2 ⟨h, mem_univ x⟩)
      subst hxu
      simp only [lap]
      rw [← sum_erase univ (f := fun y => N.c x y * (ψ x - ψ y)) (a := x) (by simp)]
      have : ∀ y ∈ univ.erase x, N.c x y * (ψ x - ψ y) = N.c x y * (N.c x b / d) -
          (if y = b then N.c x b else 0) := by
        intro y hy
        have hyx : y ≠ x := (mem_erase.1 hy).1
        simp only [hψ, if_pos rfl, if_neg hyx, delta]
        split_ifs with h
        · subst h; ring
        · ring
      rw [sum_congr rfl this, sum_sub_distrib, ← sum_mul, sum_ite_eq']
      rw [if_pos (mem_erase.2 ⟨hbu, mem_univ _⟩)]
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      rw [show (∑ i ∈ univ.erase x, N.c x i) = d from rfl, mul_left_comm, mul_inv_cancel₀ hd.ne',
        mul_one, sub_self]
  change N.kronC hL hS a b = _
  rw [kronC, if_neg hab, hext]
  have hψa : ψ a = 0 := by simp [hψ, hau, delta, hab']
  simp only [lap, hψa, zero_sub, mul_neg, sum_neg_distrib, neg_neg]
  have : ∀ y, N.c a y * ψ y = (if y = u then N.c a u * (N.c u b / d) else 0)
      + (if y = b then N.c a b else 0) := by
    intro y
    by_cases hy : y = u
    · subst hy; simp [hψ, hbu.symm]
    · by_cases hyb : y = b
      · subst hyb; simp [hψ, hy, delta]
      · simp [hψ, hy, hyb, delta]
  rw [sum_congr rfl fun y _ => this y, sum_add_distrib, sum_ite_eq', sum_ite_eq']
  simp only [mem_univ, if_true]
  ring

end Network

/-! ## Star–mesh over a commutative ring, and its naturality -/

section Ring

variable {R R' : Type*} [CommRing R] [CommRing R']

/-- The star–mesh conductances after eliminating `u`, over a commutative ring, given an inverse
`dinv` of the degree `d_u`. -/
def starMesh (c : V → V → R) (u : V) (dinv : R) (a b : V) : R := c a b + c a u * c u b * dinv

/-- **Eliminating a vertex commutes with every ring homomorphism.** -/
theorem starMesh_map (f : R →+* R') (c : V → V → R) (u : V) (dinv : R) (a b : V) :
    f (starMesh c u dinv a b) = starMesh (fun x y => f (c x y)) u (f dinv) a b := by
  simp [starMesh, map_add, map_mul]

/-- The degree of `u`. -/
def degree (c : V → V → R) (u : V) : R := ∑ y ∈ univ.erase u, c u y

theorem degree_map (f : R →+* R') (c : V → V → R) (u : V) :
    f (degree c u) = degree (fun x y => f (c x y)) u := by
  simp [degree, map_sum]

/-- A ring homomorphism carries an inverse of the degree to an inverse of the degree. -/
theorem map_inv_degree (f : R →+* R') (c : V → V → R) (u : V) {dinv : R}
    (h : degree c u * dinv = 1) : degree (fun x y => f (c x y)) u * f dinv = 1 := by
  rw [← degree_map, ← map_mul, h, map_one]

/-- Over `A⟦t⟧` the degree is a unit as soon as its constant term is. -/
theorem isUnit_degree_of_constantCoeff {A : Type*} [CommRing A] (c : V → V → PowerSeries A)
    (u : V) (h : IsUnit (PowerSeries.constantCoeff (degree c u))) : IsUnit (degree c u) :=
  (PowerSeries.isUnit_iff_constantCoeff).2 h

end Ring

end MathlibExt.Electrical
