import HeckeTemperleyLieb.PhotonBlockLength
import QOU.StandardModel.PhotonStoppingDepth

/-!
# The photon stopping depth is `⌊n²/4⌋`

Let `F₁ = span{1, σᵢ, σᵢσᵢ₊₁⁻¹}` in `H_n(q)`, `n = m + 1`, over a commutative ring. The upper
bound `F₁^{⌊n²/4⌋} = H_n(q)` is `photonSpace_pow_eq_top`. This file proves that no smaller
power fills `H_n(q)`, over every nontrivial commutative ring and with no condition on `q, qi`.

Let `D k` be the span of the `T_w` with `blockLen w ≤ k`
(`HeckeTemperleyLieb/PhotonBlockLength.lean`). Right multiplication of `T_w` by `σᵢ` gives a
combination of `T_w` and `T_{w sᵢ}`, and by `σᵢσᵢ₊₁` a combination of the `T` of
`w, w sᵢ, w sᵢ₊₁, w sᵢsᵢ₊₁`. All of these have `blockLen ≤ blockLen w + 1`, so `D k · F₁ ≤ D (k+1)`
and `F₁^k ≤ D k` (`photonSpace_pow_le`). The reversal `w₀` has `blockLen = ⌊n²/4⌋`, and
`T_{w₀} ∉ D k` for smaller `k` because the `T_w` are a basis. Conversely every `w ≠ 1` ends in a
block that lowers `blockLen`, so `F₁^k = D k` (`photonSpace_pow_eq`), free of rank
`#{w : blockLen w ≤ k}` (`finrank_photonSpace_pow`).

Base ring: any `[CommRing K] [Nontrivial K]`, `q qi : K` arbitrary.
-/

set_option autoImplicit false

namespace QOU.PhotonStoppingDepth

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset QOU.BlockLength

variable (K : Type*) [CommRing K] (q qi : K) (m : ℕ)

/-- The span of the `T_w` with `blockLen w ≤ k`. -/
noncomputable def blockFiltration (k : ℕ) : Submodule K (Hecke K q qi m) :=
  Submodule.span K (stdElt (K := K) (q := q) (qi := qi) m '' {w | blockLen w ≤ k})

variable {K q qi m}

theorem stdElt_mem_blockFiltration {w : Perm (Fin (m + 1))} {k : ℕ} (h : blockLen w ≤ k) :
    stdElt m w ∈ blockFiltration K q qi m k :=
  Submodule.subset_span ⟨w, h, rfl⟩

/-- `T_w σᵢ` lies in any submodule that contains `T_w` and `T_{w sᵢ}`. -/
theorem stdElt_mul_σ_mem {S : Submodule K (Hecke K q qi m)} {w : Perm (Fin (m + 1))} {i : Fin m}
    (h1 : stdElt m w ∈ S) (h2 : stdElt m (w * adjT i) ∈ S) :
    stdElt m w * σ K q qi m i ∈ S := by
  rw [stdElt_mul_σ]
  split_ifs
  · exact h2
  · exact S.add_mem (S.smul_mem _ h1) (S.smul_mem _ h2)

/-- `T_w σᵢσⱼ` lies in any submodule that contains the four `T` it can involve. -/
theorem stdElt_mul_σ_mul_σ_mem {S : Submodule K (Hecke K q qi m)} {w : Perm (Fin (m + 1))}
    {i j : Fin m} (h1 : stdElt m w ∈ S) (h2 : stdElt m (w * adjT i) ∈ S)
    (h3 : stdElt m (w * adjT j) ∈ S) (h4 : stdElt m (w * adjT i * adjT j) ∈ S) :
    stdElt m w * σ K q qi m i * σ K q qi m j ∈ S := by
  rw [stdElt_mul_σ]
  split_ifs
  · exact stdElt_mul_σ_mem h2 h4
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc]
    exact S.add_mem (S.smul_mem _ (stdElt_mul_σ_mem h1 h3))
      (S.smul_mem _ (stdElt_mul_σ_mem h2 h4))

/-- **One photon raises the block filtration by one step.** -/
theorem blockFiltration_mul_photonSpace (k : ℕ) :
    blockFiltration K q qi m k * photonSpace K q qi m ≤ blockFiltration K q qi m (k + 1) := by
  rw [blockFiltration, photonSpace, Submodule.span_mul_span, Submodule.span_le]
  rintro _ ⟨_, ⟨w, hw, rfl⟩, y, hy, rfl⟩
  have hw' : blockLen w ≤ k := hw
  have h0 : stdElt m w ∈ blockFiltration K q qi m (k + 1) :=
    stdElt_mem_blockFiltration (by omega)
  have h1 : ∀ i, stdElt m (w * adjT i) ∈ blockFiltration K q qi m (k + 1) := fun i =>
    stdElt_mem_blockFiltration ((blockLen_mul_le w i).trans (by omega))
  rcases hy with (rfl | ⟨i, rfl⟩) | ⟨i, j, hij, rfl⟩
  · simpa using h0
  · exact stdElt_mul_σ_mem h0 (h1 i)
  · show stdElt m w * (σ K q qi m i * σInv K q qi m j) ∈ blockFiltration K q qi m (k + 1)
    rw [σInv, mul_sub, mul_smul_comm, mul_one, mul_sub, mul_smul_comm, ← mul_assoc]
    exact Submodule.sub_mem _
      (stdElt_mul_σ_mul_σ_mem h0 (h1 i) (h1 j)
        (stdElt_mem_blockFiltration ((blockLen_mul_mul_le w i j hij).trans (by omega))))
      (Submodule.smul_mem _ _ (stdElt_mul_σ_mem h0 (h1 i)))

/-- **`F₁^k` lies in the span of the `T_w` of block length at most `k`.** -/
theorem photonSpace_pow_le (k : ℕ) :
    photonSpace K q qi m ^ k ≤ blockFiltration K q qi m k := by
  induction k with
  | zero =>
    rw [pow_zero, Submodule.one_le, ← stdElt_one (K := K) (q := q) (qi := qi) m]
    exact stdElt_mem_blockFiltration blockLen_one.le
  | succ k ih =>
    rw [pow_succ]
    exact (mul_le_mul' ih le_rfl).trans (blockFiltration_mul_photonSpace k)

/-- Undoing a descent: `T_w = T_{w sᵢ} σᵢ`. -/
theorem stdElt_eq_mul_σ {w : Perm (Fin (m + 1))} {i : Fin m} (h : w i.succ < w i.castSucc) :
    stdElt (K := K) (q := q) (qi := qi) m w = stdElt m (w * adjT i) * σ K q qi m i := by
  rw [stdElt_mul_σ_of_lt, mul_assoc, adjT_mul_self, mul_one]
  simpa [adjT, Perm.mul_apply, swap_apply_left, swap_apply_right] using h

/-- **`T_w` is reached after `blockLen w` photons.** -/
theorem stdElt_mem_photonSpace_pow (k : ℕ) : ∀ w : Perm (Fin (m + 1)), blockLen w ≤ k →
    stdElt m w ∈ photonSpace K q qi m ^ k := by
  have h1 : (1 : Hecke K q qi m) ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inl rfl))
  induction k with
  | zero =>
    intro w hw
    have : w = 1 := by
      by_contra hne
      rcases exists_block hne with ⟨i, -, h⟩ | ⟨i, j, -, -, -, h⟩ <;> omega
    rw [this, stdElt_one, pow_zero]
    exact Submodule.one_le.mp le_rfl
  | succ k ih =>
    intro w hw
    by_cases hne : w = 1
    · rw [hne, stdElt_one]
      exact pow_mono_of_one_mem h1 (Nat.zero_le _) (Submodule.one_le.mp (pow_zero _).ge)
    rw [pow_succ]
    rcases exists_block hne with ⟨i, hd, h⟩ | ⟨i, j, hij, hd, hd', h⟩
    · rw [stdElt_eq_mul_σ hd]
      exact Submodule.mul_mem_mul (ih _ (by omega))
        (Submodule.subset_span (Or.inl (Or.inr ⟨i, rfl⟩)))
    · rw [stdElt_eq_mul_σ hd, stdElt_eq_mul_σ hd', mul_assoc]
      exact Submodule.mul_mem_mul (ih _ (by omega)) (σ_mul_σ_succ_mem K q qi m i j hij)

/-- **The photon filtration, exactly.** `F₁^k` is the span of the `T_w` with
`blockLen w ≤ k`. -/
theorem photonSpace_pow_eq (k : ℕ) :
    photonSpace K q qi m ^ k = blockFiltration K q qi m k := by
  refine le_antisymm (photonSpace_pow_le k) (Submodule.span_le.mpr ?_)
  rintro _ ⟨w, hw, rfl⟩
  exact stdElt_mem_photonSpace_pow k w hw

variable (K q qi m)

/-- `F₁^k` is free of rank the number of permutations of block length at most `k`. -/
theorem finrank_photonSpace_pow [Nontrivial K] (k : ℕ) :
    Module.finrank K (photonSpace K q qi m ^ k : Submodule K (Hecke K q qi m))
      = (Finset.univ.filter fun w : Perm (Fin (m + 1)) => blockLen w ≤ k).card := by
  have hli := (stdElt_linearIndependent_any (K := K) q qi m).comp
    (Subtype.val : {w : Perm (Fin (m + 1)) // blockLen w ≤ k} → _) Subtype.val_injective
  rw [photonSpace_pow_eq, blockFiltration, Set.image_eq_range, ← Fintype.card_subtype]
  exact finrank_span_eq_card hli

/-- **The lower bound.** `F₁^k` does not contain `T_{w₀}` for `k < ⌊n²/4⌋`. -/
theorem stdElt_rev_not_mem [Nontrivial K] {k : ℕ} (hk : k < (m + 1) ^ 2 / 4) :
    stdElt m (Fin.revPerm : Perm (Fin (m + 1))) ∉ photonSpace K q qi m ^ k := by
  intro h
  have h2 := photonSpace_pow_le k h
  refine (stdElt_linearIndependent_any (K := K) q qi m).notMem_span_image (fun hmem => ?_) h2
  have : blockLen (Fin.revPerm : Perm (Fin (m + 1))) ≤ k := hmem
  rw [blockLen_rev_eq_sum, sum_ceil_half] at this
  omega

/-- **The photon stopping depth is `⌊n²/4⌋`** (`n = m + 1`): it is the least `k` with
`F₁^k = H_n(q)`, over every nontrivial commutative ring and for all `q, qi`. -/
theorem photon_stopping_depth [Nontrivial K] :
    IsLeast {k : ℕ | photonSpace K q qi m ^ k = ⊤} ((m + 1) ^ 2 / 4) := by
  refine ⟨photonSpace_pow_eq_top K q qi m, fun k hk => not_lt.mp fun hlt => ?_⟩
  refine stdElt_rev_not_mem K q qi m hlt ?_
  have hk' : photonSpace K q qi m ^ k = ⊤ := hk
  rw [hk']; exact Submodule.mem_top

/-- `blockLen` never exceeds `⌊n²/4⌋`. -/
theorem blockLen_le {m : ℕ} (w : Perm (Fin (m + 1))) : blockLen w ≤ (m + 1) ^ 2 / 4 := by
  rw [← sum_ceil_half, ← blockLen_rev_eq_sum]
  refine Finset.sum_le_sum fun v _ => ?_
  have h : rightInv w v ≤ rightInv Fin.revPerm v := by
    refine Finset.card_le_card fun y hy => ?_
    have h1 := (Finset.mem_filter.mp hy).2.1
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, by simpa using h1⟩
  omega

/-- The named statement holds, without its hypotheses on `q`. -/
theorem photonStoppingDepthConj : PhotonStoppingDepthConj K q qi m := by
  intro _ hq
  haveI : Nontrivial K := ⟨⟨q ^ 1, 1, hq 1 one_pos⟩⟩
  exact photon_stopping_depth K q qi m

end QOU.PhotonStoppingDepth
