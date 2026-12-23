import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# `QOU.Nuclear.PackedNetworkNoTransfer` — a fully occupied network has no kinetic and no pairing term

Beans `qou-o16c` (asymmetry) and `qou-r6r0` (pairing).  Exact algebra over a commutative ring; no
energy map, no measured value.

The bond network puts exactly one nucleon on each site.  The two missing pieces of the binding are
usually carried by operators that move nucleons: the kinetic half of the symmetry energy by hops
`x ← y`, the pairing strength by scattering a pair from one place to another.  Let `N` be the
occupation operator of one site and `P` a projection onto states where `N` has one fixed value.

* `compression_eq_zero`: if `[N, h] = c h` then `c · P h P = 0`.  An operator that changes the
  occupation of any site has no component inside the packed states, whatever its size.
* `CAR.number_bilinear`: from the anticommutation relations, `[N_x, a†_{ys} a_{zt}]` is
  `(δ_xy − δ_xz) a†_{ys} a_{zt}`; so `hop_compression` (kinetic term) and
  `pairTransfer_compression` (pair scattering, with the factor `2`) vanish.
* `CAR.hop_mul_hop`: at second order something survives:
  `h_xy h_yx = N_x − K_xy`, where `K_xy` exchanges the spin-isospin labels of the two sites
  (`exch_apply`).  So a packed network can carry an exchange term, not a kinetic term.

The relations hold in the exterior algebra for any set of sites and labels, over any commutative
ring (`fockCAR`), and there a state with one nucleon on each of two sites exists and is not zero
(`number_two_site_left`, `number_two_site_right`, `two_site_ne_zero`).

Not proved here: that nucleons do sit one to a site.  That is the premise of the network.
-/

namespace QOU.Nuclear.PackedNetwork

open Finset

/-! ### Operators that change an occupation -/

section Compression

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- If `h` shifts `N` by `c`, its compression to an eigenspace of `N` is killed by `c`. -/
theorem compression_eq_zero (P N h : E) (n c : R) (hNP : N * P = n • P) (hPN : P * N = n • P)
    (hh : N * h - h * N = c • h) : c • (P * h * P) = 0 := by
  have e : c • (P * h * P) = P * (c • h) * P := by
    rw [mul_smul_comm, smul_mul_assoc]
  rw [e, ← hh, mul_sub, sub_mul, ← mul_assoc, hPN, mul_assoc P, mul_assoc h, hNP]
  simp [mul_assoc]

/-- Shifts add under products. -/
theorem shift_mul (N h k : E) (c d : R) (hh : N * h - h * N = c • h)
    (hk : N * k - k * N = d • k) : N * (h * k) - h * k * N = (c + d) • (h * k) := by
  have : N * (h * k) - h * k * N = (N * h - h * N) * k + h * (N * k - k * N) := by noncomm_ring
  rw [this, hh, hk, smul_mul_assoc, mul_smul_comm, add_smul]

end Compression

/-! ### Hops and pairs from the anticommutation relations -/

/-- Canonical anticommutation relations for annihilators `a` and creators `c`. -/
structure CAR {ι E : Type*} [DecidableEq ι] [Ring E] (a c : ι → E) : Prop where
  aa : ∀ i j, a i * a j = -(a j * a i)
  cc : ∀ i j, c i * c j = -(c j * c i)
  ac : ∀ i j, a i * c j = (if i = j then 1 else 0) - c j * a i

section Hops

variable {V S E : Type*} [DecidableEq V] [DecidableEq S] [Fintype S] [Ring E]

/-- Occupation of the site `x`, summed over spin-isospin labels. -/
def number (a c : V × S → E) (x : V) : E := ∑ s, c (x, s) * a (x, s)

/-- The label-preserving hop `x ← y`. -/
def hop (a c : V × S → E) (x y : V) : E := ∑ s, c (x, s) * a (y, s)

/-- The exchange of the labels at `x` and `y`. -/
def exch (a c : V × S → E) (x y : V) : E :=
  ∑ s, ∑ t, c (x, s) * a (x, t) * (c (y, t) * a (y, s))

namespace CAR

theorem bilinear {ι : Type*} [DecidableEq ι] {a c : ι → E} (h : CAR a c) (i j k l : ι) :
    c i * a j * (c k * a l) - c k * a l * (c i * a j)
      = (if j = k then c i * a l else 0) - (if l = i then c k * a j else 0) := by
  have e1 : c i * a j * (c k * a l)
      = (if j = k then c i * a l else 0) - c i * c k * (a j * a l) := by
    rw [show c i * a j * (c k * a l) = c i * (a j * c k) * a l by noncomm_ring, h.ac j k]
    split_ifs <;> noncomm_ring
  have e2 : c k * a l * (c i * a j)
      = (if l = i then c k * a j else 0) - c i * c k * (a j * a l) := by
    rw [show c k * a l * (c i * a j) = c k * (a l * c i) * a j by noncomm_ring, h.ac l i,
      h.aa j l, h.cc i k]
    split_ifs <;> noncomm_ring
  rw [e1, e2]; abel

variable {a c : V × S → E}

/-- A bilinear raises the occupation of its target site and lowers that of its source. -/
theorem number_bilinear (h : CAR a c) (x y z : V) (s t : S) :
    number a c x * (c (y, s) * a (z, t)) - c (y, s) * a (z, t) * number a c x
      = ((if x = y then 1 else 0) - (if x = z then 1 else 0) : ℤ) • (c (y, s) * a (z, t)) := by
  rw [number, sum_mul, mul_sum, ← sum_sub_distrib]
  simp only [h.bilinear, Prod.mk.injEq]
  rw [sum_sub_distrib]
  have h1 : ∑ u, (if x = y ∧ u = s then c (x, u) * a (z, t) else 0)
      = if x = y then c (y, s) * a (z, t) else 0 := by
    by_cases hx : x = y
    · subst hx; simp
    · simp [hx]
  have h2 : ∑ u, (if z = x ∧ t = u then c (y, s) * a (x, u) else 0)
      = if x = z then c (y, s) * a (z, t) else 0 := by
    by_cases hx : x = z
    · subst hx; simp
    · simp [hx, Ne.symm hx]
  rw [h1, h2]
  split_ifs <;> simp

/-- **No kinetic term.** A hop between different sites, with any labels, has no component between
states in which site `x` holds a fixed number `n` of nucleons. -/
theorem hop_compression (h : CAR a c) {x y : V} (hxy : x ≠ y) (s t : S) (P : E) (n : ℤ)
    (hNP : number a c x * P = n • P) (hPN : P * number a c x = n • P) :
    P * (c (x, s) * a (y, t)) * P = 0 := by
  have := compression_eq_zero (R := ℤ) P (number a c x) (c (x, s) * a (y, t)) n 1 hNP hPN
    (by rw [h.number_bilinear]; simp [hxy])
  simpa using this

/-- **No pair scattering.** Moving a pair with any labels from the site `y` to the site `x` has no
component between such states, up to the factor `2` by which it changes the occupation. -/
theorem pairTransfer_compression (h : CAR a c) {x y : V} (hxy : x ≠ y) (s t u v : S) (P : E)
    (n : ℤ) (hNP : number a c x * P = n • P) (hPN : P * number a c x = n • P) :
    (2 : ℤ) • (P * (c (x, s) * c (x, t) * (a (y, u) * a (y, v))) * P) = 0 := by
  have hk : ∀ s t, number a c x * (c (x, s) * a (y, t)) - c (x, s) * a (y, t) * number a c x
      = (1 : ℤ) • (c (x, s) * a (y, t)) := fun s t => by
    rw [h.number_bilinear]; simp [hxy]
  have e : c (x, s) * c (x, t) * (a (y, u) * a (y, v))
      = -(c (x, s) * a (y, u) * (c (x, t) * a (y, v))) := by
    rw [show c (x, s) * a (y, u) * (c (x, t) * a (y, v))
      = c (x, s) * (a (y, u) * c (x, t)) * a (y, v) by noncomm_ring, h.ac]
    simp only [Prod.mk.injEq, Ne.symm hxy, false_and, if_false]
    noncomm_ring
  have := compression_eq_zero (R := ℤ) P (number a c x) _ n (1 + 1) hNP hPN
    (shift_mul (R := ℤ) _ _ _ 1 1 (hk s u) (hk t v))
  rw [e]
  simpa [one_add_one_eq_two] using this

/-- **What survives at second order.** Out and back between two sites is the occupation minus the
exchange of labels. -/
theorem hop_mul_hop (h : CAR a c) {x y : V} (hxy : x ≠ y) :
    hop a c x y * hop a c y x = number a c x - exch a c x y := by
  have key : ∀ s t, c (x, s) * a (y, s) * (c (y, t) * a (x, t))
      = (if s = t then c (x, s) * a (x, t) else 0)
        - c (x, s) * a (x, t) * (c (y, t) * a (y, s)) := by
    intro s t
    have h1 : a (x, t) * c (y, t) = -(c (y, t) * a (x, t)) := by
      rw [h.ac]; simp [hxy]
    have e1 : c (x, s) * a (x, t) * (c (y, t) * a (y, s))
        = c (x, s) * c (y, t) * (a (y, s) * a (x, t)) := by
      rw [show c (x, s) * a (x, t) * (c (y, t) * a (y, s))
        = c (x, s) * (a (x, t) * c (y, t)) * a (y, s) by noncomm_ring, h1, h.aa (y, s) (x, t)]
      noncomm_ring
    rw [e1, show c (x, s) * a (y, s) * (c (y, t) * a (x, t))
      = c (x, s) * (a (y, s) * c (y, t)) * a (x, t) by noncomm_ring, h.ac]
    simp only [Prod.mk.injEq, true_and]
    split_ifs <;> noncomm_ring
  unfold hop number exch
  simp only [sum_mul_sum, key, sum_sub_distrib, sum_ite_eq, mem_univ, if_true]

end CAR

end Hops

/-! ### The relations on states -/

section States

variable {R V S M : Type*} [CommRing R] [DecidableEq V] [DecidableEq S] [Fintype S]
  [AddCommGroup M] [Module R M] {a c : V × S → Module.End R M}

omit [Fintype S] in
theorem CAR.ac_apply (h : CAR a c) (i j : V × S) (w : M) :
    a i (c j w) = (if i = j then w else 0) - c j (a i w) := by
  have := congrArg (fun f : Module.End R M => f w) (h.ac i j)
  simp only [Module.End.mul_apply, LinearMap.sub_apply] at this
  rw [this]; split_ifs <;> simp

/-- `K_xy` exchanges the labels: on a state with label `u` at `x` and `v` at `y` it gives the state
with `v` at `x` and `u` at `y`. -/
theorem CAR.exch_apply (h : CAR a c) {x y : V} (hxy : x ≠ y) (u v : S) (w : M)
    (hx : ∀ s, a (x, s) w = 0) (hy : ∀ s, a (y, s) w = 0) :
    exch a c x y (c (x, u) (c (y, v) w)) = c (x, v) (c (y, u) w) := by
  have h1 : ∀ s, a (y, s) (c (x, u) (c (y, v) w)) = -(if s = v then c (x, u) w else 0) := by
    intro s
    rw [h.ac_apply, h.ac_apply, hy]
    simp only [Prod.mk.injEq, Ne.symm hxy, false_and, true_and, if_false, map_zero]
    split_ifs <;> simp
  have h2 : ∀ s t, a (x, t) (c (y, s) (c (x, u) w)) = -(if t = u then c (y, s) w else 0) := by
    intro s t
    rw [h.ac_apply, h.ac_apply, hx]
    simp only [Prod.mk.injEq, hxy, false_and, true_and, if_false, map_zero]
    split_ifs <;> simp
  have e : ∀ s t, (c (x, s) * a (x, t) * (c (y, t) * a (y, s))) (c (x, u) (c (y, v) w))
      = if s = v then (if t = u then c (x, s) (c (y, t) w) else 0) else 0 := by
    intro s t
    simp only [Module.End.mul_apply, h1]
    by_cases hs : s = v
    · simp only [hs, if_true, map_neg, h2]
      split_ifs <;> simp
    · simp [hs]
  simp only [exch, LinearMap.sum_apply, e]
  rw [Finset.sum_eq_single v (fun s _ hs => by simp [hs]) (by simp),
    Finset.sum_eq_single u (fun t _ ht => by simp [ht]) (by simp)]
  simp

theorem CAR.number_apply_create (h : CAR a c) (x : V) (s : S) (w : M)
    (hw : ∀ t, a (x, t) w = 0) : number a c x (c (x, s) w) = c (x, s) w := by
  simp only [number, LinearMap.sum_apply, Module.End.mul_apply, h.ac_apply, hw, Prod.mk.injEq,
    true_and, map_zero, sub_zero]
  rw [Finset.sum_eq_single s (fun t _ ht => by simp [ht]) (by simp)]
  simp

end States

/-! ### Non-vacuity: the exterior algebra -/

section Fock

variable {R ι : Type*} [CommRing R] [DecidableEq ι]

/-- Creation: exterior multiplication by the basis vector `i`. -/
noncomputable def create (i : ι) : Module.End R (ExteriorAlgebra R (ι →₀ R)) :=
  LinearMap.mulLeft R (ExteriorAlgebra.ι R (Finsupp.single i 1))

/-- Annihilation: contraction with the coordinate `i`. -/
noncomputable def annih (i : ι) : Module.End R (ExteriorAlgebra R (ι →₀ R)) :=
  CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R (ι →₀ R))) (Finsupp.lapply i)

theorem fockCAR : CAR (annih (R := R) (ι := ι)) create where
  aa i j := LinearMap.ext fun w => by
    simpa [annih] using CliffordAlgebra.contractLeft_comm
      (Q := (0 : QuadraticForm R (ι →₀ R))) (d := Finsupp.lapply i) (d' := Finsupp.lapply j) w
  cc i j := LinearMap.ext fun w => by
    have := ExteriorAlgebra.ι_add_mul_swap (R := R)
      (Finsupp.single i (1 : R)) (Finsupp.single j 1)
    simp only [create, Module.End.mul_apply, LinearMap.neg_apply, LinearMap.mulLeft_apply,
      ← mul_assoc]
    rw [eq_neg_of_add_eq_zero_left this]
    exact neg_mul _ _
  ac i j := LinearMap.ext fun w => by
    have := CliffordAlgebra.contractLeft_ι_mul (Q := (0 : QuadraticForm R (ι →₀ R)))
      (d := Finsupp.lapply i) (Finsupp.single j 1) w
    simp only [create, annih, Module.End.mul_apply, LinearMap.sub_apply,
      LinearMap.mulLeft_apply]
    refine Eq.trans this ?_
    simp only [Finsupp.lapply_apply, Finsupp.single_apply, @eq_comm _ j i]
    split_ifs <;> simp

omit [DecidableEq ι] in
theorem annih_one (i : ι) : annih (R := R) i 1 = 0 :=
  CliffordAlgebra.contractLeft_one (Q := (0 : QuadraticForm R (ι →₀ R))) (Finsupp.lapply i)

variable {V S : Type*} [DecidableEq V] [DecidableEq S] [Fintype S]

/-- One nucleon with label `s` at `x` and one with label `t` at `y`. -/
noncomputable def twoSite (R : Type*) [CommRing R] (x y : V) (s t : S) :
    ExteriorAlgebra R (V × S →₀ R) :=
  create (R := R) (x, s) (create (R := R) (y, t) 1)

theorem number_two_site_left {x y : V} (hxy : x ≠ y) (s t : S) :
    number (annih (R := R)) create x (twoSite R x y s t) = twoSite R x y s t :=
  fockCAR.number_apply_create x s _ fun u => by
    rw [fockCAR.ac_apply, annih_one]; simp [hxy]

theorem number_two_site_right {x y : V} (hxy : x ≠ y) (s t : S) :
    number (annih (R := R)) create y (twoSite R x y s t) = twoSite R x y s t := by
  have e : twoSite R x y s t = -(create (R := R) (y, t) (create (R := R) (x, s) 1)) := by
    have := congrArg (fun f : Module.End R _ => f 1) ((fockCAR (R := R)).cc (x, s) (y, t))
    simpa using this
  rw [e, map_neg]
  congr 1
  exact fockCAR.number_apply_create y t _ fun u => by
    rw [fockCAR.ac_apply, annih_one]; simp [Ne.symm hxy]

omit [Fintype S] in
theorem two_site_ne_zero [Nontrivial R] {x y : V} (hxy : x ≠ y) (s t : S) :
    twoSite R x y s t ≠ 0 := by
  intro h0
  have h1 : annih (R := R) (y, t) (annih (x, s) (twoSite R x y s t)) = 1 := by
    unfold twoSite
    rw [fockCAR.ac_apply, fockCAR.ac_apply (x, s) (y, t), annih_one]
    simp only [Prod.mk.injEq, hxy, false_and, if_true, if_false, map_zero, sub_zero, map_zero]
    rw [fockCAR.ac_apply, annih_one]; simp
  rw [h0, map_zero, map_zero] at h1
  exact zero_ne_one h1

end Fock

end QOU.Nuclear.PackedNetwork
