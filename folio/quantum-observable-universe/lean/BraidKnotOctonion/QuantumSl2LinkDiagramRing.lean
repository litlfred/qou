import BraidKnotOctonion.QuantumSl2CrossingEnd
import MathlibExt.LinkDiagramClosure
import HeckeTemperleyLieb.GenericParameter

/-!
# The coloured `U_q(sl₂)` link-diagram model over a commutative ring

The coloured model on `V_{d+1} = R^{d+1}` over any commutative ring `R`, with `s` a unit with
inverse `si`: a positive crossing reads the coefficients of `Ř` on `V ⊗ V`, a negative one those
of `Ř⁻¹`, and the turn weights are `K = s^{2H}`.

* `rModelOf s si hsi d : Model R (Fin (d + 1))`, the framing unit `thetaUOf = s^{d(d+2)}`;
* `rModelOf_invariant'`: when `s² − s⁻²` and `[2d]!_{q}` (`q = s²`) are units, `rModelOf` is
  Reidemeister invariant with framing factor `thetaUOf`;
* `rModelOf_invariant`: the same when every `1 − s^m`, `m ≠ 0`, is a unit (`GenericUnits s`).

## The argument

Each local identity of `Model.Invariant` is a coefficient identity for `Ř = P Θ S` on `V ⊗ V`,
proved directly over `R` in the `Module.End` chain:

* R2 parallel: `Ř Ř⁻¹ = 1` (`rCheck_r2par`, `rCheck_r2par'`);
* R3: the braid relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂`, from Yang–Baxter (`rCheck_r3`);
* slide: `Ř` commutes with `K ⊗ K` (`rCheck_slide`);
* R2 antiparallel: crossing symmetry `rot Ř = Ř⁻¹` (`rCheck_r2anti`, `rCheck_r2anti'`);
* R1: the partial quantum traces of `Ř^{±1}` are intertwiners of the irreducible `V`, hence
  scalars by Schur's lemma, read off at a highest or lowest weight vector
  (`rCheck_kink_right`, `rCheck_kink_left`, `rCheckInv_kink_right`, `rCheckInv_kink_left`).

There is no passage through a field or a generic point.

## Base ring (§7c)

Generic `[CommRing R]`; the hypotheses are unit hypotheses. No ordering, no `ℝ`, no field.
-/

namespace QOU.Mass.QuantumSl2.LinkDiagramRing

open PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open QOU.SchurWeyl.GenericParameter (GenericUnits rzpow)

variable {R : Type*} [CommRing R]

section Model

/-- The unit `s` with inverse `si`. -/
def sUnit (s si : R) (hsi : s * si = 1) : Rˣ := Units.mkOfMulEqOne s si hsi

/-- The turn weight `K = s^{2H}` on `v_r`, as a unit. -/
def qWtUOf (s si : R) (hsi : s * si = 1) (d : ℕ) (r : Fin (d + 1)) : Rˣ :=
  sUnit s si hsi ^ (2 * wt d r)

/-- The framing factor `θ = s^{d(d+2)}`, as a unit. -/
def thetaUOf (s si : R) (hsi : s * si = 1) (d : ℕ) : Rˣ :=
  sUnit s si hsi ^ ((d : ℤ) * (d + 2))

/-- `Ř⁻¹` on `V ⊗ V` (`Ř` is a unit, `isUnit_rCheck`). -/
noncomputable def rCheckInvOf (s si : R) (hsi : s * si = 1) (d : ℕ) :
    Module.End R (V R d ⊗[R] V R d) :=
  Ring.inverse (rCheck s si hsi d)

/-- **The coloured `U_q(sl₂)` model over a commutative ring.** A positive crossing reads `Ř` from
`(oin, uin)` to `(uout, oout)`, a negative one reads `Ř⁻¹` from `(uin, oin)` to `(oout, uout)`. -/
noncomputable def rModelOf (s si : R) (hsi : s * si = 1) (d : ℕ) : Model R (Fin (d + 1)) where
  X b uin uout oin oout :=
    if b then ent (rCheck s si hsi d) (oin, uin) (uout, oout)
    else ent (rCheckInvOf s si hsi d) (uin, oin) (oout, uout)
  K r := qWtUOf s si hsi d r
  base := 0

theorem coe_sUnit_zpow (s si : R) (hsi : s * si = 1) (n : ℤ) :
    ((sUnit s si hsi ^ n : Rˣ) : R) = zpowOf s si hsi n := rfl

theorem coe_qWtUOf_zpow (s si : R) (hsi : s * si = 1) (d : ℕ) (r : Fin (d + 1)) (t : ℤ) :
    ((qWtUOf s si hsi d r ^ t : Rˣ) : R) = zpowOf s si hsi (2 * wt d r * t) := by
  rw [qWtUOf, ← zpow_mul]; rfl

end Model

section Invariant

variable {s si : R} (hsi : s * si = 1) (d : ℕ)

/-- **The coloured `U_q(sl₂)` model is Reidemeister invariant over any commutative ring** in which
`s` is a unit (inverse `si`) and `s² − s⁻²`, `[2d]!` are units, with framing factor
`θ = s^{d(d+2)}`. -/
theorem rModelOf_invariant' (hu : IsUnit (s ^ 2 - si ^ 2))
    (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * d))) :
    (rModelOf s si hsi d).Invariant (thetaUOf s si hsi d) where
  r1 u b x y := by
    cases u <;> cases b <;>
      simp only [kinkW, kinkTurn, signZ, rModelOf, rCheckInvOf, Bool.false_eq_true,
        Bool.true_eq_false, if_true, if_false, coe_qWtUOf_zpow, thetaUOf, coe_sUnit_zpow,
        ← zpow_mul, mul_one, mul_neg_one]
    · exact rCheckInv_kink_left hsi d hu hfact x y
    · exact rCheck_kink_right hsi d hu hfact x y
    · exact rCheckInv_kink_right hsi d hu hfact x y
    · exact rCheck_kink_left hsi d hu hfact x y
  r2par b a b' c e := by
    cases b
    · simp only [rModelOf, rCheckInvOf, Bool.not_false, Bool.false_eq_true, if_true, if_false]
      have h := rCheck_r2par' hsi d (c, a) (e, b')
      rw [Fintype.sum_prod_type] at h
      rw [h]; simp only [Prod.mk.injEq]; exact if_congr (by tauto) rfl rfl
    · simp only [rModelOf, rCheckInvOf, Bool.not_true, Bool.false_eq_true, if_true, if_false]
      have h := rCheck_r2par hsi d (a, c) (b', e)
      rw [Fintype.sum_prod_type, Finset.sum_comm] at h
      rw [h]; simp only [Prod.mk.injEq]
  r2anti b a b' c e := by
    cases b
    · simp only [rModelOf, rCheckInvOf, Bool.not_false, Bool.false_eq_true, if_true, if_false,
        bigonTurn, coe_qWtUOf_zpow, mul_neg_one]
      exact rCheck_r2anti' hsi d hu hfact a b' c e
    · simp only [rModelOf, rCheckInvOf, Bool.not_true, Bool.false_eq_true, if_true, if_false,
        bigonTurn, coe_qWtUOf_zpow, mul_one]
      exact rCheck_r2anti hsi d hu hfact a b' c e
  r3 a₀ a₂ b₀ b₂ c₀ c₂ := by
    simp only [rModelOf, if_true]
    exact rCheck_r3 hsi d hu hfact a₀ a₂ b₀ b₂ c₀ c₂
  slide b t a b' c e := by
    cases b
    · have h := rCheck_slide hsi d false t (a, c) (e, b')
      simp only [rModelOf, rCheckInvOf, Bool.false_eq_true, if_false] at h ⊢
      simp only [kU2, mul_zpow] at h
      have e : ∀ r, qWtUOf s si hsi d r = kU hsi d r := fun _ => rfl
      simp only [e]
      rw [mul_comm (kU hsi d b' ^ t)]
      exact h
    · have h := rCheck_slide hsi d true t (c, a) (b', e)
      simp only [rModelOf, if_true] at h ⊢
      simp only [kU2, mul_zpow] at h
      have e : ∀ r, qWtUOf s si hsi d r = kU hsi d r := fun _ => rfl
      simp only [e]
      rw [mul_comm (kU hsi d a ^ t)]
      exact h

include hsi in
theorem isUnit_qpow_sub (hg : GenericUnits s) (k : ℕ) (hk : 0 < k) :
    IsUnit ((s ^ 2) ^ k - (si ^ 2) ^ k) := by
  have h := hg.isUnit (m := ((4 * k : ℕ) : ℤ)) (by omega)
  rw [QOU.SchurWeyl.GenericParameter.rzpow_natCast] at h
  have hs : s ^ (2 * k) * si ^ (2 * k) = 1 := by rw [← mul_pow, hsi, one_pow]
  have e : (s ^ 2) ^ k - (si ^ 2) ^ k = -(si ^ 2) ^ k * (1 - s ^ (4 * k)) := by
    linear_combination (-s ^ (2 * k)) * hs
  rw [e]
  refine IsUnit.mul ?_ h
  exact ((IsUnit.of_mul_eq_one_right (b := si) s hsi).pow 2 |>.pow k).neg

include hsi in
/-- `GenericUnits s` gives `s² − s⁻² ` a unit. -/
theorem isUnit_hu (hg : GenericUnits s) : IsUnit (s ^ 2 - si ^ 2) := by
  simpa using isUnit_qpow_sub hsi hg 1 one_pos

include hsi in
/-- `GenericUnits s` gives every `[n]!` a unit. -/
theorem isUnit_qfactOf (hg : GenericUnits s) (n : ℕ) : IsUnit (qfactOf (s ^ 2) (si ^ 2) n) := by
  refine (IsUnit.prod_iff (f := fun k => qintOf (s ^ 2) (si ^ 2) (k + 1))).mpr fun k _ => ?_
  have h := isUnit_qpow_sub hsi hg (k + 1) (by omega)
  rw [← qintOf_mul_sub] at h
  exact isUnit_of_mul_isUnit_left h

/-- **The coloured `U_q(sl₂)` model is Reidemeister invariant over any commutative ring** in which
`s` is a unit (inverse `si`) and every `1 − s^m`, `m ≠ 0`, is a unit, with framing factor
`θ = s^{d(d+2)}`. -/
theorem rModelOf_invariant (s si : R) (hsi : s * si = 1) (hg : GenericUnits s) (d : ℕ) :
    (rModelOf s si hsi d).Invariant (thetaUOf s si hsi d) :=
  rModelOf_invariant' hsi d (isUnit_hu hsi hg) (isUnit_qfactOf hsi hg _)

end Invariant

end QOU.Mass.QuantumSl2.LinkDiagramRing
