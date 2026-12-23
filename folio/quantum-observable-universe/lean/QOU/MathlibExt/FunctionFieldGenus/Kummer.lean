import QOU.MathlibExt.FunctionFieldGenus.DiagonalBasis
import Mathlib.RingTheory.PowerBasis
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed

/-!
# The genus of a Kummer cover of the line

`k` contains a primitive `n`-th root of unity and `n ≠ 0` in `k`. `F = k(x)(y)` has degree `n`
over `k(x)`, with `y ^ n = c ∏ pⱼ ^ eⱼ`, the `pⱼ` distinct monic irreducible polynomials,
`eⱼ ∈ ℤ`. With `dⱼ = deg pⱼ` and
`Nᵢ = ∑ⱼ dⱼ ⌊i eⱼ / n⌋ + ⌊-i (∑ⱼ eⱼ dⱼ) / n⌋`,

* `genus_kummer`: `genus k F = ∑_{i < n} max(0, -1 - Nᵢ)`;
* `constDeg_kummer`: `dim_k L(0) = ∑_{i < n} max(0, Nᵢ + 1)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

section powerFree

variable {k : Type*} [Field k] {J : Type*} [Fintype J] [DecidableEq J]

/-- A product of `n`-th-power-free powers of distinct primes is `n`-th-power-free. -/
theorem not_pow_dvd_prod {p : J → k[X]} (hp : ∀ j, Irreducible (p j)) (hm : ∀ j, (p j).Monic)
    (hinj : Function.Injective p) {n : ℕ} {r : J → ℕ} (hr : ∀ j, r j < n) (hn : n ≠ 0)
    {π : k[X]} (hπ : Irreducible π) : ¬ π ^ n ∣ ∏ j, p j ^ r j := by
  intro h
  have hπ' := hπ.prime
  have h1 : π ∣ ∏ j, p j ^ r j := (dvd_pow_self π hn).trans h
  obtain ⟨j, -, hj⟩ := (Prime.dvd_finset_prod_iff hπ' _).1 h1
  have hj' : π ∣ p j := hπ'.dvd_of_dvd_pow hj
  have hass : Associated π (p j) := hπ.associated_of_dvd (hp j) hj'
  have h2 : IsCoprime (π ^ n) (∏ i ∈ Finset.univ.erase j, p i ^ r i) := by
    refine IsCoprime.pow_left (IsCoprime.prod_right fun i hi => IsCoprime.pow_right ?_)
    refine (Irreducible.coprime_iff_not_dvd hπ).2 fun hd => ?_
    have h3 : Associated (p j) (p i) := hass.symm.trans (hπ.associated_of_dvd (hp i) hd)
    exact (Finset.mem_erase.1 hi).1 (hinj (eq_of_monic_of_associated (hm j) (hm i) h3)).symm
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ j)] at h
  have h4 := h2.dvd_of_dvd_mul_right h
  have h5 : (p j) ^ n ∣ (p j) ^ r j := ((hass.pow_pow).dvd_iff_dvd_left).1 h4
  have h6 := (pow_dvd_pow_iff (hp j).ne_zero (hp j).not_isUnit).1 h5
  exact absurd (hr j) (not_lt.2 h6)

/-- If `u` is `n`-th-power-free and `c ^ n u` is a polynomial, then so is `c`. -/
theorem mem_polySub_of_pow_mul {n : ℕ} {u : k[X]}
    (hu : ∀ π : k[X], Irreducible π → ¬ π ^ n ∣ u) (c : RatFunc k) :
    c ^ n * algebraMap k[X] (RatFunc k) u ∈ polySub k ↔ c ∈ polySub k := by
  constructor
  · rintro ⟨q, hq⟩
    change algebraMap k[X] (RatFunc k) q = _ at hq
    have hd := c.denom_ne_zero
    have hd' : algebraMap k[X] (RatFunc k) c.denom ≠ 0 := by simpa using hd
    have h1 : c.num ^ n * u = q * c.denom ^ n := by
      apply IsFractionRing.injective k[X] (RatFunc k)
      rw [map_mul, map_mul, map_pow, map_pow, hq]
      have h0 : c * algebraMap k[X] (RatFunc k) c.denom = algebraMap k[X] (RatFunc k) c.num := by
        exact ((div_eq_iff hd').1 (RatFunc.num_div_denom c)).symm
      rw [← h0]; ring
    have h2 : c.denom ^ n ∣ u :=
      (c.isCoprime_num_denom.symm.pow).dvd_of_dvd_mul_left (h1 ▸ Dvd.intro_left q rfl)
    have h3 : IsUnit c.denom := by
      by_contra hnu
      obtain ⟨π, hπ, hdvd⟩ := WfDvdMonoid.exists_irreducible_factor hnu hd
      exact hu π hπ ((pow_dvd_pow_of_dvd hdvd n).trans h2)
    have h4 : c.denom = 1 := (RatFunc.monic_denom c).eq_one_of_isUnit h3
    refine ⟨c.num, ?_⟩
    change algebraMap k[X] (RatFunc k) c.num = c
    conv_rhs => rw [← RatFunc.num_div_denom c, h4, map_one, div_one]
  · rintro ⟨p, rfl⟩
    exact ⟨p ^ n * u, by
      change algebraMap k[X] (RatFunc k) _ = algebraMap k[X] (RatFunc k) p ^ n * _
      rw [map_mul, map_pow]⟩

end powerFree

section integral

variable {A K₀ F : Type*} [CommRing A] [IsDomain A] [IsIntegrallyClosed A] [Field K₀] [Algebra A K₀]
  [IsFractionRing A K₀] [Field F] [Algebra K₀ F] [Algebra A F] [IsScalarTower A K₀ F]

/-- `w` with `w ^ n = r ∈ K₀` is integral over `A` when `r ∈ A`. -/
theorem isIntegral_iff_of_pow {n : ℕ} (hn : 0 < n) {w : F} {r : K₀}
    (h : w ^ n = algebraMap K₀ F r) : IsIntegral A w ↔ r ∈ Set.range (algebraMap A K₀) := by
  have h1 : IsIntegral A w ↔ IsIntegral A (w ^ n) := ⟨fun h => h.pow n, fun h => h.of_pow hn⟩
  rw [h1, h, isIntegral_algebraMap_iff (algebraMap K₀ F).injective]
  exact IsIntegrallyClosed.isIntegral_iff

variable {n : ℕ} {ζ : K₀} (hζ : IsPrimitiveRoot ζ n) (hn : (n : K₀) ≠ 0)
  (hζA : ζ ∈ Set.range (algebraMap A K₀)) (hnA : ((n : K₀))⁻¹ ∈ Set.range (algebraMap A K₀))
  (pb : PowerBasis K₀ F) (hdim : pb.dim = n) {f : K₀} (hf : pb.gen ^ n = algebraMap K₀ F f)

include hdim hf in
theorem minpoly_kummer (hn0 : 0 < n) : minpoly K₀ pb.gen = X ^ n - C f := by
  symm
  refine minpoly.unique' K₀ pb.gen (monic_X_pow_sub_C f hn0.ne') (by simp [hf]) ?_
  intro q hq
  by_contra hcon
  push_neg at hcon
  obtain ⟨h0, h1⟩ := hcon
  have h2 := minpoly.degree_le_of_ne_zero K₀ pb.gen h0 h1
  rw [degree_X_pow_sub_C hn0, ← hdim, ← pb.natDegree_minpoly,
    ← degree_eq_natDegree (minpoly.ne_zero pb.isIntegral_gen)] at hq
  exact absurd hq (not_lt.2 h2)

include hζ hdim hf in
/-- The automorphisms `y ↦ ζ ^ j y`. -/
theorem exists_kummer_hom (hn0 : 0 < n) (j : ℕ) :
    ∃ σ : F →ₐ[K₀] F, σ pb.gen = algebraMap K₀ F (ζ ^ j) * pb.gen := by
  refine ⟨pb.lift (algebraMap K₀ F (ζ ^ j) * pb.gen) ?_, pb.lift_gen _ _⟩
  rw [minpoly_kummer pb hdim hf hn0]
  simp only [map_sub, map_pow, aeval_X, aeval_C, mul_pow, hf]
  rw [← map_pow, ← map_pow, ← pow_mul, mul_comm j n, pow_mul, hζ.pow_eq_one, one_pow, map_one,
    one_mul, sub_self]

include hζ hn hζA hnA hdim hf in
/-- **Integrality is checked on each power of `y`.** -/
theorem isIntegral_sum_iff (c : Fin n → K₀) :
    IsIntegral A (∑ i, algebraMap K₀ F (c i) * pb.gen ^ (i : ℕ)) ↔
      ∀ i, IsIntegral A (algebraMap K₀ F (c i) * pb.gen ^ (i : ℕ)) := by
  refine ⟨fun h i => ?_, fun h => IsIntegral.sum _ fun i _ => h i⟩
  have hn0 : 0 < n := i.pos
  have hζ0 : ζ ≠ 0 := hζ.ne_zero hn0.ne'
  have hint : ∀ a ∈ Set.range (algebraMap A K₀), IsIntegral A (algebraMap K₀ F a) := by
    rintro _ ⟨a, rfl⟩
    rw [← IsScalarTower.algebraMap_apply]; exact isIntegral_algebraMap
  choose σ hσ using exists_kummer_hom hζ pb hdim hf hn0
  have hinv : IsIntegral A (algebraMap K₀ F ζ⁻¹) := by
    have : ζ⁻¹ = ζ ^ (n - 1) := by
      refine inv_eq_of_mul_eq_one_right ?_
      rw [← pow_succ', Nat.sub_add_cancel hn0, hζ.pow_eq_one]
    rw [this, map_pow]; exact (hint _ hζA).pow _
  have h1 : IsIntegral A (algebraMap K₀ F (n : K₀)⁻¹ *
      ∑ j ∈ Finset.range n, algebraMap K₀ F (ζ⁻¹) ^ (i * j) *
        σ j (∑ l, algebraMap K₀ F (c l) * pb.gen ^ (l : ℕ))) := by
    refine (hint _ hnA).mul (IsIntegral.sum _ fun j _ => (hinv.pow _).mul ?_)
    exact h.map ((σ j).restrictScalars A)
  convert h1 using 1
  have h2 : ∀ j ∈ Finset.range n, algebraMap K₀ F (ζ⁻¹) ^ (i * j) *
      σ j (∑ l, algebraMap K₀ F (c l) * pb.gen ^ (l : ℕ)) =
      ∑ l : Fin n, algebraMap K₀ F ((ζ⁻¹ ^ (i : ℕ) * ζ ^ (l : ℕ)) ^ j) *
        (algebraMap K₀ F (c l) * pb.gen ^ (l : ℕ)) := by
    intro j _
    rw [map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [map_mul, map_pow, AlgHom.commutes, hσ, mul_pow]
    simp only [map_mul, map_pow]
    ring
  rw [Finset.sum_congr rfl h2, Finset.sum_comm]
  have h3 : ∀ l : Fin n, ∑ j ∈ Finset.range n, algebraMap K₀ F ((ζ⁻¹ ^ (i : ℕ) * ζ ^ (l : ℕ)) ^ j) *
      (algebraMap K₀ F (c l) * pb.gen ^ (l : ℕ)) =
      if l = i then algebraMap K₀ F n * (algebraMap K₀ F (c l) * pb.gen ^ (l : ℕ)) else 0 := by
    intro l
    rw [← Finset.sum_mul, ← map_sum]
    split_ifs with hl
    · rw [hl, ← mul_pow, inv_mul_cancel₀ hζ0]; simp
    · have hne : ζ⁻¹ ^ (i : ℕ) * ζ ^ (l : ℕ) ≠ 1 := by
        intro h
        rw [inv_pow, inv_mul_eq_one₀ (pow_ne_zero _ hζ0)] at h
        exact hl (Fin.ext (hζ.pow_inj i.2 l.2 h)).symm
      have hz : ∑ j ∈ Finset.range n, (ζ⁻¹ ^ (i : ℕ) * ζ ^ (l : ℕ)) ^ j = 0 := by
        have h4 : (ζ⁻¹ ^ (i : ℕ) * ζ ^ (l : ℕ)) ^ n = 1 := by
          rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm _ n, mul_comm _ n, pow_mul, pow_mul, inv_pow,
            hζ.pow_eq_one, inv_one, one_pow, one_pow, one_mul]
        refine (mul_eq_zero.1 ((geom_sum_mul _ n).trans ?_)).resolve_right (sub_ne_zero.2 hne)
        rw [h4, sub_self]
      rw [hz, map_zero, zero_mul]
  rw [Finset.sum_congr rfl fun l _ => h3 l, Finset.sum_ite_eq' Finset.univ i, if_pos (Finset.mem_univ i),
    ← mul_assoc, ← map_mul, inv_mul_cancel₀ hn, map_one, one_mul]

end integral

end RiemannRoch
