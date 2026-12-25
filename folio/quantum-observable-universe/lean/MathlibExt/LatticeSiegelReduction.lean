import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Data.Int.Interval
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.Basis.Fin
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# Siegel sets and the reduction theorem of Hermite and Minkowski

Let `K` be an ordered field and `B` a positive definite symmetric form on a `K`-vector space
`V`. A *frame* is a linearly independent family `b : Fin n → V`; for `V = Kⁿ` the frames are the
elements of `GL_n(K)`. Orthogonalising `b` gives vectors `e_i = orth B b i`, with

  `b_i = e_i + ∑_{j < i} μ_{ij} e_j`,

where `μ_{ij} = coeff B b i j` are the unipotent coordinates of the frame and
`d_i = B(e_i, e_i) = sqLen B b i` its torus coordinates (squared, so that no square root is
needed).

* `IsSiegel B t u b`: the frame `b` lies in the Siegel set with constants `t`, `u`, that is
  `d_i ≤ t d_{i+1}` and `|μ_{ij}| ≤ u`.
* `finite_sq_le`: if `K` is Archimedean, a lattice has finitely many vectors with
  `B(x, x) ≤ C`.
* `exists_basis_isSiegel`: **reduction theorem**. If `K` is Archimedean, `1 ≤ 2u` and
  `4 ≤ 3t`, every lattice spanned by a frame has a basis in the Siegel set with constants
  `t`, `u`.

The Archimedean hypothesis cannot be dropped. For `Q(x, y) = (x + a y)² + ε y²` on `ℤ²`, with
`a` irrational and `ε` a positive infinitesimal, the values at nonzero vectors have no positive
real lower bound, so no nonzero vector is shortest.

Reference: A. Borel, *Introduction aux groupes arithmétiques*, §1.
-/

namespace LatticeReduction

open Finset
open LinearMap (BilinForm)

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-! ## Orthogonalisation of a frame -/

section Orth

variable (B : BilinForm K V) {n : ℕ}

/-- The orthogonalised frame: `e_i` is `b_i` minus its components along the earlier `e_j`. -/
noncomputable def orth (b : Fin n → V) (i : Fin n) : V :=
  b i - ∑ j : Fin i.val, (B (orth b ⟨j, j.2.trans i.2⟩) (b i) /
    B (orth b ⟨j, j.2.trans i.2⟩) (orth b ⟨j, j.2.trans i.2⟩)) • orth b ⟨j, j.2.trans i.2⟩
termination_by i.val
decreasing_by all_goals exact j.2

/-- The torus coordinate `d_i = B(e_i, e_i)` of a frame. -/
noncomputable def sqLen (b : Fin n → V) (i : Fin n) : K := B (orth B b i) (orth B b i)

/-- The unipotent coordinate `μ_{ij} = B(e_j, b_i) / d_j` of a frame, used for `j < i`. -/
noncomputable def coeff (b : Fin n → V) (i j : Fin n) : K := B (orth B b j) (b i) / sqLen B b j

theorem sum_fin_val (i : Fin n) (f : Fin n → V) :
    ∑ j : Fin i.val, f ⟨j, j.2.trans i.2⟩ = ∑ j, if j < i then f j else 0 := by
  rw [← Finset.sum_filter]
  refine Finset.sum_bij (fun j _ => ⟨j, j.2.trans i.2⟩) ?_ ?_ ?_ ?_
  · intro j _; exact Finset.mem_filter.mpr ⟨mem_univ _, j.2⟩
  · intro a _ b _ h; exact Fin.ext (Fin.mk.inj_iff.mp h)
  · intro j hj; exact ⟨⟨j, (Finset.mem_filter.mp hj).2⟩, mem_univ _, rfl⟩
  · intro _ _; rfl

theorem orth_eq (b : Fin n → V) (i : Fin n) :
    orth B b i = b i - ∑ j, if j < i then coeff B b i j • orth B b j else 0 := by
  rw [orth, ← sum_fin_val i fun j => coeff B b i j • orth B b j]; rfl

theorem eq_orth_add (b : Fin n → V) (i : Fin n) :
    b i = orth B b i + ∑ j, if j < i then coeff B b i j • orth B b j else 0 := by
  rw [orth_eq]; abel

variable {B}

/-- A linear map that kills the frame kills the orthogonalised frame. -/
theorem map_orth_eq_zero {W : Type*} [AddCommGroup W] [Module K W] (φ : V →ₗ[K] W)
    {b : Fin n → V} (h : ∀ i, φ (b i) = 0) (i : Fin n) : φ (orth B b i) = 0 := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [orth_eq, map_sub, h, map_sum, zero_sub, neg_eq_zero]
    refine Finset.sum_eq_zero fun j _ => ?_
    split_ifs with hj
    · rw [map_smul, ih j hj, smul_zero]
    · exact map_zero _

/-- The orthogonalised frame is determined by its two defining properties. -/
theorem orth_unique {b e : Fin n → V} (c : Fin n → Fin n → K)
    (hb : ∀ i, b i = e i + ∑ j, if j < i then c i j • e j else 0)
    (ho : ∀ i j, i ≠ j → B (e i) (e j) = 0) (hd : ∀ i, B (e i) (e i) ≠ 0) (i : Fin n) :
    orth B b i = e i := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have h (j : Fin n) (hj : j < i) : coeff B b i j = c i j := by
      have : B (e j) (b i) = c i j * B (e j) (e j) := by
        rw [hb i, map_add, ho j i hj.ne, zero_add, map_sum, Finset.sum_eq_single j]
        · simp [hj]
        · intro k _ hk
          split_ifs
          · rw [map_smul, ho j k hk.symm, smul_zero]
          · exact map_zero _
        · exact fun h => absurd (mem_univ _) h
      rw [coeff, sqLen, ih j hj, this, mul_div_cancel_right₀ _ (hd j)]
    rw [orth_eq, hb i, add_sub_assoc, ← Finset.sum_sub_distrib, Finset.sum_eq_zero, add_zero]
    intro j _
    split_ifs with hj
    · rw [h j hj, ih j hj, sub_self]
    · exact sub_self _

theorem coeff_unique {b e : Fin n → V} (c : Fin n → Fin n → K)
    (hb : ∀ i, b i = e i + ∑ j, if j < i then c i j • e j else 0)
    (ho : ∀ i j, i ≠ j → B (e i) (e j) = 0) (hd : ∀ i, B (e i) (e i) ≠ 0) {i j : Fin n}
    (hj : j < i) : coeff B b i j = c i j := by
  have h := orth_unique c hb ho hd
  have : B (e j) (b i) = c i j * B (e j) (e j) := by
    rw [hb i, map_add, ho j i hj.ne, zero_add, map_sum, Finset.sum_eq_single j]
    · simp [hj]
    · intro k _ hk
      split_ifs
      · rw [map_smul, ho j k hk.symm, smul_zero]
      · exact map_zero _
    · exact fun h => absurd (mem_univ _) h
  rw [coeff, sqLen, h, this, mul_div_cancel_right₀ _ (hd j)]

end Orth

/-! ## Positive definite forms -/

variable [LinearOrder K]

/-- A symmetric form that is positive on nonzero vectors. -/
structure PosDef (B : BilinForm K V) : Prop where
  symm : ∀ x y, B x y = B y x
  pos : ∀ x, x ≠ 0 → 0 < B x x

/-- The frame `b` lies in the Siegel set with constants `t` and `u`. -/
structure IsSiegel (B : BilinForm K V) (t u : K) {n : ℕ} (b : Fin n → V) : Prop where
  coeff_le : ∀ i j, j < i → |coeff B b i j| ≤ u
  sqLen_le : ∀ i j : Fin n, (j : ℕ) = i + 1 → sqLen B b i ≤ t * sqLen B b j

/-- The part of `x` orthogonal to `v`. -/
noncomputable def perp (B : BilinForm K V) (v : V) : V →ₗ[K] V :=
  LinearMap.id - ((B v v)⁻¹ • B v).smulRight v

omit [LinearOrder K] in
theorem perp_apply (B : BilinForm K V) (v x : V) : perp B v x = x - (B v x / B v v) • v := by
  simp [perp, div_eq_inv_mul]

variable {B : BilinForm K V} (hB : PosDef B) {n : ℕ}
include hB

namespace PosDef

theorem ne_zero {x : V} (h : x ≠ 0) : B x x ≠ 0 := (hB.pos x h).ne'

theorem eq_zero {x : V} (h : B x x = 0) : x = 0 := by
  by_contra hx; exact hB.ne_zero hx h

theorem nonneg (x : V) : 0 ≤ B x x := by
  rcases eq_or_ne x 0 with rfl | h
  · simp
  · exact (hB.pos x h).le

theorem apply_perp {v : V} (hv : v ≠ 0) (x : V) : B v (perp B v x) = 0 := by
  rw [perp_apply, map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ (hB.ne_zero hv), sub_self]

theorem perp_self {v : V} (hv : v ≠ 0) : perp B v v = 0 := by
  rw [perp_apply, div_self (hB.ne_zero hv), one_smul, sub_self]

/-- Pythagoras for `m v + x`. -/
theorem sq_smul_add {v : V} (hv : v ≠ 0) (m : K) (x : V) :
    B (m • v + x) (m • v + x) =
      B (perp B v x) (perp B v x) + (m + B v x / B v v) ^ 2 * B v v := by
  have h := hB.ne_zero hv
  have e : m • v + x = perp B v x + (m + B v x / B v v) • v := by rw [perp_apply]; module
  have o := hB.apply_perp hv x
  have o' : B (perp B v x) v = 0 := by rw [hB.symm, o]
  rw [e]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, o, o']
  ring

end PosDef

/-- The vectors of the orthogonalised frame are pairwise orthogonal. -/
theorem orth_orthogonal (b : Fin n → V) {i j : Fin n} (h : i ≠ j) :
    B (orth B b i) (orth B b j) = 0 := by
  have key : ∀ i j : Fin n, j < i → B (orth B b j) (orth B b i) = 0 := by
    intro i
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro j hj
      rw [orth_eq B b i, map_sub, map_sum, Finset.sum_eq_single j]
      · rw [if_pos hj, map_smul, smul_eq_mul, coeff, sqLen]
        by_cases h0 : orth B b j = 0
        · simp [h0]
        · rw [div_mul_cancel₀ _ (hB.ne_zero h0), sub_self]
      · intro k _ hk
        split_ifs with hki
        · rw [map_smul]
          rcases lt_or_gt_of_ne hk with h' | h'
          · rw [hB.symm, ih j hj k h', smul_zero]
          · rw [ih k hki j h', smul_zero]
        · exact map_zero _
      · exact fun h => absurd (mem_univ _) h
  rcases lt_or_gt_of_ne h with h | h
  · exact key j i h
  · rw [hB.symm]; exact key i j h

omit [LinearOrder K] hB in
theorem orth_mem_span (b : Fin n → V) (i : Fin n) :
    orth B b i ∈ Submodule.span K (b '' Set.Iic i) := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [orth_eq]
    refine sub_mem (Submodule.subset_span ⟨i, Set.mem_Iic.mpr le_rfl, rfl⟩) (sum_mem fun j _ => ?_)
    split_ifs with hj
    · refine Submodule.smul_mem _ _ (Submodule.span_mono ?_ (ih j hj))
      exact Set.image_mono fun k hk => le_trans (Set.mem_Iic.mp hk) hj.le
    · exact zero_mem _

omit [LinearOrder K] hB in
theorem orth_ne_zero {b : Fin n → V} (hb : LinearIndependent K b) (i : Fin n) :
    orth B b i ≠ 0 := by
  intro h
  have h1 := eq_orth_add B b i
  rw [h, zero_add] at h1
  refine hb.notMem_span_image (s := Set.Iio i) (x := i) (by simp) ?_
  nth_rw 1 [h1]
  refine sum_mem fun j _ => ?_
  split_ifs with hj
  · refine Submodule.smul_mem _ _ (Submodule.span_mono ?_ (orth_mem_span b j))
    exact Set.image_mono fun k hk => lt_of_le_of_lt (Set.mem_Iic.mp hk) hj
  · exact zero_mem _

theorem sqLen_pos {b : Fin n → V} (hb : LinearIndependent K b) (i : Fin n) :
    0 < sqLen B b i := hB.pos _ (orth_ne_zero hb i)

/-! ## Splitting off the first vector -/

omit [LinearOrder K] hB in
theorem linearIndependent_perp {v : V} {w : Fin n → V}
    (h : LinearIndependent K (Fin.cons v w : Fin (n + 1) → V)) :
    LinearIndependent K (perp B v ∘ w) := by
  have hv : v ≠ 0 := h.ne_zero 0
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro g hg i
  have h1 : perp B v (∑ i, g i • w i) = 0 := by simpa [map_sum] using hg
  rw [perp_apply, sub_eq_zero] at h1
  have := h (Fin.cons (-(B v (∑ i, g i • w i) / B v v)) g)
    (by simp only [Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ]
        nth_rw 2 [h1]; module) i.succ
  simpa using this

omit [LinearOrder K] hB in
theorem cons_decomp {v : V} (w : Fin n → V) (i : Fin (n + 1)) :
    (Fin.cons v w : Fin (n + 1) → V) i =
      (Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) i +
      ∑ j, if j < i then
        (Fin.cons 0 fun i' => Fin.cons (B v (w i') / B v v) (coeff B (perp B v ∘ w) i') :
          Fin (n + 1) → Fin (n + 1) → K) i j •
          (Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) j else 0 := by
  refine Fin.cases ?_ (fun i => ?_) i
  · simp
  · simp only [Fin.cons_succ, Fin.sum_univ_succ, Fin.cons_zero, Fin.succ_pos, if_true,
      Fin.succ_lt_succ_iff]
    have := eq_orth_add B (perp B v ∘ w) i
    rw [Function.comp_apply, perp_apply, sub_eq_iff_eq_add] at this
    nth_rw 1 [this]; abel

theorem cons_orthogonal {v : V} (hv : v ≠ 0) (w : Fin n → V) (i j : Fin (n + 1)) (h : i ≠ j) :
    B ((Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) i)
      ((Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) j) = 0 := by
  have h0 (i : Fin n) : B v (orth B (perp B v ∘ w) i) = 0 :=
    map_orth_eq_zero (B v) (fun i => hB.apply_perp hv (w i)) i
  induction i using Fin.cases with
  | zero =>
    induction j using Fin.cases with
    | zero => exact absurd rfl h
    | succ j => exact h0 j
  | succ i =>
    induction j using Fin.cases with
    | zero => exact (hB.symm _ _).trans (h0 i)
    | succ j => exact orth_orthogonal hB _ fun e => h (congrArg Fin.succ e)

theorem cons_ne_zero {v : V} {w : Fin n → V}
    (h : LinearIndependent K (Fin.cons v w : Fin (n + 1) → V)) (i : Fin (n + 1)) :
    B ((Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) i)
      ((Fin.cons v (orth B (perp B v ∘ w)) : Fin (n + 1) → V) i) ≠ 0 := by
  induction i using Fin.cases with
  | zero => exact hB.ne_zero (h.ne_zero 0)
  | succ i => exact hB.ne_zero (orth_ne_zero (linearIndependent_perp h) i)

theorem orth_cons {v : V} {w : Fin n → V}
    (h : LinearIndependent K (Fin.cons v w : Fin (n + 1) → V)) :
    orth B (Fin.cons v w : Fin (n + 1) → V) = Fin.cons v (orth B (perp B v ∘ w)) :=
  funext (orth_unique _ (cons_decomp w) (cons_orthogonal hB (h.ne_zero 0) w) (cons_ne_zero hB h))

/-- A frame `v, w_1, …, w_n` is in a Siegel set when its projection to `v^⊥` is, the
components along `v` are small and the first torus coordinate is not too large. -/
theorem isSiegel_cons {t u : K} {v : V} {w : Fin n → V}
    (h : LinearIndependent K (Fin.cons v w : Fin (n + 1) → V))
    (hw : IsSiegel B t u (perp B v ∘ w)) (hc : ∀ i, |B v (w i) / B v v| ≤ u)
    (hd : ∀ i : Fin n, (i : ℕ) = 0 → B v v ≤ t * sqLen B (perp B v ∘ w) i) :
    IsSiegel B t u (Fin.cons v w : Fin (n + 1) → V) where
  coeff_le i j hj := by
    rw [coeff_unique (b := (Fin.cons v w : Fin (n + 1) → V)) _ (cons_decomp w)
      (cons_orthogonal hB (h.ne_zero 0) w)
      (cons_ne_zero hB h) hj]
    induction i using Fin.cases with
    | zero => exact absurd hj (Fin.not_lt_zero _)
    | succ i =>
      induction j using Fin.cases with
      | zero => exact hc i
      | succ j => exact hw.coeff_le i j (Fin.succ_lt_succ_iff.mp hj)
  sqLen_le i j hij := by
    simp only [sqLen, orth_cons hB h]
    induction j using Fin.cases with
    | zero => simp at hij
    | succ j =>
      induction i using Fin.cases with
      | zero => exact hd j (by simpa using hij)
      | succ i => exact hw.sqLen_le i j (by simpa using hij)

/-! ## Short vectors of a lattice -/

variable [IsStrictOrderedRing K] [Archimedean K]

omit hB in
theorem finite_int_sq_le {d : K} (hd : 0 < d) (x C : K) :
    {m : ℤ | ((m : K) + x) ^ 2 * d ≤ C}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_gt (C / d + 1 + |x|)
  refine (Set.finite_Icc (-(N : ℤ)) N).subset fun m hm => ?_
  have h1 : ((m : K) + x) ^ 2 ≤ C / d := (le_div_iff₀ hd).mpr hm
  have h2 : |(m : K) + x| ≤ C / d + 1 := by
    rw [← sq_abs] at h1; nlinarith [sq_nonneg (|(m : K) + x| - 1), abs_nonneg ((m : K) + x)]
  have h3 : |(m : K)| < N := by
    have := abs_sub ((m : K) + x) x
    rw [add_sub_cancel_right] at this; linarith
  have h4 := abs_lt.mp h3
  constructor
  · exact_mod_cast h4.1.le
  · exact_mod_cast h4.2.le

/-- A lattice has finitely many vectors of bounded length. -/
theorem finite_sq_le {b : Fin n → V} (hb : LinearIndependent K b) (C : K) :
    {z : Fin n → ℤ | B (∑ i, z i • b i) (∑ i, z i • b i) ≤ C}.Finite := by
  induction n with
  | zero => exact Set.toFinite _
  | succ n ih =>
    obtain ⟨v, w, rfl⟩ : ∃ v w, b = Fin.cons v w := ⟨b 0, Fin.tail b, (Fin.cons_self_tail b).symm⟩
    have hv : v ≠ 0 := hb.ne_zero 0
    have hd := hB.pos v hv
    refine ((ih (linearIndependent_perp (B := B) hb)).biUnion fun z _ =>
      (finite_int_sq_le hd (B v (∑ i, z i • w i) / B v v) C).image
        fun m => (Fin.cons m z : Fin (n + 1) → ℤ)).subset fun z hz => ?_
    have e : ∑ i, z i • (Fin.cons v w : Fin (n + 1) → V) i =
        ((z 0 : ℤ) : K) • v + ∑ i : Fin n, z i.succ • w i := by
      rw [Fin.sum_univ_succ, Fin.cons_zero, Int.cast_smul_eq_zsmul]; rfl
    rw [Set.mem_setOf_eq, e, hB.sq_smul_add hv] at hz
    refine Set.mem_biUnion (x := Fin.tail z) ?_ ⟨z 0, ?_, Fin.cons_self_tail z⟩
    · have : ∑ i, Fin.tail z i • (perp B v ∘ w) i = perp B v (∑ i : Fin n, z i.succ • w i) := by
        simp [map_sum, Fin.tail]
      rw [Set.mem_setOf_eq, this]
      nlinarith [mul_nonneg (sq_nonneg ((z 0 : K) + B v (∑ i : Fin n, z i.succ • w i) / B v v))
        hd.le]
    · exact le_trans (le_add_of_nonneg_left (hB.nonneg _)) hz

/-! ## Extending a primitive vector to a basis -/

omit [LinearOrder K] hB [IsStrictOrderedRing K] [Archimedean K] in
/-- A vector `z` followed by lifts of a basis of `M / R z` is a basis of `M`. -/
theorem exists_basis_cons {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {z : M}
    (hz : ∀ m : R, m • z = 0 → m = 0) (c : Module.Basis (Fin n) R (M ⧸ R ∙ z)) (x : Fin n → M)
    (hx : ∀ i, (R ∙ z).mkQ (x i) = c i) :
    ∃ e : Module.Basis (Fin (n + 1)) R M, ⇑e = Fin.cons z x := by
  refine ⟨.mk (v := Fin.cons z x) ?_ ?_, Module.Basis.coe_mk _ _⟩
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    rw [Fin.sum_univ_succ] at hg
    simp only [Fin.cons_zero, Fin.cons_succ] at hg
    have h1 : ∑ i : Fin n, g i.succ • c i = 0 := by
      have := congrArg (R ∙ z).mkQ hg
      have h0 : (R ∙ z).mkQ z = 0 :=
        (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.mem_span_singleton_self z)
      rw [map_add, map_smul, h0, smul_zero, zero_add, map_sum, map_zero] at this
      simpa only [map_smul, hx] using this
    have h2 := Fintype.linearIndependent_iff.mp c.linearIndependent _ h1
    intro i
    induction i using Fin.cases with
    | zero => exact hz _ (by simpa [h2] using hg)
    | succ i => exact h2 i
  · intro m _
    have h1 := c.sum_repr ((R ∙ z).mkQ m)
    have h2 : m - ∑ i, c.repr ((R ∙ z).mkQ m) i • x i ∈ R ∙ z := by
      refine (Submodule.Quotient.mk_eq_zero _).mp ?_
      change (R ∙ z).mkQ _ = 0
      rw [map_sub, map_sum]
      simp only [map_smul, hx, h1, sub_self]
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp h2
    rw [← sub_add_cancel m (∑ i, c.repr ((R ∙ z).mkQ m) i • x i), ← ha]
    refine add_mem (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      (sum_mem fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i.succ, ?_⟩))
    exact Fin.cons_succ _ _ _

omit [LinearOrder K] hB [IsStrictOrderedRing K] [Archimedean K] in
/-- Linear independence over `K` of a `ℤ`-basis does not depend on the basis. -/
theorem linearIndependent_basis {M : Type*} [AddCommGroup M] (f : M →ₗ[ℤ] V)
    {b c : Module.Basis (Fin n) ℤ M} (hb : LinearIndependent K (f ∘ b)) :
    LinearIndependent K (f ∘ c) := by
  have key (e e' : Module.Basis (Fin n) ℤ M) :
      Submodule.span K (Set.range (f ∘ e)) ≤ Submodule.span K (Set.range (f ∘ e')) := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    rw [SetLike.mem_coe, Function.comp_apply, ← e'.sum_repr (e i), map_sum]
    refine sum_mem fun j _ => ?_
    rw [map_smul, ← Int.cast_smul_eq_zsmul K]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
  rw [linearIndependent_iff_card_eq_finrank_span] at hb ⊢
  rw [hb, Set.finrank, Set.finrank, le_antisymm (key b c) (key c b)]

/-! ## The reduction theorem -/

/-- **Reduction theorem of Hermite and Minkowski.** Let `M` be a lattice in `V`, given by a map
`f` from a free `ℤ`-module that takes some basis to a frame. Then `M` has a basis that `f`
takes to the Siegel set with constants `t` and `u`, for all `u ≥ 1/2` and `t ≥ 4/3`. -/
theorem exists_basis_isSiegel {t u : K} (hu : 1 ≤ 2 * u) (ht : 4 ≤ 3 * t)
    {M : Type*} [AddCommGroup M] (f : M →ₗ[ℤ] V) (b : Module.Basis (Fin n) ℤ M)
    (hb : LinearIndependent K (f ∘ b)) :
    ∃ c : Module.Basis (Fin n) ℤ M, IsSiegel B t u (f ∘ c) := by
  induction n generalizing M V with
  | zero => exact ⟨b, fun i => i.elim0, fun i => i.elim0⟩
  | succ n ih =>
    haveI : FloorRing K := Archimedean.floorRing K
    -- a shortest nonzero vector `z`
    have hsum (x : M) : f x = ∑ i, b.repr x i • (f ∘ b) i := by
      conv_lhs => rw [← b.sum_repr x, map_sum]
      simp
    have hinj (x : M) (hx : f x = 0) : x = 0 := by
      rw [hsum] at hx
      simp only [← Int.cast_smul_eq_zsmul K] at hx
      have := Fintype.linearIndependent_iff.mp hb _ hx
      exact b.ext_elem fun i => by simpa using this i
    obtain ⟨z, hz0, hmin⟩ : ∃ z : M, z ≠ 0 ∧ ∀ x : M, x ≠ 0 → B (f z) (f z) ≤ B (f x) (f x) := by
      have fin : {x : M | B (f x) (f x) ≤ B (f (b 0)) (f (b 0))}.Finite := by
        refine ((finite_sq_le hB hb (B (f (b 0)) (f (b 0)))).preimage
          b.equivFun.injective.injOn).subset fun x hx => ?_
        rw [Set.mem_preimage, Set.mem_setOf_eq]
        simp only [Module.Basis.equivFun_apply, ← hsum]
        exact hx
      obtain ⟨z, ⟨h1, h2⟩, h3⟩ := Set.exists_min_image _ (fun x => B (f x) (f x))
        (fin.subset (fun x hx => hx.1 :
          {x : M | B (f x) (f x) ≤ B (f (b 0)) (f (b 0)) ∧ x ≠ 0} ⊆ _))
        ⟨b 0, le_rfl, b.ne_zero 0⟩
      refine ⟨z, h2, fun x hx => ?_⟩
      rcases le_total (B (f x) (f x)) (B (f (b 0)) (f (b 0))) with h | h
      · exact h3 x ⟨h, hx⟩
      · exact h1.trans h
    set v := f z with hvz
    have hv : v ≠ 0 := fun h => hz0 (hinj z h)
    have hd := hB.pos _ hv
    -- subtracting a multiple of `z` makes the component along `v` at most `1/2`
    have hround (x : M) : ∃ m : ℤ, |B v (f (x - m • z)) / B v v| ≤ 1 / 2 := by
      refine ⟨round (B v (f x) / B v v), ?_⟩
      rw [map_sub, map_smul, ← Int.cast_smul_eq_zsmul K, map_sub, map_smul, sub_div, smul_eq_mul,
        mul_div_cancel_right₀ _ hd.ne']
      exact abs_sub_round _
    have hperp (x : M) (m : ℤ) : perp B v (f (x - m • z)) = perp B v (f x) := by
      rw [map_sub, map_smul, ← Int.cast_smul_eq_zsmul K, map_sub, map_smul, ← hvz,
        hB.perp_self hv, smul_zero, sub_zero]
    have hpyth (x : M) : B (f x) (f x) =
        B (perp B v (f x)) (perp B v (f x)) + (B v (f x) / B v v) ^ 2 * B v v := by
      simpa using hB.sq_smul_add hv 0 (f x)
    have hsq {a : K} (ha : |a| ≤ 1 / 2) : a ^ 2 ≤ 1 / 4 := by
      have := abs_le.mp ha; nlinarith
    -- the span of `z` is saturated
    have hsat (x : M) (hx : perp B v (f x) = 0) : x ∈ ℤ ∙ z := by
      obtain ⟨m, hm⟩ := hround x
      by_cases h0 : x - m • z = 0
      · exact Submodule.mem_span_singleton.mpr ⟨m, (sub_eq_zero.mp h0).symm⟩
      · have h1 := hmin _ h0
        rw [hpyth (x - m • z), hperp, hx, map_zero, zero_add] at h1
        nlinarith [hsq hm]
    -- the projected lattice
    let g : (M ⧸ ℤ ∙ z) →ₗ[ℤ] V := (ℤ ∙ z).liftQ ((perp B v).toAddMonoidHom.toIntLinearMap ∘ₗ f)
      (by rw [Submodule.span_singleton_le_iff_mem]; exact hB.perp_self hv)
    have hg (x : M) : g ((ℤ ∙ z).mkQ x) = perp B v (f x) := rfl
    have hz (m : ℤ) (h : m • z = 0) : m = 0 := by
      have h1 := congrArg f h
      rw [map_smul, map_zero, ← Int.cast_smul_eq_zsmul K] at h1
      exact_mod_cast (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right hv
    haveI : Module.Finite ℤ M := Module.Finite.of_basis b
    haveI : NoZeroSMulDivisors ℤ (M ⧸ ℤ ∙ z) := by
      refine ⟨fun {a q} h => ?_⟩
      obtain ⟨x, rfl⟩ := (ℤ ∙ z).mkQ_surjective q
      by_cases ha : a = 0
      · exact Or.inl ha
      · refine Or.inr ((Submodule.Quotient.mk_eq_zero _).mpr (hsat x ?_))
        have h1 := congrArg g h
        rw [map_smul, map_zero, hg, ← Int.cast_smul_eq_zsmul K] at h1
        exact (eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left (by exact_mod_cast ha)
    obtain ⟨k, c⟩ : Σ k, Module.Basis (Fin k) ℤ (M ⧸ ℤ ∙ z) := ⟨_, Module.finBasis ℤ _⟩
    choose x hx using fun i => (ℤ ∙ z).mkQ_surjective (c i)
    obtain ⟨e, he⟩ := exists_basis_cons hz c x hx
    obtain rfl : k = n := by simpa using Fintype.card_congr (e.indexEquiv b)
    have hli : LinearIndependent K (g ∘ c) := by
      have h1 := linearIndependent_basis (c := e) f hb
      rw [he, Fin.comp_cons] at h1
      convert linearIndependent_perp (B := B) h1 using 1
      funext i; rw [Function.comp_apply, ← hx, hg]; rfl
    obtain ⟨c', hc'⟩ := ih hB g c hli
    choose y hy using fun i => (ℤ ∙ z).mkQ_surjective (c' i)
    choose m hm using fun i => hround (y i)
    have hw (i) : (ℤ ∙ z).mkQ (y i - m i • z) = c' i := by
      have h0 : (ℤ ∙ z).mkQ z = 0 :=
        (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.mem_span_singleton_self z)
      rw [map_sub, map_smul, h0, smul_zero, sub_zero, hy]
    obtain ⟨e', he'⟩ := exists_basis_cons hz c' _ hw
    have hgc : perp B v ∘ (f ∘ fun i => y i - m i • z) = g ∘ c' := by
      funext i; simp only [Function.comp_apply, ← hw, hg]
    refine ⟨e', ?_⟩
    have h1 := linearIndependent_basis (c := e') f hb
    rw [he', Fin.comp_cons] at h1 ⊢
    refine isSiegel_cons hB h1 (hgc ▸ hc') (fun i => (hm i).trans (by linarith)) fun i hi => ?_
    have h2 : orth B (g ∘ c') i = perp B v (f (y i - m i • z)) := by
      rw [orth_eq, Finset.sum_eq_zero, sub_zero, ← hgc]
      · rfl
      · intro j _
        rw [if_neg]; rw [Fin.lt_def, hi]; exact Nat.not_lt_zero _
    have h3 : y i - m i • z ≠ 0 := by
      intro h; have := hw i; rw [h, map_zero] at this; exact c'.ne_zero i this.symm
    have h4 := hmin _ h3
    rw [hpyth (y i - m i • z), ← h2] at h4
    rw [hgc]
    have h5 : 0 ≤ sqLen B (g ∘ c') i := hB.nonneg _
    change B v v ≤ sqLen B (g ∘ c') i + _ at h4
    nlinarith [hsq (hm i)]

/-- The reduction theorem for the group `GL_n(ℤ)`, acting on frames by change of basis: every
frame is moved into the Siegel set by some `g`. -/
theorem exists_equiv_isSiegel {t u : K} (hu : 1 ≤ 2 * u) (ht : 4 ≤ 3 * t) {b : Fin n → V}
    (hb : LinearIndependent K b) :
    ∃ g : (Fin n → ℤ) ≃ₗ[ℤ] (Fin n → ℤ),
      IsSiegel B t u fun i => ∑ j, g (Pi.single i 1) j • b j := by
  have h1 : Fintype.linearCombination ℤ b ∘ Pi.basisFun ℤ (Fin n) = b := by
    funext i; simp [Fintype.linearCombination_apply, Pi.single_apply]
  obtain ⟨c, hc⟩ := exists_basis_isSiegel hB hu ht (Fintype.linearCombination ℤ b)
    (Pi.basisFun ℤ (Fin n)) (h1.symm ▸ hb)
  refine ⟨(Pi.basisFun ℤ (Fin n)).equiv c (Equiv.refl _), ?_⟩
  convert hc using 2 with i
  rw [Function.comp_apply, Fintype.linearCombination_apply]
  have h2 : (Pi.basisFun ℤ (Fin n)).equiv c (Equiv.refl _) (Pi.single i 1) = c i := by
    rw [← Pi.basisFun_apply, Module.Basis.equiv_apply, Equiv.refl_apply]
  rw [h2]

end LatticeReduction
