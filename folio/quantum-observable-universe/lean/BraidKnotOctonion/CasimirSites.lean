import BraidKnotOctonion.ModulePieces
import BraidKnotOctonion.SiteFamily
import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.GhostResiduesShift

/-!
# The Casimir tensor of an `𝔰𝔩₂`-module at two factors of a tensor power

Let `ρ` be a weight module of `𝔰𝔩₂` on `V` (`QWt` at `q = 1`), `e, f` its operators and `h = ef − fe`.

* `casT e f = ½ h ⊗ h + e ⊗ f + f ⊗ e`, and `casT_commute`: it commutes with `x ⊗ 1 + 1 ⊗ x` for `x = e, f, h`;
* `casR ρ x y`: this tensor at the factors `x ≠ y` of `V^{⊗n}`, and `0` for `x = y`;
* `casR_fourT`, `casR_equivariant`: the 4T relations and the equivariance that the KZ connection needs.

Base ring: any commutative ring in which `2` is a unit.

-- Ref: [kassel1995] Ch. XIX.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.CasimirSites

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix
  QOU.SchurWeyl.SymPowerModel QuantumWeight KZHolonomy
open scoped TensorProduct

variable {R : Type*} [CommRing R] [Invertible (2 : R)] {d n : ℕ}

/-- `𝔰𝔩₂` in an algebra: `h = ef − fe`, `he − eh = 2e`, `hf − fh = −2f`. -/
structure IsSl2 {A : Type*} [Ring A] (e f h : A) : Prop where
  ef : e * f = f * e + h
  he : h * e = e * h + 2 • e
  hf : h * f = f * h - 2 • f

section Tensor

variable {A : Type*} [Ring A] [Algebra R A]

variable (R) in
/-- **`½ h ⊗ h + e ⊗ f + f ⊗ e`.** -/
def casT (e f h : A) : A ⊗[R] A := (⅟2 : R) • (h ⊗ₜ h) + e ⊗ₜ f + f ⊗ₜ e

theorem casT_commute {e f h : A} (H : IsSl2 e f h) :
    Commute (casT R e f h) (e ⊗ₜ 1 + 1 ⊗ₜ e) ∧ Commute (casT R e f h) (f ⊗ₜ 1 + 1 ⊗ₜ f) ∧
      Commute (casT R e f h) (h ⊗ₜ 1 + 1 ⊗ₜ h) := by
  have h2 : ∀ x : A ⊗[R] A, (⅟2 : R) • (x + x) = x := fun x => by
    rw [← two_smul R x, smul_smul, invOf_mul_self, one_smul]
  have n2 : ∀ x : A, 2 • x = x + x := two_nsmul
  refine ⟨?_, ?_, ?_⟩
  · change _ * _ = _ * _
    simp only [casT, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
      one_mul, H.he, H.ef, n2, TensorProduct.add_tmul, TensorProduct.tmul_add, smul_add]
    have a1 := h2 (e ⊗ₜ[R] h)
    have a2 := h2 (h ⊗ₜ[R] e)
    rw [smul_add] at a1 a2
    rw [← sub_eq_zero] at a1 a2 ⊢
    refine Eq.trans ?_ ((congrArg₂ HAdd.hAdd a1 a2).trans (add_zero 0))
    abel
  · change _ * _ = _ * _
    simp only [casT, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
      one_mul, H.hf, H.ef, n2, TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.sub_tmul,
      TensorProduct.tmul_sub, smul_add, smul_sub]
    have a1 := h2 (f ⊗ₜ[R] h)
    have a2 := h2 (h ⊗ₜ[R] f)
    rw [smul_add] at a1 a2
    rw [← sub_eq_zero] at a1 a2 ⊢
    refine Eq.trans ?_ ((congrArg₂ HAdd.hAdd (congrArg Neg.neg a1) (congrArg Neg.neg a2)).trans (by simp))
    abel
  · change _ * _ = _ * _
    simp only [casT, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, Algebra.TensorProduct.tmul_mul_tmul, mul_one,
      one_mul, H.hf, H.he, n2, TensorProduct.add_tmul, TensorProduct.tmul_add, TensorProduct.sub_tmul,
      TensorProduct.tmul_sub, smul_add]
    abel

end Tensor

/-! ### Two factors of a tensor power -/

section Sites

variable (e f h : Module.End R (Tensor R d 1))

/-- **The Casimir tensor at the factors `x ≠ y`.** -/
noncomputable def casR (n : ℕ) (x y : Fin n) : Module.End R (Tensor R d n) :=
  if x = y then 0 else (⅟2 : R) • (siteEnd (one x) h * siteEnd (one y) h) + siteEnd (one x) e * siteEnd (one y) f +
    siteEnd (one x) f * siteEnd (one y) e

theorem disj_one {x y : Fin n} (hxy : x ≠ y) : Disj (one x) (one y) := fun _ _ => hxy

theorem casR_eq {x y : Fin n} (hxy : x ≠ y) :
    casR e f h n x y = pairHom (one x) (one y) (disj_one hxy) (casT R e f h) := by
  rw [casR, if_neg hxy, casT, map_add, map_add, map_smul, pairHom_tmul, pairHom_tmul, pairHom_tmul]

theorem casR_equivariant : General.Equivariant (permHom R d n) (casR e f h n) where
  comm π x y := by
    have hs : ∀ (z : Fin n) (X : Module.End R (Tensor R d 1)), permE R d π * siteEnd (one z) X =
        siteEnd (one (π z)) X * permE R d π := fun z X => permE_mul_siteEnd π (one z) X
    have hp : ∀ X Y : Module.End R (Tensor R d 1), permE R d π * (siteEnd (one x) X * siteEnd (one y) Y) =
        siteEnd (one (π x)) X * siteEnd (one (π y)) Y * permE R d π := fun X Y => by
      rw [← mul_assoc, hs, mul_assoc, hs, mul_assoc]
    rw [permHom_apply, casR, casR]
    by_cases hxy : x = y
    · rw [if_pos hxy, if_pos (congrArg π hxy), mul_zero, zero_mul]
    · rw [if_neg hxy, if_neg fun h => hxy (π.injective h), mul_add, mul_add, mul_smul_comm, hp, hp, hp, add_mul, add_mul,
        smul_mul_assoc]

variable {e f h}

theorem casR_fourT (H : IsSl2 e f h) : General.FourT (casR e f h n) where
  symm x y := by
    by_cases hxy : x = y
    · rw [hxy]
    have hc : ∀ X Y : Module.End R (Tensor R d 1), siteEnd (one x) X * siteEnd (one y) Y = siteEnd (one y) Y * siteEnd (one x) X :=
      fun X Y => (siteEnd_commute (disj_one hxy) X Y).eq
    rw [casR, casR, if_neg hxy, if_neg (Ne.symm hxy), hc h h, hc e f, hc f e, add_assoc, add_assoc,
      add_comm (siteEnd (one y) f * _)]
  disj x y z w h1 h2 h3 h4 := by
    have hc : ∀ {u v : Fin n}, u ≠ v → ∀ X Y : Module.End R (Tensor R d 1), Commute (siteEnd (one u) X) (siteEnd (one v) Y) :=
      fun huv X Y => siteEnd_commute (disj_one huv) X Y
    have hp : ∀ X Y Z W : Module.End R (Tensor R d 1), Commute (siteEnd (one x) X * siteEnd (one y) Y) (siteEnd (one z) Z * siteEnd (one w) W) :=
      fun X Y Z W => ((hc h1 _ _).mul_right (hc h2 _ _)).mul_left ((hc h3 _ _).mul_right (hc h4 _ _))
    rw [casR, casR]
    split_ifs
    · exact Commute.zero_left _
    · exact Commute.zero_left _
    · exact Commute.zero_right _
    · exact ((((((hp _ _ _ _).smul_right _).add_right (hp _ _ _ _)).add_right (hp _ _ _ _)).smul_left _).add_left
        ((((hp _ _ _ _).smul_right _).add_right (hp _ _ _ _)).add_right (hp _ _ _ _))).add_left
        ((((hp _ _ _ _).smul_right _).add_right (hp _ _ _ _)).add_right (hp _ _ _ _))
  tri x y w hxy hyw hxw := by
    obtain ⟨c1, c2, c3⟩ := casT_commute (R := R) H
    have key : ∀ X, Commute (casT R e f h) (X ⊗ₜ 1 + 1 ⊗ₜ X) →
        Commute (casR e f h n x y) (siteEnd (one x) X + siteEnd (one y) X) := fun X hX => by
      have := hX.map (pairHom (one x) (one y) (disj_one hxy))
      rwa [map_add, pairHom_tmul, pairHom_tmul, map_one, map_one, mul_one, one_mul, ← casR_eq e f h hxy] at this
    have far : ∀ X, Commute (casR e f h n x y) (siteEnd (one w) X) := fun X => by
      have hc : ∀ Y Z, Commute (siteEnd (one x) Y * siteEnd (one y) Z) (siteEnd (one w) X) := fun Y Z =>
        (siteEnd_commute (disj_one hxw) _ _).mul_left (siteEnd_commute (disj_one hyw) _ _)
      rw [casR, if_neg hxy]
      exact (((hc _ _).smul_left _).add_left (hc _ _)).add_left (hc _ _)
    have e1 : casR e f h n x w + casR e f h n y w =
        (⅟2 : R) • ((siteEnd (one x) h + siteEnd (one y) h) * siteEnd (one w) h) +
          (siteEnd (one x) e + siteEnd (one y) e) * siteEnd (one w) f +
          (siteEnd (one x) f + siteEnd (one y) f) * siteEnd (one w) e := by
      rw [casR, casR, if_neg hxw, if_neg hyw, add_mul, add_mul, add_mul, smul_add]; abel
    rw [e1]
    exact ((((key _ c3).mul_right (far _)).smul_right _).add_right ((key _ c1).mul_right (far _))).add_right
      ((key _ c2).mul_right (far _))

end Sites

/-! ### The operators of a weight module -/

section Weight

variable {A : Type*} [Ring A] [Algebra R A] (ρ : QWt (1 : Rˣ) a1 (fun _ => 1) A)

/-- `h = ef − fe`. -/
def cartan : A := ρ.E 0 * ρ.F 0 - ρ.F 0 * ρ.E 0

omit [Invertible (2 : R)] in
theorem cartan_P (μ : Fin 1 → ℤ) : cartan ρ * ρ.P μ = (μ 0 : R) • ρ.P μ := by
  rw [cartan, ρ.EF, if_pos rfl, one_pow, qIntZ_one]

omit [Invertible (2 : R)] in
theorem ext_P {X Y : A} (h : ∀ μ, X * ρ.P μ = Y * ρ.P μ) : X = Y := by
  rw [← mul_one X, ← mul_one Y, ← ρ.P_sum, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun μ _ => h μ

omit [Invertible (2 : R)] in
theorem isSl2 : IsSl2 (ρ.E 0) (ρ.F 0) (cartan ρ) where
  ef := by rw [cartan]; abel
  he := ext_P ρ fun μ => by
    rw [mul_assoc, ρ.E_P, ← mul_assoc, cartan_P, smul_mul_assoc, ← ρ.E_P, add_mul, mul_assoc, cartan_P, mul_smul_comm,
      smul_mul_assoc, ← Nat.cast_smul_eq_nsmul R, ← add_smul]
    refine congrArg (· • _) ?_
    change ((μ 0 + 2 : ℤ) : R) = _
    push_cast; rfl
  hf := ext_P ρ fun μ => by
    rw [mul_assoc, ρ.F_P, ← mul_assoc, cartan_P, smul_mul_assoc, ← ρ.F_P, sub_mul, mul_assoc, cartan_P, mul_smul_comm,
      smul_mul_assoc, ← Nat.cast_smul_eq_nsmul R, ← sub_smul]
    refine congrArg (· • _) ?_
    change ((μ 0 - 2 : ℤ) : R) = _
    push_cast; rfl

end Weight

end QOU.SchurWeyl.CasimirSites
