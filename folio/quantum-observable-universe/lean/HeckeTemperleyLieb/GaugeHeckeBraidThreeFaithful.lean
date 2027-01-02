import Mathlib.Algebra.Polynomial.Laurent
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import HeckeTemperleyLieb.BurauTwoBlockEnd
import HeckeTemperleyLieb.BurauTwoBlockKernelEnd

/-!
# `B₃ → H₃(q)ˣ` is injective at generic `q`

This file proves `heckeBraidThree_injective`: the canonical map from the braid group `B₃`
to the units of the Iwahori–Hecke algebra `H₃(q)`, `σᵢ ↦ σᵢ`, is injective. The algebra is
`QOU.SchurWeyl.Hecke L q q⁻¹ 2` over the ring of Laurent polynomials `L = ℤ[q, q⁻¹]`, with
the quadratic relation `σᵢ² = (q − q⁻¹)σᵢ + 1`, so `q` is an indeterminate (generic). This
is the case `n = 3` of `conj:gauge-hecke-realization`, read through the canonical quotient.

## The proof

`H₃(q)` has two representations that together see every braid.

* `rho1 : H₃(q) → L`, `σᵢ ↦ q` (the block `[3]`). A braid `g` goes to `q^{e(g)}`, where
  `e` is the exponent sum (`rho1_hecke`).
* `rho2 : H₃(q) → End(L²)`, the block `[2, 1]`: the reduced Burau operators rescaled to the
  Hecke eigenvalues `q, −q⁻¹` (`BurauTwoBlockEnd`). A braid `g` goes to `burauEnd q g`.

Specialise `q ↦ i` in the Gaussian integers (`burauEnd_natural`). There the block is `i^{e(g)}`
times the integer Burau endomorphism at `t = −1` (`burauNegEnd`), proved in the basis-free
kernel module `BurauTwoBlockKernelEnd`.

If `g ↦ 1` in `H₃(q)`, then `q^{e(g)} = 1` in `L`, so `e(g) = 0`, and `burauEnd i g = 1`;
hence `burauNegEnd g = 1`. The kernel of `burauNegEnd` is `⟨Δ⁴⟩`
(`ker_burauNegEnd_eq_delta_four`), so `g = Δ^{4k}`, and `e(Δ^{4k}) = 12k = 0` forces `k = 0`.

No field, no matrix, and no numerical value of `q` is used: the coefficients are the ring
`ℤ[q, q⁻¹]` and the specialisation is a ring map to `ℤ[i]`.

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §3.3 (Burau),
--      §4.2 (Hecke algebras)
-- Ref: [leitner2026] conj:gauge-hecke-realization
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree

open QOU.MathlibExt.Braid LaurentPolynomial
open QOU.HeckeTemperleyLieb.BurauTwoBlockEnd QOU.HeckeTemperleyLieb.BurauTwoBlockKernelEnd

/-- The coefficient ring `ℤ[q, q⁻¹]`. -/
abbrev L : Type := LaurentPolynomial ℤ

/-- The generic parameter `q`. -/
noncomputable def q : L := T 1

/-- Its inverse `q⁻¹`. -/
noncomputable def qi : L := T (-1)

theorem q_mul_qi : q * qi = 1 := by
  rw [q, qi, ← T_add]; norm_num

theorem qi_mul_q : qi * q = 1 := by rw [mul_comm]; exact q_mul_qi

/-- `q` as a unit of `L`. -/
noncomputable def uq : Lˣ := ⟨q, qi, q_mul_qi, qi_mul_q⟩

/-- `H₃(q)`, on the two generators `σ₀, σ₁`. -/
abbrev H3 : Type := QOU.SchurWeyl.Hecke L q qi 2

/-! ## The braid group into `H₃(q)ˣ` -/

/-- The unit `σᵢ ∈ H₃(q)ˣ`. -/
noncomputable def heckeGen (i : Fin 2) : H3ˣ :=
  QOU.SchurWeyl.Hecke.σUnit L q qi 2 q_mul_qi i

theorem heckeGen_relators :
    ∀ r ∈ braidRelators 2, (FreeGroup.lift heckeGen) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · exfalso; have := i.isLt; have := j.isLt; omega
  · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
    subst hi
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    apply Units.ext
    simpa [heckeGen, QOU.SchurWeyl.Hecke.σUnit] using
      QOU.SchurWeyl.Hecke.σ_braid L q qi 2 0 (by decide)

/-- **The Hecke representation of `B₃`**, `σᵢ ↦ σᵢ ∈ H₃(q)ˣ`. -/
noncomputable def hecke : BraidGroup 2 →* H3ˣ :=
  PresentedGroup.toGroup heckeGen_relators

theorem hecke_σ (i : Fin 2) : hecke (σ i) = heckeGen i :=
  PresentedGroup.toGroup.of _

/-! ## The two blocks -/

/-- `rho2 : H₃(q) → End(L²)`, the block `[2, 1]`. -/
noncomputable def rho2 : H3 →ₐ[L] Module.End L (Fin 2 → L) :=
  QOU.SchurWeyl.Hecke.lift L q qi 2 (gen q qi) (gen_quad q qi)
    (fun i hi => by
      have : i = 0 := by ext; have := i.isLt; simp at hi ⊢; omega
      subst this; simpa [gen] using gen_braid q qi)
    (fun i j hij => by exfalso; have := i.isLt; omega)

/-- `rho1 : H₃(q) → ℤ[q, q⁻¹]`, `σᵢ ↦ q` (the block `[3]`). -/
noncomputable def rho1 : H3 →ₐ[L] L :=
  QOU.SchurWeyl.Hecke.lift L q qi 2 (fun _ => q)
    (fun _ => by simp only [smul_eq_mul, mul_one]; ring)
    (fun _ _ => rfl)
    (fun i j hij => by exfalso; have := i.isLt; omega)

/-! ## `rho1` reads the exponent sum -/

theorem rho1_hecke (g : BraidGroup 2) :
    ((Units.map (rho1 : H3 →* L)) (hecke g)) = zpowersHom Lˣ uq (exponentSum 2 g) := by
  have : (Units.map (rho1 : H3 →* L)).comp hecke = (zpowersHom Lˣ uq).comp (exponentSum 2) := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    change rho1 ((hecke (σ i) : H3)) = ((zpowersHom Lˣ uq (exponentSum 2 (σ i)) : Lˣ) : L)
    rw [hecke_σ, exponentSum_σ]
    simp [heckeGen, QOU.SchurWeyl.Hecke.σUnit, rho1, uq]
  exact congrArg (fun f => f g) this

theorem T_eq_one {n : ℤ} (h : (T n : L) = 1) : n = 0 := by
  have h1 : (T n : L) = T 0 := by rw [h, T_zero]
  by_contra hn
  have := congrArg (fun p : L => p.coeff n) h1
  simp only [T, AddMonoidAlgebra.coeff_single, Finsupp.single_eq_same] at this
  rw [Finsupp.single_apply, if_neg (fun h => hn h.symm)] at this
  exact one_ne_zero this

theorem uq_zpow (n : ℤ) : ((uq ^ n : Lˣ) : L) = T n := by
  induction n using Int.induction_on with
  | zero => rw [zpow_zero, Units.val_one, T_zero]
  | succ n ih =>
      rw [zpow_add_one, Units.val_mul, ih]
      change T (n : ℤ) * T 1 = T ((n : ℤ) + 1)
      rw [← T_add]
  | pred n ih =>
      rw [zpow_sub_one, Units.val_mul, ih]
      change T (-(n : ℤ)) * T (-1) = T (-(n : ℤ) - 1)
      rw [← T_add, sub_eq_add_neg]

/-! ## `rho2` is the Burau block, and its specialisation at `q = i` -/

theorem rho2_hecke (g : BraidGroup 2) :
    rho2 ((hecke g : H3)) = (burauEnd uq g : Module.End L (Fin 2 → L)) := by
  have : (Units.map (rho2 : H3 →* Module.End L (Fin 2 → L))).comp hecke = burauEnd uq := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    change rho2 ((hecke (σ i) : H3)) = (burauEnd uq (σ i) : Module.End L (Fin 2 → L))
    rw [hecke_σ, burauEnd_σ]
    exact QOU.SchurWeyl.Hecke.lift_σ L q qi 2 _ _ _ _ i
  exact congrArg Units.val (congrArg (fun f => f g) this)

/-- The ring map `ℤ[q, q⁻¹] → ℤ[i]`, `q ↦ i`. -/
noncomputable def ev : L →+* GaussianInt := eval₂ (Int.castRingHom GaussianInt) ui

theorem ev_uq : Units.map (ev : L →* GaussianInt) uq = ui := by
  apply Units.ext
  change ev (T 1) = ((ui : GaussianIntˣ) : GaussianInt)
  rw [ev, eval₂_T, zpow_one]

/-- The preimage `a + b q` of the Gaussian integer `a + b i`. -/
noncomputable def lift (w : GaussianInt) : L := (w.re : L) + (w.im : L) * q

theorem ev_lift (w : GaussianInt) : ev (lift w) = w := by
  have hq : ev q = ⟨0, 1⟩ := by rw [ev, q, eval₂_T, zpow_one]; rfl
  rw [lift, map_add, map_mul, map_intCast, map_intCast, hq]
  ext <;> simp

/-! ## Faithfulness -/

/-- **The two blocks see every braid.** A braid of exponent sum `0` that acts trivially on the
block `[2, 1]` at generic `q` is trivial. -/
theorem eq_one_of_blocks {g : BraidGroup 2} (he : Multiplicative.toAdd (exponentSum 2 g) = 0)
    (hL : (burauEnd uq g : Module.End L (Fin 2 → L)) = 1) : g = 1 := by
  have hI : burauEnd ui g = 1 := by
    apply Units.ext
    apply LinearMap.ext
    intro w
    obtain ⟨v, rfl⟩ : ∃ v : Fin 2 → L, ev ∘ v = w :=
      ⟨fun k => lift (w k), funext fun k => ev_lift (w k)⟩
    have hn := burauEnd_natural ev uq g v
    rw [ev_uq] at hn
    rw [hn, hL]
    rfl
  -- The bridge: `burauNegEnd g = 1`; its kernel is `⟨Δ⁴⟩`, and `e(Δ⁴) = 12`.
  have hb := burauNegEnd_eq_one_of_burauEnd_i he hI
  obtain ⟨k, rfl⟩ := ker_burauNegEnd_eq_delta_four g hb
  have h12 : Multiplicative.toAdd (exponentSum 2 ((delta ^ 4) ^ k)) = 12 * k := by
    rw [map_zpow, toAdd_zpow, exponentSum_delta_four, smul_eq_mul, mul_comm]
  rw [h12] at he
  have : k = 0 := by omega
  simp [this]

/-- **`B₃ → H₃(q)ˣ` is injective at generic `q`.** -/
theorem heckeBraidThree_injective : Function.Injective hecke := by
  rw [injective_iff_map_eq_one]
  intro g hg
  refine eq_one_of_blocks ?_ ?_
  · -- The block `[3]`: `q^{e(g)} = 1`, so `e(g) = 0`.
    have h1 := rho1_hecke g
    rw [hg, map_one] at h1
    have h2 := congrArg Units.val h1
    simp only [Units.val_one, zpowersHom_apply] at h2
    exact T_eq_one ((uq_zpow _).symm.trans h2.symm)
  · -- The block `[2, 1]`.
    rw [← rho2_hecke, hg, Units.val_one, map_one]

/-! ## The `[2, 1]` character of `β β*` for `β = σ₁σ₂⁻¹` (mirror reading)

With `β* = σ₁⁻¹σ₂` (letters inverted, order kept), `ββ* = σ₁σ₂⁻¹σ₁⁻¹σ₂`, and its trace on the
block `[2, 1]` is `−1 − h²`, `h = q − q⁻¹` (`trace_beta_mirror`, proved over any commutative
ring with `q qi = 1`). -/

/-- **`χ_{[2,1]}(σ₁σ₂⁻¹σ₁⁻¹σ₂) = −1 − h²` over `ℤ[q, q⁻¹]`.** -/
theorem chi21_beta_mirror :
    LinearMap.trace L (Fin 2 → L)
      (rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 0) *
        (rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 1) - (q - qi) • 1) *
        (rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 0) - (q - qi) • 1) *
        rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 1))
      = -1 - (q - qi) ^ 2 := by
  have h0 : rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 0) = gen0 q qi :=
    QOU.SchurWeyl.Hecke.lift_σ L q qi 2 _ _ _ _ 0
  have h1 : rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 1) = gen1 q qi :=
    QOU.SchurWeyl.Hecke.lift_σ L q qi 2 _ _ _ _ 1
  rw [h0, h1]
  exact trace_beta_mirror q qi q_mul_qi

/-! ## Not faithful at a root of unity with `[2]_q` a unit

The generic parameter matters. Over any commutative ring `K` with `q qi = 1`, the generator
`σᵢ` satisfies `σᵢ² = (q − qi)σᵢ + 1`, with "eigenvalues" `q` and `−qi`. Multiplying out gives
`(q + qi) σᵢᵐ = (qᵐ − (−qi)ᵐ) σᵢ + (q (−qi)ᵐ + qi qᵐ)` (`σ_pow_mul`). So if `qᵐ = 1`,
`(−qi)ᵐ = 1` (for instance `m` even) and `q + qi = [2]_q` is a unit, then `σᵢᵐ = 1`,
and `σ₀ᵐ`, a braid of exponent sum `m ≠ 0`, lies in the kernel of `B₃ → H₃(q)ˣ`
(`heckeK_not_injective`).

The argument needs `[2]_q` to be a unit: at `q² = −1` (that is `[2]_q = 0`) the two
eigenvalues coincide and `(σᵢ − q)² = −[2]_q σᵢ + (1 + q²) = 0`, a unipotent rather than a
finite-order generator. That case is left out here. -/

section RootOfUnity

variable {K : Type*} [CommRing K] (qK qiK : K)

/-- The Hecke representation `B₃ → H₃(q)ˣ` over any commutative ring. -/
noncomputable def heckeK (hK : qK * qiK = 1) : BraidGroup 2 →* (QOU.SchurWeyl.Hecke K qK qiK 2)ˣ :=
  PresentedGroup.toGroup (rels := braidRelators 2)
    (f := fun i => QOU.SchurWeyl.Hecke.σUnit K qK qiK 2 hK i) (by
      rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
      · exfalso; have := i.isLt; have := j.isLt; omega
      · have hi : i = 0 := by ext; have := i.isLt; simp at h ⊢; omega
        subst hi
        simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
        apply Units.ext
        simpa [QOU.SchurWeyl.Hecke.σUnit] using
          QOU.SchurWeyl.Hecke.σ_braid K qK qiK 2 0 (by decide))

/-- `(q + qi) σᵢᵐ = (qᵐ − (−qi)ᵐ) σᵢ + (q (−qi)ᵐ + qi qᵐ)`. -/
theorem σ_pow_mul (hK : qK * qiK = 1) (i : Fin 2) (m : ℕ) :
    (qK + qiK) • QOU.SchurWeyl.Hecke.σ K qK qiK 2 i ^ m =
      (qK ^ m - (-qiK) ^ m) • QOU.SchurWeyl.Hecke.σ K qK qiK 2 i +
        (qK * (-qiK) ^ m + qiK * qK ^ m) • (1 : QOU.SchurWeyl.Hecke K qK qiK 2) := by
  have hq := QOU.SchurWeyl.Hecke.σ_quadratic_qou K qK qiK 2 hK i
  induction m with
  | zero => simp only [pow_zero, sub_self, zero_smul, zero_add, mul_one]
  | succ m ih =>
    rw [pow_succ, ← smul_mul_assoc, ih, add_mul, smul_mul_assoc, hq, smul_mul_assoc, one_mul,
      smul_add, smul_smul]
    have e1 : (qK ^ m - (-qiK) ^ m) * (qK - qiK) + (qK * (-qiK) ^ m + qiK * qK ^ m) =
        qK ^ (m + 1) - (-qiK) ^ (m + 1) := by
      ring
    have e2 : qK ^ m - (-qiK) ^ m = qK * (-qiK) ^ (m + 1) + qiK * qK ^ (m + 1) := by
      linear_combination (-(qK ^ m - (-qiK) ^ m)) * hK
    rw [← e1, ← e2]
    simp only [add_smul]
    abel

/-- **At a root of unity with `q + qi` a unit, every generator has finite order.** -/
theorem σ_pow_eq_one (hK : qK * qiK = 1) (hu : IsUnit (qK + qiK)) (i : Fin 2) (m : ℕ) (hm : qK ^ m = 1)
    (hm' : (-qiK) ^ m = 1) : QOU.SchurWeyl.Hecke.σ K qK qiK 2 i ^ m = 1 := by
  have h := σ_pow_mul qK qiK hK i m
  rw [hm, hm', sub_self, zero_smul, zero_add, mul_one, mul_one] at h
  exact hu.smul_left_cancel.mp h

/-- **`B₃ → H₃(q)ˣ` is not injective at a root of unity with `q + qi` a unit:** for `m ≥ 1`
with `qᵐ = (−qi)ᵐ = 1`, the braid `σ₀ᵐ ≠ 1` maps to `1`. -/
theorem heckeK_not_injective (hK : qK * qiK = 1) (hu : IsUnit (qK + qiK)) (m : ℕ) (hm0 : 0 < m) (hm : qK ^ m = 1)
    (hm' : (-qiK) ^ m = 1) : ¬ Function.Injective (heckeK qK qiK hK) := by
  intro hinj
  have h1 : heckeK qK qiK hK (σ 0 ^ m) = 1 := by
    apply Units.ext
    have hs : heckeK qK qiK hK (σ 0) = QOU.SchurWeyl.Hecke.σUnit K qK qiK 2 hK 0 :=
      PresentedGroup.toGroup.of _
    rw [map_pow, hs, Units.val_pow_eq_pow_val, Units.val_one]
    exact σ_pow_eq_one qK qiK hK hu 0 m hm hm'
  have h2 : σ (0 : Fin 2) ^ m = 1 := hinj (h1.trans (map_one _).symm)
  have h3 := congrArg (fun g => Multiplicative.toAdd (exponentSum 2 g)) h2
  simp only [map_pow, exponentSum_σ, map_one, toAdd_pow, toAdd_ofAdd, toAdd_one] at h3
  simp at h3
  omega

end RootOfUnity

end QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree
