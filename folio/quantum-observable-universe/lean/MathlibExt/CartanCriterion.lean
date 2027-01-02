import Mathlib.Algebra.Lie.Weights.Killing
import Mathlib.LinearAlgebra.JordanChevalley
import Mathlib.LinearAlgebra.Eigenspace.Semisimple
import Mathlib.Algebra.Lie.Engel
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Algebra.Algebra.Rat
import MathlibExt.LieRegularCartanAbelian

/-!
# Cartan's criterion

Over a field `K` of characteristic zero, a finite-dimensional Lie algebra with trivial radical (in
particular a semisimple one) has non-degenerate Killing form. This is Mathlib issue #10068; Mathlib
proves the converse (`LieAlgebra.IsKilling` implies semisimple).

* `isNilpotent_of_trace_eq_zero`: over an algebraically closed field of characteristic zero, if
  `L ⊆ End(V)` has `tr(a c) = 0` for `a, c ∈ L`, `x` is a sum of brackets of elements of `L` and
  `ad x` preserves `L`, then `x` is nilpotent. The proof follows Humphreys §4.3: write
  `x = s + n` (Jordan–Chevalley), diagonalize `s` with eigenvalues `μᵢ`, and for a `ℚ`-linear
  functional `f` on `K` let `y` act by `f(μᵢ)`. Then `ad y` is a polynomial in `ad s`, which is the
  semisimple part of `ad x`, so `ad y` preserves `L` and `0 = tr(x y) = Σ μᵢ f(μᵢ)`. Applying `f`
  gives `Σ f(μᵢ)² = 0`, so every `μᵢ = 0`.
* `isNilpotent_of_trace_eq_zero'`: the same over any field of characteristic zero, by base change
  to the algebraic closure.
* `isSolvable_of_trace_eq_zero`: **Cartan's solvability criterion**. The derived algebra consists
  of nilpotent endomorphisms, so it is nilpotent by Engel's theorem.
* `isKilling_of_hasTrivialRadical`, `isKilling_of_isSemisimple`: **Cartan's criterion**. The
  Killing-orthogonal of `L` is an ideal whose adjoint image has zero trace form, so it is
  solvable, hence zero.
* `exists_abelian_cartan_of_isSemisimple`: `LieAlgebra.exists_abelian_cartan` without the
  `IsKilling` hypothesis.

There is no local `classical`: eigenbases come from `exists_linearIndependent`, and interpolation
through repeated points is proved by induction.

Tier: proved.
-/

open Module Polynomial

namespace LieAlgebra.CartanCriterion

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section Interp

variable {K : Type*} [Field K]

/-- **Interpolation** through points that may repeat, with consistent values. -/
theorem exists_interp : ∀ {n : ℕ} (p v : Fin n → K), (∀ i j, p i = p j → v i = v j) →
    ∃ Q : K[X], ∀ i, Q.eval (p i) = v i
  | 0, _, _, _ => ⟨0, fun i => i.elim0⟩
  | n + 1, p, v, h => by
    obtain ⟨Q, hQ⟩ := exists_interp (fun i => p i.succ) (fun i => v i.succ)
      (fun i j hij => h _ _ hij)
    by_cases hex : ∃ j : Fin n, p 0 = p j.succ
    · obtain ⟨j, hj⟩ := hex
      refine ⟨Q, fun i => ?_⟩
      refine Fin.cases ?_ (fun i => hQ i) i
      rw [hj, hQ j]
      exact (h _ _ hj).symm
    · push_neg at hex
      set P : K[X] := ∏ j : Fin n, (X - C (p j.succ))
      have hP : P.eval (p 0) ≠ 0 := by
        rw [eval_prod]
        exact Finset.prod_ne_zero_iff.mpr fun j _ => by
          rw [eval_sub, eval_X, eval_C]
          exact sub_ne_zero.mpr (hex j)
      refine ⟨Q + C ((v 0 - Q.eval (p 0)) / P.eval (p 0)) * P, fun i => ?_⟩
      refine Fin.cases ?_ (fun i => ?_) i
      · rw [eval_add, eval_mul, eval_C, div_mul_cancel₀ _ hP]
        ring
      · have : P.eval (p i.succ) = 0 := by
          rw [eval_prod]
          exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [eval_sub, eval_X, eval_C, sub_self])
        rw [eval_add, eval_mul, this, mul_zero, add_zero, hQ i]

end Interp

section Diag

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- An endomorphism diagonal in a basis, with eigenvalues `μ`. -/
def IsDiag {ι : Type*} (b : Basis ι K V) (T : Module.End K V) (μ : ι → K) : Prop :=
  ∀ i, T (b i) = μ i • b i

/-- **A map that is scalar on the eigenspaces of a diagonal `T` is a polynomial in `T`.** -/
theorem mem_adjoin_of_isDiag {ι : Type*} [Fintype ι] (b : Basis ι K V) {T U : Module.End K V}
    {μ g : ι → K} (hT : IsDiag b T μ) (hU : IsDiag b U g)
    (hg : ∀ i j, μ i = μ j → g i = g j) : ∃ Q : K[X], U = aeval T Q := by
  obtain ⟨Q, hQ⟩ := exists_interp (μ ∘ (Fintype.equivFin ι).symm) (g ∘ (Fintype.equivFin ι).symm)
    (fun i j hij => hg _ _ hij)
  refine ⟨Q, b.ext fun i => ?_⟩
  have hQi := hQ (Fintype.equivFin ι i)
  simp only [Function.comp_apply, Equiv.symm_apply_apply] at hQi
  rw [hU i, Module.End.aeval_apply_of_hasEigenvector (μ := μ i), hQi]
  exact ⟨Module.End.mem_eigenspace_iff.mpr (hT i), b.ne_zero i⟩

theorem coord_comp_of_isDiag {ι : Type*} [DecidableEq ι] (b : Basis ι K V) {T : Module.End K V} {μ : ι → K}
    (hT : IsDiag b T μ) (j : ι) : b.coord j ∘ₗ T = μ j • b.coord j :=
  b.ext fun k => by
    rw [LinearMap.comp_apply, hT k, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul,
      Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
    split_ifs with h
    · rw [h]
    · simp

/-- A map scalar on the eigenspaces of `T` acts on an eigenvector of `T` by its scalar. -/
theorem apply_of_isDiag {ι : Type*} [DecidableEq ι] (b : Basis ι K V) {T U : Module.End K V} {μ g : ι → K}
    (hT : IsDiag b T μ) (hU : IsDiag b U g) (hg : ∀ i j, μ i = μ j → g i = g j) (i : ι)
    {w : V} (hw : T w = μ i • w) : U w = g i • w :=
  b.ext_elem fun j => by
    have hU' := LinearMap.congr_fun (coord_comp_of_isDiag b hU j) w
    have hT' := LinearMap.congr_fun (coord_comp_of_isDiag b hT j) w
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, smul_eq_mul, Basis.coord_apply] at hU' hT'
    rw [hU', map_smul, Finsupp.smul_apply, smul_eq_mul]
    by_cases h : μ j = μ i
    · rw [hg _ _ h]
    · rw [hw, map_smul, Finsupp.smul_apply, smul_eq_mul] at hT'
      have : (μ j - μ i) * b.repr w j = 0 := by rw [sub_mul, ← hT', sub_self]
      rw [(mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr h), mul_zero, mul_zero]

/-- Coordinates of an eigenvector: `coord_j v = 0` unless `μ_j = c`. -/
theorem coord_eq_zero_of_eigen {n : ℕ} (b : Basis (Fin n) K V) {T : Module.End K V} {μ : Fin n → K}
    (hT : IsDiag b T μ) {c : K} {v : V} (hv : T v = c • v) (j : Fin n) (hj : μ j ≠ c) :
    b.coord j v = 0 := by
  have h1 : b.coord j (T v) = μ j * b.coord j v := by
    have : b.coord j ∘ₗ T = μ j • b.coord j := b.ext fun k => by
      rw [LinearMap.comp_apply, hT k, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul,
        Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
      split_ifs with h
      · rw [h]
      · simp
    exact LinearMap.congr_fun this v
  rw [hv, map_smul, smul_eq_mul] at h1
  have : (μ j - c) * b.coord j v = 0 := by rw [sub_mul, ← h1, sub_self]
  exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hj)

/-- The trace in a basis, without matrices: `tr f = Σᵢ bᵢ*(f bᵢ)`. -/
theorem trace_eq_sum_coord {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (f : Module.End K V) : LinearMap.trace K V f = ∑ i, b.coord i (f (b i)) := by
  have hf : f = ∑ i, (b.coord i).smulRight (f (b i)) := by
    refine b.ext fun j => ?_
    simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
    rw [Finset.sum_eq_single j (fun i _ hij => by simp [Ne.symm hij]) (by simp)]
    simp
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  conv_lhs => rw [hf]
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => LinearMap.trace_smulRight _ _

/-- **A semisimple endomorphism over an algebraically closed field has an eigenbasis.** -/
theorem exists_eigenbasis [IsAlgClosed K] [FiniteDimensional K V] (s : Module.End K V)
    (hs : s.IsSemisimple) : ∃ (n : ℕ) (b : Basis (Fin n) K V) (μ : Fin n → K), IsDiag b s μ := by
  set S : Set V := {v | ∃ c : K, s v = c • v}
  have hspan : Submodule.span K S = ⊤ := by
    refine eq_top_iff.mpr ?_
    rw [← Module.End.iSup_maxGenEigenspace_eq_top s]
    refine iSup_le fun c => ?_
    rw [hs.isFinitelySemisimple.maxGenEigenspace_eq_eigenspace]
    intro v hv
    exact Submodule.subset_span ⟨c, Module.End.mem_eigenspace_iff.mp hv⟩
  obtain ⟨t, hts, hspan', hli⟩ := exists_linearIndependent K S
  have htop : ⊤ ≤ Submodule.span K (Set.range ((↑) : t → V)) := by
    rw [Subtype.range_coe, hspan', hspan]
  set b0 := Basis.mk hli htop
  haveI : Finite t := Module.Finite.finite_basis b0
  set b := b0.reindex (Finite.equivFin t)
  refine ⟨_, b, fun i => b.coord i (s (b i)), fun i => ?_⟩
  have hbi : b i ∈ S := by
    rw [Basis.reindex_apply, Basis.coe_mk]
    exact hts ((Finite.equivFin t).symm i).2
  obtain ⟨c, hc⟩ := hbi
  show s (b i) = b.coord i (s (b i)) • b i
  rw [hc, map_smul, Basis.coord_apply, Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul,
    mul_one]

end Diag

section Key

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- Endomorphisms of `End(V)` preserving a subspace `L`. -/
def preserving (L : Submodule K (Module.End K V)) :
    Subalgebra K (Module.End K (Module.End K V)) where
  carrier := {T | ∀ a ∈ L, T a ∈ L}
  mul_mem' hT hU a ha := hT _ (hU a ha)
  add_mem' hT hU a ha := L.add_mem (hT a ha) (hU a ha)
  algebraMap_mem' c a ha := by
    rw [Module.algebraMap_end_apply]
    exact L.smul_mem c ha

variable [IsAlgClosed K] [CharZero K]

/-- **The key lemma of Cartan's criterion.** Over an algebraically closed field of
characteristic zero, let `L ⊆ End(V)` have `tr(a c) = 0` for all `a, c ∈ L`. If `x` is a sum of
brackets of elements of `L` and `ad x` preserves `L`, then `x` is nilpotent. -/
theorem isNilpotent_of_trace_eq_zero (L : Submodule K (Module.End K V))
    (hL : ∀ a ∈ L, ∀ c ∈ L, LinearMap.trace K V (a * c) = 0) {x : Module.End K V}
    (hx : x ∈ Submodule.span K {z | ∃ a ∈ L, ∃ c ∈ L, z = ⁅a, c⁆})
    (hxL : ∀ a ∈ L, ⁅x, a⁆ ∈ L) : IsNilpotent x := by
  -- `tr(x y) = 0` whenever `ad y` preserves `L`
  have htr : ∀ y : Module.End K V, (∀ a ∈ L, ⁅y, a⁆ ∈ L) → LinearMap.trace K V (x * y) = 0 := by
    intro y hy
    clear hxL
    induction hx using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, ha, c, hc, rfl⟩ := hz
      have h1 : LinearMap.trace K V (⁅a, c⁆ * y) = LinearMap.trace K V (a * ⁅c, y⁆) := by
        rw [Ring.lie_def, Ring.lie_def, sub_mul, mul_sub, map_sub, map_sub, mul_assoc, mul_assoc,
          LinearMap.trace_mul_comm K c (a * y), mul_assoc]
      rw [h1, ← lie_skew, mul_neg, map_neg, hL a ha _ (hy c hc), neg_zero]
    | zero => rw [zero_mul, map_zero]
    | add z w _ _ hz hw => rw [add_mul, map_add, hz, hw, add_zero]
    | smul c z _ hz => rw [smul_mul_assoc, map_smul, hz, smul_zero]
  obtain ⟨nn, hn, ss, hs, hnil, hss, hxe⟩ := Module.End.exists_isNilpotent_isSemisimple (f := x)
  obtain ⟨m, b, μ, hdiag⟩ := exists_eigenbasis ss hss
  suffices hμ : ∀ i, μ i = 0 by
    have : ss = 0 := b.ext fun i => by rw [hdiag i, hμ i, zero_smul, LinearMap.zero_apply]
    rw [hxe, this, add_zero]
    exact hnil
  -- commuting relations
  have hxn : Commute x nn := Algebra.commute_of_mem_adjoin_singleton_of_commute hn (Commute.refl x)
  have hns : Commute nn ss := Algebra.commute_of_mem_adjoin_singleton_of_commute hs hxn.symm
  have hxs : Commute x ss := Algebra.commute_of_mem_adjoin_singleton_of_commute hs (Commute.refl x)
  -- `ad ss` lies in the algebra generated by `ad x`
  set E := b.linearMap b
  have hE : ∀ ij k, E ij (b k) = if ij.2 = k then b ij.1 else 0 := fun ij k =>
    Basis.linearMap_apply_apply b b ij k
  have hadDiag : ∀ (T : Module.End K V) (g : Fin m → K), IsDiag b T g →
      IsDiag E (LieAlgebra.ad K (Module.End K V) T) fun ij => g ij.1 - g ij.2 := by
    intro T g hT ij
    refine b.ext fun k => ?_
    rw [LieAlgebra.ad_apply, Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, hE, hT k, map_smul, hE, LinearMap.smul_apply, hE]
    split_ifs with h
    · rw [hT, ← h, sub_smul]
    · simp
  have hadx : ∀ z : Module.End K V, Commute z x →
      Commute (LieAlgebra.ad K (Module.End K V) z) (LieAlgebra.ad K (Module.End K V) x) := by
    intro z hz
    rw [commute_iff_lie_eq, ← LieHom.map_lie, commute_iff_lie_eq.mp hz, map_zero]
  obtain ⟨n', hn', s', hs', hnil', hss', hxe'⟩ :=
    Module.End.exists_isNilpotent_isSemisimple (f := LieAlgebra.ad K (Module.End K V) x)
  have hsad : LieAlgebra.ad K (Module.End K V) ss = s' := by
    have hcs : Commute (LieAlgebra.ad K (Module.End K V) ss) s' :=
      Algebra.commute_of_mem_adjoin_singleton_of_commute hs' (hadx ss hxs.symm)
    have hcn : Commute n' (LieAlgebra.ad K (Module.End K V) nn) :=
      (Algebra.commute_of_mem_adjoin_singleton_of_commute hn' (hadx nn hxn.symm)).symm
    have hdiff : LieAlgebra.ad K (Module.End K V) ss - s' = n' - LieAlgebra.ad K (Module.End K V) nn := by
      have : LieAlgebra.ad K (Module.End K V) x =
          LieAlgebra.ad K (Module.End K V) nn + LieAlgebra.ad K (Module.End K V) ss := by
        rw [hxe, map_add]
      rw [hxe'] at this
      rw [sub_eq_sub_iff_add_eq_add, this, add_comm]
    have hnil'' : IsNilpotent (LieAlgebra.ad K (Module.End K V) ss - s') := by
      rw [hdiff]
      exact hcn.isNilpotent_sub hnil' (LieAlgebra.ad_nilpotent_of_nilpotent hnil)
    refine E.ext fun ij => ?_
    have hm := hadDiag ss μ hdiag ij
    exact hm.trans (Module.End.apply_eq_of_mem_of_comm_of_isFinitelySemisimple_of_isNil
      (k := 1) (Module.End.mem_eigenspace_iff.mpr hm) hcs hss'.isFinitelySemisimple hnil'').symm
  have hadxL : Algebra.adjoin K {LieAlgebra.ad K (Module.End K V) x} ≤ preserving L :=
    Algebra.adjoin_le (Set.singleton_subset_iff.mpr fun a ha => by
      rw [LieAlgebra.ad_apply]
      exact hxL a ha)
  -- the functional argument
  intro i0
  by_contra hne
  obtain ⟨f, hf⟩ : ∃ f : Module.Dual ℚ K, f (μ i0) ≠ 0 := by
    by_contra h
    push_neg at h
    exact hne ((Module.forall_dual_apply_eq_zero_iff ℚ (μ i0)).mp h)
  set g : Fin m → K := fun i => (f (μ i) : K)
  have hg : ∀ i j, μ i = μ j → g i = g j := fun i j h => by simp only [g, h]
  set y : Module.End K V := b.constr K fun i => g i • b i
  have hy : IsDiag b y g := fun i => by simp [y]
  have hyL : ∀ a ∈ L, ⁅y, a⁆ ∈ L := by
    have hgd : ∀ ij kl : Fin m × Fin m, μ ij.1 - μ ij.2 = μ kl.1 - μ kl.2 →
        g ij.1 - g ij.2 = g kl.1 - g kl.2 := fun ij kl h => by
      simp only [g, ← Rat.cast_sub, ← map_sub, h]
    obtain ⟨R, hR⟩ := mem_adjoin_of_isDiag E (hadDiag ss μ hdiag) (hadDiag y g hy) hgd
    have hmem : LieAlgebra.ad K (Module.End K V) y ∈ preserving L := by
      refine hadxL ?_
      rw [hR, hsad]
      exact Algebra.adjoin_le (Set.singleton_subset_iff.mpr hs') (aeval_mem_adjoin_singleton K s')
    intro a ha
    have := hmem a ha
    rwa [LieAlgebra.ad_apply] at this
  have h0 := htr y hyL
  have hny : Commute nn y := by
    refine b.ext fun i => ?_
    rw [Module.End.mul_apply, Module.End.mul_apply, hy i, map_smul]
    refine (apply_of_isDiag b hdiag hy hg i ?_).symm
    rw [← Module.End.mul_apply, ← hns.eq, Module.End.mul_apply, hdiag i, map_smul]
  have htn : LinearMap.trace K V (nn * y) = 0 :=
    (LinearMap.isNilpotent_trace_of_isNilpotent (hny.isNilpotent_mul_right hnil)).eq_zero
  rw [hxe, add_mul, map_add, htn, zero_add, trace_eq_sum_coord b] at h0
  have hsum : ∑ i, μ i * g i = 0 := by
    rw [← h0]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Module.End.mul_apply, hy i, map_smul, hdiag i, smul_smul, map_smul, Basis.coord_apply,
      Basis.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one, mul_comm]
  have hsq : ∑ i, f (μ i) * f (μ i) = 0 := by
    have := congrArg f hsum
    rw [map_sum, map_zero] at this
    rw [← this]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [mul_comm (μ i), ← Rat.smul_def, map_smul, smul_eq_mul]
  have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg (f (μ i))).mp hsq i0
    (Finset.mem_univ _)
  exact hf (mul_self_eq_zero.mp this)

end Key

section Descent

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- Base change of endomorphisms along a field extension is injective. -/
theorem baseChange_eq_zero (A : Type*) [Field A] [Algebra K A] {f : Module.End K V}
    (hf : f.baseChange A = 0) : f = 0 := by
  obtain ⟨π, hπ⟩ := (Algebra.linearMap K A).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr (algebraMap K A).injective)
  have hπ1 : π 1 = 1 := by
    have := LinearMap.congr_fun hπ 1
    rwa [LinearMap.comp_apply, Algebra.linearMap_apply, map_one] at this
  ext v
  have h := congrArg (fun F => TensorProduct.lid K V (π.rTensor V (F ((1 : A) ⊗ₜ[K] v)))) hf
  simp only [LinearMap.baseChange_tmul, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, hπ1,
    one_smul, LinearMap.zero_apply, map_zero] at h
  rw [h, LinearMap.zero_apply]

variable [CharZero K] [FiniteDimensional K V]

/-- **The key lemma of Cartan's criterion in characteristic zero**, by base change to the
algebraic closure. -/
theorem isNilpotent_of_trace_eq_zero' (L : Submodule K (Module.End K V))
    (hL : ∀ a ∈ L, ∀ c ∈ L, LinearMap.trace K V (a * c) = 0) {x : Module.End K V}
    (hx : x ∈ Submodule.span K {z | ∃ a ∈ L, ∃ c ∈ L, z = ⁅a, c⁆})
    (hxL : ∀ a ∈ L, ⁅x, a⁆ ∈ L) : IsNilpotent x := by
  set A := AlgebraicClosure K
  set φ : Module.End K V →ₗ[K] Module.End A (TensorProduct K A V) :=
    LinearMap.baseChangeHom K A V V
  have hφ : ∀ f, φ f = f.baseChange A := fun _ => rfl
  have hmul : ∀ f g, φ (f * g) = φ f * φ g := fun f g => by
    rw [hφ, hφ, hφ, LinearMap.baseChange_mul]
  have hlie : ∀ f g, φ ⁅f, g⁆ = ⁅φ f, φ g⁆ := fun f g => by
    rw [Ring.lie_def, Ring.lie_def, map_sub, hmul, hmul]
  have htr : ∀ f, LinearMap.trace A _ (φ f) = algebraMap K A (LinearMap.trace K V f) :=
    fun f => LinearMap.trace_baseChange f A
  set L' : Submodule A (Module.End A (TensorProduct K A V)) := Submodule.span A (φ '' L)
  have hL' : ∀ a ∈ L', ∀ c ∈ L', LinearMap.trace A _ (a * c) = 0 := by
    intro a ha c hc
    induction ha using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨a0, ha0, rfl⟩ := ha
      induction hc using Submodule.span_induction with
      | mem c hc =>
        obtain ⟨c0, hc0, rfl⟩ := hc
        rw [← hmul, htr, hL a0 ha0 c0 hc0, map_zero]
      | zero => rw [mul_zero, map_zero]
      | add c d _ _ hc hd => rw [mul_add, map_add, hc, hd, add_zero]
      | smul r c _ hc => rw [mul_smul_comm, map_smul, hc, smul_zero]
    | zero => rw [zero_mul, map_zero]
    | add a b _ _ ha hb => rw [add_mul, map_add, ha, hb, add_zero]
    | smul r a _ ha => rw [smul_mul_assoc, map_smul, ha, smul_zero]
  have hx' : φ x ∈ Submodule.span A {z | ∃ a ∈ L', ∃ c ∈ L', z = ⁅a, c⁆} := by
    clear hxL
    induction hx using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, ha, c, hc, rfl⟩ := hz
      exact Submodule.subset_span ⟨φ a, Submodule.subset_span ⟨a, ha, rfl⟩, φ c,
        Submodule.subset_span ⟨c, hc, rfl⟩, hlie a c⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add z w _ _ hz hw => rw [map_add]; exact Submodule.add_mem _ hz hw
    | smul r z _ hz =>
      rw [map_smul, ← algebraMap_smul A r]
      exact Submodule.smul_mem _ _ hz
  have hxL' : ∀ a ∈ L', ⁅φ x, a⁆ ∈ L' := by
    intro a ha
    induction ha using Submodule.span_induction with
    | mem a ha =>
      obtain ⟨a0, ha0, rfl⟩ := ha
      rw [← hlie]
      exact Submodule.subset_span ⟨_, hxL a0 ha0, rfl⟩
    | zero => rw [lie_zero]; exact Submodule.zero_mem _
    | add a b _ _ ha hb => rw [lie_add]; exact Submodule.add_mem _ ha hb
    | smul r a _ ha => rw [lie_smul]; exact Submodule.smul_mem _ _ ha
  obtain ⟨k, hk⟩ := isNilpotent_of_trace_eq_zero L' hL' hx' hxL'
  refine ⟨k, baseChange_eq_zero A ?_⟩
  rw [LinearMap.baseChange_pow, ← hφ, hk]

end Descent

section Solvable

variable {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

open LieAlgebra

/-- **Cartan's solvability criterion**: in characteristic zero, a Lie algebra of endomorphisms
with `tr(a c) = 0` for all `a, c ∈ L` is solvable. -/
theorem isSolvable_of_trace_eq_zero (L : LieSubalgebra K (Module.End K V))
    (hL : ∀ a ∈ L, ∀ c ∈ L, LinearMap.trace K V (a * c) = 0) : IsSolvable L := by
  set D := derivedSeries K L 1
  have hnil : ∀ z ∈ D, IsNilpotent ((z : L) : Module.End K V) := by
    intro z hz
    refine isNilpotent_of_trace_eq_zero' L.toSubmodule hL ?_ fun a ha => L.lie_mem z.2 ha
    replace hz : z ∈ derivedSeries K L 1 := hz
    rw [derivedSeries_def, derivedSeriesOfIdeal_succ, derivedSeriesOfIdeal_zero] at hz
    have hz' : z ∈ LieSubmodule.toSubmodule ⁅(⊤ : LieIdeal K L), (⊤ : LieIdeal K L)⁆ := hz
    rw [LieSubmodule.lieIdeal_oper_eq_linear_span'] at hz'
    clear hz
    induction hz' using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨a, -, c, -, rfl⟩ := hw
      exact Submodule.subset_span ⟨a, a.2, c, c.2, rfl⟩
    | zero => exact Submodule.zero_mem _
    | add a b _ _ ha hb => exact Submodule.add_mem _ ha hb
    | smul r a _ ha => exact Submodule.smul_mem _ r ha
  haveI : LieRing.IsNilpotent D := by
    rw [LieAlgebra.isNilpotent_iff_forall (R := K)]
    intro z
    exact (D.toLieSubalgebra).isNilpotent_ad_of_isNilpotent_ad
      (LieAlgebra.isNilpotent_ad_of_isNilpotent (L := L) (x := (z : L)) (hnil z z.2))
  haveI : IsSolvable D := isSolvable_of_isNilpotent D
  obtain ⟨k, hk⟩ := IsSolvable.solvable (R := K) (L := D)
  refine IsSolvable.mk (R := K) (k := k + 1) ?_
  rw [LieIdeal.derivedSeries_eq_bot_iff] at hk
  rw [derivedSeries_def, derivedSeriesOfIdeal_add, ← derivedSeries_def]
  exact hk

/-- **Cartan's criterion**: in characteristic zero, a finite-dimensional Lie algebra with trivial
radical (in particular a semisimple one) has non-degenerate Killing form. -/
theorem isKilling_of_hasTrivialRadical (L : Type*) [LieRing L] [LieAlgebra K L]
    [FiniteDimensional K L] [HasTrivialRadical K L] : IsKilling K L := by
  set I := LieIdeal.killingCompl K L ⊤
  set φ : I →ₗ⁅K⁆ Module.End K L := (ad K L).comp I.incl
  have hH : IsSolvable φ.range := by
    refine isSolvable_of_trace_eq_zero φ.range ?_
    rintro a ⟨u, rfl⟩ c ⟨v, rfl⟩
    have hu := (LieIdeal.mem_killingCompl K L ⊤).mp u.2 v trivial
    rw [killingForm_apply_apply] at hu
    show LinearMap.trace K L (ad K L (u : L) * ad K L (v : L)) = 0
    rw [LinearMap.trace_mul_comm]
    exact hu
  haveI : IsSolvable I := by
    obtain ⟨k, hk⟩ := IsSolvable.solvable (R := K) (L := φ.range)
    refine IsSolvable.mk (R := K) (k := k + 1) ?_
    have h1 : derivedSeries K I k ≤ φ.rangeRestrict.ker := by
      rw [← LieIdeal.map_eq_bot_iff, eq_bot_iff, ← hk]
      exact LieIdeal.derivedSeries_map_le (f := φ.rangeRestrict) k
    rw [derivedSeries_def, derivedSeriesOfIdeal_succ, ← derivedSeries_def, eq_bot_iff]
    refine (LieSubmodule.mono_lie h1 h1).trans (le_of_eq ?_)
    refine (LieSubmodule.lie_eq_bot_iff _ _).mpr fun u hu w _ => ?_
    have hu' : ad K L (u : L) = 0 := by
      have := congrArg Subtype.val (LieHom.mem_ker.mp hu)
      exact this
    ext
    exact LinearMap.congr_fun hu' (w : L)
  exact ⟨HasTrivialRadical.eq_bot_of_isSolvable I⟩

end Solvable

section Consequences

open LieAlgebra

variable (K : Type*) [Field K] [CharZero K] (L : Type*) [LieRing L] [LieAlgebra K L]
  [FiniteDimensional K L]

/-- **Semisimple implies Killing** in characteristic zero. -/
theorem isKilling_of_isSemisimple [IsSemisimple K L] : IsKilling K L :=
  isKilling_of_hasTrivialRadical L

/-- **A semisimple Lie algebra in characteristic zero has an abelian Cartan subalgebra of
dimension `rank L`** (`LieAlgebra.exists_abelian_cartan` without the `IsKilling` hypothesis). -/
theorem exists_abelian_cartan_of_isSemisimple [IsSemisimple K L] :
    ∃ H : LieSubalgebra K L, H.IsCartanSubalgebra ∧ IsLieAbelian H ∧
      Module.finrank K H = rank K L := by
  haveI := isKilling_of_isSemisimple K L
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  exact exists_abelian_cartan K

end Consequences

end LieAlgebra.CartanCriterion
