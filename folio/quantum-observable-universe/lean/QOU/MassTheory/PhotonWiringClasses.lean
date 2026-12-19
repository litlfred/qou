/-
  The four wirings of the photon's chiral vertex, and their symmetries.

  The photon is `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`. Its chiral vertex
  `σ₀σ₁⁻¹` can be wired in four ways:

      A = σ₀σ₁⁻¹,   B = σ₁σ₀⁻¹,   C = σ₀⁻¹σ₁,   D = σ₁⁻¹σ₀.

  This file proves, in the braid group `B₃` and in any group satisfying the
  braid relation:

  1. **One class.** `A`, `B`, `C`, `D` are pairwise conjugate. `D` and `C` are
     cyclic rotations of `A` and `B`; `B` is `A` conjugated by `Δ = σ₀σ₁σ₀`.
  2. **Klein-four action.** The flip `σ₀ ↔ σ₁`, the mirror `σᵢ ↦ σᵢ⁻¹`, and
     word reversal act on `{A, B, C, D}` as the three non-identity elements of
     `ℤ/2 × ℤ/2`, each moving every wiring (simply transitive action).
  3. **Quadrants.** The four sign choices `σ₀^{±1}σ₁^{±1}` fall into three
     conjugacy classes in `B₃`: `{σ₀σ₁⁻¹, σ₀⁻¹σ₁}`, `{σ₀σ₁}`, `{σ₀⁻¹σ₁⁻¹}`,
     separated by the exponent-sum homomorphism `B₃ → ℤ`. The mirror swaps
     the two same-sign classes and fixes the mixed-sign class. So the mirror
     does not fix the class of `σ₀`.
  4. **`S₃` cycle types.** Under `B₃ → S₃` the photon's words `1`, `σ₀`, `σ₁`,
     `σ₀σ₁⁻¹` have cycle types `1³`, `21`, `21`, `3`: one term in each of the
     three conjugacy classes of `S₃`.
  5. **Hecke level.** The mirror sends a Hecke pair `(σ₀, σ₁)` with parameter
     `h = q − q⁻¹` to the pair `(σ₀⁻¹, σ₁⁻¹)` with parameter `−h` (that is,
     `q ↦ q⁻¹`), and sends the vertex `σ₀σ₁⁻¹` to `σ₀⁻¹σ₁`. Flip and reversal
     leave every cyclic trace unchanged
     (`PhotonTraceLemmas.trace_flip`, `PhotonTraceLemmas.trace_reverse`).

  No measured value enters. Sorry-free.
-/
import QOU.MassTheory.PhotonTraceLemmas
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.Group.Conj

namespace QOU.Mass.PhotonWiringClasses

/-! ### 1. The four wirings in a group with the braid relation -/

section Wirings

variable {G : Type*} [Group G]

/-- `A = σ₀σ₁⁻¹`, the photon's vertex. -/
def wA (a b : G) : G := a * b⁻¹
/-- `B = σ₁σ₀⁻¹`. -/
def wB (a b : G) : G := b * a⁻¹
/-- `C = σ₀⁻¹σ₁`. -/
def wC (a b : G) : G := a⁻¹ * b
/-- `D = σ₁⁻¹σ₀`. -/
def wD (a b : G) : G := b⁻¹ * a

/-- `D` is a cyclic rotation of `A`. -/
theorem isConj_wA_wD (a b : G) : IsConj (wA a b) (wD a b) := by
  refine isConj_iff.2 ⟨b⁻¹, ?_⟩
  simp [wA, wD, mul_assoc]

/-- `C` is a cyclic rotation of `B`. -/
theorem isConj_wB_wC (a b : G) : IsConj (wB a b) (wC a b) := by
  refine isConj_iff.2 ⟨a⁻¹, ?_⟩
  simp [wB, wC, mul_assoc]

/-- `Δ = σ₀σ₁σ₀` swaps the generators by conjugation. -/
theorem delta_conj_a {a b : G} (hbr : a * b * a = b * a * b) :
    (a * b * a) * a * (a * b * a)⁻¹ = b := by
  rw [mul_inv_eq_iff_eq_mul, show b * (a * b * a) = (b * a * b) * a by group, ← hbr]

theorem delta_conj_b {a b : G} (hbr : a * b * a = b * a * b) :
    (a * b * a) * b * (a * b * a)⁻¹ = a := by
  rw [mul_inv_eq_iff_eq_mul, show a * b * a * b = a * (b * a * b) by group, ← hbr]

/-- `B` is `A` conjugated by `Δ` (the flip is inner). -/
theorem isConj_wA_wB {a b : G} (hbr : a * b * a = b * a * b) :
    IsConj (wA a b) (wB a b) := by
  refine isConj_iff.2 ⟨a * b * a, ?_⟩
  have h1 := delta_conj_a hbr
  have h2 := delta_conj_b hbr
  set d := a * b * a
  calc d * wA a b * d⁻¹ = (d * a * d⁻¹) * (d * b * d⁻¹)⁻¹ := by
        simp [wA, mul_assoc]
    _ = wB a b := by rw [h1, h2]; rfl

/-- **One class.** All four wirings are pairwise conjugate. -/
theorem wirings_isConj {a b : G} (hbr : a * b * a = b * a * b) :
    IsConj (wA a b) (wB a b) ∧ IsConj (wA a b) (wC a b) ∧ IsConj (wA a b) (wD a b) :=
  ⟨isConj_wA_wB hbr, (isConj_wA_wB hbr).trans (isConj_wB_wC a b), isConj_wA_wD a b⟩

/-! ### 2. The Klein-four action -/

variable {H : Type*} [Group H]

/-- **Flip** (any hom with `σ₀ ↦ σ₁`, `σ₁ ↦ σ₀`): `A ↔ B`, `C ↔ D`. -/
theorem flip_wirings (f : G →* H) {a b : G} {a' b' : H} (ha : f a = b') (hb : f b = a') :
    f (wA a b) = wB a' b' ∧ f (wC a b) = wD a' b' := by
  simp [wA, wB, wC, wD, ha, hb]

/-- **Mirror** (any hom with `σᵢ ↦ σᵢ⁻¹`): `A ↔ C`, `B ↔ D`. -/
theorem mirror_wirings (f : G →* H) {a b : G} {a' b' : H} (ha : f a = a'⁻¹) (hb : f b = b'⁻¹) :
    f (wA a b) = wC a' b' ∧ f (wB a b) = wD a' b' := by
  simp [wA, wB, wC, wD, ha, hb]

/-- **Reverse** (any anti-hom, i.e. hom into `Hᵐᵒᵖ`, fixing the generators):
    `A ↔ D`, `B ↔ C`. -/
theorem reverse_wirings (f : G →* Hᵐᵒᵖ) {a b : G} {a' b' : H}
    (ha : f a = MulOpposite.op a') (hb : f b = MulOpposite.op b') :
    f (wA a b) = MulOpposite.op (wD a' b') ∧ f (wB a b) = MulOpposite.op (wC a' b') := by
  simp [wA, wB, wC, wD, ha, hb]

end Wirings

/-! ### 3. The braid group `B₃` -/

/-- The braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` as a relator in `F(σ₀, σ₁)`. -/
def braidRel : FreeGroup (Fin 2) :=
  FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
    (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹

/-- The braid group on three strands. -/
abbrev B3 : Type := PresentedGroup ({braidRel} : Set (FreeGroup (Fin 2)))

/-- `σ₀`. -/
def s0 : B3 := PresentedGroup.of 0
/-- `σ₁`. -/
def s1 : B3 := PresentedGroup.of 1

theorem braid_B3 : s0 * s1 * s0 = s1 * s0 * s1 := by
  have h : (PresentedGroup.mk _ braidRel : B3) = 1 :=
    (QuotientGroup.eq_one_iff _).2 (Subgroup.subset_normalClosure rfl)
  simp only [braidRel, map_mul, map_inv, PresentedGroup.mk] at h
  exact mul_inv_eq_one.1 h

/-- Lift a pair satisfying the braid relation to a hom out of `B₃`. -/
def B3.lift {H : Type*} [Group H] (x y : H) (hxy : x * y * x = y * x * y) : B3 →* H :=
  PresentedGroup.toGroup (f := ![x, y]) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp [braidRel, hxy]
    group)

@[simp] theorem B3.lift_s0 {H : Type*} [Group H] (x y : H) (hxy) :
    B3.lift x y hxy s0 = x := by simp [B3.lift, s0]
@[simp] theorem B3.lift_s1 {H : Type*} [Group H] (x y : H) (hxy) :
    B3.lift x y hxy s1 = y := by simp [B3.lift, s1]

/-- The exponent-sum homomorphism `B₃ → ℤ`. -/
def expSum : B3 →* Multiplicative ℤ :=
  B3.lift (Multiplicative.ofAdd 1) (Multiplicative.ofAdd 1) (by rfl)

@[simp] theorem expSum_s0 : expSum s0 = Multiplicative.ofAdd 1 := by simp [expSum]
@[simp] theorem expSum_s1 : expSum s1 = Multiplicative.ofAdd 1 := by simp [expSum]

/-- Conjugate braids have the same exponent sum. -/
theorem expSum_eq_of_isConj {x y : B3} (h : IsConj x y) : expSum x = expSum y := by
  obtain ⟨c, rfl⟩ := isConj_iff.1 h
  simp [mul_comm]

/-- The photon's four wirings in `B₃` are one conjugacy class. -/
theorem B3_wirings_isConj :
    IsConj (wA s0 s1) (wB s0 s1) ∧ IsConj (wA s0 s1) (wC s0 s1) ∧
      IsConj (wA s0 s1) (wD s0 s1) :=
  wirings_isConj braid_B3

/-- **Quadrants, three classes.** Quadrant I `σ₀σ₁` is not conjugate to the
    mixed-sign quadrants II/IV, quadrant III `σ₀⁻¹σ₁⁻¹` is not either, and
    I is not conjugate to III. -/
theorem quadrants_three_classes :
    ¬ IsConj (s0 * s1) (wA s0 s1) ∧ ¬ IsConj (s0⁻¹ * s1⁻¹) (wA s0 s1) ∧
      ¬ IsConj (s0 * s1) (s0⁻¹ * s1⁻¹) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;>
  · have := expSum_eq_of_isConj h
    simp [wA] at this
    exact absurd (congrArg Multiplicative.toAdd this) (by decide)

/-- **The mirror moves `σ₀` out of its class**: `σ₀` and `σ₀⁻¹` are not
    conjugate. So the photon is not mirror-symmetric as a whole; only its
    vertex class is. -/
theorem not_isConj_s0_inv : ¬ IsConj s0 s0⁻¹ := by
  intro h
  have := congrArg Multiplicative.toAdd (expSum_eq_of_isConj h)
  simp at this

/-- **Closing the sign choice.** A two-letter vertex `σ₀^ε₀ σ₁^ε₁` with
    `ε₀, ε₁ = ±1` (in fact for any integer exponents) has exponent sum zero
    (writhe-neutral) exactly when `ε₀ = −ε₁`; for signs, when they are mixed, i.e. it is quadrant II `σ₀⁻¹σ₁` or quadrant IV `σ₀σ₁⁻¹`. -/
theorem quadrant_neutral_iff (e₀ e₁ : ℤ) :
    expSum (s0 ^ e₀ * s1 ^ e₁) = 1 ↔ e₀ = -e₁ := by
  have : expSum (s0 ^ e₀ * s1 ^ e₁) = Multiplicative.ofAdd (e₀ + e₁) := by
    simp only [map_mul, map_zpow, expSum_s0, expSum_s1]
    apply Multiplicative.toAdd.injective
    simp [toAdd_zpow]
  rw [this, ← ofAdd_zero, Multiplicative.ofAdd.injective.eq_iff]
  omega

/-- The two allowed (mixed-sign) quadrants are one conjugacy class: quadrant II
    `σ₀⁻¹σ₁` is conjugate to quadrant IV `σ₀σ₁⁻¹`. So once the vertex is
    writhe-neutral, the remaining II-versus-IV choice is a gauge. -/
theorem allowed_quadrants_isConj : IsConj (wA s0 s1) (wC s0 s1) :=
  B3_wirings_isConj.2.1

/-- The mirror automorphism `σᵢ ↦ σᵢ⁻¹` of `B₃`. -/
def mirror : B3 →* B3 :=
  B3.lift s0⁻¹ s1⁻¹ (by
    rw [← mul_inv_rev, ← mul_inv_rev, ← mul_inv_rev, ← mul_inv_rev, ← mul_assoc,
      ← mul_assoc, braid_B3])

/-- The mirror fixes the vertex class: `mirror (σ₀σ₁⁻¹) = σ₀⁻¹σ₁`, which is
    conjugate to `σ₀σ₁⁻¹`. -/
theorem mirror_fixes_vertex_class :
    mirror (wA s0 s1) = wC s0 s1 ∧ IsConj (wA s0 s1) (mirror (wA s0 s1)) := by
  have hm : mirror (wA s0 s1) = wC s0 s1 := by simp [mirror, wA, wC]
  exact ⟨hm, hm ▸ B3_wirings_isConj.2.1⟩

/-! ### 4. Cycle types in `S₃` -/

/-- `σ₀ ↦ (0 1)`, `σ₁ ↦ (1 2)`. -/
def toS3 : B3 →* Equiv.Perm (Fin 3) :=
  B3.lift (Equiv.swap 0 1) (Equiv.swap 1 2) (by decide)

/-- The photon's four words land in the three conjugacy classes of `S₃`:
    `1 ↦ 1³`, `σ₀, σ₁ ↦ 21`, `σ₀σ₁⁻¹ ↦ 3`. -/
theorem photon_words_cycleTypes :
    (toS3 1).cycleType = 0 ∧ (toS3 s0).cycleType = {2} ∧
      (toS3 s1).cycleType = {2} ∧ (toS3 (wA s0 s1)).cycleType = {3} := by
  simp only [toS3, map_one, B3.lift_s0, B3.lift_s1, wA, map_mul, map_inv]
  refine ⟨by simp, by decide, by decide, by decide⟩

/-! ### 5. Hecke level: the mirror is `h ↦ −h` -/

section Hecke

open QOU.Mass.BorromeanPhotonFactorisation QOU.Mass.PhotonTraceLemmas

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- The inverses `σᵢ⁻¹ = σᵢ − h` satisfy the Hecke relations with parameter
    `−h` (`q ↦ q⁻¹`). -/
theorem HeckeH3Rel.mirror (H : HeckeH3Rel h a b) :
    HeckeH3Rel (-h) (a - h • (1 : A)) (b - h • 1) := by
  have ha1 : a * (a - h • 1) = 1 := mul_inv_a H
  have ha2 : (a - h • 1) * a = 1 := inv_mul_a H
  have hb1 : b * (b - h • 1) = 1 := H.mul_inv
  have hb2 : (b - h • 1) * b = 1 := H.inv_mul
  set a' := a - h • (1 : A)
  set b' := b - h • (1 : A)
  refine ⟨?_, ?_, ?_⟩
  · have : a' * a' = a' * (a - h • 1) := rfl
    rw [this, mul_sub, mul_smul_comm, mul_one, ha2, neg_smul]; simp [a']; abel
  · have : b' * b' = b' * (b - h • 1) := rfl
    rw [this, mul_sub, mul_smul_comm, mul_one, hb2, neg_smul]; simp [b']; abel
  · -- (a'b'a')·(aba) = 1 and (bab)·(b'a'b') = 1, with aba = bab.
    have hl : a' * b' * a' * (a * b * a) = 1 := by
      calc a' * b' * a' * (a * b * a) = a' * (b' * ((a' * a) * b)) * a := by
            simp only [mul_assoc]
        _ = 1 := by rw [ha2, one_mul, hb2, mul_one, ha2]
    have hr : b * a * b * (b' * a' * b') = 1 := by
      calc b * a * b * (b' * a' * b') = b * (a * ((b * b') * a')) * b' := by
            simp only [mul_assoc]
        _ = 1 := by rw [hb1, one_mul, ha1, mul_one, hb1]
    calc a' * b' * a' = a' * b' * a' * (b * a * b * (b' * a' * b')) := by rw [hr, mul_one]
      _ = (a' * b' * a' * (a * b * a)) * (b' * a' * b') := by
          rw [H.braid]; simp only [mul_assoc]
      _ = b' * a' * b' := by rw [hl, one_mul]

/-- The mirror of the vertex `σ₀σ₁⁻¹` (computed with parameter `−h` on the
    mirrored pair) is `σ₀⁻¹σ₁`, the wiring `C`. -/
theorem vertex_mirror :
    vertex (-h) (a - h • (1 : A)) (b - h • 1) = (a - h • 1) * b := by
  simp [vertex, neg_smul]

/-- The mirrored photon is the photon of the mirrored Hecke pair at `−h`:
    `γ(φ) ↦ 1 + φ₀σ₀⁻¹ + φ₁σ₁⁻¹ + φ₀₁σ₀⁻¹σ₁`. -/
theorem photon_mirror (φ₀ φ₁ φ₀₁ : R) :
    photonSwitched (-h) φ₀ φ₁ φ₀₁ (a - h • (1 : A)) (b - h • 1)
      = 1 + φ₀ • (a - h • 1) + φ₁ • (b - h • 1) + φ₀₁ • ((a - h • 1) * b) := by
  rw [photonSwitched, vertex_mirror]

end Hecke

end QOU.Mass.PhotonWiringClasses
