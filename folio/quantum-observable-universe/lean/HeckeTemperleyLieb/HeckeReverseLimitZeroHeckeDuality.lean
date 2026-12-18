/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.IwahoriHecke
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

-- Lean v4.35 port: these proofs unfold quotient-algebra and vector-literal definitions at default
-- transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Reverse Crystal Limit `q → ∞`, `0`-Hecke Duality, and KL Bar Involution for All `n`

Establishes the algebraic and `0`-Hecke boundary closure of `conj:reverse-limit-q-to-infinity`
and Item 2 of `conj:quantum-langlands-dual` over an **arbitrary commutative ring** `[CommRing R]`
and for **every** generator rank `n : ℕ` (`H_{n+1}`):

1. **Kashiwara `q = 0` `0`-Hecke vs Reverse `q → ∞` `0`-Hecke Algebras (§1–§2):**
   Identifies `ZeroHecke R n := IwahoriHecke R 0 n` (`π_i² = -π_i`) as the `q = 0` specialization
   of `H_{n+1}(q)` and constructs `RevZeroHecke R n` (`πBar_i² = πBar_i`) as the `u = q⁻¹ = 0`
   specialization of the inverted-parameter family, together with two canonical involutive
   `R`-algebra isomorphisms:
   - `zeroHeckeNegEquiv : ZeroHecke R n ≃ₐ[R] RevZeroHecke R n` (`π_i ↦ -πBar_i`),
   - `zeroHeckeCompEquiv : ZeroHecke R n ≃ₐ[R] RevZeroHecke R n` (`π_i ↦ πBar_i - 1`).
2. **Polynomial `q → 0` and Inverted-Polynomial `q⁻¹ → 0` (`q → ∞`) Boundary Compatibility (§3):**
   Constructs `PolyHecke R n := IwahoriHecke (Polynomial R) Polynomial.X n` with surjective `q = 0`
   evaluation homomorphism `evalAtZeroHom : PolyHecke R n →+* ZeroHecke R n`, and
   `InvPolyHecke R n` (`τ̂_i² = (1 - u) τ̂_i + u` over `Polynomial R`, modeling `τ̂_i = q⁻¹ σ_i` in
   `u = q⁻¹`) with surjective `u = 0` (`q → ∞`) evaluation `evalAtInftyHom : InvPolyHecke R n →+*
   RevZeroHecke R n`. Proves `polyToInvPolyEquiv : PolyHecke R n ≃ₐ[Polynomial R] InvPolyHecke R n`
   (`σ_i ↦ -τ̂_i`) and exact boundary intertwining `evalAtInfty_comp_polyToInvPolyEquiv`.
3. **Generic Laurent Localization & Involutive Kazhdan–Lusztig Bar Equivalence (§4):**
   Embeds both `PolyHecke R n` (`σ_i ↦ σ_i`) and `InvPolyHecke R n` (`τ̂_i ↦ T(-1) • σ_i`) into
   `LaurentHecke R n := IwahoriHecke (LaurentPolynomial R) (LaurentPolynomial.T 1) n`, proves
   parameter-rescaling compatibility in `LaurentHecke R n`, and constructs the involutive
   Kazhdan–Lusztig bar ring-equivalence `klBarRingEquiv : LaurentHecke R n ≃+* LaurentHecke R n`
   (`T k ↦ T (-k)`, `σ_i ↦ σ_i⁻¹`) for every `n : ℕ` over `[CommRing R]`.
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality

open FreeAlgebra QOU.Hecke

/-! ## §1. Scalar-Twisted Universal Property of `IwahoriHecke` -/

section TwistedLift

variable {K₁ : Type*} [CommRing K₁] {K₂ : Type*} [CommRing K₂]
variable {B : Type*} [Ring B] [Algebra K₂ B]

/-- A family `s : Fin n → B` satisfying the `IwahoriHecke K₁ q₁ n` relations twisted along
    a scalar ring homomorphism `φ : K₁ →+* K₂`. -/
structure IsTwistedHeckeFamily (φ : K₁ →+* K₂) (q₁ : K₁) (n : ℕ) (s : Fin n → B) : Prop where
  /-- Twisted Hecke quadratic relation `s_i² = φ(q₁ - 1) • s_i + φ(q₁) • 1`. -/
  quadratic : ∀ i : Fin n, s i * s i = φ (q₁ - 1) • s i + φ q₁ • (1 : B)
  /-- Adjacent braid relation `s_i s_{i+1} s_i = s_{i+1} s_i s_{i+1}`. -/
  braid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
    s i * s ⟨(i : ℕ) + 1, hi⟩ * s i = s ⟨(i : ℕ) + 1, hi⟩ * s i * s ⟨(i : ℕ) + 1, hi⟩
  /-- Far commutation relation `s_i s_j = s_j s_i` for `j + 2 ≤ i`. -/
  commute : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → s i * s j = s j * s i

/-- Universal ring homomorphism `IwahoriHecke K₁ q₁ n →+* B` twisting scalars by `φ : K₁ →+* K₂`. -/
def liftTwistedRingHom (φ : K₁ →+* K₂) (q₁ : K₁) (n : ℕ)
    (s : Fin n → B) (hs : IsTwistedHeckeFamily φ q₁ n s) :
    IwahoriHecke K₁ q₁ n →+* B := by
  letI : Algebra K₁ B := Algebra.compHom B φ
  have hsmul : ∀ (c : K₁) (b : B), c • b = φ c • b := fun _ _ => rfl
  have hrel : ∀ {x y : FreeAlgebra K₁ (Fin n)}, HeckeRel K₁ q₁ n x y →
      FreeAlgebra.lift K₁ s x = FreeAlgebra.lift K₁ s y := by
    intro x y hr
    induction hr with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply, hsmul]
        exact hs.quadratic i
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hs.braid i hi
    | commute i j hij =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        exact hs.commute i j hij
  exact (RingQuot.liftAlgHom K₁ ⟨FreeAlgebra.lift K₁ s, fun _ _ hr => hrel hr⟩).toRingHom

/-- Generator action of `liftTwistedRingHom`. -/
@[simp]
theorem liftTwistedRingHom_σ (φ : K₁ →+* K₂) (q₁ : K₁) (n : ℕ)
    (s : Fin n → B) (hs : IsTwistedHeckeFamily φ q₁ n s) (i : Fin n) :
    liftTwistedRingHom φ q₁ n s hs (IwahoriHecke.σ K₁ q₁ n i) = s i := by
  letI : Algebra K₁ B := Algebra.compHom B φ
  change (RingQuot.liftAlgHom K₁ ⟨FreeAlgebra.lift K₁ s, _⟩)
    (RingQuot.mkAlgHom K₁ (HeckeRel K₁ q₁ n) (FreeAlgebra.ι K₁ i)) = s i
  rw [RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

/-- Scalar action of `liftTwistedRingHom`. -/
@[simp]
theorem liftTwistedRingHom_algebraMap (φ : K₁ →+* K₂) (q₁ : K₁) (n : ℕ)
    (s : Fin n → B) (hs : IsTwistedHeckeFamily φ q₁ n s) (c : K₁) :
    liftTwistedRingHom φ q₁ n s hs (algebraMap K₁ (IwahoriHecke K₁ q₁ n) c) =
      algebraMap K₂ B (φ c) := by
  letI : Algebra K₁ B := Algebra.compHom B φ
  have hmk : algebraMap K₁ (IwahoriHecke K₁ q₁ n) c =
      RingQuot.mkAlgHom K₁ (HeckeRel K₁ q₁ n) (algebraMap K₁ (FreeAlgebra K₁ (Fin n)) c) :=
    (AlgHom.commutes (RingQuot.mkAlgHom K₁ (HeckeRel K₁ q₁ n)) c).symm
  rw [hmk]
  change (RingQuot.liftAlgHom K₁ ⟨FreeAlgebra.lift K₁ s, _⟩)
    (RingQuot.mkAlgHom K₁ (HeckeRel K₁ q₁ n) (algebraMap K₁ (FreeAlgebra K₁ (Fin n)) c)) =
    algebraMap K₂ B (φ c)
  rw [RingQuot.liftAlgHom_mkAlgHom_apply, AlgHom.commutes]
  rfl

end TwistedLift

section ExtAndAlgLift

variable {K₁ : Type*} [CommRing K₁]

/-- Two ring homomorphisms out of `IwahoriHecke K₁ q₁ n` agreeing on scalars and generators
    are equal. -/
theorem hecke_ringHom_ext {B : Type*} [Ring B] {q₁ : K₁} {n : ℕ}
    {f g : IwahoriHecke K₁ q₁ n →+* B}
    (hscal : ∀ c : K₁,
      f (algebraMap K₁ (IwahoriHecke K₁ q₁ n) c) = g (algebraMap K₁ (IwahoriHecke K₁ q₁ n) c))
    (hgen : ∀ i : Fin n, f (IwahoriHecke.σ K₁ q₁ n i) = g (IwahoriHecke.σ K₁ q₁ n i)) :
    f = g := by
  ext x
  rcases RingQuot.mkAlgHom_surjective K₁ (HeckeRel K₁ q₁ n) x with ⟨u, rfl⟩
  induction u using FreeAlgebra.induction with
  | grade0 c =>
      have hm : RingQuot.mkAlgHom K₁ (HeckeRel K₁ q₁ n) (algebraMap K₁ _ c) =
          algebraMap K₁ (IwahoriHecke K₁ q₁ n) c :=
        AlgHom.commutes _ c
      rw [hm]
      exact hscal c
  | grade1 i =>
      exact hgen i
  | add a b iha ihb =>
      simp only [map_add, iha, ihb]
  | mul a b iha ihb =>
      simp only [map_mul, iha, ihb]

/-- Universal `K₁`-algebra homomorphism out of `IwahoriHecke K₁ q₁ n`. -/
def liftHeckeAlgHom {A : Type*} [Ring A] [Algebra K₁ A] (q₁ : K₁) (n : ℕ)
    (s : Fin n → A)
    (hquad : ∀ i : Fin n, s i * s i = (q₁ - 1) • s i + q₁ • (1 : A))
    (hbraid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
      s i * s ⟨(i : ℕ) + 1, hi⟩ * s i = s ⟨(i : ℕ) + 1, hi⟩ * s i * s ⟨(i : ℕ) + 1, hi⟩)
    (hcomm : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → s i * s j = s j * s i) :
    IwahoriHecke K₁ q₁ n →ₐ[K₁] A :=
  let hs : IsTwistedHeckeFamily (RingHom.id K₁) q₁ n s :=
    { quadratic := hquad
      braid := hbraid
      commute := hcomm }
  { liftTwistedRingHom (RingHom.id K₁) q₁ n s hs with
    commutes' := fun c => liftTwistedRingHom_algebraMap (RingHom.id K₁) q₁ n s hs c }

/-- Generator action of `liftHeckeAlgHom`. -/
@[simp]
theorem liftHeckeAlgHom_σ {A : Type*} [Ring A] [Algebra K₁ A] (q₁ : K₁) (n : ℕ)
    (s : Fin n → A) (hquad) (hbraid) (hcomm) (i : Fin n) :
    liftHeckeAlgHom q₁ n s hquad hbraid hcomm (IwahoriHecke.σ K₁ q₁ n i) = s i :=
  liftTwistedRingHom_σ (RingHom.id K₁) q₁ n s
    { quadratic := hquad, braid := hbraid, commute := hcomm } i

/-- Extensionality for `K₁`-algebra homomorphisms out of `IwahoriHecke K₁ q₁ n`. -/
theorem hecke_algHom_ext {A : Type*} [Ring A] [Algebra K₁ A] {q₁ : K₁} {n : ℕ}
    {f g : IwahoriHecke K₁ q₁ n →ₐ[K₁] A}
    (hgen : ∀ i : Fin n, f (IwahoriHecke.σ K₁ q₁ n i) = g (IwahoriHecke.σ K₁ q₁ n i)) :
    f = g := by
  ext x
  have hr : f.toRingHom = g.toRingHom :=
    hecke_ringHom_ext (fun c => by simp) hgen
  exact RingHom.congr_fun hr x

end ExtAndAlgLift

/-! ## §2. Kashiwara `0`-Hecke (`q = 0`) and Reverse `0`-Hecke (`q → ∞`) Algebras -/

/-- The Kashiwara `q = 0` `0`-Hecke algebra `H_{n+1}(0)` (`π_i² = -π_i`). -/
abbrev ZeroHecke (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  IwahoriHecke R 0 n

/-- Generator `π_i` of `ZeroHecke R n`, satisfying `π_i² = -π_i`. -/
def πGen (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) : ZeroHecke R n :=
  IwahoriHecke.σ R 0 n i

/-- `0`-Hecke quadratic relation `π_i² = -π_i`. -/
theorem πGen_sq (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    πGen R n i * πGen R n i = -πGen R n i := by
  have h := IwahoriHecke.σ_quadratic R (0 : R) n i
  simpa [πGen] using h

/-- Defining relations of the reverse `0`-Hecke (`q → ∞`, `u = q⁻¹ = 0`) algebra `RevZeroHecke`
    with idempotent Demazure generators `πBar_i² = πBar_i`. -/
inductive RevZeroHeckeRel (R : Type*) [CommRing R] (n : ℕ) :
    FreeAlgebra R (Fin n) → FreeAlgebra R (Fin n) → Prop where
  /-- Idempotent quadratic relation `πBar_i² = πBar_i` (from `τ̂_i² = (1 - u) τ̂_i + u` at `u = 0`). -/
  | idempotent (i : Fin n) :
      RevZeroHeckeRel R n (ι R i * ι R i) (ι R i)
  /-- Adjacent braid relation `πBar_i πBar_{i+1} πBar_i = πBar_{i+1} πBar_i πBar_{i+1}`. -/
  | braid (i : Fin n) (hi : (i : ℕ) + 1 < n) :
      RevZeroHeckeRel R n
        (ι R i * ι R ⟨(i : ℕ) + 1, hi⟩ * ι R i)
        (ι R ⟨(i : ℕ) + 1, hi⟩ * ι R i * ι R ⟨(i : ℕ) + 1, hi⟩)
  /-- Far commutation `πBar_i πBar_j = πBar_j πBar_i` for `j + 2 ≤ i`. -/
  | commute (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
      RevZeroHeckeRel R n (ι R i * ι R j) (ι R j * ι R i)

/-- The reverse `0`-Hecke algebra `RevZeroHecke R n` (`q → ∞` limit of `q⁻¹ σ_i`). -/
def RevZeroHecke (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  RingQuot (RevZeroHeckeRel R n)

namespace RevZeroHecke

variable (R : Type*) [CommRing R] (n : ℕ)

instance : Ring (RevZeroHecke R n) :=
  inferInstanceAs (Ring (RingQuot (RevZeroHeckeRel R n)))

instance : Algebra R (RevZeroHecke R n) :=
  inferInstanceAs (Algebra R (RingQuot (RevZeroHeckeRel R n)))

/-- Generator `πBar_i` of `RevZeroHecke R n`. -/
def πBar (i : Fin n) : RevZeroHecke R n :=
  RingQuot.mkAlgHom R (RevZeroHeckeRel R n) (ι R i)

/-- Idempotency `πBar_i² = πBar_i` in `RevZeroHecke R n`. -/
theorem πBar_sq (i : Fin n) : πBar R n i * πBar R n i = πBar R n i := by
  have h := RingQuot.mkAlgHom_rel (S := R) (RevZeroHeckeRel.idempotent (R := R) i)
  simpa only [πBar, map_mul] using h

/-- Braid relation in `RevZeroHecke R n`. -/
theorem πBar_braid (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    πBar R n i * πBar R n ⟨(i : ℕ) + 1, hi⟩ * πBar R n i =
      πBar R n ⟨(i : ℕ) + 1, hi⟩ * πBar R n i * πBar R n ⟨(i : ℕ) + 1, hi⟩ := by
  have h := RingQuot.mkAlgHom_rel (S := R) (RevZeroHeckeRel.braid (R := R) i hi)
  simpa only [πBar, map_mul] using h

/-- Far commutation in `RevZeroHecke R n`. -/
theorem πBar_commute (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    πBar R n i * πBar R n j = πBar R n j * πBar R n i := by
  have hr := RingQuot.mkAlgHom_rel (S := R) (RevZeroHeckeRel.commute (R := R) i j h)
  simpa only [πBar, map_mul] using hr

/-- Universal `R`-algebra lift out of `RevZeroHecke R n`. -/
def liftAlg {A : Type*} [Ring A] [Algebra R A] (s : Fin n → A)
    (hidem : ∀ i : Fin n, s i * s i = s i)
    (hbraid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
      s i * s ⟨(i : ℕ) + 1, hi⟩ * s i = s ⟨(i : ℕ) + 1, hi⟩ * s i * s ⟨(i : ℕ) + 1, hi⟩)
    (hcomm : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → s i * s j = s j * s i) :
    RevZeroHecke R n →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R s, by
    intro x y hr
    induction hr with
    | idempotent i => simp [hidem i]
    | braid i hi => simp [hbraid i hi]
    | commute i j hij => simp [hcomm i j hij]⟩

/-- Generator evaluation of `RevZeroHecke.liftAlg`. -/
@[simp]
theorem liftAlg_πBar {A : Type*} [Ring A] [Algebra R A] (s : Fin n → A)
    (hidem) (hbraid) (hcomm) (i : Fin n) :
    liftAlg R n s hidem hbraid hcomm (πBar R n i) = s i := by
  change (RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R s, _⟩)
    (RingQuot.mkAlgHom R (RevZeroHeckeRel R n) (ι R i)) = s i
  rw [RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

/-- Extensionality for `R`-algebra homomorphisms out of `RevZeroHecke R n`. -/
theorem algHom_ext {A : Type*} [Ring A] [Algebra R A]
    {f g : RevZeroHecke R n →ₐ[R] A}
    (h : ∀ i : Fin n, f (πBar R n i) = g (πBar R n i)) : f = g := by
  apply RingQuot.ringQuot_ext' (S := R) (s := RevZeroHeckeRel R n) f g
  apply FreeAlgebra.hom_ext
  funext i
  exact h i

end RevZeroHecke

/-- Canonical sign-duality isomorphism `ZeroHecke R n ≃ₐ[R] RevZeroHecke R n` (`π_i ↦ -πBar_i`),
    induced directly by the Langlands rescaling `σ_i ↦ -q⁻¹ σ_i` at the `q = 0 ↔ q⁻¹ = 0`
    boundary. -/
def zeroHeckeNegEquiv (R : Type*) [CommRing R] (n : ℕ) :
    ZeroHecke R n ≃ₐ[R] RevZeroHecke R n :=
  AlgEquiv.ofAlgHom
    (liftHeckeAlgHom (0 : R) n (fun i => -RevZeroHecke.πBar R n i)
      (fun i => by
        rw [neg_mul_neg, RevZeroHecke.πBar_sq]
        simp)
      (fun i hi => by
        simp only [neg_mul, mul_neg, neg_neg, RevZeroHecke.πBar_braid R n i hi])
      (fun i j hij => by
        simp only [neg_mul_neg, RevZeroHecke.πBar_commute R n i j hij]))
    (RevZeroHecke.liftAlg R n (fun i => -πGen R n i)
      (fun i => by rw [neg_mul_neg, πGen_sq])
      (fun i hi => by
        simp only [neg_mul, mul_neg, neg_neg, πGen, IwahoriHecke.σ_braid R (0 : R) n i hi])
      (fun i j hij => by
        simp only [neg_mul_neg, πGen, IwahoriHecke.σ_commute R (0 : R) n i j hij]))
    (RevZeroHecke.algHom_ext R n fun i => by simp [πGen])
    (hecke_algHom_ext fun i => by simp [πGen])

/-- Complementary idempotent isomorphism `ZeroHecke R n ≃ₐ[R] RevZeroHecke R n`
    (`π_i ↦ πBar_i - 1`), induced by the Kazhdan–Lusztig `θ` involution `(q - 1) - σ_i` at `q = 0`. -/
def zeroHeckeCompEquiv (R : Type*) [CommRing R] (n : ℕ) :
    ZeroHecke R n ≃ₐ[R] RevZeroHecke R n :=
  AlgEquiv.ofAlgHom
    (liftHeckeAlgHom (0 : R) n (fun i => RevZeroHecke.πBar R n i - 1)
      (fun i => by
        set a := RevZeroHecke.πBar R n i
        have ha : a * a = a := RevZeroHecke.πBar_sq R n i
        calc
          (a - 1) * (a - 1) = a * a - 2 * a + 1 := by noncomm_ring
          _ = a - 2 * a + 1 := by rw [ha]
          _ = (0 - 1 : R) • (a - 1) + (0 : R) • 1 := by simp; noncomm_ring)
      (fun i hi => by
        set a := RevZeroHecke.πBar R n i
        set b := RevZeroHecke.πBar R n ⟨(i : ℕ) + 1, hi⟩
        have ha : a * a = a := RevZeroHecke.πBar_sq R n i
        have hb : b * b = b := RevZeroHecke.πBar_sq R n ⟨(i : ℕ) + 1, hi⟩
        have haba : a * b * a = b * a * b := RevZeroHecke.πBar_braid R n i hi
        calc
          (a - 1) * (b - 1) * (a - 1)
              = a * b * a - a * b - b * a - a * a + 2 * a + b - 1 := by noncomm_ring
          _ = b * a * b - a * b - b * a - a + 2 * a + (2 * b - b * b) - 1 := by
                  rw [haba, ha, hb]; noncomm_ring
          _ = (b - 1) * (a - 1) * (b - 1) := by noncomm_ring)
      (fun i j hij => by
        have hc := RevZeroHecke.πBar_commute R n i j hij
        calc
          (RevZeroHecke.πBar R n i - 1) * (RevZeroHecke.πBar R n j - 1)
              = RevZeroHecke.πBar R n i * RevZeroHecke.πBar R n j -
                  RevZeroHecke.πBar R n i - RevZeroHecke.πBar R n j + 1 := by noncomm_ring
          _ = RevZeroHecke.πBar R n j * RevZeroHecke.πBar R n i -
                RevZeroHecke.πBar R n i - RevZeroHecke.πBar R n j + 1 := by rw [hc]
          _ = (RevZeroHecke.πBar R n j - 1) * (RevZeroHecke.πBar R n i - 1) := by noncomm_ring))
    (RevZeroHecke.liftAlg R n (fun i => πGen R n i + 1)
      (fun i => by
        set a := πGen R n i
        have ha : a * a = -a := πGen_sq R n i
        calc
          (a + 1) * (a + 1) = a * a + 2 * a + 1 := by noncomm_ring
          _ = -a + 2 * a + 1 := by rw [ha]
          _ = a + 1 := by noncomm_ring)
      (fun i hi => by
        set a := πGen R n i
        set b := πGen R n ⟨(i : ℕ) + 1, hi⟩
        have ha : a * a = -a := πGen_sq R n i
        have hb : b * b = -b := πGen_sq R n ⟨(i : ℕ) + 1, hi⟩
        have haba : a * b * a = b * a * b := IwahoriHecke.σ_braid R (0 : R) n i hi
        calc
          (a + 1) * (b + 1) * (a + 1)
              = a * b * a + a * b + b * a + a * a + 2 * a + b + 1 := by noncomm_ring
          _ = b * a * b + a * b + b * a - a + 2 * a + (b * b + 2 * b) + 1 := by
                  rw [haba, ha, hb]; noncomm_ring
          _ = (b + 1) * (a + 1) * (b + 1) := by noncomm_ring)
      (fun i j hij => by
        have hc : πGen R n i * πGen R n j = πGen R n j * πGen R n i :=
          IwahoriHecke.σ_commute R (0 : R) n i j hij
        calc
          (πGen R n i + 1) * (πGen R n j + 1)
              = πGen R n i * πGen R n j + πGen R n i + πGen R n j + 1 := by noncomm_ring
          _ = πGen R n j * πGen R n i + πGen R n i + πGen R n j + 1 := by rw [hc]
          _ = (πGen R n j + 1) * (πGen R n i + 1) := by noncomm_ring))
    (RevZeroHecke.algHom_ext R n fun i => by simp [πGen])
    (hecke_algHom_ext fun i => by simp [πGen])

/-! ## §3. Polynomial `q → 0` vs Inverted-Polynomial `q → ∞` (`u = q⁻¹ → 0`) Family & Boundary -/

/-- The polynomial Hecke family `H_{n+1}(R[q])` near `q = 0` (`X = q`). -/
abbrev PolyHecke (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  IwahoriHecke (Polynomial R) Polynomial.X n

/-- Defining relations of the inverted-polynomial Hecke family `InvPolyHecke R n` in parameter
    `u = q⁻¹` (`X = u`), generated by `τ̂_i = q⁻¹ σ_i` satisfying `(τ̂_i - 1)(τ̂_i + u) = 0`,
    i.e. `τ̂_i² = (1 - u) τ̂_i + u`. -/
inductive InvPolyHeckeRel (R : Type*) [CommRing R] (n : ℕ) :
    FreeAlgebra (Polynomial R) (Fin n) → FreeAlgebra (Polynomial R) (Fin n) → Prop where
  /-- Inverted quadratic `τ̂_i² = (1 - X) • τ̂_i + X • 1`. -/
  | quadratic (i : Fin n) :
      InvPolyHeckeRel R n (ι (Polynomial R) i * ι (Polynomial R) i)
        ((1 - Polynomial.X : Polynomial R) • ι (Polynomial R) i +
          (Polynomial.X : Polynomial R) • (1 : FreeAlgebra (Polynomial R) (Fin n)))
  /-- Adjacent braid relation `τ̂_i τ̂_{i+1} τ̂_i = τ̂_{i+1} τ̂_i τ̂_{i+1}`. -/
  | braid (i : Fin n) (hi : (i : ℕ) + 1 < n) :
      InvPolyHeckeRel R n
        (ι (Polynomial R) i * ι (Polynomial R) ⟨(i : ℕ) + 1, hi⟩ * ι (Polynomial R) i)
        (ι (Polynomial R) ⟨(i : ℕ) + 1, hi⟩ * ι (Polynomial R) i *
          ι (Polynomial R) ⟨(i : ℕ) + 1, hi⟩)
  /-- Far commutation `τ̂_i τ̂_j = τ̂_j τ̂_i` for `j + 2 ≤ i`. -/
  | commute (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
      InvPolyHeckeRel R n
        (ι (Polynomial R) i * ι (Polynomial R) j)
        (ι (Polynomial R) j * ι (Polynomial R) i)

/-- The `q → ∞` (`u = q⁻¹`) polynomial integral form `InvPolyHecke R n` of `H_{n+1}`. -/
def InvPolyHecke (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  RingQuot (InvPolyHeckeRel R n)

namespace InvPolyHecke

variable (R : Type*) [CommRing R] (n : ℕ)

noncomputable instance : Ring (InvPolyHecke R n) :=
  inferInstanceAs (Ring (RingQuot (InvPolyHeckeRel R n)))

noncomputable instance : Algebra (Polynomial R) (InvPolyHecke R n) :=
  inferInstanceAs (Algebra (Polynomial R) (RingQuot (InvPolyHeckeRel R n)))

/-- Rescaled generator `τ̂_i` (`= q⁻¹ σ_i`) of `InvPolyHecke R n`. -/
noncomputable def τHat (i : Fin n) : InvPolyHecke R n :=
  RingQuot.mkAlgHom (Polynomial R) (InvPolyHeckeRel R n) (ι (Polynomial R) i)

/-- Quadratic relation `τ̂_i² = (1 - X) • τ̂_i + X • 1` in `InvPolyHecke R n`. -/
theorem τHat_quadratic (i : Fin n) :
    τHat R n i * τHat R n i =
      (1 - Polynomial.X : Polynomial R) • τHat R n i + (Polynomial.X : Polynomial R) • 1 := by
  have h := RingQuot.mkAlgHom_rel (S := Polynomial R) (InvPolyHeckeRel.quadratic (R := R) i)
  simpa only [τHat, map_mul, map_add, map_smul, map_one] using h

/-- Braid relation in `InvPolyHecke R n`. -/
theorem τHat_braid (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    τHat R n i * τHat R n ⟨(i : ℕ) + 1, hi⟩ * τHat R n i =
      τHat R n ⟨(i : ℕ) + 1, hi⟩ * τHat R n i * τHat R n ⟨(i : ℕ) + 1, hi⟩ := by
  have h := RingQuot.mkAlgHom_rel (S := Polynomial R) (InvPolyHeckeRel.braid (R := R) i hi)
  simpa only [τHat, map_mul] using h

/-- Far commutation in `InvPolyHecke R n`. -/
theorem τHat_commute (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) :
    τHat R n i * τHat R n j = τHat R n j * τHat R n i := by
  have hr := RingQuot.mkAlgHom_rel (S := Polynomial R) (InvPolyHeckeRel.commute (R := R) i j h)
  simpa only [τHat, map_mul] using hr

/-- Universal `Polynomial R`-algebra lift out of `InvPolyHecke R n`. -/
noncomputable def liftAlg {A : Type*} [Ring A] [Algebra (Polynomial R) A] (s : Fin n → A)
    (hquad : ∀ i : Fin n,
      s i * s i = (1 - Polynomial.X : Polynomial R) • s i + (Polynomial.X : Polynomial R) • 1)
    (hbraid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
      s i * s ⟨(i : ℕ) + 1, hi⟩ * s i = s ⟨(i : ℕ) + 1, hi⟩ * s i * s ⟨(i : ℕ) + 1, hi⟩)
    (hcomm : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → s i * s j = s j * s i) :
    InvPolyHecke R n →ₐ[Polynomial R] A :=
  RingQuot.liftAlgHom (Polynomial R) ⟨FreeAlgebra.lift (Polynomial R) s, by
    intro x y hr
    induction hr with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply, hquad i]
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply, hbraid i hi]
    | commute i j hij =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply, hcomm i j hij]⟩

/-- Generator evaluation of `InvPolyHecke.liftAlg`. -/
@[simp]
theorem liftAlg_τHat {A : Type*} [Ring A] [Algebra (Polynomial R) A] (s : Fin n → A)
    (hquad) (hbraid) (hcomm) (i : Fin n) :
    liftAlg R n s hquad hbraid hcomm (τHat R n i) = s i := by
  change (RingQuot.liftAlgHom (Polynomial R) ⟨FreeAlgebra.lift (Polynomial R) s, _⟩)
    (RingQuot.mkAlgHom (Polynomial R) (InvPolyHeckeRel R n) (ι (Polynomial R) i)) = s i
  rw [RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

/-- Extensionality for `Polynomial R`-algebra homomorphisms out of `InvPolyHecke R n`. -/
theorem algHom_ext {A : Type*} [Ring A] [Algebra (Polynomial R) A]
    {f g : InvPolyHecke R n →ₐ[Polynomial R] A}
    (h : ∀ i : Fin n, f (τHat R n i) = g (τHat R n i)) : f = g := by
  apply RingQuot.ringQuot_ext' (S := Polynomial R) (s := InvPolyHeckeRel R n) f g
  apply FreeAlgebra.hom_ext
  funext i
  exact h i

end InvPolyHecke

/-- Exact `Polynomial R`-algebra isomorphism `PolyHecke R n ≃ₐ[Polynomial R] InvPolyHecke R n`
    sending `σ_i ↦ -τ̂_i`, identifying the `q`-parameter Hecke algebra around `q = 0` with the
    `u = q⁻¹`-parameter Hecke algebra around `q = ∞` (`u = 0`) for every `n : ℕ`. -/
noncomputable def polyToInvPolyEquiv (R : Type*) [CommRing R] (n : ℕ) :
    PolyHecke R n ≃ₐ[Polynomial R] InvPolyHecke R n :=
  AlgEquiv.ofAlgHom
    (liftHeckeAlgHom (Polynomial.X : Polynomial R) n (fun i => -InvPolyHecke.τHat R n i)
      (fun i => by
        rw [neg_mul_neg, InvPolyHecke.τHat_quadratic R n i]
        have hp : (1 - Polynomial.X : Polynomial R) = -(Polynomial.X - 1) := by ring
        rw [hp, neg_smul, smul_neg])
      (fun i hi => by
        simp only [neg_mul, mul_neg, neg_neg, InvPolyHecke.τHat_braid R n i hi])
      (fun i j hij => by
        simp only [neg_mul_neg, InvPolyHecke.τHat_commute R n i j hij]))
    (InvPolyHecke.liftAlg R n (fun i => -IwahoriHecke.σ (Polynomial R) Polynomial.X n i)
      (fun i => by
        rw [neg_mul_neg, IwahoriHecke.σ_quadratic (Polynomial R) Polynomial.X n i]
        have hp : (Polynomial.X - 1 : Polynomial R) = -(1 - Polynomial.X) := by ring
        rw [hp, neg_smul, smul_neg])
      (fun i hi => by
        simp only [neg_mul, mul_neg, neg_neg,
          IwahoriHecke.σ_braid (Polynomial R) Polynomial.X n i hi])
      (fun i j hij => by
        simp only [neg_mul_neg,
          IwahoriHecke.σ_commute (Polynomial R) Polynomial.X n i j hij]))
    (InvPolyHecke.algHom_ext R n fun i => by simp)
    (hecke_algHom_ext fun i => by simp)

/-- Generator evaluation of `polyToInvPolyEquiv`. -/
@[simp]
theorem polyToInvPolyEquiv_σ (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    polyToInvPolyEquiv R n (IwahoriHecke.σ (Polynomial R) Polynomial.X n i) =
      -InvPolyHecke.τHat R n i :=
  liftHeckeAlgHom_σ _ _ _ _ _ _ i

/-- Kashiwara `q → 0` specialization `PolyHecke R n →+* ZeroHecke R n` (`X ↦ 0`, `σ_i ↦ π_i`). -/
noncomputable def evalAtZeroHom (R : Type*) [CommRing R] (n : ℕ) :
    PolyHecke R n →+* ZeroHecke R n :=
  liftTwistedRingHom (Polynomial.evalRingHom (0 : R)) Polynomial.X n (πGen R n)
    { quadratic := fun i => by
        simp only [Polynomial.coe_evalRingHom, Polynomial.eval_sub, Polynomial.eval_X,
          Polynomial.eval_one, zero_sub, neg_smul, one_smul, zero_smul, add_zero]
        exact πGen_sq R n i
      braid := fun i hi => IwahoriHecke.σ_braid R 0 n i hi
      commute := fun i j hij => IwahoriHecke.σ_commute R 0 n i j hij }

/-- Surjectivity of Kashiwara specialization `evalAtZeroHom`. -/
theorem evalAtZeroHom_surjective (R : Type*) [CommRing R] (n : ℕ) :
    Function.Surjective (evalAtZeroHom R n) := by
  intro y
  rcases RingQuot.mkAlgHom_surjective R (HeckeRel R 0 n) y with ⟨x, rfl⟩
  induction x using FreeAlgebra.induction with
  | grade0 r =>
      refine ⟨algebraMap (Polynomial R) (PolyHecke R n) (Polynomial.C r), ?_⟩
      rw [AlgHom.commutes]
      simp only [evalAtZeroHom, liftTwistedRingHom_algebraMap, Polynomial.coe_evalRingHom,
        Polynomial.eval_C]
      rfl
  | grade1 i =>
      refine ⟨IwahoriHecke.σ (Polynomial R) Polynomial.X n i, ?_⟩
      exact liftTwistedRingHom_σ (Polynomial.evalRingHom (0 : R)) Polynomial.X n (πGen R n) _ i
  | add a b iha ihb =>
      rcases iha with ⟨a', ha'⟩
      rcases ihb with ⟨b', hb'⟩
      exact ⟨a' + b', by simp [map_add, ha', hb']⟩
  | mul a b iha ihb =>
      rcases iha with ⟨a', ha'⟩
      rcases ihb with ⟨b', hb'⟩
      exact ⟨a' * b', by simp [map_mul, ha', hb']⟩

/-- Reverse `q → ∞` (`u = q⁻¹ → 0`) specialization `InvPolyHecke R n →+* RevZeroHecke R n`
    (`X ↦ 0`, `τ̂_i ↦ πBar_i`). -/
noncomputable def evalAtInftyHom (R : Type*) [CommRing R] (n : ℕ) :
    InvPolyHecke R n →+* RevZeroHecke R n := by
  letI : Algebra (Polynomial R) (RevZeroHecke R n) :=
    Algebra.compHom (RevZeroHecke R n) (Polynomial.evalRingHom (0 : R))
  have hsmul : ∀ (p : Polynomial R) (z : RevZeroHecke R n),
      p • z = Polynomial.eval 0 p • z := fun _ _ => rfl
  exact (InvPolyHecke.liftAlg R n (RevZeroHecke.πBar R n)
    (fun i => by
      rw [hsmul, hsmul]
      simp only [Polynomial.eval_sub, Polynomial.eval_one, Polynomial.eval_X, sub_zero,
        one_smul, zero_smul, add_zero]
      exact RevZeroHecke.πBar_sq R n i)
    (fun i hi => RevZeroHecke.πBar_braid R n i hi)
    (fun i j hij => RevZeroHecke.πBar_commute R n i j hij)).toRingHom

/-- Generator action of `evalAtInftyHom`. -/
@[simp]
theorem evalAtInftyHom_τHat (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    evalAtInftyHom R n (InvPolyHecke.τHat R n i) = RevZeroHecke.πBar R n i := by
  letI : Algebra (Polynomial R) (RevZeroHecke R n) :=
    Algebra.compHom (RevZeroHecke R n) (Polynomial.evalRingHom (0 : R))
  exact InvPolyHecke.liftAlg_τHat R n (RevZeroHecke.πBar R n) _ _ _ i

/-- Scalar action of `evalAtInftyHom`. -/
@[simp]
theorem evalAtInftyHom_algebraMap (R : Type*) [CommRing R] (n : ℕ) (p : Polynomial R) :
    evalAtInftyHom R n (algebraMap (Polynomial R) (InvPolyHecke R n) p) =
      algebraMap R (RevZeroHecke R n) (Polynomial.eval 0 p) := by
  letI : Algebra (Polynomial R) (RevZeroHecke R n) :=
    Algebra.compHom (RevZeroHecke R n) (Polynomial.evalRingHom (0 : R))
  change (InvPolyHecke.liftAlg R n (RevZeroHecke.πBar R n) _ _ _)
    (algebraMap (Polynomial R) (InvPolyHecke R n) p) = _
  rw [AlgHom.commutes]
  rfl

/-- Surjectivity of reverse specialization `evalAtInftyHom`. -/
theorem evalAtInftyHom_surjective (R : Type*) [CommRing R] (n : ℕ) :
    Function.Surjective (evalAtInftyHom R n) := by
  intro y
  rcases RingQuot.mkAlgHom_surjective R (RevZeroHeckeRel R n) y with ⟨x, rfl⟩
  induction x using FreeAlgebra.induction with
  | grade0 r =>
      refine ⟨algebraMap (Polynomial R) (InvPolyHecke R n) (Polynomial.C r), ?_⟩
      rw [AlgHom.commutes]
      simp only [evalAtInftyHom_algebraMap, Polynomial.eval_C]
      rfl
  | grade1 i =>
      exact ⟨InvPolyHecke.τHat R n i, evalAtInftyHom_τHat R n i⟩
  | add a b iha ihb =>
      rcases iha with ⟨a', ha'⟩
      rcases ihb with ⟨b', hb'⟩
      exact ⟨a' + b', by simp [map_add, ha', hb']⟩
  | mul a b iha ihb =>
      rcases iha with ⟨a', ha'⟩
      rcases ihb with ⟨b', hb'⟩
      exact ⟨a' * b', by simp [map_mul, ha', hb']⟩

/-- **Boundary Intertwining Theorem (`q → 0` ↔ `q → ∞` for all `n : ℕ`):**
    The global parameter-duality isomorphism `polyToInvPolyEquiv : PolyHecke R n ≃ₐ[Polynomial R]
    InvPolyHecke R n` (`σ_i ↦ -τ̂_i`) intertwines Kashiwara specialization `evalAtZeroHom` (`q = 0`)
    and reverse specialization `evalAtInftyHom` (`q⁻¹ = 0`) with `zeroHeckeNegEquiv`. -/
theorem evalAtInfty_comp_polyToInvPolyEquiv (R : Type*) [CommRing R] (n : ℕ) :
    (evalAtInftyHom R n).comp (polyToInvPolyEquiv R n).toRingHom =
      (zeroHeckeNegEquiv R n).toRingHom.comp (evalAtZeroHom R n) := by
  apply hecke_ringHom_ext
  · intro p
    change evalAtInftyHom R n
        (polyToInvPolyEquiv R n (algebraMap (Polynomial R) (PolyHecke R n) p)) =
      zeroHeckeNegEquiv R n
        (evalAtZeroHom R n (algebraMap (Polynomial R) (PolyHecke R n) p))
    rw [(polyToInvPolyEquiv R n).commutes p, evalAtInftyHom_algebraMap]
    simp only [evalAtZeroHom, liftTwistedRingHom_algebraMap, Polynomial.coe_evalRingHom]
    exact ((zeroHeckeNegEquiv R n).commutes (Polynomial.eval 0 p)).symm
  · intro i
    change evalAtInftyHom R n
        (polyToInvPolyEquiv R n (IwahoriHecke.σ (Polynomial R) Polynomial.X n i)) =
      zeroHeckeNegEquiv R n
        (evalAtZeroHom R n (IwahoriHecke.σ (Polynomial R) Polynomial.X n i))
    rw [polyToInvPolyEquiv_σ, map_neg, evalAtInftyHom_τHat]
    have hz : evalAtZeroHom R n (IwahoriHecke.σ (Polynomial R) Polynomial.X n i) = πGen R n i :=
      liftTwistedRingHom_σ (Polynomial.evalRingHom (0 : R)) Polynomial.X n (πGen R n) _ i
    rw [hz]
    exact (liftHeckeAlgHom_σ (0 : R) n (fun j => -RevZeroHecke.πBar R n j) _ _ _ i).symm

/-! ## §4. Generic Laurent Localization & Involutive Kazhdan–Lusztig Bar Equivalence -/

/-- Generic Laurent-polynomial Hecke algebra `H_{n+1}(R[q, q⁻¹])` with `q = T 1`. -/
abbrev LaurentHecke (R : Type*) [CommRing R] (n : ℕ) : Type _ :=
  IwahoriHecke (LaurentPolynomial R) (LaurentPolynomial.T 1) n

/-- Canonical `Invertible (T 1)` instance in `LaurentPolynomial R` with explicit inverse `T (-1)`. -/
noncomputable def invertibleLaurentT1 (R : Type*) [CommRing R] :
    Invertible (LaurentPolynomial.T 1 : LaurentPolynomial R) where
  invOf := LaurentPolynomial.T (-1)
  invOf_mul_self := by
    rw [← LaurentPolynomial.T_add]
    simp [LaurentPolynomial.T_zero]
  mul_invOf_self := by
    rw [← LaurentPolynomial.T_add]
    simp [LaurentPolynomial.T_zero]

/-- Localization map `PolyHecke R n →+* LaurentHecke R n` (`X ↦ T 1`, `σ_i ↦ σ_i`). -/
noncomputable def polyToLaurentHom (R : Type*) [CommRing R] (n : ℕ) :
    PolyHecke R n →+* LaurentHecke R n :=
  let φ : Polynomial R →+* LaurentPolynomial R :=
    (Polynomial.aeval (LaurentPolynomial.T 1 : LaurentPolynomial R)).toRingHom
  liftTwistedRingHom φ Polynomial.X n
    (IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n)
    { quadratic := fun i => by
        have hφ1 : φ (Polynomial.X - 1) = LaurentPolynomial.T 1 - 1 := by simp [φ]
        have hφ2 : φ Polynomial.X = LaurentPolynomial.T 1 := by simp [φ]
        rw [hφ1, hφ2]
        exact IwahoriHecke.σ_quadratic (LaurentPolynomial R) (LaurentPolynomial.T 1) n i
      braid := fun i hi =>
        IwahoriHecke.σ_braid (LaurentPolynomial R) (LaurentPolynomial.T 1) n i hi
      commute := fun i j hij =>
        IwahoriHecke.σ_commute (LaurentPolynomial R) (LaurentPolynomial.T 1) n i j hij }

/-- Inverted-parameter localization `InvPolyHecke R n →+* LaurentHecke R n` sending `X ↦ T (-1)`
    (`u = q⁻¹`) and `τ̂_i ↦ T (-1) • σ_i = q⁻¹ σ_i`. -/
noncomputable def invPolyToLaurentHom (R : Type*) [CommRing R] (n : ℕ) :
    InvPolyHecke R n →+* LaurentHecke R n := by
  let ψScalar : Polynomial R →+* LaurentPolynomial R :=
    (Polynomial.aeval (LaurentPolynomial.T (-1) : LaurentPolynomial R)).toRingHom
  letI : Algebra (Polynomial R) (LaurentHecke R n) :=
    Algebra.compHom (LaurentHecke R n) ψScalar
  have hsmul : ∀ (p : Polynomial R) (z : LaurentHecke R n), p • z = ψScalar p • z :=
    fun _ _ => rfl
  have hT_mul : (LaurentPolynomial.T (-1) : LaurentPolynomial R) * LaurentPolynomial.T 1 = 1 := by
    rw [← LaurentPolynomial.T_add]
    simp [LaurentPolynomial.T_zero]
  exact (InvPolyHecke.liftAlg R n
    (fun i => (LaurentPolynomial.T (-1) : LaurentPolynomial R) •
      IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i)
    (fun i => by
      set tm := (LaurentPolynomial.T (-1) : LaurentPolynomial R)
      set tp := (LaurentPolynomial.T 1 : LaurentPolynomial R)
      set s := IwahoriHecke.σ (LaurentPolynomial R) tp n i
      rw [hsmul, hsmul]
      have hsq : (tm • s) * (tm • s) = (tm * tm) • (s * s) := by
        rw [smul_mul_smul_comm]
      rw [hsq, IwahoriHecke.σ_quadratic (LaurentPolynomial R) tp n i, smul_add, smul_smul,
        smul_smul, smul_smul]
      have hψ1 : ψScalar (1 - Polynomial.X) = 1 - tm := by simp [ψScalar, tm]
      have hψ2 : ψScalar Polynomial.X = tm := by simp [ψScalar, tm]
      rw [hψ1, hψ2]
      have hc1 : tm * tm * (tp - 1) = (1 - tm) * tm := by linear_combination tm * hT_mul
      have hc2 : tm * tm * tp = tm := by linear_combination tm * hT_mul
      rw [hc1, hc2])
    (fun i hi => by
      simp only [smul_mul_smul_comm,
        IwahoriHecke.σ_braid (LaurentPolynomial R) (LaurentPolynomial.T 1) n i hi])
    (fun i j hij => by
      simp only [smul_mul_smul_comm,
        IwahoriHecke.σ_commute (LaurentPolynomial R) (LaurentPolynomial.T 1) n i j hij])).toRingHom

/-- Scalar bar involution `T k ↦ T (-k)` on `LaurentPolynomial R` as an `R`-algebra equivalence. -/
noncomputable def laurentBarEquiv (R : Type*) [CommRing R] :
    LaurentPolynomial R ≃ₐ[R] LaurentPolynomial R :=
  AddMonoidAlgebra.domCongr R R (AddEquiv.neg ℤ)

/-- `laurentBarEquiv` negates Laurent exponents `T k ↦ T (-k)`. -/
@[simp]
theorem laurentBarEquiv_T (R : Type*) [CommRing R] (k : ℤ) :
    laurentBarEquiv R (LaurentPolynomial.T k) = LaurentPolynomial.T (-k) := by
  unfold laurentBarEquiv LaurentPolynomial.T
  exact AddMonoidAlgebra.domCongr_single (R := R) (A := R) (AddEquiv.neg ℤ) k 1

/-- `laurentBarEquiv` is an involution on `LaurentPolynomial R`. -/
@[simp]
theorem laurentBarEquiv_involutive (R : Type*) [CommRing R] (p : LaurentPolynomial R) :
    laurentBarEquiv R (laurentBarEquiv R p) = p := by
  induction p using AddMonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => simp only [map_add, hf, hg]
  | single k a =>
    unfold laurentBarEquiv
    rw [AddMonoidAlgebra.domCongr_single, AddMonoidAlgebra.domCongr_single]
    simp

/-- Inverse generator `σ_i⁻¹ = T (-1) • (σ_i - (T 1 - 1) • 1)` in `LaurentHecke R n`. -/
noncomputable def laurentσInv (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    LaurentHecke R n := by
  letI := invertibleLaurentT1 R
  exact IwahoriHecke.σInv (LaurentPolynomial R) (LaurentPolynomial.T 1) n i

/-- Explicit formula for `laurentσInv`. -/
theorem laurentσInv_eq (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    laurentσInv R n i =
      (LaurentPolynomial.T (-1) : LaurentPolynomial R) •
        (IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i -
          (LaurentPolynomial.T 1 - 1 : LaurentPolynomial R) • 1) := rfl

/-- Kazhdan–Lusztig bar ring-endomorphism on `LaurentHecke R n` (`T k ↦ T (-k)`, `σ_i ↦ σ_i⁻¹`). -/
noncomputable def klBarRingHom (R : Type*) [CommRing R] (n : ℕ) :
    LaurentHecke R n →+* LaurentHecke R n := by
  letI := invertibleLaurentT1 R
  let φ : LaurentPolynomial R →+* LaurentPolynomial R := (laurentBarEquiv R).toRingHom
  have hT_mul : (LaurentPolynomial.T (-1) : LaurentPolynomial R) * LaurentPolynomial.T 1 = 1 :=
    invOf_mul_self (LaurentPolynomial.T 1 : LaurentPolynomial R)
  refine liftTwistedRingHom φ (LaurentPolynomial.T 1) n (laurentσInv R n)
    { quadratic := fun i => ?_
      braid := fun i hi => ?_
      commute := fun i j hij => ?_ }
  · set x := IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i
    set y := laurentσInv R n i
    have hxy : x * y = 1 :=
      IwahoriHecke.σ_mul_σInv (LaurentPolynomial R) (LaurentPolynomial.T 1) n i
    have hxxyy : x * x * (y * y) = 1 := by
      rw [mul_assoc, ← mul_assoc x y y, hxy, one_mul, hxy]
    rw [IwahoriHecke.σ_quadratic, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← mul_assoc,
      hxy, one_mul] at hxxyy
    have hyy : y * y =
        (LaurentPolynomial.T (-1) : LaurentPolynomial R) • (1 : LaurentHecke R n) -
          ((LaurentPolynomial.T (-1) : LaurentPolynomial R) * (LaurentPolynomial.T 1 - 1)) • y := by
      have hsm := congrArg (fun z => (LaurentPolynomial.T (-1) : LaurentPolynomial R) • z) hxxyy
      simp only [smul_add, smul_smul, hT_mul, one_smul] at hsm
      rw [← hsm]; abel
    have hc : -((LaurentPolynomial.T (-1) : LaurentPolynomial R) * (LaurentPolynomial.T 1 - 1)) =
        LaurentPolynomial.T (-1) - 1 := by
      linear_combination -hT_mul
    rw [hyy, sub_eq_add_neg, ← neg_smul, hc, add_comm]
    have hφ1 : φ (LaurentPolynomial.T 1 - 1) = LaurentPolynomial.T (-1) - 1 := by
      change laurentBarEquiv R (LaurentPolynomial.T 1 - 1) = _
      rw [map_sub, laurentBarEquiv_T, map_one]
    have hφ2 : φ (LaurentPolynomial.T 1) = LaurentPolynomial.T (-1) :=
      laurentBarEquiv_T R 1
    rw [hφ1, hφ2]
  · have hb :
        IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n i *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n ⟨(i : ℕ) + 1, hi⟩ *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n i =
          IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n ⟨(i : ℕ) + 1, hi⟩ *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n i *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n ⟨(i : ℕ) + 1, hi⟩ :=
      Units.ext (IwahoriHecke.σ_braid (LaurentPolynomial R) (LaurentPolynomial.T 1) n i hi)
    have hinv := congrArg
      (fun u : (LaurentHecke R n)ˣ => ((u⁻¹ : (LaurentHecke R n)ˣ) : LaurentHecke R n)) hb
    simp only [mul_inv_rev, Units.val_mul, mul_assoc] at hinv
    rw [mul_assoc, mul_assoc]
    exact hinv
  · have hc :
        IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n i *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n j =
          IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n j *
            IwahoriHecke.σUnit (LaurentPolynomial R) (LaurentPolynomial.T 1) n i :=
      Units.ext (IwahoriHecke.σ_commute (LaurentPolynomial R) (LaurentPolynomial.T 1) n i j hij)
    have hinv := congrArg
      (fun u : (LaurentHecke R n)ˣ => ((u⁻¹ : (LaurentHecke R n)ˣ) : LaurentHecke R n)) hc
    simp only [mul_inv_rev, Units.val_mul] at hinv
    exact hinv.symm

/-- Scalar action of `klBarRingHom`. -/
@[simp]
theorem klBarRingHom_algebraMap (R : Type*) [CommRing R] (n : ℕ) (p : LaurentPolynomial R) :
    klBarRingHom R n (algebraMap (LaurentPolynomial R) (LaurentHecke R n) p) =
      algebraMap (LaurentPolynomial R) (LaurentHecke R n) (laurentBarEquiv R p) := by
  unfold klBarRingHom
  exact liftTwistedRingHom_algebraMap _ _ _ _ _ p

/-- Action of `klBarRingHom` on `p • x`. -/
theorem klBarRingHom_smul (R : Type*) [CommRing R] (n : ℕ)
    (p : LaurentPolynomial R) (x : LaurentHecke R n) :
    klBarRingHom R n (p • x) = laurentBarEquiv R p • klBarRingHom R n x := by
  rw [Algebra.smul_def, map_mul, klBarRingHom_algebraMap, ← Algebra.smul_def]

/-- Generator action of `klBarRingHom`. -/
@[simp]
theorem klBarRingHom_σ (R : Type*) [CommRing R] (n : ℕ) (i : Fin n) :
    klBarRingHom R n (IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i) =
      laurentσInv R n i := by
  unfold klBarRingHom
  exact liftTwistedRingHom_σ _ _ _ _ _ i

/-- `klBarRingHom` is strictly involutive (`bar ∘ bar = id`) for every `n : ℕ` over `[CommRing R]`. -/
theorem klBarRingHom_comp_self (R : Type*) [CommRing R] (n : ℕ) :
    (klBarRingHom R n).comp (klBarRingHom R n) = RingHom.id (LaurentHecke R n) := by
  have hT_mul : (LaurentPolynomial.T 1 : LaurentPolynomial R) * LaurentPolynomial.T (-1) = 1 := by
    rw [← LaurentPolynomial.T_add]
    simp [LaurentPolynomial.T_zero]
  apply hecke_ringHom_ext
  · intro p
    simp only [RingHom.comp_apply, klBarRingHom_algebraMap, laurentBarEquiv_involutive,
      RingHom.id_apply]
  · intro i
    simp only [RingHom.comp_apply, klBarRingHom_σ, laurentσInv_eq, klBarRingHom_smul,
      map_sub, map_one, laurentBarEquiv_T, neg_neg, RingHom.id_apply]
    set tp := (LaurentPolynomial.T 1 : LaurentPolynomial R)
    set tm := (LaurentPolynomial.T (-1) : LaurentPolynomial R)
    set s := IwahoriHecke.σ (LaurentPolynomial R) tp n i
    rw [smul_sub, smul_smul, hT_mul, one_smul, smul_smul]
    have hc : tp * (tm - 1) = 1 - tp := by linear_combination hT_mul
    rw [hc]
    have hsub : s - (tp - 1) • (1 : LaurentHecke R n) - (1 - tp) • (1 : LaurentHecke R n) =
        s - ((tp - 1) + (1 - tp)) • (1 : LaurentHecke R n) := by
      rw [add_smul]; abel
    rw [hsub]
    have hz : (tp - 1 : LaurentPolynomial R) + (1 - tp) = 0 := by ring
    rw [hz, zero_smul, sub_zero]

/-- **Kazhdan–Lusztig Bar Ring-Equivalence (`H_{n+1}(R[q, q⁻¹]) ≃+* H_{n+1}(R[q, q⁻¹])`):**
    Involutive ring equivalence inverting `q = T 1 ↦ T (-1) = q⁻¹` and `σ_i ↦ σ_i⁻¹` for all
    `n : ℕ` over `[CommRing R]`. -/
noncomputable def klBarRingEquiv (R : Type*) [CommRing R] (n : ℕ) :
    LaurentHecke R n ≃+* LaurentHecke R n :=
  RingEquiv.ofRingHom (klBarRingHom R n) (klBarRingHom R n)
    (klBarRingHom_comp_self R n) (klBarRingHom_comp_self R n)

/-- Involutive property `klBarRingEquiv (klBarRingEquiv x) = x`. -/
@[simp]
theorem klBarRingEquiv_involutive (R : Type*) [CommRing R] (n : ℕ) (x : LaurentHecke R n) :
    klBarRingEquiv R n (klBarRingEquiv R n x) = x :=
  RingHom.congr_fun (klBarRingHom_comp_self R n) x

/-- Compatibility of `polyToInvPolyEquiv` with Laurent localization on scalar-rescaled generators:
    `invPolyToLaurentHom (polyToInvPolyEquiv (σ_i)) = -(T (-1) • σ_i)`. -/
theorem invPolyToLaurentHom_comp_polyToInvPolyEquiv_σ (R : Type*) [CommRing R]
    (n : ℕ) (i : Fin n) :
    invPolyToLaurentHom R n
        (polyToInvPolyEquiv R n (IwahoriHecke.σ (Polynomial R) Polynomial.X n i)) =
      -((LaurentPolynomial.T (-1) : LaurentPolynomial R) •
          IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i) := by
  let ψScalar : Polynomial R →+* LaurentPolynomial R :=
    (Polynomial.aeval (LaurentPolynomial.T (-1) : LaurentPolynomial R)).toRingHom
  letI : Algebra (Polynomial R) (LaurentHecke R n) :=
    Algebra.compHom (LaurentHecke R n) ψScalar
  have hτ : invPolyToLaurentHom R n (InvPolyHecke.τHat R n i) =
      (LaurentPolynomial.T (-1) : LaurentPolynomial R) •
        IwahoriHecke.σ (LaurentPolynomial R) (LaurentPolynomial.T 1) n i :=
    InvPolyHecke.liftAlg_τHat R n _ _ _ _ i
  rw [polyToInvPolyEquiv_σ, map_neg, hτ]

end HeckeTemperleyLieb.HeckeReverseLimitZeroHeckeDuality
