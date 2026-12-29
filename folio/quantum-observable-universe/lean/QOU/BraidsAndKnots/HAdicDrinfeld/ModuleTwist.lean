import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleHexagon
import QOU.BraidsAndKnots.RationalAssociator.TransportedDK4
import QOU.BraidsAndKnots.RationalAssociator.BaseChangeAction
import QOU.BraidsAndKnots.RationalAssociator.ExpHalfTrunc
import MathlibExt.Ribbon
import Mathlib.Tactic.Positivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The twist from the Casimir: the h-adic Drinfeld category is balanced

Ledger lead 9 (`docs/coordination/2026-12-07-open-questions-literature-leads.md` row 9; beans
`qou-zoyv`, `qou-3fdg`). The braided category `Rep.braided P` (`ModuleHexagon.lean`) braids by
`σ ∘ ρ(R)`, `R = E(c t)` with `E(x) = exp(x/2)` cut at degree `M` (`expHalfTrunc M`). Given a
**Casimir element** `C ∈ A` with

* (T1) `C` central,
* (T2) `Δ C = C ⊗ 1 + 1 ⊗ C + 2 t`,
* (T3) `ε C = 0`

(for `A = U(𝔤)` and the split Casimir `t = Σ xᵢ ⊗ xⁱ`, `C = Σ xᵢ xⁱ` has all three), the twist is

  `θ_X = ρ_X(E(c C))`.

* `expHalf_add`: `E(x + y) = E(x) E(y)` for commuting `x = c a`, `y = c b` with `c ^ N = 0`,
  `N ≤ M`, in any `ℚ`-algebra (no commutativity of the ambient ring). The coefficient identity
  is `C(n, i) / (2ⁿ n!) = 1 / (2ⁱ i! · 2ⁿ⁻ⁱ (n − i)!)`: the divided-power binomial rule.
* `coprod_twistElt`: **`Δ E(c C) = (E(c C) ⊗ E(c C)) · R · R`**, from (T1), (T2) and the law.
  Since `t` is symmetric, `R · R = R₂₁ R`, the monodromy (Drinfeld 1990).
* `Rep.balanced`: `BalancedCategory (Rep D)` over `Rep.braided P`, for `P.E = expHalfTrunc M`,
  `P.N ≤ M`. The balancing axiom `θ_{X⊗Y} = β_{X,Y} ≫ β_{Y,X} ≫ (θ_X ⊗ θ_Y)` is
  `coprod_twistElt` carried to representations.

The associator does not enter: the balancing axiom involves two objects only. Duals (the ribbon
axiom) are not treated here.

Everything is over an arbitrary commutative `ℚ`-algebra `k`; no analysis, no numerical value.

-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that
--   is closely connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991)
-- Ref: [kassel1995] C. Kassel, Quantum Groups, GTM 155 (1995), ch. XIX–XX
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open scoped TensorProduct
open CategoryTheory MonoidalCategory Finset
open QOU.BraidsAndKnots.RationalAssociator

set_option linter.unusedSectionVars false

/-! ### 1. The exponential law for commuting nilpotents -/

section ExpLaw

variable {R : Type*} [Ring R] [Algebra ℚ R]

/-- `E_M(x) = exp(x/2)` cut at degree `M`. -/
noncomputable def expHalf (M : ℕ) (x : R) : R := eval x 0 (expHalfTrunc M)

/-- The coefficient `1 / (2ⁱ i!)`. -/
noncomputable def ehc (i : ℕ) : ℚ := ((2 ^ i * i.factorial : ℕ) : ℚ)⁻¹

theorem expHalf_eq_sum (M : ℕ) (x : R) :
    expHalf M x = ∑ i ∈ range M, ehc i • x ^ i := by
  simp [expHalf, expHalfTrunc, ehc, map_sum, map_smul, map_pow]

theorem map_expHalf {S : Type*} [Ring S] [Algebra ℚ S] (f : R →ₐ[ℚ] S) (M : ℕ) (x : R) :
    f (expHalf M x) = expHalf M (f x) := by
  rw [expHalf, map_eval, map_zero, expHalf]

/-- A truncated Cauchy product in a (not necessarily commutative) ring. -/
theorem sum_range_mul_sum_range_of_vanish' {M : ℕ} (u v : ℕ → R)
    (huv : ∀ i j, M ≤ i + j → u i * v j = 0) :
    (∑ i ∈ range M, u i) * (∑ j ∈ range M, v j) =
      ∑ n ∈ range M, ∑ i ∈ range (n + 1), u i * v (n - i) := by
  rw [sum_range_diag_flip M (fun i j => u i * v j), sum_mul]
  refine sum_congr rfl fun i hi => ?_
  rw [mul_sum]
  symm
  refine sum_subset (range_mono (Nat.sub_le M i)) fun j _ hj => huv i j ?_
  simp only [mem_range, not_lt] at hj
  omega

theorem ehc_mul_choose {n i : ℕ} (hi : i ≤ n) :
    ehc n * (n.choose i : ℚ) = ehc i * ehc (n - i) := by
  have hN : 2 ^ n * n.factorial =
      (2 ^ i * i.factorial) * (2 ^ (n - i) * (n - i).factorial) * n.choose i := by
    rw [← Nat.choose_mul_factorial_mul_factorial hi]
    conv_lhs => rw [← Nat.add_sub_cancel' hi, pow_add, Nat.add_sub_cancel' hi]
    ring
  have hc : ((n.choose i : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (Nat.choose_pos hi).ne'
  simp only [ehc]
  rw [hN, Nat.cast_mul, Nat.cast_mul (2 ^ i * i.factorial), mul_inv, mul_assoc, inv_mul_cancel₀ hc,
    mul_one, mul_inv]

/-- **The exponential law** `E(x + y) = E(x) E(y)` for commuting `x, y` whose mixed products
of total degree `≥ M` vanish. -/
theorem expHalf_add (M : ℕ) {x y : R} (hxy : Commute x y)
    (hvan : ∀ i j, M ≤ i + j → x ^ i * y ^ j = 0) :
    expHalf M (x + y) = expHalf M x * expHalf M y := by
  rw [expHalf_eq_sum, expHalf_eq_sum, expHalf_eq_sum,
    sum_range_mul_sum_range_of_vanish' (fun i => ehc i • x ^ i) (fun j => ehc j • y ^ j)]
  · refine sum_congr rfl fun n _ => ?_
    rw [hxy.add_pow, smul_sum]
    refine sum_congr rfl fun i hi => ?_
    have hi' : i ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hi)
    rw [← Nat.cast_comm, ← nsmul_eq_mul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul,
      smul_mul_smul_comm, ← ehc_mul_choose hi']
  · intro i j hij
    rw [smul_mul_smul_comm, hvan i j hij, smul_zero]

theorem expHalf_zero {M : ℕ} (hM : 1 ≤ M) : expHalf M (0 : R) = 1 := by
  rw [expHalf_eq_sum]
  obtain ⟨m, rfl⟩ : ∃ m, M = m + 1 := ⟨M - 1, by omega⟩
  rw [sum_range_succ']
  simp [ehc]

end ExpLaw

section Scaled

variable {k : Type*} {R : Type*} [CommRing k] [Algebra ℚ k] [Ring R] [Algebra k R]
  [Algebra ℚ R] [IsScalarTower ℚ k R]

/-- Products of `c`-multiples of total degree `≥ N` vanish when `c ^ N = 0`. -/
theorem smul_pow_mul_smul_pow {N : ℕ} {c : k} (hc : c ^ N = 0) (a b : R) {i j : ℕ}
    (hij : N ≤ i + j) : (c • a) ^ i * (c • b) ^ j = 0 := by
  rw [smul_pow, smul_pow, smul_mul_smul_comm, ← pow_add]
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hij
  rw [hd, pow_add, hc, zero_mul, zero_smul]

/-- **The law at scale `c`**: `E(c (a + b)) = E(c a) E(c b)` for commuting `a, b`. -/
theorem expHalf_smul_add {N M : ℕ} (hNM : N ≤ M) {c : k} (hc : c ^ N = 0) {a b : R}
    (hab : Commute a b) :
    expHalf M (c • (a + b)) = expHalf M (c • a) * expHalf M (c • b) := by
  rw [smul_add]
  exact expHalf_add M ((hab.smul_left c).smul_right c)
    fun i j hij => smul_pow_mul_smul_pow hc a b (le_trans hNM hij)

end Scaled

/-! ### 2. The coproduct of the twist element -/

universe u w

variable {k : Type u} {A : Type w} [CommRing k] [Algebra ℚ k] [Ring A] [Algebra k A]
  [Algebra ℚ A] [IsScalarTower ℚ k A]

/-- **Twist data**: a Casimir element `C`, central, with `Δ C = C ⊗ 1 + 1 ⊗ C + 2 t` and
`ε C = 0`. -/
structure TwistData (D : CasimirData k A) (U : CounitData D) where
  /-- The Casimir element. -/
  C : A
  central : ∀ a : A, Commute C a
  coprod : D.Δ C = C ⊗ₜ[k] (1 : A) + (1 : A) ⊗ₜ[k] C + (2 : k) • D.t
  counit : U.ε C = 0

namespace TwistData

variable {D : CasimirData k A} {U : CounitData D} (T : TwistData D U)

theorem commute_left (w : A ⊗[k] A) : Commute (T.C ⊗ₜ[k] (1 : A)) w := by
  induction w using TensorProduct.induction_on with
  | zero => exact Commute.zero_right _
  | tmul a b =>
    show _ = _
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
      (T.central a).eq, one_mul, mul_one]
  | add x y hx hy => exact hx.add_right hy

theorem commute_right (w : A ⊗[k] A) : Commute ((1 : A) ⊗ₜ[k] T.C) w := by
  induction w using TensorProduct.induction_on with
  | zero => exact Commute.zero_right _
  | tmul a b =>
    show _ = _
    rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul,
      (T.central b).eq, one_mul, mul_one]
  | add x y hx hy => exact hx.add_right hy

/-- The twist element `θ = E(c C)`. -/
noncomputable def elt (M : ℕ) (c : k) : A := expHalf M (c • T.C)

theorem elt_central (M : ℕ) (c : k) (a : A) : Commute (T.elt M c) a := by
  rw [elt, expHalf_eq_sum]
  exact Commute.sum_left _ _ _ fun i _ =>
    (((T.central a).smul_left c).pow_left i).smul_left _

variable {N M : ℕ} (hNM : N ≤ M) {c : k} (hc : c ^ N = 0)

include hNM hc in
/-- `E(c C) · E(−c C) = 1`. -/
theorem elt_mul_elt_neg (hM : 1 ≤ M) : T.elt M c * expHalf M (c • -T.C) = 1 := by
  rw [elt, ← expHalf_smul_add hNM hc (Commute.neg_right (Commute.refl _)), add_neg_cancel,
    smul_zero, expHalf_zero hM]

include hNM hc in
theorem elt_neg_mul_elt (hM : 1 ≤ M) : expHalf M (c • -T.C) * T.elt M c = 1 := by
  rw [elt, ← expHalf_smul_add hNM hc (Commute.neg_left (Commute.refl _)), neg_add_cancel,
    smul_zero, expHalf_zero hM]

/-- `ε(E(c C)) = 1`. -/
theorem counit_elt (hM : 1 ≤ M) : U.ε (T.elt M c) = 1 := by
  have h := map_expHalf (U.ε.restrictScalars ℚ) M (c • T.C)
  rw [AlgHom.restrictScalars_apply] at h
  rw [elt, h, AlgHom.restrictScalars_apply, map_smul, T.counit, smul_zero, expHalf_zero hM]

include hNM hc in
/-- **`Δ E(c C) = (E(c C) ⊗ E(c C)) · R · R`.** -/
theorem coprod_elt :
    D.Δ (T.elt M c) =
      (T.elt M c ⊗ₜ[k] T.elt M c) * D.rMatrix (expHalfTrunc M) c *
        D.rMatrix (expHalfTrunc M) c := by
  have hΔ := map_expHalf (D.Δ.restrictScalars ℚ) M (c • T.C)
  rw [AlgHom.restrictScalars_apply, AlgHom.restrictScalars_apply, map_smul, T.coprod] at hΔ
  rw [elt, hΔ]
  have hR : D.rMatrix (expHalfTrunc M) c = expHalf M (c • D.t) := rfl
  -- split off `C ⊗ 1`, then `1 ⊗ C`, then `t + t`
  rw [show (2 : k) • D.t = D.t + D.t by rw [two_smul],
    add_assoc, expHalf_smul_add hNM hc (T.commute_left _),
    expHalf_smul_add hNM hc (T.commute_right _), expHalf_smul_add hNM hc (Commute.refl _), hR]
  have hL : expHalf M (c • (T.C ⊗ₜ[k] (1 : A))) = expHalf M (c • T.C) ⊗ₜ[k] (1 : A) := by
    have h := map_expHalf ((Algebra.TensorProduct.includeLeft (R := k) (S := k) (A := A)
      (B := A)).restrictScalars ℚ) M (c • T.C)
    simp only [AlgHom.restrictScalars_apply, Algebra.TensorProduct.includeLeft_apply,
      map_smul] at h
    rw [TensorProduct.smul_tmul']; exact h.symm
  have hRt : expHalf M (c • ((1 : A) ⊗ₜ[k] T.C)) = (1 : A) ⊗ₜ[k] expHalf M (c • T.C) := by
    have h := map_expHalf ((Algebra.TensorProduct.includeRight (R := k) (A := A)
      (B := A)).restrictScalars ℚ) M (c • T.C)
    simp only [AlgHom.restrictScalars_apply, Algebra.TensorProduct.includeRight_apply,
      map_smul] at h
    exact h.symm
  rw [hL, hRt, ← mul_assoc, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  simp only [mul_assoc]

end TwistData

/-! ### 3. The balanced category -/

namespace Rep

variable {D : CasimirData k A} (P : BraidData D) (M : ℕ) (hEM : P.E = expHalfTrunc M)
  (hNM : P.N ≤ M) (hM : 1 ≤ M) (T : TwistData D P.U)

/-- `θ_X = ρ_X(E(c C))`, a morphism of representations. -/
noncomputable def twistHom (X : Rep.{u, w, u} D) : X ⟶ X :=
  ⟨X.ρ (T.elt M P.c), fun a => by
    rw [← Module.End.mul_eq_comp, ← map_mul, (T.elt_central M P.c a).eq, map_mul,
      Module.End.mul_eq_comp]⟩

theorem twistHom_f (X : Rep.{u, w, u} D) : (twistHom P M T X).f = X.ρ (T.elt M P.c) := rfl

/-- The inverse twist `ρ_X(E(−c C))`. -/
noncomputable def twistInv (X : Rep.{u, w, u} D) : X ⟶ X :=
  ⟨X.ρ (expHalf M (P.c • -T.C)), fun a => by
    have hcomm : Commute (expHalf M (P.c • -T.C)) a := by
      rw [expHalf_eq_sum]
      exact Commute.sum_left _ _ _ fun i _ =>
        ((((T.central a).neg_left).smul_left P.c).pow_left i).smul_left _
    rw [← Module.End.mul_eq_comp, ← map_mul, hcomm.eq, map_mul, Module.End.mul_eq_comp]⟩

include hEM hNM hM in
/-- **The h-adic Drinfeld category is balanced**, with twist `θ_X = ρ_X(E(c C))` from the
Casimir. -/
noncomputable def balanced :
    letI := monoidal P.toAssocData
    letI := braided P
    MathlibExt.BalancedCategory (Rep.{u, w, u} D) :=
  letI := monoidal P.toAssocData
  letI := braided P
  { twist := fun X => twistHom P M T X
    twist_isIso := fun X => ⟨⟨twistInv P M T X, by
      ext1
      change X.ρ (expHalf M (P.c • -T.C)) ∘ₗ X.ρ (T.elt M P.c) = LinearMap.id
      rw [← Module.End.mul_eq_comp, ← map_mul, T.elt_neg_mul_elt hNM P.hc hM, map_one]
      rfl, by
      ext1
      change X.ρ (T.elt M P.c) ∘ₗ X.ρ (expHalf M (P.c • -T.C)) = LinearMap.id
      rw [← Module.End.mul_eq_comp, ← map_mul, T.elt_mul_elt_neg hNM P.hc hM, map_one]
      rfl⟩⟩
    twist_unit := by
      ext1
      change (unit P.U).ρ (T.elt M P.c) = LinearMap.id
      refine LinearMap.ext fun r => ?_
      rw [unit_ρ_apply, T.counit_elt hM, one_mul]
      rfl
    twist_naturality := fun {X Y} f => by
      ext1
      exact f.comm _
    twist_tensor := fun X Y => by
      ext1
      change (tensorObj X Y).ρ (T.elt M P.c) =
        TensorProduct.map (X.ρ (T.elt M P.c)) (Y.ρ (T.elt M P.c)) ∘ₗ
          (((TensorProduct.comm k Y.V X.V).toLinearMap ∘ₗ pairAction Y X (D.rMatrix P.E P.c)) ∘ₗ
            ((TensorProduct.comm k X.V Y.V).toLinearMap ∘ₗ pairAction X Y (D.rMatrix P.E P.c)))
      have hsymm : Algebra.TensorProduct.comm k A A (D.rMatrix P.E P.c) = D.rMatrix P.E P.c := by
        have h := map_eval ((Algebra.TensorProduct.comm k A A).toAlgHom.restrictScalars ℚ)
          (P.c • D.t) 0 P.E
        simp only [AlgHom.restrictScalars_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe,
          map_smul, map_zero, D.symm] at h
        (try erw [D.symm] at h); exact h
      have hflip := comm_pairAction Y X (D.rMatrix P.E P.c)
      rw [hsymm] at hflip
      have hσσ : (TensorProduct.comm k Y.V X.V).toLinearMap ∘ₗ
          (TensorProduct.comm k X.V Y.V).toLinearMap = LinearMap.id :=
        TensorProduct.ext' fun x y => rfl
      rw [hflip, LinearMap.comp_assoc _ (TensorProduct.comm k Y.V X.V).toLinearMap _,
        ← LinearMap.comp_assoc _ (TensorProduct.comm k X.V Y.V).toLinearMap _, hσσ,
        LinearMap.id_comp, ← pairAction_tmul, tensorObj_ρ, T.coprod_elt hNM P.hc, ← hEM,
        map_mul, map_mul, Module.End.mul_eq_comp, Module.End.mul_eq_comp,
        LinearMap.comp_assoc] }

/-! ### The Casimir element as an endomorphism -/

section Central

variable {D : CasimirData k A} {U : CounitData D}

/-- The action of the central element `C`. -/
def centralHom (T : TwistData D U) (X : Rep.{u, w, u} D) : X ⟶ X :=
  ⟨X.ρ T.C, fun a => by
    rw [← Module.End.mul_eq_comp, ← Module.End.mul_eq_comp, ← map_mul X.ρ, ← map_mul X.ρ,
      (T.central a).eq]⟩

/-- `C_{X ⊗ Y} = C_X ⊗ 1 + 1 ⊗ C_Y + 2 t_{X,Y}`. -/
theorem centralHom_tensor (T : TwistData D U) (X Y : Plain D U) :
    (show X ⊗ Y ⟶ X ⊗ Y from centralHom T (tensorObj X Y)) =
      (show X ⟶ X from centralHom T X) ▷ Y + X ◁ (show Y ⟶ Y from centralHom T Y) +
        ((show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y) +
          (show X ⊗ Y ⟶ X ⊗ Y from casimirHom X Y)) := by
  refine hom_ext ?_
  change pairAction X Y (D.Δ T.C) = _
  rw [T.coprod, two_smul, map_add, map_add, map_add, pairAction_tmul, pairAction_tmul,
    map_one, map_one]
  rfl

/-- The twist of the h-adic Drinfeld category as the value of `E` on `c C`. -/
theorem twist_of_plain {P : BraidData D} (M : ℕ) (hEM : P.E = expHalfTrunc M)
    (T : TwistData D P.U) (X : Rep.{u, w, u} D) (φ : End X) (ha : φ = End.of (P.c • centralHom T X)) :
    (eval φ 0 P.E).asHom = twistHom P M T X := by
  refine hom_ext ?_
  have ha' : Hom.f φ.asHom = X.ρ (P.c • T.C) := by subst ha; rw [map_smul]; rfl
  have hb : Hom.f (0 : End X).asHom = X.ρ 0 := (map_zero X.ρ).symm
  refine (eval_f X X.ρ.toRingHom _ _ _ _ ha' hb P.E).trans ?_
  rw [hEM]; rfl

end Central

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
