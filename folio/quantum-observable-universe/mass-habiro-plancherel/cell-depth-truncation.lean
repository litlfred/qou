import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic
import QOU.MassTheory.Backing.CellDepthTruncationHecke
import BraidKnotOctonion.HashBlockIdempotent

/-!
# Block-depth truncation of a trace, and the failure of the `Φ_q` stabilisation

`cell_depth_truncation` (last declaration) is the full statement of `prop:cell-depth-truncation`:
items 1–4 on the Hecke algebra `H_{m+1}(q)` over any commutative ring in which `q` and
`1 + q² + ⋯ + q^{2(k-1)}`, `1 ≤ k ≤ m + 1`, are units, and item 5 over any commutative ring.  The
declarations before it are the abstract form for an arbitrary depth function on a finite set of
blocks.

Abstract setting. `ι` is the (finite) set of blocks of a split semisimple
algebra (for `H_n(K, q)` at generic `q`: the partitions `λ ⊢ n`); `c λ ∈ R` is the
block coefficient of an element `x` under a trace, `c λ = τ(e_λ x) = y_λ χ_λ(x)`;
`d : ι → ℕ` is a depth function on blocks (in the paper: Lusztig's `a`-function of the
two-sided Kazhdan–Lusztig cell). Nothing here depends on which `d` is chosen; that is
the point of the first half: the vanishing / stabilisation statement is a property of
*any* block-indexed depth, and its only input is the definition of the support.

Second half: the claim's other equality, `Σ_{k ≤ K} α_k m^(k)|_i = Φ_q^{[≤K]}(z_i)` for
every `K`, is incompatible with stabilisation whenever `z_i ≠ 0`, because the
truncated products `Φ_q^{[≤K]}` strictly change with `K`.
-/

namespace QOU.MassCore.CellDepthTruncation

open Finset
open QOU.SchurWeyl QOU.Mathlib QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HashBlock
open QOU.SchurWeyl.SemisimpleCriterion (Blocks elem elem_apply eq_sum_elem)
open QOU.BraidKnot (SeminormalGeneral.SYT)
open QOU.MassTheory.Backing.CellDepthTruncationHecke (aFun aFun_le aFun_oneRow oneRow
  subsingleton_syt_oneRow isUnit_wordVal)
open QOU.MassTheory.Backing.PauliFactorWedderburn (wordVal)

section Vanishing

variable {ι R : Type*} [Fintype ι] [CommRing R] [DecidableEq R]

/-- Support of the block-coefficient vector: the blocks where `τ(e_λ x) ≠ 0`. -/
def supp (c : ι → R) : Finset ι := univ.filter (fun l => c l ≠ 0)

/-- `k⋆(x)`: the maximal depth over the support (`0` if the support is empty). -/
def kstar (d : ι → ℕ) (c : ι → R) : ℕ := (supp c).sup d

/-- The depth-`k` stratum `m^(k)(x) = τ(E_k x) = Σ_{d λ = k} τ(e_λ x)`. -/
def stratum (d : ι → ℕ) (c : ι → R) (k : ℕ) : R :=
  ∑ l ∈ univ.filter (fun l => d l = k), c l

lemma le_kstar (d : ι → ℕ) (c : ι → R) {l : ι} (hl : c l ≠ 0) : d l ≤ kstar d c :=
  le_sup (f := d) (by simp [supp, hl])

/-- **Vanishing lemma.** Every stratum strictly above `k⋆` is zero. -/
theorem stratum_eq_zero_of_gt (d : ι → ℕ) (c : ι → R) {k : ℕ} (hk : kstar d c < k) :
    stratum d c k = 0 := by
  apply sum_eq_zero
  intro l hl
  simp only [mem_filter, mem_univ, true_and] at hl
  by_contra h
  have := le_kstar d c h
  omega

/-- **Stabilisation.** For arbitrary weights `α_k`, the weighted tower truncated at any
`K ≥ k⋆` equals the tower truncated at `k⋆`. -/
theorem tower_stable (α : ℕ → R) (d : ι → ℕ) (c : ι → R) {K : ℕ} (hK : kstar d c ≤ K) :
    ∑ k ∈ range (K + 1), α k * stratum d c k
      = ∑ k ∈ range (kstar d c + 1), α k * stratum d c k := by
  have hsub : range (kstar d c + 1) ⊆ range (K + 1) := by
    intro j hj; simp only [mem_range] at *; omega
  rw [← sum_sdiff hsub]
  have htail : ∀ j ∈ range (K + 1) \ range (kstar d c + 1), α j * stratum d c j = 0 := by
    intro j hj
    simp only [mem_sdiff, mem_range] at hj
    rw [stratum_eq_zero_of_gt d c (by omega), mul_zero]
  rw [sum_eq_zero htail, zero_add]

/-- **Reconstruction.** With unit weights the truncated tower is the whole trace
`τ(x) = Σ_λ τ(e_λ x)` (since `Σ_λ e_λ = 1`). -/
theorem tower_total (d : ι → ℕ) (c : ι → R) :
    ∑ k ∈ range (kstar d c + 1), stratum d c k = ∑ l, c l := by
  have h1 : ∑ l, c l = ∑ l ∈ univ.filter (fun l => d l ≤ kstar d c), c l := by
    rw [sum_filter]
    apply sum_congr rfl
    intro l _
    split_ifs with h
    · rfl
    · by_contra hc
      exact h (le_kstar d c hc)
  rw [h1, ← sum_fiberwise_of_maps_to (g := d) (t := range (kstar d c + 1))]
  · apply sum_congr rfl
    intro k hk
    simp only [mem_range] at hk
    unfold stratum
    rw [filter_filter]
    apply sum_congr _ (fun _ _ => rfl)
    ext l
    simp only [mem_filter, mem_univ, true_and]
    constructor
    · intro h; exact ⟨by omega, h⟩
    · intro h; exact h.2
  · intro l hl
    simp only [mem_filter, mem_univ, true_and] at hl
    simp only [mem_range]; omega

/-- **Vacuity.** If some block of maximal depth lies in the support, `k⋆` is the global
maximum, so the truncation removes nothing. For `H_n(q)` and `x = T_w` (or any braid
image) this applies: the index and sign characters `q^{ℓ(w)}`, `(-q⁻¹)^{ℓ(w)}` never
vanish, and both the `a`-function and `gbDepth` attain their maximum on one of them. -/
theorem kstar_eq_of_max_in_supp (d : ι → ℕ) (c : ι → R) {l₀ : ι} (h₀ : c l₀ ≠ 0)
    (hmax : ∀ l, d l ≤ d l₀) : kstar d c = d l₀ :=
  le_antisymm (Finset.sup_le fun l _ => hmax l) (le_kstar d c h₀)

end Vanishing

/-! ## The Hecke algebra -/

section Hecke

open QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- **A trace on `End(R^ι)` is a multiple of the matrix trace** `φ ↦ Σ_c φ(v_c)_c`. -/
theorem tracial_end {ι : Type*} [Fintype ι] [DecidableEq ι] (f : Module.End R (ι → R) →ₗ[R] R)
    (hf : ∀ φ ψ, f (φ * ψ) = f (ψ * φ)) (t : ι) (φ : Module.End R (ι → R)) :
    f φ = f (elem t t) * ∑ c, φ (Pi.single c 1) c := by
  have hmul : ∀ a b c d : ι, (elem a b : Module.End R (ι → R)) * elem c d
      = if b = c then elem a d else 0 := by
    intro a b c d
    refine LinearMap.ext fun g => ?_
    rw [Module.End.mul_apply, elem_apply, elem_apply]
    split_ifs with h
    · subst h; rw [Pi.single_eq_same, elem_apply]
    · rw [Pi.single_eq_of_ne h, Pi.single_zero]; rfl
  have h1 : ∀ c s, f (elem c s) = if c = s then f (elem t t) else 0 := by
    intro c s
    split_ifs with h
    · subst h
      have := hf (elem c t) (elem t c)
      rwa [hmul, hmul, if_pos rfl, if_pos rfl] at this
    · have := hf (elem c c) (elem c s)
      rwa [hmul, hmul, if_pos rfl, if_neg (Ne.symm h), map_zero] at this
  conv_lhs => rw [eq_sum_elem φ]
  rw [map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [map_sum, Finset.sum_eq_single c]
  · rw [map_smul, h1, if_pos rfl, smul_eq_mul, mul_comm]
  · intro s _ hs; rw [map_smul, h1, if_neg hs.symm, smul_zero]
  · exact fun hc => absurd (Finset.mem_univ c) hc

variable {q : Rˣ} {m : ℕ} (h : QIntUnits q (m + 1))

/-- `χ_λ(x) = Σ_T (x v_T)_T`, the trace of `x` on `V_λ`. -/
noncomputable def chi (lam : Nat.Partition (m + 1)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : R :=
  ∑ T, rep h (partitionShape lam) x (Pi.single T 1) T

/-- `E_k`, the sum of the `e_λ` with `a(λ) = k`. -/
noncomputable def depthIdem (k : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  ∑ lam ∈ univ.filter (fun lam => aFun lam = k), blockIdem h lam

/-- `k⋆(x)`, the largest `a(λ)` with `χ_λ(x) ≠ 0`. -/
noncomputable def kTop [DecidableEq R] (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : ℕ :=
  kstar (fun lam : Nat.Partition (m + 1) => aFun lam) (fun lam => chi h lam x)

/-- **A trace sees a block only through its character**: `τ(e_λ x) = y_λ χ_λ(x)`. -/
theorem trace_blockIdem_mul (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (lam : Nat.Partition (m + 1)) :
    ∃ y : R, ∀ x, τ (blockIdem h lam * x) = y * chi h lam x := by
  obtain ⟨T⟩ : Nonempty (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) := inferInstance
  have key := tracial_end
    ((τ.comp (splitting h).symm.toLinearMap).comp (LinearMap.single R
      (fun mu : Nat.Partition (m + 1) =>
        Module.End R (SeminormalGeneral.SYT (partitionShape mu) (m + 1) → R)) lam))
    (fun φ ψ => by
      show τ ((splitting h).symm (Pi.single lam (φ * ψ)))
        = τ ((splitting h).symm (Pi.single lam (ψ * φ)))
      rw [Pi.single_mul, Pi.single_mul, map_mul (splitting h).symm, map_mul (splitting h).symm,
        hτ]) T
  refine ⟨τ ((splitting h).symm (Pi.single lam (elem T T))), fun x => ?_⟩
  have hx : blockIdem h lam * x
      = (splitting h).symm (Pi.single lam (rep h (partitionShape lam) x)) := by
    apply (splitting h).injective
    rw [map_mul, AlgEquiv.apply_symm_apply, splitting_blockIdem]
    funext mu
    by_cases hm : mu = lam
    · subst hm; rw [Pi.mul_apply, Pi.single_eq_same, Pi.single_eq_same, one_mul, splitting_apply]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hm, Pi.single_eq_of_ne hm, zero_mul]
  rw [hx]
  exact key (rep h (partitionShape lam) x)

variable [DecidableEq R]

omit [DecidableEq R] in
/-- `τ(E_k x)` is the stratum of the block coefficients `τ(e_λ x)`, whose support has depth at most
`k⋆(x)`. -/
theorem stratum_eq (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R)
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (k : ℕ) :
    τ (depthIdem h k * x) = stratum (fun lam : Nat.Partition (m + 1) => aFun lam)
      (fun lam => τ (blockIdem h lam * x)) k := by
  rw [depthIdem, sum_mul, map_sum, stratum]

theorem kstar_le_kTop (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    kstar (fun lam : Nat.Partition (m + 1) => aFun lam) (fun lam => τ (blockIdem h lam * x))
      ≤ kTop h x := by
  refine Finset.sup_le fun lam hl => le_kstar _ _ fun h0 => ?_
  obtain ⟨y, hy⟩ := trace_blockIdem_mul h τ hτ lam
  rw [supp, mem_filter, hy, h0, mul_zero] at hl
  exact hl.2 rfl

/-- If `x` is a unit then `k⋆(x) = C(n, 2)`. -/
theorem kTop_eq_of_isUnit [Nontrivial R] {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m}
    (hx : IsUnit x) : kTop h x = (m + 1).choose 2 := by
  haveI := subsingleton_syt_oneRow m
  haveI : Subsingleton (SeminormalGeneral.SYT (partitionShape (oneRow m)) (m + 1)) :=
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ (oneRow m))).symm.subsingleton
  obtain ⟨T⟩ : Nonempty (SeminormalGeneral.SYT (partitionShape (oneRow m)) (m + 1)) := inferInstance
  have hentry : ∀ z, chi h (oneRow m) z = rep h (partitionShape (oneRow m)) z (Pi.single T 1) T :=
    fun z => Fintype.sum_eq_single T fun S hS => absurd (Subsingleton.elim S T) hS
  have hχ : IsUnit (chi h (oneRow m) x) := by
    obtain ⟨y, hxy, -⟩ := isUnit_iff_exists.mp hx
    refine IsUnit.of_mul_eq_one (a := _) (chi h (oneRow m) y) ?_
    have hy : rep h (partitionShape (oneRow m)) y (Pi.single T 1)
        = chi h (oneRow m) y • Pi.single T 1 := by
      funext S
      obtain rfl := Subsingleton.elim S T
      rw [hentry, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    have := hentry (x * y)
    rw [map_mul, Module.End.mul_apply, hy, map_smul, Pi.smul_apply, ← hentry, hxy, hentry, map_one,
      Module.End.one_apply, Pi.single_eq_same, smul_eq_mul, mul_comm] at this
    exact this.symm
  rw [← aFun_oneRow m]
  exact kstar_eq_of_max_in_supp _ _ hχ.ne_zero fun lam => by
    rw [aFun_oneRow]; exact aFun_le lam

end Hecke

section PhiQ

variable {F : Type*} [CommRing F]

/-- `Φ_q^{[≤K]}(z) = ∏_{j=1}^{K} (1 - q^{-j} z)^{-1}`, for units `v j = 1 - q^{-(j+1)} z`. -/
def phiTrunc (v : ℕ → Fˣ) (K : ℕ) : F := ((∏ j ∈ range K, (v j)⁻¹ : Fˣ) : F)

/-- **The `Φ_q` side does not stabilise.** For `q` a unit, `z ≠ 0` and every `1 - q^{-j} z` a unit,
`Φ_q^{[≤K+1]}(z) ≠ Φ_q^{[≤K]}(z)` for every `K`. -/
theorem phiTrunc_succ_ne (q : Fˣ) {z : F} (hz : z ≠ 0) (v : ℕ → Fˣ)
    (hv : ∀ j, (v j : F) = 1 - ((q⁻¹ ^ (j + 1) : Fˣ) : F) * z) (K : ℕ) :
    phiTrunc v (K + 1) ≠ phiTrunc v K := by
  intro hEq
  have h1 := Units.ext hEq
  rw [prod_range_succ, mul_eq_left, inv_eq_one] at h1
  have h2 := hv K
  rw [h1, Units.val_one] at h2
  have h3 : ((q⁻¹ ^ (K + 1) : Fˣ) : F) * z = 0 := by linear_combination h2
  exact hz ((Units.mul_right_eq_zero _).1 h3)

/-- **The conjunction in the original claim is inconsistent.** No sequence can both
(i) equal `Φ_q^{[≤K]}(z)` at every truncation level `K` and (ii) be constant from some level on. -/
theorem no_stable_phi_tower (q : Fˣ) {z : F} (hz : z ≠ 0) (v : ℕ → Fˣ)
    (hv : ∀ j, (v j : F) = 1 - ((q⁻¹ ^ (j + 1) : Fˣ) : F) * z)
    (S : ℕ → F) (k₀ : ℕ) (hS : ∀ K, S K = phiTrunc v K)
    (hstab : ∀ K, k₀ ≤ K → S K = S k₀) : False := by
  apply phiTrunc_succ_ne q hz v hv k₀
  rw [← hS, ← hS, hstab (k₀ + 1) (by omega)]

/-- The hypotheses are satisfiable: `q = 2`, `z = 1` over `ℚ`. -/
theorem witness_hyp : ∃ (q : ℚˣ) (v : ℕ → ℚˣ),
    ∀ j, (v j : ℚ) = 1 - ((q⁻¹ ^ (j + 1) : ℚˣ) : ℚ) * 1 := by
  have h : ∀ j : ℕ, (1 : ℚ) - ((2 : ℚ) ^ (j + 1))⁻¹ * 1 ≠ 0 := by
    intro j hj
    have h2 : (1 : ℚ) < 2 ^ (j + 1) := one_lt_pow₀ (by norm_num) (by omega)
    have : ((2 : ℚ) ^ (j + 1))⁻¹ = 1 := by linear_combination -hj
    rw [inv_eq_one] at this
    linarith
  exact ⟨Units.mk0 2 two_ne_zero, fun j => Units.mk0 _ (h j), fun j => by simp⟩

/-- **`prop:cell-depth-truncation`, items 1–5.** Items 1–4 are for `H_{m+1}(q)` over a commutative
ring `R` in which `q` and `1 + q² + ⋯ + q^{2(k-1)}`, `1 ≤ k ≤ m + 1`, are units; `e_λ = blockIdem h λ`
is the element acting as `1` on the block `λ` and as `0` on the others, `τ` is any trace, `x` any
element, `α` any weights. Item 5 is for the truncated `Φ_q` product over any commutative ring. -/
theorem cell_depth_truncation {R : Type*} [CommRing R] [DecidableEq R] [Nontrivial R] {q : Rˣ}
    {m : ℕ} (h : QIntUnits q (m + 1)) (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (α : ℕ → R)
    (p : Fˣ) {z : F} (hz : z ≠ 0) (v : ℕ → Fˣ)
    (hv : ∀ j, (v j : F) = 1 - ((p⁻¹ ^ (j + 1) : Fˣ) : F) * z) :
    ((∀ k, kTop h x < k → τ (depthIdem h k * x) = 0) ∧
      (∀ K, kTop h x ≤ K → ∑ k ∈ range (K + 1), α k * τ (depthIdem h k * x)
          = ∑ k ∈ range (kTop h x + 1), α k * τ (depthIdem h k * x)) ∧
      ∑ k ∈ range (kTop h x + 1), τ (depthIdem h k * x) = τ x ∧
      (∀ u : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m, IsUnit u → kTop h u = (m + 1).choose 2) ∧
      ∀ w : List (Fin m × Bool),
        kTop h (wordVal (q := (q : R)) (q' := ((q⁻¹ : Rˣ) : R)) w) = (m + 1).choose 2) ∧
    (∀ K, phiTrunc v (K + 1) ≠ phiTrunc v K) ∧
    ∀ (S : ℕ → F) (k₀ : ℕ), (∀ K, S K = phiTrunc v K) → ¬ ∀ K, k₀ ≤ K → S K = S k₀ := by
  have hle := kstar_le_kTop h τ hτ x
  have hstab : ∀ (β : ℕ → R) K, kTop h x ≤ K → ∑ k ∈ range (K + 1), β k * τ (depthIdem h k * x)
      = ∑ k ∈ range (kTop h x + 1), β k * τ (depthIdem h k * x) := fun β K hK => by
    simp only [stratum_eq]
    rw [tower_stable β _ _ (hle.trans hK), tower_stable β _ _ hle]
  refine ⟨⟨fun k hk => ?_, hstab α, ?_, fun _ hu => kTop_eq_of_isUnit h hu, fun w =>
      kTop_eq_of_isUnit h (isUnit_wordVal _ _ (mul_inv_q q) m w)⟩,
    phiTrunc_succ_ne p hz v hv, fun S k₀ hS hst => no_stable_phi_tower p hz v hv S k₀ hS hst⟩
  · rw [stratum_eq]
    exact stratum_eq_zero_of_gt _ _ (hle.trans_lt hk)
  · have h1 := tower_stable (fun _ => 1) (fun lam : Nat.Partition (m + 1) => aFun lam)
      (fun lam => τ (blockIdem h lam * x)) hle
    simp only [one_mul] at h1
    simp only [stratum_eq]
    rw [h1, tower_total, ← map_sum, ← sum_mul, sum_blockIdem, one_mul]

end PhiQ

end QOU.MassCore.CellDepthTruncation
