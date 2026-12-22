/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# A₅ acts on the projective line

Let `K` be a field with a primitive fifth root of unity `z`, and `t = z + z⁴`. The Möbius maps

* `S : [x : y] ↦ [zx : y]`,
* `T : [x : y] ↦ [tx + y : x - ty]`,
* `U : [x : y] ↦ [-y : x]`

satisfy Klein's relations (`rel`), so they give a homomorphism `act` from `A₅` to the group of
permutations of the projective line. It is faithful (`act_injective`) and acts by Möbius maps
(`act_mem_mobius`).

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Group
import MathlibExt.KleinIcosahedral.Line
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

namespace KleinIcosahedral

variable {K : Type*} [Field K] {z : K}

theorem cyclo (hz : IsPrimitiveRoot z 5) : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0 := by
  have h1 : z - 1 ≠ 0 := sub_ne_zero.mpr (hz.ne_one (by decide))
  refine (mul_eq_zero.mp (?_ : (z - 1) * _ = 0)).resolve_left h1
  linear_combination hz.pow_eq_one

theorem five_ne (hz : IsPrimitiveRoot z 5) : (5 : K) ≠ 0 := by
  intro h5
  have h1 : z - 1 ≠ 0 := sub_ne_zero.mpr (hz.ne_one (by decide))
  apply pow_ne_zero 5 h1
  linear_combination hz.pow_eq_one + (-z ^ 4 + 2 * z ^ 3 - 2 * z ^ 2 + z) * h5

theorem golden (hz : IsPrimitiveRoot z 5) : (z + z ^ 4) ^ 2 + (z + z ^ 4) - 1 = 0 := by
  linear_combination (z ^ 4 - z ^ 3 + 2 * z - 1) * cyclo hz

theorem golden_ne (hz : IsPrimitiveRoot z 5) : (z + z ^ 4) ^ 2 + 1 ≠ 0 := by
  intro e
  apply five_ne hz
  have ht := golden hz
  generalize z + z ^ 4 = t at *
  linear_combination (3 + t) * e - (t + 2) * ht

/-- The rotation of order five. -/
def rS (hz : IsPrimitiveRoot z 5) : Equiv.Perm (Line K) :=
  mob z 0 0 1 (by simpa using hz.ne_zero (by decide))
/-- The half-turn `T`. -/
def rT (hz : IsPrimitiveRoot z 5) : Equiv.Perm (Line K) :=
  mob (z + z ^ 4) 1 1 (-(z + z ^ 4))
    (by intro e; apply golden_ne hz; linear_combination -e)
/-- The half-turn `U`. -/
def rU (K : Type*) [Field K] : Equiv.Perm (Line K) := mob 0 (-1) 1 0 (by simp)

/-- Two points with proportional coordinates are equal. -/
theorem pt_congr {x y X Y : K} {h : (x, y) ≠ (0 : K × K)} {H : (X, Y) ≠ (0 : K × K)}
    (e : x * Y = y * X) : pt x y h = pt X Y H := (pt_eq_iff h H).mpr e

theorem rS_pow_pt (hz : IsPrimitiveRoot z 5) (n : ℕ) (x y : K) (hv : (x, y) ≠ (0 : K × K)) :
    ∃ h, (rS hz ^ n) (pt x y hv) = pt (z ^ n * x) y h := by
  induction n with
  | zero => exact ⟨by simpa using hv, by simp⟩
  | succ n ih =>
    obtain ⟨h, e⟩ := ih
    have e' : (rS hz ^ (n + 1)) (pt x y hv) = pt (z * (z ^ n * x) + 0 * y)
        (0 * (z ^ n * x) + 1 * y) (lin_ne (by simpa using hz.ne_zero (by decide)) h) := by
      rw [pow_succ', Equiv.Perm.mul_apply, e]; rfl
    refine ⟨?_, e'.trans (pt_congr (by ring))⟩
    intro e0
    simp only [Prod.mk_eq_zero, mul_eq_zero, pow_eq_zero_iff', hz.ne_zero (by decide)] at e0 h
    exact hv (by simpa using e0)

theorem rT_pt (hz : IsPrimitiveRoot z 5) (x y : K) (hv : (x, y) ≠ (0 : K × K)) :
    ∃ h, rT hz (pt x y hv) = pt ((z + z ^ 4) * x + y) (x - (z + z ^ 4) * y) h := by
  refine ⟨?_, (mob_pt _ x y hv).trans (pt_congr (by ring))⟩
  have := lin_ne (a := z + z ^ 4) (b := 1) (c := 1) (d := -(z + z ^ 4))
    (by intro e; apply golden_ne hz; linear_combination -e) hv
  convert this using 2 <;> ring

theorem rU_pt (x y : K) (hv : (x, y) ≠ (0 : K × K)) :
    ∃ h, rU K (pt x y hv) = pt (-y) x h := by
  refine ⟨?_, (mob_pt _ x y hv).trans (pt_congr (by ring))⟩
  intro e
  simp only [Prod.mk_eq_zero, neg_eq_zero] at e
  exact hv (by simp [e])

theorem rel (hz : IsPrimitiveRoot z 5) : KleinRel (rS hz) (rT hz) (rU K) := by
  have h5 : z ^ 5 = 1 := hz.pow_eq_one
  have hc := cyclo hz
  have key : ∀ f g : Equiv.Perm (Line K),
      (∀ x y hv, f (pt x y hv) = g (pt x y hv)) → f = g :=
    fun f g h => Equiv.ext (Line.ind h)
  constructor
  · refine key _ _ fun x y hv => ?_
    obtain ⟨_, e⟩ := rS_pow_pt hz 5 x y hv
    rw [e, Equiv.Perm.one_apply]
    exact pt_congr (by rw [h5]; ring)
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rT_pt hz _ _ h1
    rw [Equiv.Perm.mul_apply, e1, e2, Equiv.Perm.one_apply]
    exact pt_congr (by ring)
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rU_pt x y hv
    obtain ⟨h2, e2⟩ := rU_pt _ _ h1
    rw [Equiv.Perm.mul_apply, e1, e2, Equiv.Perm.one_apply]
    exact pt_congr (by ring)
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rS_pow_pt hz 1 x y hv
    obtain ⟨h2, e2⟩ := rU_pt _ _ h1
    obtain ⟨h3, e3⟩ := rU_pt x y hv
    obtain ⟨h4, e4⟩ := rS_pow_pt hz 4 _ _ h3
    rw [pow_one] at e1
    rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, e1, e2, e3, e4]
    exact pt_congr (by linear_combination (x * y) * h5)
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rU_pt _ _ h1
    obtain ⟨h3, e3⟩ := rU_pt x y hv
    obtain ⟨h4, e4⟩ := rT_pt hz _ _ h3
    rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, e1, e2, e3, e4]
    exact pt_congr (by ring)
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rS_pow_pt hz 1 _ _ h1
    obtain ⟨h3, e3⟩ := rT_pt hz _ _ h2
    obtain ⟨k0, f0⟩ := rU_pt x y hv
    obtain ⟨k1, f1⟩ := rS_pow_pt hz 4 _ _ k0
    obtain ⟨k2, f2⟩ := rT_pt hz _ _ k1
    obtain ⟨k3, f3⟩ := rS_pow_pt hz 1 _ _ k2
    rw [pow_one] at e2 f3
    simp only [Equiv.Perm.mul_apply]
    rw [e1, e2, e3, f0, f1, f2, f3]
    refine pt_congr ?_
    linear_combination (x^2*(2*z^2 - z) + y^2*(z^13 - z^12) + z^10*(x*y + 3*y^2) + z^9*(-x^2 - 3*x*y - 3*y^2) 
      + z^8*(x^2 + 2*x*y + y^2) + z^7*(2*x*y + 2*y^2) + z^6*(-3*x^2 - 6*x*y - 2*y^2) + 
      z^5*(3*x^2 + 3*x*y + y^2) + z^4*(-x^2 + x*y) + z^3*(-2*x^2 - 2*x*y)) * hc
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rS_pow_pt hz 2 _ _ h1
    obtain ⟨h3, e3⟩ := rT_pt hz _ _ h2
    obtain ⟨k1, f1⟩ := rS_pow_pt hz 3 _ _ hv
    obtain ⟨k2, f2⟩ := rT_pt hz _ _ k1
    obtain ⟨k3, f3⟩ := rS_pow_pt hz 3 _ _ k2
    simp only [Equiv.Perm.mul_apply]
    rw [e1, e2, e3, f1, f2, f3]
    refine pt_congr ?_
    linear_combination (x^2*(-z^12 - 2*z^9) + x*(-y*z^14 + y*z^13 - y*z) + y^2*z^5 + z^11*(x^2 - 3*x*y) + 
      z^10*(x^2 + 2*x*y) + z^8*(x^2 - 3*x*y) + z^7*(x^2 + x*y - y^2) + z^4*(-x^2 - x*y - 
      y^2) + z^3*(x^2 - y^2) + z^2*(x*y + y^2)) * hc
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rS_pow_pt hz 3 _ _ h1
    obtain ⟨h3, e3⟩ := rT_pt hz _ _ h2
    obtain ⟨k1, f1⟩ := rS_pow_pt hz 2 _ _ hv
    obtain ⟨k2, f2⟩ := rT_pt hz _ _ k1
    obtain ⟨k3, f3⟩ := rS_pow_pt hz 2 _ _ k2
    simp only [Equiv.Perm.mul_apply]
    rw [e1, e2, e3, f1, f2, f3]
    refine pt_congr ?_
    linear_combination (x^2*(-z^11 - 2*z^8) + x*(-y*z^12 - y*z) + z^10*(x^2 + x*y) + z^9*(x^2 - 3*x*y) + 
      z^7*(x^2 + x*y - y^2) + z^6*(x^2 - 2*x*y) + z^5*(x*y + y^2) + z^4*(-x*y - y^2) + 
      z^3*(-x^2 - y^2) + z^2*(x^2 + x*y + y^2)) * hc
  · refine key _ _ fun x y hv => ?_
    obtain ⟨h1, e1⟩ := rT_pt hz x y hv
    obtain ⟨h2, e2⟩ := rS_pow_pt hz 4 _ _ h1
    obtain ⟨h3, e3⟩ := rT_pt hz _ _ h2
    obtain ⟨k0, f0⟩ := rU_pt x y hv
    obtain ⟨k1, f1⟩ := rS_pow_pt hz 1 _ _ k0
    obtain ⟨k2, f2⟩ := rT_pt hz _ _ k1
    obtain ⟨k3, f3⟩ := rS_pow_pt hz 4 _ _ k2
    rw [pow_one] at f1
    simp only [Equiv.Perm.mul_apply]
    rw [e1, e2, e3, f0, f1, f2, f3]
    refine pt_congr ?_
    linear_combination (x^2*(z^11 - z^4) + z^13*(x*y + y^2) + z^12*(-x^2 - x*y - y^2) + z^10*(2*x*y + 3*y^2) + 
      z^9*(-3*x^2 - 4*x*y - 2*y^2) + z^8*(2*x^2 + x*y) + z^7*(2*x*y + 2*y^2) + z^6*(-2*x^2 - 
      5*x*y - 2*y^2) + z^5*(2*x^2 + 2*x*y + y^2) + z^3*(-x*y - y^2) + z^2*(x^2 + 2*x*y + 
      y^2) + z*(-x^2 - x*y)) * hc

/-- The icosahedral action of `A₅` on the projective line. -/
noncomputable def act (hz : IsPrimitiveRoot z 5) : A5 →* Equiv.Perm (Line K) := homOfRel (rel hz)

theorem act_injective (hz : IsPrimitiveRoot z 5) : Function.Injective (act hz) := by
  refine homOfRel_injective (rel hz) fun e => hz.ne_one (by decide) ?_
  obtain ⟨h1, e1⟩ := rS_pow_pt hz 1 1 1 (by simp)
  rw [pow_one, e, Equiv.Perm.one_apply, pt_eq_iff] at e1
  linear_combination -e1

theorem act_mem_mobius (hz : IsPrimitiveRoot z 5) (g : A5) : act hz g ∈ mobius K :=
  homOfRel_mem (rel hz) (mobius K) ⟨_, _, _, _, _, rfl⟩ ⟨_, _, _, _, _, rfl⟩ ⟨_, _, _, _, _, rfl⟩ g

end KleinIcosahedral
