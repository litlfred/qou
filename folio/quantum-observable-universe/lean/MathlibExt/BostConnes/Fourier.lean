import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import MathlibExt.BostConnes.PeriodicFunctions
import MathlibExt.BostConnes.RootSystem

/-!
# The Fourier transform on `ℚ/ℤ` over a commutative ring

Let `R` be a commutative ring and `φ : ℚ/ℤ → (R, ·)` a homomorphism with `Φ_N(φ(1/N)) = 0` for every
`N ≥ 1`. The *wave* of `γ ∈ ℚ/ℤ` is the periodic function `x ↦ φ(x γ)`. Waves multiply as the
elements of `ℚ/ℤ` add, so they define a map of algebras `R[ℚ/ℤ] → PerR R` (`waveMap`).

* `sum_eq_zero`: `∑_{j < N} φ(j δ) = 0` when `N δ = 0` and `δ ≠ 0`;
* `waveMap_injective`: `waveMap` is injective if no `N ≥ 1` is a zero divisor in `R`;
* `waveMap_surjective`: `waveMap` is surjective if every `N ≥ 1` is a unit in `R`;
* `waveEquiv`: in that case it is an isomorphism, the Fourier transform;
* `natCast_smul_shift_wave`: `n · shift n (wave γ) = ∑_{n δ = γ} wave δ`, over every `R`. This is the
  relation `μ_n e(γ) μ_n^* = n⁻¹ ∑_{n δ = γ} e(δ)` of Bost and Connes without the division.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Polynomial Finset

variable {R : Type*} [CommRing R]

/-- A geometric sum at a root of a cyclotomic polynomial. -/
theorem sum_pow_eq_zero {ζ : R} {N k : ℕ} (hN : 0 < N) (hζ : aeval ζ (cyclotomic N ℤ) = 0)
    (hk : ¬ N ∣ k) : ∑ j ∈ range N, (ζ ^ k) ^ j = 0 := by
  haveI : NeZero N := ⟨hN.ne'⟩
  haveI : IsCyclotomicExtension {N} ℚ (CyclotomicField N ℚ) := CyclotomicField.isCyclotomicExtension N ℚ
  have h : IsPrimitiveRoot (IsCyclotomicExtension.zeta N ℚ (CyclotomicField N ℚ)) N :=
    IsCyclotomicExtension.zeta_spec N ℚ _
  set η := IsCyclotomicExtension.zeta N ℚ (CyclotomicField N ℚ)
  obtain ⟨Q, hQ⟩ := cyclotomic_dvd_int hN h (∑ j ∈ range N, (X ^ k) ^ j) (by
    simp only [map_sum, map_pow, aeval_X]
    have h1 : η ^ k - 1 ≠ 0 := sub_ne_zero.2 fun h2 => hk ((h.pow_eq_one_iff_dvd k).1 h2)
    refine (mul_eq_zero.1 ?_).resolve_right h1
    rw [geom_sum_mul, ← pow_mul, mul_comm, pow_mul, h.pow_eq_one, one_pow, sub_self])
  have h2 := congrArg (aeval ζ) hQ
  simpa only [map_sum, map_pow, aeval_X, map_mul, hζ, zero_mul] using h2

theorem nsmul_unitFrac_self {N : ℕ} (hN : 0 < N) : N • unitFrac N = 0 := by
  rw [unitFrac, nsmul_mk, natCast_mul_inv hN]
  exact mk_eq_mk.2 ⟨-1, by norm_num⟩

theorem exists_eq_nsmul_unitFrac {N : ℕ} (hN : 0 < N) {δ : QmodZ} (h : N • δ = 0) :
    ∃ k : ℕ, k < N ∧ δ = k • unitFrac N := by
  obtain ⟨j, hj⟩ := exists_div_of_smul_eq hN (δ := 0) (δ' := δ) (by rw [h, smul_zero])
  have hN' : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
  have h1 : (((j % N).toNat : ℕ) : ℤ) = j % N := Int.toNat_of_nonneg (Int.emod_nonneg _ hN')
  refine ⟨(j % N).toNat, by zify; rw [h1]; exact Int.emod_lt_of_pos _ (by exact_mod_cast hN), ?_⟩
  have h2 : δ = j • unitFrac N := by
    rw [hj, zero_add, unitFrac, ← QuotientAddGroup.mk_zsmul, zsmul_eq_mul, div_eq_mul_inv]
  rw [h2, ← natCast_zsmul, h1]
  conv_lhs => rw [← Int.emod_add_mul_ediv j N]
  rw [add_zsmul, mul_comm, mul_zsmul, natCast_zsmul, nsmul_unitFrac_self hN, smul_zero, add_zero]

/-- The elements of order dividing `N` are the `j / N`, `0 ≤ j < N`. -/
theorem nsmul_unitFrac_inj {N i j : ℕ} (hi : i < N) (hj : j < N)
    (h : i • unitFrac N = j • unitFrac N) : i = j := by
  have hN : 0 < N := (Nat.zero_le _).trans_lt hi
  rw [unitFrac, nsmul_mk, nsmul_mk, mk_eq_mk] at h
  obtain ⟨z, hz⟩ := h
  have hz' : (j : ℚ) = i + N * z := by
    linear_combination (N : ℚ) * hz + (i - j : ℚ) * natCast_mul_inv hN
  have hz'' : (j : ℤ) = i + N * z := by exact_mod_cast hz'
  have h1 : (j : ℤ) % N = i % N := by rw [hz'', Int.add_mul_emod_self_left]
  have h2 : j % N = i % N := by exact_mod_cast h1
  rwa [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj, eq_comm] at h2

variable (φ : Multiplicative QmodZ →* R)

/-- `φ` in additive notation. -/
def chr (γ : QmodZ) : R := φ (Multiplicative.ofAdd γ)

@[simp] theorem chr_zero : chr φ 0 = 1 := φ.map_one

theorem chr_add (γ δ : QmodZ) : chr φ (γ + δ) = chr φ γ * chr φ δ := φ.map_mul _ _

theorem chr_nsmul (n : ℕ) (γ : QmodZ) : chr φ (n • γ) = chr φ γ ^ n := map_nsmul_pow φ n γ

theorem exists_order (γ : QmodZ) : ∃ N : ℕ, 0 < N ∧ N • γ = 0 := by
  obtain ⟨N, hN, j, rfl⟩ := exists_unitFrac γ
  exact ⟨N, hN, by rw [smul_comm, nsmul_unitFrac_self hN, smul_zero]⟩

/-- The periodic function `x ↦ φ(x γ)`. -/
def waveR (γ : QmodZ) : PerR R := ⟨fun x => chr φ (x • γ), by
  obtain ⟨N, hN, h⟩ := exists_order γ
  refine ⟨N, hN, fun x => ?_⟩
  change chr φ ((x + (N : ℤ)) • γ) = chr φ (x • γ)
  rw [add_zsmul, natCast_zsmul, h, add_zero]⟩

theorem waveR_apply (γ : QmodZ) (x : ℤ) : waveR φ γ x = chr φ (x • γ) := rfl

/-- `γ ↦ wave γ` as a homomorphism. -/
def waveHom : Multiplicative QmodZ →* PerR R where
  toFun γ := waveR φ (Multiplicative.toAdd γ)
  map_one' := PerR.ext' fun x => (congrArg (chr φ) (smul_zero x)).trans (chr_zero φ)
  map_mul' _ _ := PerR.ext' fun x => (congrArg (chr φ) (smul_add x _ _)).trans (chr_add φ _ _)

/-- **The Fourier transform** `R[ℚ/ℤ] → PerR R`. -/
noncomputable def waveMap : AddMonoidAlgebra R QmodZ →ₐ[R] PerR R := groupMap R (waveHom φ)

theorem waveMap_single (γ : QmodZ) (a : R) :
    waveMap φ (AddMonoidAlgebra.single γ a) = a • waveR φ γ := groupMap_single _ _ _

theorem waveMap_apply (f : AddMonoidAlgebra R QmodZ) (x : ℤ) :
    waveMap φ f x = f.coeff.sum fun γ a => a * chr φ (x • γ) := by
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => rw [map_zero]; rfl
  | add f g hf hg =>
    rw [map_add, PerR.add_apply, hf, hg, AddMonoidAlgebra.coeff_add]
    exact (Finsupp.sum_add_index' (h := fun γ (a : R) => a * chr φ (x • γ))
      (fun _ => zero_mul _) fun _ _ _ => add_mul _ _ _).symm
  | single γ a =>
    refine (congrArg (fun h : PerR R => h x) (waveMap_single φ γ a)).trans ?_
    rw [AddMonoidAlgebra.coeff_single]
    exact (Finsupp.sum_single_index (h := fun γ (a : R) => a * chr φ (x • γ)) (zero_mul _)).symm

variable {φ} (hφ : ∀ N : ℕ, 0 < N → aeval (chr φ (unitFrac N)) (cyclotomic N ℤ) = 0)
include hφ

/-- **Orthogonality.** -/
theorem sum_eq_zero {N : ℕ} (hN : 0 < N) {δ : QmodZ} (h : N • δ = 0) (h0 : δ ≠ 0) :
    ∑ j ∈ range N, chr φ (j • δ) = 0 := by
  obtain ⟨k, hk, rfl⟩ := exists_eq_nsmul_unitFrac hN h
  refine Eq.trans (sum_congr rfl fun j _ => ?_) (sum_pow_eq_zero hN (hφ N hN) (k := k) fun hd => ?_)
  · rw [chr_nsmul, chr_nsmul]
  · rw [Nat.eq_zero_of_dvd_of_lt hd hk, zero_smul] at h0
    exact h0 rfl

/-- The Fourier transform is injective if no positive integer is a zero divisor. -/
theorem waveMap_injective (hR : ∀ N : ℕ, 0 < N → ∀ a : R, (N : R) * a = 0 → a = 0) :
    Function.Injective (waveMap φ) := by
  rw [injective_iff_map_eq_zero]
  intro f hf
  refine AddMonoidAlgebra.ext <| Finsupp.ext fun δ₀ => ?_
  -- a common order `N` of the differences
  choose o ho ho' using exists_order
  set N := ∏ δ ∈ f.coeff.support, o (δ - δ₀) with hNdef
  have hN : 0 < N := prod_pos fun δ _ => ho _
  have hd : ∀ δ ∈ f.coeff.support, N • (δ - δ₀) = 0 := fun δ hδ => by
    obtain ⟨m, hm⟩ := dvd_prod_of_mem (fun δ => o (δ - δ₀)) hδ
    rw [hNdef, hm, mul_comm, mul_smul, ho', smul_zero]
  refine hR N hN _ ?_
  have h1 : ∀ j : ℕ, f.coeff.sum (fun γ a => a * chr φ (j • (γ - δ₀))) = 0 := fun j => by
    have h2 := congrArg (fun h : PerR R => h (j : ℤ) * chr φ (j • -δ₀)) hf
    simp only [waveMap_apply, PerR.zero_apply, zero_mul] at h2
    rw [← h2, Finsupp.sum, Finsupp.sum, sum_mul]
    refine sum_congr rfl fun γ _ => ?_
    rw [mul_assoc, ← chr_add, natCast_zsmul, ← smul_add, ← sub_eq_add_neg]
  have h3 : ∑ j ∈ range N, f.coeff.sum (fun γ a => a * chr φ (j • (γ - δ₀))) = 0 :=
    Finset.sum_eq_zero fun j _ => h1 j
  simp only [Finsupp.sum] at h3
  rw [sum_comm] at h3
  simp only [← mul_sum] at h3
  rw [sum_eq_single δ₀] at h3
  · simp only [sub_self, smul_zero, chr_zero, sum_const, card_range, nsmul_eq_mul, mul_one] at h3
    rwa [mul_comm]
  · intro δ hδ hne
    rw [sum_eq_zero hφ hN (hd δ hδ) (sub_ne_zero.2 hne), mul_zero]
  · intro h
    rw [Finsupp.notMem_support_iff.1 h, zero_mul]

/-- The Fourier transform is surjective if every positive integer is a unit. -/
theorem waveMap_surjective (hR : ∀ N : ℕ, 0 < N → IsUnit (N : R)) :
    Function.Surjective (waveMap φ) := by
  intro h
  obtain ⟨N, hN, H⟩ := h.2
  obtain ⟨u, hu⟩ := hR N hN
  let c : ℕ → R := fun j => ((u⁻¹ : Rˣ) : R) * ∑ y ∈ range N, h (y : ℤ) * chr φ (j • -(y • unitFrac N))
  refine ⟨∑ j ∈ range N, AddMonoidAlgebra.single (j • unitFrac N) (c j), PerR.ext' fun x => ?_⟩
  -- the value at `x` is the value at the residue `r` of `x`
  have hN' : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
  obtain ⟨r, hr, z, rfl⟩ : ∃ r : ℕ, r < N ∧ ∃ z : ℤ, x = r + z * N := by
    have h1 : (((x % N).toNat : ℕ) : ℤ) = x % N := Int.toNat_of_nonneg (Int.emod_nonneg _ hN')
    refine ⟨(x % N).toNat, by zify; rw [h1]; exact Int.emod_lt_of_pos _ (by exact_mod_cast hN),
      x / N, ?_⟩
    rw [h1, mul_comm]; exact (Int.emod_add_mul_ediv x N).symm
  have hx : ∀ j : ℕ, ((r + z * N : ℤ)) • (j • unitFrac N) = j • (r • unitFrac N) := fun j => by
    rw [add_zsmul, mul_zsmul, natCast_zsmul, natCast_zsmul, smul_comm N j, nsmul_unitFrac_self hN,
      smul_zero, smul_zero, add_zero, smul_comm]
  have hpx : h (r + z * N : ℤ) = h (r : ℤ) := H.int_mul z r
  rw [hpx, map_sum, PerR.sum_apply]
  have h2 : ∀ j ∈ range N, waveMap φ (AddMonoidAlgebra.single (j • unitFrac N) (c j))
      (r + z * N : ℤ) = ((u⁻¹ : Rˣ) : R) *
        ∑ y ∈ range N, h (y : ℤ) * chr φ (j • (r • unitFrac N - y • unitFrac N)) := fun j _ => by
    rw [waveMap_single, PerR.smul_apply, waveR_apply, hx, mul_assoc, sum_mul]
    refine congrArg _ (sum_congr rfl fun y _ => ?_)
    rw [mul_assoc, ← chr_add, ← smul_add, add_comm, ← sub_eq_add_neg]
  rw [sum_congr rfl h2, ← mul_sum, sum_comm]
  simp only [← mul_sum]
  rw [sum_eq_single r]
  · simp only [sub_self, smul_zero, chr_zero, sum_const, card_range, nsmul_eq_mul, mul_one]
    rw [← hu, mul_comm (h _), Units.inv_mul_cancel_left]
  · intro y hy hne
    rw [sum_eq_zero hφ hN ?_ (sub_ne_zero.2 fun e => hne
      (nsmul_unitFrac_inj (mem_range.1 hy) hr e.symm)), mul_zero]
    rw [smul_sub, smul_comm N r, smul_comm N y, nsmul_unitFrac_self hN, smul_zero, smul_zero, sub_zero]
  · intro h'
    exact absurd (mem_range.2 hr) h'

/-- **The Fourier transform is an isomorphism `R[ℚ/ℤ] ≃ PerR R`** when every positive integer is a
unit in `R`. -/
noncomputable def waveEquiv (hR : ∀ N : ℕ, 0 < N → IsUnit (N : R)) :
    AddMonoidAlgebra R QmodZ ≃ₐ[R] PerR R :=
  AlgEquiv.ofBijective (waveMap φ)
    ⟨waveMap_injective hφ fun N hN _ h => (hR N hN).mul_right_eq_zero.1 h, waveMap_surjective hφ hR⟩

/-- **The waves are linearly independent** when no positive integer is a zero divisor in `R`. -/
theorem linearIndependent_waveR (hR : ∀ N : ℕ, 0 < N → ∀ a : R, (N : R) * a = 0 → a = 0) :
    LinearIndependent R (waveR φ) := by
  have h : ∀ f : QmodZ →₀ R, Finsupp.linearCombination R (waveR φ) f =
      waveMap φ ((AddMonoidAlgebra.coeffLinearEquiv R).symm f) := by
    intro f
    induction f using Finsupp.induction_linear with
    | zero => rw [map_zero]; exact (map_zero (waveMap φ)).symm
    | add f g hf hg => rw [map_add, hf, hg, map_add, map_add]
    | single γ a => rw [Finsupp.linearCombination_single]; exact (waveMap_single φ γ a).symm
  exact fun f g e => (AddMonoidAlgebra.coeffLinearEquiv R).symm.injective
    (waveMap_injective hφ hR (((h f).symm.trans e).trans (h g)))

/-- **The waves span the periodic functions** when every positive integer is a unit in `R`. -/
theorem span_waveR (hR : ∀ N : ℕ, 0 < N → IsUnit (N : R)) :
    Submodule.span R (Set.range (waveR φ)) = ⊤ := by
  refine Submodule.eq_top_iff'.2 fun h => ?_
  obtain ⟨f, rfl⟩ := waveMap_surjective hφ hR h
  induction f using AddMonoidAlgebra.induction_linear with
  | zero => exact (map_zero (waveMap φ)).symm ▸ Submodule.zero_mem _
  | add f g hf hg => exact (map_add (waveMap φ) f g).symm ▸ Submodule.add_mem _ hf hg
  | single γ a =>
    exact (waveMap_single φ γ a).symm ▸ Submodule.smul_mem _ _ (Submodule.subset_span ⟨γ, rfl⟩)

/-- **`n · shift n (wave γ) = ∑_{n δ = γ} wave δ`**, over every commutative ring. -/
theorem natCast_smul_shift_wave {n : ℕ} (hn : 0 < n) (γ : QmodZ) :
    (n : R) • PerR.shift R n hn (waveR φ γ) = ∑ δ ∈ divs n hn γ, waveR φ δ := by
  refine PerR.ext' fun x => ?_
  rw [PerR.smul_apply, PerR.sum_apply]
  simp only [waveR_apply]
  by_cases hx : (n : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hx
    rw [PerR.shift_mul_apply, waveR_apply, sum_congr rfl fun δ hδ => show chr φ ((n * y : ℤ) • δ) =
      chr φ (y • γ) by rw [mul_comm, mul_zsmul, natCast_zsmul, mem_divs.1 hδ], sum_const, card_divs,
      nsmul_eq_mul]
  · rw [PerR.shift_of_not_dvd hn _ hx, mul_zero]
    obtain ⟨δ₀, h₀⟩ : (divs n hn γ).Nonempty := card_pos.1 (by rw [card_divs]; exact hn)
    have h₀' := mem_divs.1 h₀
    have e : ∑ δ ∈ divs n hn γ, chr φ (x • δ) =
        ∑ j ∈ range n, chr φ (x • δ₀) * chr φ (j • (x • unitFrac n)) := by
      refine (sum_bij (fun j _ => δ₀ + j • unitFrac n) (fun j _ => ?_) (fun i hi j hj h => ?_)
        (fun δ hδ => ?_) fun j _ => ?_).symm
      · rw [mem_divs, smul_add, h₀', smul_comm, nsmul_unitFrac_self hn, smul_zero, add_zero]
      · exact nsmul_unitFrac_inj (mem_range.1 hi) (mem_range.1 hj) (add_left_cancel h)
      · obtain ⟨k, hk, hk'⟩ := exists_eq_nsmul_unitFrac hn (δ := δ - δ₀) (by
          rw [smul_sub, mem_divs.1 hδ, h₀', sub_self])
        exact ⟨k, mem_range.2 hk, (congrArg (δ₀ + ·) hk'.symm).trans (add_sub_cancel _ _)⟩
      · rw [← chr_add, smul_add, smul_comm x j]
    rw [e, ← mul_sum, sum_eq_zero hφ hn ?_ ?_, mul_zero]
    · rw [smul_comm, nsmul_unitFrac_self hn, smul_zero]
    · intro h
      rw [unitFrac, ← QuotientAddGroup.mk_zsmul, zsmul_eq_mul] at h
      obtain ⟨z, hz⟩ := mk_eq_mk.1 (h.trans (QuotientAddGroup.mk_zero _).symm)
      refine hx ⟨-z, ?_⟩
      have : (x : ℚ) = n * (-z : ℤ) := by
        push_cast
        linear_combination -(n : ℚ) * hz - (x : ℚ) * natCast_mul_inv hn
      exact_mod_cast this

end BostConnes
