import Mathlib.LinearAlgebra.Projection
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Pi
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.LinearAlgebra.Trace
import BraidKnotOctonion.HeckeSemisimpleCriterion
import BraidKnotOctonion.HeckeSplitQuantumIntegers
import HeckeTemperleyLieb.HeckeInclusion

set_option autoImplicit false

/-!
# QOU.MassCore.CentreCocentre — the provable core of `conj:mass-categorical-descent`

Not wired into the QOU library.  Everything is over a
generic commutative ring `K` and a `K`-algebra `A`; no `ℝ`, no analysis,
no physical constants.

## Part I — centre / commutator splitting (positive core)

Hypothesis: the centre `Z(A)` and the `K`-span `[A,A]` of commutators are
complementary submodules, `A = Z(A) ⊕ [A,A]`.

Under it, with `desc x := π_Z x` (projection along `[A,A]`) and
`trans x := x - desc x`:

* `decomp`        : `x = desc x + trans x`;
* `desc_mem_center`, `trans_mem_commSpan`, `decomp_unique`;
* `desc_idem`, `desc_mul_central` (`Z(A)`-linearity);
* `trace_eq_trace_desc` : every trace `τ` (`τ(ab) = τ(ba)`) satisfies
  `τ x = τ (desc x)`, i.e. `τ (trans x) = 0`;
* `desc_map_auto`, `desc_map_anti` : `desc` commutes with every algebra
  automorphism and every algebra anti-automorphism;
* `refl_involutive` : `θ_Z := 2·desc − id` is an involution.

## Part IA — matrix-algebra and Wedderburn-product splitting (item 6)

Over any commutative ring `K`:

* `centreSub_matrix_eq_span_one` : `Z(M_n(K)) = K · 1`;
* `commSpan_matrix_eq_ker_trace` : `[M_n(K), M_n(K)] = ker tr = sl_n(K)`;
* `isCompl_matrix`, `isCompl_matrix_fin` : when `|n|` (resp. `d`) is invertible in `K`,
  `M_d(K) = K · 1 ⊕ [M_d(K), M_d(K)]`;
* `desc_matrix_eq`, `desc_matrix_fin_eq` : `π_Z(M) = (d⁻¹ · tr M) • 1`;
* `isCompl_pi_matrix`, `desc_pi_matrix_eq` : for any finite product `∏_λ M_{d_λ}(K)` with
  every `d_λ` invertible in `K`, `π_Z(x) = ∑_λ (d_λ⁻¹ · tr(x_λ)) • e_λ`.

## Part II — the corpus descent idempotent is not central (negative)

`def:descent-involution` is `τ̂ = ℓ ∘ 𝔡` with `𝔡 ∘ ℓ = id`.  If `ℓ(b)` is
non-central for some `b` then `range τ̂ ⊄ Z(A)` (`descent_range_not_central`).
For the Hecke tower, `ℓ : H_2 ↪ H_3` sends `g_1 ↦ g_1`, and `g_1` is not
central in `H_3(q)` over any nontrivial commutative ring: an explicit
2-dimensional representation (`G1`, `G2`) satisfies the Hecke quadratic and
braid relations but `G1 * G2 ≠ G2 * G1` (`hecke_g1_not_central`).

## Part III — endomorphism algebras, `H_n(q)`, and the whole statement

* `split_desc` : item 6 for every algebra isomorphic to `∏_λ End(M_λ)`, `M_λ` free of rank `d_λ`;
* `hecke_desc_quantum_integers` : item 6 for `H_n(q)` when `[1]_q, …, [n]_q` and the block ranks are
  units (`hecke_desc` is the same for the seminormal splitting);
* `descent_image_not_central` : item 7 for every `n ≥ 2`, by the standard basis `T_w`;
* `centre_cocentre_descent` : the seven items together.
-/

namespace QOU.MassCore.CentreCocentre

section Split

variable (K A : Type*) [CommRing K] [Ring A] [Algebra K A]

/-- The `K`-span of all additive commutators `ab − ba`. -/
def commSpan : Submodule K A :=
  Submodule.span K {x : A | ∃ a b : A, x = a * b - b * a}

/-- The centre of `A`, as a `K`-submodule. -/
def centreSub : Submodule K A :=
  Subalgebra.toSubmodule (Subalgebra.center K A)

variable {K A}

lemma mem_centreSub_iff {z : A} : z ∈ centreSub K A ↔ ∀ b : A, b * z = z * b := by
  unfold centreSub
  rw [Subalgebra.mem_toSubmodule, Subalgebra.mem_center_iff]

/-- Every trace kills `[A,A]`. -/
lemma trace_vanish_commSpan {M : Type*} [AddCommGroup M] [Module K M]
    (τ : A →ₗ[K] M) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    {c : A} (hc : c ∈ commSpan K A) : τ c = 0 := by
  have hle : commSpan K A ≤ LinearMap.ker τ := by
    unfold commSpan
    rw [Submodule.span_le]
    rintro x ⟨a, b, rfl⟩
    simp [LinearMap.mem_ker, map_sub, hτ a b]
  exact hle hc

/-- Non-vacuity of the hypothesis: every commutative algebra satisfies it
    (`Z(A) = A`, `[A,A] = 0`).  The split-semisimple instance
    (`⊕_λ M_{d_λ}(K)`, `d_λ` invertible) is `isCompl_pi_matrix`. -/
theorem isCompl_of_comm {C : Type*} [CommRing C] [Algebra K C] :
    IsCompl (centreSub K C) (commSpan K C) := by
  have h1 : centreSub K C = ⊤ := by
    rw [eq_top_iff]; intro x _
    rw [mem_centreSub_iff]; intro b; exact mul_comm b x
  have h2 : commSpan K C = ⊥ := by
    unfold commSpan
    rw [Submodule.span_eq_bot]
    rintro _ ⟨a, b, rfl⟩
    rw [mul_comm, sub_self]
  rw [h1, h2]; exact isCompl_top_bot

variable (h : IsCompl (centreSub K A) (commSpan K A))
include h

/-- The descended (central) part: projection onto `Z(A)` along `[A,A]`. -/
noncomputable def desc : A →ₗ[K] A :=
  (centreSub K A).subtype ∘ₗ Submodule.linearProjOfIsCompl _ _ h

/-- The transient part `x − desc x`. -/
noncomputable def trans : A →ₗ[K] A := LinearMap.id - desc h

theorem decomp (x : A) : x = desc h x + trans h x := by
  simp [trans]

lemma desc_mem_centreSub (x : A) : desc h x ∈ centreSub K A :=
  (Submodule.linearProjOfIsCompl _ _ h x).2

theorem desc_mem_center (x : A) : desc h x ∈ Subalgebra.center K A :=
  (Subalgebra.mem_toSubmodule _).1 (desc_mem_centreSub h x)

theorem trans_mem_commSpan (x : A) : trans h x ∈ commSpan K A := by
  have hsum := Submodule.IsCompl.projection_add_projection_eq_self h x
  have e : desc h x = Submodule.IsCompl.projection h x := rfl
  have ht : trans h x = Submodule.IsCompl.projection h.symm x := by
    simp only [trans, LinearMap.sub_apply, LinearMap.id_apply]
    rw [e]; exact (eq_sub_of_add_eq' hsum).symm
  rw [ht]; exact (Submodule.linearProjOfIsCompl _ _ h.symm x).2

lemma desc_of_centre {z : A} (hz : z ∈ centreSub K A) : desc h z = z := by
  simp [desc, Submodule.linearProjOfIsCompl_apply_left h ⟨z, hz⟩]

lemma desc_of_comm {c : A} (hc : c ∈ commSpan K A) : desc h c = 0 := by
  simp [desc, Submodule.linearProjOfIsCompl_apply_right' h c hc]

/-- Uniqueness of the splitting. -/
theorem decomp_unique {x z c : A} (hz : z ∈ centreSub K A) (hc : c ∈ commSpan K A)
    (hx : x = z + c) : desc h x = z ∧ trans h x = c := by
  have hd : desc h x = z := by
    rw [hx, map_add, desc_of_centre h hz, desc_of_comm h hc, add_zero]
  refine ⟨hd, ?_⟩
  show x - desc h x = c
  rw [hd, hx]; abel

theorem desc_idem (x : A) : desc h (desc h x) = desc h x :=
  desc_of_centre h (desc_mem_centreSub h x)

/-- `desc` is `Z(A)`-linear. -/
theorem desc_mul_central {z : A} (hz : z ∈ centreSub K A) (x : A) :
    desc h (z * x) = z * desc h x := by
  have hzc := (mem_centreSub_iff).1 hz
  -- z * x = z * desc x + z * trans x, first central, second in [A,A]
  have h1 : z * desc h x ∈ centreSub K A := by
    rw [mem_centreSub_iff]
    intro b
    have hd := (mem_centreSub_iff).1 (desc_mem_centreSub h x)
    rw [← mul_assoc, hzc b, mul_assoc, hd b, ← mul_assoc]
  have h2 : z * trans h x ∈ commSpan K A := by
    have hmem := trans_mem_commSpan h x
    have hle : commSpan K A ≤ (commSpan K A).comap (LinearMap.mulLeft K z) := by
      unfold commSpan
      rw [Submodule.span_le]
      rintro y ⟨a, b, rfl⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, LinearMap.mulLeft_apply]
      apply Submodule.subset_span
      refine ⟨z * a, b, ?_⟩
      have hb : b * (z * a) = z * (b * a) := by rw [← mul_assoc, hzc b, mul_assoc]
      rw [hb, mul_sub, mul_assoc]
    exact hle hmem
  have hx : z * x = z * desc h x + z * trans h x := by
    rw [← mul_add, ← decomp h x]
  exact (decomp_unique h h1 h2 hx).1

/-- Every trace factors through the descended part: the transient part is
    trace-invisible. -/
theorem trace_eq_trace_desc {M : Type*} [AddCommGroup M] [Module K M]
    (τ : A →ₗ[K] M) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (x : A) :
    τ x = τ (desc h x) := by
  have h0 : τ (trans h x) = 0 := trace_vanish_commSpan τ hτ (trans_mem_commSpan h x)
  conv_lhs => rw [decomp h x]
  rw [map_add, h0, add_zero]

/-- `desc` commutes with every `K`-algebra automorphism. -/
theorem desc_map_auto (θ : A ≃ₐ[K] A) (x : A) : desc h (θ x) = θ (desc h x) := by
  have hz : θ (desc h x) ∈ centreSub K A := by
    rw [mem_centreSub_iff]
    intro b
    have hd := (mem_centreSub_iff).1 (desc_mem_centreSub h x)
    have : b = θ (θ.symm b) := (θ.apply_symm_apply b).symm
    rw [this, ← map_mul, ← map_mul, hd]
  have hc : θ (trans h x) ∈ commSpan K A := by
    have hle : commSpan K A ≤ (commSpan K A).comap θ.toLinearMap := by
      unfold commSpan
      rw [Submodule.span_le]
      rintro y ⟨a, b, rfl⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, AlgEquiv.toLinearMap_apply,
        map_sub, map_mul]
      exact Submodule.subset_span ⟨θ a, θ b, rfl⟩
    exact hle (trans_mem_commSpan h x)
  have hx : θ x = θ (desc h x) + θ (trans h x) := by
    rw [← map_add, ← decomp h x]
  exact (decomp_unique h hz hc hx).1

/-- `desc` commutes with every `K`-linear anti-automorphism
    (`θ(ab) = θ(b) θ(a)`), e.g. the Hecke anti-involution `T_w ↦ T_{w⁻¹}`. -/
theorem desc_map_anti (θ : A ≃ₗ[K] A) (hθ : ∀ a b : A, θ (a * b) = θ b * θ a)
    (x : A) : desc h (θ x) = θ (desc h x) := by
  have hz : θ (desc h x) ∈ centreSub K A := by
    rw [mem_centreSub_iff]
    intro b
    have hd := (mem_centreSub_iff).1 (desc_mem_centreSub h x)
    have : b = θ (θ.symm b) := (θ.apply_symm_apply b).symm
    rw [this, ← hθ, ← hθ, hd]
  have hc : θ (trans h x) ∈ commSpan K A := by
    have hle : commSpan K A ≤ (commSpan K A).comap θ.toLinearMap := by
      unfold commSpan
      rw [Submodule.span_le]
      rintro y ⟨a, b, rfl⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, LinearEquiv.coe_coe,
        map_sub, hθ]
      exact Submodule.subset_span ⟨θ b, θ a, rfl⟩
    exact hle (trans_mem_commSpan h x)
  have hx : θ x = θ (desc h x) + θ (trans h x) := by
    rw [← map_add, ← decomp h x]
  exact (decomp_unique h hz hc hx).1

/-- The centre reflection `θ_Z = 2·desc − id` is an involution
    (+1-eigenspace `Z(A)`, −1-eigenspace `[A,A]`). -/
noncomputable def refl : A →ₗ[K] A := desc h + desc h - LinearMap.id

theorem refl_involutive (x : A) : refl h (refl h x) = x := by
  simp only [refl, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.id_apply,
    map_sub, map_add, desc_idem]
  abel

end Split

section MatrixSplit

/-- Elementary matrix unit `v · E_{i,j}` over `K`. -/
def eMat {K n : Type*} [Zero K] [DecidableEq n] (i j : n) (v : K) : Matrix n n K :=
  fun r c => if r = i ∧ c = j then v else 0

lemma matrix_eq_sum_eMat {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (M : Matrix n n K) : M = ∑ i : n, ∑ j : n, eMat i j (M i j) := by
  ext r c
  simp only [Matrix.sum_apply, eMat]
  rw [Finset.sum_eq_single r]
  · rw [Finset.sum_eq_single c]
    · simp
    · intro j _ hj; simp [Ne.symm hj]
    · intro hc; exact absurd (Finset.mem_univ c) hc
  · intro i _ hi
    apply Finset.sum_eq_zero
    intro j _; simp [Ne.symm hi]
  · intro hr; exact absurd (Finset.mem_univ r) hr

lemma mul_eMat_one {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (M : Matrix n n K) (i j r c : n) :
    (M * eMat i j (1 : K)) r c = if c = j then M r i else 0 := by
  simp only [Matrix.mul_apply, eMat]
  rw [Finset.sum_eq_single i]
  · by_cases hcj : c = j <;> simp [hcj]
  · intro k _ hk; simp [hk]
  · intro hi; exact absurd (Finset.mem_univ i) hi

lemma eMat_one_mul {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (M : Matrix n n K) (i j r c : n) :
    (eMat i j (1 : K) * M) r c = if r = i then M j c else 0 := by
  simp only [Matrix.mul_apply, eMat]
  rw [Finset.sum_eq_single j]
  · by_cases hri : r = i <;> simp [hri]
  · intro k _ hk; simp [hk]
  · intro hj; exact absurd (Finset.mem_univ j) hj

lemma eMat_mul_eMat {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (a b c d : n) (u v : K) :
    eMat a b u * eMat c d v = if b = c then eMat a d (u * v) else 0 := by
  ext r s
  simp only [Matrix.mul_apply]
  rw [Finset.sum_eq_single b]
  · by_cases hbc : b = c
    · subst hbc
      simp only [↓reduceIte, eMat]
      by_cases hra : r = a <;> by_cases hsd : s = d <;> simp [hra, hsd]
    · simp only [hbc, ↓reduceIte, Matrix.zero_apply, eMat]
      by_cases hra : r = a <;> simp [hra]
  · intro k _ hk
    simp only [eMat]
    by_cases hra : r = a <;> simp [hk, hra]
  · intro hb; exact absurd (Finset.mem_univ b) hb

/-- The centre of `M_n(K)` over any commutative ring `K` is `K · 1`. -/
theorem centreSub_matrix_eq_span_one (K n : Type*) [CommRing K] [Fintype n] [DecidableEq n] :
    centreSub K (Matrix n n K) = Submodule.span K {(1 : Matrix n n K)} := by
  apply le_antisymm
  · intro Z hZ
    by_cases hne : Nonempty n
    · obtain ⟨i₀⟩ := hne
      rw [Submodule.mem_span_singleton]
      refine ⟨Z i₀ i₀, ?_⟩
      have hcomm := (mem_centreSub_iff).1 hZ
      ext r c
      by_cases hrc : r = c
      · subst hrc
        have h1 := congrFun (congrFun (hcomm (eMat r i₀ (1 : K))) r) i₀
        rw [eMat_one_mul, mul_eMat_one] at h1
        simpa [Matrix.one_apply] using h1
      · have h2 := congrFun (congrFun (hcomm (eMat c c (1 : K))) r) c
        rw [eMat_one_mul, mul_eMat_one] at h2
        simp only [hrc, ↓reduceIte] at h2
        simpa [Matrix.one_apply, hrc] using h2
    · haveI : IsEmpty n := not_nonempty_iff.mp hne
      have hZ0 : Z = 0 := by ext r; exact isEmptyElim r
      rw [hZ0]; exact Submodule.zero_mem _
  · rw [Submodule.span_singleton_le_iff_mem, mem_centreSub_iff]
    intro B; simp

/-- `K`-linear matrix trace `M ↦ tr(M)`. -/
def matrixTraceLinear (K n : Type*) [CommRing K] [Fintype n] : Matrix n n K →ₗ[K] K where
  toFun M := M.trace
  map_add' A B := by simp [Matrix.trace, Matrix.diag, Finset.sum_add_distrib]
  map_smul' c A := by simp [Matrix.trace, Matrix.diag, Finset.mul_sum]

lemma matrixTraceLinear_comm {K n : Type*} [CommRing K] [Fintype n] (A B : Matrix n n K) :
    matrixTraceLinear K n (A * B) = matrixTraceLinear K n (B * A) := by
  simp only [matrixTraceLinear, LinearMap.coe_mk, AddHom.coe_mk, Matrix.trace, Matrix.diag,
    Matrix.mul_apply]
  rw [Finset.sum_comm]
  congr 1; ext i; congr 1; ext j; ring

lemma eMat_offdiag_mem_commSpan {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    {i j : n} (hij : i ≠ j) (v : K) :
    eMat i j v ∈ commSpan K (Matrix n n K) := by
  apply Submodule.subset_span
  refine ⟨eMat i i 1, eMat i j v, ?_⟩
  rw [eMat_mul_eMat, eMat_mul_eMat]
  simp [hij.symm]

lemma eMat_diag_sub_mem_commSpan {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (i i₀ : n) (v : K) :
    eMat i i v - eMat i₀ i₀ v ∈ commSpan K (Matrix n n K) := by
  by_cases hi : i = i₀
  · subst hi; rw [sub_self]; exact Submodule.zero_mem _
  · apply Submodule.subset_span
    refine ⟨eMat i i₀ v, eMat i₀ i 1, ?_⟩
    rw [eMat_mul_eMat, eMat_mul_eMat]
    simp

/-- Over any commutative ring `K`, `[M_n(K), M_n(K)]` is precisely the submodule of
    traceless matrices `sl_n(K) = ker tr`. -/
theorem mem_commSpan_matrix_iff_trace_eq_zero {K n : Type*} [CommRing K] [Fintype n]
    [DecidableEq n] {M : Matrix n n K} :
    M ∈ commSpan K (Matrix n n K) ↔ M.trace = 0 := by
  constructor
  · intro hM
    exact trace_vanish_commSpan (matrixTraceLinear K n) matrixTraceLinear_comm hM
  · intro htr
    by_cases hne : Nonempty n
    · obtain ⟨i₀⟩ := hne
      have hsplit : M = (∑ i : n, eMat i i (M i i)) +
          ∑ i : n, ∑ j ∈ Finset.univ.erase i, eMat i j (M i j) := by
        conv_lhs => rw [matrix_eq_sum_eMat M]
        rw [← Finset.sum_add_distrib]
        congr 1; ext i
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
      have hdiag : ∑ i : n, eMat i i (M i i) =
          (∑ i : n, (eMat i i (M i i) - eMat i₀ i₀ (M i i))) + eMat i₀ i₀ M.trace := by
        ext r c
        simp only [Matrix.add_apply, Matrix.sum_apply, Matrix.sub_apply, Finset.sum_sub_distrib,
          eMat, Matrix.trace, Matrix.diag]
        by_cases hrc : r = i₀ ∧ c = i₀
        · simp [hrc]
        · simp [hrc]
      have hz0 : eMat i₀ i₀ (0 : K) = (0 : Matrix n n K) := by
        ext r c; simp [eMat]
      rw [hsplit, hdiag, htr, hz0, add_zero]
      refine Submodule.add_mem _ ?_ ?_
      · exact Submodule.sum_mem _ fun i _ => eMat_diag_sub_mem_commSpan i i₀ (M i i)
      · refine Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j hj => ?_
        exact eMat_offdiag_mem_commSpan (Finset.ne_of_mem_erase hj).symm (M i j)
    · haveI : IsEmpty n := not_nonempty_iff.mp hne
      have hM0 : M = 0 := by ext r; exact isEmptyElim r
      rw [hM0]; exact Submodule.zero_mem _

theorem commSpan_matrix_eq_ker_trace (K n : Type*) [CommRing K] [Fintype n] [DecidableEq n] :
    commSpan K (Matrix n n K) = LinearMap.ker (matrixTraceLinear K n) := by
  ext M
  exact mem_commSpan_matrix_iff_trace_eq_zero

lemma trace_one_matrix (K n : Type*) [CommRing K] [Fintype n] [DecidableEq n] :
    (1 : Matrix n n K).trace = (Fintype.card n : K) := by
  simp [Matrix.trace, Matrix.diag]

/-- **Single matrix-algebra centre–cocentre splitting (item 6):**
    whenever `|n|` is invertible in `K`, `M_n(K) = K · 1 ⊕ [M_n(K), M_n(K)]`. -/
theorem isCompl_matrix {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (hu : IsUnit (Fintype.card n : K)) :
    IsCompl (centreSub K (Matrix n n K)) (commSpan K (Matrix n n K)) := by
  refine ⟨?_, ?_⟩
  · rw [disjoint_iff_inf_le]
    intro M hM
    rcases Submodule.mem_inf.mp hM with ⟨hZ, hC⟩
    rw [centreSub_matrix_eq_span_one, Submodule.mem_span_singleton] at hZ
    obtain ⟨c, rfl⟩ := hZ
    rw [mem_commSpan_matrix_iff_trace_eq_zero] at hC
    have htr : (c • (1 : Matrix n n K)).trace = c * (Fintype.card n : K) := by
      rw [Matrix.trace_smul, trace_one_matrix, smul_eq_mul]
    rw [htr] at hC
    have hc0 : c = 0 := by
      calc c = c * ((Fintype.card n : K) * ↑hu.unit⁻¹) := by
            rw [IsUnit.mul_val_inv hu, mul_one]
        _ = (c * (Fintype.card n : K)) * ↑hu.unit⁻¹ := by ring
        _ = 0 := by rw [hC, zero_mul]
    simp [hc0]
  · rw [codisjoint_iff_le_sup]
    intro M _
    let dInv : K := ↑hu.unit⁻¹
    let z : Matrix n n K := (M.trace * dInv) • 1
    have hz : z ∈ centreSub K (Matrix n n K) := by
      rw [centreSub_matrix_eq_span_one, Submodule.mem_span_singleton]
      exact ⟨M.trace * dInv, rfl⟩
    have hc : M - z ∈ commSpan K (Matrix n n K) := by
      rw [mem_commSpan_matrix_iff_trace_eq_zero, Matrix.trace_sub, Matrix.trace_smul,
        trace_one_matrix, smul_eq_mul]
      calc M.trace - M.trace * dInv * (Fintype.card n : K)
          = M.trace - M.trace * ((Fintype.card n : K) * dInv) := by ring
        _ = M.trace - M.trace * 1 := by rw [IsUnit.mul_val_inv hu]
        _ = 0 := by ring
    have hsum : z + (M - z) = M := add_sub_cancel z M
    rw [← hsum]
    exact Submodule.add_mem_sup hz hc

/-- Explicit central projection `π_Z(M) = (tr(M) · |n|⁻¹) • 1` on `M_n(K)`. -/
theorem desc_matrix_eq {K n : Type*} [CommRing K] [Fintype n] [DecidableEq n]
    (hu : IsUnit (Fintype.card n : K)) (M : Matrix n n K) :
    desc (isCompl_matrix hu) M = (M.trace * ↑hu.unit⁻¹) • (1 : Matrix n n K) := by
  let z : Matrix n n K := (M.trace * ↑hu.unit⁻¹) • 1
  have hz : z ∈ centreSub K (Matrix n n K) := by
    rw [centreSub_matrix_eq_span_one, Submodule.mem_span_singleton]
    exact ⟨M.trace * ↑hu.unit⁻¹, rfl⟩
  have hc : M - z ∈ commSpan K (Matrix n n K) := by
    rw [mem_commSpan_matrix_iff_trace_eq_zero, Matrix.trace_sub, Matrix.trace_smul,
      trace_one_matrix, smul_eq_mul]
    calc M.trace - M.trace * ↑hu.unit⁻¹ * (Fintype.card n : K)
        = M.trace - M.trace * ((Fintype.card n : K) * ↑hu.unit⁻¹) := by ring
      _ = M.trace - M.trace * 1 := by rw [IsUnit.mul_val_inv hu]
      _ = 0 := by ring
  exact (decomp_unique (isCompl_matrix hu) hz hc (add_sub_cancel z M).symm).1

/-- `Fin d` specialization: `M_d(K) = K · 1 ⊕ [M_d(K), M_d(K)]` when `d` is invertible in `K`. -/
theorem isCompl_matrix_fin {K : Type*} [CommRing K] {d : ℕ} (hd : IsUnit (d : K)) :
    IsCompl (centreSub K (Matrix (Fin d) (Fin d) K))
      (commSpan K (Matrix (Fin d) (Fin d) K)) := by
  apply isCompl_matrix
  simpa [Fintype.card_fin] using hd

/-- `Fin d` central projection formula `π_Z(M) = (tr(M) · d⁻¹) • 1`. -/
theorem desc_matrix_fin_eq {K : Type*} [CommRing K] {d : ℕ} (hd : IsUnit (d : K))
    (M : Matrix (Fin d) (Fin d) K) :
    desc (isCompl_matrix_fin hd) M = (M.trace * ↑hd.unit⁻¹) • (1 : Matrix (Fin d) (Fin d) K) := by
  let z : Matrix (Fin d) (Fin d) K := (M.trace * ↑hd.unit⁻¹) • 1
  have hz : z ∈ centreSub K (Matrix (Fin d) (Fin d) K) := by
    rw [centreSub_matrix_eq_span_one, Submodule.mem_span_singleton]
    exact ⟨M.trace * ↑hd.unit⁻¹, rfl⟩
  have hc : M - z ∈ commSpan K (Matrix (Fin d) (Fin d) K) := by
    rw [mem_commSpan_matrix_iff_trace_eq_zero, Matrix.trace_sub, Matrix.trace_smul,
      trace_one_matrix, Fintype.card_fin, smul_eq_mul]
    calc M.trace - M.trace * ↑hd.unit⁻¹ * (d : K)
        = M.trace - M.trace * ((d : K) * ↑hd.unit⁻¹) := by ring
      _ = M.trace - M.trace * 1 := by rw [IsUnit.mul_val_inv hd]
      _ = 0 := by ring
  exact (decomp_unique (isCompl_matrix_fin hd) hz hc (add_sub_cancel z M).symm).1

/-- Coordinate embedding into a finite Wedderburn product `∏_i M_{d_i}(K)`. -/
def blockEmbed {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    (i : ι) (M : Matrix (Fin (d i)) (Fin (d i)) K) :
    ∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K :=
  fun j => if h : j = i then h ▸ M else 0

/-- Central idempotent `e_i` of block `i` in `∏_j M_{d_j}(K)`. -/
def blockIdempotent {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ} (i : ι) :
    ∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K :=
  blockEmbed i 1

lemma blockEmbed_apply_same {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    (i : ι) (M : Matrix (Fin (d i)) (Fin (d i)) K) :
    blockEmbed i M i = M := by
  simp [blockEmbed]

lemma blockEmbed_apply_ne {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    {i j : ι} (hij : j ≠ i) (M : Matrix (Fin (d i)) (Fin (d i)) K) :
    blockEmbed i M j = 0 := by
  simp [blockEmbed, hij]

lemma blockEmbed_mul {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    (i : ι) (A B : Matrix (Fin (d i)) (Fin (d i)) K) :
    blockEmbed i A * blockEmbed i B = blockEmbed i (A * B) := by
  funext j
  by_cases hj : j = i
  · subst hj; simp [blockEmbed]
  · simp [blockEmbed, hj]

lemma pi_eq_sum_blockEmbed {K ι : Type*} [CommRing K] [Fintype ι] [DecidableEq ι] {d : ι → ℕ}
    (x : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) :
    x = ∑ i : ι, blockEmbed i (x i) := by
  funext j
  rw [Finset.sum_apply, Finset.sum_eq_single j]
  · exact (blockEmbed_apply_same j (x j)).symm
  · intro i _ hij; exact blockEmbed_apply_ne hij.symm (x i)
  · intro hj; exact absurd (Finset.mem_univ j) hj

lemma mem_centreSub_pi_matrix_iff {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    {z : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K} :
    z ∈ centreSub K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) ↔
      ∀ i : ι, z i ∈ centreSub K (Matrix (Fin (d i)) (Fin (d i)) K) := by
  simp only [mem_centreSub_iff]
  constructor
  · intro hz i b
    have h := congrFun (hz (blockEmbed i b)) i
    simpa [Pi.mul_apply, blockEmbed_apply_same] using h
  · intro hz y
    funext i
    exact hz i (y i)

lemma blockEmbed_mem_commSpan {K ι : Type*} [CommRing K] [DecidableEq ι] {d : ι → ℕ}
    (i : ι) {M : Matrix (Fin (d i)) (Fin (d i)) K}
    (hM : M ∈ commSpan K (Matrix (Fin (d i)) (Fin (d i)) K)) :
    blockEmbed i M ∈ commSpan K (∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K) := by
  let liftLin : Matrix (Fin (d i)) (Fin (d i)) K →ₗ[K]
      (∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K) :=
    { toFun := blockEmbed i
      map_add' := fun A B => by
        funext j
        by_cases hj : j = i
        · subst hj; simp [blockEmbed]
        · simp [blockEmbed, dif_neg hj]
      map_smul' := fun c A => by
        funext j
        by_cases hj : j = i
        · subst hj; simp [blockEmbed]
        · simp [blockEmbed, dif_neg hj] }
  have hle : commSpan K (Matrix (Fin (d i)) (Fin (d i)) K) ≤
      (commSpan K (∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K)).comap liftLin := by
    unfold commSpan
    rw [Submodule.span_le]
    rintro _ ⟨a, b, rfl⟩
    simp only [SetLike.mem_coe, Submodule.mem_comap, liftLin, LinearMap.coe_mk, AddHom.coe_mk]
    apply Submodule.subset_span
    refine ⟨blockEmbed i a, blockEmbed i b, ?_⟩
    rw [blockEmbed_mul, blockEmbed_mul]
    funext j
    by_cases hj : j = i
    · subst hj; simp [blockEmbed]
    · simp [blockEmbed, dif_neg hj]
  exact hle hM

lemma mem_commSpan_pi_matrix_iff {K ι : Type*} [CommRing K] [Fintype ι] [DecidableEq ι]
    {d : ι → ℕ} {c : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K} :
    c ∈ commSpan K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) ↔
      ∀ i : ι, c i ∈ commSpan K (Matrix (Fin (d i)) (Fin (d i)) K) := by
  constructor
  · intro hc i
    let evalLin : (∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K) →ₗ[K]
        Matrix (Fin (d i)) (Fin (d i)) K :=
      { toFun := fun x => x i
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hle : commSpan K (∀ j : ι, Matrix (Fin (d j)) (Fin (d j)) K) ≤
        (commSpan K (Matrix (Fin (d i)) (Fin (d i)) K)).comap evalLin := by
      unfold commSpan
      rw [Submodule.span_le]
      rintro _ ⟨a, b, rfl⟩
      exact Submodule.subset_span ⟨a i, b i, rfl⟩
    exact hle hc
  · intro hc
    rw [pi_eq_sum_blockEmbed c]
    exact Submodule.sum_mem _ fun i _ => blockEmbed_mem_commSpan i (hc i)

/-- **Split-semisimple Wedderburn product centre–cocentre splitting (item 6):**
    for `A = ∏_i M_{d_i}(K)` with every `d_i` invertible in `K`, `A = Z(A) ⊕ [A,A]`. -/
theorem isCompl_pi_matrix {K ι : Type*} [CommRing K] [Fintype ι] [DecidableEq ι]
    {d : ι → ℕ} (hd : ∀ i : ι, IsUnit (d i : K)) :
    IsCompl (centreSub K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K))
      (commSpan K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K)) := by
  refine ⟨?_, ?_⟩
  · rw [disjoint_iff_inf_le]
    intro x hx
    rcases Submodule.mem_inf.mp hx with ⟨hZ, hC⟩
    rw [mem_centreSub_pi_matrix_iff] at hZ
    rw [mem_commSpan_pi_matrix_iff] at hC
    funext i
    have hi : x i ∈ centreSub K (Matrix (Fin (d i)) (Fin (d i)) K) ⊓
        commSpan K (Matrix (Fin (d i)) (Fin (d i)) K) := Submodule.mem_inf.mpr ⟨hZ i, hC i⟩
    exact (disjoint_iff_inf_le.mp (isCompl_matrix_fin (hd i)).disjoint) hi
  · rw [codisjoint_iff_le_sup]
    intro x _
    let z : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K :=
      fun i => desc (isCompl_matrix_fin (hd i)) (x i)
    let c : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K :=
      fun i => trans (isCompl_matrix_fin (hd i)) (x i)
    have hz : z ∈ centreSub K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) :=
      mem_centreSub_pi_matrix_iff.mpr fun i => desc_mem_centreSub (isCompl_matrix_fin (hd i)) (x i)
    have hc : c ∈ commSpan K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) :=
      mem_commSpan_pi_matrix_iff.mpr fun i => trans_mem_commSpan (isCompl_matrix_fin (hd i)) (x i)
    have hsum : z + c = x := by
      funext i; exact (decomp (isCompl_matrix_fin (hd i)) (x i)).symm
    rw [← hsum]
    exact Submodule.add_mem_sup hz hc

/-- **Wedderburn central projection formula (item 6):**
    `π_Z(x) = ∑_i (tr(x_i) · d_i⁻¹) • e_i` on `∏_i M_{d_i}(K)`. -/
theorem desc_pi_matrix_eq {K ι : Type*} [CommRing K] [Fintype ι] [DecidableEq ι]
    {d : ι → ℕ} (hd : ∀ i : ι, IsUnit (d i : K))
    (x : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) :
    desc (isCompl_pi_matrix hd) x =
      ∑ i : ι, ((x i).trace * ↑(hd i).unit⁻¹) • blockIdempotent i := by
  let z : ∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K :=
    ∑ i : ι, ((x i).trace * ↑(hd i).unit⁻¹) • blockIdempotent i
  have hzi : ∀ i : ι, z i = desc (isCompl_matrix_fin (hd i)) (x i) := by
    intro i
    simp only [z, Finset.sum_apply, Pi.smul_apply]
    rw [Finset.sum_eq_single i]
    · rw [blockIdempotent, blockEmbed_apply_same, desc_matrix_fin_eq]
    · intro j _ hji
      rw [blockIdempotent, blockEmbed_apply_ne hji.symm, smul_zero]
    · intro hi; exact absurd (Finset.mem_univ i) hi
  have hz : z ∈ centreSub K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) := by
    rw [mem_centreSub_pi_matrix_iff]
    intro i; rw [hzi i]
    exact desc_mem_centreSub (isCompl_matrix_fin (hd i)) (x i)
  have hc : x - z ∈ commSpan K (∀ i : ι, Matrix (Fin (d i)) (Fin (d i)) K) := by
    rw [mem_commSpan_pi_matrix_iff]
    intro i
    change x i - z i ∈ _
    rw [hzi i]
    exact trans_mem_commSpan (isCompl_matrix_fin (hd i)) (x i)
  exact (decomp_unique (isCompl_pi_matrix hd) hz hc (add_sub_cancel z x).symm).1

end MatrixSplit

section Negative

variable {K A B : Type*} [CommRing K] [Ring A] [Algebra K A]
  [AddCommGroup B] [Module K B]

/-- For any retraction pair `𝔡 ∘ ℓ = id`, the idempotent `τ̂ = ℓ ∘ 𝔡`
    fixes `range ℓ`; so if `range ℓ` contains a non-central element, the
    descended image `range τ̂` is not contained in the centre. -/
theorem descent_range_not_central (ℓ : B →ₗ[K] A) (𝔡 : A →ₗ[K] B)
    (hret : 𝔡 ∘ₗ ℓ = LinearMap.id) (b : B) (hb : ℓ b ∉ Subalgebra.center K A) :
    ∃ x : A, ℓ (𝔡 x) ∉ Subalgebra.center K A := by
  refine ⟨ℓ b, ?_⟩
  have : 𝔡 (ℓ b) = b := by
    simpa using congrArg (fun f => f b) hret
  rw [this]; exact hb

/-! ### Explicit Hecke representation (convention `(g − q)(g + q⁻¹) = 0`) -/

variable {R : Type*} [CommRing R]

/-- `g_1 ↦ G1` -/
def G1 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, -qi]
/-- `g_2 ↦ G2` -/
def G2 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; 1, q]

theorem G1_quad (q qi : R) (hq : q * qi = 1) :
    G1 q qi * G1 q qi = (q - qi) • G1 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [G1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | linear_combination (-q - qi) * hq
    | linear_combination (q + qi) * hq
    | linear_combination (-1 : R) * hq
    | linear_combination hq
    | ring

theorem G2_quad (q qi : R) (hq : q * qi = 1) :
    G2 q qi * G2 q qi = (q - qi) • G2 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [G2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | linear_combination (-q - qi) * hq
    | linear_combination (q + qi) * hq
    | linear_combination (-1 : R) * hq
    | linear_combination hq
    | ring

theorem G_braid (q qi : R) (hq : q * qi = 1) :
    G1 q qi * G2 q qi * G1 q qi = G2 q qi * G1 q qi * G2 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [G1, G2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | linear_combination (-q - qi) * hq
    | linear_combination (q + qi) * hq
    | linear_combination (-1 : R) * hq
    | linear_combination hq

theorem G_not_comm [Nontrivial R] (q qi : R) (hq : q * qi = 1) :
    G1 q qi * G2 q qi ≠ G2 q qi * G1 q qi := by
  intro hc
  have h00 := congrArg (fun M => M 0 0) hc
  simp [G1, G2, Matrix.mul_apply, Fin.sum_univ_two] at h00
  -- h00 : -(q*qi) + 1 = -(qi*q)  (up to simp normal form)
  have : (1 : R) = 0 := by linear_combination h00 + 0 * hq
  exact one_ne_zero this

/-- **`g_1` is not central in any algebra mapping onto the explicit
    representation** — in particular in `H_3(q)` over any nontrivial
    commutative ring (whose presentation makes `g_i ↦ G_i` an algebra map,
    by `G1_quad`, `G2_quad`, `G_braid`). -/
theorem hecke_g1_not_central [Nontrivial R] {H : Type*} [Ring H] [Algebra R H]
    (q qi : R) (hq : q * qi = 1) (g1 g2 : H)
    (ρ : H →ₐ[R] Matrix (Fin 2) (Fin 2) R) (h1 : ρ g1 = G1 q qi) (h2 : ρ g2 = G2 q qi) :
    g1 ∉ Subalgebra.center R H := by
  intro hc
  have hcomm : g2 * g1 = g1 * g2 := (Subalgebra.mem_center_iff.mp hc) g2
  apply G_not_comm q qi hq
  rw [← h1, ← h2, ← map_mul, ← map_mul, hcomm]

end Negative

/-! ## Part III — the splitting on endomorphism algebras and on `H_n(q)` -/

section Transport

variable {K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]

theorem map_centreSub (e : A ≃ₐ[K] B) :
    (centreSub K A).map e.toLinearEquiv.toLinearMap = centreSub K B := by
  ext y
  rw [Submodule.mem_map]
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [mem_centreSub_iff] at hx ⊢
    intro b
    have := congrArg e (hx (e.symm b))
    simpa using this
  · intro hy
    refine ⟨e.symm y, ?_, by simp⟩
    rw [mem_centreSub_iff] at hy ⊢
    intro b
    apply e.injective
    simpa using hy (e b)

theorem map_commSpan (e : A ≃ₐ[K] B) :
    (commSpan K A).map e.toLinearEquiv.toLinearMap = commSpan K B := by
  unfold commSpan
  rw [Submodule.map_span]
  congr 1
  ext y
  constructor
  · rintro ⟨_, ⟨a, b, rfl⟩, rfl⟩
    exact ⟨e a, e b, by simp⟩
  · rintro ⟨a, b, rfl⟩
    exact ⟨_, ⟨e.symm a, e.symm b, rfl⟩, by simp⟩

/-- A centre–cocentre splitting is carried along an algebra isomorphism. -/
theorem isCompl_of_algEquiv (e : A ≃ₐ[K] B) (h : IsCompl (centreSub K B) (commSpan K B)) :
    IsCompl (centreSub K A) (commSpan K A) := by
  have := (Submodule.orderIsoMapComap e.toLinearEquiv).isCompl_iff
    (x := centreSub K A) (y := commSpan K A)
  refine this.mpr ?_
  have h1 : (Submodule.orderIsoMapComap e.toLinearEquiv) (centreSub K A) = centreSub K B :=
    map_centreSub e
  have h2 : (Submodule.orderIsoMapComap e.toLinearEquiv) (commSpan K A) = commSpan K B :=
    map_commSpan e
  rw [h1, h2]
  exact h

/-- The central projection is carried along an algebra isomorphism. -/
theorem map_desc (e : A ≃ₐ[K] B) (hA : IsCompl (centreSub K A) (commSpan K A))
    (hB : IsCompl (centreSub K B) (commSpan K B)) (x : A) :
    e (desc hA x) = desc hB (e x) := by
  refine ((decomp_unique hB (z := e (desc hA x)) (c := e (trans hA x)) ?_ ?_ ?_).1).symm
  · rw [← map_centreSub e]; exact ⟨_, desc_mem_centreSub hA x, rfl⟩
  · rw [← map_commSpan e]; exact ⟨_, trans_mem_commSpan hA x, rfl⟩
  · rw [← map_add, ← decomp hA x]

/-- **Item 6 on a split algebra.**  Let `A ≅ ∏_i End(M_i)` with `M_i` free of rank `d_i`, and let
every `d_i` be invertible in `K`.  Then `A = Z(A) ⊕ [A,A]`, and the central projection is
`x ↦ ∑_i d_i⁻¹ tr(x | M_i) e_i`, where `e_i` is the central idempotent of the block. -/
theorem split_desc {ι : Type*} [Fintype ι] [DecidableEq ι] {M : ι → Type*}
    [∀ i, AddCommGroup (M i)] [∀ i, Module K (M i)] {d : ι → ℕ}
    (b : ∀ i, Module.Basis (Fin (d i)) K (M i)) (hd : ∀ i, IsUnit (d i : K))
    (e : A ≃ₐ[K] ∀ i, Module.End K (M i)) :
    ∃ h : IsCompl (centreSub K A) (commSpan K A), ∀ x : A,
      desc h x = ∑ i, (LinearMap.trace K (M i) (e x i) * ↑(hd i).unit⁻¹) •
        e.symm (Pi.single i 1) := by
  let E := e.trans (AlgEquiv.piCongrRight fun i => LinearMap.toMatrixAlgEquiv (b i))
  have h := isCompl_of_algEquiv E (isCompl_pi_matrix hd)
  refine ⟨h, fun x => E.injective ?_⟩
  rw [map_desc E h (isCompl_pi_matrix hd), desc_pi_matrix_eq, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul]
  congr 1
  · rw [LinearMap.trace_eq_matrix_trace K (b i)]
    rfl
  · funext j
    simp only [E, AlgEquiv.trans_apply, AlgEquiv.apply_symm_apply, blockIdempotent,
      AlgEquiv.piCongrRight_apply]
    by_cases hj : j = i
    · subst hj
      rw [blockEmbed_apply_same, Pi.single_eq_same, map_one]
    · rw [blockEmbed_apply_ne hj, Pi.single_eq_of_ne hj, map_zero]

/-- The endomorphism algebra of a free module of rank `d`: its centre is the scalars and its
commutator span is the kernel of the trace, over any commutative ring. -/
theorem centre_and_comm_end {M : Type*} [AddCommGroup M] [Module K M] {d : ℕ}
    (b : Module.Basis (Fin d) K M) :
    centreSub K (Module.End K M) = Submodule.span K {1} ∧
      commSpan K (Module.End K M) = LinearMap.ker (LinearMap.trace K M) := by
  let E := LinearMap.toMatrixAlgEquiv b
  constructor
  · ext x
    have h1 : x ∈ centreSub K (Module.End K M) ↔ E x ∈ (centreSub K _) := by
      rw [← map_centreSub E, Submodule.mem_map]
      exact ⟨fun h => ⟨x, h, rfl⟩, fun ⟨y, hy, h⟩ => E.injective h ▸ hy⟩
    rw [h1, centreSub_matrix_eq_span_one, Submodule.mem_span_singleton,
      Submodule.mem_span_singleton]
    refine exists_congr fun a => ?_
    rw [← E.injective.eq_iff, map_smul, map_one]
  · ext x
    have h1 : x ∈ commSpan K (Module.End K M) ↔ E x ∈ (commSpan K _) := by
      rw [← map_commSpan E, Submodule.mem_map]
      exact ⟨fun h => ⟨x, h, rfl⟩, fun ⟨y, hy, h⟩ => E.injective h ▸ hy⟩
    rw [h1, mem_commSpan_matrix_iff_trace_eq_zero, LinearMap.mem_ker,
      LinearMap.trace_eq_matrix_trace K b]
    rfl

end Transport

section HeckeAlgebra

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.Hecke.TwBasis
open QOU.SchurWeyl.SemisimpleCriterion

variable {K : Type*} [CommRing K]

/-- **Item 6 on `H_n(q)`**, `n = m + 1`: when `q^{2k} - 1` is a unit for `1 ≤ k ≤ n` and the numbers
`f^λ` of standard tableaux are invertible in `K`. -/
theorem hecke_desc (q : Kˣ) (m : ℕ) (hq : SeparatedUpTo q (m + 1))
    (hd : ∀ lam : Nat.Partition (m + 1), IsUnit (dLambda lam : K)) :
    ∃ h : IsCompl (centreSub K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m))
        (commSpan K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m)),
      ∀ x, desc h x = ∑ lam, (LinearMap.trace K _ (heckeSplitting hq x lam) * ↑(hd lam).unit⁻¹) •
        (heckeSplitting hq).symm (Pi.single lam 1) :=
  split_desc (fun lam => (Pi.basisFun K _).reindex
    ((SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm.trans
      (Fintype.equivFin (SYT lam)))) hd (heckeSplitting hq)

/-- The central projection of `H_{m+1}(q)` when `[1]_q, …, [m+1]_q` and the numbers of standard
tableaux are units, `q^{k-1} [k]_q = 1 + q² + ⋯ + q^{2(k-1)}`. -/
theorem hecke_desc_quantum_integers (q : Kˣ) (m : ℕ)
    (hN : ∀ k, 1 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, (q : K) ^ (2 * i)))
    (hd : ∀ lam : Nat.Partition (m + 1), IsUnit (dLambda lam : K)) :
    ∃ (e : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m ≃ₐ[K] ∀ lam : Nat.Partition (m + 1),
        Module.End K (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam) → K))
      (h : IsCompl (centreSub K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m))
        (commSpan K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m))),
      ∀ x, desc h x = ∑ lam, (LinearMap.trace K _ (e x lam) * ↑(hd lam).unit⁻¹) •
        e.symm (Pi.single lam 1) := by
  obtain ⟨e, -⟩ := HeckeSplit.exists_split_quantum_integers (q : K) ((q⁻¹ : Kˣ) : K)
    q.mul_inv m hN
  have hc : ∀ lam : Nat.Partition (m + 1), Fintype.card
      (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)) = dLambda lam :=
    fun _ => rfl
  obtain ⟨h, hx⟩ := split_desc (fun lam => (Pi.basisFun K
    (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam))).reindex
      (Fintype.equivFinOfCardEq (hc lam))) hd e
  exact ⟨e, h, hx⟩

/-- Over a field, `q^{2x} - 1` is non-zero for `0 < |x| ≤ n` as soon as `q^{2k} ≠ 1` for
`1 ≤ k ≤ n`. -/
theorem separatedUpTo_of_isField (hK : IsField K) (q : Kˣ) (n : ℕ)
    (h : ∀ k : ℕ, 1 ≤ k → k ≤ n → (q : K) ^ (2 * k) ≠ 1) : SeparatedUpTo q n := by
  letI := hK.toField
  intro x hx hb
  rw [isUnit_iff_ne_zero, sub_ne_zero]
  intro he
  have hz : (q ^ (2 * x) : Kˣ) = 1 := Units.ext (by simpa [QOU.BraidKnot.SeminormalGeneral.qpow2] using he)
  have hn : (q ^ (2 * x.natAbs) : Kˣ) = 1 := by
    rcases Int.natAbs_eq x with e | e
    · rw [e] at hz
      exact_mod_cast hz
    · rw [e, mul_neg, zpow_neg, inv_eq_one] at hz
      exact_mod_cast hz
  exact h x.natAbs (by omega) hb (by rw [← Units.val_pow_eq_pow_val, hn, Units.val_one])

theorem dLambda_ne_zero {n : ℕ} (lam : Nat.Partition n) : dLambda lam ≠ 0 := by
  haveI : Nonempty (SYT lam) := inferInstanceAs (Nonempty (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)))
  exact Fintype.card_ne_zero

/-- Two neighbouring generators do not commute, in `H_{k+3}` over any nontrivial ring: the two
products are the basis elements of two different permutations. -/
theorem iwahori_σ_not_comm [Nontrivial K] (Q : K) (k : ℕ) :
    QOU.Hecke.IwahoriHecke.σ K Q (k + 2) 1 * QOU.Hecke.IwahoriHecke.σ K Q (k + 2) 0
      ≠ QOU.Hecke.IwahoriHecke.σ K Q (k + 2) 0 * QOU.Hecke.IwahoriHecke.σ K Q (k + 2) 1 := by
  have e : ∀ i : Fin (k + 2), Tw K Q (k + 2) (Equiv.swap i.castSucc i.succ)
      = QOU.Hecke.IwahoriHecke.σ K Q (k + 2) i := fun i => by
    have h := σ_mul_Tw_of_lt K Q (k + 2) i 1 (by simp)
    simpa using h.symm
  have hm : 2 % (k + 2 + 1) = 2 := Nat.mod_eq_of_lt (by omega)
  intro hc
  rw [← e 1, ← e 0] at hc
  nth_rw 1 [e 1] at hc
  nth_rw 2 [e 0] at hc
  rw [σ_mul_Tw_of_lt K Q (k + 2) 1 _ (by
      simp only [Equiv.swap_apply_def, Fin.lt_def, Fin.ext_iff]; simp [hm]),
    σ_mul_Tw_of_lt K Q (k + 2) 0 _ (by
      simp only [Equiv.swap_apply_def, Fin.lt_def, Fin.ext_iff]; simp [hm])] at hc
  have h2 := (linearIndependent_Tw K Q (k + 2)).injective hc
  have h3 := congrArg (fun w => ((w 0 : Fin (k + 3)) : ℕ)) h2
  simp [Equiv.swap_apply_def, Fin.ext_iff, hm] at h3

/-- **Item 7.**  Let `n = k + 2 ≥ 2`, let `ℓ : H_n(q) → H_{n+1}(q)` be the standard inclusion and
`𝔡` any linear left inverse of it.  The image of `ℓ ∘ 𝔡` contains the first generator, which is
not central. -/
theorem descent_image_not_central [Nontrivial K] (q : Kˣ) (k : ℕ)
    (𝔡 : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 2) →ₗ[K] Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1))
    (hret : ∀ x, 𝔡 (heckeIncl K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1) x) = x) :
    ∃ x, heckeIncl K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1) (𝔡 x)
      ∉ Subalgebra.center K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 2)) := by
  refine ⟨Hecke.σ K _ _ (k + 2) 0, fun hc => ?_⟩
  have h0 : heckeIncl K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1) (Hecke.σ K _ _ (k + 1) 0)
      = Hecke.σ K _ _ (k + 2) 0 := heckeIncl_σ K _ _ (k + 1) 0
  rw [← h0, hret, h0, Subalgebra.mem_center_iff] at hc
  have h1 := congrArg (toIwahoriEquiv (k + 2) q) (hc (Hecke.σ K _ _ (k + 2) 1))
  have hσ : ∀ i, toIwahoriEquiv (k + 2) q (Hecke.σ K _ _ (k + 2) i)
      = ((q⁻¹ : Kˣ) : K) • QOU.Hecke.IwahoriHecke.σ K ((q : K) ^ 2) (k + 2) i := fun i => by
    simp only [toIwahoriEquiv, carrierEquiv, AlgEquiv.ofAlgHom_apply, toIwahori]
    exact Hecke.lift_σ K _ _ (k + 2) _ _ _ _ i
  rw [map_mul, map_mul, hσ, hσ, smul_mul_smul_comm, smul_mul_smul_comm] at h1
  have hu : IsUnit (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) := (Units.isUnit _).mul (Units.isUnit _)
  exact iwahori_σ_not_comm ((q : K) ^ 2) k (hu.smul_left_cancel.mp h1)

/-- **Centre–cocentre splitting (`thm:centre-cocentre-descent`).**  The seven items of the
statement, in order.  `desc h`, `trans h` and `refl h` are `π_Z`, `id - π_Z` and `2π_Z - id`. -/
theorem centre_cocentre_descent :
    (∀ {A : Type*} [Ring A] [Algebra K A] (h : IsCompl (centreSub K A) (commSpan K A)),
      -- 1. existence and uniqueness of the decomposition
      (∀ x, x = desc h x + trans h x ∧ desc h x ∈ centreSub K A ∧ trans h x ∈ commSpan K A ∧
        ∀ z ∈ centreSub K A, ∀ c ∈ commSpan K A, x = z + c → desc h x = z ∧ trans h x = c) ∧
      -- 2. idempotent and linear over the centre
      (∀ x, desc h (desc h x) = desc h x) ∧
      (∀ z ∈ centreSub K A, ∀ x, desc h (z * x) = z * desc h x) ∧
      -- 3. traces
      (∀ {M : Type*} [AddCommGroup M] [Module K M] (τ : A →ₗ[K] M),
        (∀ a b, τ (a * b) = τ (b * a)) → ∀ x, τ x = τ (desc h x) ∧ τ (trans h x) = 0) ∧
      -- 4. automorphisms and anti-automorphisms
      (∀ (θ : A ≃ₐ[K] A) x, desc h (θ x) = θ (desc h x)) ∧
      (∀ θ : A ≃ₗ[K] A, (∀ a b, θ (a * b) = θ b * θ a) → ∀ x, desc h (θ x) = θ (desc h x)) ∧
      -- 5. the reflection
      (∀ x, refl h (refl h x) = x) ∧
      (∀ z ∈ centreSub K A, refl h z = z) ∧ (∀ c ∈ commSpan K A, refl h c = -c)) ∧
    -- 6. one block, a finite product of blocks, and the Hecke algebra
    (∀ {M : Type*} [AddCommGroup M] [Module K M] {d : ℕ}, Module.Basis (Fin d) K M →
      centreSub K (Module.End K M) = Submodule.span K {1} ∧
        commSpan K (Module.End K M) = LinearMap.ker (LinearMap.trace K M)) ∧
    (∀ {A ι : Type*} [Ring A] [Algebra K A] [Fintype ι] [DecidableEq ι] {M : ι → Type*}
      [∀ i, AddCommGroup (M i)] [∀ i, Module K (M i)] {d : ι → ℕ},
      (∀ i, Module.Basis (Fin (d i)) K (M i)) → ∀ (hd : ∀ i, IsUnit (d i : K))
        (e : A ≃ₐ[K] ∀ i, Module.End K (M i)),
      ∃ h : IsCompl (centreSub K A) (commSpan K A), ∀ x, desc h x =
        ∑ i, (LinearMap.trace K (M i) (e x i) * ↑(hd i).unit⁻¹) • e.symm (Pi.single i 1)) ∧
    (∀ (q : Kˣ) (m : ℕ),
      (∀ k, 1 ≤ k → k ≤ m + 1 → IsUnit (∑ i ∈ Finset.range k, (q : K) ^ (2 * i))) →
      ∀ hd : ∀ lam : Nat.Partition (m + 1), IsUnit (dLambda lam : K),
      ∃ (e : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m ≃ₐ[K] ∀ lam : Nat.Partition (m + 1),
          Module.End K (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam) → K))
        (h : IsCompl (centreSub K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m))
          (commSpan K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) m))),
        ∀ x, desc h x = ∑ lam, (LinearMap.trace K _ (e x lam) * ↑(hd lam).unit⁻¹) •
          e.symm (Pi.single lam 1)) ∧
    -- 7. the image of the descent idempotent is not central
    (Nontrivial K → ∀ (q : Kˣ) (k : ℕ)
      (𝔡 : Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 2) →ₗ[K]
        Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1)),
      (∀ x, 𝔡 (heckeIncl K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1) x) = x) →
      ∃ x, heckeIncl K (q : K) ((q⁻¹ : Kˣ) : K) (k + 1) (𝔡 x)
        ∉ Subalgebra.center K (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) (k + 2))) := by
  refine ⟨fun h => ⟨fun x => ⟨decomp h x, desc_mem_centreSub h x, trans_mem_commSpan h x,
      fun z hz c hc hx => decomp_unique h hz hc hx⟩, desc_idem h,
      fun z hz x => desc_mul_central h hz x,
      fun τ hτ x => ⟨trace_eq_trace_desc h τ hτ x,
        trace_vanish_commSpan τ hτ (trans_mem_commSpan h x)⟩,
      desc_map_auto h, desc_map_anti h, refl_involutive h, fun z hz => ?_, fun c hc => ?_⟩,
    centre_and_comm_end, fun b hd e => split_desc b hd e, hecke_desc_quantum_integers,
    fun _ q k 𝔡 hret => descent_image_not_central q k 𝔡 hret⟩
  · simp [refl, desc_of_centre h hz]
  · simp [refl, desc_of_comm h hc]

end HeckeAlgebra

end QOU.MassCore.CentreCocentre
