import BraidKnotOctonion.MixedTensor.Summand
import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.SkewHowe.Factors
import BraidKnotOctonion.QuantumGLHWSpechtId
import BraidKnotOctonion.QuantumGLNotRootOfUnity
import BraidKnotOctonion.QuantumGLHighestWeight
import BraidKnotOctonion.PowerSumHooks

/-!
# Traces on a summand of a tensor power

Let `S` be a direct summand of `V^{⊗(M+1)}`, `V = K^d`, as a representation of `U_q(gl_d)` in coordinates (`URep`),
`T` an operator that commutes with it, and `D_h` the diagonal operator of the torus element `h`.

* `hw S μ`: the highest-weight vectors of weight `μ`; `T` preserves this space (`hwEnd`).
* `trace_eq_sum`: `tr(D_h T) = ∑_μ tr(T | hw S μ) s_μ(h)`, the sum over the dominant weights `μ` of size `M + 1`.

By quantum Schur–Weyl duality the operator `T`, extended by `0`, is the operator of an element of the Hecke algebra
`H_{M+1}(q)`. For these the formula is Ram's (`HeckeTensorFrobenius.trace_diag_eq`), and the character of a shape is the
trace on the highest-weight space of its weight (`hwCharStatement_all`).

The base ring is a field of characteristic `0` and `q ≠ 0` is not a root of unity, as in these two results.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.SchurWeyl
open GenericParameter JimboGL QOU.SchurWeyl.HeckeFrobenius QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur

variable {R : Type*} [CommRing R] {d : ℕ} {A B : Type*}

/-! ## Highest-weight vectors -/

/-- The highest-weight vectors of weight `μ`. -/
def hw (S : URep R d A) (μ : Fin d → ℕ) : Submodule R (A → R) where
  carrier := {v | (∀ h a, S.wt h a * v a = (∏ x, h x ^ μ x) * v a) ∧ ∀ i j : Fin d, (j : ℕ) = i + 1 → S.up i j v = 0}
  add_mem' {v w} hv hw := ⟨fun h a => by rw [Pi.add_apply, mul_add, hv.1, hw.1, mul_add], fun i j hij => by
    rw [map_add, hv.2 i j hij, hw.2 i j hij, add_zero]⟩
  zero_mem' := ⟨fun h a => by rw [Pi.zero_apply, mul_zero, mul_zero], fun _ _ _ => map_zero _⟩
  smul_mem' c v hv := ⟨fun h a => by
    rw [Pi.smul_apply, smul_eq_mul]; linear_combination c * hv.1 h a, fun i j hij => by
    rw [map_smul, hv.2 i j hij, smul_zero]⟩

theorem IsHom.map_hw {S : URep R d A} {T : URep R d B} {f : (A → R) →ₗ[R] (B → R)} (hf : IsHom S T f) {μ : Fin d → ℕ}
    {v : A → R} (hv : v ∈ hw S μ) : f v ∈ hw T μ := by
  refine ⟨fun h b => ?_, fun i j hij => by rw [← hf.up i j hij, hv.2 i j hij, map_zero]⟩
  have h1 := congrFun (hf.wt h v) b
  rw [show (fun a => S.wt h a * v a) = (∏ x, h x ^ μ x) • v from funext fun a => hv.1 h a, map_smul] at h1
  exact h1.symm

/-- A homomorphism on the highest-weight vectors. -/
def IsHom.hwMap {S : URep R d A} {T : URep R d B} {f : (A → R) →ₗ[R] (B → R)} (hf : IsHom S T f) (μ : Fin d → ℕ) :
    hw S μ →ₗ[R] hw T μ := f.restrict fun _ hv => hf.map_hw hv

/-- The operators that commute with the representation. -/
def com (S : URep R d A) : Subalgebra R (Module.End R (A → R)) where
  carrier := {T | IsHom S S T}
  mul_mem' hT hT' := hT.comp hT'
  algebraMap_mem' c := ⟨fun i j _ v => (map_smul (S.up i j) c v).symm, fun i j _ v => (map_smul (S.dn i j) c v).symm,
    fun h v => funext fun a => by
      change c * (S.wt h a * v a) = S.wt h a * (c * v a); ring⟩
  add_mem' {T T'} hT hT' := ⟨fun i j hij v => by
      rw [LinearMap.add_apply, LinearMap.add_apply, hT.up i j hij, hT'.up i j hij, map_add],
    fun i j hij v => by rw [LinearMap.add_apply, LinearMap.add_apply, hT.dn i j hij, hT'.dn i j hij, map_add],
    fun h v => by
      rw [LinearMap.add_apply, hT.wt, hT'.wt]
      exact funext fun a => (mul_add _ _ _).symm⟩

/-- The action on the highest-weight vectors. -/
def hwEnd (S : URep R d A) (μ : Fin d → ℕ) : com S →ₐ[R] Module.End R (hw S μ) where
  toFun T := IsHom.hwMap T.2 μ
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

theorem hwEnd_apply (S : URep R d A) (μ : Fin d → ℕ) (T : com S) (v : hw S μ) :
    (hwEnd S μ T v : A → R) = T.1 v := rfl

/-- The diagonal operator of a torus element. -/
def diag (S : URep R d A) (h : Fin d → R) : Module.End R (A → R) where
  toFun v a := S.wt h a * v a
  map_add' v w := funext fun a => mul_add _ _ _
  map_smul' c v := funext fun a => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- The dominant weights of size `n`: `μ 0 ≤ μ 1 ≤ ⋯`. -/
def domWeights (d n : ℕ) : Finset (Fin d → ℕ) :=
  (piAntidiag univ n).filter fun μ => ∀ i j : Fin d, (j : ℕ) = i + 1 → μ i ≤ μ j

theorem mem_domWeights {n : ℕ} {μ : Fin d → ℕ} : μ ∈ domWeights d n ↔ ∑ x, μ x = n ∧ IsDom μ := by
  rw [domWeights, mem_filter, mem_piAntidiag]
  exact and_congr_left fun _ => and_iff_left fun _ _ => mem_univ _

/-! ## The tensor power -/

section Field

variable {K : Type*} [Field K] {q : K} (hq : q ≠ 0) (hgen : GenericParameter.NotRootOfUnity q) (M : ℕ)

include hq hgen in
/-- For the tensor power these are the highest-weight spaces of `QuantumGLWeights`. -/
theorem hw_word (μ : Fin d → ℕ) : hw (word q q⁻¹ (M + 1)) μ = hwSpace q M μ := by
  rw [← hwSpaceOf_inv_eq]
  ext v
  refine and_congr ?_ Iff.rfl
  constructor
  · intro h
    funext a
    rw [weightEnd_apply]
    split_ifs with ha
    · rfl
    · by_contra hv
      refine ha (funext fun x => ?_)
      have h1 := mul_right_cancel₀ (Ne.symm hv) (h (fun y => if y = x then q else 1) a)
      change ∏ k, (fun y => if y = x then q else (1 : K)) (a k) = _ at h1
      rw [prod_eq_prod_pow_content (fun y => if y = x then q else (1 : K)) a] at h1
      simp only [ite_pow, one_pow, prod_ite_eq', mem_univ, if_true] at h1
      exact GenericParameter.pow_left_injective hq hgen h1
  · intro h h' a
    rw [← h, weightEnd_apply]
    split_ifs with ha
    · change (∏ k, h' (a k)) * _ = _
      rw [prod_eq_prod_pow_content, ha]
    · rw [mul_zero, mul_zero]

theorem character_congr {qi : K} (hqi : q * qi = 1) (hg : GenericUnits q) {P Q : YoungDiagram}
    (hP : P.cells.card = M + 1) (hQ : Q.cells.card = M + 1) (h : P = Q) (y : Hecke K q qi M) :
    character qi hqi hg M hP y = character qi hqi hg M hQ y := by
  subst h; rfl

theorem rowWeight_rowDiagram {μ : Fin d → ℕ} (hμ : IsDom μ) : rowWeight d (rowDiagram μ hμ) = μ :=
  rowDiagram_injective (isDom_rowWeight _ _) hμ (rowDiagram_rowWeight (colLen_rowDiagram_le μ hμ))

variable [CharZero K] [NeZero d]

include hgen in
/-- Ram's formula, with the highest-weight spaces in place of the shapes. -/
theorem trace_word (h : Fin d → K) (a : Hecke K q q⁻¹ M) :
    LinearMap.trace K _ (cartanEnd h * rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) M a) =
      ∑ μ ∈ domWeights d (M + 1), hwTrace q hq M μ a * schur d μ h := by
  have hg := GenericParameter.notRootOfUnity_iff_genericUnits.mp hgen
  rw [QOU.SkewHowe.rhoGL_eq_jimboEnd, QOU.SkewHowe.cartanEnd_eq_diagOp]
  refine (HeckeTensorFrobenius.trace_diag_eq (mul_inv_cancel₀ hq) hg h a).trans ?_
  rw [← sum_filter_add_sum_filter_not univ
    (fun lam : Nat.Partition (M + 1) => (partitionShape lam).rowLen d = 0)]
  rw [sum_eq_zero (s := univ.filter fun lam : Nat.Partition (M + 1) => ¬ (partitionShape lam).rowLen d = 0) fun lam hl => by
    rw [bsum_eq_ite, if_neg (mem_filter.1 hl).2, mul_zero], add_zero]
  have hcol : ∀ D : YoungDiagram, D.rowLen d = 0 → D.colLen 0 ≤ d := fun D hD => by
    by_contra hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 hc))
    omega
  refine sum_nbij (fun lam => rowWeight d (partitionShape lam)) (fun lam hl => ?_) (fun lam hl lam' hl' he => ?_)
    (fun μ hμ => ?_) fun lam hl => ?_
  · have h1 := hcol _ (mem_filter.1 hl).2
    refine mem_domWeights.2 ⟨?_, isDom_rowWeight _ _⟩
    rw [← card_rowDiagram _ (isDom_rowWeight _ _), rowDiagram_rowWeight h1, partitionShape_card_succ]
  · have h1 := hcol _ (mem_filter.1 hl).2
    have h2 := hcol _ (mem_filter.1 hl').2
    refine partitionShape_injective ?_
    rw [← rowDiagram_rowWeight h1, ← rowDiagram_rowWeight h2]
    simp only at he
    simp only [he]
  · obtain ⟨hs, hd⟩ := mem_domWeights.1 hμ
    refine ⟨(toRowCap M μ hd hs).1, mem_filter.2 ⟨mem_univ _, ?_⟩, ?_⟩
    · rw [partitionShape_toRowCap]
      by_contra hc
      have h1 := YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero hc))
      exact absurd h1 (not_lt.2 (colLen_rowDiagram_le μ hd))
    · simp only [partitionShape_toRowCap, rowWeight_rowDiagram]
  · have h1 := hcol _ (mem_filter.1 hl).2
    have hs : ∑ y, rowWeight d (partitionShape lam) y = M + 1 := by
      rw [← card_rowDiagram _ (isDom_rowWeight _ _), rowDiagram_rowWeight h1, partitionShape_card_succ]
    rw [hwCharStatement_all q hq hgen M _ (isDom_rowWeight _ _) hs, bsum_eq_ite, if_pos (mem_filter.1 hl).2]
    congr 1
    rw [character_congr M (mul_inv_cancel₀ hq) hg (partitionShape_card_succ lam)
      ((card_rowDiagram _ (isDom_rowWeight _ _)).trans hs) (rowDiagram_rowWeight h1).symm, character_eq]
    rfl

/-! ## Summands -/

variable [Finite A] {S : URep K d A} (e : Summand S (word q q⁻¹ (M + 1)))

include hq hgen in
omit [CharZero K] [Finite A] in
/-- By Schur–Weyl duality an operator on the summand comes from the Hecke algebra. -/
theorem exists_hecke (T : com S) :
    ∃ a : Hecke K q q⁻¹ M, rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) M a = e.inc ∘ₗ T.1 ∘ₗ e.prj := by
  have hT : IsHom (word q q⁻¹ (M + 1)) (word q q⁻¹ (M + 1)) (e.inc ∘ₗ T.1 ∘ₗ e.prj) :=
    e.inc_hom.comp (IsHom.comp T.2 e.prj_hom)
  have h1 : e.inc ∘ₗ T.1 ∘ₗ e.prj ∈ commutant (uqGens (d := d) q q⁻¹ M) := by
    rw [commutant_uqGens_eq_cartan q hq hgen]
    rintro X (⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩)
    · exact LinearMap.ext fun v => hT.up i j hij v
    · exact LinearMap.ext fun v => hT.dn i j hij v
    · exact LinearMap.ext fun v => hT.wt c v
  rw [← range_rho_eq_commutant_notRoot q hq hgen] at h1
  exact h1

omit [CharZero K] [NeZero d] [Finite A] in
theorem hwTrace_eq (T : com S) {a : Hecke K q q⁻¹ M}
    (ha : rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) M a = e.inc ∘ₗ T.1 ∘ₗ e.prj)
    (hw1 : ∀ μ : Fin d → ℕ, hw (word q q⁻¹ (M + 1)) μ = hwSpace q M μ) (μ : Fin d → ℕ) :
    hwTrace q hq M μ a = LinearMap.trace K _ (hwEnd S μ T) := by
  let i : hw S μ →ₗ[K] hwSpace q M μ := e.inc.restrict fun v hv => hw1 μ ▸ e.inc_hom.map_hw hv
  let p : hwSpace q M μ →ₗ[K] hw S μ := e.prj.restrict fun v hv => e.prj_hom.map_hw (by rw [hw1]; exact hv)
  have hpi : p ∘ₗ i = LinearMap.id := LinearMap.ext fun v => Subtype.ext (e.prj_inc v)
  have h1 : hwAct q hq M μ a = i ∘ₗ hwEnd S μ T ∘ₗ p := LinearMap.ext fun v => Subtype.ext <| by
    change (jimbo d q hq M a).mulVec v = e.inc (T.1 (e.prj v))
    have := LinearMap.congr_fun ha (v : Tensor K d (M + 1))
    rw [rhoGL_inv_eq q hq M a] at this
    exact this
  have : Module.Finite K (hw S μ) := Module.Finite.of_injective i
    (Function.LeftInverse.injective (g := p) fun v => LinearMap.congr_fun hpi v)
  rw [hwTrace_eq_trace_hwAct]
  refine (congrArg _ h1).trans ?_
  rw [← LinearMap.comp_assoc, LinearMap.trace_comp_comm', ← LinearMap.comp_assoc, hpi, LinearMap.id_comp]

include hq hgen e in
/-- **The trace formula**: `tr(D_h T) = ∑_μ tr(T | hw S μ) s_μ(h)`. -/
theorem trace_eq_sum (T : com S) (h : Fin d → K) :
    LinearMap.trace K _ (diag S h * T.1) =
      ∑ μ ∈ domWeights d (M + 1), LinearMap.trace K _ (hwEnd S μ T) * schur d μ h := by
  obtain ⟨a, ha⟩ := exists_hecke hq hgen M e T
  have := Module.Finite.pi (R := K) (M := fun _ : A => K)
  have h1 : cartanEnd h * rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) M a = e.inc ∘ₗ (diag S h * T.1) ∘ₗ e.prj := by
    rw [ha]
    exact LinearMap.ext fun v => (e.inc_hom.wt h (T.1 (e.prj v))).symm
  have h2 : e.prj ∘ₗ e.inc = LinearMap.id := LinearMap.ext e.prj_inc
  rw [← LinearMap.id_comp (diag S h * T.1), ← h2, LinearMap.comp_assoc, LinearMap.trace_comp_comm',
    LinearMap.comp_assoc, ← h1, trace_word hq hgen M h a]
  exact sum_congr rfl fun μ _ => by rw [hwTrace_eq hq M e T ha (hw_word hq hgen M) μ]

omit [CharZero K] [NeZero d] [Finite A] in
theorem trace_eq_sum_zero {S : URep K d A} (e : Summand S (word q q⁻¹ 0)) (T : com S) (h : Fin d → K) :
    LinearMap.trace K _ (diag S h * T.1) =
      ∑ μ ∈ domWeights d 0, LinearMap.trace K _ (hwEnd S μ T) * schur d μ h := by
  have hinj : Function.Injective e.inc := Function.LeftInverse.injective e.prj_inc
  have h1 : ∀ (h : Fin d → K) v, (fun a => S.wt h a * v a) = v := fun h v => hinj <| by
    rw [e.inc_hom.wt]
    funext a
    change (∏ k : Fin 0, h (a k)) * _ = _
    rw [Fin.prod_univ_zero, one_mul]
  have h2 : diag S h = 1 := LinearMap.ext fun v => h1 h v
  have h3 : hw S 0 = ⊤ := by
    refine eq_top_iff.2 fun v _ => ⟨fun h a => ?_, fun i j hij => hinj ?_⟩
    · simp only [Pi.zero_apply, pow_zero, prod_const_one, one_mul]
      exact congrFun (h1 h v) a
    · rw [e.inc_hom.up i j hij, map_zero]
      change endOf K d 0 (raiseOp q q⁻¹ i j) _ = 0
      rw [endOf_raiseOp_zero, LinearMap.zero_apply]
  have h4 : domWeights d 0 = {0} := by
    ext μ
    rw [mem_domWeights, mem_singleton]
    exact ⟨fun h => funext fun x => (sum_eq_zero_iff.1 h.1) x (mem_univ x), fun h => by
      subst h; exact ⟨by simp, fun _ _ _ => le_rfl⟩⟩
  have h5 : LinearMap.trace K _ (hwEnd S 0 T) = LinearMap.trace K _ T.1 := by
    let i : hw S 0 ≃ₗ[K] (A → K) := (LinearEquiv.ofEq _ _ h3).trans Submodule.topEquiv
    rw [← LinearMap.trace_conj' (hwEnd S 0 T) i]
    exact congrArg _ (LinearMap.ext fun v => rfl)
  rw [h2, one_mul, h4, sum_singleton, h5, show schur d 0 h = 1 from PowerSumHooks.schur_zero_eq_one d h, mul_one]

include hq hgen in
/-- **The trace formula** on a summand of any tensor power. -/
theorem trace_eq_sum' : ∀ (N : ℕ) (_ : Summand S (word q q⁻¹ N)) (T : com S) (h : Fin d → K),
    LinearMap.trace K _ (diag S h * T.1) =
      ∑ μ ∈ domWeights d N, LinearMap.trace K _ (hwEnd S μ T) * schur d μ h
  | 0, e, T, h => trace_eq_sum_zero e T h
  | M + 1, e, T, h => trace_eq_sum hq hgen M e T h

end Field

end QOU.SchurWeyl.MixedTensor
