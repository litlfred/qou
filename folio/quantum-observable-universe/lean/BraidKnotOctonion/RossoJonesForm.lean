import BraidKnotOctonion.AlphaShiftTorus.FullTwistValuation
import BraidKnotOctonion.CoCasimirDimQTraces
import BraidKnotOctonion.MarkovTraceEveryStrandCount
import BraidKnotOctonion.RossoJonesMiddle
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution
import HeckeTemperleyLieb.SeminormalCharBranching
import HeckeTemperleyLieb.MurphyProductTwist

set_option autoImplicit false

/-!
# The canonical bilinear form on the representation ring of `H_r(q)`

The Markov trace on the Hecke tower at `z = q³/(q²+1)` is `[2]^{−r} Σ_λ d_λ(q) χ_λ`, where
`d_λ(q) = ∏ [2 + c]/[h]` is the `U_q(sl₂)` dimension. This file proves that, and the statements
that follow from it for every number of strands `r = n + 1`:

* `weight_eq_qDim`: the Ocneanu weight of a block is `d_λ/[2]^r`. The hook lengths and the numbers
  `i + j + 1` have the same sum over a diagram, which cancels the leftover powers of `q`.
* `IsMinimalIdempotent.markov`, `rjForm_cls`, `rjForm_radical`: the form on classes, its value on
  minimal idempotents, and its radical.
* `diagonal_not_unique`: diagonality and the value at `1` leave the form undetermined.
* `torus_trace`, `hook_sum`, `torus_jones`: the Rosso–Jones formula for `γ^s`, `gcd(r, s) = 1`, as
  the signed sum over hooks, in closed form, and as the Jones polynomial of the torus knot.
* `canonical_bilinear_form`: all of the above in one statement.

LaTeX label: `prop:rj-canonical-inner-product`
-/

namespace QOU.SchurWeyl.RossoJonesForm

open Finset QOU.SchurWeyl QOU.QBeta.WenzlWeight QOU.Mathlib Hecke
open QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeInclusion
open QOU.IwahoriHecke.JonesNormalForm

variable {K : Type*} [Field K]

/-- `[m]_q = (q^m − q^{−m})/(q − q⁻¹)`, for an integer `m`. -/
def qNum (q : K) (m : ℤ) : K := (q ^ m - q ^ (-m)) / (q - q⁻¹)

/-- **The `U_q(sl₂)` dimension** `d_λ(q) = ∏_{x ∈ λ} [2 + c(x)]_q/[h(x)]_q`. -/
def qDim (q : K) (μ : YoungDiagram) : K :=
  ∏ x ∈ μ.cells, qNum q (2 + content x) / qNum q (hook μ x)

theorem sub_inv_ne_zero {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    q - q⁻¹ ≠ 0 := by
  intro h
  refine hq2 2 (by norm_num) ?_
  have := sub_eq_zero.mp h
  rw [sq]; nth_rw 2 [this]; exact mul_inv_cancel₀ hq0

theorem add_inv_ne_zero {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) :
    q + q⁻¹ ≠ 0 := by
  intro h
  refine GenericParameter.sq_add_one_ne_zero hq2 ?_
  have : q * (q + q⁻¹) = q ^ 2 + 1 := by rw [mul_add, mul_inv_cancel₀ hq0, sq]
  rw [← this, h, mul_zero]

/-- **The block weight**: `[2]_q^{|λ|} w_λ = d_λ(q)` at `z = q³/(q²+1)`. -/
theorem weight_eq_qDim {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (μ : YoungDiagram) :
    (q + q⁻¹) ^ μ.cells.card * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) μ = qDim q μ := by
  have h21 := GenericParameter.sq_add_one_ne_zero hq2
  have hs := sub_inv_ne_zero hq0 hq2
  have hexp : ∏ c ∈ μ.cells, (q ^ ((c.1 : ℤ) + c.2 + 1 - hook μ c)) = 1 := by
    have hz : ∀ (s : Finset (ℕ × ℕ)) (f : ℕ × ℕ → ℤ), ∏ c ∈ s, q ^ f c = q ^ ∑ c ∈ s, f c := by
      intro s f
      induction s using Finset.cons_induction with
      | empty => simp
      | cons a s ha ih => rw [prod_cons, sum_cons, zpow_add₀ hq0, ih]
    rw [hz, sum_sub_distrib]
    have h := WindowInvolution.sum_hookLength μ
    rw [sum_congr rfl fun c hc => hookLength_eq_hook hc] at h
    have h' : (∑ c ∈ μ.cells, (hook μ c : ℤ)) = ∑ c ∈ μ.cells, ((c.1 : ℤ) + c.2 + 1) := by
      exact_mod_cast h
    rw [h', sub_self, zpow_zero]
  rw [ocneanuWeight_eq_div, ← prod_div_distrib, ← prod_const, ← prod_mul_distrib, qDim]
  refine Eq.trans ?_ (mul_one _)
  refine Eq.trans ?_ (congrArg _ hexp)
  rw [← prod_mul_distrib]
  refine prod_congr rfl fun c hc => ?_
  obtain ⟨i, j⟩ := c
  rw [hookLength_eq_hook hc]
  set h := hook μ (i, j)
  have hh : 0 < h := one_le_hook hc
  have hd : q ^ (2 * h) - 1 ≠ 0 := sub_ne_zero.mpr (hq2 _ (by omega))
  have hh' : q ^ (h : ℤ) - q ^ (-(h : ℤ)) ≠ 0 := by
    intro h0
    apply hd
    have : q ^ (h : ℤ) * (q ^ (h : ℤ) - q ^ (-(h : ℤ))) = q ^ (2 * h) - 1 := by
      rw [mul_sub, ← zpow_add₀ hq0, ← zpow_add₀ hq0, add_neg_cancel, zpow_zero, ← two_mul]
      norm_cast
    rw [← this, h0, mul_zero]
  have hnum := ocneanuNumFactor_conventionD q h21.isUnit i j
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hnum
  rw [hnum]
  have e1 : (q ^ (2 * j + 4) - q ^ (2 * i) : K) =
      q ^ ((i : ℤ) + j + 2) * (q ^ (2 + content (i, j)) - q ^ (-(2 + content (i, j)))) := by
    rw [mul_sub, ← zpow_add₀ hq0, ← zpow_add₀ hq0, ← zpow_natCast, ← zpow_natCast]
    congr 2 <;> (simp only [content]; push_cast; ring)
  have e2 : (q ^ (2 * h) - 1 : K) = q ^ (h : ℤ) * (q ^ (h : ℤ) - q ^ (-(h : ℤ))) := by
    rw [mul_sub, ← zpow_add₀ hq0, ← zpow_add₀ hq0, add_neg_cancel, zpow_zero, ← two_mul]
    norm_cast
  have e3 : q + q⁻¹ = (q ^ 2 + 1) * q⁻¹ := by
    rw [add_mul, sq, mul_assoc, mul_inv_cancel₀ hq0, mul_one, one_mul]
  have e4 : q ^ ((i : ℤ) + j + 1 - h) = q ^ ((i : ℤ) + j + 2) * q⁻¹ * (q ^ (h : ℤ))⁻¹ := by
    rw [← zpow_neg_one, ← zpow_neg, ← zpow_add₀ hq0, ← zpow_add₀ hq0]; congr 1; ring
  have hqh : q ^ (h : ℤ) ≠ 0 := zpow_ne_zero _ hq0
  rw [e1, e2, e3, e4, qNum, qNum]
  generalize q ^ (2 + content (i, j)) - q ^ (-(2 + content (i, j))) = A
  generalize q ^ (h : ℤ) - q ^ (-(h : ℤ)) = B at hh' ⊢
  rw [div_div_div_cancel_right₀ hs]
  simp only [div_eq_mul_inv, mul_inv]
  have h1 := mul_inv_cancel₀ h21
  generalize (q ^ 2 + 1)⁻¹ = v at h1 ⊢
  linear_combination (q⁻¹ * q ^ ((i : ℤ) + j + 2) * A * (q ^ (h : ℤ))⁻¹ * B⁻¹) * h1

/-- `d_λ = 0` exactly when `λ` has more than two rows. -/
theorem qDim_eq_zero_iff {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (μ : YoungDiagram) : qDim q μ = 0 ↔ 2 < μ.colLen 0 := by
  have hiff := ocneanuWeight_conventionD_eq_zero_iff q hq0.isUnit
    (GenericParameter.sq_add_one_ne_zero hq2).isUnit
    (fun k hk => by rw [QOU.QInteger.ringZpow_eq_zpow]; exact gen_of_notRootOfUnity hq2 k hk)
    (fun i hi => (sub_ne_zero.mpr (by
      intro hc; rw [← pow_mul] at hc; exact hq2 (2 * i) (by omega) hc.symm)).isUnit) μ
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hiff
  rw [← weight_eq_qDim hq0 hq2, mul_eq_zero, or_iff_right
    (pow_ne_zero _ (add_inv_ne_zero hq0 hq2)), hiff]

/-- `d_{(m,k)} = [m − k + 1]`. -/
theorem qDim_twoRow {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {m k : ℕ}
    (h : k ≤ m) : qDim q (twoRow m k h) = qNum q (m - k + 1) := by
  have h1 := SpinSector.ocneanuWeight_twoRow_conventionD q hq0.isUnit
    (GenericParameter.sq_add_one_ne_zero hq2).isUnit (fun i hi => (sub_ne_zero.mpr (by
      intro hc; rw [← pow_mul] at hc; exact hq2 (2 * i) (by omega) hc.symm)).isUnit) h
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h1
  rw [← weight_eq_qDim hq0 hq2, card_twoRow, qNum, eq_div_iff (sub_inv_ne_zero hq0 hq2)]
  have e : ((m : ℤ) - k + 1) = ((m - k + 1 : ℕ) : ℤ) := by push_cast [Nat.cast_sub h]; ring
  rw [e, zpow_neg, zpow_natCast, ← inv_pow, ← h1]; ring

/-! ### The Markov trace, block by block -/

section Blocks

open QOU.MassTheory.CoCasimirHecke QOU.MassTheory.CoCasimirSurviving
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- The irreducible character `χ_λ` of `H_{n+1}(q)`, the trace of the seminormal module. -/
noncomputable def char (lam : Nat.Partition (n + 1)) (x : Hecke K q q⁻¹ n) : K :=
  LinearMap.trace K _ (SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam) x)

/-- `d_λ(q)` for a partition `λ ⊢ n + 1`. -/
def dimQ (lam : Nat.Partition (n + 1)) : K := qDim q (partitionShape lam)

theorem two_pow_mul_wD (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (lam : Nat.Partition (n + 1)) : (q + q⁻¹) ^ (n + 1) * wD q n lam = dimQ q n lam := by
  have h := weight_eq_qDim hq0 hq2 (partitionShape lam)
  rwa [partitionShape_card_succ] at h

/-- `[2]^r tr_M(x) = Σ_{λ ⊢ r} d_λ(q) χ_λ(x)`. -/
theorem markov_eq_sum_char (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1)))
    (x : Hecke K q q⁻¹ n) :
    (q + q⁻¹) ^ (n + 1) * T.tr n x = ∑ lam, dimQ q n lam * char q hq0 hq2 n lam x := by
  rw [markov_eq_tr q hq0 hq2 n (GenericParameter.sq_add_one_ne_zero hq2)
    (gen_of_notRootOfUnity hq2) T]
  unfold tr
  rw [mul_sum]
  refine sum_congr rfl fun lam _ => ?_
  rw [← mul_assoc, two_pow_mul_wD q n hq0 hq2, Ψ_apply, char,
    SeminormalRep.seminormalRepEnd, SeminormalRep.trace_seminormalRepEnd]
  exact congrArg _ (trace_reindex_self _ _)

/-- A weighted seminormal trace, as a sum over partitions. -/
theorem wtraceW_eq_sum_char (w : YoungDiagram → K) (x : Hecke K q q⁻¹ n) :
    SeminormalRep.wtraceW q hq0 hq2 w n x
      = ∑ lam, w (partitionShape lam) * char q hq0 hq2 n lam x := by
  rw [← tr_Ψ_weight]
  unfold tr
  refine sum_congr rfl fun lam _ => ?_
  rw [Ψ_apply, char, SeminormalRep.seminormalRepEnd, SeminormalRep.trace_seminormalRepEnd]
  exact congrArg _ (trace_reindex_self _ _)

/-- `P` is a minimal idempotent of the block `λ`: idempotent, zero in every other block, and of
rank one in the block `λ`. -/
structure IsMinimalIdempotent (lam : Nat.Partition (n + 1)) (P : Hecke K q q⁻¹ n) : Prop where
  idem : P * P = P
  other : ∀ ν : Nat.Partition (n + 1), ν ≠ lam →
    SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ ν) P = 0
  rank_one : Module.finrank K (LinearMap.range
    (SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam) P)) = 1

/-- The trace of an idempotent in a block is its rank there. -/
theorem char_idempotent {P : Hecke K q q⁻¹ n} (hP : P * P = P) (lam : Nat.Partition (n + 1)) :
    char q hq0 hq2 n lam P = Module.finrank K (LinearMap.range
      (SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam) P)) :=
  (LinearMap.IsIdempotentElem.isProj_range _
    (show IsIdempotentElem _ by rw [IsIdempotentElem, ← map_mul, hP])).trace

variable {q hq0 hq2 n}

/-- Minimal idempotents of different blocks multiply to zero. -/
theorem IsMinimalIdempotent.mul_eq_zero {lam mu : Nat.Partition (n + 1)} {P Q : Hecke K q q⁻¹ n}
    (hP : IsMinimalIdempotent q hq0 hq2 n lam P) (hQ : IsMinimalIdempotent q hq0 hq2 n mu Q)
    (hne : lam ≠ mu) : P * Q = 0 := by
  apply (Ψ q hq0 hq2 n).injective
  rw [map_zero]
  funext ν
  have hz : SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ ν) (P * Q) = 0 := by
    rw [map_mul]
    by_cases h : ν = lam
    · rw [hQ.other ν (h ▸ hne), mul_zero]
    · rw [hP.other ν h, zero_mul]
  have hz' : SeminormalRep.seminormalRep q hq0 hq2 n (partitionShape_card_succ ν) (P * Q) = 0 :=
    LinearMap.toMatrixAlgEquiv'.symm.injective (hz.trans (map_zero _).symm)
  rw [Ψ_apply, hz']; rfl

theorem IsMinimalIdempotent.char_eq [DecidableEq (Nat.Partition (n + 1))]
    {lam : Nat.Partition (n + 1)} {P : Hecke K q q⁻¹ n}
    (hP : IsMinimalIdempotent q hq0 hq2 n lam P) (ν : Nat.Partition (n + 1)) :
    char q hq0 hq2 n ν P = if ν = lam then 1 else 0 := by
  split_ifs with h
  · subst h
    rw [char_idempotent q hq0 hq2 n hP.idem, hP.rank_one, Nat.cast_one]
  · rw [char, hP.other ν h, map_zero]

/-- `[2]^r tr_M(p_λ) = d_λ(q)`: the block weight is `w_λ = d_λ(q)/[2]^r`. -/
theorem IsMinimalIdempotent.markov {lam : Nat.Partition (n + 1)} {P : Hecke K q q⁻¹ n}
    (hP : IsMinimalIdempotent q hq0 hq2 n lam P)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) :
    (q + q⁻¹) ^ (n + 1) * T.tr n P = dimQ q n lam := by
  rw [markov_eq_sum_char q hq0 hq2 n T]
  simp [hP.char_eq]

variable (q hq0 hq2 n)

/-- Every block has a minimal idempotent. -/
theorem exists_isMinimalIdempotent [CharZero K] (lam : Nat.Partition (n + 1)) :
    ∃ P, IsMinimalIdempotent q hq0 hq2 n lam P := by
  obtain ⟨t⟩ : Nonempty (StandardYoungTableau (partitionShape lam)) := inferInstance
  have hpos : 0 < dim n lam := Fintype.card_pos
  let P := primIdem q hq0 hq2 n lam ⟨0, hpos⟩
  have hP : P * P = P := primIdem_mul_self q hq0 hq2 n lam _
  have hc : ∀ w : YoungDiagram → K,
      ∑ ν, w (partitionShape ν) * char q hq0 hq2 n ν P = w (partitionShape lam) := fun w => by
    rw [← wtraceW_eq_sum_char]; exact wtraceW_primIdem q hq0 hq2 n w lam _
  have hchar : ∀ ν, char q hq0 hq2 n ν P
      = if partitionShape lam = partitionShape ν then 1 else 0 := fun ν => by
    have h := hc fun μ => if μ = partitionShape ν then 1 else 0
    rw [sum_eq_single ν (fun b _ hb => by
      rw [if_neg fun h => hb (QOU.Mathlib.partitionShape_injective h), zero_mul])
      (fun h => absurd (mem_univ _) h), if_pos rfl, one_mul] at h
    exact h
  refine ⟨P, hP, fun ν hν => ?_, ?_⟩
  · have h := hchar ν
    rw [if_neg fun h => hν (QOU.Mathlib.partitionShape_injective h).symm,
      char_idempotent q hq0 hq2 n hP, Nat.cast_eq_zero, Submodule.finrank_eq_zero] at h
    exact LinearMap.range_eq_bot.mp h
  · have h := hchar lam
    rw [if_pos rfl, char_idempotent q hq0 hq2 n hP] at h
    exact_mod_cast h

/-! ### The bilinear form on the representation ring -/

/-- The representation ring `R(H_{n+1}(q)) = ⊕_{λ ⊢ n+1} ℤ·[λ]`, as an abelian group. -/
abbrev RepGroup (n : ℕ) : Type := Nat.Partition (n + 1) → ℤ

/-- The class `[λ]`. -/
def cls (lam : Nat.Partition (n + 1)) : RepGroup n := fun μ => if μ = lam then 1 else 0

/-- The Rosso–Jones form, the biadditive form with `⟨[λ],[μ]⟩ = d_λ(q) δ_{λμ}`. -/
noncomputable def rjForm (x y : RepGroup n) : K := ∑ lam, dimQ q n lam * (x lam * y lam)

theorem rjForm_cls (lam mu : Nat.Partition (n + 1)) :
    rjForm q n (cls n lam) (cls n mu) = if lam = mu then dimQ q n lam else 0 := by
  unfold rjForm cls
  rw [sum_eq_single lam]
  · by_cases h : lam = mu <;> simp [h]
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (mem_univ _) h

theorem rjForm_add_left (x x' y : RepGroup n) :
    rjForm q n (x + x') y = rjForm q n x y + rjForm q n x' y := by
  unfold rjForm; rw [← sum_add_distrib]
  exact sum_congr rfl fun _ _ => by rw [Pi.add_apply]; push_cast; ring

theorem rjForm_comm (x y : RepGroup n) : rjForm q n x y = rjForm q n y x := by
  unfold rjForm; exact sum_congr rfl fun _ _ => by ring

/-- The radical is spanned by the classes with more than two rows. -/
theorem rjForm_radical [CharZero K] (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (x : RepGroup n) : (∀ y, rjForm q n x y = 0) ↔
      ∀ lam, (partitionShape lam).colLen 0 ≤ 2 → x lam = 0 := by
  constructor
  · intro h lam hl
    have h1 := h (cls n lam)
    unfold rjForm cls at h1
    rw [sum_eq_single lam (fun b _ hb => by simp [hb]) (fun h => absurd (mem_univ _) h)] at h1
    simp only [if_true, Int.cast_one, mul_one, mul_eq_zero, Int.cast_eq_zero] at h1
    refine h1.resolve_left fun h2 => ?_
    have := (qDim_eq_zero_iff hq0 hq2 _).mp h2
    omega
  · intro h y
    unfold rjForm
    refine sum_eq_zero fun lam _ => ?_
    rcases Nat.lt_or_ge 2 ((partitionShape lam).colLen 0) with h1 | h1
    · rw [dimQ, (qDim_eq_zero_iff hq0 hq2 _).mpr h1, zero_mul]
    · rw [h lam h1]; simp

/-- **Diagonality does not determine the form.** If two different blocks `λ, μ` have at most two
rows, some other weight family, still zero off the two-row blocks, gives a block trace with the
same value on `1`. -/
theorem diagonal_not_unique [CharZero K] {lam mu : Nat.Partition (n + 1)} (hne : lam ≠ mu)
    (hl : (partitionShape lam).colLen 0 ≤ 2) (hm : (partitionShape mu).colLen 0 ≤ 2) :
    ∃ w : Nat.Partition (n + 1) → K, w ≠ dimQ q n ∧
      (∀ ν, 2 < (partitionShape ν).colLen 0 → w ν = 0) ∧
      ∑ ν, w ν * char q hq0 hq2 n ν 1 = (q + q⁻¹) ^ (n + 1) := by
  have hc : ∀ ν, char q hq0 hq2 n ν 1 = (dim n ν : K) := fun ν => by
    unfold char; rw [map_one, LinearMap.trace_one, Module.finrank_fintype_fun_eq_card]; rfl
  have hpos : ∀ ν, (dim n ν : K) ≠ 0 := fun ν => by
    have : 0 < dim n ν := Fintype.card_pos
    exact_mod_cast this.ne'
  refine ⟨fun ν => dimQ q n ν + (if ν = lam then (dim n mu : K) else 0)
    - (if ν = mu then (dim n lam : K) else 0), fun h => ?_, fun ν hν => ?_, ?_⟩
  · have := congrFun h lam
    simp [hne] at this
    exact hpos mu (by exact_mod_cast this)
  · have h1 : ν ≠ lam := fun h => by subst h; omega
    have h2 : ν ≠ mu := fun h => by subst h; omega
    simp [h1, h2, dimQ, (qDim_eq_zero_iff hq0 hq2 _).mpr hν]
  · let T := SeminormalRep.ocneanuMarkovTrace q hq0 hq2 (GenericParameter.sq_add_one_ne_zero hq2)
      (fun i hi => by rw [← pow_mul]; exact hq2 _ (by omega))
    have h := markov_eq_sum_char q hq0 hq2 n T 1
    rw [T.tr_one, mul_one] at h
    rw [h]
    simp only [hc, add_mul, sub_mul, sum_add_distrib, sum_sub_distrib, ite_mul, zero_mul,
      sum_ite_eq', mem_univ, if_true]
    ring

end Blocks

/-! ### Torus knots -/

section Torus

open QOU.BraidKnot.TorusFullTwist

theorem gamma_eq_cox (q : K) (n : ℕ) : gamma q n = cox (zσ q n) n := by
  have : ∀ k, QOU.SchurWeyl.BraidMonoidTwist.asc (zσ q n) k = cox (zσ q n) k := fun k => by
    induction k with
    | zero => rfl
    | succ k ih => rw [cox, ← ih]; rfl
  exact this n

theorem zσ_family {q : K} (hq0 : q ≠ 0) (n : ℕ) : HeckeFamily n (q - q⁻¹) 1 (zσ q n) where
  quad i hi := by
    rw [zσ, dif_pos hi, one_smul]
    exact (σ_quadratic_qou K q q⁻¹ n (mul_inv_cancel₀ hq0) ⟨i, hi⟩)
  braid i h := zσ_braid q n i h
  comm i j h hj := (zσ_far q n j i (by omega) hj).symm

theorem zσ_markov {q z : K} (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ z) (n k : ℕ) (hk : k < n) :
    ∀ x ∈ Algebra.adjoin K (zσ q n '' Set.Iio k), T.tr n (x * zσ q n k) = z * T.tr n x := by
  intro x hx
  have hset : zσ q n '' Set.Iio k = (σ K q q⁻¹ n) '' {j : Fin n | (j : ℕ) < k} := by
    ext y; constructor
    · rintro ⟨i, hi, rfl⟩
      have hi' : i < k := hi
      exact ⟨⟨i, by omega⟩, hi', by rw [zσ, dif_pos (by omega : i < n)]⟩
    · rintro ⟨j, hj, rfl⟩
      exact ⟨j, hj, by rw [zσ, dif_pos j.isLt]⟩
  rw [hset] at hx
  obtain ⟨y, rfl⟩ := MarkovTraceEveryStrandCount.adjoin_lt_le_range k n hk.le hx
  rw [zσ, dif_pos hk]
  exact MarkovTraceEveryStrandCount.markov_of_family T k n hk y

/-- `Σ_{m<N} q^{2m} = q^{N−1} [N]`. -/
theorem geom_eq_qNum {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (N : ℕ) :
    ∑ m ∈ range N, (q ^ 2) ^ m = q ^ ((N : ℤ) - 1) * qNum q N := by
  have h1 : q ^ 2 ≠ 1 := hq2 2 (by norm_num)
  have h2 : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr h1
  rw [geom_sum_eq h1, qNum, zpow_sub₀ hq0, zpow_one, zpow_neg, zpow_natCast, ← pow_mul, mul_comm 2 N,
    pow_mul]
  have hN : q ^ N * (q ^ N)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ hq0)
  have hs := sub_inv_ne_zero hq0 hq2
  have h3 : q ^ 2 - 1 = (q - q⁻¹) * q := by rw [sub_mul, inv_mul_cancel₀ hq0, sq]
  have h4 := mul_inv_cancel₀ hs
  have h5 := mul_inv_cancel₀ hq0
  rw [div_eq_iff h2, h3]
  simp only [div_eq_mul_inv]
  generalize (q - q⁻¹)⁻¹ = v at h4 ⊢
  generalize (q ^ N)⁻¹ = w at hN ⊢
  linear_combination hN - (q ^ N * (q ^ N - w) * (q * q⁻¹)) * h4 - (q ^ N * (q ^ N - w)) * h5

/-- **Rosso–Jones for every number of strands `r = n + 1`**:
`[2]^r tr_M(γ^s) = [r+1] q^{s(r−1)} − [r−1] q^{s(r−3)}` when `gcd(r, s) = 1`. -/
theorem torus_trace {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {n s : ℕ}
    (hcop : Nat.Coprime (n + 1) s)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) :
    (q + q⁻¹) ^ (n + 1) * T.tr n (gamma q n ^ s)
      = qNum q (n + 2) * q ^ ((s : ℤ) * n) - qNum q n * q ^ ((s : ℤ) * (n - 2)) := by
  have h21 := GenericParameter.sq_add_one_ne_zero hq2
  have h := QOU.Archimedean.RossoJonesGeneral.markov_rossoJones hq0.isUnit h21.isUnit
    (s := zσ q n) (by rw [Ring.inverse_eq_inv]; exact zσ_family hq0 n)
    (T.tr n) (T.tr_one n) (T.tr_cyclic n)
    (by rw [QOU.IwahoriHecke.TensorMarkovModel.zD, Ring.inverse_eq_inv, ← div_eq_mul_inv]
        exact zσ_markov T n) le_rfl s hcop
  rw [← gamma_eq_cox] at h
  have hI : ∑ m ∈ Ioo 0 (n + 1), (q ^ 2) ^ m = q ^ 2 * ∑ m ∈ range n, (q ^ 2) ^ m := by
    rw [mul_sum, show Ioo 0 (n + 1) = (range n).image (· + 1) from ?_,
      sum_image (by intro a _ b _ h; simpa using h)]
    · exact sum_congr rfl fun _ _ => pow_succ' _ _
    · ext a; simp only [mem_Ioo, mem_image, mem_range]
      exact ⟨fun h => ⟨a - 1, by omega, by omega⟩, fun ⟨b, hb, e⟩ => by omega⟩
  rw [hI, geom_eq_qNum hq0 hq2, geom_eq_qNum hq0 hq2] at h
  have e : (q ^ 2 + 1) ^ (n + 1) = q ^ (n + 1) * (q + q⁻¹) ^ (n + 1) := by
    rw [← mul_pow, mul_add, mul_inv_cancel₀ hq0, sq]
  rw [e] at h
  have hz : q ^ ((2 * s : ℕ) : ℤ) * q ^ ((n + 1 : ℕ) : ℤ) ≠ 0 :=
    mul_ne_zero (zpow_ne_zero _ hq0) (zpow_ne_zero _ hq0)
  refine mul_left_cancel₀ hz ?_
  rw [zpow_natCast, zpow_natCast, mul_assoc, ← mul_assoc (q ^ (n + 1)), ← mul_assoc, h, mul_sub]
  simp only [← zpow_natCast]
  have e1 : ∀ a b c d f : ℤ, ∀ X : K, a + b = c + d + f →
      q ^ a * X * q ^ b = q ^ c * q ^ d * (X * q ^ f) := fun a b c d f X h => by
    rw [mul_right_comm, ← zpow_add₀ hq0, h, zpow_add₀ hq0, zpow_add₀ hq0]; ring
  congr 1
  · rw [show (((n + 2 : ℕ) : ℤ)) = (n : ℤ) + 2 by push_cast; ring]
    exact e1 _ _ _ _ _ _ (by push_cast; ring)
  · rw [← mul_assoc, ← zpow_add₀ hq0]
    exact e1 _ _ _ _ _ _ (by push_cast; ring)

/-- The full twist `γ^r` acts on `V_λ` by `q^{2c_λ}`. -/
theorem gamma_pow_act {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {n : ℕ}
    (lam : Nat.Partition (n + 1)) :
    SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam)
        (gamma q n ^ (n + 1))
      = q ^ (2 * ∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, content c) • 1 := by
  have h : SeminormalRep.seminormalRep q hq0 hq2 n (partitionShape_card_succ lam)
      (gamma q n ^ (n + 1))
      = q ^ (2 * ∑ c ∈ (QOU.Mathlib.partitionShape lam).cells, content c) • 1 := by
    rw [map_pow, seminormalRep_gamma_pow, mul_sum]
    rfl
  refine (congrArg LinearMap.toMatrixAlgEquiv'.symm h).trans ?_
  rw [map_smul, map_one]

/-! ### Hooks -/

/-- The hook `(a + 1, 1^b)`. -/
def hookYD (a b : ℕ) : YoungDiagram where
  cells := (range (b + 1) ×ˢ range (a + 1)).filter fun c => c.1 = 0 ∨ c.2 = 0
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ ⟨h1, h2⟩ h
    simp only [coe_filter, mem_product, mem_range, Set.mem_setOf_eq] at h ⊢
    simp only at h1 h2
    omega

theorem mem_hookYD {a b i j : ℕ} :
    (i, j) ∈ hookYD a b ↔ i < b + 1 ∧ j < a + 1 ∧ (i = 0 ∨ j = 0) := by
  rw [← YoungDiagram.mem_cells]; simp [hookYD, and_assoc]

theorem sum_hookYD {A : Type*} [AddCommMonoid A] (a b : ℕ) (f : ℕ × ℕ → A) :
    ∑ c ∈ (hookYD a b).cells, f c
      = ∑ j ∈ range b, f (j + 1, 0) + ∑ k ∈ range (a + 1), f (0, k) := by
  rw [hookYD, sum_filter, sum_product, sum_range_succ']
  congr 1
  · refine sum_congr rfl fun i _ => ?_
    rw [sum_range_succ']; simp

theorem card_hookYD (a b : ℕ) : (hookYD a b).cells.card = a + b + 1 := by
  rw [card_eq_sum_ones, sum_hookYD]; simp; omega

/-- `2 c = a(a+1) − b(b+1)`, which is `r(r − 1 − 2j)` for `r = a + b + 1`, `j = b`. -/
theorem two_mul_content_hookYD (a b : ℕ) :
    2 * ∑ c ∈ (hookYD a b).cells, content c = ((a : ℤ) + b + 1) * (a - b) := by
  have h1 : ∀ m : ℕ, 2 * ∑ k ∈ range m, (k : ℤ) = m * (m - 1) := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring
  rw [sum_hookYD]
  have h2 : ∑ j ∈ range b, content (j + 1, 0) = - ∑ j ∈ range b, (j : ℤ) - b := by
    simp only [content]
    rw [← sum_neg_distrib, show (b : ℤ) = ∑ _j ∈ range b, 1 by simp, ← sum_sub_distrib]
    exact sum_congr rfl fun _ _ => by push_cast; ring
  have h3 : ∑ k ∈ range (a + 1), content (0, k) = ∑ k ∈ range (a + 1), (k : ℤ) :=
    sum_congr rfl fun _ _ => by simp [content]
  rw [h2, h3]
  have h4 := h1 (a + 1)
  push_cast at h4
  linear_combination h4 - h1 b

theorem colLen_hookYD (a b : ℕ) : (hookYD a b).colLen 0 = b + 1 := by
  refine le_antisymm (not_lt.mp fun h => ?_) (YoungDiagram.mem_iff_lt_colLen.mp ?_)
  · have := YoungDiagram.mem_iff_lt_colLen.mpr h
    rw [mem_hookYD] at this; omega
  · rw [mem_hookYD]; omega

theorem hookYD_zero (a : ℕ) : hookYD a 0 = twoRow (a + 1) 0 (Nat.zero_le _) := by
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_hookYD, mem_twoRow]; omega

theorem hookYD_one (a : ℕ) : hookYD a 1 = twoRow (a + 1) 1 (by omega) := by
  ext ⟨i, j⟩
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, mem_hookYD, mem_twoRow]; omega

/-- **The Adams hook sum collapses to its first two terms.** -/
theorem hook_sum {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n s : ℕ) :
    ∑ j ∈ range (n + 1), (-1) ^ j * qDim q (hookYD (n - j) j) * q ^ ((s : ℤ) * (n - 2 * j))
      = qNum q (n + 2) * q ^ ((s : ℤ) * n) - qNum q n * q ^ ((s : ℤ) * (n - 2)) := by
  have h0 : qDim q (hookYD n 0) = qNum q (n + 2) := by
    rw [hookYD_zero, qDim_twoRow hq0 hq2]; congr 1
  rcases n with _ | n
  · simp [h0, qNum]
  · have h1 : qDim q (hookYD n 1) = qNum q ((n + 1 : ℕ) : ℤ) := by
      rw [hookYD_one, qDim_twoRow hq0 hq2]; congr 1; push_cast; ring
    rw [sum_range_succ', sum_range_succ', sum_eq_zero fun j _ => ?_]
    · simp only [Nat.sub_zero, zero_add, pow_zero, pow_one, one_mul, Nat.add_sub_cancel, h0, h1]
      push_cast
      ring_nf
    · rw [(qDim_eq_zero_iff hq0 hq2 _).mpr (by rw [colLen_hookYD]; omega)]; ring

/-- The unknot-normalised invariant of the closure of `γ^s` is the Jones polynomial of the torus
knot `τ(r, s)` at `t = q^{−2}`:
`(1 − t²) · [2]^{r−1} q^{−2s(r−1)} tr_M(γ^s) = t^{(r−1)(s−1)/2} (1 − t^{r+1} − t^{s+1} + t^{r+s})`,
with `t^{(r−1)(s−1)/2} = q^{−(r−1)(s−1)}`. -/
theorem torus_jones {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) {n s : ℕ}
    (hcop : Nat.Coprime (n + 1) s)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) :
    (1 - (q ^ (-2 : ℤ)) ^ 2)
        * ((q + q⁻¹) ^ n * q ^ (-(2 * (s : ℤ) * n)) * T.tr n (gamma q n ^ s))
      = q ^ (-((n : ℤ) * (s - 1)))
        * (1 - (q ^ (-2 : ℤ)) ^ (n + 2) - (q ^ (-2 : ℤ)) ^ (s + 1)
          + (q ^ (-2 : ℤ)) ^ (n + 1 + s)) := by
  have h := torus_trace hq0 hq2 hcop T
  have h2 := add_inv_ne_zero hq0 hq2
  have hs := sub_inv_ne_zero hq0 hq2
  refine mul_left_cancel₀ h2 ?_
  have e : (q + q⁻¹) * ((1 - (q ^ (-2 : ℤ)) ^ 2)
        * ((q + q⁻¹) ^ n * q ^ (-(2 * (s : ℤ) * n)) * T.tr n (gamma q n ^ s)))
      = (1 - (q ^ (-2 : ℤ)) ^ 2) * q ^ (-(2 * (s : ℤ) * n))
        * ((q + q⁻¹) ^ (n + 1) * T.tr n (gamma q n ^ s)) := by ring
  rw [e, h, qNum, qNum]
  have e1 : (1 - (q ^ (-2 : ℤ)) ^ 2) = q⁻¹ ^ 2 * ((q + q⁻¹) * (q - q⁻¹)) := by
    have hz : q ^ (-2 : ℤ) = q⁻¹ ^ 2 := by rw [zpow_neg, ← inv_zpow]; norm_cast
    rw [hz]
    linear_combination (-(q * q⁻¹ + 1)) * mul_inv_cancel₀ hq0
  rw [e1]
  have h3 : ∀ X Y A B : K, q⁻¹ ^ 2 * ((q + q⁻¹) * (q - q⁻¹)) * X
      * (A / (q - q⁻¹) * Y - B) = (q + q⁻¹) * (q⁻¹ ^ 2 * X * (A * Y - (q - q⁻¹) * B)) :=
    fun X Y A B => by
      rw [mul_sub, mul_sub (q⁻¹ ^ 2 * X), div_mul_eq_mul_div]
      have : ∀ C : K, (q - q⁻¹) * (C / (q - q⁻¹)) = C := fun C => mul_div_cancel₀ C hs
      linear_combination q⁻¹ ^ 2 * (q + q⁻¹) * X * this (A * Y)
  rw [h3]
  congr 1
  rw [div_mul_eq_mul_div, mul_div_cancel₀ _ hs]
  simp only [← zpow_natCast, ← zpow_mul, mul_sub, sub_mul, mul_add, mul_one, ← zpow_add₀ hq0,
    inv_zpow']
  push_cast
  ring_nf

end Torus

/-! ### The proposition -/

open QOU.BraidKnot.TorusFullTwist in
open QOU.Mathlib (partitionShape) in
/-- **The canonical bilinear form on `R(H_r(q))`** (`prop:rj-canonical-inner-product`), with
`r = n + 1`, over a field of characteristic zero, `q ≠ 0` not a root of unity.

1. A Markov trace on the Hecke tower with parameter `z = q³/(q²+1) = q²/[2]` exists, and it is
   unique for every parameter.
2. (i), (ii) For any Markov trace `T` at that parameter: `[2]^r T(x) = Σ_λ d_λ(q) χ_λ(x)`; every
   block has a minimal idempotent; for every choice of one minimal idempotent `p_λ` in each block,
   `[2]^r T(p_λ p_μ) = ⟨[λ],[μ]⟩ = d_λ(q) δ_{λμ}`.
3. `d_λ = 0` exactly when `λ` has more than two rows, and the radical of the form consists of the
   combinations of those classes.
4. Diagonality and the value at `1` do not determine the form once two two-row blocks exist.
5. (iii) `γ^r` acts on `V_λ` by `q^{2c_λ}`; a hook `(r−j, 1^j)` has `2c = r(r−1−2j)`; for
   `gcd(r, s) = 1`, `[2]^r T(γ^s)` is the signed hook sum and equals
   `[r+1] q^{s(r−1)} − [r−1] q^{s(r−3)}`, and its unknot normalisation is the Jones polynomial of
   the torus knot at `t = q^{−2}`. -/
theorem canonical_bilinear_form [CharZero K] (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (q ^ 3 / (q ^ 2 + 1) = q ^ 2 / (q + q⁻¹)
      ∧ Nonempty (HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1)))
      ∧ ∀ (z : K) (T S : HeckeCoset.MarkovTraceFamily K q q⁻¹ z) (x : Hecke K q q⁻¹ n),
          T.tr n x = S.tr n x)
    ∧ (∀ lam, ∃ P, IsMinimalIdempotent q hq0 hq2 n lam P)
    ∧ (∀ lam mu, rjForm q n (cls n lam) (cls n mu) = if lam = mu then dimQ q n lam else 0)
    ∧ (∀ lam, dimQ q n lam = 0 ↔ 2 < (partitionShape lam).colLen 0)
    ∧ (∀ x : RepGroup n, (∀ y, rjForm q n x y = 0) ↔
        ∀ lam, (partitionShape lam).colLen 0 ≤ 2 → x lam = 0)
    ∧ (∀ lam mu : Nat.Partition (n + 1), lam ≠ mu → (partitionShape lam).colLen 0 ≤ 2 →
        (partitionShape mu).colLen 0 ≤ 2 → ∃ w : Nat.Partition (n + 1) → K, w ≠ dimQ q n ∧
          (∀ ν, 2 < (partitionShape ν).colLen 0 → w ν = 0) ∧
          ∑ ν, w ν * char q hq0 hq2 n ν 1 = (q + q⁻¹) ^ (n + 1))
    ∧ (∀ lam : Nat.Partition (n + 1),
        SeminormalRep.seminormalRepEnd q hq0 hq2 n (partitionShape_card_succ lam)
          (gamma q n ^ (n + 1)) = q ^ (2 * ∑ c ∈ (partitionShape lam).cells, content c) • 1)
    ∧ (∀ j ≤ n, (hookYD (n - j) j).cells.card = n + 1 ∧
        2 * ∑ c ∈ (hookYD (n - j) j).cells, content c = ((n : ℤ) + 1) * (n - 2 * j))
    ∧ ∀ T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1)),
        (∀ x, (q + q⁻¹) ^ (n + 1) * T.tr n x = ∑ lam, dimQ q n lam * char q hq0 hq2 n lam x)
        ∧ (∀ p : Nat.Partition (n + 1) → Hecke K q q⁻¹ n,
            (∀ lam, IsMinimalIdempotent q hq0 hq2 n lam (p lam)) → ∀ lam mu,
              (lam ≠ mu → p lam * p mu = 0)
              ∧ (q + q⁻¹) ^ (n + 1) * T.tr n (p lam * p mu)
                  = rjForm q n (cls n lam) (cls n mu))
        ∧ ∀ s : ℕ, Nat.Coprime (n + 1) s →
            (q + q⁻¹) ^ (n + 1) * T.tr n (gamma q n ^ s)
                = ∑ j ∈ range (n + 1),
                    (-1) ^ j * qDim q (hookYD (n - j) j) * q ^ ((s : ℤ) * (n - 2 * j))
            ∧ (q + q⁻¹) ^ (n + 1) * T.tr n (gamma q n ^ s)
                = qNum q (n + 2) * q ^ ((s : ℤ) * n) - qNum q n * q ^ ((s : ℤ) * (n - 2))
            ∧ (1 - (q ^ (-2 : ℤ)) ^ 2)
                * ((q + q⁻¹) ^ n * q ^ (-(2 * (s : ℤ) * n)) * T.tr n (gamma q n ^ s))
              = q ^ (-((n : ℤ) * (s - 1)))
                * (1 - (q ^ (-2 : ℤ)) ^ (n + 2) - (q ^ (-2 : ℤ)) ^ (s + 1)
                  + (q ^ (-2 : ℤ)) ^ (n + 1 + s)) := by
  have markov := SeminormalRep.markov_trace_unique_wenzl q hq0 hq2
    (GenericParameter.sq_add_one_ne_zero hq2) (fun i hi => by rw [← pow_mul]; exact hq2 _ (by omega))
  refine ⟨⟨?_, markov.2.1, fun z T S x => markov.1 z T S n x⟩,
    exists_isMinimalIdempotent q hq0 hq2 n, rjForm_cls q n,
    fun lam => qDim_eq_zero_iff hq0 hq2 _, rjForm_radical q n hq0 hq2,
    fun lam mu h hl hm => diagonal_not_unique q hq0 hq2 n h hl hm, gamma_pow_act hq0 hq2,
    fun j hj => ⟨by rw [card_hookYD]; omega, ?_⟩,
    fun T => ⟨markov_eq_sum_char q hq0 hq2 n T, fun p hp lam mu => ⟨(hp lam).mul_eq_zero (hp mu), ?_⟩,
      fun s hs => ⟨?_, torus_trace hq0 hq2 hs T, torus_jones hq0 hq2 hs T⟩⟩⟩
  · rw [div_eq_div_iff (GenericParameter.sq_add_one_ne_zero hq2) (add_inv_ne_zero hq0 hq2)]
    linear_combination q ^ 2 * mul_inv_cancel₀ hq0
  · rw [two_mul_content_hookYD]; push_cast [Nat.cast_sub hj]; ring
  · rw [rjForm_cls]
    split_ifs with h
    · subst h; rw [(hp lam).idem, (hp lam).markov T]
    · rw [(hp lam).mul_eq_zero (hp mu) h, map_zero, mul_zero]
  · rw [torus_trace hq0 hq2 hs T, hook_sum hq0 hq2]

end QOU.SchurWeyl.RossoJonesForm
