import MathlibExt.Electrical.StarMesh
import Mathlib.Tactic.NoncommRing
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# Non-abelian Kron reduction: Schur complements over a noncommutative ring

A *connection Laplacian* on a finite vertex type `V` is any array `L : V → V → R` with entries in
a ring `R`, which need not be commutative (matrix blocks, quaternions, a group algebra, …). Its
**one-vertex elimination** at `u`, given a two-sided inverse `p` of the pivot `L u u`, is the
block Schur complement

  `(elim L u p) a b = L a b − L a u · p · L u b`.

The order of the three factors is forced: the entry carries "transport from `b` to `u`, invert at
`u`, transport from `u` to `a`", read right to left, as in a path-ordered holonomy.

## Results

* `elim_map`: elimination commutes with every ring homomorphism `R →+* R'`.
* `elim_gauge`: a vertex gauge `L a b ↦ g a · L a b · h b` (`g a`, `h b` arbitrary, the pivot
  inverse transformed as `hi · p · gi` with `h u · hi = 1`, `gi · g u = 1`) commutes with
  elimination.
* `elim_comm`: **order independence (quotient formula).** Eliminating `u` then `v` gives the same
  array as eliminating `v` then `u`, whenever the four pivots that occur (`L u u`, `L v v`, and the
  two second pivots) have two-sided inverses. `elim_comm'` removes the hypothesis on the fourth
  pivot: if `L u u`, `L v v` and the second pivot `L v v − L v u p L u v` are invertible, the other
  second pivot `L u u − L u v p' L v u` is invertible with an explicit inverse
  (`pivot_swap_mul_inv`, `pivot_swap_inv_mul`), and the two orders agree. The four block-inverse
  identities behind it are `schur_inv₁₁` … `schur_inv₂₂` (Banachiewicz's formula, read in both
  orders).
* `elim_lapOf`, `elim_lapOf_diag`, `kron_erase_eq_elim`: for commutative scalar conductances the
  Laplacian `lapOf c` (degree on the diagonal, `−c` off it) eliminates to the Laplacian of the
  star–mesh network `MathlibExt.Electrical.starMesh`; over an ordered field this is the Kron
  reduction `Network.kron` onto `V ∖ {u}` (via `Network.kron_erase`).
* `elim_star_center`: the Y–Δ case. If the three terminals of a star are pairwise unconnected,
  eliminating the centre gives the triangle `c(a,u)c(u,b)/d_u` (Kennelly).
* `electrical_braid`: the Lam–Pylyavskyy electrical relation
  `u_e(a) u_f(b) u_e(c) = u_f(bc/S) u_e(S) u_f(ab/S)`, `S = a + c + abc`, for `u_e(t) = 1 + t e`,
  in any algebra over a commutative ring where `e² = f² = 0`, `efe = e`, `fef = f` (these give
  the electrical Lie relation `[e,[e,f]] = −2e`), and `S` is a unit. `electrical_braid_matrix`
  instantiates it in `2 × 2` matrices (`e = E₁₂`, `f = E₂₁`), so the hypotheses are consistent.

## Non-abelian Stokes reading

`elim_comm` is the discrete non-abelian Stokes statement for Schur complements: the response of
a region on its boundary does not depend on the order in which interior vertices are integrated
out, although the individual entries are products in a noncommutative ring. For two vertices this
is the quotient formula `(M/A)/(M/A)' = M/(block)`, here proved entrywise in the form needed.
By induction on the number of eliminated vertices it would give the order independence of the full
Kron reduction over `R`; that induction (with the bookkeeping of which intermediate pivots are
units) is **not** formalised here.

## Correspondence with the braid side, and what is missing

* `QOU.GrobnerShirshov.ElectricalTL` (`electrical_starTriangle`, `starTriangle_residue`) proves
  the star–triangle inside `TL₃(d)` with exact residue; it is not imported here (this file stays
  Mathlib-only). `electrical_braid` is proved here directly in the nilpotent realisation above;
  the bridge to the Temperley–Lieb realisation (generators with `e² = d·e`, `e f e = e`, and the
  owner's sign convention `e' = −e`) is open.
* What the correspondence is: in Lam–Pylyavskyy's model `u_i(t)` adjoins to a circular planar
  network a boundary spike (odd `i`) or a boundary edge (even `i`) of conductance `t`. Each side of
  the relation is a three-move network on the same terminals, the two are related by one Y–Δ
  move, and the parameter map `(a,b,c) ↦ (bc/S, S, ab/S)` records the conductances before and
  after it. Y–Δ is the elimination of an interior vertex of degree three
  (`elim_star_center`). A Lean statement that the response matrices of the two networks coincide
  because they are Schur complements of one Laplacian (i.e. a proof of `electrical_braid` *from*
  `elim_comm` / `elim_star_center`) is **not** formalised here.

## References

* T. Banachiewicz, *Zur Berechnung der Determinanten, wie auch der Inversen, und zur darauf
  basierten Auflösung der Systeme linearer Gleichungen*, Acta Astronom. Sér. C 3 (1937) 41–67.
* D. E. Crabtree, E. V. Haynsworth, *An identity for the Schur complement of a matrix*, Proc. Amer.
  Math. Soc. 22 (1969) 364–366 (the quotient formula).
* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015)
  1401–1418.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [DecidableEq V]

section Noncomm

variable {R R' : Type*} [Ring R] [Ring R']

/-- **One-vertex elimination** (block Schur complement) of `L` at `u`, given an inverse `p` of
the pivot `L u u`. Entries in the row or column of `u` are computed by the same formula and are
not used. -/
def elim (L : V → V → R) (u : V) (p : R) (a b : V) : R := L a b - L a u * p * L u b

/-- **Elimination commutes with ring homomorphisms.** -/
theorem elim_map (f : R →+* R') (L : V → V → R) (u : V) (p : R) (a b : V) :
    f (elim L u p a b) = elim (fun x y => f (L x y)) u (f p) a b := by
  simp [elim, map_sub, map_mul]

/-- A ring homomorphism carries an inverse of the pivot to an inverse of the pivot. -/
theorem map_pivot_inv (f : R →+* R') {x p : R} (h : x * p = 1) : f x * f p = 1 := by
  rw [← map_mul, h, map_one]

/-- **Gauge covariance.** If `L a b ↦ g a · L a b · h b`, and the pivot inverse is transformed as
`hi · p · gi` with `h u · hi = 1` and `gi · g u = 1`, elimination transforms the same way. -/
theorem elim_gauge (L : V → V → R) (u : V) (p : R) (g h : V → R) (gi hi : R)
    (hh : h u * hi = 1) (hg : gi * g u = 1) (a b : V) :
    elim (fun x y => g x * L x y * h y) u (hi * p * gi) a b = g a * elim L u p a b * h b := by
  simp only [elim]
  have : g a * L a u * h u * (hi * p * gi) * (g u * L u b * h b)
      = g a * L a u * (h u * hi) * p * (gi * g u) * L u b * h b := by noncomm_ring
  rw [this, hh, hg]
  noncomm_ring

/-! ### Block-inverse identities

Throughout, `α = L u u`, `β = L u v`, `γ = L v u`, `δ = L v v`; `p`, `p'` invert `α`, `δ`; `q`
inverts the second pivot `s = δ − γ p β` (eliminate `u` first) and `r` inverts
`t = α − β p' γ` (eliminate `v` first). -/

section Block

variable {α β γ δ p p' q r : R}

theorem schur_aux₁ (hp'δ : p' * δ = 1) (hsq : (δ - γ * p * β) * q = 1) :
    q - p' * γ * p * β * q = p' := by
  calc q - p' * γ * p * β * q = (p' * δ) * q - p' * γ * p * β * q := by rw [hp'δ, one_mul]
    _ = p' * ((δ - γ * p * β) * q) := by noncomm_ring
    _ = p' := by rw [hsq, mul_one]

theorem schur_aux₂ (hδp' : δ * p' = 1) (hqs : q * (δ - γ * p * β) = 1) :
    q - q * γ * p * β * p' = p' := by
  calc q - q * γ * p * β * p' = q * (δ * p') - q * γ * p * β * p' := by rw [hδp', mul_one]
    _ = (q * (δ - γ * p * β)) * p' := by noncomm_ring
    _ = p' := by rw [hqs, one_mul]

/-- The second pivot of the other order has the right inverse `p + p β q γ p`. -/
theorem pivot_swap_mul_inv (hαp : α * p = 1) (hp'δ : p' * δ = 1)
    (hsq : (δ - γ * p * β) * q = 1) :
    (α - β * p' * γ) * (p + p * β * q * γ * p) = 1 := by
  have h1 := schur_aux₁ hp'δ hsq
  calc (α - β * p' * γ) * (p + p * β * q * γ * p)
      = (α * p) * (1 + β * q * γ * p) - β * p' * γ * (p + p * β * q * γ * p) := by noncomm_ring
    _ = 1 + β * (q - p' * γ * p * β * q - p') * γ * p := by rw [hαp]; noncomm_ring
    _ = 1 := by rw [h1, sub_self, mul_zero, zero_mul, zero_mul, add_zero]

/-- The second pivot of the other order has the left inverse `p + p β q γ p`. -/
theorem pivot_swap_inv_mul (hpα : p * α = 1) (hδp' : δ * p' = 1)
    (hqs : q * (δ - γ * p * β) = 1) :
    (p + p * β * q * γ * p) * (α - β * p' * γ) = 1 := by
  have h2 := schur_aux₂ hδp' hqs
  calc (p + p * β * q * γ * p) * (α - β * p' * γ)
      = (1 + p * β * q * γ) * (p * α) - (p + p * β * q * γ * p) * β * p' * γ := by noncomm_ring
    _ = 1 + p * β * (q - q * γ * p * β * p' - p') * γ := by rw [hpα]; noncomm_ring
    _ = 1 := by rw [h2, sub_self, mul_zero, zero_mul, add_zero]

variable (hαp : α * p = 1) (hpα : p * α = 1) (hδp' : δ * p' = 1) (hp'δ : p' * δ = 1)
  (hsq : (δ - γ * p * β) * q = 1) (hqs : q * (δ - γ * p * β) = 1)
  (htr : (α - β * p' * γ) * r = 1) (hrt : r * (α - β * p' * γ) = 1)
include hαp hpα hδp' hp'δ hsq hqs htr hrt

/-- Block `(u,u)` entry of the inverse, computed in both orders. -/
theorem schur_inv₁₁ : r = p + p * β * q * γ * p := by
  calc r = r * ((α - β * p' * γ) * (p + p * β * q * γ * p)) := by
        rw [pivot_swap_mul_inv hαp hp'δ hsq, mul_one]
    _ = p + p * β * q * γ * p := by rw [← mul_assoc, hrt, one_mul]

/-- Block `(u,v)` entry. -/
theorem schur_inv₁₂ : p * β * q = r * β * p' := by
  have h1 := schur_aux₁ hp'δ hsq
  have : (α - β * p' * γ) * (p * β * q) = β * p' := by
    calc (α - β * p' * γ) * (p * β * q) = (α * p) * β * q - β * p' * γ * p * β * q := by
          noncomm_ring
      _ = β * (q - p' * γ * p * β * q) := by rw [hαp]; noncomm_ring
      _ = β * p' := by rw [h1]
  calc p * β * q = r * ((α - β * p' * γ) * (p * β * q)) := by rw [← mul_assoc, hrt, one_mul]
    _ = r * β * p' := by rw [this, mul_assoc]

/-- Block `(v,u)` entry. -/
theorem schur_inv₂₁ : q * γ * p = p' * γ * r := by
  have h2 := schur_aux₂ hδp' hqs
  have : (q * γ * p) * (α - β * p' * γ) = p' * γ := by
    calc (q * γ * p) * (α - β * p' * γ) = q * γ * (p * α) - q * γ * p * β * p' * γ := by
          noncomm_ring
      _ = (q - q * γ * p * β * p') * γ := by rw [hpα]; noncomm_ring
      _ = p' * γ := by rw [h2]
  calc q * γ * p = ((q * γ * p) * (α - β * p' * γ)) * r := by rw [mul_assoc _ _ r, htr, mul_one]
    _ = p' * γ * r := by rw [this]

/-- Block `(v,v)` entry. -/
theorem schur_inv₂₂ : q = p' + p' * γ * r * β * p' := by
  -- the same computation as `pivot_swap_mul_inv`, with the roles of `u` and `v` exchanged
  have h3 : r - p * β * p' * γ * r = p := schur_aux₁ hpα htr
  have hX : (δ - γ * p * β) * (p' + p' * γ * r * β * p') = 1 := by
    calc (δ - γ * p * β) * (p' + p' * γ * r * β * p')
        = (δ * p') * (1 + γ * r * β * p') - γ * p * β * (p' + p' * γ * r * β * p') := by
          noncomm_ring
      _ = 1 + γ * (r - p * β * p' * γ * r - p) * β * p' := by rw [hδp']; noncomm_ring
      _ = 1 := by rw [h3, sub_self, mul_zero, zero_mul, zero_mul, add_zero]
  calc q = q * ((δ - γ * p * β) * (p' + p' * γ * r * β * p')) := by rw [hX, mul_one]
    _ = _ := by rw [← mul_assoc, hqs, one_mul]

end Block

/-- **Order independence of elimination (quotient formula).** Eliminating `u` then `v` equals
eliminating `v` then `u`, given two-sided inverses `p`, `p'` of `L u u`, `L v v` and `q`, `r` of
the two second pivots `elim L u p v v` and `elim L v p' u u`. -/
theorem elim_comm (L : V → V → R) (u v : V) {p p' q r : R}
    (hαp : L u u * p = 1) (hpα : p * L u u = 1) (hδp' : L v v * p' = 1) (hp'δ : p' * L v v = 1)
    (hsq : elim L u p v v * q = 1) (hqs : q * elim L u p v v = 1)
    (htr : elim L v p' u u * r = 1) (hrt : r * elim L v p' u u = 1) :
    elim (elim L u p) v q = elim (elim L v p') u r := by
  simp only [elim] at hsq hqs htr hrt
  have I1 := schur_inv₁₁ hαp hpα hδp' hp'δ hsq hqs htr hrt
  have I2 := schur_inv₁₂ hαp hpα hδp' hp'δ hsq hqs htr hrt
  have I3 := schur_inv₂₁ hαp hpα hδp' hp'δ hsq hqs htr hrt
  have I4 := schur_inv₂₂ hαp hpα hδp' hp'δ hsq hqs htr hrt
  funext a b
  simp only [elim]
  set α := L u u; set β := L u v; set γ := L v u; set δ := L v v
  set x := L a u; set y := L a v; set z := L u b; set w := L v b
  rw [← sub_eq_zero]
  have key : L a b - x * p * z - (y - x * p * β) * q * (w - γ * p * z)
      - (L a b - y * p' * w - (x - y * p' * γ) * r * (z - β * p' * w))
      = x * (r - (p + p * β * q * γ * p)) * z + x * (p * β * q - r * β * p') * w
        + y * (q * γ * p - p' * γ * r) * z + y * ((p' + p' * γ * r * β * p') - q) * w := by
    noncomm_ring
  rw [key, sub_eq_zero.2 I1, sub_eq_zero.2 I2, sub_eq_zero.2 I3, sub_eq_zero.2 I4.symm]
  simp

/-- **Order independence, three pivots suffice.** If `L u u`, `L v v` and the second pivot
`elim L u p v v` are invertible, then so is `elim L v p' u u` (with inverse
`p + p β q γ p`), and the two orders of elimination agree. -/
theorem elim_comm' (L : V → V → R) (u v : V) {p p' q : R}
    (hαp : L u u * p = 1) (hpα : p * L u u = 1) (hδp' : L v v * p' = 1) (hp'δ : p' * L v v = 1)
    (hsq : elim L u p v v * q = 1) (hqs : q * elim L u p v v = 1) :
    elim (elim L u p) v q
      = elim (elim L v p') u (p + p * L u v * q * L v u * p) := by
  have hsq' := hsq; have hqs' := hqs
  simp only [elim] at hsq' hqs'
  exact elim_comm L u v hαp hpα hδp' hp'δ hsq hqs
    (pivot_swap_mul_inv hαp hp'δ hsq') (pivot_swap_inv_mul hpα hδp' hqs')

end Noncomm

/-! ## Commutative scalar conductances: the star–mesh network -/

section Scalar

variable [Fintype V] {R : Type*} [CommRing R]

/-- The Laplacian of scalar conductances `c`: degree on the diagonal, `−c` off it. -/
def lapOf (c : V → V → R) (a b : V) : R := if a = b then degree c a else -c a b

/-- **Off the diagonal, elimination is star–mesh.** -/
theorem elim_lapOf (c : V → V → R) (u : V) (dinv : R) {a b : V} (hab : a ≠ b) (hau : a ≠ u)
    (hbu : b ≠ u) : elim (lapOf c) u dinv a b = - starMesh c u dinv a b := by
  simp only [elim, lapOf, starMesh, if_neg hab, if_neg hau, if_neg (Ne.symm hbu)]
  ring

/-- **On the diagonal, elimination is the degree of the star–mesh network** on `V ∖ {u}`,
when `dinv` inverts `d_u`. -/
theorem elim_lapOf_diag (c : V → V → R) (u : V) (dinv : R) (hd : degree c u * dinv = 1)
    {a : V} (hau : a ≠ u) :
    elim (lapOf c) u dinv a a = ∑ y ∈ (univ.erase u).erase a, starMesh c u dinv a y := by
  have hmem : a ∈ univ.erase u := mem_erase.2 ⟨hau, mem_univ _⟩
  have hu : u ∈ univ.erase a := mem_erase.2 ⟨Ne.symm hau, mem_univ _⟩
  simp only [elim, lapOf, if_true, if_neg hau, if_neg (Ne.symm hau), starMesh, sum_add_distrib,
    ← sum_mul, ← mul_sum]
  have e1 : ∑ y ∈ (univ.erase u).erase a, c a y = degree c a - c a u := by
    rw [degree, Finset.erase_right_comm, sum_erase_eq_sub hu]
  have e2 : ∑ y ∈ (univ.erase u).erase a, c u y = degree c u - c u a := by
    rw [degree, sum_erase_eq_sub hmem]
  rw [e1, e2]
  linear_combination (-(c a u)) * hd

end Scalar

/-- **Kron reduction onto `V ∖ {u}` is non-abelian elimination of `u`**, over an ordered field:
the reduced conductances are minus the off-diagonal entries of `elim (lapOf N.c) u d_u⁻¹`. -/
theorem Network.kron_erase_eq_elim {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Fintype V] (N : Network V K) (hL : N.Liouville) (hN : N.Connected) (u : V)
    (hS : (univ.erase u).Nonempty) (hd : 0 < degree N.c u) (a b : (univ.erase u : Finset V))
    (hab : a ≠ b) :
    (N.kron hL hS hN).c a b = - elim (lapOf N.c) u (degree N.c u)⁻¹ a b := by
  rw [N.kron_erase hL hN u hS hd a b hab, elim_lapOf _ _ _ (Subtype.coe_injective.ne hab)
    (mem_erase.1 a.2).1 (mem_erase.1 b.2).1, neg_neg, starMesh, degree, div_eq_mul_inv]

/-- **Y–Δ (Kennelly).** If two terminals `a`, `b` of a star centred at `u` are not joined
(`c a b = 0`), eliminating `u` joins them with conductance `c(a,u) c(u,b) / d_u`. -/
theorem elim_star_center [Fintype V] {R : Type*} [CommRing R] (c : V → V → R) (u : V) (dinv : R)
    {a b : V} (hab : a ≠ b) (hau : a ≠ u) (hbu : b ≠ u) (h0 : c a b = 0) :
    - elim (lapOf c) u dinv a b = c a u * c u b * dinv := by
  rw [elim_lapOf c u dinv hab hau hbu, neg_neg, starMesh, h0, zero_add]

/-! ## The electrical braid relation -/

section Braid

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- **Lam–Pylyavskyy electrical relation** in a nilpotent realisation: if `e² = f² = 0`,
`e f e = e`, `f e f = f`, and `S = a + c + abc` has inverse `Si`, then
`(1 + a e)(1 + b f)(1 + c e) = (1 + (bc/S) f)(1 + S e)(1 + (ab/S) f)`. -/
theorem electrical_braid (e f : A) (he : e * e = 0) (hf : f * f = 0) (hefe : e * f * e = e)
    (hfef : f * e * f = f) (a b c Si : k) (hS : (a + c + a * b * c) * Si = 1) :
    (1 + a • e) * (1 + b • f) * (1 + c • e)
      = (1 + (b * c * Si) • f) * (1 + (a + c + a * b * c) • e) * (1 + (a * b * Si) • f) := by
  generalize hSd : a + c + a * b * c = S at hS ⊢
  have hefe2 : e * (f * e) = e := by rw [← mul_assoc, hefe]
  have hfef2 : f * (e * f) = f := by rw [← mul_assoc, hfef]
  have lhs : (1 + a • e) * (1 + b • f) * (1 + c • e)
      = (1 : A) + S • e + b • f + (a * b) • (e * f) + (b * c) • (f * e) := by
    rw [← hSd]
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
      mul_assoc, he, hefe2, smul_zero, add_zero]
    module
  have rhs : (1 + (b * c * Si) • f) * (1 + S • e) * (1 + (a * b * Si) • f)
      = (1 : A) + S • e + (b * c * Si + a * b * Si + b * c * Si * S * (a * b * Si)) • f
        + (S * (a * b * Si)) • (e * f) + (b * c * Si * S) • (f * e) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm,
      mul_assoc, hf, hfef2, smul_zero, add_zero]
    module
  have h1 : b * c * Si * S = b * c := by linear_combination (b * c) * hS
  have h2 : S * (a * b * Si) = a * b := by linear_combination (a * b) * hS
  have h3 : b * c * Si + a * b * Si + b * c * Si * S * (a * b * Si) = b := by
    rw [h1, ← hSd] at *
    linear_combination b * hS
  rw [lhs, rhs, h3, h2, h1]

/-- The hypotheses of `electrical_braid` are realised by `e = E₁₂`, `f = E₂₁` in `2 × 2`
matrices, where `1 + t e` and `1 + t f` are the unipotent generators of `SL₂`. -/
theorem electrical_braid_matrix (a b c Si : k) (hS : (a + c + a * b * c) * Si = 1) :
    (1 + a • !![0, 1; 0, 0]) * (1 + b • !![0, 0; 1, 0]) * (1 + c • !![(0 : k), 1; 0, 0])
      = (1 + (b * c * Si) • !![0, 0; 1, 0]) * (1 + (a + c + a * b * c) • !![0, 1; 0, 0])
        * (1 + (a * b * Si) • !![(0 : k), 0; 1, 0]) := by
  refine electrical_braid (A := Matrix (Fin 2) (Fin 2) k) _ _ ?_ ?_ ?_ ?_ a b c Si hS <;>
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

end Braid

end MathlibExt.Electrical
