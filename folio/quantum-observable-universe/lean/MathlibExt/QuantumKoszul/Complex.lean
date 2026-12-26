import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# The Koszul complex of a `q`-normal triple

Let `E` be an algebra over a commutative ring `R`, let `q` be a unit of `R` and `l ∈ R`. Three elements `b, c, a`
of `E` with

`b c = c b`, `a b = q b a`, `a c = q c a`

give a complex of free left `E`-modules

`0 → E --d₃--> E³ --d₂--> E³ --d₁--> E`,

`d₁ (x, y, z) = x b + y c + z (a - l)`,
`d₂ (x, y, z) = (y (a - q l) - x c, x b + z (a - q l), - q (y b + z c))`,
`d₃ w = (w (a - q² l), q w c, - q w b)`.

* `RightRegular`: `b` is right regular on `E`, `c` on `E / E b`, and `a - l` on `E / (E b + E c)`. Then the complex
  is exact except at the right end (`d₃_injective`, `exact₂`, `exact₁`).
* `LeftRegular`: the mirror condition, with `q² l` in place of `l`. Then the dual complex of right `E`-modules
  `E → E³ → E³ → E` is exact except at its right end (`dual_injective`, `dual_exact₁`, `dual_exact₂`).
-/

set_option autoImplicit false

namespace MathlibExt.QuantumKoszul

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- The relations of a `q`-normal triple: `b` and `c` commute and `a` commutes with both up to the factor `q`. -/
structure QTriple (q : Rˣ) (b c a : E) : Prop where
  bc : b * c = c * b
  ab : a * b = (q : R) • (b * a)
  ac : a * c = (q : R) • (c * a)

/-- `b`, `c`, `a - l` is a regular sequence for multiplication from the right. -/
structure RightRegular (l : R) (b c a : E) : Prop where
  reg₁ : ∀ x, x * b = 0 → x = 0
  reg₂ : ∀ x y, x * c = y * b → ∃ z, x = z * b
  reg₃ : ∀ x y z, x * (a - algebraMap R E l) = y * b + z * c → ∃ y' z', x = y' * b + z' * c

/-- `b`, `c`, `a - l` is a regular sequence for multiplication from the left. -/
structure LeftRegular (l : R) (b c a : E) : Prop where
  reg₁ : ∀ x, b * x = 0 → x = 0
  reg₂ : ∀ x y, c * x = b * y → ∃ z, x = b * z
  reg₃ : ∀ x y z, (a - algebraMap R E l) * x = b * y + c * z → ∃ y' z', x = b * y' + c * z'

section Maps

variable (q : Rˣ) (l : R) (b c a : E)

/-- `d₁ (x, y, z) = x b + y c + z (a - l)`. -/
def d₁ : (E × E × E) →ₗ[E] E where
  toFun v := v.1 * b + v.2.1 * c + v.2.2 * (a - algebraMap R E l)
  map_add' v w := by simp only [Prod.fst_add, Prod.snd_add, add_mul]; abel
  map_smul' e v := by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_add, mul_assoc, RingHom.id_apply]

/-- `d₂ (x, y, z) = (y (a - q l) - x c, x b + z (a - q l), - q (y b + z c))`. -/
def d₂ : (E × E × E) →ₗ[E] (E × E × E) where
  toFun v := (v.2.1 * (a - algebraMap R E (q * l)) - v.1 * c, v.1 * b + v.2.2 * (a - algebraMap R E (q * l)),
    -((q : R) • (v.2.1 * b + v.2.2 * c)))
  map_add' v w := by
    simp only [Prod.fst_add, Prod.snd_add, add_mul, smul_add, Prod.mk_add_mk, Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩ <;> abel
  map_smul' e v := by
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_add, mul_sub, mul_assoc, RingHom.id_apply,
      Prod.smul_mk, mul_neg, mul_smul_comm]

/-- `d₃ w = (w (a - q² l), q w c, - q w b)`. -/
def d₃ : E →ₗ[E] (E × E × E) where
  toFun w := (w * (a - algebraMap R E (q * (q * l))), (q : R) • (w * c), -((q : R) • (w * b)))
  map_add' v w := by
    simp only [add_mul, smul_add, Prod.mk_add_mk, Prod.mk.injEq, true_and]; abel
  map_smul' e v := by
    simp only [smul_eq_mul, mul_assoc, RingHom.id_apply, Prod.smul_mk, mul_neg, mul_smul_comm]

end Maps

variable {q : Rˣ} {l : R} {b c a : E}

/-- `(a - q r) b = q b (a - r)`. -/
theorem QTriple.sub_mul_b (h : QTriple q b c a) (r : R) :
    (a - algebraMap R E (q * r)) * b = (q : R) • (b * (a - algebraMap R E r)) := by
  rw [sub_mul, h.ab, mul_sub, smul_sub, ← Algebra.commutes r b, ← Algebra.smul_def, ← Algebra.smul_def, smul_smul]

/-- `(a - q r) c = q c (a - r)`. -/
theorem QTriple.sub_mul_c (h : QTriple q b c a) (r : R) :
    (a - algebraMap R E (q * r)) * c = (q : R) • (c * (a - algebraMap R E r)) := by
  rw [sub_mul, h.ac, mul_sub, smul_sub, ← Algebra.commutes r c, ← Algebra.smul_def, ← Algebra.smul_def, smul_smul]

theorem unit_smul_eq_zero {q : Rˣ} {x : E} (h : (q : R) • x = 0) : x = 0 := by
  rw [← one_smul R x, ← Units.inv_mul q, mul_smul, h, smul_zero]

theorem d₁_comp_d₂ (h : QTriple q b c a) (v : E × E × E) : d₁ l b c a (d₂ q l b c a v) = 0 := by
  obtain ⟨x, y, z⟩ := v
  change (y * (a - algebraMap R E (q * l)) - x * c) * b + (x * b + z * (a - algebraMap R E (q * l))) * c +
    -((q : R) • (y * b + z * c)) * (a - algebraMap R E l) = 0
  rw [sub_mul, add_mul, mul_assoc y, mul_assoc z, h.sub_mul_b, h.sub_mul_c, mul_assoc, mul_assoc, h.bc, neg_mul,
    smul_mul_assoc, add_mul, smul_add, mul_smul_comm, mul_smul_comm, mul_assoc, mul_assoc]
  abel

theorem d₂_comp_d₃ (h : QTriple q b c a) (w : E) : d₂ q l b c a (d₃ q l b c a w) = 0 := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · change (q : R) • (w * c) * (a - algebraMap R E (q * l)) - w * (a - algebraMap R E (q * (q * l))) * c = 0
    rw [mul_assoc w, h.sub_mul_c, mul_smul_comm, smul_mul_assoc, mul_assoc, sub_self]
  · change w * (a - algebraMap R E (q * (q * l))) * b + -((q : R) • (w * b)) * (a - algebraMap R E (q * l)) = 0
    rw [mul_assoc w, h.sub_mul_b, mul_smul_comm, neg_mul, smul_mul_assoc, mul_assoc, add_neg_cancel]
  · change -((q : R) • ((q : R) • (w * c) * b + -((q : R) • (w * b)) * c)) = 0
    rw [neg_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc, mul_assoc, h.bc, add_neg_cancel, smul_zero, neg_zero]

theorem d₃_injective (hr : RightRegular l b c a) : Function.Injective (d₃ q l b c a) :=
  (injective_iff_map_eq_zero _).2 fun w hw => hr.reg₁ w (unit_smul_eq_zero (q := q)
    (neg_eq_zero.1 (congrArg (fun v => v.2.2) hw)))

theorem exact₂ (h : QTriple q b c a) (hr : RightRegular l b c a) (v : E × E × E) (hv : d₂ q l b c a v = 0) :
    ∃ w, d₃ q l b c a w = v := by
  have h3 : v.2.1 * b + v.2.2 * c = 0 :=
    unit_smul_eq_zero (q := q) (neg_eq_zero.1 (congrArg (fun v => v.2.2) hv))
  obtain ⟨w, hw⟩ := hr.reg₂ v.2.2 (-v.2.1) (by rw [neg_mul]; exact eq_neg_of_add_eq_zero_right h3)
  have hy : v.2.1 = -(w * c) := by
    refine eq_neg_of_add_eq_zero_left (hr.reg₁ _ ?_)
    rw [add_mul, mul_assoc, ← h.bc, ← mul_assoc, ← hw, h3]
  refine ⟨-(((q⁻¹ : Rˣ) : R) • w), ?_⟩
  set u := d₃ q l b c a (-(((q⁻¹ : Rˣ) : R) • w)) with hu
  have hu1 : u.2.1 = v.2.1 := by
    change (q : R) • (-(((q⁻¹ : Rˣ) : R) • w) * c) = _
    rw [neg_mul, smul_neg, smul_mul_assoc, smul_smul, Units.mul_inv, one_smul, hy]
  have hu2 : u.2.2 = v.2.2 := by
    change -((q : R) • (-(((q⁻¹ : Rˣ) : R) • w) * b)) = _
    rw [neg_mul, smul_neg, smul_mul_assoc, smul_smul, Units.mul_inv, one_smul, neg_neg, hw]
  have h0 : d₂ q l b c a (u - v) = 0 := by rw [map_sub, hv, hu, d₂_comp_d₃ h, sub_zero]
  have h1 : (u - v).1 * b + (u - v).2.2 * (a - algebraMap R E (q * l)) = 0 := congrArg (fun v => v.2.1) h0
  rw [Prod.snd_sub, Prod.snd_sub, hu2, sub_self, zero_mul, add_zero] at h1
  exact Prod.ext (sub_eq_zero.1 (hr.reg₁ _ h1)) (Prod.ext hu1 hu2)

theorem exact₁ (h : QTriple q b c a) (hr : RightRegular l b c a) (v : E × E × E) (hv : d₁ l b c a v = 0) :
    ∃ w, d₂ q l b c a w = v := by
  have hv' : v.1 * b + v.2.1 * c + v.2.2 * (a - algebraMap R E l) = 0 := hv
  obtain ⟨y, z, hyz⟩ := hr.reg₃ v.2.2 (-v.1) (-v.2.1) (by
    rw [neg_mul, neg_mul, ← neg_add]; exact eq_neg_of_add_eq_zero_right hv')
  set p : E × E × E := (0, -(((q⁻¹ : Rˣ) : R) • y), -(((q⁻¹ : Rˣ) : R) • z)) with hp
  have hp3 : (d₂ q l b c a p).2.2 = v.2.2 := by
    change -((q : R) • (-(((q⁻¹ : Rˣ) : R) • y) * b + -(((q⁻¹ : Rˣ) : R) • z) * c)) = _
    rw [neg_mul, neg_mul, smul_mul_assoc, smul_mul_assoc, ← neg_add, ← smul_add, smul_neg, neg_neg, smul_smul,
      Units.mul_inv, one_smul, hyz]
  set r := v - d₂ q l b c a p with hrr
  have hr3 : r.2.2 = 0 := by rw [hrr, Prod.snd_sub, Prod.snd_sub, hp3, sub_self]
  have h0 : r.1 * b + r.2.1 * c + r.2.2 * (a - algebraMap R E l) = 0 := by
    change d₁ l b c a r = 0
    rw [hrr, map_sub, hv, d₁_comp_d₂ h, sub_zero]
  rw [hr3, zero_mul, add_zero] at h0
  obtain ⟨u, hu⟩ := hr.reg₂ r.2.1 (-r.1) (by rw [neg_mul]; exact eq_neg_of_add_eq_zero_right h0)
  have hr1 : r.1 = -(u * c) := by
    refine eq_neg_of_add_eq_zero_left (hr.reg₁ _ ?_)
    rw [add_mul, mul_assoc, ← h.bc, ← mul_assoc, ← hu, h0]
  refine ⟨(u, 0, 0) + p, ?_⟩
  rw [map_add, ← eq_sub_iff_add_eq, ← hrr]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · change 0 * _ - u * c = _
    rw [zero_mul, zero_sub, hr1]
  · change u * b + 0 * _ = _
    rw [zero_mul, add_zero, hu]
  · change -((q : R) • (0 * b + 0 * c)) = _
    rw [zero_mul, zero_mul, add_zero, smul_zero, neg_zero, hr3]

/-! ### The dual complex -/

theorem dual_injective (hr : LeftRegular (q * (q * l)) b c a) (t : E) (hb : b * t = 0) : t = 0 := hr.reg₁ t hb

/-- Exactness of the dual complex at the first `E³`. The hypotheses say that the row `u` kills the image of `d₂`. -/
theorem dual_exact₁ (h : QTriple q b c a) (hr : LeftRegular (q * (q * l)) b c a) (u₁ u₂ u₃ : E)
    (h1 : b * u₂ = c * u₁) (h2 : (a - algebraMap R E (q * l)) * u₁ = (q : R) • (b * u₃)) :
    ∃ t, u₁ = b * t ∧ u₂ = c * t ∧ u₃ = (a - algebraMap R E l) * t := by
  obtain ⟨t, ht⟩ := hr.reg₂ u₁ u₂ h1.symm
  refine ⟨t, ht, ?_, ?_⟩
  · refine sub_eq_zero.1 (hr.reg₁ _ ?_)
    rw [mul_sub, h1, ht, ← mul_assoc, ← mul_assoc, h.bc, sub_self]
  · refine sub_eq_zero.1 (hr.reg₁ _ (unit_smul_eq_zero (q := q) ?_))
    rw [mul_sub, smul_sub, ← h2, ht, ← mul_assoc, h.sub_mul_b, smul_mul_assoc, mul_assoc, sub_self]

/-- Exactness of the dual complex at the second `E³`. The hypothesis says that the row `u` kills the image of
`d₃`. -/
theorem dual_exact₂ (h : QTriple q b c a) (hr : LeftRegular (q * (q * l)) b c a) (u₁ u₂ u₃ : E)
    (h1 : (a - algebraMap R E (q * (q * l))) * u₁ + (q : R) • (c * u₂) = (q : R) • (b * u₃)) :
    ∃ t₁ t₂ t₃, u₁ = b * t₂ - c * t₁ ∧ u₂ = (a - algebraMap R E (q * l)) * t₁ - (q : R) • (b * t₃) ∧
      u₃ = (a - algebraMap R E (q * l)) * t₂ - (q : R) • (c * t₃) := by
  obtain ⟨t₂, t₁, ht⟩ := hr.reg₃ u₁ ((q : R) • u₃) (-((q : R) • u₂)) (by
    rw [mul_smul_comm, mul_neg, mul_smul_comm, ← sub_eq_add_neg, ← h1, add_sub_cancel_right])
  -- subtract the image of `(-t₁, t₂, 0)`
  have key : c * (u₂ - (a - algebraMap R E (q * l)) * (-t₁)) = b * (u₃ - (a - algebraMap R E (q * l)) * t₂) := by
    refine sub_eq_zero.1 (unit_smul_eq_zero (q := q) ?_)
    have e1 : (a - algebraMap R E (q * (q * l))) * u₁ = (q : R) • (b * ((a - algebraMap R E (q * l)) * t₂)) +
        (q : R) • (c * ((a - algebraMap R E (q * l)) * t₁)) := by
      rw [ht, mul_add, ← mul_assoc _ b t₂, ← mul_assoc _ c t₁, h.sub_mul_b, h.sub_mul_c, smul_mul_assoc, smul_mul_assoc, mul_assoc,
        mul_assoc]
    rw [e1] at h1
    rw [mul_neg, sub_neg_eq_add, mul_add, mul_sub, smul_sub, smul_add, smul_sub, ← h1]
    abel
  obtain ⟨s, hs⟩ := hr.reg₂ _ _ key
  have hs' : u₃ - (a - algebraMap R E (q * l)) * t₂ = c * s := by
    refine sub_eq_zero.1 (hr.reg₁ _ ?_)
    rw [mul_sub, ← key, hs, ← mul_assoc, ← mul_assoc, h.bc, sub_self]
  refine ⟨-t₁, t₂, -(((q⁻¹ : Rˣ) : R) • s), ?_, ?_, ?_⟩
  · rw [ht, mul_neg, sub_neg_eq_add]
  · rw [mul_neg b, mul_smul_comm, smul_neg, smul_smul, Units.mul_inv, one_smul, ← hs]; abel
  · rw [mul_neg c, mul_smul_comm, smul_neg, smul_smul, Units.mul_inv, one_smul, ← hs']; abel

end MathlibExt.QuantumKoszul
