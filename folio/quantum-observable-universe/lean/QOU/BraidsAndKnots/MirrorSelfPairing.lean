import HeckeTemperleyLieb.BurauTwoBlockEnd
import QOU.StandardModel.PhotonGaugeBlindReadout

/-!
# The mirror self-pairing of `β = σ₁σ₂⁻¹` under a Markov trace

Take the mirror reading of the chirality factor: `β*` inverts each letter of `β` and keeps
their order. For `β = σ₁σ₂⁻¹` this gives `β* = σ₁⁻¹σ₂`. Let `τ` be any trace on an algebra
whose elements `a = σ₁` and `b = σ₂` satisfy the `H₃(q)` relations (`HeckeH3Rel`), with
`h = q − q⁻¹`, and suppose that `τ` has the Markov property `τ(x σ₂) = z τ(x)` at
`x = σ₁⁻¹` and is normalised by `τ(1) = 1`, `τ(σ₁) = z`. Then

  `τ(β β*) = z (z − h)`   (`selfPairing_mirror`).

The proof is the braid identity `σ₂σ₁σ₂⁻¹ = σ₁⁻¹σ₂σ₁` followed by one cyclic move. It shows that
`ββ* = σ₁σ₂⁻¹σ₁⁻¹σ₂` is conjugate to `σ₁⁻¹σ₂`, whose closure is an unknot diagram. So the
self-pairing is `z(z − h)` for every Markov trace, and in particular it is not `1 − h²` at the
Jones values of `z`, for the Ocneanu trace. The self-pairing values under each reading of
the star are collected in `prop:chirality-self-pairing-values`.

Only the ring axioms, `HeckeH3Rel` and the stated properties of `τ` are used.

-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link
--      polynomials, Ann. Math. 126 (1987) (Ocneanu trace, Markov property)
-- Ref: [leitner2026] prop:chirality-self-pairing-values
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MirrorSelfPairing

open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)
open QOU.StandardModel.PhotonGaugeBlindReadout (unitA units_braid)

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- In the units, `σ₂ σ₁ σ₂⁻¹ σ₁⁻¹ = σ₁⁻¹ σ₂`. -/
theorem units_conj (H : HeckeH3Rel h a b) :
    H.unitB * unitA H * H.unitB⁻¹ * (unitA H)⁻¹ = (unitA H)⁻¹ * H.unitB := by
  have hb := units_braid H
  -- `x y x = y x y` gives `y x y⁻¹ = x⁻¹ y x`.
  have key : H.unitB * unitA H * H.unitB⁻¹ = (unitA H)⁻¹ * H.unitB * unitA H := by
    calc H.unitB * unitA H * H.unitB⁻¹
        = (unitA H)⁻¹ * (unitA H * H.unitB * unitA H) * H.unitB⁻¹ := by group
      _ = (unitA H)⁻¹ * (H.unitB * unitA H * H.unitB) * H.unitB⁻¹ := by rw [hb]
      _ = (unitA H)⁻¹ * H.unitB * unitA H := by group
  rw [key]; group

/-- **The mirror self-pairing of `σ₁σ₂⁻¹` is `z(z − h)` under any Markov trace.** -/
theorem selfPairing_mirror (H : HeckeH3Rel h a b) (τ : A → R) (z : R)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y)
    (hsmul : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (h1 : τ 1 = 1) (ha : τ a = z)
    (hmarkov : τ ((a - h • 1) * b) = z * τ (a - h • 1)) :
    τ (a * (b - h • 1) * (a - h • 1) * b) = z * (z - h) := by
  have hu := congrArg Units.val (units_conj H)
  simp only [Units.val_mul, HeckeH3Rel.unitB_val, HeckeH3Rel.unitB_inv,
    QOU.StandardModel.PhotonGaugeBlindReadout.unitA_val] at hu
  have hainv : (((unitA H)⁻¹ : Aˣ) : A) = a - h • 1 := rfl
  rw [hainv] at hu
  -- Move the last `b` to the front, then use `hu`.
  have hrot : τ (a * (b - h • 1) * (a - h • 1) * b) = τ (b * a * (b - h • 1) * (a - h • 1)) := by
    rw [hcyc]; simp only [mul_assoc]
  rw [hrot, hu, hmarkov, hsub, hsmul, h1, ha, mul_one]

/-- **The `[2, 1]`-block character of `β β*` is `-1 - h²`.** For any trace `χ` on an
`H₃(q)`-algebra taking the `[2, 1]` generator values `χ(σ₂) = h` and `χ(σ₁ σ₂) = -1`,
conjugacy of `β β*` to `σ₁⁻¹ σ₂ = (σ₁ - h) σ₂` gives `χ(β β*) = -1 - h²`. -/
theorem chi21_selfPairing_mirror (H : HeckeH3Rel h a b) (χ : A → R)
    (hcyc : ∀ x y : A, χ (x * y) = χ (y * x))
    (hsub : ∀ x y : A, χ (x - y) = χ x - χ y)
    (hsmul : ∀ (r : R) (x : A), χ (r • x) = r * χ x)
    (hb : χ b = h) (hab : χ (a * b) = -1) :
    χ (a * (b - h • 1) * (a - h • 1) * b) = -1 - h ^ 2 := by
  have hu := congrArg Units.val (units_conj H)
  simp only [Units.val_mul, HeckeH3Rel.unitB_val, HeckeH3Rel.unitB_inv,
    QOU.StandardModel.PhotonGaugeBlindReadout.unitA_val] at hu
  have hainv : (((unitA H)⁻¹ : Aˣ) : A) = a - h • 1 := rfl
  rw [hainv] at hu
  have hrot : χ (a * (b - h • 1) * (a - h • 1) * b) = χ (b * a * (b - h • 1) * (a - h • 1)) := by
    rw [hcyc]; simp only [mul_assoc]
  rw [hrot, hu, sub_mul, smul_mul_assoc, one_mul, hsub, hsmul, hab, hb]
  ring

/-- **Complete package for `prop:mirror-self-pairing`** (`qou-96s3`): unites
1. the Markov-trace identity `τ(β β*) = z(z - h)` (`selfPairing_mirror`),
2. the abstract `[2, 1]`-character evaluation `χ(β β*) = -1 - h²` (`chi21_selfPairing_mirror`), and
3. the concrete `[2, 1]` Burau representation (`gen0`, `gen1` with `q * qi = 1`, `h = q - qi`),
   verifying `HeckeH3Rel (q - qi) (gen0 q qi) (gen1 q qi)`, its diagonal-sum trace
   `tr(β β*) = -1 - (q - qi)²`, and the Laurent identity `-1 - (q - qi)² = 2 - (q² + 1 + qi²)`
   (`-1 - h² = 2 - [3]_q`). -/
theorem selfPairing_mirror_complete (H : HeckeH3Rel h a b) (τ : A → R) (z : R)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hsub : ∀ x y : A, τ (x - y) = τ x - τ y)
    (hsmul : ∀ (r : R) (x : A), τ (r • x) = r * τ x)
    (h1 : τ 1 = 1) (ha : τ a = z)
    (hmarkov : τ ((a - h • 1) * b) = z * τ (a - h • 1)) :
    τ (a * (b - h • 1) * (a - h • 1) * b) = z * (z - h) ∧
    (∀ (χ : A → R),
      (∀ x y : A, χ (x * y) = χ (y * x)) →
      (∀ x y : A, χ (x - y) = χ x - χ y) →
      (∀ (r : R) (x : A), χ (r • x) = r * χ x) →
      χ b = h → χ (a * b) = -1 →
      χ (a * (b - h • 1) * (a - h • 1) * b) = -1 - h ^ 2) ∧
    (∀ {q qi : R}, q * qi = 1 →
      let g0 := QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi
      let g1 := QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi
      let w := g0 * (g1 - (q - qi) • 1) * (g0 - (q - qi) • 1) * g1
      HeckeH3Rel (q - qi) g0 g1 ∧
      w ![1, 0] 0 + w ![0, 1] 1 = -1 - (q - qi) ^ 2 ∧
      -1 - (q - qi) ^ 2 = 2 - (q ^ 2 + 1 + qi ^ 2)) := by
  refine ⟨selfPairing_mirror H τ z hcyc hsub hsmul h1 ha hmarkov,
    fun χ hc hs hsm hb hab => chi21_selfPairing_mirror H χ hc hs hsm hb hab,
    fun {q qi} hq => ?_⟩
  refine ⟨⟨?_, ?_, QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen_braid q qi⟩, ?_, ?_⟩
  · rw [QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0_quad, hq, one_smul]
  · rw [QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1_quad, hq, one_smul]
  · have happ : ∀ (v : Fin 2 → R),
        ((QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi *
          (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi - (q - qi) • 1) *
          (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi - (q - qi) • 1) *
          QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi) v) =
        QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi
          (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi
            (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi
              (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi v) -
              (q - qi) • QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi v) -
            (q - qi) • (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0 q qi
              (QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi v) -
              (q - qi) • QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1 q qi v)) := fun _ => rfl
    rw [happ ![1, 0], happ ![0, 1]]
    simp [QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen0_apply,
      QOU.HeckeTemperleyLieb.BurauTwoBlockEnd.gen1_apply]
    linear_combination (-qi ^ 2 + qi * q - q ^ 2 - 1) * hq
  · linear_combination 2 * hq

end QOU.BraidKnot.MirrorSelfPairing
