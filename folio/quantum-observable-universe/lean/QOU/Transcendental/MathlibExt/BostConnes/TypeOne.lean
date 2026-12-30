import QOU.Transcendental.MathlibExt.BostConnes.Theorem5CStar
import QOU.Transcendental.MathlibExt.BostConnes.VectorState

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The factors of the extreme KMS states for `β > 1` are of type I

For `β > 1` the GNS representation of an extreme KMS_β state `φ_{β,ρ}` is the multiple `Mult ℕ+ Fock` of the
irreducible representation of the Hecke algebra on `ℓ²(ℕ*)`, with the cyclic vector
`ω = (ζ(β)^{-1/2} n^{-β/2} δ_n)_n`. The von Neumann algebra that it generates is `B(ℓ²(ℕ*))`, acting on every
summand (`exists_typeOne`): a factor of type `I_∞`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env Per
open scoped ENNReal ComplexConjugate

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}

/-- **The representation of the Hecke algebra on `ℓ²(ℕ*)`.** -/
theorem exists_fockRep (h18 : BostConnesProp18 H μ e) (ρ : Qcyc →ₐ[ℚ] ℂ) :
    ∃ π : H →+* (Fock →L[ℂ] Fock), (∀ x, π (star x) = star (π x)) ∧ (∀ n, 0 < n → π (μ n) = fockMu n) ∧
      ∀ γ, π (e γ) = fockE ρ γ := by
  letI : Algebra ℚ (Fock →L[ℂ] Fock) := ratAlgebra _
  have hq : ∀ (q : ℚ) (x : Fock →L[ℂ] Fock), q • x = (q : ℂ) • x := fun _ _ => rfl
  haveI : StarModule ℚ (Fock →L[ℂ] Fock) := ⟨fun q x => by
    rw [hq, hq, star_trivial q]
    exact (star_smul (q : ℂ) x).trans (congrArg (· • star x) (map_ratCast (starRingEnd ℂ) q))⟩
  obtain ⟨f, ⟨h1, h2⟩, -⟩ := h18.2 (Fock →L[ℂ] Fock) _ _ (fock_relations ρ)
  exact ⟨(f : H →ₐ[ℚ] (Fock →L[ℂ] Fock)).toRingHom, fun x => map_star f x, h1, h2⟩

omit [Algebra ℚ H] [StarModule ℚ H] in
/-- The diagonal coefficients of a reduced monomial. -/
theorem fock_redMon {ρ : Qcyc →ₐ[ℚ] ℂ} {π : H →+* (Fock →L[ℂ] Fock)} (hs : ∀ x, π (star x) = star (π x))
    (hμ : ∀ n, 0 < n → π (μ n) = fockMu n) (he : ∀ γ, π (e γ) = fockE ρ γ) (i : RedIdx) (n : ℕ+) :
    π (redMon μ e i) (dl n) n = if i.1.1.1 = i.1.1.2 then ρ (zeta i.2) ^ (n : ℕ) else 0 := by
  obtain ⟨⟨⟨a, b⟩, ha, hb, hab⟩, γ⟩ := i
  obtain ⟨a, rfl⟩ : ∃ k : ℕ+, (k : ℕ) = a := ⟨⟨a, ha⟩, rfl⟩
  obtain ⟨b, rfl⟩ : ∃ k : ℕ+, (k : ℕ) = b := ⟨⟨b, hb⟩, rfl⟩
  have h1 : π (redMon μ e ⟨⟨⟨a, b⟩, ha, hb, hab⟩, γ⟩) (dl n) =
      shiftUp a (fockE ρ γ (shiftDown b (dl n))) := by
    rw [redMon, mon, map_mul, map_mul, hs, hμ _ ha, hμ _ hb, he, fockMu_coe, fockMu_coe, star_shiftUp]
    rfl
  rw [h1]
  show _ = if (a : ℕ) = b then _ else _
  by_cases h : (a : ℕ) = b
  · have h2 : (a : ℕ) = 1 := by
      have h3 : Nat.gcd a b = 1 := hab
      rwa [← h, Nat.gcd_self] at h3
    obtain rfl : a = 1 := PNat.coe_eq_one_iff.1 h2
    obtain rfl : b = 1 := PNat.coe_eq_one_iff.1 (h.symm.trans h2)
    have h4 := shiftDown_dl_mul 1 n
    rw [one_mul] at h4
    rw [if_pos rfl, h4, fockE_dl, map_smul, shiftUp_dl, one_mul]
    show ρ (zeta γ) ^ (n : ℕ) * dl n n = _
    rw [dl_apply, if_pos rfl, mul_one]
  · rw [if_neg h]
    by_cases hb' : b ∣ n
    · obtain ⟨l, rfl⟩ := hb'
      rw [shiftDown_dl_mul, fockE_dl, map_smul, shiftUp_dl]
      show ρ (zeta γ) ^ (l : ℕ) * dl (a * l) (b * l) = 0
      rw [dl_apply, if_neg fun h' => h (congrArg PNat.val (mul_right_cancel h').symm), mul_zero]
    · rw [shiftDown_dl_of_not_dvd hb', map_zero, map_zero]; rfl

variable {β : ℝ}

/-- `(n^{-β}/ζ(β))^{1/2}`. -/
noncomputable def gibbsCoeff (β : ℝ) (n : ℕ+) : ℂ := (Real.sqrt (pw β n / partition β) : ℝ)

theorem norm_gibbsCoeff_sq (hβ : 1 < β) (n : ℕ+) : ‖gibbsCoeff β n‖ ^ 2 = pw β n / partition β := by
  rw [gibbsCoeff, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _),
    Real.sq_sqrt (div_nonneg (pw_nonneg _ _) (partition_pos hβ).le)]

theorem gibbsCoeff_ne_zero (hβ : 1 < β) (n : ℕ+) : gibbsCoeff β n ≠ 0 := by
  rw [gibbsCoeff, Complex.ofReal_ne_zero]
  exact (Real.sqrt_pos.2 (div_pos (pw_pos n.pos) (partition_pos hβ))).ne'

theorem summable_gibbsCoeff (hβ : 1 < β) : Summable fun n => ‖gibbsCoeff β n‖ ^ 2 := by
  simp only [norm_gibbsCoeff_sq hβ]
  exact ((summable_pw hβ).comp_injective PNat.coe_injective).div_const _

/-- **The extreme KMS state is a vector state.** -/
theorem inner_gibbsVec (B : HeckeBasis μ e) (hβ : 1 < β) {ρ : Qcyc →ₐ[ℚ] ℂ} {π : H →+* (Fock →L[ℂ] Fock)}
    (hs : ∀ x, π (star x) = star (π x)) (hμ : ∀ n, 0 < n → π (μ n) = fockMu n)
    (he : ∀ γ, π (e γ) = fockE ρ γ) (x : H) :
    inner ℂ (diagVec _ (summable_gibbsCoeff hβ)) (ample ℕ+ Fock (π x) (diagVec _ (summable_gibbsCoeff hβ))) =
      toHecke B (gibbsPt hβ ρ) x := by
  set ω := diagVec _ (summable_gibbsCoeff hβ) with hω
  let L : H →+ ℂ :=
    { toFun := fun x => inner ℂ ω (ample ℕ+ Fock (π x) ω)
      map_zero' := by rw [map_zero, map_zero]; exact inner_zero_right _
      map_add' := fun x y => by rw [map_add, map_add]; exact inner_add_right _ _ _ }
  have h1 : ({ L with map_smul' := fun q x => map_rat_smul L q x } : H →ₗ[ℚ] ℂ) = toHecke B (gibbsPt hβ ρ) := by
    refine B.basis.ext fun i => ?_
    rw [toHecke, Module.Basis.constr_basis, B.basis_apply, gibbsPt_wave]
    show inner ℂ ω (ample ℕ+ Fock (π (redMon μ e i)) ω) = _
    rw [hω, inner_ample_diagVec]
    simp only [fock_redMon hs hμ he, norm_gibbsCoeff_sq hβ]
    split_ifs with h
    · rw [← tsum_mul_left]
      rw [← PNat.coe_injective.tsum_eq (f := fun n : ℕ => (partition β : ℂ)⁻¹ * ((pw β n : ℂ) * ρ (zeta i.2) ^ n))]
      · refine tsum_congr fun n => ?_
        push_cast; ring
      · intro n hn
        rcases Nat.eq_zero_or_pos n with rfl | h0
        · exact absurd (by beta_reduce; rw [map_zero, Complex.ofReal_zero, zero_mul, mul_zero]) hn
        · exact ⟨⟨n, h0⟩, rfl⟩
    · simp only [mul_zero, tsum_zero]
  exact DFunLike.congr_fun h1 x

theorem norm_diagVec {c : ℕ+ → ℂ} (hc : Summable fun n => ‖c n‖ ^ 2) (h1 : ∑' n, ‖c n‖ ^ 2 = 1) :
    ‖diagVec c hc‖ = 1 := by
  have h2 := inner_ample_diagVec hc 1
  have h3 : ∀ n : ℕ+, (1 : Fock →L[ℂ] Fock) (dl n) n = 1 := fun n => by
    show dl n n = 1
    rw [dl_apply, if_pos rfl]
  simp only [h3, mul_one] at h2
  rw [map_one, ← Complex.ofReal_tsum, h1] at h2
  have h4 : ((‖diagVec c hc‖ : ℂ)) ^ 2 = 1 :=
    (inner_self_eq_norm_sq_to_K (𝕜 := ℂ) (diagVec c hc)).symm.trans (h2.trans Complex.ofReal_one)
  have h5 : ‖diagVec c hc‖ ^ 2 = 1 := by exact_mod_cast h4
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h5

theorem tsum_gibbsCoeff (hβ : 1 < β) : ∑' n, ‖gibbsCoeff β n‖ ^ 2 = 1 := by
  simp only [norm_gibbsCoeff_sq hβ]
  rw [tsum_div_const, PNat.coe_injective.tsum_eq (f := pw β)]
  · exact div_self (partition_pos hβ).ne'
  · intro n hn
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · exact absurd (map_zero _) hn
    · exact ⟨⟨n, h0⟩, rfl⟩

/-- `ℓ²(ℕ*)` has infinite dimension. -/
theorem not_finiteDimensional_fock : ¬ FiniteDimensional ℂ Fock := fun _ => by
  have h1 : LinearIndependent ℂ dl := linearIndependent_iff'.2 fun s g h i hi => by
    have h2 := congrArg (innerSL ℂ (dl i)) h
    rw [map_sum, map_zero] at h2
    rw [Finset.sum_eq_single i] at h2
    · rw [map_smul] at h2
      have h3 : innerSL ℂ (dl i) (dl i) = 1 := (inner_dl i (dl i)).trans (by rw [dl_apply, if_pos rfl])
      rwa [h3, smul_eq_mul, mul_one] at h2
    · intro j _ hj
      have h3 : innerSL ℂ (dl i) (dl j) = 0 :=
        (inner_dl i (dl j)).trans (by rw [dl_apply, if_neg (Ne.symm hj)])
      rw [map_smul, h3, smul_zero]
    · exact fun h' => absurd hi h'
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ+) h1.finite

/-- The commutant of the image of a continuous map can be computed on a dense set. -/
theorem centralizer_range {A R : Type*} [NormedAddCommGroup A] [NormedSpace ℂ A] [NormedRing R] [NormedAlgebra ℂ R]
    (P : A →L[ℂ] R) {D : A → Prop} (hD : ∀ f g : A →L[ℂ] R, (∀ x, D x → f x = g x) → f = g) {N : Set R}
    (h : ∀ x, D x → P x ∈ N) (h' : ∀ S ∈ N, ∃ x, P x = S) : (Set.range P).centralizer = N.centralizer := by
  refine Set.Subset.antisymm (Set.centralizer_subset fun S hS => h' S hS) fun T hT => ?_
  rintro _ ⟨y, rfl⟩
  exact DFunLike.congr_fun (hD (((ContinuousLinearMap.mul ℂ R).flip T).comp P)
    ((ContinuousLinearMap.mul ℂ R T).comp P) fun x hx => hT _ (h x hx)) y

omit [StarRing H] [Algebra ℚ H] [StarModule ℚ H] in
theorem fockRep_irreducible {ρ : Qcyc →ₐ[ℚ] ℂ} {π₀ : H →+* (Fock →L[ℂ] Fock)}
    (hμ : ∀ n, 0 < n → π₀ (μ n) = fockMu n) (he : ∀ γ, π₀ (e γ) = fockE ρ γ) (T : Fock →L[ℂ] Fock)
    (hT : ∀ S ∈ Set.range π₀, S * T = T * S) : ∃ c : ℂ, T = c • 1 :=
  fock_irreducible ρ T
    (fun n => by
      have h1 := hT _ ⟨μ n, rfl⟩
      rwa [hμ _ n.pos, fockMu_coe] at h1)
    fun γ => by
      have h1 := hT _ ⟨e γ, rfl⟩
      rwa [he] at h1

/-- **The extreme KMS_β states for `β > 1` generate factors of type `I_∞`.** The GNS representation of `φ_{β,ρ}` is a
representation `π` on the multiple `Mult ℕ+ Fock` of `ℓ²(ℕ*)` with a cyclic unit vector `ω`, and the bicommutant
of the image of `π` is the image of `B(ℓ²(ℕ*))` under the injective `*`-homomorphism `ample`. -/
theorem exists_typeOne {hb : ∀ a : H, IsBdd a} (B : HeckeBasis μ e) (h18 : BostConnesProp18 H μ e) (hβ : 1 < β)
    {ρ : Qcyc →ₐ[ℚ] ℂ} {φ : Env hb →L[ℂ] ℂ} (hφ : ∀ x, φ (ι hb x) = toHecke B (gibbsPt hβ ρ) x) :
    ∃ (π : Env hb →⋆ₐ[ℂ] (Mult ℕ+ Fock →L[ℂ] Mult ℕ+ Fock)) (ω : Mult ℕ+ Fock), ‖ω‖ = 1 ∧
      (∀ x, φ x = inner ℂ ω (π x ω)) ∧ Dense (Set.range fun x => π x ω) ∧
      (Set.range π).centralizer.centralizer = Set.range (ample ℕ+ Fock) := by
  obtain ⟨π₀, hs, hμ, he⟩ := exists_fockRep h18 ρ
  obtain ⟨π, hc, hπ⟩ := exists_extension hb ((ample ℕ+ Fock).toAlgHom.toRingHom.comp π₀) fun x =>
    (congrArg (ample ℕ+ Fock) (hs x)).trans (map_star (ample ℕ+ Fock) _)
  have hπ' : ∀ x, π (ι hb x) = ample ℕ+ Fock (π₀ x) := hπ
  let P : Env hb →L[ℂ] (Mult ℕ+ Fock →L[ℂ] Mult ℕ+ Fock) := ⟨π.toAlgHom.toLinearMap, hc⟩
  have hM := fockRep_irreducible hμ he
  set ω := diagVec _ (summable_gibbsCoeff hβ) with hω
  refine ⟨π, ω, norm_diagVec _ (tsum_gibbsCoeff hβ), fun x => ?_, ?_, ?_⟩
  · have h1 : φ = (innerSL ℂ ω).comp ((ContinuousLinearMap.apply ℂ (Mult ℕ+ Fock) ω).comp P) :=
      ext_of_ι hb fun x => by
        rw [hφ, ← inner_gibbsVec B hβ hs hμ he x, ← hω, ← hπ']; rfl
    exact DFunLike.congr_fun h1 x
  · refine dense_orbit _ π (gibbsCoeff_ne_zero hβ) hM ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact ⟨star x, hs x⟩
    · rintro _ ⟨x, rfl⟩
      exact ⟨ι hb x, hπ' x⟩
  · refine Eq.trans ?_ (bicommutant_ample hM)
    have h1 : (Set.range P).centralizer = (ample ℕ+ Fock '' Set.range π₀).centralizer := by
      refine centralizer_range P (D := fun x => ∃ a, ι hb a = x)
        (fun f g h => ext_of_ι hb fun x => h _ ⟨x, rfl⟩) ?_ ?_
      · rintro _ ⟨x, rfl⟩
        exact ⟨π₀ x, ⟨x, rfl⟩, (hπ' x).symm⟩
      · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨ι hb x, hπ' x⟩
    have h2 : Set.range P = Set.range π := congrArg Set.range (funext fun x => rfl)
    rw [← h2, h1]

/-- **Every extreme KMS_β state for `β > 1` generates a factor of type `I_∞`.** See `exists_typeOne`. -/
theorem typeOne_of_extreme {hb : ∀ a : H, IsBdd a} (B : HeckeBasis μ e) (h18 : BostConnesProp18 H μ e)
    {σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb} (hσ : IsEvolution hb μ e σ) (hβ : 1 < β) {φ : Env hb →L[ℂ] ℂ}
    (hφ : φ ∈ (kmsStatesCStar σ β).extremePoints ℝ) :
    ∃ (π : Env hb →⋆ₐ[ℂ] (Mult ℕ+ Fock →L[ℂ] Mult ℕ+ Fock)) (ω : Mult ℕ+ Fock), ‖ω‖ = 1 ∧
      (∀ x, φ x = inner ℂ ω (π x ω)) ∧ Dense (Set.range fun x => π x ω) ∧
      (Set.range π).centralizer.centralizer = Set.range (ample ℕ+ Fock) := by
  have h1 := (mem_extremePoints_iff_image res res_injective (image_kms hσ B (one_pos.trans hβ)) φ).1 hφ
  rw [← range_toHecke_gibbsPt B hβ] at h1
  obtain ⟨ρ, hρ⟩ := h1
  exact exists_typeOne B h18 hβ (ρ := ρ) fun x => (DFunLike.congr_fun hρ x).symm

end BostConnes
