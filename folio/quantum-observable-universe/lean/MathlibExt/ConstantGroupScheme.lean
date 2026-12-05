import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Tactic.Ring

/-!
# Finite constant group schemes, by their functor of points

For a finite group `G` the constant group scheme `G_S` has `S`-points a decomposition of `Spec S`
into `|G|` open-closed pieces labelled by `G`; algebraically a **partition of unity**
`e : G → S` of orthogonal idempotents summing to `1`. This file defines these partitions,
the convolution group law `(a*b).e k = ∑ g, a.e g * b.e (g⁻¹ k)`, and proves the group axioms
(any finite group, abelian or not: A₄, S₃, C₆, A₅, S₅). It is the functor of points; the coordinate
Hopf algebra `Rᴳ` is not constructed (Mathlib has none). Generic over a commutative ring, sorry-free.
-/

namespace MathlibExt.ConstantGroupScheme

open Finset

variable (G : Type*) [Group G] [Fintype G] [DecidableEq G] (S : Type*) [CommRing S]

/-- An `S`-point of the constant group scheme: a partition of unity indexed by `G`. -/
@[ext]
structure PU where
  e : G → S
  orth : ∀ g h, g ≠ h → e g * e h = 0
  sum_eq : ∑ g, e g = 1

variable {G S}

namespace PU

lemma mul_e_self (a : PU G S) (g : G) : a.e g * a.e g = a.e g := by
  have : a.e g = a.e g * ∑ h, a.e h := by rw [a.sum_eq, mul_one]
  conv_rhs => rw [this]
  rw [Finset.mul_sum, Finset.sum_eq_single g]
  · intro h _ hne; exact a.orth g h (Ne.symm hne)
  · intro h; exact absurd (Finset.mem_univ g) h

lemma mul_e (a : PU G S) (g h : G) : a.e g * a.e h = if g = h then a.e g else 0 := by
  by_cases hgh : g = h
  · subst hgh; simp [mul_e_self]
  · simp [hgh, a.orth g h hgh]

/-- Convolution product. -/
def mulE (a b : PU G S) (k : G) : S := ∑ g, a.e g * b.e (g⁻¹ * k)

lemma sum_shift (b : PU G S) (g : G) : ∑ k, b.e (g⁻¹ * k) = 1 := by
  rw [← b.sum_eq]
  exact Fintype.sum_equiv (Equiv.mulLeft g⁻¹) _ _ (fun _ => rfl)

instance : Mul (PU G S) where
  mul a b :=
    { e := mulE a b
      orth := by
        intro k k' hkk'
        unfold mulE
        rw [Finset.sum_mul_sum]
        refine Finset.sum_eq_zero fun g _ => Finset.sum_eq_zero fun g' _ => ?_
        by_cases hg : g = g'
        · subst hg
          have : b.e (g⁻¹ * k) * b.e (g⁻¹ * k') = 0 :=
            b.orth _ _ (fun h => hkk' (mul_left_cancel h))
          calc a.e g * b.e (g⁻¹ * k) * (a.e g * b.e (g⁻¹ * k'))
              = a.e g * a.e g * (b.e (g⁻¹ * k) * b.e (g⁻¹ * k')) := by ring
            _ = 0 := by rw [this, mul_zero]
        · calc a.e g * b.e (g⁻¹ * k) * (a.e g' * b.e (g'⁻¹ * k'))
              = a.e g * a.e g' * (b.e (g⁻¹ * k) * b.e (g'⁻¹ * k')) := by ring
            _ = 0 := by rw [a.orth g g' hg, zero_mul]
      sum_eq := by
        unfold mulE
        rw [Finset.sum_comm]
        simp_rw [← Finset.mul_sum, sum_shift, mul_one]
        exact a.sum_eq }

lemma mul_e' (a b : PU G S) (k : G) : (a * b).e k = ∑ g, a.e g * b.e (g⁻¹ * k) := rfl

instance : One (PU G S) where
  one :=
    { e := fun g => if g = 1 then 1 else 0
      orth := by
        intro g h hgh
        by_cases hg : g = 1
        · have : h ≠ 1 := fun h1 => hgh (hg.trans h1.symm)
          simp [this]
        · simp [hg]
      sum_eq := by simp }

lemma one_e (g : G) : (1 : PU G S).e g = if g = 1 then 1 else 0 := rfl

instance : Inv (PU G S) where
  inv a :=
    { e := fun g => a.e g⁻¹
      orth := fun g h hgh => a.orth _ _ (fun h' => hgh (inv_injective h'))
      sum_eq := by
        rw [← a.sum_eq]
        exact Fintype.sum_equiv (Equiv.inv G) _ _ (fun _ => rfl) }

lemma inv_e (a : PU G S) (g : G) : (a⁻¹).e g = a.e g⁻¹ := rfl

lemma mul_assoc' (a b c : PU G S) : a * b * c = a * (b * c) := by
  ext k
  simp only [mul_e']
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun g _ => ?_
  refine Fintype.sum_equiv (Equiv.mulLeft g⁻¹) _ _ (fun h => ?_)
  simp [mul_assoc, mul_inv_rev]

lemma one_mul' (a : PU G S) : 1 * a = a := by
  ext k
  simp only [mul_e', one_e]
  simp

lemma mul_one' (a : PU G S) : a * 1 = a := by
  ext k
  simp only [mul_e', one_e]
  rw [Finset.sum_eq_single k]
  · simp
  · intro g _ hg
    have : g⁻¹ * k ≠ 1 := fun h => hg (by simpa [eq_comm, inv_mul_eq_one] using h)
    simp [this]
  · intro h; exact absurd (Finset.mem_univ k) h

lemma inv_mul' (a : PU G S) : a⁻¹ * a = 1 := by
  ext k
  simp only [mul_e', inv_e, one_e]
  by_cases hk : k = 1
  · subst hk
    simp only [mul_one, if_true]
    calc ∑ g, a.e g⁻¹ * a.e g⁻¹ = ∑ g, a.e g⁻¹ := by simp [mul_e_self]
      _ = 1 := by rw [← a.sum_eq]; exact Fintype.sum_equiv (Equiv.inv G) _ _ (fun _ => rfl)
  · simp only [hk, if_false]
    refine Finset.sum_eq_zero fun g _ => a.orth _ _ ?_
    intro h
    apply hk
    have := congrArg (g * ·) h
    simpa using this.symm

instance : Group (PU G S) where
  mul_assoc := mul_assoc'
  one_mul := one_mul'
  mul_one := mul_one'
  inv_mul_cancel := inv_mul'

/-- The constant point at `g`: `e h = 1` if `h = g`, else `0`. -/
def const (g : G) : PU G S where
  e h := if h = g then 1 else 0
  orth := by
    intro x y hxy
    by_cases hx : x = g
    · have : y ≠ g := fun hy => hxy (hx.trans hy.symm)
      simp [this]
    · simp [hx]
  sum_eq := by simp

/-- Every element of `G` gives an `S`-point, multiplicatively. -/
def constHom : G →* PU G S where
  toFun := const
  map_one' := rfl
  map_mul' g h := by
    ext k
    simp only [mul_e', const]
    rw [Finset.sum_eq_single g]
    · by_cases hk : k = g * h
      · subst hk; simp
      · have : h ≠ g⁻¹ * k := fun e => hk (by rw [e]; simp)
        have h2 : g⁻¹ * k ≠ h := fun e => this e.symm
        simp [hk, h2]
    · intro x _ hx; simp [hx]
    · intro h'; exact absurd (Finset.mem_univ g) h'

end PU

end MathlibExt.ConstantGroupScheme
