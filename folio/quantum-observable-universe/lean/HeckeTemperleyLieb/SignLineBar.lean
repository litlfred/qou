import HeckeTemperleyLieb.HeckeRegularRep
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# The sign line of `H₃(q)` over a commutative ring, and its bar-invariant generator

`K` is a commutative ring and `q` a unit. `signGen = c₀c₁c₀ - c₀` with `cᵢ = q⁻¹ - σᵢ⁻¹`, the image of
`a₀a₁a₀ - a₀`, `aᵢ = σᵢ + q⁻¹`, under the sign twist `σᵢ ↦ -σᵢ⁻¹`.

* `sign_line_spanned`: `σᵢ y = -q⁻¹ y` for `i = 0, 1` exactly when `y` is a multiple of `signGen`, and
  `c ↦ c • signGen` is injective.
* `sign_line_every_item`: every item of `prop:sign-line-bar-normaliser`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SignLineBar

open Hecke HeckeCoset Equiv Finsupp

section identities

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {u v : K} {s t : A}

/-- `c₀c₁c₀ - c₀` in the standard elements. -/
theorem expand (huv : u * v = 1) (hs : s * s = (u - v) • s + 1) :
    (u • 1 - s) * (u • 1 - t) * (u • 1 - s) - (u • 1 - s) =
      u ^ 3 • (1 : A) - u ^ 2 • (s + t) + u • (s * t + t * s) - s * t * s := by
  have e : (u • (1 : A) - s) * (u • 1 - t) * (u • 1 - s) - (u • 1 - s) =
      u ^ 3 • (1 : A) - (2 * u ^ 2) • s - u ^ 2 • t + u • (s * s) + u • (s * t + t * s) - s * t * s -
        u • 1 + s := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_add, mul_assoc]
    module
  rw [e, hs]
  have h : u • ((u - v) • s + 1) = (u ^ 2 - 1) • s + u • (1 : A) := by
    rw [smul_add, smul_smul]
    congr 2
    linear_combination -huv
  rw [h]
  module

/-- The generator is killed by `s + v`. -/
theorem left_mul (huv : u * v = 1) (hs : s * s = (u - v) • s + 1) :
    s * (u ^ 3 • (1 : A) - u ^ 2 • (s + t) + u • (s * t + t * s) - s * t * s) =
      (-v) • (u ^ 3 • (1 : A) - u ^ 2 • (s + t) + u • (s * t + t * s) - s * t * s) := by
  have h1 : s * (s * t) = (u - v) • (s * t) + t := by rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  have h2 : s * (s * (t * s)) = (u - v) • (s * (t * s)) + t * s := by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  simp only [mul_sub, mul_add, mul_smul_comm, mul_one, mul_assoc, h1, h2, hs]
  match_scalars
  · ring
  · linear_combination u ^ 2 * huv
  · ring
  · linear_combination (-u) * huv
  · ring
  · linear_combination huv

end identities

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "H" => Hecke K (q : K) ((q⁻¹ : Kˣ) : K) 2
local notation "σ'" => Hecke.σ K (q : K) ((q⁻¹ : Kˣ) : K) 2
local notation "τ'" => Hecke.σInv K (q : K) ((q⁻¹ : Kˣ) : K) 2

/-- `aᵢ = σᵢ + q⁻¹`. -/
noncomputable def kl (i : Fin 2) : H := σ' i + ((q⁻¹ : Kˣ) : K) • 1

/-- `cᵢ = q⁻¹ - σᵢ⁻¹`. -/
noncomputable def klSign (i : Fin 2) : H := ((q⁻¹ : Kˣ) : K) • 1 - τ' i

/-- The generator `x' = c₀c₁c₀ - c₀` of the sign line. -/
noncomputable def signGen : H := klSign q 0 * klSign q 1 * klSign q 0 - klSign q 0

/-- `[3]_q! = (q + q⁻¹)(q² + 1 + q⁻²)`. -/
def fact3 : K := (q + (q⁻¹ : Kˣ)) * ((q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2)

variable {q}

theorem quad (i : Fin 2) : σ' i * σ' i = ((q : K) - ((q⁻¹ : Kˣ) : K)) • σ' i + 1 :=
  σ_quadratic_qou K _ _ 2 q.mul_inv i

theorem braid : σ' 0 * σ' 1 * σ' 0 = σ' 1 * σ' 0 * σ' 1 := σ_braid K _ _ 2 0 (by decide)

theorem klSign_eq (i : Fin 2) : klSign q i = (q : K) • 1 - σ' i := by
  rw [klSign, Hecke.σInv]; module

theorem signGen_eq : signGen q = (q : K) ^ 3 • (1 : H) - (q : K) ^ 2 • (σ' 0 + σ' 1) +
    (q : K) • (σ' 0 * σ' 1 + σ' 1 * σ' 0) - σ' 0 * σ' 1 * σ' 0 := by
  rw [signGen, klSign_eq, klSign_eq]
  exact expand q.mul_inv (quad 0)

theorem sigma_mul_signGen (i : Fin 2) : σ' i * signGen q = -((q⁻¹ : Kˣ) : K) • signGen q := by
  fin_cases i
  · change σ' 0 * _ = _
    rw [signGen_eq]; exact left_mul q.mul_inv (quad 0)
  · change σ' 1 * _ = _
    rw [signGen_eq, braid, add_comm (σ' 0), add_comm (σ' 0 * σ' 1)]
    exact left_mul q.mul_inv (quad 1)

theorem klSign_mul {y : H} (hy : ∀ i, σ' i * y = -((q⁻¹ : Kˣ) : K) • y) (i : Fin 2) :
    klSign q i * y = ((q : K) + ((q⁻¹ : Kˣ) : K)) • y := by
  rw [klSign_eq, sub_mul, hy, smul_mul_assoc, one_mul]; module

theorem signGen_mul {y : H} (hy : ∀ i, σ' i * y = -((q⁻¹ : Kˣ) : K) • y) :
    signGen q * y = fact3 q • y := by
  rw [signGen, sub_mul, mul_assoc, mul_assoc, klSign_mul hy, mul_smul_comm, klSign_mul hy, mul_smul_comm,
    mul_smul_comm, klSign_mul hy, smul_smul, smul_smul, ← sub_smul]
  congr 1
  rw [fact3]
  linear_combination (2 * ((q : K) + ((q⁻¹ : Kˣ) : K))) * q.mul_inv

/-- The coordinate map of the regular representation: `y ↦ y · e₁`. -/
noncomputable def coord : H →ₗ[K] RegMod K 2 :=
  LinearMap.applyₗ (single 1 1) ∘ₗ (regRep (q : K) ((q⁻¹ : Kˣ) : K) 2).toLinearMap

theorem coord_injective : Function.Injective (coord (q := q)) := by
  have h : coord (q := q) = (stdBasisAny (q : K) ((q⁻¹ : Kˣ) : K) 2).repr.toLinearMap := by
    refine (stdBasisAny (q : K) ((q⁻¹ : Kˣ) : K) 2).ext fun w => ?_
    rw [LinearEquiv.coe_coe, Module.Basis.repr_self, stdBasisAny_apply]
    exact regRep_stdElt_one _ _ 2 w
  rw [h]
  exact LinearEquiv.injective _

theorem coord_sigma (i : Fin 2) (y : H) : coord (σ' i * y) = Lop (q : K) ((q⁻¹ : Kˣ) : K) 2 i (coord y) := by
  change regRep _ _ 2 (σ' i * y) (single 1 1) = Lop _ _ 2 i (regRep _ _ 2 y (single 1 1))
  rw [map_mul, Module.End.mul_apply, regRep, lift_σ]

theorem descent : ∀ (i : Fin 2) (w v : Perm (Fin 3)), w⁻¹ i.castSucc < w⁻¹ i.succ →
    ((v⁻¹ i.castSucc < v⁻¹ i.succ → adjT i * v ≠ w ∧ v ≠ adjT i * w) ∧
      (¬ v⁻¹ i.castSucc < v⁻¹ i.succ → v ≠ w ∧ (adjT i * v = w ↔ v = adjT i * w))) := by
  decide +kernel

/-- Where `sᵢw > w`, the coefficient of `Lᵢ Y` at `w` is that of `Y` at `sᵢw`. -/
theorem Lop_apply_of_lt (i : Fin 2) (Y : RegMod K 2) (w : Perm (Fin 3)) (hw : w⁻¹ i.castSucc < w⁻¹ i.succ) :
    Lop (q : K) ((q⁻¹ : Kˣ) : K) 2 i Y w = Y (adjT i * w) := by
  induction Y using Finsupp.induction_linear with
  | zero => rw [map_zero]; rfl
  | add a b ha hb => rw [map_add, Finsupp.add_apply, Finsupp.add_apply, ha, hb]
  | single v c =>
    obtain ⟨h1, h2⟩ := descent i w v hw
    rw [← smul_single_one, map_smul, Lop_single, Finsupp.smul_apply, Finsupp.smul_apply]
    congr 1
    split_ifs with h
    · rw [single_eq_of_ne (h1 h).1.symm, single_eq_of_ne (h1 h).2.symm]
    · have h3 : (single v (1 : K)) w = 0 := single_eq_of_ne (h2 h).1.symm
      rw [q.mul_inv, one_smul, Finsupp.add_apply, Finsupp.smul_apply, h3, smul_zero, zero_add]
      by_cases h4 : adjT i * v = w
      · rw [h4, single_eq_same, ← (h2 h).2.1 h4, single_eq_same]
      · rw [single_eq_of_ne (Ne.symm h4), single_eq_of_ne fun e => h4 ((h2 h).2.2 e.symm)]

theorem perm_three : ∀ w : Perm (Fin 3), w = 1 ∨ w = adjT 0 * 1 ∨ w = adjT 1 * 1 ∨
    w = adjT 1 * (adjT 0 * 1) ∨ w = adjT 0 * (adjT 1 * 1) ∨ w = adjT 0 * (adjT 1 * (adjT 0 * 1)) := by
  decide +kernel

/-- An element of the sign line whose coefficient at `1` is zero is zero. -/
theorem eq_zero_of_coord {y : H} (hy : ∀ i, σ' i * y = -((q⁻¹ : Kˣ) : K) • y) (h1 : coord y 1 = 0) : y = 0 := by
  have step : ∀ (i : Fin 2) (w : Perm (Fin 3)), w⁻¹ i.castSucc < w⁻¹ i.succ → coord y w = 0 →
      coord y (adjT i * w) = 0 := fun i w hw h => by
    rw [← Lop_apply_of_lt (q := q) i (coord y) w hw, ← coord_sigma, hy, map_smul, Finsupp.smul_apply, h,
      smul_zero]
  have a0 := step 0 1 (by decide) h1
  have a1 := step 1 1 (by decide) h1
  have a10 := step 1 _ (by decide) a0
  have a01 := step 0 _ (by decide) a1
  have a010 := step 0 _ (by decide) a10
  refine coord_injective (q := q) ?_
  rw [map_zero]
  ext w
  rcases perm_three w with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

/-- The coefficient of `x'` on the identity braid is `q³`. -/
theorem coord_signGen : coord (signGen q) 1 = (q : K) ^ 3 := by
  have e1 : coord (1 : H) = single 1 1 := by
    change regRep _ _ 2 1 (single 1 1) = _; rw [map_one]; rfl
  have up : ∀ (i : Fin 2) (y : H) (w : Perm (Fin 3)), coord y = single w 1 → w⁻¹ i.castSucc < w⁻¹ i.succ →
      coord (σ' i * y) = single (adjT i * w) 1 := fun i y w h hw => by
    rw [coord_sigma, h, Lop_single_of_lt _ _ 2 i w hw]
  have a0 : coord (σ' 0) = single (adjT 0 * 1) 1 := by simpa using up 0 1 1 e1 (by decide)
  have a1 : coord (σ' 1) = single (adjT 1 * 1) 1 := by simpa using up 1 1 1 e1 (by decide)
  have a01 := up 0 _ _ a1 (by decide)
  have a10 := up 1 _ _ a0 (by decide)
  have a010 := up 0 _ _ a10 (by decide)
  rw [signGen_eq, mul_assoc]
  simp only [map_sub, map_add, map_smul, e1, a0, a1, a01, a10, a010, Finsupp.sub_apply, Finsupp.add_apply,
    Finsupp.smul_apply, single_eq_same, smul_eq_mul]
  have z : ∀ w : Perm (Fin 3), 1 ≠ w → (single w (1 : K)) 1 = 0 := fun w h => single_eq_of_ne h
  rw [z _ (by decide), z _ (by decide), z _ (by decide), z _ (by decide), z _ (by decide)]
  ring

/-- **The sign line.** It is free of rank one on `x'`. -/
theorem sign_line_spanned (y : H) : (∀ i, σ' i * y = -((q⁻¹ : Kˣ) : K) • y) ↔ ∃! c : K, c • signGen q = y := by
  constructor
  · intro hy
    have h3 : ((q⁻¹ : Kˣ) : K) ^ 3 * (q : K) ^ 3 = 1 := by rw [← mul_pow, q.inv_mul, one_pow]
    refine ⟨coord y 1 * ((q⁻¹ : Kˣ) : K) ^ 3, ?_, fun c hc => ?_⟩
    · refine sub_eq_zero.1 (eq_zero_of_coord (q := q) (fun i => ?_) ?_)
      · rw [mul_sub, mul_smul_comm, sigma_mul_signGen, hy, smul_sub, smul_comm]
      · rw [map_sub, map_smul, Finsupp.sub_apply, Finsupp.smul_apply, coord_signGen, smul_eq_mul, mul_assoc, h3,
          mul_one, sub_self]
    · rw [← hc, map_smul, Finsupp.smul_apply, coord_signGen, smul_eq_mul]
      linear_combination (-c) * h3
  · rintro ⟨c, rfl, -⟩ i
    rw [mul_smul_comm, sigma_mul_signGen, smul_comm]

theorem smul_signGen_inj {c d : K} : c • signGen q = d • signGen q ↔ c = d := by
  refine ⟨fun h => ?_, fun h => by rw [h]⟩
  obtain ⟨e, -, he⟩ := (sign_line_spanned (q := q) (d • signGen q)).1 fun i => by
    rw [mul_smul_comm, sigma_mul_signGen, smul_comm]
  exact (he c h).trans (he d rfl).symm

/-- The sign twist `σᵢ ↦ -σᵢ⁻¹`. -/
theorem exists_signTwist : ∃ θ : H →ₐ[K] H, ∀ i, θ (σ' i) = -τ' i := by
  have hb : τ' 0 * τ' 1 * τ' 0 = τ' 1 * τ' 0 * τ' 1 := by
    have l : ∀ i, τ' i * σ' i = 1 := σInv_mul_σ K _ _ 2 q.mul_inv
    have r : ∀ i, σ' i * τ' i = 1 := σ_mul_σInv K _ _ 2 q.mul_inv
    have h1 : τ' 0 * τ' 1 * τ' 0 * (σ' 0 * σ' 1 * σ' 0) = 1 := by
      rw [show τ' 0 * τ' 1 * τ' 0 * (σ' 0 * σ' 1 * σ' 0) = τ' 0 * (τ' 1 * (τ' 0 * σ' 0) * σ' 1) * σ' 0 by
        noncomm_ring, l, mul_one, l, mul_one, l]
    have h2 : σ' 0 * σ' 1 * σ' 0 * (τ' 1 * τ' 0 * τ' 1) = 1 := by
      rw [braid, show σ' 1 * σ' 0 * σ' 1 * (τ' 1 * τ' 0 * τ' 1) = σ' 1 * (σ' 0 * (σ' 1 * τ' 1) * τ' 0) * τ' 1 by
        noncomm_ring, r, mul_one, r, mul_one, r]
    exact left_inv_eq_right_inv h1 h2
  refine ⟨Hecke.lift K _ _ 2 (fun i => -τ' i) (fun i => ?_) (fun i hi => ?_) (fun i j h => ?_), fun i =>
    Hecke.lift_σ K _ _ 2 _ _ _ _ i⟩
  · change -τ' i * -τ' i = ((q : K) - ((q⁻¹ : Kˣ) : K)) • -τ' i + ((q : K) * ((q⁻¹ : Kˣ) : K)) • (1 : H)
    rw [neg_mul_neg, q.mul_inv, one_smul, Hecke.σInv]
    have e : ∀ (a : H) (c : K), (a - c • 1) * (a - c • 1) = a * a - (2 * c) • a + (c * c) • 1 := fun a c => by
      simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
      module
    rw [e, quad]
    module
  · obtain rfl : i = 0 := by omega
    change -τ' 0 * -τ' 1 * -τ' 0 = -τ' 1 * -τ' 0 * -τ' 1
    rw [neg_mul_neg, neg_mul_neg, mul_neg, mul_neg, hb]
  · omega

section involution

variable {τ : K →+* K}

theorem tau_inv (h : τ q = ((q⁻¹ : Kˣ) : K)) : τ ((q⁻¹ : Kˣ) : K) = q := by
  have e : τ (q : K) * τ ((q⁻¹ : Kˣ) : K) = 1 := by rw [← map_mul, q.mul_inv, map_one]
  rw [h] at e
  calc τ ((q⁻¹ : Kˣ) : K) = (q * ((q⁻¹ : Kˣ) : K)) * τ ((q⁻¹ : Kˣ) : K) := by rw [q.mul_inv, one_mul]
    _ = q := by rw [mul_assoc, e, mul_one]

theorem tau_zpow (h : τ q = ((q⁻¹ : Kˣ) : K)) (m : ℤ) : τ ((q ^ m : Kˣ) : K) = ((q ^ (-m) : Kˣ) : K) := by
  have e : Units.map (τ : K →* K) q = q⁻¹ := Units.ext h
  change ((Units.map (τ : K →* K) (q ^ m) : Kˣ) : K) = _
  rw [map_zpow, e, inv_zpow, zpow_neg]

theorem bar_smul {bar : H →+* H} (hc : ∀ c, bar (algebraMap K H c) = algebraMap K H (τ c)) (c : K) (y : H) :
    bar (c • y : H) = (τ c • bar y : H) := by
  rw [Algebra.smul_def, map_mul, hc, ← Algebra.smul_def]

theorem bar_signGen {bar : H →+* H} (h : τ q = ((q⁻¹ : Kˣ) : K)) (hc : ∀ c, bar (algebraMap K H c) = algebraMap K H (τ c))
    (hs : ∀ i, bar (σ' i) = τ' i) : bar (signGen q) = signGen q := by
  have hk : ∀ i, bar (klSign q i) = klSign q i := fun i => by
    rw [klSign_eq, map_sub, bar_smul hc, map_one, hs, h, ← klSign_eq, klSign]
  rw [signGen, map_sub, map_mul, map_mul, hk, hk]

theorem tau_fact3 (h : τ q = ((q⁻¹ : Kˣ) : K)) : τ (fact3 q) = fact3 q := by
  simp only [fact3, map_mul, map_add, map_pow, map_one, h, tau_inv h]
  ring

/-- `ε q^m x'` with `ε = ±1` is bar-invariant exactly when `q^{2m} = 1`. -/
theorem bar_zpow_iff {bar : H →+* H} (h : τ q = ((q⁻¹ : Kˣ) : K)) (hc : ∀ c, bar (algebraMap K H c) = algebraMap K H (τ c))
    (hs : ∀ i, bar (σ' i) = τ' i) (ε : ℤˣ) (m : ℤ) :
    bar ((((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q) = (((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q ↔
      q ^ (2 * m) = 1 := by
  rw [bar_smul hc, bar_signGen h hc hs, smul_signGen_inj, map_mul, map_intCast, tau_zpow h]
  have hε : ((ε : ℤ) : K) * ((ε : ℤ) : K) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  constructor
  · intro e
    have e' : ((q ^ (-m) : Kˣ) : K) = ((q ^ m : Kˣ) : K) := by
      linear_combination ((ε : ℤ) : K) * e - (((q ^ (-m) : Kˣ) : K) - ((q ^ m : Kˣ) : K)) * hε
    rw [two_mul, zpow_add]
    nth_rewrite 1 [← Units.ext e']
    rw [← zpow_add, neg_add_cancel, zpow_zero]
  · intro e
    congr 2
    rw [zpow_neg, inv_eq_iff_mul_eq_one, ← zpow_add, ← two_mul, e]

end involution

variable (q) in
/-- **The bar-invariant generator of the sign line, every item**, over a commutative ring `K` and a unit `q`.
(0) `x'` is the image of `a₀a₁a₀ - a₀` under the sign twist, `σᵢ x' = -q⁻¹x'`, and the elements with
this property are the multiples `c x'`, with `c` unique. (1) `x'` is bar-invariant, `x'² = [3]_q! x'`, and `[3]_q!` is
fixed by `q ↦ q⁻¹`. (2) `q⁻³x'` squares to `c_sign = q⁻³[3]_q!` times itself. It is bar-invariant exactly when
`q⁶ = 1`, and `c_sign` is invariant exactly when `(q⁶ - 1)[3]_q! = 0`. (3) `±q^m x'` is bar-invariant exactly
when `q^{2m} = 1`. (4) `q⁻³x' = 1 - q⁻¹(σ₀ + σ₁) + q⁻²(σ₀σ₁ + σ₁σ₀) - q⁻³σ₀σ₁σ₀`. -/
theorem sign_line_every_item :
    ((∃ θ : H →ₐ[K] H, ∀ i, θ (σ' i) = -τ' i) ∧
      (∀ θ : H →ₐ[K] H, (∀ i, θ (σ' i) = -τ' i) → θ (kl q 0 * kl q 1 * kl q 0 - kl q 0) = signGen q) ∧
      ∀ y : H, (∀ i, σ' i * y = -((q⁻¹ : Kˣ) : K) • y) ↔ ∃! c : K, c • signGen q = y) ∧
    signGen q * signGen q = fact3 q • signGen q ∧
    (∀ c : K, c • signGen q * c • signGen q = (c * fact3 q) • c • signGen q) ∧
    (((q⁻¹ : Kˣ) : K) ^ 3 • signGen q = 1 - ((q⁻¹ : Kˣ) : K) • (σ' 0 + σ' 1) +
      ((q⁻¹ : Kˣ) : K) ^ 2 • (σ' 0 * σ' 1 + σ' 1 * σ' 0) - ((q⁻¹ : Kˣ) : K) ^ 3 • (σ' 0 * σ' 1 * σ' 0)) ∧
    ∀ (τ : K →+* K) (bar : H →+* H), τ q = ((q⁻¹ : Kˣ) : K) →
      (∀ c, bar (algebraMap K H c) = algebraMap K H (τ c)) → (∀ i, bar (σ' i) = τ' i) →
      bar (signGen q) = signGen q ∧ τ (fact3 q) = fact3 q ∧
      (bar (((q⁻¹ : Kˣ) : K) ^ 3 • signGen q) = ((q⁻¹ : Kˣ) : K) ^ 3 • signGen q ↔ q ^ 6 = 1) ∧
      (τ (((q⁻¹ : Kˣ) : K) ^ 3 * fact3 q) = ((q⁻¹ : Kˣ) : K) ^ 3 * fact3 q ↔ ((q : K) ^ 6 - 1) * fact3 q = 0) ∧
      ∀ (ε : ℤˣ) (m : ℤ), bar ((((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q) =
        (((ε : ℤ) : K) * ((q ^ m : Kˣ) : K)) • signGen q ↔ q ^ (2 * m) = 1 := by
  refine ⟨⟨exists_signTwist, fun θ hθ => ?_, sign_line_spanned⟩, signGen_mul sigma_mul_signGen, fun c => ?_, ?_,
    fun τ bar h hc hs => ⟨bar_signGen h hc hs, tau_fact3 h, ?_, ?_, bar_zpow_iff h hc hs⟩⟩
  · have hk : ∀ i, θ (kl q i) = klSign q i := fun i => by
      rw [kl, map_add, hθ, map_smul, map_one, klSign]; abel
    rw [map_sub, map_mul, map_mul, hk, hk, signGen]
  · rw [smul_mul_smul_comm, signGen_mul sigma_mul_signGen, smul_smul, smul_smul]
    congr 1; ring
  · have e : ∀ k : ℕ, ((q⁻¹ : Kˣ) : K) ^ k * (q : K) ^ k = 1 := fun k => by rw [← mul_pow, q.inv_mul, one_pow]
    have e1 : ((q⁻¹ : Kˣ) : K) ^ 3 * (q : K) ^ 2 = ((q⁻¹ : Kˣ) : K) := by linear_combination ((q⁻¹ : Kˣ) : K) * e 2
    have e2 : ((q⁻¹ : Kˣ) : K) ^ 3 * (q : K) = ((q⁻¹ : Kˣ) : K) ^ 2 := by
      linear_combination ((q⁻¹ : Kˣ) : K) ^ 2 * e 1
    rw [signGen_eq, smul_sub, smul_add, smul_sub, smul_smul, smul_smul, smul_smul, e, e1, e2, one_smul]
  · have h3 := bar_zpow_iff h hc hs 1 (-3)
    have e : ((q ^ (-3 : ℤ) : Kˣ) : K) = ((q⁻¹ : Kˣ) : K) ^ 3 := by
      rw [show q ^ (-3 : ℤ) = q⁻¹ ^ 3 by rw [zpow_neg, inv_pow]; rfl, Units.val_pow_eq_pow_val]
    rw [Units.val_one, Int.cast_one, one_mul, e] at h3
    rw [h3, show q ^ (2 * (-3) : ℤ) = (q ^ 6)⁻¹ by rw [show (2 * (-3) : ℤ) = -(6 : ℕ) by norm_num, zpow_neg,
      zpow_natCast], inv_eq_one]
  · rw [map_mul, map_pow, tau_inv h, tau_fact3 h]
    have e : (q : K) ^ 3 * ((q⁻¹ : Kˣ) : K) ^ 3 = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
    constructor
    · intro h'; linear_combination (q : K) ^ 3 * h' + fact3 q * e
    · intro h'; linear_combination ((q⁻¹ : Kˣ) : K) ^ 3 * h' - (q : K) ^ 3 * fact3 q * e

end QOU.SchurWeyl.SignLineBar
