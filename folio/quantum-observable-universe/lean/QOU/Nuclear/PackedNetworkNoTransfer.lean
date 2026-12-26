import MathlibExt.CanonicalAnticommutation
import Mathlib.Algebra.BigOperators.Ring.Finset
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
ring (`MathlibExt/CanonicalAnticommutation.lean`), and there the hypotheses are met by a projection
that is not zero (`packedPair_spec`).

Not proved here: that nucleons do sit one to a site.  That is the premise of the network.
-/

namespace QOU.Nuclear.PackedNetwork

open Finset ExteriorAlgebra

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

section Hops

variable {V S E : Type*} [DecidableEq V] [DecidableEq S] [Fintype S] [Ring E]

/-- Occupation of the site `x`, summed over spin-isospin labels. -/
def number (a c : V × S → E) (x : V) : E := ∑ s, c (x, s) * a (x, s)

/-- The label-preserving hop `x ← y`. -/
def hop (a c : V × S → E) (x y : V) : E := ∑ s, c (x, s) * a (y, s)

/-- The exchange of the labels at `x` and `y`. -/
def exch (a c : V × S → E) (x y : V) : E :=
  ∑ s, ∑ t, c (x, s) * a (x, t) * (c (y, t) * a (y, s))


variable {a c : V × S → E}

/-- A bilinear raises the occupation of its target site and lowers that of its source. -/
theorem _root_.CAR.number_bilinear (h : CAR a c) (x y z : V) (s t : S) :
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
theorem _root_.CAR.hop_compression (h : CAR a c) {x y : V} (hxy : x ≠ y) (s t : S) (P : E) (n : ℤ)
    (hNP : number a c x * P = n • P) (hPN : P * number a c x = n • P) :
    P * (c (x, s) * a (y, t)) * P = 0 := by
  have := compression_eq_zero (R := ℤ) P (number a c x) (c (x, s) * a (y, t)) n 1 hNP hPN
    (by rw [h.number_bilinear]; simp [hxy])
  simpa using this

/-- **No pair scattering.** Moving a pair with any labels from the site `y` to the site `x` has no
component between such states, up to the factor `2` by which it changes the occupation. -/
theorem _root_.CAR.pairTransfer_compression (h : CAR a c) {x y : V} (hxy : x ≠ y) (s t u v : S) (P : E)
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
theorem _root_.CAR.hop_mul_hop (h : CAR a c) {x y : V} (hxy : x ≠ y) :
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

end Hops

/-! ### The relations on states

A state is an element `w` of the algebra, acted on from the left. -/

section States

variable {V S E : Type*} [DecidableEq V] [DecidableEq S] [Fintype S] [Ring E] {a c : V × S → E}

omit [Fintype S] in
theorem _root_.CAR.ac_mul (h : CAR a c) (i j : V × S) (w : E) :
    a i * (c j * w) = (if i = j then w else 0) - c j * (a i * w) := by
  rw [← mul_assoc, h.ac, sub_mul, mul_assoc]; split_ifs <;> simp

/-- `K_xy` exchanges the labels: on a state with label `u` at `x` and `v` at `y` it gives the state
with `v` at `x` and `u` at `y`. -/
theorem _root_.CAR.exch_apply (h : CAR a c) {x y : V} (hxy : x ≠ y) (u v : S) (w : E)
    (hx : ∀ s, a (x, s) * w = 0) (hy : ∀ s, a (y, s) * w = 0) :
    exch a c x y * (c (x, u) * (c (y, v) * w)) = c (x, v) * (c (y, u) * w) := by
  have h1 : ∀ s, a (y, s) * (c (x, u) * (c (y, v) * w))
      = -(if s = v then c (x, u) * w else 0) := by
    intro s
    rw [h.ac_mul, h.ac_mul, hy]
    simp only [Prod.mk.injEq, Ne.symm hxy, false_and, true_and, if_false, mul_zero]
    split_ifs <;> simp
  have h2 : ∀ s t, a (x, t) * (c (y, s) * (c (x, u) * w))
      = -(if t = u then c (y, s) * w else 0) := by
    intro s t
    rw [h.ac_mul, h.ac_mul, hx]
    simp only [Prod.mk.injEq, hxy, false_and, true_and, if_false, mul_zero]
    split_ifs <;> simp
  have e : ∀ s t, c (x, s) * a (x, t) * (c (y, t) * a (y, s)) * (c (x, u) * (c (y, v) * w))
      = if s = v then (if t = u then c (x, s) * (c (y, t) * w) else 0) else 0 := by
    intro s t
    rw [mul_assoc, mul_assoc (c (y, t)), h1, mul_assoc]
    by_cases hs : s = v
    · simp only [hs, if_true, mul_neg, h2]
      split_ifs <;> simp
    · simp [hs]
  simp only [exch, sum_mul, e]
  rw [Finset.sum_eq_single v (fun s _ hs => by simp [hs]) (by simp),
    Finset.sum_eq_single u (fun t _ ht => by simp [ht]) (by simp)]
  simp

/-- One nucleon at `x`, from the left. -/
theorem _root_.CAR.number_mul_create (h : CAR a c) (x : V) (s : S) (w : E)
    (hw : ∀ t, a (x, t) * w = 0) : number a c x * (c (x, s) * w) = c (x, s) * w := by
  simp only [number, sum_mul, mul_assoc, h.ac_mul, hw, Prod.mk.injEq, true_and, mul_zero, sub_zero]
  rw [Finset.sum_eq_single s (fun t _ ht => by simp [ht]) (by simp)]
  simp

omit [Fintype S] in
theorem _root_.CAR.mul_annih_mul_create (h : CAR a c) {i j : V × S} (hij : i ≠ j) (w : E)
    (hw : w * c j = 0) : w * a i * c j = 0 := by
  rw [mul_assoc, h.ac, if_neg hij, zero_sub, mul_neg, ← mul_assoc, hw, zero_mul, neg_zero]

/-- One nucleon at `x`, from the right. -/
theorem _root_.CAR.annih_mul_number (h : CAR a c) (x : V) (s : S) (w : E)
    (hw : ∀ t, w * c (x, t) = 0) : w * a (x, s) * number a c x = w * a (x, s) := by
  have e : ∀ t, w * a (x, s) * (c (x, t) * a (x, t)) = if s = t then w * a (x, t) else 0 := by
    intro t
    rw [show w * a (x, s) * (c (x, t) * a (x, t)) = w * (a (x, s) * c (x, t)) * a (x, t) by
      noncomm_ring, h.ac, mul_sub, ← mul_assoc, hw]
    simp only [Prod.mk.injEq, true_and]
    split_ifs <;> simp
  simp [number, mul_sum, e]

end States

/-! ### Non-vacuity -/

section NonVacuity

variable {R V S : Type*} [CommRing R] [DecidableEq V] [DecidableEq S] [Fintype S]

/-- The projection onto one nucleon at `x` with label `s` and one at `y` with label `t`. -/
noncomputable def packedPair (R : Type*) [CommRing R] (x y : V) (s t : S) : FockEnd R (V × S) :=
  create (x, s) * (create (y, t) * vac) * (vac * annih (y, t) * annih (x, s))

/-- The hypotheses of `CAR.hop_compression` and `CAR.pairTransfer_compression` hold in the
exterior algebra, with `n = 1` and a projection that is not zero. -/
theorem packedPair_spec [Nontrivial R] {x y : V} (hxy : x ≠ y) (s t : S) :
    number annih create x * packedPair R x y s t = packedPair R x y s t ∧
      packedPair R x y s t * number annih create x = packedPair R x y s t ∧
      packedPair R x y s t * packedPair R x y s t = packedPair R x y s t ∧
      packedPair R x y s t ≠ 0 := by
  have h := fockCAR (R := R) (ι := V × S)
  have hL : annih (R := R) (y, t) * (annih (x, s) * (create (x, s) * (create (y, t) * vac)))
      = vac := by
    rw [h.ac_mul (x, s) (x, s), h.ac_mul (x, s) (y, t), annih_mul_vac]
    simp only [Prod.mk.injEq, hxy, false_and, if_true, if_false, mul_zero, sub_zero]
    rw [h.ac_mul, annih_mul_vac]; simp
  have hP : packedPair R x y s t * packedPair R x y s t = packedPair R x y s t := by
    unfold packedPair
    calc _ = create (x, s) * (create (y, t) * vac) * (vac * (annih (y, t) * (annih (x, s)
          * (create (x, s) * (create (y, t) * vac))))) * (vac * annih (y, t) * annih (x, s)) := by
            simp only [mul_assoc]
      _ = _ := by rw [hL, vac_mul_vac]; simp only [mul_assoc]; rw [← mul_assoc vac vac, vac_mul_vac,
                    ← mul_assoc vac vac, vac_mul_vac]
  refine ⟨?_, ?_, hP, fun h0 => ?_⟩
  · unfold packedPair
    rw [← mul_assoc, h.number_mul_create]
    intro u
    rw [h.ac_mul, annih_mul_vac]; simp [hxy]
  · unfold packedPair
    rw [mul_assoc, h.annih_mul_number]
    exact fun u => h.mul_annih_mul_create (by simp [Ne.symm hxy]) _ (vac_mul_create _)
  · have h1 : annih (R := R) (y, t) * (annih (x, s) * packedPair R x y s t
        * (create (x, s) * (create (y, t) * vac))) = vac := by
      unfold packedPair
      calc _ = (annih (y, t) * (annih (x, s) * (create (x, s) * (create (y, t) * vac))))
            * (vac * (annih (y, t) * (annih (x, s) * (create (x, s) * (create (y, t) * vac))))) := by
              simp only [mul_assoc]
        _ = _ := by rw [hL, vac_mul_vac, vac_mul_vac]
    rw [h0] at h1
    exact vac_ne_zero (R := R) (ι := V × S) (by rw [← h1]; simp)

end NonVacuity

end QOU.Nuclear.PackedNetwork
