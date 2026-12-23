import QOU.MathlibExt.RiemannRoch.Main
import Mathlib.NumberTheory.RamificationInertia.Basic

/-!
# The divisor of poles of the coordinate has degree `[F : k(x)]`

For the coordinate `x` of `F / k(x)`, let `D∞ = (0, divOf (x · R₂))`: the places at infinity,
each with the order of the pole of `x`. Then `D∞ ≥ 0`, `x ∈ L(D∞)` and
`deg D∞ = [F : k(x)]` (`deg_poleDiv`). The proof: `deg D∞ = dim_k I₂(D∞) / I₂(0)` (the
Riemann–Roch pair identity), which is `dim_k R₂ / x⁻¹R₂ = dim_k R₂ / 𝔪R₂` for the maximal ideal
`𝔪 = (1/X)` of the ring at infinity, and `[R₂/𝔪R₂ : R∞/𝔪] = [F : k(x)]` (Mathlib's
`Ideal.finrank_quotient_map`), with `R∞/𝔪 = k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

namespace Hyperelliptic

section ideal

variable {R K : Type*} [CommRing R] [IsDomain R] [Field K] [Algebra R K] [IsFractionRing R K]

/-- The quotient `1 / J` of fractional ideals is `R ⧸ J`. -/
noncomputable def idealEquiv (J : Ideal R) :
    (R ⧸ J) ≃ₗ[R] ((1 : FractionalIdeal R⁰ K) ⧸
      (J : FractionalIdeal R⁰ K).coeToSubmodule.comap
        (1 : FractionalIdeal R⁰ K).coeToSubmodule.subtype) :=
  Submodule.Quotient.equiv _ _ oneEquiv (by
    ext ⟨x, hx⟩
    simp only [Submodule.mem_map, Submodule.mem_comap, Submodule.subtype_apply,
      FractionalIdeal.coe_coeIdeal]
    constructor
    · rintro ⟨r, hr, h⟩
      have : algebraMap R K r = x := congrArg Subtype.val h
      exact ⟨r, hr, this⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, Subtype.ext h⟩)

end ideal

theorem chartIdeal_zero₀ {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K]
    [IsFractionRing R K] : chartIdeal (K := K) (0 : HeightOneSpectrum R →₀ ℤ) = 1 := by
  simp [chartIdeal]

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- The image of `1 / X` in `F` is `x⁻¹`. -/
theorem algebraMap_inftyUnif :
    algebraMap (RatFunc.inftyRing k) F RatFunc.inftyUnif = (algebraMap k[X] F X)⁻¹ := by
  rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, RatFunc.algebraMap_X, ← map_inv₀]
  rfl

/-- The maximal ideal at infinity is `(1 / X)`. -/
theorem maximalIdeal_eq :
    IsLocalRing.maximalIdeal (RatFunc.inftyRing k) = Ideal.span {RatFunc.inftyUnif} :=
  (IsDiscreteValuationRing.irreducible_iff_uniformizer _).1 RatFunc.irreducible_inftyUnif

theorem span_inftyUnif_isMaximal :
    (Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)}).IsMaximal := by
  rw [← maximalIdeal_eq]; exact IsLocalRing.maximalIdeal.isMaximal _

theorem span_inftyUnif_ne_bot :
    Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)} ≠ ⊥ := by
  rw [Ne, Ideal.span_singleton_eq_bot]
  exact RatFunc.irreducible_inftyUnif.ne_zero

set_option synthInstance.maxHeartbeats 400000 in
/-- `R∞ / (1/X) = k`. -/
theorem finrank_residue :
    Module.finrank k (RatFunc.inftyRing k ⧸
      Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)}) =
      1 := by
  set p := Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)}
  haveI hmax : p.IsMaximal := span_inftyUnif_isMaximal k
  haveI : Nontrivial (RatFunc.inftyRing k ⧸ p) := Ideal.Quotient.nontrivial hmax.ne_top
  have hbij : Function.Bijective (Algebra.linearMap k (RatFunc.inftyRing k ⧸ p)) := by
    refine ⟨(algebraMap k (RatFunc.inftyRing k ⧸ p)).injective, fun q => ?_⟩
    obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective q
    obtain ⟨c, hc⟩ := RatFunc.sub_algebraMap_mem p (span_inftyUnif_ne_bot k) f
    refine ⟨c, ?_⟩
    change algebraMap k (RatFunc.inftyRing k ⧸ p) c = Ideal.Quotient.mk p f
    rw [IsScalarTower.algebraMap_apply k (RatFunc.inftyRing k) (RatFunc.inftyRing k ⧸ p),
      Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq]
    simpa using p.neg_mem hc
  rw [← (LinearEquiv.ofBijective _ hbij).finrank_eq, Module.finrank_self]

set_option synthInstance.maxHeartbeats 400000 in
set_option maxHeartbeats 1000000 in
/-- `[R₂ / 𝔪R₂ : k] = [F : k(x)]`. -/
theorem finrank_quotient_map_inftyUnif :
    Module.finrank k (chart₂ k F ⧸ Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F))
      (Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)})) =
      Module.finrank (RatFunc k) F := by
  set p := Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)}
  haveI hmax : p.IsMaximal := span_inftyUnif_isMaximal k
  letI iA : Algebra (RatFunc.inftyRing k ⧸ p)
      (chart₂ k F ⧸ Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p) :=
    Ideal.Quotient.algebraQuotientMapQuotient
  have h : Module.finrank (RatFunc.inftyRing k ⧸ p)
      (chart₂ k F ⧸ Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p) =
      Module.finrank (RatFunc k) F := Ideal.finrank_quotient_map p (RatFunc k) F
  haveI : IsScalarTower k (RatFunc.inftyRing k ⧸ p)
      (chart₂ k F ⧸ Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p) :=
    ⟨fun c a b => by
      obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective a
      obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective b
      have e1 : c • Ideal.Quotient.mk p r = Ideal.Quotient.mk p (c • r) := rfl
      have e2 : ∀ t : chart₂ k F,
          c • Ideal.Quotient.mk (Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p) t =
            Ideal.Quotient.mk (Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p)
              (c • t) :=
        fun t => rfl
      have e3 : ∀ (a : RatFunc.inftyRing k) (t : chart₂ k F),
          Ideal.Quotient.mk p a •
              Ideal.Quotient.mk (Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p) t =
            Ideal.Quotient.mk (Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F)) p)
              (algebraMap (RatFunc.inftyRing k) (chart₂ k F) a * t) :=
        fun a t => by
          rw [Algebra.smul_def, Ideal.Quotient.algebraMap_quotient_map_quotient, ← map_mul]
      rw [e1, e3, e3, e2]
      congr 1
      rw [Algebra.smul_def, Algebra.smul_def, map_mul,
        ← IsScalarTower.algebraMap_apply k (RatFunc.inftyRing k) (chart₂ k F), mul_assoc]⟩
  letI : Field (RatFunc.inftyRing k ⧸ p) := Ideal.Quotient.field p
  rw [← h, ← Module.finrank_mul_finrank k (RatFunc.inftyRing k ⧸ p), finrank_residue, one_mul]


/-- The divisor of poles of the coordinate `x`: `(0, divOf (x · R₂))`. -/
noncomputable def poleDiv : Divisor (chart₁ k F) (chart₂ k F) :=
  (0, divOf (FractionalIdeal.spanSingleton (chart₂ k F)⁰ (algebraMap k[X] F X)))

theorem x_ne_zero : algebraMap k[X] F X ≠ 0 := by
  rw [IsScalarTower.algebraMap_apply k[X] (RatFunc k) F, RatFunc.algebraMap_X]
  exact (_root_.map_ne_zero _).2 (RatFunc.X_ne_zero (K := k))

theorem chartIdeal_poleDiv :
    chartIdeal (K := F) (poleDiv k F).2 =
      FractionalIdeal.spanSingleton (chart₂ k F)⁰ (algebraMap k[X] F X) :=
  chartIdeal_divOf (by
    rw [Ne, FractionalIdeal.spanSingleton_eq_zero_iff]; exact x_ne_zero k F)

theorem xinv_mem : ∃ s : chart₂ k F, algebraMap (chart₂ k F) F s = (algebraMap k[X] F X)⁻¹ :=
  ⟨algebraMap (RatFunc.inftyRing k) (chart₂ k F) RatFunc.inftyUnif, by
    rw [← IsScalarTower.algebraMap_apply, algebraMap_inftyUnif]⟩

theorem one_le_span_x :
    (1 : FractionalIdeal (chart₂ k F)⁰ F) ≤
      FractionalIdeal.spanSingleton (chart₂ k F)⁰ (algebraMap k[X] F X) := by
  rw [FractionalIdeal.one_le, FractionalIdeal.mem_spanSingleton]
  obtain ⟨s, hs⟩ := xinv_mem k F
  refine ⟨s, ?_⟩
  rw [Algebra.smul_def, hs, inv_mul_cancel₀ (x_ne_zero k F)]

theorem coe_map_inftyUnif :
    ((Ideal.map (algebraMap (RatFunc.inftyRing k) (chart₂ k F))
      (Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)}) : Ideal (chart₂ k F)) :
        FractionalIdeal (chart₂ k F)⁰ F) =
      FractionalIdeal.spanSingleton (chart₂ k F)⁰ (algebraMap k[X] F X)⁻¹ := by
  rw [Ideal.map_span, Set.image_singleton, FractionalIdeal.coeIdeal_span_singleton,
    ← IsScalarTower.algebraMap_apply, algebraMap_inftyUnif]

theorem poleDiv_nonneg : 0 ≤ poleDiv k F := by
  refine ⟨le_rfl, ?_⟩
  change (0 : HeightOneSpectrum (chart₂ k F) →₀ ℤ) ≤ (poleDiv k F).2
  rw [← chartIdeal_le_iff (K := F), chartIdeal_zero₀, chartIdeal_poleDiv]
  exact one_le_span_x k F

/-- `x ∈ L(D∞)`. -/
theorem x_mem_L_poleDiv : algebraMap k[X] F X ∈ L k F (poleDiv k F) := by
  refine ⟨?_, ?_⟩
  · change algebraMap k[X] F X ∈ chartIdeal (K := F) (0 : HeightOneSpectrum (chart₁ k F) →₀ ℤ)
    rw [chartIdeal_zero₀]
    exact (FractionalIdeal.mem_one_iff _).2 ⟨algebraMap k[X] (chart₁ k F) X,
      (IsScalarTower.algebraMap_apply _ _ _ _).symm⟩
  · change algebraMap k[X] F X ∈ chartIdeal (K := F) (poleDiv k F).2
    rw [chartIdeal_poleDiv]
    exact FractionalIdeal.mem_spanSingleton_self _ _


set_option maxHeartbeats 1000000 in
/-- `dim_k I₂(D∞) / I₂(0) = [F : k(x)]`. -/
theorem finrank_quot_poleDiv :
    Module.finrank k (U₂ k F (poleDiv k F) ⧸
      (U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).comap
        (U₂ k F (poleDiv k F)).subtype) = Module.finrank (RatFunc k) F := by
  set S := chart₂ k F
  set J := Ideal.map (algebraMap (RatFunc.inftyRing k) S)
      (Ideal.span {(RatFunc.inftyUnif : RatFunc.inftyRing k)})
  have e1 := (restrictQuotEquiv (k := k)
    ((chartIdeal (K := F) (0 : HeightOneSpectrum S →₀ ℤ) : FractionalIdeal S⁰ F) : Submodule S F)
    ((chartIdeal (K := F) (poleDiv k F).2 : FractionalIdeal S⁰ F) : Submodule S F)).finrank_eq
  refine e1.trans ?_
  rw [chartIdeal_poleDiv, chartIdeal_zero₀]
  have hx := x_ne_zero k F
  have H : FractionalIdeal.spanSingleton S⁰ (algebraMap k[X] F X) *
      FractionalIdeal.spanSingleton S⁰ (algebraMap k[X] F X)⁻¹ = 1 * 1 := by
    rw [FractionalIdeal.spanSingleton_mul_spanSingleton, mul_inv_cancel₀ hx,
      FractionalIdeal.spanSingleton_one, one_mul]
  have e2 := ((FractionalIdeal.quotientEquiv
    (FractionalIdeal.spanSingleton S⁰ (algebraMap k[X] F X)) 1 1
    (FractionalIdeal.spanSingleton S⁰ (algebraMap k[X] F X)⁻¹) H (one_le_span_x k F)
    (by rw [← coe_map_inftyUnif]; exact FractionalIdeal.coeIdeal_le_one)
    (by rw [Ne, FractionalIdeal.spanSingleton_eq_zero_iff]; exact inv_ne_zero hx)
    (by rw [Ne, FractionalIdeal.spanSingleton_eq_zero_iff]; exact hx)).restrictScalars k).finrank_eq
  rw [e2, ← coe_map_inftyUnif]
  rw [← ((idealEquiv (K := F) J).restrictScalars k).finrank_eq]
  exact finrank_quotient_map_inftyUnif k F


set_option maxHeartbeats 1000000 in
/-- **`deg D∞ = [F : k(x)]`.** -/
theorem deg_poleDiv : deg k (poleDiv k F) = Module.finrank (RatFunc k) F := by
  set D := poleDiv k F
  have hU : U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ≤ U₂ k F D :=
    U₂_mono (poleDiv_nonneg k F)
  have hq := finrank_quot_poleDiv k F
  haveI : FiniteDimensional k (U₂ k F D ⧸
      (U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).comap (U₂ k F D).subtype) :=
    Module.finite_of_finrank_pos (by rw [hq]; exact Module.finrank_pos)
  obtain ⟨f0, g0, e0⟩ := riemann k F (0 : Divisor (chart₁ k F) (chart₂ k F))
  obtain ⟨fD, gD, eD⟩ := riemann k F D
  set Z : Divisor (chart₁ k F) (chart₂ k F) := 0 with hZ
  have hW : U₁ k F D = U₁ k F Z := rfl
  have hL0 : L k F Z = U₂ k F Z ⊓ U₁ k F D := by rw [hW]; exact inf_comm _ _
  have hLD : L k F D = U₂ k F D ⊓ U₁ k F D := inf_comm _ _
  have hH0 : U₁ k F Z ⊔ U₂ k F Z = U₂ k F Z ⊔ U₁ k F D := by
    rw [hW]; exact sup_comm _ _
  have hHD : U₁ k F D ⊔ U₂ k F D = U₂ k F D ⊔ U₁ k F D := sup_comm _ _
  haveI : FiniteDimensional k (U₂ k F Z ⊓ U₁ k F D : Submodule k F) := hL0 ▸ f0
  haveI : FiniteDimensional k (U₂ k F D ⊓ U₁ k F D : Submodule k F) := hLD ▸ fD
  haveI : FiniteDimensional k (F ⧸ (U₂ k F Z ⊔ U₁ k F D)) := hH0 ▸ g0
  haveI : FiniteDimensional k (F ⧸ (U₂ k F D ⊔ U₁ k F D)) := hHD ▸ gD
  have hp := finrank_pair_eq (W := U₁ k F D) hU
  have a1 : Module.finrank k (L k F D) =
      Module.finrank k (U₂ k F D ⊓ U₁ k F D : Submodule k F) := by
    rw [hLD]
  have a0 : Module.finrank k (L k F Z) =
      Module.finrank k (U₂ k F Z ⊓ U₁ k F D : Submodule k F) := by rw [hL0]
  have b1 : Module.finrank k (H1 k F D) = Module.finrank k (F ⧸ (U₂ k F D ⊔ U₁ k F D)) := by
    unfold H1; rw [hHD]
  have b0 : Module.finrank k (H1 k F Z) = Module.finrank k (F ⧸ (U₂ k F Z ⊔ U₁ k F D)) := by
    unfold H1; rw [hH0]
  have hdeg0 : deg k Z = 0 := by rw [hZ]; simp [deg]
  rw [hdeg0, zero_add] at e0
  rw [hq] at hp
  omega

end Hyperelliptic

end RiemannRoch
