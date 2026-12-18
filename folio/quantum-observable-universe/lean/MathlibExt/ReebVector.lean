/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Alternating.DomCoprod
import Mathlib.LinearAlgebra.TensorProduct.Associator
import Mathlib.Topology.Algebra.Module.Alternating.Basic
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

set_option autoImplicit false

/-!
# The Reeb vector of a `(1, 2)`-form pair in rank three, over a commutative ring

A contact form `α` on a `3`-manifold has, at each point `x`, a covector `a = α x` and an
alternating `2`-form `b = (dα) x` on the tangent space, with `a ∧ b ≠ 0`. The Reeb vector at `x`
is the unique `r` with `a r = 1` and `ι_r b = 0`. This file proves that fact as pointwise algebra,
ring-first: no field, no ordering, no analysis. It imports only Mathlib.

## The wedge in closed form

`shuffleWedge a b` is the wedge of an `R`-valued alternating `m`-map and a `G`-valued alternating
`n`-map (`AlternatingMap.domCoprod`, `R ⊗ G ≃ G`, `Fin m ⊕ Fin n ≃ Fin (m + n)`); it is
definitionally the corpus wedge `QOU.Core.AlternatingFormPullback.wedge` of manifold forms.
`wedge12_apply` evaluates its `(1, 2)` case:

  `(a ∧ b) (v₀, v₁, v₂) = a v₀ • b (v₁, v₂) - a v₁ • b (v₀, v₂) - a v₂ • b (v₁, v₀)`.

The shuffle quotient `Perm.ModSumCongr (Fin 1) (Fin 2)` is enumerated by where a permutation
sends the `1`-form slot (`mk_eq_rep`, `rep_bijective`), so the sum has exactly three terms.
`ContactForms.shuffleWedge_eq_wedge12` then identifies it with the explicit `wedge12` of
`MathlibExt/ContactForms.lean`.

## The Reeb vector

Over a commutative ring `R`, let `V` be free with basis `e : Fin 3 → V`, `a` an alternating
`1`-form and `b` an alternating `2`-form on `V`. With `B i j = b (e i, e j)`:

* `reebRaw e b = B 1 2 • e 0 - B 0 2 • e 1 + B 0 1 • e 2` (the "cross product" of `b`);
* `contract_reebRaw`: `ι_{reebRaw} b = 0`, identically;
* `oneForm_reebRaw`: `a (reebRaw) = vol e a b`, the value of `a ∧ b` on the frame;
* `cramer`: for every alternating `3`-form `c`, `c e • v = ∑ i, c (e with v in slot i) • e i`;
* `vol_smul_eq_of_contract_eq_zero`: if `ι_v b = 0` then `vol e a b • v = a v • reebRaw`;
* **`existsUnique_reeb`**: if `vol e a b` is a unit, exactly one `r` has `a r = 1` and
  `ι_r b = 0`; `reeb e a b hu` is it (`oneForm_reeb`, `contract_reeb`, `eq_reeb`);
* `eq_zero_of_frame`, `vol_eq_zero_iff`: `vol e a b = 0` iff `a ∧ b = 0`. Over a field the unit
  hypothesis is therefore `a ∧ b ≠ 0`; that one field step is taken where it is used
  (`ManifoldForm.IsContactForm.reeb`, `QOU.Transcendental.MathlibExt.ContactManifold`).
* `compContinuousLinearMap_eq_zero_iff`: precomposing a continuous alternating map with a
  surjective linear map loses nothing (used for pullbacks of contact forms).

TODO upstream: `Mathlib.LinearAlgebra.Alternating.DomCoprod` (`wedge12_apply`) and
`Mathlib.LinearAlgebra.Alternating.Basic` (`cramer`, `eq_zero_of_frame`); bean qou-vspi.

No `sorry`, no axiom, no empirical input.
-/

namespace ReebVector

open Equiv

variable {R : Type*} [CommRing R] {E : Type*} [AddCommGroup E] [Module R E]
  {G : Type*} [AddCommGroup G] [Module R G]

/-! ### The `(1, 2)`-shuffle wedge in closed form -/

/-- The shuffle wedge `a ∧ b` of an `R`-valued alternating `m`-map and a `G`-valued alternating
`n`-map: `AlternatingMap.domCoprod`, then `R ⊗ G ≃ G` on values and `Fin m ⊕ Fin n ≃ Fin (m + n)`
on indices. It is definitionally `shuffleWedge`, the wedge of the
corpus's manifold forms.
TODO upstream: `Mathlib.LinearAlgebra.Alternating.DomCoprod` — a `Fin`-indexed wedge of a scalar
form with a vector-valued form. -/
def shuffleWedge {m n : ℕ} (a : E [⋀^Fin m]→ₗ[R] R) (b : E [⋀^Fin n]→ₗ[R] G) :
    E [⋀^Fin (m + n)]→ₗ[R] G :=
  ((TensorProduct.lid R G).toLinearMap.compAlternatingMap (a.domCoprod b)).domDomCongr
    finSumFinEquiv

/-- The representative of the shuffle class sending the `1`-form slot to `t`. -/
def rep (t : Fin 1 ⊕ Fin 2) : Perm (Fin 1 ⊕ Fin 2) := swap (Sum.inl 0) t

theorem mk_eq_rep (σ : Perm (Fin 1 ⊕ Fin 2)) :
    (Quotient.mk'' σ : Perm.ModSumCongr (Fin 1) (Fin 2)) =
      Quotient.mk'' (rep (σ (Sum.inl 0))) := by
  apply Quotient.sound'
  rw [QuotientGroup.leftRel_apply]
  apply Perm.mem_sumCongrHom_range_of_perm_mapsTo_inl
  rintro _ ⟨i, rfl⟩
  obtain rfl : i = 0 := Subsingleton.elim _ _
  exact ⟨0, by simp [rep]⟩

theorem rep_bijective :
    Function.Bijective (fun t ↦ (Quotient.mk'' (rep t) : Perm.ModSumCongr (Fin 1) (Fin 2))) := by
  refine ⟨fun s t h ↦ ?_, fun q ↦ ?_⟩
  · have h := Quotient.exact' h
    rw [QuotientGroup.leftRel_apply] at h
    obtain ⟨⟨e, f⟩, hef⟩ := h
    have := congrArg (· (Sum.inl 0)) hef
    simp [rep] at this
    rw [Subsingleton.elim (e 0) 0, eq_comm, swap_apply_eq_iff, swap_apply_left] at this
    exact this.symm
  · induction q using Quotient.inductionOn' with
    | h σ => exact ⟨σ (Sum.inl 0), (mk_eq_rep σ).symm⟩

theorem sum_modSumCongr {M : Type*} [AddCommMonoid M] [Fintype (Perm.ModSumCongr (Fin 1) (Fin 2))]
    (g : Perm.ModSumCongr (Fin 1) (Fin 2) → M) :
    ∑ q, g q = ∑ t, g (Quotient.mk'' (rep t)) :=
  (Fintype.sum_bijective _ rep_bijective _ _ fun _ ↦ rfl).symm

theorem wedge12_apply (a : E [⋀^Fin 1]→ₗ[R] R) (b : E [⋀^Fin 2]→ₗ[R] G) (v : Fin 3 → E) :
    shuffleWedge a b v =
      a ![v 0] • b ![v 1, v 2] - a ![v 1] • b ![v 0, v 2] - a ![v 2] • b ![v 1, v 0] := by
  simp only [shuffleWedge, AlternatingMap.domDomCongr_apply, LinearMap.compAlternatingMap_apply]
  rw [← AlternatingMap.coe_multilinearMap, AlternatingMap.domCoprod_coe, MultilinearMap.sum_apply]
  rw [sum_modSumCongr]
  simp only [Fintype.sum_sum_type, Fin.sum_univ_one, Fin.sum_univ_two,
    AlternatingMap.domCoprod.summand_mk'', rep]
  have h1 : Sum.inl (0 : Fin 1) ≠ (Sum.inr 0 : Fin 1 ⊕ Fin 2) := Sum.inl_ne_inr
  have h2 : Sum.inl (0 : Fin 1) ≠ (Sum.inr 1 : Fin 1 ⊕ Fin 2) := Sum.inl_ne_inr
  simp [Perm.sign_swap h1, Perm.sign_swap h2, MultilinearMap.domDomCongr_apply,
    MultilinearMap.domCoprod_apply, MultilinearMap.neg_apply]
  have e1 : (fun i : Fin 1 ↦ v (finSumFinEquiv (m := 1) (n := 2) (Sum.inl i))) = ![v 0] := by
    funext i; fin_cases i; rfl
  have e2 : (fun i : Fin 2 ↦ v (finSumFinEquiv (m := 1) (n := 2) (Sum.inr i))) = ![v 1, v 2] := by
    funext i; fin_cases i <;> rfl
  have e3 : (fun i : Fin 1 ↦ v (finSumFinEquiv (m := 1) (n := 2) (swap (Sum.inl 0) (Sum.inr 0) (Sum.inl i)))) =
      ![v 1] := by
    funext i; fin_cases i; rfl
  have e4 : (fun i : Fin 2 ↦ v (finSumFinEquiv (m := 1) (n := 2) (swap (Sum.inl 0) (Sum.inr 0) (Sum.inr i)))) =
      ![v 0, v 2] := by
    funext i; fin_cases i <;> rfl
  have e5 : (fun i : Fin 1 ↦ v (finSumFinEquiv (m := 1) (n := 2) (swap (Sum.inl 0) (Sum.inr 1) (Sum.inl i)))) =
      ![v 2] := by
    funext i; fin_cases i; rfl
  have e6 : (fun i : Fin 2 ↦ v (finSumFinEquiv (m := 1) (n := 2) (swap (Sum.inl 0) (Sum.inr 1) (Sum.inr i)))) =
      ![v 1, v 0] := by
    funext i; fin_cases i <;> rfl
  rw [e1, e2, e3, e4, e5, e6]
  abel

/-! ### Two-forms: antisymmetry and linearity in one slot -/

section Forms

variable {V : Type*} [AddCommGroup V] [Module R V]

theorem two_self (b : V [⋀^Fin 2]→ₗ[R] R) (x : V) : b ![x, x] = 0 :=
  b.map_eq_zero_of_eq ![x, x] (i := 0) (j := 1) rfl (by decide)

theorem two_antisymm (b : V [⋀^Fin 2]→ₗ[R] R) (x y : V) : b ![y, x] = -b ![x, y] := by
  have h := b.map_swap ![x, y] (i := 0) (j := 1) (by decide)
  have hv : ![x, y] ∘ swap (0 : Fin 2) 1 = ![y, x] := by
    funext i; fin_cases i <;> rfl
  rwa [hv] at h

/-- A `1`-form as a linear functional: `oneLin a v = a ![v]`. -/
def oneLin (a : V [⋀^Fin 1]→ₗ[R] R) : V →ₗ[R] R :=
  a.toMultilinearMap.toLinearMap ![0] 0

@[simp] theorem oneLin_apply (a : V [⋀^Fin 1]→ₗ[R] R) (v : V) : oneLin a v = a ![v] := by
  simp only [oneLin, MultilinearMap.toLinearMap_apply, AlternatingMap.coe_multilinearMap]
  congr 1; funext i; fin_cases i; rfl

/-- A `2`-form with its second slot fixed at `w`, as a linear functional of the first slot. -/
def leftLin (b : V [⋀^Fin 2]→ₗ[R] R) (w : V) : V →ₗ[R] R :=
  b.toMultilinearMap.toLinearMap ![0, w] 0

@[simp] theorem leftLin_apply (b : V [⋀^Fin 2]→ₗ[R] R) (w v : V) : leftLin b w v = b ![v, w] := by
  simp only [leftLin, MultilinearMap.toLinearMap_apply, AlternatingMap.coe_multilinearMap]
  congr 1; funext i; fin_cases i <;> rfl

/-- A `2`-form with its first slot fixed at `u`, as a linear functional of the second slot:
the contraction `ι_u b`. -/
def contract (b : V [⋀^Fin 2]→ₗ[R] R) (u : V) : V →ₗ[R] R :=
  b.toMultilinearMap.toLinearMap ![u, 0] 1

@[simp] theorem contract_apply (b : V [⋀^Fin 2]→ₗ[R] R) (u w : V) : contract b u w = b ![u, w] := by
  simp only [contract, MultilinearMap.toLinearMap_apply, AlternatingMap.coe_multilinearMap]
  congr 1; funext i; fin_cases i <;> rfl

end Forms

/-! ### Cramer's rule for an alternating `3`-form -/

section Cramer

variable {V : Type*} [AddCommGroup V] [Module R V] (e : Module.Basis (Fin 3) R V)

/-- An alternating `3`-form evaluated on the frame with `v` in slot `i` is the `i`-th coordinate
of `v` times its value on the frame. -/
theorem update_frame (c : V [⋀^Fin 3]→ₗ[R] R) (i : Fin 3) (v : V) :
    c (Function.update (⇑e) i v) = e.repr v i * c e := by
  let L₁ : V →ₗ[R] R := c.toMultilinearMap.toLinearMap e i
  let L₂ : V →ₗ[R] R := c e • e.coord i
  have h : L₁ = L₂ := by
    refine e.ext fun j ↦ ?_
    simp only [L₁, L₂, MultilinearMap.toLinearMap_apply, AlternatingMap.coe_multilinearMap,
      LinearMap.smul_apply, Module.Basis.coord_apply, Module.Basis.repr_self, smul_eq_mul]
    by_cases hij : i = j
    · subst hij; simp
    · rw [c.map_eq_zero_of_eq _ (i := i) (j := j) (by simp [Function.update_of_ne (Ne.symm hij)])
        hij, Finsupp.single_eq_of_ne hij, mul_zero]
  have := LinearMap.congr_fun h v
  simpa [L₁, L₂, mul_comm] using this

/-- **Cramer's rule** for an alternating `3`-form on a free module of rank three. -/
theorem cramer (c : V [⋀^Fin 3]→ₗ[R] R) (v : V) :
    c e • v = ∑ i, c (Function.update (⇑e) i v) • e i := by
  simp_rw [update_frame, mul_comm _ (c e), mul_smul, ← Finset.smul_sum, e.sum_repr]

end Cramer

/-! ### The Reeb vector -/

section Reeb

variable {V : Type*} [AddCommGroup V] [Module R V] (e : Module.Basis (Fin 3) R V)
  (a : V [⋀^Fin 1]→ₗ[R] R) (b : V [⋀^Fin 2]→ₗ[R] R)

/-- The volume `(a ∧ b)(e₀, e₁, e₂)` of the wedge on the frame. -/
noncomputable def vol : R := shuffleWedge a b (⇑e)

/-- The unnormalised Reeb vector: the "cross product" of the `2`-form `b` in the frame `e`. -/
noncomputable def reebRaw : V := b ![e 1, e 2] • e 0 - b ![e 0, e 2] • e 1 + b ![e 0, e 1] • e 2

/-- `ι_{reebRaw} b = 0`, identically. -/
theorem contract_reebRaw (w : V) : b ![reebRaw e b, w] = 0 := by
  rw [← contract_apply]
  suffices h : contract b (reebRaw e b) = 0 by rw [h]; rfl
  refine e.ext fun j ↦ ?_
  rw [contract_apply, ← leftLin_apply, reebRaw]
  simp only [map_add, map_sub, map_smul, leftLin_apply, smul_eq_mul, LinearMap.zero_apply]
  fin_cases j <;>
  · simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, two_self,
      two_antisymm b (e 0) (e 1), two_antisymm b (e 0) (e 2), two_antisymm b (e 1) (e 2)]
    ring

/-- `a (reebRaw) = (a ∧ b)(e)`. -/
theorem oneForm_reebRaw : a ![reebRaw e b] = vol e a b := by
  rw [← oneLin_apply, reebRaw, vol, wedge12_apply]
  simp only [map_add, map_sub, map_smul, oneLin_apply, smul_eq_mul]
  simp only [two_antisymm b (e 0) (e 1)]
  ring

/-- **The kernel of `b` is spanned by `reebRaw`, weighted by the volume**: if `ι_v b = 0` then
`(a ∧ b)(e) • v = a v • reebRaw`. -/
theorem vol_smul_eq_of_contract_eq_zero (v : V) (hv : ∀ w, b ![v, w] = 0) :
    vol e a b • v = a ![v] • reebRaw e b := by
  have hv' : ∀ w, b ![w, v] = 0 := fun w ↦ by rw [two_antisymm, hv, neg_zero]
  rw [vol, cramer e (shuffleWedge a b) v, Fin.sum_univ_three]
  simp only [wedge12_apply]
  have u0 : Function.update (⇑e) 0 v = ![v, e 1, e 2] := by
    funext i; fin_cases i <;> simp
  have u1 : Function.update (⇑e) 1 v = ![e 0, v, e 2] := by
    funext i; fin_cases i <;> simp
  have u2 : Function.update (⇑e) 2 v = ![e 0, e 1, v] := by
    funext i; fin_cases i <;> simp
  rw [u0, u1, u2]
  simp [hv, hv', reebRaw, two_antisymm b (e 0) (e 1)]
  module

variable {e a b} in
/-- **The Reeb vector, ring-first.** If the volume `(a ∧ b)(e)` is a unit, there is exactly one
`r` with `a r = 1` and `ι_r b = 0`. -/
theorem existsUnique_reeb (hu : IsUnit (vol e a b)) :
    ∃! r : V, a ![r] = 1 ∧ ∀ w, b ![r, w] = 0 := by
  refine ⟨(↑hu.unit⁻¹ : R) • reebRaw e b, ⟨?_, fun w ↦ ?_⟩, fun r ⟨hr1, hr⟩ ↦ ?_⟩
  · rw [← oneLin_apply, map_smul, oneLin_apply, oneForm_reebRaw, smul_eq_mul]
    exact hu.val_inv_mul
  · rw [← leftLin_apply, map_smul, leftLin_apply, contract_reebRaw, smul_zero]
  · have h := vol_smul_eq_of_contract_eq_zero e a b r hr
    rw [hr1, one_smul] at h
    rw [← h, smul_smul, hu.val_inv_mul, one_smul]

end Reeb

/-! ### The Reeb vector as a function, and vanishing on one frame -/

section Frame

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- An alternating `3`-form on a free module of rank three vanishes as soon as it vanishes on one
basis: every injective re-indexing of the frame is a permutation. -/
theorem eq_zero_of_frame (e : Module.Basis (Fin 3) R V) (c : V [⋀^Fin 3]→ₗ[R] R)
    (h : c e = 0) : c = 0 := by
  refine e.ext_alternating fun v hv ↦ ?_
  have hb : Function.Bijective v := (Finite.injective_iff_bijective).mp hv
  have hσ : (fun i ↦ e (v i)) = (⇑e) ∘ ⇑(Equiv.ofBijective v hb) := rfl
  rw [hσ, c.map_perm, h, smul_zero]
  rfl

/-- The volume on a frame vanishes exactly when the wedge does. -/
theorem vol_eq_zero_iff (e : Module.Basis (Fin 3) R V) (a : V [⋀^Fin 1]→ₗ[R] R)
    (b : V [⋀^Fin 2]→ₗ[R] R) : vol e a b = 0 ↔ shuffleWedge a b = 0 :=
  ⟨eq_zero_of_frame e _, fun h ↦ by rw [vol, h]; rfl⟩

variable (e : Module.Basis (Fin 3) R V) (a : V [⋀^Fin 1]→ₗ[R] R) (b : V [⋀^Fin 2]→ₗ[R] R)

/-- The Reeb vector `(a ∧ b)(e)⁻¹ • reebRaw`, given that the volume is a unit. -/
noncomputable def reeb (hu : IsUnit (vol e a b)) : V := (↑hu.unit⁻¹ : R) • reebRaw e b

variable {e a b}

theorem oneForm_reeb (hu : IsUnit (vol e a b)) : a ![reeb e a b hu] = 1 := by
  rw [reeb, ← oneLin_apply, map_smul, oneLin_apply, oneForm_reebRaw, smul_eq_mul]
  exact hu.val_inv_mul

theorem contract_reeb (hu : IsUnit (vol e a b)) (w : V) : b ![reeb e a b hu, w] = 0 := by
  rw [reeb, ← leftLin_apply, map_smul, leftLin_apply, contract_reebRaw, smul_zero]

theorem eq_reeb (hu : IsUnit (vol e a b)) {r : V} (h1 : a ![r] = 1) (h2 : ∀ w, b ![r, w] = 0) :
    r = reeb e a b hu :=
  (existsUnique_reeb hu).unique ⟨h1, h2⟩ ⟨oneForm_reeb hu, contract_reeb hu⟩

end Frame

/-! ### Continuous alternating maps -/

/-- Precomposition with a surjective linear map is injective on continuous alternating maps:
`c ∘ L = 0` forces `c = 0`.
TODO upstream: `Mathlib.Topology.Algebra.Module.Alternating.Basic`. -/
theorem compContinuousLinearMap_eq_zero_iff {M M' F : Type*} [AddCommGroup M] [Module R M]
    [TopologicalSpace M] [AddCommGroup M'] [Module R M'] [TopologicalSpace M']
    [AddCommGroup F] [Module R F] [TopologicalSpace F] {ι : Type*}
    (c : M' [⋀^ι]→L[R] F) (L : M →L[R] M') (hL : Function.Surjective L) :
    c.compContinuousLinearMap L = 0 ↔ c = 0 := by
  refine ⟨fun h ↦ ?_, fun h ↦ by rw [h]; rfl⟩
  ext v
  choose u hu using fun i ↦ hL (v i)
  have := congrArg (fun c' : M [⋀^ι]→L[R] F ↦ c' u) h
  simp only [ContinuousAlternatingMap.compContinuousLinearMap_apply] at this
  rw [show (⇑L ∘ u) = v from funext hu] at this
  exact this

end ReebVector
