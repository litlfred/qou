/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.SL2ZPresentation
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Algebra.GroupWithZero.Action.Basic

set_option autoImplicit false

/-!
# Cocycles of `SL(2, ℤ)` with trivial value at `T`

Let `SL(2, ℤ)` act on a group `A` by automorphisms. The cocycles `Ω` with `Ω_T = 1` correspond to the elements `Ω_S` of `A` with

* `1 = Ω_S|S³ · Ω_S|S² · Ω_S|S · Ω_S`, the four-term equation (8a);
* `Ω_S = Ω_S|TST · Ω_S|T`, the three-term equation (8b).

*Proof.* A cocycle is a homomorphism to the semidirect product `A ⋊ SL(2, ℤ)` over the identity (`toHom`, `isCocycle_of_hom`), and the
two equations are the two relations of the presentation of `SL(2, ℤ)`. ∎

No commutativity and no field: `A` is any group. For functions on a set with an action this is `cocycle_equations_fun`.

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2 (b).
-/

namespace TwistedCocycle

open MatrixGroups

section General
variable {G A : Type*} [Group G] [Group A] [MulDistribMulAction G A]

/-- A cocycle in the form of the source: `Ω (γ γ') = (Ω γ)|γ' · Ω γ'`, where `F|γ = γ⁻¹ • F` is the right action. For
functions `F` on a `G`-set, `(γ⁻¹ • F)(p) = F(γ p)`. -/
def IsCocycle (Ω : G → A) : Prop := ∀ g h, Ω (g * h) = h⁻¹ • Ω g * Ω h

theorem IsCocycle.map_one {Ω : G → A} (h : IsCocycle Ω) : Ω 1 = 1 := by
  have := h 1 1
  rw [mul_one, inv_one, one_smul] at this
  exact mul_eq_left.1 this.symm

/-- A cocycle is a homomorphism to the semidirect product. -/
def toHom {Ω : G → A} (h : IsCocycle Ω) : G →* A ⋊[MulDistribMulAction.toMulAut G A] G where
  toFun g := ⟨g • Ω g, g⟩
  map_one' := by ext <;> simp [h.map_one]
  map_mul' g k := by
    ext
    · simp only [SemidirectProduct.mul_left, MulDistribMulAction.toMulAut_apply, MulDistribMulAction.toMulEquiv_apply, h g k, smul_mul',
        mul_smul, smul_inv_smul]
    · rfl

/-- A homomorphism to the semidirect product over the identity is a cocycle. -/
theorem isCocycle_of_hom (f : G →* A ⋊[MulDistribMulAction.toMulAut G A] G) (hf : ∀ g, (f g).right = g) :
    IsCocycle fun g => g⁻¹ • (f g).left := fun g k => by
  simp only [map_mul, SemidirectProduct.mul_left, MulDistribMulAction.toMulAut_apply, MulDistribMulAction.toMulEquiv_apply, hf, smul_mul',
    mul_inv_rev, mul_smul, inv_smul_smul]

end General

variable {A : Type*} [Group A] [MulDistribMulAction SL(2, ℤ) A]

local notation "S" => (ModularGroup.S : SL(2, ℤ))
local notation "T" => (ModularGroup.T : SL(2, ℤ))

/-- The four-term equation (8a): `1 = Ω_S|S³ · Ω_S|S² · Ω_S|S · Ω_S`. -/
def FourTerm (x : A) : Prop := (S ^ 3)⁻¹ • x * (S ^ 2)⁻¹ • x * S⁻¹ • x * x = 1

/-- The three-term equation (8b): `Ω_S = Ω_S|TST · Ω_S|T`. -/
def ThreeTerm (x : A) : Prop := x = (T * S * T)⁻¹ • x * T⁻¹ • x

/-- **Garoufalidis–Wheeler, Theorem 1.2 (b).** Let `SL(2, ℤ)` act on a group `A` by automorphisms. If `Ω` is a cocycle with
`Ω_T = 1`, then `Ω_S` satisfies the four-term and the three-term equation. Conversely, for every solution `x` of the two equations
there is exactly one cocycle with `Ω_T = 1` and `Ω_S = x`. -/
theorem cocycle_equations : (∀ Ω : SL(2, ℤ) → A, IsCocycle Ω → Ω T = 1 → FourTerm (Ω S) ∧ ThreeTerm (Ω S)) ∧
    ∀ x : A, FourTerm x → ThreeTerm x → ∃! Ω : SL(2, ℤ) → A, IsCocycle Ω ∧ Ω T = 1 ∧ Ω S = x := by
  refine ⟨fun Ω h hT => ?_, fun x h4 h3 => ?_⟩
  · constructor
    · have h1 := h.map_one
      rw [← SL2ZPresentation.S_pow_four, show S ^ 4 = S * S * S * S by simp only [pow_succ, pow_zero, one_mul], h, h, h] at h1
      simp only [smul_mul', ← mul_smul, ← mul_inv_rev] at h1
      simpa only [FourTerm, pow_succ, pow_zero, one_mul, mul_assoc] using h1
    · have h1 := h (T * S * T * S) T
      rw [SL2ZPresentation.T_S_T_S_T, h (T * S * T) S, h (T * S) T, h T S, hT] at h1
      simp only [smul_mul', smul_one, ← mul_smul, ← mul_inv_rev, one_mul, mul_one] at h1
      exact h1.trans (by rw [mul_assoc T S T])
  · let P := A ⋊[MulDistribMulAction.toMulAut SL(2, ℤ) A] SL(2, ℤ)
    let s : P := ⟨S • x, S⟩
    let t : P := ⟨1, T⟩
    have hs : s ^ 4 = 1 := by
      have e : s ^ 4 = s * s * s * s := by simp only [pow_succ, pow_zero, one_mul]
      have e1 : S ^ 4 = 1 := SL2ZPresentation.S_pow_four
      rw [e]
      refine SemidirectProduct.ext ?_ (by rw [← e]; exact e1)
      change S • x * S • S • x * (S * S) • S • x * (S * S * S) • S • x = 1
      have a1 : S = (S ^ 3)⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← pow_succ']; exact e1)
      have a2 : S * S = (S ^ 2)⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← sq, ← pow_add]; exact e1)
      have a3 : S * S * S = S⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← e1]; simp only [pow_succ, pow_zero, one_mul])
      have b1 : S • S • x = (S ^ 2)⁻¹ • x := by rw [← mul_smul, a2]
      have b2 : (S * S) • S • x = S⁻¹ • x := by rw [← mul_smul, a3]
      have b3 : (S * S * S) • S • x = x := by rw [a3, inv_smul_smul]
      have b0 : S • x = (S ^ 3)⁻¹ • x := by rw [← a1]
      rw [b1, b2, b3, b0]; exact h4
    have ht : t * s * t * s * t = s := by
      refine SemidirectProduct.ext ?_ SL2ZPresentation.T_S_T_S_T
      change 1 * T • S • x * (T * S) • 1 * (T * S * T) • S • x * (T * S * T * S) • 1 = S • x
      rw [smul_one, smul_one, one_mul, mul_one, mul_one]
      have a1 : T * S = S * (T * S * T)⁻¹ := by rw [eq_mul_inv_iff_mul_eq, ← mul_assoc, ← mul_assoc]; exact SL2ZPresentation.T_S_T_S_T
      have a2 : T * S * T * S = S * T⁻¹ := by rw [eq_mul_inv_iff_mul_eq]; exact SL2ZPresentation.T_S_T_S_T
      rw [← mul_smul, ← mul_smul, a2, a1, mul_smul, mul_smul, ← smul_mul']
      exact congrArg (S • ·) h3.symm
    obtain ⟨f, ⟨fS, fT⟩, -⟩ := SL2ZPresentation.existsUnique_hom hs ht
    have hr : ∀ g, (f g).right = g := fun g => by
      have : SemidirectProduct.rightHom.comp f = MonoidHom.id _ := MonoidHom.eq_of_eqOn_dense SpecialLinearGroup.SL2Z_generators (by
        rintro _ (rfl | rfl)
        · change (f S).right = S; rw [fS]
        · change (f T).right = T; rw [fT])
      exact DFunLike.congr_fun this g
    refine ⟨_, ⟨isCocycle_of_hom f hr, ?_, ?_⟩, ?_⟩
    · change T⁻¹ • (f T).left = 1; rw [fT]; exact smul_one _
    · change S⁻¹ • (f S).left = x; rw [fS]; exact inv_smul_smul _ _
    · rintro Ω ⟨hΩ, hT, hS⟩
      have : toHom hΩ = f := MonoidHom.eq_of_eqOn_dense SpecialLinearGroup.SL2Z_generators (by
        rintro _ (rfl | rfl)
        · rw [fS]; exact SemidirectProduct.ext (congrArg (S • ·) hS) rfl
        · rw [fT]; exact SemidirectProduct.ext ((congrArg (T • ·) hT).trans (smul_one _)) rfl)
      funext g
      rw [← this]; exact (inv_smul_smul _ _).symm

/-- **Theorem 1.2 (b) for functions on a set `P` with an action of `SL(2, ℤ)`**, with values in any group: the equations (8a) and
(8b) at every point. -/
theorem cocycle_equations_fun {P H : Type*} [MulAction SL(2, ℤ) P] [Group H] :
    (∀ Ω : SL(2, ℤ) → P → H, (∀ g h p, Ω (g * h) p = Ω g (h • p) * Ω h p) → (∀ p, Ω T p = 1) →
      (∀ p, Ω S (S ^ 3 • p) * Ω S (S ^ 2 • p) * Ω S (S • p) * Ω S p = 1) ∧ ∀ p, Ω S p = Ω S ((T * S * T) • p) * Ω S (T • p)) ∧
    ∀ F : P → H, (∀ p, F (S ^ 3 • p) * F (S ^ 2 • p) * F (S • p) * F p = 1) → (∀ p, F p = F ((T * S * T) • p) * F (T • p)) →
      ∃! Ω : SL(2, ℤ) → P → H, (∀ g h p, Ω (g * h) p = Ω g (h • p) * Ω h p) ∧ (∀ p, Ω T p = 1) ∧ ∀ p, Ω S p = F p := by
  letI : MulDistribMulAction SL(2, ℤ) (P → H) := arrowMulDistribMulAction
  have key := cocycle_equations (A := P → H)
  have e : ∀ (g : SL(2, ℤ)) (f : P → H) p, (g⁻¹ • f) p = f (g • p) := fun g f p => congrArg (fun k => f (k • p)) (inv_inv g)
  have h1 : ∀ Ω : SL(2, ℤ) → P → H, IsCocycle Ω ↔ ∀ g h p, Ω (g * h) p = Ω g (h • p) * Ω h p := fun Ω =>
    forall₂_congr fun g h => funext_iff.trans (forall_congr' fun p => by rw [Pi.mul_apply, e])
  have h2 : ∀ F : P → H, FourTerm F ↔ ∀ p, F (S ^ 3 • p) * F (S ^ 2 • p) * F (S • p) * F p = 1 := fun F =>
    funext_iff.trans (forall_congr' fun p => by simp only [Pi.mul_apply, e, Pi.one_apply])
  have h3 : ∀ F : P → H, ThreeTerm F ↔ ∀ p, F p = F ((T * S * T) • p) * F (T • p) := fun F =>
    funext_iff.trans (forall_congr' fun p => by simp only [Pi.mul_apply, e])
  refine ⟨fun Ω h hT => (key.1 Ω ((h1 Ω).2 h) (funext hT)).imp (h2 _).1 (h3 _).1, fun F a b => ?_⟩
  exact (existsUnique_congr fun Ω => and_congr (h1 Ω) (and_congr funext_iff funext_iff)).1 (key.2 F ((h2 F).2 a) ((h3 F).2 b))

end TwistedCocycle
