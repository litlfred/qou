import QOU.MathlibExt.BringGenus.NotHyperelliptic
import QOU.MathlibExt.BringGenus.PoleDegree
import QOU.MathlibExt.BringGenus.BaseChangeDegree

/-!
# Bring's curve has no function of degree 2, over any field with `2 ≠ 0 ≠ 5`

`IsBring.finrank_L_eq_one'`: no hypothesis on roots of unity. If `l(D) ≥ 2` for an effective `D`
of degree `≤ 2`, then `L(D)` contains `f` transcendental over `k` with `[F : k(f)] ≤ 2`
(`rank_coord_le`). Over `K = k(ζ₅)`, in the compositum `L = K · F`, `[L : K(f)] ≤ 2`
(`rank_baseChange_le`), so the pole divisor of `f` on `L` is effective of degree `≤ 2`
(`deg_poleDiv`) and contains `1, f`: `l ≥ 2`, against `IsBring.finrank_L_eq_one` over `K`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial

namespace RiemannRoch

namespace Hyperelliptic

/-- An extension of degree at most two is separable when `2 ≠ 0`. -/
theorem isSeparable_of_finrank_le_two {K L : Type*} [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] (h2 : (2 : K) ≠ 0) (hd : Module.finrank K L ≤ 2) :
    Algebra.IsSeparable K L := by
  refine ⟨fun z => ?_⟩
  have hint := Algebra.IsIntegral.isIntegral (R := K) z
  have hirr := minpoly.irreducible hint
  rw [IsSeparable, Polynomial.separable_iff_derivative_ne_zero hirr]
  have hdeg : (minpoly K z).natDegree ≤ 2 := (minpoly.natDegree_le z).trans hd
  have hpos : 0 < (minpoly K z).natDegree := minpoly.natDegree_pos hint
  have hm := minpoly.monic hint
  intro h0
  have h1 := congrArg (coeff · ((minpoly K z).natDegree - 1)) h0
  simp only [coeff_derivative, coeff_zero] at h1
  rw [Nat.sub_add_cancel hpos, hm.coeff_natDegree, one_mul] at h1
  interval_cases hd' : (minpoly K z).natDegree
  · norm_num at h1
  · norm_num at h1; exact h2 (by linear_combination h1)

/-- `l(D) ≥ 2` once `1` and a transcendental `x` lie in `L(D)`. -/
theorem two_le_finrank_L {k F : Type*} [Field k] [Field F] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D)
    {x : F} (hx : Transcendental k x) (hxD : x ∈ L k F D) : 2 ≤ Module.finrank k (L k F D) := by
  haveI : FiniteDimensional k (L k F D) := (riemann k F D).1
  have h1 : (1 : F) ∈ L k F D := L_mono hD one_mem_L_zero'
  have hli := linearIndependent_mul_pow hx (one_ne_zero' F) 2
  have hmem : ∀ i : Fin 2, (1 : F) * x ^ (i : ℕ) ∈ L k F D := by
    intro i; fin_cases i
    · simpa using h1
    · simpa using hxD
  have hcard := finrank_span_eq_card hli
  have hle : Module.finrank k (Submodule.span k (Set.range fun i : Fin 2 => (1 : F) * x ^ (i : ℕ)))
      ≤ Module.finrank k (L k F D) :=
    Submodule.finrank_mono (Submodule.span_le.2 (Set.range_subset_iff.2 hmem))
  rw [hcard, Fintype.card_fin] at hle
  exact hle

/-- **Bring's curve is not hyperelliptic, over any field with `2 ≠ 0 ≠ 5`.** For every
coordinate making an `IsBring` field `F` finite and separable over `k(y)`, every effective divisor
of degree at most 2 has `l(D) = 1`. -/
theorem IsBring.finrank_L_eq_one' {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
    [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
    [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F]
    {z : Fin 5 → F} (hz : IsBring k z) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0)
    (D : Divisor (chart₁ k F) (chart₂ k F)) (hD : 0 ≤ D) (hdeg : deg k D ≤ 2) :
    Module.finrank k (L k F D) = 1 := by
  by_contra hne
  have hk := hz.closed' h2 h5
  obtain ⟨f, hfD, hft⟩ := exists_transcendental k F hk D hD hne
  haveI : Fact (Transcendental k f) := ⟨hft⟩
  have hr : Module.rank (RatFunc k) (Rebase k F f) ≤ (2 : ℕ) :=
    rank_coord_le hD (d := 2) (by exact_mod_cast hdeg) hfD
  obtain ⟨K, _, _, _, _, ζ, hζ⟩ := exists_galois_zeta k h5
  haveI : Algebra.IsAlgebraic k K := Algebra.IsAlgebraic.of_finite k K
  obtain ⟨L', _, _, _, _, _, _, hL⟩ := exists_compositum k F K
  have hft' : Transcendental K (algebraMap F L' f) := transcendental_baseChange hft
  haveI : Fact (Transcendental K (algebraMap F L' f)) := ⟨hft'⟩
  set M := Rebase K L' (algebraMap F L' f)
  have hr' : Module.rank (RatFunc K) M ≤ (2 : ℕ) := rank_baseChange_le hL f 2 hr
  haveI : FiniteDimensional (RatFunc K) M :=
    Module.rank_lt_aleph0_iff.1 (hr'.trans_lt (Cardinal.nat_lt_aleph0 2))
  have hfr : Module.finrank (RatFunc K) M ≤ 2 := by
    have := Module.finrank_eq_rank (R := RatFunc K) (M := M)
    exact_mod_cast this ▸ hr'
  have h2K : (2 : K) ≠ 0 := ofNat_ne_zero_of h2
  have h2R : (2 : RatFunc K) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap K (RatFunc K))).2 h2K; rwa [map_ofNat] at this
  haveI : Algebra.IsSeparable (RatFunc K) M := isSeparable_of_finrank_le_two h2R hfr
  have hB0 : IsBring K fun i => algebraMap F L' (z i) := hz.baseChange hL
  have hB : IsBring K (F := M) fun i => algebraMap F L' (z i) := hB0
  have h1 := IsBring.finrank_L_eq_one (F := M) hB hζ h2K (ofNat_ne_zero_of h5)
    (poleDiv K M) (poleDiv_nonneg K M) (by rw [deg_poleDiv]; exact_mod_cast hfr)
  have hxM : Transcendental K (algebraMap K[X] M X) := by
    rw [Rebase.algebraMap_poly, aeval_X]; exact hft'
  have h2' := two_le_finrank_L (poleDiv K M) (poleDiv_nonneg K M) hxM (x_mem_L_poleDiv K M)
  omega

end Hyperelliptic

end RiemannRoch
