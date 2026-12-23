import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ModuleMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.WeightConj
import BraidKnotOctonion.ClusterAssembly
import BraidKnotOctonion.PowerCommute

/-!
# The quantum side of Drinfeld–Kohno at the points of a cluster

Let `s = e^{πiκ}`, so `q = s² = e^{2πiκ}`, and let `q` be not a root of unity. `M = (V₁ ⊕ V₀)^{⊗(k+1)}` is a module of
`U_q(𝔰𝔩₂)`.

* `isUnit_qfactOf`: the quantum factorials are invertible;
* `commute_pw`: an operator that keeps the content of a word keeps its weight;
* `exists_flip`, `conj_mem`: an operator in the span of the permutations goes to Jimbo's algebra;
* **`map_blockCrossing`**: the crossing of two clusters acts as the flip of the clusters times the R-matrix of `M`.

-- Ref: [kassel1995] Ch. VIII.2, XIX.
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `exists_gBraid_rep`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.SymPowerModel QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {m k : ℕ}

/-! ### The parameter -/

/-- `s = e^{πiκ}`. -/
noncomputable def sC (κ : ℂ) : ℂ := Complex.exp (κ * (Real.pi * Complex.I))

theorem sC_mul (κ : ℂ) : sC κ * (sC κ)⁻¹ = 1 := mul_inv_cancel₀ (Complex.exp_ne_zero _)

theorem sC_sq (κ : ℂ) : sC κ ^ 2 = qC κ := by
  rw [sC, ← Complex.exp_nat_mul, qC]
  exact congrArg _ (by push_cast; ring)

theorem sC_inv_sq (κ : ℂ) : (sC κ)⁻¹ ^ 2 = (qC κ)⁻¹ := by rw [inv_pow, sC_sq]

theorem shiftC_half (κ : ℂ) : shiftC (⅟2 : ℂ) κ = (sC κ)⁻¹ := by
  rw [shiftC, sC]
  refine congrArg (fun z => (Complex.exp z)⁻¹) ?_
  rw [invOf_eq_inv]; ring

theorem qC_ne (κ : ℂ) : qC κ ≠ 0 := by rw [← sC_sq]; exact pow_ne_zero 2 (Complex.exp_ne_zero _)

theorem isUnit_qfactOf {q : ℂ} (h0 : q ≠ 0) (hq : GenericParameter.NotRootOfUnity q) (n : ℕ) : IsUnit (qfactOf q q⁻¹ n) := by
  refine isUnit_iff_ne_zero.2 (Finset.prod_ne_zero_iff.2 fun k _ h => hq (2 * (k + 1)) (by omega) ?_)
  have h1 := qintOf_mul_sub q q⁻¹ (k + 1)
  rw [h, zero_mul, inv_pow] at h1
  rw [two_mul, pow_add]
  nth_rewrite 2 [sub_eq_zero.1 h1.symm]
  exact mul_inv_cancel₀ (pow_ne_zero _ h0)

theorem isUnit_sub_inv {q : ℂ} (h0 : q ≠ 0) (hq : GenericParameter.NotRootOfUnity q) : IsUnit (q - q⁻¹) := by
  refine isUnit_iff_ne_zero.2 fun h => hq 2 two_pos ?_
  rw [pow_two]
  nth_rewrite 2 [sub_eq_zero.1 h]
  exact mul_inv_cancel₀ h0

/-! ### Weights and permutations -/

theorem wtW_eq_content {d n : ℕ} (w : Fin d → ℤ) (a : Fin n → Fin d) : wtW w a = ∑ i, (content a i : ℤ) * w i := by
  simp only [content, Nat.cast_sum, Finset.sum_mul]
  rw [Finset.sum_comm, wtW]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_eq_single (a x) (fun i _ hi => by rw [if_neg hi.symm, Nat.cast_zero, zero_mul])
    fun h => absurd (Finset.mem_univ _) h, if_pos rfl, Nat.cast_one, one_mul]

theorem commute_pw {d r : ℕ} {X : MatN d r} (hX : X ∈ contentAlg d r) (w : Fin d → ℤ) (μ : ℤ) :
    Commute (endOf ℂ d (r + 1) X) (pw w μ) := LinearMap.ext fun ψ => funext fun c => by
  change endOf ℂ d (r + 1) X (pw w μ ψ) c = pw w μ (endOf ℂ d (r + 1) X ψ) c
  rw [pw_apply, endOf_apply, endOf_apply]
  have h : ∀ b, X c b * pw w μ ψ b = if wtW w c = μ then X c b * ψ b else 0 := fun b => by
    rw [pw_apply]
    by_cases hb : content c = content b
    · rw [wtW_eq_content w b, ← hb, ← wtW_eq_content w c, mul_ite, mul_zero]
    · rw [hX c b hb, zero_mul, zero_mul, ite_self]
  simp only [h]
  split_ifs
  · rfl
  · exact Finset.sum_const_zero

theorem exists_flip {d r : ℕ} {y : Module.End ℂ (Tensor ℂ d (r + 1))}
    (hy : y ∈ Submodule.span ℂ (Set.range (permE ℂ d (n := r + 1)))) : ∃ x ∈ flipAlg d r, endOf ℂ d (r + 1) x = y := by
  have h : Submodule.span ℂ (Set.range (permE ℂ d (n := r + 1))) ≤
      (Subalgebra.toSubmodule (flipAlg d r)).map (endOf ℂ d (r + 1)).toLinearMap := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨π, rfl⟩
    exact ⟨_, perm_mem_flipAlg π, endOf_perm π⟩
  obtain ⟨x, hx, e⟩ := h hy
  exact ⟨x, hx, e⟩

/-- The monodromy's conjugator carries the span of the permutations into Jimbo's algebra. -/
theorem conj_mem {d r : ℕ} [NeZero d] {c κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {V : (MatN d r)ˣ}
    (hV : IsKZJimbo c κ V) {x : MatN d r} (hx : x ∈ flipAlg d r) :
    endOf ℂ d (r + 1) (conj V x) ∈ Algebra.adjoin ℂ (Set.range (braidEnd (R := ℂ) (d := d) (m := r) (qC κ) (qC κ)⁻¹)) := by
  have h1 : conj V x ∈ jimboAlg d r (qC κ) := by
    rw [← map_kzAlg (Complex.exp_ne_zero _) (isKZJimbo_iff.1 hV), kzAlg_eq κ c hκ]
    exact ⟨x, hx, rfl⟩
  have h2 := (Subalgebra.mem_map (f := (endOf ℂ d (r + 1)).toAlgHom)).2 ⟨_, h1, rfl⟩
  rw [jimboAlg, AlgHom.map_adjoin, ← Set.range_comp] at h2
  exact h2

/-! ### The braiding of the strands, and of the clusters -/

/-- Jimbo's braidings with trivial strands satisfy the braid relations. -/
theorem exists_gBraid_rep {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (d L : ℕ) :
    ∃ ρ : BraidGroup L →* (Module.End ℂ (Tensor ℂ (d + 1) (L + 1)))ˣ,
      ∀ i, (ρ (σ i) : Module.End ℂ (Tensor ℂ (d + 1) (L + 1))) = gBraid (shiftC (⅟2 : ℂ) κ) (qC κ) (qC κ)⁻¹ i := by
  choose V hV using fun r => exists_isKZJimbo hκ (⅟2 : ℂ) d r
  obtain ⟨W, hW, -, -⟩ := ghost_kz_conj V hV L
  refine ⟨(MulAut.conj W).toMonoidHom.comp ((Units.map (endOf ℂ (d + 1) (L + 1) : _ →* _)).comp (ghostKZ d L (⅟2 : ℂ) κ)),
    fun i => ?_⟩
  change (W * endOf ℂ (d + 1) (L + 1) (ghostKZ d L (⅟2 : ℂ) κ (σ i) : (MatN (d + 1) L)ˣ) * ↑W⁻¹) = _
  rw [hW, Units.mul_inv_cancel_right]

variable {κ : ℂ}

/-- The R-matrix of the clusters `a ≠ b`. -/
noncomputable def clusterR (κ : ℂ) (N : ℕ) {a b : Fin (m + 1)} (hab : a ≠ b) : Module.End ℂ (Tensor ℂ 3 (len m k + 1)) :=
  pairHom (blockSites m k a) (blockSites m k b) ((isSplit_blockSites m k).disj hab)
    (rmat (powWt (ghostWt (sC_mul κ)) k) (powWt (ghostWt (sC_mul κ)) k) N)

theorem castSucc_ne_succ (j : Fin m) : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne

/-- **The crossing of two clusters is the flip times the R-matrix of `M`.** -/
theorem map_blockCrossing (hκ : GenericParameter.NotRootOfUnity (qC κ))
    {ρ : BraidGroup (len m k) →* (Module.End ℂ (Tensor ℂ 3 (len m k + 1)))ˣ}
    (hρ : ∀ i, (ρ (σ i) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) = gBraid (d := 2) (shiftC (⅟2 : ℂ) κ) (qC κ) (qC κ)⁻¹ i)
    {N : ℕ} (hN1 : 1 ≤ N) (hN : ∀ r ≤ len m k, (powWt (ghostWt (sC_mul κ)) r).Nil N) (j : Fin m) :
    (ρ (blockCrossing k j) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) =
      (permE ℂ 3 (outerPerm (k := k) (adjSwap j)) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) * clusterR κ N (castSucc_ne_succ j) := by
  let θ : BraidGroup (len m k) →* Module.End ℂ (Tensor ℂ 3 (len m k + 1)) := (Units.coeHom _).comp ρ
  have hθ : IsRAction (ghostWt (sC_mul κ)) N θ := fun i hi => by
    change (ρ (gen (len m k) i) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) = _
    rw [gen, dif_pos hi, hρ, braidPerm_σ, shiftC_half, ← sC_sq, ← inv_pow]
    exact gBraid_eq (sC_mul κ) hN1 ⟨i, hi⟩ rfl rfl _
  have hf : IsUnit (qfactOf (sC κ ^ 2) ((sC κ)⁻¹ ^ 2) (2 * N)) := by
    rw [sC_sq, sC_inv_sq]; exact isUnit_qfactOf (qC_ne κ) hκ _
  refine (map_cableC (ghostWt (sC_mul κ)) N hN hf hθ ((k + 1) * j) k k (blockCrossing_lt j)).trans ?_
  refine congrArg₂ (· * ·) (congrArg _ (braidPerm_blockCrossing j)) ?_
  refine blockR_congr _ N _ ((isSplit_blockSites m k).disj (castSucc_ne_succ j)) (fun x => ?_) fun x => ?_
  · simp [blk, blockSites, finProdFinEquiv, add_comm]
  · simp [blk, blockSites, finProdFinEquiv]; ring

end KZHolonomy.Cabling
