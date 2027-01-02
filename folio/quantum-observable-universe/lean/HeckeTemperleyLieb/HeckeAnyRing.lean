import HeckeTemperleyLieb.OcneanuTraceAnyRing
import HeckeTemperleyLieb.BarAntiInvolution

/-!
# The Hecke algebra, the bar involution, the Markov trace and its pairing over any ring

`hecke_any_ring` collects, over every commutative ring `K` with `q · qi = 1`, for every number of
strands and every Markov parameter `z`:

* the quadratic relation `σ_i² = (q - qi) σ_i + 1` and the inverse `σ_i⁻¹ = σ_i - (q - qi)`;
* the bar isomorphism `β` from the algebra at `q` to the algebra at `q⁻¹`, `σ_i ↦ σ_i⁻¹`. It is the
  only algebra map with these values, and the bar map back is its inverse;
* for an endomorphism `τ` of `K` that exchanges `q` and `qi`, the bar map of the algebra at `q` to
  itself, semilinear over `τ`;
* the Markov trace: it exists and is unique, for every `z`;
* the pairing `⟨x, y⟩ = tr (x y)`: symmetric, invariant, and stable under adding a strand;
* the trace with parameter `z` at `q` is the trace with parameter `z - (q - qi)` at `q⁻¹`, read
  through `β`.

No order on `K` is used.
-/

namespace HeckeTemperleyLieb.HeckeAnyRing

open QOU.SchurWeyl HeckeCarrierInstancesAndFormalDischarge
open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeInclusion

variable {K : Type*} [CommRing K] {q qi : K}

/-- The bar map `σ_i ↦ σ_i⁻¹` from the algebra at `q` to the algebra at `q⁻¹`. -/
def barHom (hqi : q * qi = 1) (n : ℕ) : Hecke K q qi n →ₐ[K] Hecke K qi q n :=
  { heckeBarRingHom (q := q) (qi := qi) (q' := qi) (qi' := q) ((mul_comm qi q).trans hqi)
      (RingHom.id K) rfl rfl n with
    commutes' := fun a => hecke_bar_ring_hom_scalar ((mul_comm qi q).trans hqi) (RingHom.id K)
      rfl rfl n a }

theorem barHom_sigma (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    barHom hqi n (Hecke.σ K q qi n i) = Hecke.σInv K qi q n i :=
  hecke_bar_ring_hom_sigma ((mul_comm qi q).trans hqi) (RingHom.id K) rfl rfl n i

theorem barHom_barHom (hqi : q * qi = 1) (n : ℕ) (x : Hecke K q qi n) :
    barHom ((mul_comm qi q).trans hqi) n (barHom hqi n x) = x := by
  have h : (barHom ((mul_comm qi q).trans hqi) n).comp (barHom hqi n) = AlgHom.id K _ := by
    apply Hecke.hom_ext
    intro i
    rw [AlgHom.comp_apply, barHom_sigma, Hecke.σInv, map_sub, map_smul, map_one, barHom_sigma,
      Hecke.σInv, AlgHom.id_apply, sub_sub, ← add_smul]
    simp
  exact AlgHom.congr_fun h x

theorem barHom_incl (hqi : q * qi = 1) (n : ℕ) (x : Hecke K q qi n) :
    barHom hqi (n + 1) (heckeIncl K q qi n x) = heckeIncl K qi q n (barHom hqi n x) := by
  have h : (barHom hqi (n + 1)).comp (heckeIncl K q qi n)
      = (heckeIncl K qi q n).comp (barHom hqi n) := by
    apply Hecke.hom_ext
    intro i
    rw [AlgHom.comp_apply, AlgHom.comp_apply, heckeIncl_σ, barHom_sigma, barHom_sigma, Hecke.σInv,
      Hecke.σInv, map_sub, map_smul, map_one, heckeIncl_σ]
  exact AlgHom.congr_fun h x

/-- A Markov trace at `q⁻¹` with parameter `z - (q - qi)`, read through the bar map, is a Markov
trace at `q` with parameter `z`. -/
def pullBar (hqi : q * qi = 1) {z : K} (T : MarkovTraceFamily K qi q (z - (q - qi))) :
    MarkovTraceFamily K q qi z where
  tr n := T.tr n ∘ₗ (barHom hqi n).toLinearMap
  tr_one n := by
    show T.tr n (barHom hqi n 1) = 1
    rw [map_one, T.tr_one]
  tr_cyclic n x y := by
    show T.tr n (barHom hqi n (x * y)) = T.tr n (barHom hqi n (y * x))
    rw [map_mul (barHom hqi n), map_mul (barHom hqi n), T.tr_cyclic]
  tr_incl n x := by
    show T.tr (n + 1) (barHom hqi (n + 1) _) = T.tr n (barHom hqi n x)
    rw [barHom_incl, T.tr_incl]
  tr_markov n x := by
    show T.tr (n + 1) (barHom hqi (n + 1) _) = z * T.tr n (barHom hqi n x)
    rw [map_mul (barHom hqi (n + 1)), barHom_incl, barHom_sigma, Hecke.σInv, mul_sub, mul_smul_comm, mul_one, map_sub,
      map_smul, T.tr_markov, T.tr_incl, smul_eq_mul]
    ring

/-- The identities of the Hecke algebra at `q` (with `q · qi = 1`): the quadratic relation and the
inverse of the generators; the bar isomorphism from the algebra at `q` to the algebra at `q⁻¹`,
unique, with the bar map at `q⁻¹` as its inverse; the semilinear bar map over an endomorphism of `K`
that exchanges `q` and `qi`; and for every `z` the Markov trace, unique, with its symmetric,
invariant and stable pairing `tr (x y)`, and its value under the bar isomorphism. -/
def Identities (hqi : q * qi = 1) : Prop :=
    (∀ (n : ℕ) (i : Fin n),
      Hecke.σ K q qi n i * Hecke.σ K q qi n i = (q - qi) • Hecke.σ K q qi n i + 1 ∧
      Hecke.σ K q qi n i * Hecke.σInv K q qi n i = 1 ∧
      Hecke.σInv K q qi n i * Hecke.σ K q qi n i = 1 ∧
      Hecke.σInv K q qi n i = Hecke.σ K q qi n i - (q - qi) • 1) ∧
    (∀ n : ℕ, (∃! β : Hecke K q qi n →ₐ[K] Hecke K qi q n,
        ∀ i, β (Hecke.σ K q qi n i) = Hecke.σInv K qi q n i) ∧
      (∀ i, barHom hqi n (Hecke.σ K q qi n i) = Hecke.σInv K qi q n i) ∧
      (∀ x, barHom ((mul_comm qi q).trans hqi) n (barHom hqi n x) = x) ∧
      ∀ y, barHom hqi n (barHom ((mul_comm qi q).trans hqi) n y) = y) ∧
    (∀ τ : K →+* K, τ q = qi → τ qi = q → ∀ n : ℕ,
      ∃ b : Hecke K q qi n →+* Hecke K q qi n,
        (∀ (c : K) x, b (c • x) = τ c • b x) ∧
        ∀ i, b (Hecke.σ K q qi n i) = Hecke.σInv K q qi n i) ∧
    ∀ z : K, ∃ T : MarkovTraceFamily K q qi z,
      (∀ (T' : MarkovTraceFamily K q qi z) (n : ℕ) (x : Hecke K q qi n), T'.tr n x = T.tr n x) ∧
      (∀ (n : ℕ) (x y w : Hecke K q qi n),
        T.tr n (x * y) = T.tr n (y * x) ∧ T.tr n (x * y * w) = T.tr n (x * (y * w)) ∧
          T.tr (n + 1) (heckeIncl K q qi n x * heckeIncl K q qi n y) = T.tr n (x * y)) ∧
      ∀ (T' : MarkovTraceFamily K qi q (z - (q - qi))) (n : ℕ) (x : Hecke K q qi n),
        T'.tr n (barHom hqi n x) = T.tr n x

/-- **The identities hold over every commutative ring**, for every unit `q`. -/
theorem hecke_any_ring (hqi : q * qi = 1) : Identities hqi := by
  have hqi' : qi * q = 1 := (mul_comm qi q).trans hqi
  refine ⟨fun n i => ⟨Hecke.σ_quadratic_qou K q qi n hqi i, Hecke.σ_mul_σInv K q qi n hqi i,
      Hecke.σInv_mul_σ K q qi n hqi i, rfl⟩,
    fun n => ⟨⟨barHom hqi n, barHom_sigma hqi n, fun β hβ => ?_⟩, barHom_sigma hqi n,
      barHom_barHom hqi n, barHom_barHom hqi' n⟩,
    fun τ h1 h2 n => ⟨heckeBarRingHom hqi τ h1 h2 n, fun c x => ?_,
      hecke_bar_ring_hom_sigma hqi τ h1 h2 n⟩,
    fun z => ⟨OcneanuTraceAnyRing.ocneanuTraceFamily q qi z, fun T' n x => ?_,
      fun n x y w => ⟨MarkovTraceFamily.tr_cyclic _ n x y, by rw [mul_assoc], ?_⟩,
      fun T' n x => ?_⟩⟩
  · apply Hecke.hom_ext
    intro i
    rw [hβ, barHom_sigma]
  · rw [Algebra.smul_def, map_mul, hecke_bar_ring_hom_scalar, ← Algebra.smul_def]
  · exact markovTrace_unique T' _ n x
  · rw [← map_mul, MarkovTraceFamily.tr_incl]
  · exact markovTrace_unique (pullBar hqi T') _ n x

end HeckeTemperleyLieb.HeckeAnyRing
