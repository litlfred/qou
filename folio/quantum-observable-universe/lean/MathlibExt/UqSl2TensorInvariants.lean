/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.UqSl2Modules
import HeckeTemperleyLieb.BallotNumbers
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `dim Hom_{U_q(sl₂)}(𝟙, V^{⊗2k}) = catalan k`

Let `V = ℝ²` be the two-dimensional type-1 module of `U_q(sl₂)` at a real `q = t² > 0`,
`q ≠ 1`. This file proves that the space of invariant vectors of `V^{⊗2k}`, the vectors `v`
with `e v = 0`, `f v = 0` and `k v = v`, has dimension `catalan k`. An invariant vector is
the same thing as a module map from the trivial module `V_{1,0}` (`UqSl2Mod.V q 0`): see
`intertwines_trivial_iff`. So this is `dim Hom(𝟙, V^{⊗2k}) = catalan k`, the invariant count of
the Temperley–Lieb category (Goodman–de la Harpe–Jones §2.8).

## Route

1. **`V^{⊗n}` with `K^{1/2}`.** The tensor powers are built recursively, `V^{⊗(n+1)} =
   V^{⊗n} ⊗ V`, written `M × M` (the `v₀` and `v₁` components). We use the symmetric
   coproduct `Δ E = E ⊗ K^{1/2} + K^{-1/2} ⊗ E`, `Δ F = F ⊗ K^{1/2} + K^{-1/2} ⊗ F`. With it
   `F` is the transpose of `E` for the standard dot product on `V^{⊗n}`. The defining
   relations and the adjointness are carried through the recursion (`HRep`, `tensorV`).
   `toQRep` repackages each `V^{⊗n}` as a `UqSl2Mod.QRep` with `k = (K^{1/2})²`.
2. **Weight spaces.** The `t^{n−2j}`-eigenspace of `K^{1/2}` on `V^{⊗n}` has dimension
   `C(n, j)`, by Pascal's rule along the recursion (`finrank_weight`).
3. **Two positivity arguments** (`B` positive definite, `E` and `F` adjoint):
   * on weight `0`, `E v = 0` forces `F v = 0` (`f_eq_zero_of_e_eq_zero`);
   * on weight `2`, `F` is injective (`f_injective_weight_two`), so `E F` is injective on
     weight `2`, so `E : V_0 → V_2` is onto.
4. **Rank–nullity**: `dim Inv = dim V_0 − dim V_2 = C(2k,k) − C(2k,k+1) = catalan k`.

No `sorry`, no axiom, no fitted input. The only inputs are `0 < t` and `t ≠ 1`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-- Ref: [goodman-delaharpe-jones1989] Goodman, de la Harpe, Jones, "Coxeter graphs and towers
--   of algebras", §2.8
-/

namespace UqSl2Mod.TensorInvariants

open Module

/-- A finite-dimensional real `U_q(sl₂)`-module given through `K^{1/2}` (`h`, inverse `hi`),
with `q = t²`, `s = t⁻¹`, together with a positive definite symmetric form `B` for which `e`
and `f` are adjoint and `h` is self-adjoint and positive. -/
structure HRep (t s : ℝ) where
  /-- The carrier. -/
  M : Type
  [acg : AddCommGroup M]
  [mod : Module ℝ M]
  [fd : FiniteDimensional ℝ M]
  /-- The raising operator `E`. -/
  e : M →ₗ[ℝ] M
  /-- The lowering operator `F`. -/
  f : M →ₗ[ℝ] M
  /-- `K^{1/2}`. -/
  h : M →ₗ[ℝ] M
  /-- `K^{-1/2}`. -/
  hi : M →ₗ[ℝ] M
  /-- The invariant form. -/
  B : M →ₗ[ℝ] M →ₗ[ℝ] ℝ
  h_hi : ∀ x, h (hi x) = x
  hi_h : ∀ x, hi (h x) = x
  he : ∀ x, h (e x) = (t * t) • e (h x)
  hf : ∀ x, (t * t) • h (f x) = f (h x)
  ef : ∀ x, (t * t - s * s) • (e (f x) - f (e x)) = h (h x) - hi (hi x)
  B_symm : ∀ x y, B x y = B y x
  B_pos : ∀ x, x ≠ 0 → 0 < B x x
  B_e : ∀ x y, B (e x) y = B x (f y)
  B_h : ∀ x y, B (h x) y = B x (h y)
  B_h_nonneg : ∀ x, 0 ≤ B (h x) x

attribute [instance] HRep.acg HRep.mod HRep.fd

variable {t s : ℝ}

namespace HRep

variable (ρ : HRep t s)

theorem B_self_nonneg (x : ρ.M) : 0 ≤ ρ.B x x := by
  by_cases hx : x = 0
  · simp [hx]
  · exact (ρ.B_pos x hx).le

theorem eq_zero_of_B_self (x : ρ.M) (hx : ρ.B x x = 0) : x = 0 := by
  by_contra h
  exact (ρ.B_pos x h).ne' hx

theorem B_hi (x y : ρ.M) : ρ.B (ρ.hi x) y = ρ.B x (ρ.hi y) := by
  conv_lhs => rw [← ρ.h_hi y]
  rw [← ρ.B_h, ρ.h_hi]

theorem e_hi (x : ρ.M) : ρ.e (ρ.hi x) = (t * t) • ρ.hi (ρ.e x) := by
  have h1 := ρ.he (ρ.hi x)
  rw [ρ.h_hi] at h1
  have h2 := congrArg ρ.hi h1
  rw [ρ.hi_h, map_smul] at h2
  exact h2

theorem hi_f (x : ρ.M) : ρ.hi (ρ.f x) = (t * t) • ρ.f (ρ.hi x) := by
  have h1 := ρ.hf (ρ.hi x)
  rw [ρ.h_hi] at h1
  have h2 := congrArg ρ.hi h1
  rw [map_smul, ρ.hi_h] at h2
  exact h2.symm

end HRep

/-! ## Tensoring with `V` -/

section Tensor

variable (hts : t * s = 1)

/-- `V^{⊗n} ⊗ V`, written `M × M` (coefficients of `⊗ v₀` and `⊗ v₁`), with the symmetric
coproduct. -/
noncomputable def tensorV (ht : 0 < t) (ρ : HRep t s) : HRep t s where
  M := ρ.M × ρ.M
  e := ((t • ρ.e).comp (LinearMap.fst ℝ ρ.M ρ.M) + ρ.hi.comp (LinearMap.snd ℝ ρ.M ρ.M)).prod
    ((s • ρ.e).comp (LinearMap.snd ℝ ρ.M ρ.M))
  f := ((t • ρ.f).comp (LinearMap.fst ℝ ρ.M ρ.M)).prod
    ((s • ρ.f).comp (LinearMap.snd ℝ ρ.M ρ.M) + ρ.hi.comp (LinearMap.fst ℝ ρ.M ρ.M))
  h := ((t • ρ.h).comp (LinearMap.fst ℝ ρ.M ρ.M)).prod ((s • ρ.h).comp (LinearMap.snd ℝ ρ.M ρ.M))
  hi := ((s • ρ.hi).comp (LinearMap.fst ℝ ρ.M ρ.M)).prod
    ((t • ρ.hi).comp (LinearMap.snd ℝ ρ.M ρ.M))
  B := ρ.B.compl₁₂ (LinearMap.fst ℝ ρ.M ρ.M) (LinearMap.fst ℝ ρ.M ρ.M) +
    ρ.B.compl₁₂ (LinearMap.snd ℝ ρ.M ρ.M) (LinearMap.snd ℝ ρ.M ρ.M)
  h_hi x := by
    ext <;> simp [ρ.h_hi, smul_smul, hts, mul_comm s t]
  hi_h x := by
    ext <;> simp [ρ.hi_h, smul_smul, hts, mul_comm s t]
  he x := by
    obtain ⟨a, b⟩ := x
    ext
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul,
        ρ.h_hi, ρ.hi_h, Prod.smul_fst]
      rw [ρ.he a]
      linear_combination (norm := module) hts • ((-t) • b)
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul, ρ.h_hi,
        ρ.hi_h,
        Prod.smul_snd]
      rw [ρ.he b]
      module
  hf x := by
    obtain ⟨a, b⟩ := x
    ext
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul,
        ρ.h_hi, ρ.hi_h, Prod.smul_fst]
      rw [← ρ.hf a]
      module
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul, ρ.h_hi,
        Prod.smul_snd, ρ.hi_h]
      rw [← ρ.hf b]
      linear_combination (norm := module) hts • (t • a)
  ef x := by
    obtain ⟨a, b⟩ := x
    ext
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul,
        Prod.smul_fst, Prod.fst_sub]
      rw [ρ.hi_f b]
      linear_combination (norm := module) (t * t) • ρ.ef a
        + hts • (((t * t - s * s) * t) • ρ.f (ρ.hi b))
    · simp only [LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.add_apply, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_add, map_smul,
        Prod.smul_snd, Prod.snd_sub]
      rw [ρ.e_hi a]
      linear_combination (norm := module) (s * s) • ρ.ef b
        + hts • (((t * t - s * s) * t) • ρ.hi (ρ.e a))
  B_symm x y := by simp [ρ.B_symm x.1, ρ.B_symm x.2]
  B_pos x hx := by
    obtain ⟨a, b⟩ := x
    simp only [LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.fst_apply,
      LinearMap.snd_apply]
    by_cases ha : a = 0
    · have hb : b ≠ 0 := by rintro rfl; exact hx (by simp [ha])
      have := ρ.B_pos b hb
      have := ρ.B_self_nonneg a
      linarith
    · have := ρ.B_pos a ha
      have := ρ.B_self_nonneg b
      linarith
  B_e x y := by
    obtain ⟨a, b⟩ := x
    obtain ⟨a', b'⟩ := y
    simp only [LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.prod_apply, Pi.prod, Function.prod,
        LinearMap.add_apply,
      LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply,
      map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, ρ.B_e, ρ.B_hi]
    ring
  B_h x y := by
    obtain ⟨a, b⟩ := x
    obtain ⟨a', b'⟩ := y
    simp only [LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.prod_apply, Pi.prod, Function.prod,
        LinearMap.comp_apply,
      LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_smul,
      LinearMap.smul_apply, smul_eq_mul, ρ.B_h]
  B_h_nonneg x := by
    obtain ⟨a, b⟩ := x
    simp only [LinearMap.add_apply, LinearMap.compl₁₂_apply, LinearMap.prod_apply, Pi.prod, Function.prod,
        LinearMap.comp_apply,
      LinearMap.smul_apply, LinearMap.fst_apply, LinearMap.snd_apply, map_smul,
      LinearMap.smul_apply, smul_eq_mul]
    have hs : 0 < s := by
      by_contra hs; push_neg at hs; nlinarith
    have := ρ.B_h_nonneg a
    have := ρ.B_h_nonneg b
    positivity

end Tensor

/-! ## The trivial module and the tensor powers -/

/-- The trivial module `𝟙 = ℝ`: `e = f = 0`, `K^{1/2} = 1`, `B x y = x y`. -/
noncomputable def trivialRep (t s : ℝ) : HRep t s where
  M := ℝ
  e := 0
  f := 0
  h := LinearMap.id
  hi := LinearMap.id
  B := LinearMap.mul ℝ ℝ
  h_hi _ := rfl
  hi_h _ := rfl
  he _ := by simp
  hf _ := by simp
  ef _ := by simp
  B_symm x y := by simp [mul_comm]
  B_pos x hx := by simpa using mul_self_pos.mpr hx
  B_e _ _ := by simp
  B_h _ _ := rfl
  B_h_nonneg x := by simpa using mul_self_nonneg x

/-- `V^{⊗n}`. -/
noncomputable def tpow (hts : t * s = 1) (ht : 0 < t) : ℕ → HRep t s
  | 0 => trivialRep t s
  | n + 1 => tensorV hts ht (tpow hts ht n)

/-! ## Invariants and weight spaces -/

namespace HRep

variable (ρ : HRep t s)

/-- The invariant vectors `Hom(𝟙, M)`: `e v = 0`, `f v = 0`, `k v = v` with `k = (K^{1/2})²`. -/
def inv : Submodule ℝ ρ.M :=
  LinearMap.ker ρ.e ⊓ LinearMap.ker ρ.f ⊓ LinearMap.ker (ρ.h * ρ.h - 1)

theorem mem_inv {v : ρ.M} : v ∈ ρ.inv ↔ ρ.e v = 0 ∧ ρ.f v = 0 ∧ ρ.h (ρ.h v) = v := by
  simp [inv, sub_eq_zero, and_assoc]

/-- The weight-`0` space, `K^{1/2} = 1`. -/
abbrev W0 : Submodule ℝ ρ.M := Module.End.eigenspace ρ.h 1

/-- The weight-`2` space, `K^{1/2} = t²`. -/
abbrev W2 : Submodule ℝ ρ.M := Module.End.eigenspace ρ.h (t * t)

variable (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1)
include hts ht

theorem s_pos : 0 < s := by
  by_contra hs; push_neg at hs; nlinarith

include ht1 in
theorem tt_sub_ss_ne : t * t - s * s ≠ 0 := by
  have hs := s_pos hts ht
  intro h
  have h1 : (t - s) * (t + s) = 0 := by linear_combination h
  have h2 : t - s = 0 := by
    rcases mul_eq_zero.mp h1 with h3 | h3
    · exact h3
    · linarith
  have h3 : t * t = 1 := by rw [show s = t by linarith] at hts; exact hts
  have : (t - 1) * (t + 1) = 0 := by linear_combination h3
  rcases mul_eq_zero.mp this with h4 | h4
  · exact ht1 (by linarith)
  · linarith

omit hts ht in
theorem e_mem_W2 {x : ρ.M} (hx : x ∈ ρ.W0) : ρ.e x ∈ ρ.W2 := by
  rw [Module.End.mem_eigenspace_iff] at hx ⊢
  rw [ρ.he, hx, one_smul]

omit hts in
theorem f_mem_W0 {x : ρ.M} (hx : x ∈ ρ.W2) : ρ.f x ∈ ρ.W0 := by
  rw [Module.End.mem_eigenspace_iff] at hx ⊢
  have h1 := ρ.hf x
  rw [hx, map_smul] at h1
  have htt : t * t ≠ 0 := by positivity
  rw [one_smul]
  exact smul_right_injective _ htt h1

omit hts ht in
theorem hi_of_W0 {x : ρ.M} (hx : x ∈ ρ.W0) : ρ.hi x = x := by
  rw [Module.End.mem_eigenspace_iff, one_smul] at hx
  conv_lhs => rw [← hx]
  exact ρ.hi_h x

omit ht in
theorem hi_of_W2 {x : ρ.M} (hx : x ∈ ρ.W2) : ρ.hi x = (s * s) • x := by
  rw [Module.End.mem_eigenspace_iff] at hx
  have h1 : x = (t * t) • ρ.hi x := by
    conv_lhs => rw [← ρ.hi_h x]
    rw [hx, map_smul]
  conv_rhs => rw [h1]
  rw [smul_smul]
  have : s * s * (t * t) = 1 := by linear_combination (t * s + 1) * hts
  rw [this, one_smul]

include ht1 in
/-- **On weight `0`, `E v = 0` forces `F v = 0`.** -/
theorem f_eq_zero_of_e_eq_zero {x : ρ.M} (hx : x ∈ ρ.W0) (he : ρ.e x = 0) : ρ.f x = 0 := by
  have h1 := ρ.ef x
  have hhx : ρ.h x = x := by rw [Module.End.mem_eigenspace_iff, one_smul] at hx; exact hx
  rw [hhx, hhx, ρ.hi_of_W0 hx, ρ.hi_of_W0 hx, he, map_zero, sub_zero, sub_self] at h1
  have h2 : ρ.e (ρ.f x) = 0 :=
    (smul_eq_zero.1 h1).resolve_left (tt_sub_ss_ne hts ht ht1)
  apply ρ.eq_zero_of_B_self
  rw [← ρ.B_e, h2, map_zero, LinearMap.zero_apply]

include ht1 in
/-- **On weight `2`, `F` is injective.** -/
theorem eq_zero_of_f_eq_zero {x : ρ.M} (hx : x ∈ ρ.W2) (hf : ρ.f x = 0) : x = 0 := by
  have h1 := ρ.ef x
  have hhx : ρ.h x = (t * t) • x := by rw [Module.End.mem_eigenspace_iff] at hx; exact hx
  have hhix := ρ.hi_of_W2 hts hx
  rw [hf, map_zero, zero_sub, hhx, map_smul, hhx, hhix, map_smul, hhix, smul_smul,
    smul_smul] at h1
  have h2 := congrArg (ρ.B x) h1
  simp only [map_smul, map_neg, map_sub, smul_eq_mul] at h2
  rw [← ρ.B_e] at h2
  have hs := s_pos hts ht
  have hne := tt_sub_ss_ne hts ht ht1
  have h3 : ρ.B (ρ.e x) (ρ.e x) = -((t * t + s * s) * ρ.B x x) := by
    apply mul_left_cancel₀ hne
    linear_combination -h2
  have h4 := ρ.B_self_nonneg (ρ.e x)
  have h5 := ρ.B_self_nonneg x
  have h6 : 0 < t * t + s * s := by positivity
  apply ρ.eq_zero_of_B_self
  nlinarith

omit hts ht in
/-- `E : V_0 → V_2`. -/
noncomputable def eW : ρ.W0 →ₗ[ℝ] ρ.W2 := ρ.e.restrict fun _ hx => ρ.e_mem_W2 hx

omit hts in
/-- `F : V_2 → V_0`. -/
noncomputable def fW : ρ.W2 →ₗ[ℝ] ρ.W0 := ρ.f.restrict fun _ hx => ρ.f_mem_W0 ht hx

include ht1 in
/-- **`E : V_0 → V_2` is onto.** `E F` is injective on `V_2`, hence onto. -/
theorem eW_surjective : Function.Surjective (ρ.eW) := by
  have hinj : Function.Injective ((ρ.eW).comp (ρ.fW ht)) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro w hw
    have h1 : ρ.e (ρ.f (w : ρ.M)) = 0 := by
      have := congrArg Subtype.val hw
      simpa [eW, fW] using this
    have h2 : ρ.f (w : ρ.M) = 0 := by
      apply ρ.eq_zero_of_B_self
      rw [← ρ.B_e, h1, map_zero, LinearMap.zero_apply]
    exact Subtype.ext (ρ.eq_zero_of_f_eq_zero hts ht ht1 w.2 h2)
  have hsurj := LinearMap.injective_iff_surjective.mp hinj
  intro w
  obtain ⟨u, hu⟩ := hsurj w
  exact ⟨_, hu⟩

include ht1 in
/-- The invariants are the kernel of `E` on weight `0`. -/
theorem inv_eq_map_ker :
    ρ.inv = (LinearMap.ker (ρ.eW)).map ρ.W0.subtype := by
  ext v
  simp only [Submodule.mem_map, LinearMap.mem_ker, Submodule.subtype_apply, mem_inv]
  constructor
  · rintro ⟨he, hf, hk⟩
    have hv : v ∈ ρ.W0 := by
      rw [Module.End.mem_eigenspace_iff, one_smul]
      set u := ρ.h v - v with hu
      have hhu : ρ.h u = -u := by rw [hu, map_sub, hk]; abel
      have h1 := ρ.B_h_nonneg u
      rw [hhu, map_neg, LinearMap.neg_apply] at h1
      have h2 := ρ.B_self_nonneg u
      have h3 : ρ.B u u = 0 := by linarith
      exact sub_eq_zero.mp (ρ.eq_zero_of_B_self u h3)
    refine ⟨⟨v, hv⟩, ?_, rfl⟩
    exact Subtype.ext (by simpa [eW] using he)
  · rintro ⟨w, hw, rfl⟩
    have he : ρ.e (w : ρ.M) = 0 := by simpa [eW] using congrArg Subtype.val hw
    have hhw : ρ.h (w : ρ.M) = w := by
      have := w.2
      rw [Module.End.mem_eigenspace_iff, one_smul] at this
      exact this
    exact ⟨he, ρ.f_eq_zero_of_e_eq_zero hts ht ht1 w.2 he, by rw [hhw, hhw]⟩

include ht1 in
/-- **`dim Inv + dim V_2 = dim V_0`.** -/
theorem finrank_inv_add : finrank ℝ ρ.inv + finrank ℝ ρ.W2 = finrank ℝ ρ.W0 := by
  have h1 := LinearMap.finrank_range_add_finrank_ker (ρ.eW)
  rw [LinearMap.range_eq_top.mpr (ρ.eW_surjective hts ht ht1), finrank_top] at h1
  have h2 : finrank ℝ ρ.inv = finrank ℝ (LinearMap.ker (ρ.eW)) := by
    rw [ρ.inv_eq_map_ker hts ht ht1]
    exact (Submodule.equivMapOfInjective _ (Submodule.injective_subtype _) _).finrank_eq.symm
  rw [h2]
  omega

end HRep

/-! ## Weight multiplicities of `V^{⊗n}` -/

/-- Weight spaces of `M ⊗ V`: `V_c(M ⊗ V) ≅ V_{c s}(M) × V_{c t}(M)`. -/
noncomputable def eigenspaceTensorEquiv (hts : t * s = 1) (ht : 0 < t) (ρ : HRep t s) (c : ℝ) :
    Module.End.eigenspace (tensorV hts ht ρ).h c ≃ₗ[ℝ]
      Module.End.eigenspace ρ.h (c * s) × Module.End.eigenspace ρ.h (c * t) where
  toFun x := (⟨x.1.1, by
      have := x.2
      rw [Module.End.mem_eigenspace_iff] at this ⊢
      have h1 := congrArg Prod.fst this
      simp only [tensorV, LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.fst_apply, Prod.smul_fst] at h1
      have h2 := congrArg (fun y => s • y) h1
      simp only [smul_smul, mul_comm s t, hts, one_smul] at h2
      rw [h2, mul_comm c s]⟩,
    ⟨x.1.2, by
      have := x.2
      rw [Module.End.mem_eigenspace_iff] at this ⊢
      have h1 := congrArg Prod.snd this
      simp only [tensorV, LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.comp_apply,
        LinearMap.smul_apply, LinearMap.snd_apply, Prod.smul_snd] at h1
      have h2 := congrArg (fun y => t • y) h1
      simp only [smul_smul, hts, one_smul] at h2
      rw [h2, mul_comm c t]⟩)
  invFun p := ⟨(p.1.1, p.2.1), by
      rw [Module.End.mem_eigenspace_iff]
      have h1 := p.1.2
      have h2 := p.2.2
      rw [Module.End.mem_eigenspace_iff] at h1 h2
      apply Prod.ext
      · simp only [tensorV, LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.comp_apply,
          LinearMap.smul_apply, LinearMap.fst_apply, Prod.smul_fst, h1, smul_smul]
        rw [show t * (c * s) = c by linear_combination c * hts]
      · simp only [tensorV, LinearMap.prod_apply, Pi.prod, Function.prod, LinearMap.comp_apply,
          LinearMap.smul_apply, LinearMap.snd_apply, Prod.smul_snd, h2, smul_smul]
        rw [show s * (c * t) = c by linear_combination c * hts]⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv _ := rfl
  right_inv _ := rfl

/-- The binomial weight count, `0` for `j < 0`. -/
def binom (n : ℕ) (j : ℤ) : ℕ := if j < 0 then 0 else n.choose j.toNat

theorem binom_succ (n : ℕ) (j : ℤ) : binom (n + 1) j = binom n j + binom n (j - 1) := by
  unfold binom
  rcases lt_or_ge j 0 with hj | hj
  · simp [hj, show j - 1 < 0 by omega]
  · lift j to ℕ using hj
    rcases j with _ | m
    · simp
    · simp only [show ¬ ((m + 1 : ℕ) : ℤ) < 0 by omega,
        if_false, Int.toNat_natCast, show ((m + 1 : ℕ) : ℤ) - 1 = (m : ℤ) by push_cast; ring,
        Nat.choose_succ_succ']
      simp only [show ¬ ((m : ℕ) : ℤ) < 0 by omega, if_false]
      ring

theorem eigenspace_id_finrank (c : ℝ) :
    finrank ℝ (Module.End.eigenspace (LinearMap.id : ℝ →ₗ[ℝ] ℝ) c) = if c = 1 then 1 else 0 := by
  split_ifs with hc
  · subst hc
    have : Module.End.eigenspace (LinearMap.id : ℝ →ₗ[ℝ] ℝ) 1 = ⊤ := by
      ext x; simp
    rw [this, finrank_top, Module.finrank_self]
  · have : Module.End.eigenspace (LinearMap.id : ℝ →ₗ[ℝ] ℝ) c = ⊥ := by
      ext x
      simp only [Module.End.mem_eigenspace_iff, LinearMap.id_apply, smul_eq_mul,
        Submodule.mem_bot]
      constructor
      · intro h
        have : (c - 1) * x = 0 := by linear_combination -h
        exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hc)
      · rintro rfl; simp
    rw [this, finrank_bot]

/-- **The weight-`(n − 2j)` space of `V^{⊗n}` has dimension `C(n, j)`.** -/
theorem finrank_weight (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) (n : ℕ) (j : ℤ) :
    finrank ℝ (Module.End.eigenspace (tpow hts ht n).h (t ^ ((n : ℤ) - 2 * j))) = binom n j := by
  have hsinv : s = t⁻¹ := eq_inv_of_mul_eq_one_right hts
  induction n generalizing j with
  | zero =>
    show finrank ℝ (Module.End.eigenspace (LinearMap.id : ℝ →ₗ[ℝ] ℝ) _) = _
    rw [eigenspace_id_finrank]
    have key : t ^ ((0 : ℕ) - 2 * j : ℤ) = 1 ↔ j = 0 := by
      rw [← zpow_zero t, zpow_right_inj₀ ht ht1]; push_cast; omega
    unfold binom
    by_cases hj : j = 0
    · simp [hj]
    · rw [if_neg (by rwa [key])]
      rcases lt_or_gt_of_ne hj with h | h
      · simp [h]
      · rw [if_neg (by omega)]
        symm
        apply Nat.choose_eq_zero_of_lt
        omega
  | succ n ih =>
    show finrank ℝ (Module.End.eigenspace (tensorV hts ht (tpow hts ht n)).h _) = _
    rw [(eigenspaceTensorEquiv hts ht _ _).finrank_eq, Module.finrank_prod, binom_succ]
    have e1 : t ^ (((n + 1 : ℕ) : ℤ) - 2 * j) * s = t ^ ((n : ℤ) - 2 * j) := by
      rw [hsinv, show ((n + 1 : ℕ) : ℤ) - 2 * j = ((n : ℤ) - 2 * j) + 1 by push_cast; ring,
        zpow_add_one₀ ht.ne', mul_assoc, mul_inv_cancel₀ ht.ne', mul_one]
    have e2 : t ^ (((n + 1 : ℕ) : ℤ) - 2 * j) * t = t ^ ((n : ℤ) - 2 * (j - 1)) := by
      rw [← zpow_add_one₀ ht.ne']; congr 1; push_cast; ring
    rw [e1, e2, ih, ih]

/-! ## The Catalan count -/

/-- **`dim Hom_{U_q(sl₂)}(𝟙, V^{⊗2k}) = catalan k`**, for real `q = t²`, `t > 0`, `t ≠ 1`. -/
theorem finrank_inv_tpow_eq_catalan (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) (k : ℕ) :
    finrank ℝ (tpow hts ht (2 * k)).inv = catalan k := by
  have h := (tpow hts ht (2 * k)).finrank_inv_add hts ht ht1
  have h0 : finrank ℝ (tpow hts ht (2 * k)).W0 = (2 * k).choose k := by
    have := finrank_weight hts ht ht1 (2 * k) k
    rw [show ((2 * k : ℕ) : ℤ) - 2 * k = 0 by push_cast; ring, zpow_zero] at this
    rw [this]; simp [binom]
  have h2 : finrank ℝ (tpow hts ht (2 * k)).W2 = (2 * k).choose (k + 1) := by
    have := finrank_weight hts ht ht1 (2 * k) (k - 1)
    rw [show ((2 * k : ℕ) : ℤ) - 2 * ((k : ℤ) - 1) = 2 by push_cast; ring,
      show t ^ (2 : ℤ) = t * t by rw [zpow_two]] at this
    rw [this]
    unfold binom
    rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk; simp
    · rw [if_neg (by omega), show ((k : ℤ) - 1).toNat = 2 * k - (k + 1) by omega,
        Nat.choose_symm (by omega)]
  have hc := QOU.Mathlib.catalan_eq_choose_sub k
  rw [h0, h2] at h
  have : ((finrank ℝ (tpow hts ht (2 * k)).inv : ℕ) : ℤ) = (catalan k : ℤ) := by
    rw [hc]; omega
  exact_mod_cast this

/-! ## The same module as a `UqSl2Mod.QRep`, and invariants as module maps from `𝟙` -/

/-- `q = t²` as a unit. -/
noncomputable def qUnit (ht : 0 < t) : ℝˣ := Units.mk0 (t * t) (by positivity)

/-- Each `HRep` is a `U_q(sl₂)`-module in the corpus's sense, with `k = (K^{1/2})²`. -/
noncomputable def HRep.toQRep (hts : t * s = 1) (ht : 0 < t) (ρ : HRep t s) :
    QRep (qUnit ht) ρ.M where
  e := ρ.e
  f := ρ.f
  k := ρ.h * ρ.h
  kinv := ρ.hi * ρ.hi
  k_kinv := by ext x; simp [ρ.h_hi]
  kinv_k := by ext x; simp [ρ.hi_h]
  ke := by
    ext x
    simp only [Module.End.mul_apply, LinearMap.smul_apply, qUnit, Units.val_mk0, ρ.he, map_smul,
      smul_smul]
    ring_nf
  kf := by
    ext x
    simp only [Module.End.mul_apply, LinearMap.smul_apply, qUnit, Units.val_mk0]
    rw [← ρ.hf, ← ρ.hf, map_smul, smul_smul]
    ring_nf
  ef := by
    ext x
    have hinv : (t * t)⁻¹ = s * s := by
      rw [eq_inv_of_mul_eq_one_right hts, mul_inv]
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, qUnit,
      Units.val_inv_eq_inv_val, Units.val_mk0, hinv]
    exact ρ.ef x

/-- **An invariant vector is a module map out of the trivial module `V_{1,0}`.** A linear map
`φ : V_{1,0} → M` intertwines the `U_q(sl₂)` actions iff `φ v₀` is invariant. -/
theorem intertwines_trivial_iff (hts : t * s = 1) (ht : 0 < t) (ρ : HRep t s)
    (φ : (Fin 1 → ℝ) →ₗ[ℝ] ρ.M) :
    QIntertwines (V (qUnit ht) 0 (one_mul 1)) (ρ.toQRep hts ht) φ ↔
      φ (Pi.single 0 1) ∈ ρ.inv := by
  have hx : ∀ x : Fin 1 → ℝ, x = x 0 • (Pi.single (0 : Fin 1) (1 : ℝ) : Fin 1 → ℝ) :=
    fun x => by
    funext i; fin_cases i; simp
  have he0 : eV (qUnit ht) (1 : ℝ) 0 = 0 := by
    ext x i; fin_cases i; simp [eV_apply]
  have hf0 : fV (qUnit ht) 0 = (0 : Module.End ℝ (Fin 1 → ℝ)) := by
    ext x i; fin_cases i; simp [fV_apply]
  have hk0 : kV (qUnit ht) (1 : ℝ) 0 = 1 := by
    ext x i; fin_cases i; simp [kV_apply]
  rw [HRep.mem_inv]
  constructor
  · rintro ⟨he, hf, hk⟩
    have h1 := LinearMap.congr_fun he (Pi.single 0 1)
    have h2 := LinearMap.congr_fun hf (Pi.single 0 1)
    have h3 := LinearMap.congr_fun hk (Pi.single 0 1)
    simp only [V, he0, hf0, hk0, LinearMap.comp_apply, LinearMap.zero_apply, map_zero,
      Module.End.one_apply, HRep.toQRep, Module.End.mul_apply] at h1 h2 h3
    exact ⟨h1.symm, h2.symm, h3.symm⟩
  · rintro ⟨he, hf, hk⟩
    refine ⟨?_, ?_, ?_⟩ <;> refine LinearMap.ext fun x => ?_ <;> rw [hx x] <;>
      simp [V, he0, hf0, hk0, HRep.toQRep, he, hf, hk]

/-- **`dim Hom(𝟙, V^{⊗2k}) = catalan k`, stated with module maps.** The space of
`U_q(sl₂)`-module maps `V_{1,0} → V^{⊗2k}` is identified with `Inv` by `φ ↦ φ v₀`, and `Inv`
has dimension `catalan k`. -/
theorem finrank_hom_trivial_eq_catalan (hts : t * s = 1) (ht : 0 < t) (ht1 : t ≠ 1) (k : ℕ) :
    finrank ℝ (tpow hts ht (2 * k)).inv = catalan k ∧
      ∀ φ : (Fin 1 → ℝ) →ₗ[ℝ] (tpow hts ht (2 * k)).M,
        QIntertwines (V (qUnit ht) 0 (one_mul 1)) ((tpow hts ht (2 * k)).toQRep hts ht) φ ↔
          φ (Pi.single 0 1) ∈ (tpow hts ht (2 * k)).inv :=
  ⟨finrank_inv_tpow_eq_catalan hts ht ht1 k, intertwines_trivial_iff hts ht _⟩


end UqSl2Mod.TensorInvariants
