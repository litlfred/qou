/-
# The geometric representation, tier 1 — simply-laced simple-injectivity

This module discharges the Tits generator-separation condition `σᵢ ≠ σⱼ` for
every simply-laced Coxeter system (all off-diagonal bond orders in `{2, 3}`,
including every type-A tower rung) via the cyclotomic Tits geometric
representation over `AlgebraicClosure ℚ`:

* **`GeomField` / `primRootTwoMul`** — the algebraic closure of `ℚ` together
  with a chosen primitive `(2m)`-th root of unity `ζ_{2m}` for each `m ≥ 1`.
  Angles enter algebraically through cyclotomic roots of unity: at bond order
  `m ≥ 1` the doubled cosine is `ζ_{2m} + ζ_{2m}⁻¹`, and the infinite-bond
  value `m = 0` is `-1`.
* **`bilinCoeff`** — the symmetric Tits bilinear form coefficients
  `B(αᵢ, αⱼ) = -(ζ_{2mᵢⱼ} + ζ_{2mᵢⱼ}⁻¹) / 2` off the diagonal (`-1` when
  `mᵢⱼ = 0`, `1` on the diagonal); at simply-laced orders the cyclotomic
  relations `ζ₄² + 1 = 0` and `ζ₆² - ζ₆ + 1 = 0` give the exact rationals
  `0` (`m = 2`) and `-1/2` (`m = 3`).
* **`formLin` / `reflEnd`** — the pairing functionals and the reflection
  endomorphisms `v ↦ v - 2⟨αᵢ, v⟩ αᵢ` on `B →₀ GeomField`, satisfying
  `reflEnd_mul_self : reflection² = 1`.
* **`reflEnd_isLiftable_of_simplyLaced`** — the Coxeter relations in
  `Module.End GeomField (B →₀ GeomField)`: commutation at `m = 2` and the
  order-3 relation at `m = 3`.
* **`geomRep` / `simple_ne_of_simplyLaced`** — the representation
  `W →* Module.End GeomField (B →₀ GeomField)` via `CoxeterSystem.lift`,
  separating `σᵢ ≠ σⱼ` for `i ≠ j` by reading the `i`-coefficient (`-1` vs
  `+1`) on `αᵢ`.
* **`braid_unconditional` / `far_commute_unconditional`** — unconditional
  braid and far-commutation identities on the `[CommRing R]` length-rule
  module of any simply-laced Coxeter system.

-- Ref: [humphreys1990] Reflection Groups and Coxeter Groups, §5.3
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import HeckeTemperleyLieb.CoxeterTitsResidueCollapse
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.NumberTheory.Cyclotomic.Basic
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.Tactic.Module
import Mathlib.Tactic

namespace QOU.Machinery.CoxeterParabolic

open CoxeterSystem List
open QOU.Machinery.HeckeGeneral
open scoped Classical

/-- Algebraic coefficient field `ℚ̄` hosting all cyclotomic roots of unity for
the Tits geometric representation without archimedean completions. -/
abbrev GeomField : Type := AlgebraicClosure ℚ

instance instCharZeroGeomField : CharZero GeomField :=
  charZero_of_injective_algebraMap (algebraMap ℚ GeomField).injective

private lemma exists_primRoot_geomField (n : ℕ) (hn : n ≠ 0) :
    ∃ ζ : GeomField, IsPrimitiveRoot ζ n := by
  haveI : NeZero (n : GeomField) := ⟨Nat.cast_ne_zero.mpr hn⟩
  have hcyc := IsSepClosed.isCyclotomicExtension {n} GeomField
    (fun _ h _ => Set.mem_singleton_iff.mp h ▸ ‹NeZero (n : GeomField)›)
  exact @IsCyclotomicExtension.exists_isPrimitiveRoot {n} GeomField GeomField _ _ _ hcyc n
    (Set.mem_singleton n) hn

/-- A chosen primitive `(2m)`-th root of unity in `GeomField` for `m ≥ 1`
(and `1` at `m = 0`). -/
noncomputable def primRootTwoMul (m : ℕ) : GeomField :=
  if hm : 1 ≤ m then
    Classical.choose (exists_primRoot_geomField (2 * m) (by omega))
  else
    1

lemma primRootTwoMul_isPrimitiveRoot {m : ℕ} (hm : 1 ≤ m) :
    IsPrimitiveRoot (primRootTwoMul m) (2 * m) := by
  unfold primRootTwoMul
  rw [dif_pos hm]
  exact Classical.choose_spec (exists_primRoot_geomField (2 * m) (by omega))

variable {B : Type*}

/-! ## The standard cyclotomic form and the reflection endomorphisms -/

/-- Every off-diagonal bond order is 2 or 3. -/
def SimplyLaced (M : CoxeterMatrix B) : Prop :=
  ∀ i j : B, i ≠ j → M i j = 2 ∨ M i j = 3

/-- The Tits bilinear form coefficients over `GeomField`: `1` on the diagonal,
`-1` at infinite bond (`mᵢⱼ = 0`), and the cyclotomic cosine
`-(ζ_{2mᵢⱼ} + ζ_{2mᵢⱼ}⁻¹) / 2` at finite off-diagonal bond `mᵢⱼ ≥ 2`. -/
noncomputable def bilinCoeff (M : CoxeterMatrix B) (i j : B) : GeomField :=
  if i = j then 1
  else if M i j = 0 then -1
  else -(primRootTwoMul (M i j) + (primRootTwoMul (M i j))⁻¹) / 2

lemma bilinCoeff_diag (M : CoxeterMatrix B) (i : B) :
    bilinCoeff M i i = 1 := if_pos rfl

lemma bilinCoeff_symm (M : CoxeterMatrix B) (i j : B) :
    bilinCoeff M i j = bilinCoeff M j i := by
  unfold bilinCoeff
  by_cases h : i = j
  · subst h; rfl
  · rw [if_neg h, if_neg (Ne.symm h), M.symmetric]

lemma bilinCoeff_of_eq_zero {M : CoxeterMatrix B} {i j : B}
    (hne : i ≠ j) (hm : M i j = 0) : bilinCoeff M i j = -1 := by
  unfold bilinCoeff
  rw [if_neg hne, if_pos hm]

lemma bilinCoeff_of_eq_two {M : CoxeterMatrix B} {i j : B}
    (hne : i ≠ j) (hm : M i j = 2) : bilinCoeff M i j = 0 := by
  unfold bilinCoeff
  rw [if_neg hne, hm, if_neg (by omega : (2 : ℕ) ≠ 0)]
  set ζ := primRootTwoMul 2
  have hζ : IsPrimitiveRoot ζ 4 := primRootTwoMul_isPrimitiveRoot (by omega : 1 ≤ 2)
  have h4 : ζ ^ 4 = 1 := hζ.pow_eq_one
  have h2 : ζ ^ 2 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega)
  have hfac : (ζ ^ 2 - 1) * (ζ ^ 2 + 1) = 0 := by linear_combination h4
  have hsq : ζ ^ 2 + 1 = 0 := (mul_eq_zero.mp hfac).resolve_left (sub_ne_zero.mpr h2)
  have hne0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hinv : ζ * ζ⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hne0)
  have hsum : ζ + ζ⁻¹ = 0 :=
    mul_left_cancel₀ hne0 (by rw [mul_zero]; linear_combination hsq + hinv)
  rw [hsum]
  norm_num

lemma bilinCoeff_of_eq_three {M : CoxeterMatrix B} {i j : B}
    (hne : i ≠ j) (hm : M i j = 3) : bilinCoeff M i j = -(1 / 2) := by
  unfold bilinCoeff
  rw [if_neg hne, hm, if_neg (by omega : (3 : ℕ) ≠ 0)]
  set ζ := primRootTwoMul 3
  have hζ : IsPrimitiveRoot ζ 6 := primRootTwoMul_isPrimitiveRoot (by omega : 1 ≤ 3)
  have h6 : ζ ^ 6 = 1 := hζ.pow_eq_one
  have h2 : ζ ^ 2 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega)
  have h3 : ζ ^ 3 ≠ 1 := hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega)
  have hfac6 : (ζ ^ 3 - 1) * (ζ ^ 3 + 1) = 0 := by linear_combination h6
  have hcube : ζ ^ 3 + 1 = 0 := (mul_eq_zero.mp hfac6).resolve_left (sub_ne_zero.mpr h3)
  have hfac3 : (ζ + 1) * (ζ ^ 2 - ζ + 1) = 0 := by linear_combination hcube
  have hne_neg1 : ζ + 1 ≠ 0 := fun h => h2 (by linear_combination (ζ - 1) * h)
  have hcyc6 : ζ ^ 2 - ζ + 1 = 0 := (mul_eq_zero.mp hfac3).resolve_left hne_neg1
  have hne0 : ζ ≠ 0 := hζ.ne_zero (by omega)
  have hinv : ζ * ζ⁻¹ - 1 = 0 := sub_eq_zero.mpr (mul_inv_cancel₀ hne0)
  have hsum : ζ + ζ⁻¹ = 1 :=
    mul_left_cancel₀ hne0 (by rw [mul_one]; linear_combination hcyc6 + hinv)
  rw [hsum]
  ring

/-- The pairing functional `⟨αᵢ, ·⟩` as a `GeomField`-linear map. -/
noncomputable def formLin (M : CoxeterMatrix B) (i : B) :
    (B →₀ GeomField) →ₗ[GeomField] GeomField :=
  Finsupp.lsum GeomField
    (fun j => bilinCoeff M i j • (LinearMap.id : GeomField →ₗ[GeomField] GeomField))

lemma formLin_single (M : CoxeterMatrix B) (i j : B) (c : GeomField) :
    formLin M i (Finsupp.single j c) = bilinCoeff M i j * c := by
  simp [formLin, mul_comm]

/-- The reflection endomorphism `v ↦ v - 2⟨αᵢ, v⟩ αᵢ`. -/
noncomputable def reflEnd (M : CoxeterMatrix B) (i : B) :
    Module.End GeomField (B →₀ GeomField) :=
  LinearMap.id - (2 : GeomField) • ((Finsupp.lsingle i).comp (formLin M i))

lemma reflEnd_apply (M : CoxeterMatrix B) (i : B) (v : B →₀ GeomField) :
    reflEnd M i v = v - Finsupp.single i (2 * formLin M i v) := by
  unfold reflEnd
  rw [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    LinearMap.id_apply, Finsupp.lsingle_apply, Finsupp.smul_single,
    smul_eq_mul]

/-- `⟨αᵢ, reflection of v⟩ = -⟨αᵢ, v⟩`. -/
lemma formLin_reflEnd_self (M : CoxeterMatrix B) (i : B) (v : B →₀ GeomField) :
    formLin M i (reflEnd M i v) = -(formLin M i v) := by
  rw [reflEnd_apply, map_sub, formLin_single, bilinCoeff_diag]
  ring

/-- The reflections are involutions. -/
lemma reflEnd_mul_self (M : CoxeterMatrix B) (i : B) :
    reflEnd M i * reflEnd M i = 1 := by
  apply LinearMap.ext
  intro v
  show reflEnd M i (reflEnd M i v) = v
  rw [reflEnd_apply M i (reflEnd M i v), formLin_reflEnd_self,
    reflEnd_apply, mul_neg, Finsupp.single_neg]
  abel

/-! ## The Coxeter relations at simply-laced orders -/

variable {M : CoxeterMatrix B}

/-- Commutation of the reflections at `m = 2` (orthogonal roots). -/
lemma reflEnd_comm_of_eq_two {i j : B} (hne : i ≠ j) (hm : M i j = 2) :
    reflEnd M i * reflEnd M j = reflEnd M j * reflEnd M i := by
  have hc : bilinCoeff M i j = 0 := bilinCoeff_of_eq_two hne hm
  have hc' : bilinCoeff M j i = 0 := by rw [← bilinCoeff_symm]; exact hc
  apply LinearMap.ext
  intro v
  show reflEnd M i (reflEnd M j v) = reflEnd M j (reflEnd M i v)
  rw [reflEnd_apply M j v, reflEnd_apply M i (v - _), map_sub,
    formLin_single, hc, zero_mul, sub_zero,
    reflEnd_apply M i v, reflEnd_apply M j (v - _), map_sub,
    formLin_single, hc', zero_mul, sub_zero]
  abel

/-- The order-3 relation at `m = 3`, by stepwise expansion of the cube
with the exact form value `-1/2`. -/
lemma reflEnd_braid_of_eq_three {i j : B} (hne : i ≠ j) (hm : M i j = 3) :
    (reflEnd M i * reflEnd M j) ^ 3 = 1 := by
  have hc : bilinCoeff M i j = -(1 / 2) := bilinCoeff_of_eq_three hne hm
  have hc' : bilinCoeff M j i = -(1 / 2) := by
    rw [← bilinCoeff_symm]; exact hc
  set g := reflEnd M i * reflEnd M j
  have hg : ∀ w : B →₀ GeomField, g w
      = w - Finsupp.single j (2 * formLin M j w)
          - Finsupp.single i (2 * (formLin M i w + formLin M j w)) := by
    intro w
    show reflEnd M i (reflEnd M j w) = _
    rw [reflEnd_apply M j w, reflEnd_apply M i (w - _), map_sub,
      formLin_single, hc]
    congr 2
    ring
  have hgi : ∀ w : B →₀ GeomField, formLin M i (g w)
      = -(formLin M i w + formLin M j w) := by
    intro w
    rw [hg, map_sub, map_sub, formLin_single, formLin_single, hc,
      bilinCoeff_diag]
    ring
  have hgj : ∀ w : B →₀ GeomField, formLin M j (g w) = formLin M i w := by
    intro w
    rw [hg, map_sub, map_sub, formLin_single, formLin_single, hc',
      bilinCoeff_diag]
    ring
  apply LinearMap.ext
  intro v
  have h3 : (g ^ 3) v = g (g (g v)) := by
    rw [pow_succ, pow_succ, pow_one]
    rfl
  show (g ^ 3) v = v
  rw [h3]
  set a := formLin M i v
  set b := formLin M j v
  have e1 : g v
      = v - Finsupp.single j (2 * b) - Finsupp.single i (2 * (a + b)) :=
    hg v
  have ei1 : formLin M i (g v) = -(a + b) := hgi v
  have ej1 : formLin M j (g v) = a := hgj v
  have e2 : g (g v)
      = g v - Finsupp.single j (2 * a)
          - Finsupp.single i (2 * (-(a + b) + a)) := by
    rw [hg (g v), ej1, ei1]
  have ei2 : formLin M i (g (g v)) = -(-(a + b) + a) := by
    rw [hgi (g v), ei1, ej1]
  have ej2 : formLin M j (g (g v)) = -(a + b) := by
    rw [hgj (g v), ei1]
  have e3 : g (g (g v))
      = g (g v) - Finsupp.single j (2 * -(a + b))
          - Finsupp.single i (2 * (-(-(a + b) + a) + -(a + b))) := by
    rw [hg (g (g v)), ej2, ei2]
  rw [e3, e2, e1]
  have sj : ∀ c : GeomField, (Finsupp.single j c : B →₀ GeomField)
      = c • Finsupp.single j (1 : GeomField) := fun c => by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  have si : ∀ c : GeomField, (Finsupp.single i c : B →₀ GeomField)
      = c • Finsupp.single i (1 : GeomField) := fun c => by
    rw [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [sj (2 * b), sj (2 * a), sj (2 * -(a + b)), si (2 * (a + b)),
    si (2 * (-(a + b) + a)), si (2 * (-(-(a + b) + a) + -(a + b)))]
  module

/-- **The Coxeter relations hold in the geometric representation** for
every simply-laced matrix. -/
theorem reflEnd_isLiftable_of_simplyLaced (hSL : SimplyLaced M) :
    M.IsLiftable (reflEnd M) := by
  intro i j
  by_cases hij : i = j
  · subst hij
    rw [M.diagonal, pow_one, reflEnd_mul_self]
  · rcases hSL i j hij with hm | hm
    · rw [hm]
      have hcomm : Commute (reflEnd M i) (reflEnd M j) :=
        reflEnd_comm_of_eq_two hij hm
      rw [hcomm.mul_pow, pow_two, pow_two, reflEnd_mul_self,
        reflEnd_mul_self, one_mul]
    · rw [hm]
      exact reflEnd_braid_of_eq_three hij hm

/-! ## The representation and the payoff -/

variable {W : Type*} [Group W] (cs : CoxeterSystem M W)

/-- The cyclotomic geometric representation of a simply-laced Coxeter system. -/
noncomputable def geomRep (hSL : SimplyLaced M) :
    W →* Module.End GeomField (B →₀ GeomField) :=
  cs.lift ⟨reflEnd M, reflEnd_isLiftable_of_simplyLaced hSL⟩

@[simp] lemma geomRep_simple (hSL : SimplyLaced M) (i : B) :
    geomRep cs hSL (cs.simple i) = reflEnd M i :=
  cs.lift_apply_simple (reflEnd_isLiftable_of_simplyLaced hSL) i

/-- **Generator separation (simply-laced)**: distinct indices map to distinct
simple reflections — read off the `i`-coefficient of the images of `αᵢ`. -/
theorem simple_ne_of_simplyLaced (hSL : SimplyLaced M) {i j : B}
    (hij : i ≠ j) : cs.simple i ≠ cs.simple j := by
  intro h
  have happ := congrArg (geomRep cs hSL) h
  rw [geomRep_simple, geomRep_simple] at happ
  have hv := congrArg
    (fun F : Module.End GeomField (B →₀ GeomField) => (F (Finsupp.single i 1)) i) happ
  simp only [reflEnd_apply, formLin_single, bilinCoeff_diag,
    Finsupp.sub_apply, Finsupp.single_eq_same] at hv
  rw [Finsupp.single_eq_of_ne hij] at hv
  norm_num at hv

/-- **Braid relation at every simply-laced system, unconditional.** -/
theorem braid_unconditional {R : Type*} [CommRing R]
    (hSL : SimplyLaced M) {i j : B} (hm : M i j = 3) (h : R) (v : W → R) :
    letI hne := simple_ne_of_simplyLaced cs hSL
      (fun he => by subst he; exact absurd (M.diagonal i ▸ hm) (by norm_num))
    mulStep (dihedralTransversal' cs i j hm hne).Di h
        (mulStep (dihedralTransversal' cs i j hm hne).Dj h
          (mulStep (dihedralTransversal' cs i j hm hne).Di h v))
      = mulStep (dihedralTransversal' cs i j hm hne).Dj h
          (mulStep (dihedralTransversal' cs i j hm hne).Di h
            (mulStep (dihedralTransversal' cs i j hm hne).Dj h v)) :=
  DihedralCosetStructure.braid_of_dihedral _ h v

/-- **Far commutation at every simply-laced system, unconditional.** -/
theorem far_commute_unconditional {R : Type*} [CommRing R]
    (hSL : SimplyLaced M) {i j : B} (hm : M i j = 2) (h : R) (v : W → R) :
    letI hne := simple_ne_of_simplyLaced cs hSL
      (fun he => by subst he; exact absurd (M.diagonal i ▸ hm) (by norm_num))
    mulStep (commutingTransversal' cs i j hm hne).Di h
        (mulStep (commutingTransversal' cs i j hm hne).Dj h v)
      = mulStep (commutingTransversal' cs i j hm hne).Dj h
          (mulStep (commutingTransversal' cs i j hm hne).Di h v) :=
  CommutingCosetStructure.far_commute_of_commuting _ h v

end QOU.Machinery.CoxeterParabolic
