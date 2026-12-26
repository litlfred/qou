import BraidKnotOctonion.Model.GLnRMatrix
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.FiniteType

/-!
# The two channels of `V ⊗ V` and the one-gluon exchange operator

`V = R^n` over a commutative ring `R`, `q * qi = 1`.

## Main results

* `S_chan`, `chanBasis`, `ker_sub`, `ker_add`: if `q + qi` is a unit, `V ⊗ V` is free on the vectors
  `e_i ⊗ e_i`, `q e_i ⊗ e_j + e_j ⊗ e_i` (`i < j`) and `e_j ⊗ e_i - q e_i ⊗ e_j` (`j < i`); the first two
  families are a basis of `ker (Ř - q)`, the last one of `ker (Ř + qi)`.
* `gT`: the traceless elementary operators `E_{ab} - ν δ_{ab}`, `n ν = 1`; `dual_gT`: they are dual to each
  other for the trace form on traceless operators, so `Σ gT a b ⊗ gT b a` is the Casimir tensor of `𝔰𝔩_n`.
* `casimir_V`: it acts on `V` as `n - ν`; `exchange`: `Σ gT a b ⊗ gT b a = (flip) - ν` on `V ⊗ V`;
  `casimir_VV`: the Casimir acts on `V ⊗ V` as `2 (n - ν) + 2 (flip - ν)`.
* `exchange_chan`: `flip - ν` is `1 - ν` on symmetric and `-1 - ν` on antisymmetric tensors.

No axioms beyond Lean's and Mathlib's.
-/

namespace QOU.OrientedSkein.GLn

open TensorProduct

universe u

variable {R : Type u} [CommRing R] {n : ℕ}

/-! ## Eigenvectors of the braiding -/

section Channels

variable (q qi : R)

/-- The channel vector indexed by `(i, j)`: symmetric for `i ≤ j`, antisymmetric for `j < i`. -/
noncomputable def chan (p : Fin n × Fin n) : XX R n :=
  if p.1 = p.2 then e p.1 ⊗ₜ e p.2
  else if p.1 < p.2 then q • (e p.1 ⊗ₜ e p.2) + e p.2 ⊗ₜ e p.1
  else e p.2 ⊗ₜ e p.1 - q • (e p.1 ⊗ₜ e p.2)

theorem chan_sym (h : q * qi = 1) (i j : Fin n) (hij : i ≤ j) :
    (S q qi).hom (chan q (i, j)) = q • chan q (i, j) := by
  rcases hij.eq_or_lt with rfl | hlt
  · simp only [chan, if_true]
    rw [S_ee, rv, if_pos rfl]
  · simp only [chan, if_neg hlt.ne, if_pos hlt]
    rw [map_add, map_smul, S_ee, S_ee, rv, rv, if_neg hlt.ne, if_pos hlt, if_neg hlt.ne',
      if_neg hlt.not_gt]
    match_scalars <;> first | ring1 | linear_combination h | linear_combination -h

theorem chan_anti (h : q * qi = 1) (i j : Fin n) (hji : j < i) :
    (S q qi).hom (chan q (i, j)) = -qi • chan q (i, j) := by
  simp only [chan, if_neg hji.ne', if_neg hji.not_gt]
  rw [map_sub, map_smul, S_ee, S_ee, rv, rv, if_neg hji.ne, if_pos hji, if_neg hji.ne',
    if_neg hji.not_gt]
  match_scalars <;> first | ring1 | linear_combination h | linear_combination -h

/-- `e_i ⊗ e_j ↦` the channel vector `(i, j)`. -/
noncomputable def chanMap : XX R n →ₗ[R] XX R n := (bas R n).constr R (chan q)

theorem chanMap_surjective (h : q * qi = 1) (hu : IsUnit (q + qi)) :
    Function.Surjective (chanMap (n := n) q) := by
  rw [← LinearMap.range_eq_top, chanMap, Module.Basis.constr_range, eq_top_iff, ← (bas R n).span_eq,
    Submodule.span_le]
  obtain ⟨u, hu⟩ := hu.exists_left_inv
  have mem : ∀ p, chan (n := n) q p ∈ Submodule.span R (Set.range (chan (n := n) q)) :=
    fun p => Submodule.subset_span ⟨p, rfl⟩
  have key : ∀ i j : Fin n, i < j →
      (e i ⊗ₜ e j : XX R n) = (u * qi) • (q • chan q (i, j) + chan q (j, i)) ∧
      (e j ⊗ₜ e i : XX R n) = (u * qi) • (chan q (i, j) - q • chan q (j, i)) := by
    intro i j hij
    simp only [chan, if_neg hij.ne, if_pos hij, if_neg hij.ne', if_neg hij.not_gt]
    constructor <;> match_scalars
    · linear_combination -hu - u * q * h
    · ring
    · linear_combination -hu - u * q * h
    · ring
  rintro _ ⟨⟨i, j⟩, rfl⟩
  rw [bas_apply, SetLike.mem_coe]
  rcases lt_trichotomy i j with hij | rfl | hij
  · rw [(key i j hij).1]
    exact Submodule.smul_mem _ _ (add_mem (Submodule.smul_mem _ _ (mem _)) (mem _))
  · simpa [chan] using mem (i, i)
  · rw [(key j i hij).2]
    exact Submodule.smul_mem _ _ (sub_mem (mem _) (Submodule.smul_mem _ _ (mem _)))

/-- The channel vectors are a basis of `V ⊗ V` when `q + qi` is a unit. -/
noncomputable def chanBasis (h : q * qi = 1) (hu : IsUnit (q + qi)) :
    Module.Basis (Fin n × Fin n) R (XX R n) :=
  haveI : Module.Finite R (XX R n) := Module.Finite.of_basis (bas R n)
  (bas R n).map (LinearEquiv.ofBijective (chanMap q)
    (OrzechProperty.bijective_of_surjective_endomorphism _ (chanMap_surjective q qi h hu)))

theorem chanBasis_apply (h : q * qi = 1) (hu : IsUnit (q + qi)) (p : Fin n × Fin n) :
    chanBasis q qi h hu p = chan q p := by
  rw [chanBasis, Module.Basis.map_apply]
  exact (bas R n).constr_basis R _ p

/-- An eigenspace of an operator that is diagonal in a basis. -/
theorem ker_diag {ι M : Type*} [Fintype ι] [AddCommGroup M] [Module R M] (B : Module.Basis ι R M)
    (f : M →ₗ[R] M) (s : Set ι) (a b : R) (hab : IsUnit (a - b)) (hs : ∀ i ∈ s, f (B i) = a • B i)
    (hs' : ∀ i ∉ s, f (B i) = b • B i) :
    LinearMap.ker (f - a • LinearMap.id) = Submodule.span R (B '' s) := by
  apply le_antisymm
  · intro x hx
    rw [B.mem_span_image]
    intro i hi
    by_contra his
    refine Finsupp.mem_support_iff.mp hi ?_
    have hg : B.coord i ∘ₗ (f - a • LinearMap.id) = (b - a) • B.coord i := by
      refine B.ext fun k => ?_
      by_cases hk : k ∈ s
      · have hki : k ≠ i := fun hki => his (hki ▸ hk)
        simp [hs k hk, Finsupp.single_eq_of_ne hki.symm]
      · by_cases hki : k = i
        · subst hki; simp [hs' k hk]
        · simp [hs' k hk, Finsupp.single_eq_of_ne (Ne.symm hki)]
    have h1 := LinearMap.congr_fun hg x
    rw [LinearMap.comp_apply, LinearMap.mem_ker.mp hx, map_zero, LinearMap.smul_apply, smul_eq_mul] at h1
    have h2 : (a - b) * B.coord i x = 0 := by linear_combination h1
    exact hab.mul_right_eq_zero.mp h2
  · rw [Submodule.span_le]
    rintro _ ⟨i, hi, rfl⟩
    simp [hs i hi]

/-- `ker (Ř - q)` has basis the symmetric channel vectors. -/
theorem ker_sub (h : q * qi = 1) (hu : IsUnit (q + qi)) :
    LinearMap.ker ((S (n := n) q qi).hom - q • LinearMap.id)
      = Submodule.span R (chan q '' {p | p.1 ≤ p.2}) := by
  have := ker_diag (chanBasis (n := n) q qi h hu) (S q qi).hom {p | p.1 ≤ p.2} q (-qi)
    (by rwa [sub_neg_eq_add])
    (fun p hp => by rw [chanBasis_apply]; exact chan_sym q qi h p.1 p.2 hp)
    (fun p hp => by rw [chanBasis_apply]; exact chan_anti q qi h p.1 p.2 (not_le.mp hp))
  rwa [show ⇑(chanBasis (n := n) q qi h hu) = chan q from funext (chanBasis_apply q qi h hu)] at this

/-- `ker (Ř + qi)` has basis the antisymmetric channel vectors. -/
theorem ker_add (h : q * qi = 1) (hu : IsUnit (q + qi)) :
    LinearMap.ker ((S (n := n) q qi).hom - (-qi) • LinearMap.id)
      = Submodule.span R (chan q '' {p | p.2 < p.1}) := by
  have := ker_diag (chanBasis (n := n) q qi h hu) (S q qi).hom {p | p.2 < p.1} (-qi) q
    (by rw [← neg_add', add_comm]; exact hu.neg)
    (fun p hp => by rw [chanBasis_apply]; exact chan_anti q qi h p.1 p.2 hp)
    (fun p hp => by rw [chanBasis_apply]; exact chan_sym q qi h p.1 p.2 (not_lt.mp hp))
  rwa [show ⇑(chanBasis (n := n) q qi h hu) = chan q from funext (chanBasis_apply q qi h hu)] at this

end Channels

/-! ## The Casimir tensor of `𝔰𝔩_n` -/

section Casimir

variable (ν : R)

/-- `E_{ab} - ν δ_{ab}`. -/
noncomputable def gT (a b : Fin n) : X R n →ₗ[R] X R n :=
  LinearMap.toSpanSingleton R (X R n) (e a) ∘ₗ (LinearMap.proj b : (Fin n → R) →ₗ[R] R)
    - (if a = b then ν else 0) • LinearMap.id

theorem gT_e (a b c : Fin n) :
    gT ν a b (e c) = (if b = c then (1 : R) else 0) • e a - (if a = b then ν else 0) • (e c : X R n) := by
  have : (Pi.single c 1 : Fin n → R) b = if b = c then (1 : R) else 0 := Pi.single_apply c 1 b
  rw [← this]
  rfl

/-- The trace of an operator on `V`. -/
noncomputable def tr (f : X R n →ₗ[R] X R n) : R := ∑ c, (basX R n).coord c (f (e c))

theorem coord_e (a c : Fin n) : (basX R n).coord a (e c) = if c = a then (1 : R) else 0 := by
  rw [← basX_apply, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]

theorem tr_gT (hν : (n : R) * ν = 1) (a b : Fin n) : tr (gT ν a b) = 0 := by
  simp only [tr, gT_e, map_sub, map_smul, coord_e, smul_eq_mul, mul_ite,
    mul_one, mul_zero, Finset.sum_sub_distrib, if_true]
  by_cases hab : a = b
  · subst hab
    simp [hν]
  · simp [hab, Ne.symm hab]

/-- For the trace form, `gT b a` is dual to `gT a b` on traceless operators. -/
theorem dual_gT (f : X R n →ₗ[R] X R n) (hf : tr f = 0) :
    ∑ a, ∑ b, tr (f ∘ₗ gT ν a b) • gT ν b a = f := by
  have ht : ∀ a b, tr (f ∘ₗ gT ν a b) = (basX R n).coord b (f (e a)) := by
    intro a b
    have : tr (f ∘ₗ gT ν a b) = (basX R n).coord b (f (e a)) - (if a = b then ν else 0) * tr f := by
      simp only [tr, LinearMap.comp_apply, gT_e, map_sub, map_smul, smul_eq_mul, ite_mul, one_mul, zero_mul,
        Finset.sum_sub_distrib]
      rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]
      by_cases hab : a = b <;> simp [hab, Finset.mul_sum]
    rw [this, hf, mul_zero, sub_zero]
  refine (basX R n).ext fun c => ?_
  rw [basX_apply]
  simp only [ht, LinearMap.sum_apply, LinearMap.smul_apply, gT_e, smul_sub, Finset.sum_sub_distrib]
  have h1 : ∑ a, ∑ b, (basX R n).coord b (f (e a)) • (if a = c then (1 : R) else 0) • (e b : X R n)
      = f (e c) := by
    rw [Finset.sum_eq_single c (fun a _ ha => by simp [ha]) (by simp)]
    simp only [if_true, one_smul]
    have := (basX R n).sum_repr (f (e c))
    simpa only [basX_apply, Module.Basis.coord_apply] using this
  have h2 : ∑ a, ∑ b, (basX R n).coord b (f (e a)) • (if b = a then ν else 0) • (e c : X R n) = 0 := by
    have : ∀ a, ∑ b, (basX R n).coord b (f (e a)) • (if b = a then ν else 0) • (e c : X R n)
        = ((basX R n).coord a (f (e a)) * ν) • e c := by
      intro a
      rw [Finset.sum_eq_single a (fun b _ hb => by simp [hb]) (by simp), if_pos rfl, smul_smul]
    simp only [this]
    rw [← Finset.sum_smul, ← Finset.sum_mul]
    change (tr f * ν) • _ = _
    rw [hf, zero_mul, zero_smul]
  rw [h1, h2, sub_zero]

/-- The Casimir acts on `V` as `n - ν`. -/
theorem casimir_V (hν : (n : R) * ν = 1) :
    ∑ a, ∑ b, gT ν a b ∘ₗ gT ν b a = ((n : R) - ν) • (LinearMap.id : X R n →ₗ[R] X R n) := by
  refine (basX R n).ext fun c => ?_
  rw [basX_apply]
  have h1 : ∀ a b : Fin n, gT ν a b (gT ν b a (e c))
      = (if a = c then (1 : R) else 0) • e a
        - ((if a = c then (1 : R) else 0) * (if a = b then ν else 0)) • e b
        - ((if b = a then ν else 0) * (if b = c then (1 : R) else 0)) • e a
        + ((if b = a then ν else 0) * (if a = b then ν else 0)) • (e c : X R n) := by
    intro a b
    rw [gT_e, map_sub, map_smul, map_smul, gT_e, gT_e, if_pos rfl]
    module
  simp only [LinearMap.sum_apply, LinearMap.comp_apply, h1, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    LinearMap.smul_apply, LinearMap.id_apply]
  have k1 : ∑ a : Fin n, ∑ _b : Fin n, (if a = c then (1 : R) else 0) • (e a : X R n) = (n : R) • e c := by
    rw [Finset.sum_eq_single c (fun a _ ha => by simp [ha]) (by simp)]
    simp [Nat.cast_smul_eq_nsmul]
  have k2 : ∑ a : Fin n, ∑ b : Fin n, ((if a = c then (1 : R) else 0) * (if a = b then ν else 0)) •
      (e b : X R n) = ν • e c := by
    rw [Finset.sum_eq_single c (fun a _ ha => by simp [ha]) (by simp)]
    simp
  have k3 : ∑ a : Fin n, ∑ b : Fin n, ((if b = a then ν else 0) * (if b = c then (1 : R) else 0)) •
      (e a : X R n) = ν • e c := by
    rw [Finset.sum_eq_single c (fun a _ ha => by simp [Ne.symm ha]) (by simp)]
    simp
  have k4 : ∑ a : Fin n, ∑ b : Fin n, ((if b = a then ν else 0) * (if a = b then ν else 0)) •
      (e c : X R n) = ((n : R) * (ν * ν)) • e c := by
    have : ∀ a : Fin n, ∑ b : Fin n, ((if b = a then ν else 0) * (if a = b then ν else 0)) •
        (e c : X R n) = (ν * ν) • e c := fun a => by
      rw [Finset.sum_eq_single a (fun b _ hb => by simp [hb]) (by simp)]
      simp
    simp only [this, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    rw [← Nat.cast_smul_eq_nsmul R, smul_smul]
  rw [k1, k2, k3, k4, ← mul_assoc, hν]
  module

/-- The flip of `V ⊗ V`. -/
noncomputable def flip : XX R n →ₗ[R] XX R n := (TensorProduct.comm R (X R n) (X R n)).toLinearMap

theorem flip_ee (c d : Fin n) : flip (e c ⊗ₜ e d : XX R n) = e d ⊗ₜ e c := rfl

/-- **The exchange operator.** `Σ gT a b ⊗ gT b a = flip - ν`. -/
theorem exchange (hν : (n : R) * ν = 1) :
    ∑ a, ∑ b, TensorProduct.map (gT ν a b) (gT ν b a) = flip (R := R) (n := n) - ν • LinearMap.id := by
  refine (bas R n).ext fun ⟨c, d⟩ => ?_
  rw [bas_apply]
  have h1 : ∀ a b : Fin n, TensorProduct.map (gT ν a b) (gT ν b a) (e c ⊗ₜ e d : XX R n)
      = ((if b = c then (1 : R) else 0) * (if a = d then (1 : R) else 0)) • (e a ⊗ₜ e b : XX R n)
        - ((if b = c then (1 : R) else 0) * (if b = a then ν else 0)) • (e a ⊗ₜ e d : XX R n)
        - ((if a = b then ν else 0) * (if a = d then (1 : R) else 0)) • (e c ⊗ₜ e b : XX R n)
        + ((if a = b then ν else 0) * (if b = a then ν else 0)) • (e c ⊗ₜ e d : XX R n) := by
    intro a b
    rw [TensorProduct.map_tmul, gT_e, gT_e]
    simp only [TensorProduct.sub_tmul, TensorProduct.tmul_sub, TensorProduct.smul_tmul_smul]
    module
  simp only [LinearMap.sum_apply, h1, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, flip_ee]
  have k1 : ∑ a : Fin n, ∑ b : Fin n, ((if b = c then (1 : R) else 0) * (if a = d then (1 : R) else 0)) •
      (e a ⊗ₜ e b : XX R n) = e d ⊗ₜ e c := by
    rw [Finset.sum_eq_single d (fun a _ ha => by simp [ha]) (by simp),
      Finset.sum_eq_single c (fun a _ ha => by simp [ha]) (by simp)]
    simp
  have k2 : ∑ a : Fin n, ∑ b : Fin n, ((if b = c then (1 : R) else 0) * (if b = a then ν else 0)) •
      (e a ⊗ₜ e d : XX R n) = ν • (e c ⊗ₜ e d) := by
    rw [Finset.sum_comm, Finset.sum_eq_single c (fun a _ ha => by simp [ha]) (by simp),
      Finset.sum_eq_single c (fun a _ ha => by simp [Ne.symm ha]) (by simp)]
    simp
  have k3 : ∑ a : Fin n, ∑ b : Fin n, ((if a = b then ν else 0) * (if a = d then (1 : R) else 0)) •
      (e c ⊗ₜ e b : XX R n) = ν • (e c ⊗ₜ e d) := by
    rw [Finset.sum_eq_single d (fun a _ ha => by simp [ha]) (by simp),
      Finset.sum_eq_single d (fun a _ ha => by simp [Ne.symm ha]) (by simp)]
    simp
  have k4 : ∑ a : Fin n, ∑ b : Fin n, ((if a = b then ν else 0) * (if b = a then ν else 0)) •
      (e c ⊗ₜ e d : XX R n) = ((n : R) * (ν * ν)) • (e c ⊗ₜ e d) := by
    have : ∀ a : Fin n, ∑ b : Fin n, ((if a = b then ν else 0) * (if b = a then ν else 0)) •
        (e c ⊗ₜ e d : XX R n) = (ν * ν) • (e c ⊗ₜ e d) := fun a => by
      rw [Finset.sum_eq_single a (fun b _ hb => by simp [hb]) (by simp)]
      simp
    simp only [this, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    rw [← Nat.cast_smul_eq_nsmul R, smul_smul]
  rw [k1, k2, k3, k4, ← mul_assoc, hν]
  module

/-- The action of an operator on `V ⊗ V` by the Leibniz rule. -/
noncomputable def leib (f : X R n →ₗ[R] X R n) : XX R n →ₗ[R] XX R n :=
  TensorProduct.map f LinearMap.id + TensorProduct.map LinearMap.id f

/-- **The Casimir on `V ⊗ V`** is `2 (n - ν) + 2 (flip - ν)`. -/
theorem casimir_VV (hν : (n : R) * ν = 1) :
    ∑ a, ∑ b, leib (gT ν a b) ∘ₗ leib (gT ν b a)
      = (2 * ((n : R) - ν)) • LinearMap.id + (2 : R) • (flip (R := R) (n := n) - ν • LinearMap.id) := by
  have h1 : ∀ a b : Fin n, leib (gT ν a b) ∘ₗ leib (gT ν b a)
      = (TensorProduct.map (gT ν a b ∘ₗ gT ν b a) LinearMap.id
        + TensorProduct.map LinearMap.id (gT ν a b ∘ₗ gT ν b a))
        + (TensorProduct.map (gT ν a b) (gT ν b a) + TensorProduct.map (gT ν b a) (gT ν a b)) := by
    intro a b
    refine TensorProduct.ext' fun x y => ?_
    simp only [leib, LinearMap.comp_apply, LinearMap.add_apply, TensorProduct.map_tmul, LinearMap.id_apply,
      map_add]
    abel
  have h2 : ∑ a, ∑ b, TensorProduct.map (gT ν b a) (gT ν a b) = flip (R := R) (n := n) - ν • LinearMap.id := by
    rw [Finset.sum_comm]; exact exchange ν hν
  have h3 : ∑ a, ∑ b, TensorProduct.map (gT ν a b ∘ₗ gT ν b a) (LinearMap.id : X R n →ₗ[R] X R n)
      = ((n : R) - ν) • (LinearMap.id : XX R n →ₗ[R] XX R n) := by
    have := congrArg (fun f => TensorProduct.map f (LinearMap.id : X R n →ₗ[R] X R n)) (casimir_V ν hν)
    simp only [TensorProduct.map_smul_left, TensorProduct.map_id] at this
    rw [← this]
    refine TensorProduct.ext' fun x y => ?_
    simp only [LinearMap.sum_apply, TensorProduct.map_tmul, TensorProduct.sum_tmul]
  have h4 : ∑ a, ∑ b, TensorProduct.map (LinearMap.id : X R n →ₗ[R] X R n) (gT ν a b ∘ₗ gT ν b a)
      = ((n : R) - ν) • (LinearMap.id : XX R n →ₗ[R] XX R n) := by
    have := congrArg (fun f => TensorProduct.map (LinearMap.id : X R n →ₗ[R] X R n) f) (casimir_V ν hν)
    simp only [TensorProduct.map_smul_right, TensorProduct.map_id] at this
    rw [← this]
    refine TensorProduct.ext' fun x y => ?_
    simp only [LinearMap.sum_apply, TensorProduct.map_tmul, TensorProduct.tmul_sum]
  simp only [h1, Finset.sum_add_distrib]
  rw [h3, h4, exchange ν hν, h2]
  module

/-- On the symmetric tensors `flip - ν` is `1 - ν`, on the antisymmetric ones `-1 - ν`. -/
theorem exchange_chan (i j : Fin n) :
    (flip (R := R) (n := n) - ν • (LinearMap.id : XX R n →ₗ[R] XX R n)) (chan (1 : R) (i, j))
      = (if i ≤ j then 1 - ν else -1 - ν) • chan (1 : R) (i, j) := by
  rcases lt_trichotomy i j with hij | rfl | hij
  · simp only [chan, if_neg hij.ne, if_pos hij, if_pos hij.le, one_smul, LinearMap.sub_apply, map_add,
      flip_ee, LinearMap.smul_apply, LinearMap.id_apply]
    module
  · simp only [chan, if_true, le_refl, LinearMap.sub_apply, flip_ee, LinearMap.smul_apply,
      LinearMap.id_apply]
    module
  · simp only [chan, if_neg hij.ne', if_neg hij.not_gt, if_neg hij.not_ge, one_smul, LinearMap.sub_apply,
      map_sub, flip_ee, LinearMap.smul_apply, LinearMap.id_apply]
    module

end Casimir

end QOU.OrientedSkein.GLn
