import Mathlib.LinearAlgebra.Prod
import Mathlib.Algebra.Group.Subgroup.Defs
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `SL₂(ℂ)` as the automorphisms of `ℂ²` of determinant one

An endomorphism `g` of `ℂ²` is read through its four entries
`e00 g = (g (1,0)).1`, `e10 g = (g (1,0)).2`, `e01 g = (g (0,1)).1`, `e11 g = (g (0,1)).2`, so that
`g (x, y) = (e00 g x + e01 g y, e10 g x + e11 g y)` (`apply_eq`). The entries of a composite are
the usual sums of products (`e00_mul`, …), and `detE g = e00 g e11 g − e01 g e10 g` is
multiplicative. `SL2` is the subgroup of linear automorphisms with `detE = 1`. No matrix is
used.

The three generators are `Tm b : (x, y) ↦ (x + b y, y)`, `Dm λ : (x, y) ↦ (λ x, λ⁻¹ y)` and
`Jm : (x, y) ↦ (−y, x)`. Every element is `Dm · Tm` (when `e10 = 0`) or `Tm · Jm · Dm · Tm`
(`factor_upper`, `factor_lower`), and each generator is a square (`Tm_sq`, `Dm_sq`, `Jm_sq`).
-/

namespace QOU.HyperbolicVolume

/-- `ℂ²`. -/
abbrev C2 := ℂ × ℂ

section Entries

variable (g h : Module.End ℂ C2)

/-- The four entries of an endomorphism of `ℂ²`. -/
def e00 : ℂ := (g (1, 0)).1
def e10 : ℂ := (g (1, 0)).2
def e01 : ℂ := (g (0, 1)).1
def e11 : ℂ := (g (0, 1)).2

theorem apply_eq (v : C2) :
    g v = (e00 g * v.1 + e01 g * v.2, e10 g * v.1 + e11 g * v.2) := by
  have hv : v = v.1 • ((1, 0) : C2) + v.2 • ((0, 1) : C2) := by
    obtain ⟨x, y⟩ := v; simp
  conv_lhs => rw [hv, map_add, map_smul, map_smul]
  refine Prod.ext ?_ ?_ <;> simp [e00, e01, e10, e11] <;> ring

theorem ext_entries {g h : Module.End ℂ C2} (h00 : e00 g = e00 h) (h01 : e01 g = e01 h)
    (h10 : e10 g = e10 h) (h11 : e11 g = e11 h) : g = h :=
  LinearMap.ext fun v => by rw [apply_eq g, apply_eq h, h00, h01, h10, h11]

theorem e00_mul : e00 (g * h) = e00 g * e00 h + e01 g * e10 h := by
  change (g (h (1, 0))).1 = _; rw [apply_eq g]; rfl
theorem e01_mul : e01 (g * h) = e00 g * e01 h + e01 g * e11 h := by
  change (g (h (0, 1))).1 = _; rw [apply_eq g]; rfl
theorem e10_mul : e10 (g * h) = e10 g * e00 h + e11 g * e10 h := by
  change (g (h (1, 0))).2 = _; rw [apply_eq g]; rfl
theorem e11_mul : e11 (g * h) = e10 g * e01 h + e11 g * e11 h := by
  change (g (h (0, 1))).2 = _; rw [apply_eq g]; rfl

@[simp] theorem e00_one : e00 (1 : Module.End ℂ C2) = 1 := rfl
@[simp] theorem e01_one : e01 (1 : Module.End ℂ C2) = 0 := rfl
@[simp] theorem e10_one : e10 (1 : Module.End ℂ C2) = 0 := rfl
@[simp] theorem e11_one : e11 (1 : Module.End ℂ C2) = 1 := rfl

/-- The determinant, `e00 e11 − e01 e10`. -/
def detE : ℂ := e00 g * e11 g - e01 g * e10 g

theorem detE_mul : detE (g * h) = detE g * detE h := by
  simp only [detE, e00_mul, e01_mul, e10_mul, e11_mul]; ring

theorem detE_one : detE (1 : Module.End ℂ C2) = 1 := by simp [detE]

end Entries

/-- The endomorphism with entries `a b; c d`. -/
def ofE (a b c d : ℂ) : Module.End ℂ C2 where
  toFun v := (a * v.1 + b * v.2, c * v.1 + d * v.2)
  map_add' v w := by
    refine Prod.ext ?_ ?_ <;> simp only [Prod.fst_add, Prod.snd_add] <;> ring
  map_smul' s v := by
    refine Prod.ext ?_ ?_ <;>
      simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply] <;> ring

@[simp] theorem e00_ofE (a b c d : ℂ) : e00 (ofE a b c d) = a := by simp [e00, ofE]
@[simp] theorem e01_ofE (a b c d : ℂ) : e01 (ofE a b c d) = b := by simp [e01, ofE]
@[simp] theorem e10_ofE (a b c d : ℂ) : e10 (ofE a b c d) = c := by simp [e10, ofE]
@[simp] theorem e11_ofE (a b c d : ℂ) : e11 (ofE a b c d) = d := by simp [e11, ofE]

theorem ofE_mul_adj {a b c d : ℂ} (h : a * d - b * c = 1) :
    ofE a b c d * ofE d (-b) (-c) a = 1 :=
  ext_entries (by simp [e00_mul]; linear_combination h) (by simp [e01_mul]; ring)
    (by simp [e10_mul]; ring) (by simp [e11_mul]; linear_combination h)

theorem adj_mul_ofE {a b c d : ℂ} (h : a * d - b * c = 1) :
    ofE d (-b) (-c) a * ofE a b c d = 1 :=
  ext_entries (by simp [e00_mul]; linear_combination h) (by simp [e01_mul]; ring)
    (by simp [e10_mul]; ring) (by simp [e11_mul]; linear_combination h)

/-- The linear map underlying an automorphism. -/
def toEnd (g : C2 ≃ₗ[ℂ] C2) : Module.End ℂ C2 := g.toLinearMap

theorem toEnd_mul (g h : C2 ≃ₗ[ℂ] C2) : toEnd (g * h) = toEnd g * toEnd h :=
  LinearMap.ext fun _ => rfl

theorem toEnd_one : toEnd (1 : C2 ≃ₗ[ℂ] C2) = 1 := LinearMap.ext fun _ => rfl

theorem toEnd_inv_mul (g : C2 ≃ₗ[ℂ] C2) : toEnd g⁻¹ * toEnd g = 1 := by
  rw [← toEnd_mul, inv_mul_cancel, toEnd_one]

/-- **`SL₂(ℂ)`**: the linear automorphisms of `ℂ²` of determinant one. -/
def SL2 : Subgroup (C2 ≃ₗ[ℂ] C2) where
  carrier := {g | detE (toEnd g) = 1}
  mul_mem' {g h} hg hh := by
    simp only [Set.mem_setOf_eq] at *; rw [toEnd_mul, detE_mul, hg, hh, one_mul]
  one_mem' := by simp only [Set.mem_setOf_eq, toEnd_one, detE_one]
  inv_mem' {g} hg := by
    simp only [Set.mem_setOf_eq] at *
    have := congrArg detE (toEnd_inv_mul g)
    rwa [detE_mul, hg, mul_one, detE_one] at this

/-- The endomorphism of an element of `SL2`. -/
def ent (g : SL2) : Module.End ℂ C2 := toEnd (g : C2 ≃ₗ[ℂ] C2)

theorem ent_mul (g h : SL2) : ent (g * h) = ent g * ent h := toEnd_mul _ _
theorem ent_one : ent (1 : SL2) = 1 := toEnd_one
theorem ent_inv_mul (g : SL2) : ent g⁻¹ * ent g = 1 := toEnd_inv_mul _
theorem detE_ent (g : SL2) : detE (ent g) = 1 := g.2

theorem det_SL (g : SL2) : e00 (ent g) * e11 (ent g) - e01 (ent g) * e10 (ent g) = 1 :=
  detE_ent g

theorem ext_SL {g h : SL2} (he : ent g = ent h) : g = h :=
  Subtype.ext (LinearEquiv.toLinearMap_injective he)

theorem SL_ext {g h : SL2} (h00 : e00 (ent g) = e00 (ent h)) (h01 : e01 (ent g) = e01 (ent h))
    (h10 : e10 (ent g) = e10 (ent h)) (h11 : e11 (ent g) = e11 (ent h)) : g = h :=
  ext_SL (ext_entries h00 h01 h10 h11)

/-- The element of `SL2` with entries `a b; c d`, `a d − b c = 1`. -/
def mkSL (a b c d : ℂ) (h : a * d - b * c = 1) : SL2 :=
  ⟨LinearEquiv.ofLinear (ofE a b c d) (ofE d (-b) (-c) a) (ofE_mul_adj h) (adj_mul_ofE h),
    show detE (ofE a b c d) = 1 by simpa [detE] using h⟩

theorem ent_mkSL (a b c d : ℂ) (h : a * d - b * c = 1) : ent (mkSL a b c d h) = ofE a b c d :=
  rfl

/-! ### The generators -/

/-- `z ↦ z + b`. -/
def Tm (b : ℂ) : SL2 := mkSL 1 b 0 1 (by ring)

/-- `z ↦ λ² z`. -/
noncomputable def Dm (l : ℂ) (hl : l ≠ 0) : SL2 := mkSL l 0 0 l⁻¹ (by rw [mul_inv_cancel₀ hl]; ring)

/-- `z ↦ −1/z`. -/
def Jm : SL2 := mkSL 0 (-1) 1 0 (by ring)

theorem factor_upper (g : SL2) (hγ : e10 (ent g) = 0) (hα : e00 (ent g) ≠ 0) :
    g = Dm (e00 (ent g)) hα * Tm (e01 (ent g) * (e00 (ent g))⁻¹) := by
  have hdet := det_SL g
  rw [hγ, mul_zero, sub_zero] at hdet
  have hδ : e11 (ent g) = (e00 (ent g))⁻¹ := eq_inv_of_mul_eq_one_right hdet
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, Dm, Tm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE, hγ, hδ]
  · ring
  · rw [mul_comm (e01 _), ← mul_assoc, mul_inv_cancel₀ hα]; ring
  · ring
  · ring

theorem factor_lower (g : SL2) (hγ : e10 (ent g) ≠ 0) :
    g = Tm (e00 (ent g) * (e10 (ent g))⁻¹) *
      (Jm * (Dm (e10 (ent g)) hγ * Tm (e11 (ent g) * (e10 (ent g))⁻¹))) := by
  have hdet := det_SL g
  have hi : e10 (ent g) * (e10 (ent g))⁻¹ = 1 := mul_inv_cancel₀ hγ
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, Dm, Tm, Jm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE,
      e01_ofE, e10_ofE, e11_ofE]
  · linear_combination (-(e00 (ent g))) * hi
  · linear_combination (-(e00 (ent g) * e11 (ent g) * (e10 (ent g))⁻¹ + e01 (ent g))) * hi
      - (e10 (ent g))⁻¹ * hdet
  · ring
  · linear_combination (-(e11 (ent g))) * hi

theorem Tm_sq (b : ℂ) : Tm b = Tm (b * 2⁻¹) * Tm (b * 2⁻¹) := by
  have h2 : (2 : ℂ) * 2⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
  refine SL_ext ?_ ?_ ?_ ?_ <;>
    simp only [ent_mul, Tm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
  · ring
  · linear_combination (-b) * h2
  · ring
  · ring

theorem Dm_sq (l : ℂ) (hl : l ≠ 0) : ∃ (s : ℂ) (hs : s ≠ 0), Dm l hl = Dm s hs * Dm s hs := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq l two_pos
  have hs0 : s ≠ 0 := by rintro rfl; rw [zero_pow two_ne_zero] at hs; exact hl hs.symm
  refine ⟨s, hs0, SL_ext ?_ ?_ ?_ ?_⟩ <;>
    simp only [ent_mul, Dm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
  · rw [← hs]; ring
  · ring
  · ring
  · rw [← hs, sq, mul_inv]; ring

theorem Jm_sq : ∃ R : SL2, Jm = R * R := by
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (2⁻¹ : ℂ) two_pos
  have h2 : (2 : ℂ) * 2⁻¹ = 1 := mul_inv_cancel₀ two_ne_zero
  refine ⟨mkSL c (-c) c c (by linear_combination 2 * hc + h2), SL_ext ?_ ?_ ?_ ?_⟩ <;>
    simp only [ent_mul, Jm, ent_mkSL, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
      e10_ofE, e11_ofE]
  · ring
  · linear_combination 2 * hc + h2
  · linear_combination (-2) * hc - h2
  · ring

end QOU.HyperbolicVolume
