import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The two-row idempotent `e_(2,2)` of four strands has trace two

Let `u₁, u₂, u₃` satisfy the Temperley–Lieb relations with loop value `δ` over a commutative
ring. The four elements

* `c₁₁ = u₁u₃`, `c₁₂ = u₁u₃u₂`, `c₂₁ = u₂u₁u₃`, `c₂₂ = u₂u₁u₃u₂`

are the diagrams "cup pattern `i` above cap pattern `j`" with no through strand, where pattern
`1` is two cups side by side and pattern `2` is one cup inside the other. They multiply through
the Gram matrix `[[δ², δ], [δ, δ²]]` of the two patterns, whose determinant is `δ²(δ² - 1)`.
When `δ(δ² - 1)` has an inverse `d`, the inverse Gram matrix gives the unit of this ideal,

  `e = d (δ (c₁₁ + c₂₂) - (c₁₂ + c₂₁))`,

which is the central idempotent of the partition `(2,2)`. A trace whose values are the loop
counts, `δ²` on `c₁₁` and `δ` on `c₁₂`, therefore takes the value `tr (G⁻¹ G) = 2` on `e`, the
number of cup patterns, whatever `δ` is. With `δ = [2]_q` this reads `tr e = f^λ s_λ(q, q⁻¹)`
with `f^λ = 2` and `s_λ(q, q⁻¹) = 1`.
-/

namespace MathlibExt.TLTwoTwo

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The Temperley–Lieb relations on three generators with loop value `δ`. -/
structure Rels (δ : R) (u₁ u₂ u₃ : A) : Prop where
  sq₁ : u₁ * u₁ = δ • u₁
  sq₂ : u₂ * u₂ = δ • u₂
  sq₃ : u₃ * u₃ = δ • u₃
  r₁₂ : u₁ * u₂ * u₁ = u₁
  r₂₁ : u₂ * u₁ * u₂ = u₂
  r₂₃ : u₂ * u₃ * u₂ = u₂
  r₃₂ : u₃ * u₂ * u₃ = u₃
  comm : u₁ * u₃ = u₃ * u₁

/-- The unit of the ideal of diagrams with no through strand. -/
def idem (δ d : R) (u₁ u₂ u₃ : A) : A :=
  d • (δ • (u₁ * u₃ + u₂ * (u₁ * u₃) * u₂) - (u₁ * u₃ * u₂ + u₂ * (u₁ * u₃)))

namespace Rels

variable {δ d : R} {u₁ u₂ u₃ : A}

/-- The product of the two outer cups. -/
theorem p_sq (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * (u₁ * u₃) = (δ * δ) • (u₁ * u₃) := by
  calc u₁ * u₃ * (u₁ * u₃) = u₁ * (u₃ * u₁) * u₃ := by simp only [mul_assoc]
    _ = (u₁ * u₁) * (u₃ * u₃) := by rw [← h.comm]; simp only [mul_assoc]
    _ = _ := by rw [h.sq₁, h.sq₃, smul_mul_smul_comm]

/-- One loop is lost when the two patterns meet. -/
theorem p_mid (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * u₂ * (u₁ * u₃) = δ • (u₁ * u₃) := by
  calc u₁ * u₃ * u₂ * (u₁ * u₃) = u₃ * u₁ * u₂ * (u₁ * u₃) := by rw [← h.comm]
    _ = u₃ * (u₁ * u₂ * u₁) * u₃ := by simp only [mul_assoc]
    _ = u₃ * u₁ * u₃ := by rw [h.r₁₂]
    _ = u₁ * (u₃ * u₃) := by rw [← h.comm, mul_assoc]
    _ = _ := by rw [h.sq₃, mul_smul_comm]

theorem u₁_p (h : Rels δ u₁ u₂ u₃) : u₁ * (u₁ * u₃) = δ • (u₁ * u₃) := by
  rw [← mul_assoc, h.sq₁, smul_mul_assoc]

theorem u₃_p (h : Rels δ u₁ u₂ u₃) : u₃ * (u₁ * u₃) = δ • (u₁ * u₃) := by
  rw [h.comm, ← mul_assoc, h.sq₃, smul_mul_assoc]

theorem p_u₁ (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * u₁ = δ • (u₁ * u₃) := by
  rw [h.comm, mul_assoc, h.sq₁, mul_smul_comm]

theorem p_u₃ (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * u₃ = δ • (u₁ * u₃) := by
  rw [mul_assoc, h.sq₃, mul_smul_comm]

theorem u₁_u₂_p (h : Rels δ u₁ u₂ u₃) : u₁ * (u₂ * (u₁ * u₃)) = u₁ * u₃ := by
  rw [← mul_assoc, ← mul_assoc, h.r₁₂]

theorem u₃_u₂_p (h : Rels δ u₁ u₂ u₃) : u₃ * (u₂ * (u₁ * u₃)) = u₁ * u₃ := by
  rw [h.comm, ← mul_assoc, ← mul_assoc, h.r₃₂]

theorem p_u₂_u₁ (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * u₂ * u₁ = u₁ * u₃ := by
  rw [h.comm, mul_assoc, mul_assoc, ← mul_assoc u₁, h.r₁₂]

theorem p_u₂_u₃ (h : Rels δ u₁ u₂ u₃) : u₁ * u₃ * u₂ * u₃ = u₁ * u₃ := by
  rw [mul_assoc, mul_assoc, ← mul_assoc u₃, h.r₃₂]

/-- `e` acts as the identity on the ideal, from the left. -/
theorem idem_mul_p (h : Rels δ u₁ u₂ u₃) (hd : d * (δ * (δ * δ - 1)) = 1) :
    idem δ d u₁ u₂ u₃ * (u₁ * u₃) = u₁ * u₃ := by
  have e1 : u₂ * (u₁ * u₃) * u₂ * (u₁ * u₃) = δ • (u₂ * (u₁ * u₃)) := by
    rw [mul_assoc u₂, mul_assoc u₂, h.p_mid, mul_smul_comm]
  have e2 : u₂ * (u₁ * u₃) * (u₁ * u₃) = (δ * δ) • (u₂ * (u₁ * u₃)) := by
    rw [mul_assoc u₂, h.p_sq, mul_smul_comm]
  have : idem δ d u₁ u₂ u₃ * (u₁ * u₃) = (d * (δ * (δ * δ - 1))) • (u₁ * u₃) := by
    rw [idem, smul_mul_assoc, sub_mul, smul_mul_assoc, add_mul, add_mul, h.p_sq, h.p_mid, e1, e2]
    module
  rw [this, hd, one_smul]

/-- `e` acts as the identity on the ideal, from the right. -/
theorem p_mul_idem (h : Rels δ u₁ u₂ u₃) (hd : d * (δ * (δ * δ - 1)) = 1) :
    u₁ * u₃ * idem δ d u₁ u₂ u₃ = u₁ * u₃ := by
  have e1 : u₁ * u₃ * (u₂ * (u₁ * u₃) * u₂) = δ • (u₁ * u₃ * u₂) := by
    rw [← mul_assoc, ← mul_assoc, h.p_mid, smul_mul_assoc]
  have e2 : u₁ * u₃ * (u₁ * u₃ * u₂) = (δ * δ) • (u₁ * u₃ * u₂) := by
    rw [← mul_assoc, h.p_sq, smul_mul_assoc]
  have e3 : u₁ * u₃ * (u₂ * (u₁ * u₃)) = δ • (u₁ * u₃) := by rw [← mul_assoc, h.p_mid]
  have : u₁ * u₃ * idem δ d u₁ u₂ u₃ = (d * (δ * (δ * δ - 1))) • (u₁ * u₃) := by
    rw [idem, mul_smul_comm, mul_sub, mul_smul_comm, mul_add, mul_add, h.p_sq, e1, e2, e3]
    module
  rw [this, hd, one_smul]

theorem comm₁ (h : Rels δ u₁ u₂ u₃) :
    u₁ * idem δ d u₁ u₂ u₃ = idem δ d u₁ u₂ u₃ * u₁ := by
  have a1 : u₁ * (u₂ * (u₁ * u₃) * u₂) = u₁ * u₃ * u₂ := by rw [← mul_assoc, h.u₁_u₂_p]
  have a2 : u₁ * (u₁ * u₃ * u₂) = δ • (u₁ * u₃ * u₂) := by
    rw [← mul_assoc, h.u₁_p, smul_mul_assoc]
  have b1 : u₂ * (u₁ * u₃) * u₂ * u₁ = u₂ * (u₁ * u₃) := by
    rw [mul_assoc u₂, mul_assoc u₂, h.p_u₂_u₁]
  have b2 : u₂ * (u₁ * u₃) * u₁ = δ • (u₂ * (u₁ * u₃)) := by
    rw [mul_assoc u₂, h.p_u₁, mul_smul_comm]
  rw [idem, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_add, mul_add, add_mul, add_mul, h.u₁_p, a1, a2, h.u₁_u₂_p, h.p_u₁, b1, h.p_u₂_u₁, b2]
  module

theorem comm₃ (h : Rels δ u₁ u₂ u₃) :
    u₃ * idem δ d u₁ u₂ u₃ = idem δ d u₁ u₂ u₃ * u₃ := by
  have a1 : u₃ * (u₂ * (u₁ * u₃) * u₂) = u₁ * u₃ * u₂ := by rw [← mul_assoc, h.u₃_u₂_p]
  have a2 : u₃ * (u₁ * u₃ * u₂) = δ • (u₁ * u₃ * u₂) := by
    rw [← mul_assoc, h.u₃_p, smul_mul_assoc]
  have b1 : u₂ * (u₁ * u₃) * u₂ * u₃ = u₂ * (u₁ * u₃) := by
    rw [mul_assoc u₂, mul_assoc u₂, h.p_u₂_u₃]
  have b2 : u₂ * (u₁ * u₃) * u₃ = δ • (u₂ * (u₁ * u₃)) := by
    rw [mul_assoc u₂, h.p_u₃, mul_smul_comm]
  rw [idem, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_add, mul_add, add_mul, add_mul, h.u₃_p, a1, a2, h.u₃_u₂_p, h.p_u₃, b1, h.p_u₂_u₃, b2]
  module

theorem comm₂ (h : Rels δ u₁ u₂ u₃) :
    u₂ * idem δ d u₁ u₂ u₃ = idem δ d u₁ u₂ u₃ * u₂ := by
  have a1 : u₂ * (u₂ * (u₁ * u₃) * u₂) = δ • (u₂ * (u₁ * u₃) * u₂) := by
    rw [← mul_assoc, ← mul_assoc, h.sq₂, smul_mul_assoc, smul_mul_assoc]
  have a2 : u₂ * (u₂ * (u₁ * u₃)) = δ • (u₂ * (u₁ * u₃)) := by
    rw [← mul_assoc, h.sq₂, smul_mul_assoc]
  have a3 : u₂ * (u₁ * u₃ * u₂) = u₂ * (u₁ * u₃) * u₂ := by rw [← mul_assoc]
  have b1 : u₂ * (u₁ * u₃) * u₂ * u₂ = δ • (u₂ * (u₁ * u₃) * u₂) := by
    rw [mul_assoc _ u₂ u₂, h.sq₂, mul_smul_comm]
  have b2 : u₁ * u₃ * u₂ * u₂ = δ • (u₁ * u₃ * u₂) := by
    rw [mul_assoc _ u₂ u₂, h.sq₂, mul_smul_comm]
  rw [idem, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_add, mul_add, add_mul, add_mul, a1, a2, a3, b1, b2]
  module

/-- `e` is idempotent. -/
theorem idem_mul_idem (h : Rels δ u₁ u₂ u₃) (hd : d * (δ * (δ * δ - 1)) = 1) :
    idem δ d u₁ u₂ u₃ * idem δ d u₁ u₂ u₃ = idem δ d u₁ u₂ u₃ := by
  have hp := h.idem_mul_p hd
  have hc := h.comm₂ (d := d)
  set e := idem δ d u₁ u₂ u₃ with he
  have h2 : e * (u₂ * (u₁ * u₃)) = u₂ * (u₁ * u₃) := by
    rw [← mul_assoc, ← hc, mul_assoc, hp]
  conv_lhs => rw [he]; arg 2; rw [idem]
  rw [← he, mul_smul_comm, mul_sub, mul_smul_comm, mul_add, mul_add, hp, h2,
    ← mul_assoc e (u₂ * (u₁ * u₃)) u₂, h2, ← mul_assoc e (u₁ * u₃) u₂, hp, he, idem]

/-- **The trace of `e_(2,2)` is two.** The functional is only asked to be cyclic and to count
loops on the two diagrams `u₁u₃` (two loops) and `u₁u₃u₂` (one loop). -/
theorem trace_idem (h : Rels δ u₁ u₂ u₃) (hd : d * (δ * (δ * δ - 1)) = 1) (t : A →ₗ[R] R)
    (hcyc : ∀ x y, t (x * y) = t (y * x)) (h₁ : t (u₁ * u₃) = δ * δ)
    (h₂ : t (u₁ * u₃ * u₂) = δ) : t (idem δ d u₁ u₂ u₃) = 2 := by
  have h₃ : t (u₂ * (u₁ * u₃)) = δ := by rw [hcyc, h₂]
  have h₄ : t (u₂ * (u₁ * u₃) * u₂) = δ * δ := by
    rw [hcyc, ← mul_assoc, h.sq₂, smul_mul_assoc, map_smul, h₃, smul_eq_mul]
  simp only [idem, map_smul, map_sub, map_add, h₁, h₂, h₃, h₄, smul_eq_mul]
  linear_combination 2 * hd

/-- The same trace after dividing by the four loops of the identity braid: `2 / δ⁴`. -/
theorem normalised_trace_idem (h : Rels δ u₁ u₂ u₃) (hd : d * (δ * (δ * δ - 1)) = 1)
    (t : A →ₗ[R] R) (hcyc : ∀ x y, t (x * y) = t (y * x)) {n : R}
    (h₁ : t (u₁ * u₃) = n * (δ * δ)) (h₂ : t (u₁ * u₃ * u₂) = n * δ) :
    t (idem δ d u₁ u₂ u₃) = 2 * n := by
  have h₃ : t (u₂ * (u₁ * u₃)) = n * δ := by rw [hcyc, h₂]
  have h₄ : t (u₂ * (u₁ * u₃) * u₂) = n * (δ * δ) := by
    rw [hcyc, ← mul_assoc, h.sq₂, smul_mul_assoc, map_smul, h₃, smul_eq_mul]; ring
  simp only [idem, map_smul, map_sub, map_add, h₁, h₂, h₃, h₄, smul_eq_mul]
  linear_combination 2 * n * hd

end Rels

/-! ### A model

The two cup patterns span a rank-two module on which the diagrams act by stacking, and the
ordinary trace of that action counts loops. So the hypotheses of `Rels.trace_idem` hold together
for every `δ`. -/

/-- `u₁` and `u₃` on the span of the two cup patterns. -/
def cellOuter (δ : R) : Module.End R (R × R) where
  toFun x := (δ * x.1 + x.2, 0)
  map_add' x y := by ext <;> simp; ring
  map_smul' r x := by ext <;> simp; ring

/-- `u₂` on the span of the two cup patterns. -/
def cellInner (δ : R) : Module.End R (R × R) where
  toFun x := (0, x.1 + δ * x.2)
  map_add' x y := by ext <;> simp; ring
  map_smul' r x := by ext <;> simp; ring

/-- The sum of the two diagonal coefficients. -/
def cellTrace : Module.End R (R × R) →ₗ[R] R where
  toFun f := (f (1, 0)).1 + (f (0, 1)).2
  map_add' f g := by simp; ring
  map_smul' r f := by simp; ring

theorem cell_rels (δ : R) : Rels δ (cellOuter δ) (cellInner δ) (cellOuter δ) := by
  constructor <;> refine LinearMap.ext fun x => ?_ <;>
    ext <;> simp [cellOuter, cellInner]

theorem cellTrace_cyclic (f g : Module.End R (R × R)) :
    cellTrace (f * g) = cellTrace (g * f) := by
  have key : ∀ (h : Module.End R (R × R)) (x : R × R),
      h x = x.1 • h (1, 0) + x.2 • h (0, 1) := fun h x => by
    rw [← map_smul, ← map_smul, ← map_add]; congr 1; ext <;> simp
  change (f (g (1, 0))).1 + (f (g (0, 1))).2 = (g (f (1, 0))).1 + (g (f (0, 1))).2
  rw [key f (g (1, 0)), key f (g (0, 1)), key g (f (1, 0)), key g (f (0, 1))]
  simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  ring

theorem cellTrace_two_loops (δ : R) : cellTrace (cellOuter δ * cellOuter δ) = δ * δ := by
  simp [cellTrace, cellOuter]

theorem cellTrace_one_loop (δ : R) :
    cellTrace (cellOuter δ * cellOuter δ * cellInner δ) = δ := by
  simp [cellTrace, cellOuter, cellInner]

end MathlibExt.TLTwoTwo
