import QOU.Transcendental.MathlibExt.BostConnes.KMS
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Adjoint
import MathlibExt.GNSPreForm

/-!
# The Hilbert space of all states of a rational `*`-algebra

For a `ℚ`-algebra `H` with involution, a state is a `ℚ`-linear `φ : H → ℂ` with `φ 1 = 1` and
`Σ conj c_i c_j φ (x_i* x_j) ≥ 0` (`IsStateOn`). All Gelfand–Naimark–Segal spaces are built at once: `Pre H` is
the space of finitely supported families, indexed by the states `φ`, of formal complex combinations of
elements of `H`, with the form `⟨x, y⟩ = φ (x* y)` in the component of `φ`. `H` acts by left multiplication
(`act`), and `⟨a x, y⟩ = ⟨x, a* y⟩` (`inner_act`).

The form, the left multiplication and their algebra hold over any commutative ring with an involution
and are proved there (`MathlibExt.GNSPreForm`): a state is a hermitian positive functional
(`IsStateOn.isPositive`). This file adds what needs ℂ: hermitian symmetry from positivity
(`conj_apply`), the inner product space, bounded elements and the completion.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open scoped ComplexOrder ComplexConjugate

/-- A state of a rational algebra with involution: a state of the complexified algebra. -/
structure IsStateOn {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] (φ : H →ₗ[ℚ] ℂ) : Prop where
  one : φ 1 = 1
  nonneg : ∀ (n : ℕ) (c : Fin n → ℂ) (x : Fin n → H),
    0 ≤ ∑ i, ∑ j, conj (c i) * c j * φ (star (x i) * x j)

namespace Enveloping

open MathlibExt.GNS

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H] {φ : H →ₗ[ℚ] ℂ}

theorem nonneg_finset (hφ : IsStateOn φ) (s : Finset H) (c : H → ℂ) :
    0 ≤ ∑ x ∈ s, ∑ y ∈ s, conj (c x) * c y * φ (star x * y) := by
  have h := hφ.nonneg s.card (fun i => c (s.equivFin.symm i)) fun i => s.equivFin.symm i
  have h1 : ∀ f : H → ℂ, ∑ i, f (s.equivFin.symm i) = ∑ x ∈ s, f x := fun f => by
    rw [← Finset.sum_coe_sort s f]
    exact Equiv.sum_comp s.equivFin.symm fun x : s => f x
  have h2 : ∀ x : H, ∑ j, conj (c x) * c (s.equivFin.symm j) * φ (star x * (s.equivFin.symm j : H)) =
      ∑ y ∈ s, conj (c x) * c y * φ (star x * y) := fun x => h1 fun y => conj (c x) * c y * φ (star x * y)
  simp only [h2] at h
  rwa [h1 fun x => ∑ y ∈ s, conj (c x) * c y * φ (star x * y)] at h

/-- A state is hermitian. -/
theorem conj_apply (hφ : IsStateOn φ) (x y : H) : conj (φ (star y * x)) = φ (star x * y) := by
  have h := fun c : ℂ => (Complex.nonneg_iff.1 (hφ.nonneg 2 ![1, c] ![x, y])).2
  have hx := (Complex.nonneg_iff.1 (hφ.nonneg 1 ![1] ![x])).2
  have hy := (Complex.nonneg_iff.1 (hφ.nonneg 1 ![1] ![y])).2
  have h1 := h 1
  have h2 := h Complex.I
  simp [Fin.sum_univ_two] at hx hy h1 h2
  apply Complex.ext
  · rw [Complex.conj_re]; linarith
  · rw [Complex.conj_im]; linarith

/-- A state is a hermitian positive functional in the sense of `MathlibExt.GNS`: the form, the left
multiplication and their algebra are proved there over any commutative ring with an involution. -/
theorem _root_.BostConnes.IsStateOn.isPositive (hφ : IsStateOn φ) : MathlibExt.GNS.IsPositive φ :=
  ⟨conj_apply hφ, nonneg_finset hφ⟩

/-! ### The Hilbert space -/

variable (H) in
/-- The states of `H`. -/
abbrev States : Type _ := {φ : H →ₗ[ℚ] ℂ // IsStateOn φ}

variable (H) in
/-- Families of formal combinations, one for each state, almost all zero. -/
abbrev Pre : Type _ := MathlibExt.GNS.Pre (States H) ℂ H

noncomputable instance preCore : PreInnerProductSpace.Core ℂ (Pre H) where
  inner := preForm Subtype.val
  conj_inner_symm u v := star_preForm (fun φ : States H => φ.2.isPositive) u v
  re_inner_nonneg u := (Complex.nonneg_iff.1 (preForm_self_nonneg (fun φ : States H => φ.2.isPositive) u)).1
  add_left u v w := by
    show preForm _ (u + v) w = preForm _ u w + preForm _ v w
    rw [← star_preForm (fun φ : States H => φ.2.isPositive), preForm_add_right, map_add,
      star_preForm (fun φ : States H => φ.2.isPositive), star_preForm (fun φ : States H => φ.2.isPositive)]
  smul_left u v r := by
    show preForm _ (r • u) v = conj r * preForm _ u v
    rw [← star_preForm (fun φ : States H => φ.2.isPositive), preForm_smul_right, map_mul,
      star_preForm (fun φ : States H => φ.2.isPositive)]

noncomputable instance : SeminormedAddCommGroup (Pre H) :=
  InnerProductSpace.Core.toSeminormedAddCommGroup (c := preCore)

noncomputable instance : InnerProductSpace ℂ (Pre H) :=
  { InnerProductSpace.Core.toNormedSpace (c := preCore), preCore with
    norm_sq_eq_re_inner := fun u => Real.sq_sqrt (preCore.re_inner_nonneg u) }

theorem inner_def (u v : Pre H) : inner ℂ u v = preForm Subtype.val u v := rfl

theorem inner_act (a : H) (u v : Pre H) : inner ℂ (MathlibExt.GNS.act a u) v = inner ℂ u (MathlibExt.GNS.act (star a) v) :=
  preForm_act a u v

theorem inner_act_add (a b : H) (u v : Pre H) :
    inner ℂ u (MathlibExt.GNS.act (a + b) v) = inner ℂ u (MathlibExt.GNS.act a v) + inner ℂ u (MathlibExt.GNS.act b v) :=
  preForm_act_add a b u v

theorem inner_act_smul (q : ℚ) (a : H) (u v : Pre H) :
    inner ℂ u (MathlibExt.GNS.act (q • a) v) = (q : ℂ) * inner ℂ u (MathlibExt.GNS.act a v) :=
  (preForm_act_smul q a u v).trans (by rw [eq_ratCast]; rfl)

/-! ### Bounded elements -/

/-- `a` acts by a bounded operator. -/
def IsBdd (a : H) : Prop := ∃ C : ℝ, ∀ u : Pre H, ‖MathlibExt.GNS.act a u‖ ≤ C * ‖u‖

theorem norm_eq_of_inner {u v : Pre H} (h : ∀ w, inner ℂ w u = inner ℂ w v) : ‖u - v‖ = 0 := by
  have h1 : inner ℂ (u - v) (u - v) = 0 := by rw [inner_sub_right, h, sub_self]
  have h2 := norm_sq_eq_re_inner (𝕜 := ℂ) (u - v)
  rw [h1, map_zero] at h2
  exact pow_eq_zero_iff two_ne_zero |>.1 h2

theorem IsBdd.one : IsBdd (1 : H) := ⟨1, fun u => by rw [MathlibExt.GNS.act_one, one_mul]⟩

theorem IsBdd.mul {a b : H} (ha : IsBdd a) (hb : IsBdd b) : IsBdd (a * b) := by
  obtain ⟨C, hC⟩ := ha
  obtain ⟨D, hD⟩ := hb
  refine ⟨|C| * D, fun u => ?_⟩
  rw [MathlibExt.GNS.act_mul]
  calc ‖MathlibExt.GNS.act a (MathlibExt.GNS.act b u)‖ ≤ C * ‖MathlibExt.GNS.act b u‖ := hC _
    _ ≤ |C| * ‖MathlibExt.GNS.act b u‖ := mul_le_mul_of_nonneg_right (le_abs_self C) (norm_nonneg _)
    _ ≤ |C| * (D * ‖u‖) := mul_le_mul_of_nonneg_left (hD _) (abs_nonneg _)
    _ = |C| * D * ‖u‖ := by ring

theorem IsBdd.add {a b : H} (ha : IsBdd a) (hb : IsBdd b) : IsBdd (a + b) := by
  obtain ⟨C, hC⟩ := ha
  obtain ⟨D, hD⟩ := hb
  refine ⟨C + D, fun u => ?_⟩
  have h := norm_eq_of_inner (u := MathlibExt.GNS.act (a + b) u) (v := MathlibExt.GNS.act a u + MathlibExt.GNS.act b u) fun w => by
    rw [inner_act_add, inner_add_right]
  calc ‖MathlibExt.GNS.act (a + b) u‖ ≤ ‖MathlibExt.GNS.act (a + b) u - (MathlibExt.GNS.act a u + MathlibExt.GNS.act b u)‖ + ‖MathlibExt.GNS.act a u + MathlibExt.GNS.act b u‖ := by
        simpa using norm_add_le (MathlibExt.GNS.act (a + b) u - (MathlibExt.GNS.act a u + MathlibExt.GNS.act b u)) (MathlibExt.GNS.act a u + MathlibExt.GNS.act b u)
    _ ≤ 0 + (‖MathlibExt.GNS.act a u‖ + ‖MathlibExt.GNS.act b u‖) := add_le_add h.le (norm_add_le _ _)
    _ ≤ (C + D) * ‖u‖ := by rw [zero_add, add_mul]; exact add_le_add (hC u) (hD u)

theorem IsBdd.smul (q : ℚ) {a : H} (ha : IsBdd a) : IsBdd (q • a) := by
  obtain ⟨C, hC⟩ := ha
  refine ⟨|(q : ℝ)| * C, fun u => ?_⟩
  have h := norm_eq_of_inner (u := MathlibExt.GNS.act (q • a) u) (v := (q : ℂ) • MathlibExt.GNS.act a u) fun w => by
    rw [inner_act_smul, inner_smul_right]
  calc ‖MathlibExt.GNS.act (q • a) u‖ ≤ ‖MathlibExt.GNS.act (q • a) u - (q : ℂ) • MathlibExt.GNS.act a u‖ + ‖(q : ℂ) • MathlibExt.GNS.act a u‖ := by
        simpa using norm_add_le (MathlibExt.GNS.act (q • a) u - (q : ℂ) • MathlibExt.GNS.act a u) ((q : ℂ) • MathlibExt.GNS.act a u)
    _ = |(q : ℝ)| * ‖MathlibExt.GNS.act a u‖ := by
        rw [h, zero_add, norm_smul, ← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]
    _ ≤ |(q : ℝ)| * C * ‖u‖ := by
        rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (hC u) (abs_nonneg _)

theorem norm_act_isometry {s : H} (hs : star s * s = 1) (u : Pre H) : ‖MathlibExt.GNS.act s u‖ = ‖u‖ := by
  have h1 : inner ℂ (MathlibExt.GNS.act s u) (MathlibExt.GNS.act s u) = inner ℂ u u := by
    rw [inner_act, ← MathlibExt.GNS.act_mul, hs, MathlibExt.GNS.act_one]
  have h2 := norm_sq_eq_re_inner (𝕜 := ℂ) (MathlibExt.GNS.act s u)
  rw [h1, ← norm_sq_eq_re_inner] at h2
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 h2

/-- An isometry is bounded. -/
theorem IsBdd.isometry {s : H} (hs : star s * s = 1) : IsBdd s :=
  ⟨1, fun u => by rw [norm_act_isometry hs, one_mul]⟩

/-- The adjoint of a bounded element is bounded. -/
theorem IsBdd.star {a : H} (ha : IsBdd a) : IsBdd (star a) := by
  obtain ⟨C, hC⟩ := ha
  refine ⟨C, fun u => ?_⟩
  rcases (norm_nonneg (MathlibExt.GNS.act (Star.star a) u)).eq_or_lt with h | h
  · rw [← h]
    rcases (norm_nonneg u).eq_or_lt with h' | h'
    · rw [← h', mul_zero]
    · exact (norm_nonneg _).trans (hC u)
  · have h1 : ‖MathlibExt.GNS.act (Star.star a) u‖ ^ 2 ≤ ‖u‖ * (C * ‖MathlibExt.GNS.act (Star.star a) u‖) := by
      rw [norm_sq_eq_re_inner (𝕜 := ℂ), inner_act, star_star]
      exact (re_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left (hC _) (norm_nonneg _))
    refine le_of_mul_le_mul_right ?_ h
    calc _ = ‖MathlibExt.GNS.act (Star.star a) u‖ ^ 2 := (sq _).symm
      _ ≤ _ := h1
      _ = _ := by ring

/-! ### The representation on the Hilbert space -/

open UniformSpace (Completion)

variable (H) in
/-- The Hilbert space of all states: the completion of `Pre H`. -/
abbrev Hil : Type _ := Completion (Pre H)

/-- The bounded operator of a bounded element. -/
noncomputable def rep₀ (a : H) (ha : IsBdd a) : Hil H →L[ℂ] Hil H :=
  (Completion.toComplL.comp ((MathlibExt.GNS.act a : Pre H →ₗ[ℂ] Pre H).mkContinuousOfExistsBound ha)).extend
    (Completion.toComplL (𝕜 := ℂ) (E := Pre H)) Completion.denseRange_coe
    (Completion.isUniformInducing_coe _)

theorem rep₀_coe (a : H) (ha : IsBdd a) (u : Pre H) : rep₀ a ha (u : Hil H) = (MathlibExt.GNS.act a u : Pre H) :=
  ContinuousLinearMap.extend_eq _ _ Completion.denseRange_coe (Completion.isUniformInducing_coe _) u

/-- Two bounded operators agree if they agree on `Pre H` up to the form. -/
theorem ext_hil {S T : Hil H →L[ℂ] Hil H}
    (h : ∀ u v : Pre H, inner ℂ (u : Hil H) (S (v : Hil H)) = inner ℂ (u : Hil H) (T (v : Hil H))) :
    S = T := by
  refine ContinuousLinearMap.ext fun x => ext_inner_left ℂ fun y => ?_
  refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) fun v u => h u v

end Enveloping

section

variable {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H]
open Enveloping
open UniformSpace (Completion)

/-- **The representation of `H` on the Hilbert space of all states**, when every element is bounded. -/
noncomputable def Enveloping.rep (hb : ∀ a : H, IsBdd a) : H →+* (Hil H →L[ℂ] Hil H) where
  toFun a := rep₀ a (hb a)
  map_one' := ext_hil fun u v => by rw [rep₀_coe, MathlibExt.GNS.act_one]; rfl
  map_mul' a b := ext_hil fun u v => by
    rw [rep₀_coe, MathlibExt.GNS.act_mul, ContinuousLinearMap.mul_apply, rep₀_coe, rep₀_coe]
  map_zero' := ext_hil fun u v => by
    have h := inner_act_smul 0 (0 : H) u v
    rw [zero_smul, Rat.cast_zero, zero_mul] at h
    rw [rep₀_coe, UniformSpace.Completion.inner_coe, h, ContinuousLinearMap.zero_apply, inner_zero_right]
  map_add' a b := ext_hil fun u v => by
    rw [rep₀_coe, UniformSpace.Completion.inner_coe, inner_act_add, ContinuousLinearMap.add_apply, inner_add_right,
      rep₀_coe, rep₀_coe, UniformSpace.Completion.inner_coe, UniformSpace.Completion.inner_coe]

namespace Enveloping

variable (hb : ∀ a : H, IsBdd a)

theorem rep_coe (a : H) (u : Pre H) : rep hb a (u : Hil H) = (MathlibExt.GNS.act a u : Pre H) := rep₀_coe a (hb a) u

theorem rep_star (a : H) : rep hb (star a) = star (rep hb a) := ext_hil fun u v => by
  rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right, rep_coe, rep_coe,
    UniformSpace.Completion.inner_coe, UniformSpace.Completion.inner_coe, inner_act]

/-- The cyclic vector of a state. -/
noncomputable def cyc (φ : States H) : Pre H := Finsupp.single φ (Finsupp.single 1 1)

/-- **Every state is a vector state.** -/
theorem inner_cyc (φ : States H) (a : H) :
    inner ℂ (cyc φ : Hil H) (rep hb a (cyc φ : Hil H)) = φ.1 a := by
  rw [rep_coe, UniformSpace.Completion.inner_coe, inner_def]
  have h1 : (cyc φ).at φ = Finsupp.single 1 1 := Finsupp.single_eq_same
  have h2 : (cyc φ).supp ⊆ {φ} := Finsupp.support_single_subset
  rw [MathlibExt.GNS.preForm_eq_sum h2, Finset.sum_singleton, MathlibExt.GNS.at_act, h1,
    MathlibExt.GNS.lmul_single, MathlibExt.GNS.form, Finsupp.sum_single_index (by rw [map_zero, zero_mul]),
    MathlibExt.GNS.pair,
    Finsupp.linearCombination_single]
  simp

end Enveloping

end

end BostConnes
