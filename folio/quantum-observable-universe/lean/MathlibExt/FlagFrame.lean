import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Star.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases

/-!
# An invariant frame on the big cell of the flags in three-space

Let `S` be a commutative ring with an involution. The coordinates `u = (a, b, c)` describe the flag
of the line `[1, a, b]` (`ptP u`) in the plane that the covector `(a c - b, -c, 1)` (`ptQ u`)
defines. A linear map `B` and its contragredient `B'` act on the flags by a projective map (`act`),
with differential `dact`.

For a unitary `B`, three tangent vectors `ff u`, `ee u`, `gg` at `u` move to multiples of the
vectors at `act u` (`dact_ff`, `dact_ee`, `dact_gg`). They span three complex lines, the sum of
which is the tangent space (`decomp`). Each invariant tensor on the flag manifold of `SU(3)` is a
formula in the three coordinates `sa`, `be`, `tc` of a tangent vector.

The inverses of `P · P*` and `Q · Q*` are parameters `n` and `m`, so there is no division.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3 and §5.
-/

namespace MathlibExt.FlagFrame

theorem funext3 {α : Type*} {x y : Fin 3 → α} (h0 : x 0 = y 0) (h1 : x 1 = y 1) (h2 : x 2 = y 2) :
    x = y := by
  funext i; fin_cases i <;> assumption

variable {S : Type*} [CommRing S]

/-- The point `[1, a, b]`. -/
def ptP (u : Fin 3 → S) : Fin 3 → S := ![1, u 0, u 1]

/-- The covector `(a c - b, -c, 1)`. -/
def ptQ (u : Fin 3 → S) : Fin 3 → S := ![u 0 * u 2 - u 1, -u 2, 1]

/-- The differential of `ptP`. -/
def dP (v : Fin 3 → S) : Fin 3 → S := ![0, v 0, v 1]

/-- The differential of `ptQ`. -/
def dQ (u v : Fin 3 → S) : Fin 3 → S := ![u 0 * v 2 + u 2 * v 0 - v 1, -v 2, 0]

/-- The contact coordinate `v₁ - c v₀`. -/
def be (u v : Fin 3 → S) : S := v 1 - u 2 * v 0

/-- The tangent vector of the first fibre. -/
def ff (u : Fin 3 → S) : Fin 3 → S := ![1, u 2, 0]

/-- The tangent vector of the second fibre. -/
def gg : Fin 3 → S := ![0, 0, 1]

section Components

variable (u v : Fin 3 → S)

@[simp] theorem ptP_0 : ptP u 0 = 1 := rfl
@[simp] theorem ptP_1 : ptP u 1 = u 0 := rfl
@[simp] theorem ptP_2 : ptP u 2 = u 1 := rfl
@[simp] theorem ptQ_0 : ptQ u 0 = u 0 * u 2 - u 1 := rfl
@[simp] theorem ptQ_1 : ptQ u 1 = -u 2 := rfl
@[simp] theorem ptQ_2 : ptQ u 2 = 1 := rfl
@[simp] theorem dP_0 : dP v 0 = 0 := rfl
@[simp] theorem dP_1 : dP v 1 = v 0 := rfl
@[simp] theorem dP_2 : dP v 2 = v 1 := rfl
@[simp] theorem dQ_0 : dQ u v 0 = u 0 * v 2 + u 2 * v 0 - v 1 := rfl
@[simp] theorem dQ_1 : dQ u v 1 = -v 2 := rfl
@[simp] theorem dQ_2 : dQ u v 2 = 0 := rfl
@[simp] theorem ff_0 : ff u 0 = 1 := rfl
@[simp] theorem ff_1 : ff u 1 = u 2 := rfl
@[simp] theorem ff_2 : ff u 2 = 0 := rfl
@[simp] theorem gg_0 : (gg : Fin 3 → S) 0 = 0 := rfl
@[simp] theorem gg_1 : (gg : Fin 3 → S) 1 = 0 := rfl
@[simp] theorem gg_2 : (gg : Fin 3 → S) 2 = 1 := rfl

end Components

theorem dot3 (x y : Fin 3 → S) : dotProduct x y = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 :=
  Fin.sum_univ_three _

theorem dot_ptP_ptQ (u : Fin 3 → S) : dotProduct (ptP u) (ptQ u) = 0 := by
  rw [dot3]; simp only [ptP_0, ptP_1, ptP_2, ptQ_0, ptQ_1, ptQ_2]; ring

theorem be_ff (u : Fin 3 → S) : be u (ff u) = 0 := by simp [be]

theorem be_gg (u : Fin 3 → S) : be u gg = 0 := by simp [be]

theorem be_comb (u v w z : Fin 3 → S) (x y t : S) :
    be u (x • v + y • w + t • z) = x * be u v + y * be u w + t * be u z := by
  simp only [be, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

/-! ## The action -/

/-- The action on the coordinates; `l` and `k` are the inverses of `(B P)₀` and `(B' Q)₂`. -/
def act (B B' : (Fin 3 → S) →ₗ[S] (Fin 3 → S)) (l k : S) (u : Fin 3 → S) : Fin 3 → S :=
  ![l * B (ptP u) 1, l * B (ptP u) 2, -(k * B' (ptQ u) 1)]

/-- The differential of the action. -/
def dact (B B' : (Fin 3 → S) →ₗ[S] (Fin 3 → S)) (l k : S) (u v : Fin 3 → S) : Fin 3 → S :=
  ![l * (B (dP v) 1 - act B B' l k u 0 * B (dP v) 0),
    l * (B (dP v) 2 - act B B' l k u 1 * B (dP v) 0),
    -(k * (B' (dQ u v) 1 + act B B' l k u 2 * B' (dQ u v) 2))]

section Components

variable (B B' : (Fin 3 → S) →ₗ[S] (Fin 3 → S)) (l k : S) (u v : Fin 3 → S)

theorem act_0 : act B B' l k u 0 = l * B (ptP u) 1 := rfl
theorem act_1 : act B B' l k u 1 = l * B (ptP u) 2 := rfl
theorem act_2 : act B B' l k u 2 = -(k * B' (ptQ u) 1) := rfl
theorem dact_0 : dact B B' l k u v 0 =
    l * (B (dP v) 1 - act B B' l k u 0 * B (dP v) 0) := rfl
theorem dact_1 : dact B B' l k u v 1 =
    l * (B (dP v) 2 - act B B' l k u 1 * B (dP v) 0) := rfl
theorem dact_2 : dact B B' l k u v 2 =
    -(k * (B' (dQ u v) 1 + act B B' l k u 2 * B' (dQ u v) 2)) := rfl

end Components

variable {B B' : (Fin 3 → S) →ₗ[S] (Fin 3 → S)} {l k : S} {u : Fin 3 → S}

theorem dact_comb (v w z : Fin 3 → S) (x y t : S) :
    dact B B' l k u (x • v + y • w + t • z) =
      x • dact B B' l k u v + y • dact B B' l k u w + t • dact B B' l k u z := by
  have h1 : dP (x • v + y • w + t • z) = x • dP v + y • dP w + t • dP z := by
    refine funext3 ?_ ?_ ?_ <;> simp
  have h2 : dQ u (x • v + y • w + t • z) = x • dQ u v + y • dQ u w + t • dQ u z := by
    refine funext3 ?_ ?_ ?_ <;> simp <;> ring
  refine funext3 ?_ ?_ ?_ <;>
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, dact_0, dact_1, dact_2, h1, h2, map_add,
    map_smul] <;> ring

variable (hB : ∀ x y, crossProduct (B x) (B y) = B' (crossProduct x y))
  (hB' : ∀ x y, crossProduct (B' x) (B' y) = B (crossProduct x y))
  (hd : ∀ x y, dotProduct (B x) (B' y) = dotProduct x y)
  (hl : l * B (ptP u) 0 = 1) (hk : k * B' (ptQ u) 2 = 1)

include hl in
theorem ptP_act : ptP (act B B' l k u) = l • B (ptP u) :=
  funext3 hl.symm rfl rfl

include hd hl hk in
theorem ptQ_act : ptQ (act B B' l k u) = k • B' (ptQ u) := by
  have h := hd (ptP u) (ptQ u)
  rw [dot_ptP_ptQ, dot3] at h
  refine funext3 ?_ ?_ hk.symm
  · rw [ptQ_0, act_0, act_1, act_2, Pi.smul_apply, smul_eq_mul]
    linear_combination (-l * k) * h + k * B' (ptQ u) 0 * hl + l * B (ptP u) 2 * hk
  · rw [ptQ_1, act_2, neg_neg]; rfl

theorem cross0 (x y : Fin 3 → S) : crossProduct x y 0 = x 1 * y 2 - x 2 * y 1 := by
  rw [cross_apply]; rfl

theorem cross1 (x y : Fin 3 → S) : crossProduct x y 1 = x 2 * y 0 - x 0 * y 2 := by
  rw [cross_apply]; rfl

theorem cross2 (x y : Fin 3 → S) : crossProduct x y 2 = x 0 * y 1 - x 1 * y 0 := by
  rw [cross_apply]; rfl

include hB hl hk in
theorem dact_ff : dact B B' l k u (ff u) = (B' (ptQ u) 2 * l * l) • ff (act B B' l k u) := by
  have h1 : crossProduct (ptP u) (dP (ff u)) = ptQ u := by
    refine funext3 ?_ ?_ ?_ <;> simp [cross0, cross1, cross2]
  have h2 : dQ u (ff u) = 0 := by refine funext3 ?_ ?_ ?_ <;> simp
  have h3 := hB (ptP u) (dP (ff u))
  rw [h1] at h3
  have h4 := congrFun h3 1
  have h5 := congrFun h3 2
  rw [cross1] at h4
  rw [cross2] at h5
  refine funext3 ?_ ?_ ?_
  · rw [dact_0, act_0, Pi.smul_apply, smul_eq_mul, ff_0]
    linear_combination l * l * h5 - l * B (dP (ff u)) 1 * hl
  · rw [dact_1, act_1, Pi.smul_apply, smul_eq_mul, ff_1, act_2]
    linear_combination (-l * l) * h4 - l * B (dP (ff u)) 2 * hl + l * l * B' (ptQ u) 1 * hk
  · rw [dact_2, h2, Pi.smul_apply, ff_2, map_zero]; simp

include hB' hk in
theorem dact_gg : dact B B' l k u gg = (B (ptP u) 0 * k * k) • gg := by
  have h1 : crossProduct (ptQ u) (dQ u gg) = ptP u := by
    refine funext3 ?_ ?_ ?_ <;> simp [cross0, cross1, cross2]
    ring
  have h2 : dP (gg : Fin 3 → S) = 0 := by refine funext3 ?_ ?_ ?_ <;> simp
  have h3 := congrFun (hB' (ptQ u) (dQ u gg)) 0
  rw [h1, cross0] at h3
  refine funext3 ?_ ?_ ?_
  · rw [dact_0, h2, map_zero]; simp
  · rw [dact_1, h2, map_zero]; simp
  · rw [dact_2, act_2, Pi.smul_apply, smul_eq_mul, gg_2]
    linear_combination k * k * h3 + k * B' (dQ u gg) 1 * hk

/-! ## The frame -/

variable [StarRing S]

/-- The tangent vector that is orthogonal to the two fibres. -/
def ee (n m : S) (u : Fin 3 → S) : Fin 3 → S :=
  ![m * (star (ptQ u 1) - star (ptQ u 0) * u 0), m * (star (ptQ u 2) - star (ptQ u 0) * u 1),
    n * (star (u 0) + star (u 1) * u 2)]

/-- The coordinate along `ff`. -/
def sa (n m : S) (u v : Fin 3 → S) : S := v 0 - be u v * ee n m u 0

/-- The coordinate along `gg`. -/
def tc (n m : S) (u v : Fin 3 → S) : S := v 2 - be u v * ee n m u 2

section Components

variable (n m : S) (u : Fin 3 → S)

theorem ee_0 : ee n m u 0 = m * (star (ptQ u 1) - star (ptQ u 0) * u 0) := rfl
theorem ee_1 : ee n m u 1 = m * (star (ptQ u 2) - star (ptQ u 0) * u 1) := rfl
theorem ee_2 : ee n m u 2 = n * (star (u 0) + star (u 1) * u 2) := rfl

end Components

theorem be_ee {n m : S} {u : Fin 3 → S} (hm : m * dotProduct (ptQ u) (star (ptQ u)) = 1) :
    be u (ee n m u) = 1 := by
  rw [← hm, dot3]
  simp only [be, ee_0, ee_1, Pi.star_apply, ptQ_0, ptQ_1, ptQ_2]
  ring

/-- **The three lines span the tangent space.** -/
theorem decomp {n m : S} {u : Fin 3 → S} (hm : m * dotProduct (ptQ u) (star (ptQ u)) = 1)
    (v : Fin 3 → S) :
    v = sa n m u v • ff u + be u v • ee n m u + tc n m u v • gg := by
  have h := be_ee (n := n) hm
  rw [be] at h
  funext i
  fin_cases i
  · change v 0 = sa n m u v * ff u 0 + be u v * ee n m u 0 + tc n m u v * (gg : Fin 3 → S) 0
    rw [sa, ff_0, gg_0]; ring
  · change v 1 = sa n m u v * ff u 1 + be u v * ee n m u 1 + tc n m u v * (gg : Fin 3 → S) 1
    rw [sa, be, ff_1, gg_1]
    linear_combination (-(v 1 - u 2 * v 0)) * h
  · change v 2 = sa n m u v * ff u 2 + be u v * ee n m u 2 + tc n m u v * (gg : Fin 3 → S) 2
    rw [tc, ff_2, gg_2]; ring

/-- The coordinates of a combination of the three vectors. -/
theorem coords {n m : S} {u : Fin 3 → S} (hm : m * dotProduct (ptQ u) (star (ptQ u)) = 1)
    (x y t : S) :
    sa n m u (x • ff u + y • ee n m u + t • gg) = x ∧
      be u (x • ff u + y • ee n m u + t • gg) = y ∧
      tc n m u (x • ff u + y • ee n m u + t • gg) = t := by
  have h : be u (x • ff u + y • ee n m u + t • gg) = y := by
    rw [be_comb, be_ff, be_gg, be_ee hm]; ring
  refine ⟨?_, h, ?_⟩
  · rw [sa, h]; simp
  · rw [tc, h]; simp

variable (hs : ∀ x, star (B x) = B' (star x))

include hd hs hl hk in
theorem dact_ee {n m : S} (hn : n * dotProduct (ptP u) (star (ptP u)) = 1)
    (hm : m * dotProduct (ptQ u) (star (ptQ u)) = 1) :
    dact B B' l k u (ee n m u) = (l * k) •
      ee (n * (B (ptP u) 0 * star (B (ptP u) 0))) (m * (B' (ptQ u) 2 * star (B' (ptQ u) 2)))
        (act B B' l k u) := by
  have hs' (x : Fin 3 → S) : star (B' x) = B (star x) := by
    rw [← star_star x, ← hs, star_star, star_star]
  have h1 : dP (ee n m u) = m • star (ptQ u) - (m * star (ptQ u 0)) • ptP u := by
    refine funext3 ?_ ?_ ?_
    · simp
    · simp [ee_0]; ring
    · simp [ee_1]; ring
  have h2 : dQ u (ee n m u) = (n * star (u 1)) • ptQ u - n • star (ptP u) := by
    have h := be_ee (n := n) hm
    rw [be] at h
    rw [dot3] at hn
    simp only [Pi.star_apply, ptP_0, ptP_1, ptP_2, star_one] at hn
    refine funext3 ?_ ?_ ?_
    · simp only [dQ_0, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.star_apply, ptQ_0, ptP_0,
        star_one, ee_2]
      linear_combination hn - h
    · simp only [dQ_1, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.star_apply, ptQ_1, ptP_1, ee_2]
      ring
    · simp only [dQ_2, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.star_apply, ptQ_2, ptP_2]
      ring
  have e1 (i : Fin 3) : B (star (ptQ u)) i = star (B' (ptQ u) i) := by rw [← hs']; rfl
  have e2 (i : Fin 3) : B' (star (ptP u)) i = star (B (ptP u) i) := by rw [← hs]; rfl
  have q (i : Fin 3) : ptQ (act B B' l k u) i = k * B' (ptQ u) i :=
    congrFun (ptQ_act hd hl hk) i
  have sl : star l * star (B (ptP u) 0) = 1 := by rw [← star_mul', hl, star_one]
  have sk : star k * star (B' (ptQ u) 2) = 1 := by rw [← star_mul', hk, star_one]
  refine funext3 ?_ ?_ ?_
  · rw [dact_0, h1, Pi.smul_apply, smul_eq_mul, ee_0, q, q, star_mul', star_mul', act_0]
    simp only [map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, e1]
    linear_combination l * m * star (ptQ u 0) * B (ptP u) 1 * hl -
      l * m * (star (B' (ptQ u) 1) - l * B (ptP u) 1 * star (B' (ptQ u) 0)) *
        (star k * star (B' (ptQ u) 2) * hk + sk)
  · rw [dact_1, h1, Pi.smul_apply, smul_eq_mul, ee_1, q, q, star_mul', star_mul', act_1]
    simp only [map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, e1]
    linear_combination l * m * star (ptQ u 0) * B (ptP u) 2 * hl -
      l * m * (star (B' (ptQ u) 2) - l * B (ptP u) 2 * star (B' (ptQ u) 0)) *
        (star k * star (B' (ptQ u) 2) * hk + sk)
  · rw [dact_2, h2, Pi.smul_apply, smul_eq_mul, ee_2, act_0, act_1, act_2, star_mul', star_mul']
    simp only [map_sub, map_smul, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, e2]
    linear_combination k * n * star (u 1) * B' (ptQ u) 1 * hk -
      k * n * (star (B (ptP u) 1) - k * B' (ptQ u) 1 * star (B (ptP u) 2)) *
        (star l * star (B (ptP u) 0) * hl + sl)

include hB hB' hd hs hl hk in
/-- **The coordinates of a tangent vector change by factors** under a unitary map. -/
theorem coords_dact {n m : S} (hn : n * dotProduct (ptP u) (star (ptP u)) = 1)
    (hm : m * dotProduct (ptQ u) (star (ptQ u)) = 1) (v : Fin 3 → S) :
    let n' := n * (B (ptP u) 0 * star (B (ptP u) 0))
    let m' := m * (B' (ptQ u) 2 * star (B' (ptQ u) 2))
    let u' := act B B' l k u
    sa n' m' u' (dact B B' l k u v) = B' (ptQ u) 2 * l * l * sa n m u v ∧
      be u' (dact B B' l k u v) = l * k * be u v ∧
      tc n' m' u' (dact B B' l k u v) = B (ptP u) 0 * k * k * tc n m u v := by
  intro n' m' u'
  have h1 : m' * dotProduct (ptQ u') (star (ptQ u')) = 1 := by
    have h2 : dotProduct (ptQ u') (star (ptQ u')) =
        k * star k * dotProduct (ptQ u) (star (ptQ u)) := by
      have h3 : star (B' (ptQ u)) = B (star (ptQ u)) := by
        rw [← star_star (ptQ u), ← hs, star_star, star_star]
      rw [ptQ_act hd hl hk, star_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul,
        h3, dotProduct_comm (B' (ptQ u)), hd, dotProduct_comm (star (ptQ u))]
      ring
    have sk : star k * star (B' (ptQ u) 2) = 1 := by rw [← star_mul', hk, star_one]
    rw [h2]
    linear_combination (k * B' (ptQ u) 2 * (star k * star (B' (ptQ u) 2))) * hm +
      star k * star (B' (ptQ u) 2) * hk + sk
  have h2 : dact B B' l k u v = (B' (ptQ u) 2 * l * l * sa n m u v) • ff u' +
      (l * k * be u v) • ee n' m' u' + (B (ptP u) 0 * k * k * tc n m u v) • gg := by
    conv_lhs => rw [decomp (n := n) hm v, dact_comb, dact_ff hB hl hk, dact_gg hB' hk,
      dact_ee hd hl hk hs hn hm]
    module
  rw [h2]
  exact coords h1 _ _ _

end MathlibExt.FlagFrame
