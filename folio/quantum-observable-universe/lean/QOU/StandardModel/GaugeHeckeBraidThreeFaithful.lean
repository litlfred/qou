import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import QOU.MassTheory.BraidThreeSL2ZKernel

/-!
# `B₃ → H₃(q)ˣ` is injective at generic `q`

This file proves `heckeBraidThree_injective`: the canonical map from the braid group `B₃`
to the units of the Iwahori–Hecke algebra `H₃(q)`, `σᵢ ↦ σᵢ`, is injective. The algebra is
`QOU.SchurWeyl.Hecke L q q⁻¹ 2` over the ring of Laurent polynomials `L = ℤ[q, q⁻¹]`, with
the quadratic relation `σᵢ² = (q − q⁻¹)σᵢ + 1`, so `q` is an indeterminate (generic). This
is the case `n = 3` of `conj:gauge-hecke-realization`, read through the canonical quotient.

## The proof

`H₃(q)` has two representations that together see every braid.

* `rho1 : H₃(q) → L`, `σᵢ ↦ q` (the trivial block). A braid `g` goes to `q^{e(g)}`, where
  `e` is the exponent sum (`rho1_hecke`).
* `rho2 : H₃(q) → M₂(L)`, the reduced Burau matrices rescaled to the Hecke eigenvalues
  `q, −q⁻¹`: `σ₀ ↦ [[q, −q⁻¹], [0, −q⁻¹]]`, `σ₁ ↦ [[−q⁻¹, 0], [−q, q]]` (the block `[2, 1]`).

Specialise `q ↦ i` in the Gaussian integers. Then `σ₀ ↦ i·[[1, 1], [0, 1]]` and
`σ₁ ↦ i·[[1, 0], [−1, 1]]`, which are `i` times the integer Burau matrices at `t = −1`
(`burauNeg`). So a braid `g` goes to `i^{e(g)} · burauNeg g` (`ev_rho2_hecke`).

If `g ↦ 1` in `H₃(q)`, then `q^{e(g)} = 1` in `L`, so `e(g) = 0`; hence `burauNeg g = 1`.
The kernel of `burauNeg` is `⟨Δ⁴⟩` (`kernelIsDeltaFour`), so `g = Δ^{4k}`, and
`e(Δ^{4k}) = 12k = 0` forces `k = 0`.

No field, no order and no numerical value of `q` is used: the coefficients are the ring
`ℤ[q, q⁻¹]` and the specialisation is a ring map to `ℤ[i]`.

-- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §3.3 (Burau),
--      §4.2 (Hecke algebras)
-- Ref: [leitner2026] conj:gauge-hecke-realization
-/

set_option autoImplicit false

namespace QOU.StandardModel.GaugeHeckeBraidThree

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing LaurentPolynomial

/-- The coefficient ring `ℤ[q, q⁻¹]`. -/
abbrev L : Type := LaurentPolynomial ℤ

/-- The generic parameter `q`. -/
noncomputable def q : L := T 1

/-- Its inverse `q⁻¹`. -/
noncomputable def qi : L := T (-1)

theorem q_mul_qi : q * qi = 1 := by
  rw [q, qi, ← T_add]; norm_num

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

/-- The Hecke-normalised reduced Burau matrices (block `[2, 1]`). -/
noncomputable def burauQ : Fin 2 → Matrix (Fin 2) (Fin 2) L
  | 0 => !![q, -qi; 0, -qi]
  | 1 => !![-qi, 0; -q, q]

theorem qi_mul_q : qi * q = 1 := by rw [mul_comm]; exact q_mul_qi

theorem burauQ_quad (i : Fin 2) :
    burauQ i * burauQ i = (q - qi) • burauQ i + (q * qi) • 1 := by
  fin_cases i <;> refine Matrix.ext fun k l => ?_ <;> fin_cases k <;> fin_cases l <;>
    simp only [burauQ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Matrix.smul_apply,
      Matrix.add_apply, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one, smul_eq_mul,
      Fin.isValue, Fin.zero_eta, Fin.mk_one, if_true, if_false, Fin.reduceEq] <;> ring

theorem burauQ_braid :
    burauQ 0 * burauQ 1 * burauQ 0 = burauQ 1 * burauQ 0 * burauQ 1 := by
  refine Matrix.ext fun k l => ?_
  fin_cases k <;> fin_cases l <;>
    simp only [burauQ, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
      Fin.isValue, Fin.zero_eta, Fin.mk_one] <;> ring

/-- `rho2 : H₃(q) → M₂(ℤ[q, q⁻¹])`, the block `[2, 1]`. -/
noncomputable def rho2 : H3 →ₐ[L] Matrix (Fin 2) (Fin 2) L :=
  QOU.SchurWeyl.Hecke.lift L q qi 2 burauQ burauQ_quad
    (fun i hi => by
      have : i = 0 := by ext; have := i.isLt; simp at hi ⊢; omega
      subst this; simpa using burauQ_braid)
    (fun i j hij => by exfalso; have := i.isLt; omega)

/-- `rho1 : H₃(q) → ℤ[q, q⁻¹]`, `σᵢ ↦ q` (the block `[3]`). -/
noncomputable def rho1 : H3 →ₐ[L] L :=
  QOU.SchurWeyl.Hecke.lift L q qi 2 (fun _ => q)
    (fun _ => by
      simp only [smul_eq_mul, mul_one]; ring)
    (fun _ _ => rfl)
    (fun i j hij => by exfalso; have := i.isLt; omega)

/-! ## `rho1` reads the exponent sum -/

/-- `q` as a unit of `L`. -/
noncomputable def uq : Lˣ := ⟨q, qi, q_mul_qi, qi_mul_q⟩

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
  have := congrArg (fun p : L => p n) h1
  simp only [T, Finsupp.single_eq_same] at this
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

/-! ## Specialisation `q ↦ i` -/

/-- `i` as a unit of `ℤ[i]`. -/
def ui : GaussianIntˣ := ⟨⟨0, 1⟩, ⟨0, -1⟩, by decide, by decide⟩

/-- The ring map `ℤ[q, q⁻¹] → ℤ[i]`, `q ↦ i`. -/
noncomputable def ev : L →+* GaussianInt := eval₂ (Int.castRingHom GaussianInt) ui

/-- Integer Burau at `t = −1`, as matrices over `ℤ[i]`. -/
def burauNegI (g : BraidGroup 2) : Matrix (Fin 2) (Fin 2) GaussianInt :=
  (Int.castRingHom GaussianInt).mapMatrix (burauNeg g : Matrix (Fin 2) (Fin 2) ℤ)

/-- `g ↦ i^{e(g)} · burauNeg g`, a monoid map `B₃ → M₂(ℤ[i])`. -/
noncomputable def twisted : BraidGroup 2 →* Matrix (Fin 2) (Fin 2) GaussianInt where
  toFun g := ((ui ^ Multiplicative.toAdd (exponentSum 2 g) : GaussianIntˣ) : GaussianInt) •
    burauNegI g
  map_one' := by simp [burauNegI]
  map_mul' g h := by
    simp only [map_mul, toAdd_mul, zpow_add, Units.val_mul, burauNegI,
      Matrix.SpecialLinearGroup.coe_mul]
    rw [smul_mul_smul_comm, mul_comm (((ui ^ _ : GaussianIntˣ) : GaussianInt))]

/-- `ev ∘ rho2 ∘ hecke` as a monoid map `B₃ → M₂(ℤ[i])`. -/
noncomputable def evRho2 : BraidGroup 2 →* Matrix (Fin 2) (Fin 2) GaussianInt :=
  ((ev.mapMatrix : Matrix (Fin 2) (Fin 2) L →+* Matrix (Fin 2) (Fin 2) GaussianInt) :
    Matrix (Fin 2) (Fin 2) L →* Matrix (Fin 2) (Fin 2) GaussianInt).comp
    ((rho2 : H3 →* Matrix (Fin 2) (Fin 2) L).comp ((Units.coeHom H3).comp hecke))

theorem ev_q : ev q = ⟨0, 1⟩ := by
  rw [ev, q, eval₂_T, zpow_one]; rfl
theorem ev_qi : ev qi = ⟨0, -1⟩ := by
  rw [ev, qi, eval₂_T, zpow_neg, zpow_one]; rfl

theorem rho2_σ (i : Fin 2) : rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 i) = burauQ i :=
  QOU.SchurWeyl.Hecke.lift_σ L q qi 2 _ _ _ _ i

theorem ev_burauQ (i k l : Fin 2) :
    ev (burauQ i k l) = ((ui : GaussianInt) • (Int.castRingHom GaussianInt).mapMatrix
      (burauGen i : Matrix (Fin 2) (Fin 2) ℤ)) k l := by
  fin_cases i <;> fin_cases k <;> fin_cases l <;>
    simp only [burauQ, burauGen, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one, Fin.isValue,
      Fin.zero_eta, Fin.mk_one, Matrix.smul_apply, RingHom.mapMatrix_apply, Matrix.map_apply,
      map_neg, map_zero, ev_q, ev_qi, eq_intCast, smul_eq_mul] <;> decide

theorem ev_rho2_hecke : evRho2 = twisted := by
  have key : evRho2.toHomUnits = twisted.toHomUnits := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    simp only [MonoidHom.coe_toHomUnits]
    change ev.mapMatrix (rho2 ((hecke (σ i) : H3))) = twisted (σ i)
    rw [hecke_σ]
    change ev.mapMatrix (rho2 (QOU.SchurWeyl.Hecke.σ L q qi 2 i)) = twisted (σ i)
    rw [rho2_σ]
    simp only [twisted, MonoidHom.coe_mk, OneHom.coe_mk, exponentSum_σ, toAdd_ofAdd, zpow_one,
      burauNegI, burauNeg_σ]
    refine Matrix.ext fun k l => ?_
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, ev_burauQ]
  ext g : 1
  exact congrArg Units.val (congrArg (fun f => f g) key)

/-! ## Faithfulness -/

theorem burauNegI_injective_one {g : BraidGroup 2} (h : burauNegI g = 1) : burauNeg g = 1 := by
  apply Subtype.ext
  ext k l
  have := congrArg (fun M => (M k l).re) h
  simpa [burauNegI, Matrix.one_apply, apply_ite] using this

/-- **`B₃ → H₃(q)ˣ` is injective at generic `q`.** -/
theorem heckeBraidThree_injective : Function.Injective hecke := by
  rw [injective_iff_map_eq_one]
  intro g hg
  -- The trivial block: `q^{e(g)} = 1`, so `e(g) = 0`.
  have he : Multiplicative.toAdd (exponentSum 2 g) = 0 := by
    have h1 := rho1_hecke g
    rw [hg, map_one] at h1
    have h2 := congrArg Units.val h1
    simp only [Units.val_one, zpowersHom_apply] at h2
    exact T_eq_one ((uq_zpow _).symm.trans h2.symm)
  -- The block `[2, 1]` at `q = i`: `burauNeg g = 1`.
  have hb : burauNeg g = 1 := by
    have h3 := congrArg (fun f => f g) ev_rho2_hecke
    simp only [evRho2, twisted, MonoidHom.coe_comp, Function.comp_apply, hg,
      Units.val_one, map_one, MonoidHom.coe_mk, OneHom.coe_mk, he, zpow_zero] at h3
    exact burauNegI_injective_one (by simpa using h3.symm)
  -- The kernel of `burauNeg` is `⟨Δ⁴⟩`, and `e(Δ⁴) = 12`.
  obtain ⟨k, rfl⟩ := kernelIsDeltaFour g hb
  have h12 : Multiplicative.toAdd (exponentSum 2 ((delta ^ 4) ^ k)) = 12 * k := by
    rw [map_zpow, exponentSum_delta_four, toAdd_zpow, toAdd_ofAdd, smul_eq_mul, mul_comm]
  rw [h12] at he
  have : k = 0 := by omega
  simp [this]

/-! ## The `[2, 1]` character of `β β*` for `β = σ₁σ₂⁻¹` (mirror reading)

With `β* = σ₁⁻¹σ₂` (letters inverted, order kept), `ββ* = σ₁σ₂⁻¹σ₁⁻¹σ₂`. Its character on the
block `[2, 1]` is `−1 − h²`, with `h = q − q⁻¹`. The inverse of `σᵢ` is `σᵢ − h`. -/

/-- **`χ_{[2,1]}(σ₁σ₂⁻¹σ₁⁻¹σ₂) = −1 − h²`.** -/
theorem chi21_beta_mirror :
    Matrix.trace (burauQ 0 * (burauQ 1 - (q - qi) • 1) * (burauQ 0 - (q - qi) • 1) * burauQ 1)
      = -1 - (q - qi) ^ 2 := by
  simp only [Matrix.trace, Fin.sum_univ_two, Matrix.diag, burauQ, Matrix.mul_apply,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
    Fin.isValue, smul_eq_mul, Fin.zero_eta, Fin.mk_one, if_true, Fin.reduceEq, if_false]
  linear_combination (-qi ^ 2 + qi * q - q ^ 2 - 1) * q_mul_qi

end QOU.StandardModel.GaugeHeckeBraidThree
