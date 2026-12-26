/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.JointVolumeForm

/-!
# Split-Levi Pointed Line-Object Braiding & Joint 5D Volume Form (`[CommRing R]`)

Pure commutative-ring (`[CommRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`, zero `Matrix`, zero `sorry`)
formalization of the Sector Architecture + Attack A1 joint volume-form results:

1. **§1 Pointed Line-Object Quadratic-Form Braiding (`PointedQuadraticForm`):**
   Models the Joyal–Street abelian quadratic form `q : G → Rˣ` and symmetric bicharacter
   `b(g, h) = q(g + h) q(g)⁻¹ q(h)⁻¹` classifying braidings on an invertible line object
   `L = Λ²V` (generating `G = ℤ`). Proves `q(0) = 1`, `b(0, h) = 1`, symmetry `b(g, h) = b(h, g)`,
   diagonal double-braiding `b(g, g) = q(g)²`, quadratic doubling `q(g + g) = q(g)⁴`, and the
   **Transparent-`L` vs Braided-`L` bifurcation**: `b(1, 1) = 1 ↔ q(1)² = 1`.

2. **§2 Separate Volume Forms (`#18831`) vs Joint 5D Volume Form `Λ⁵(V ⊕ W*) ≅ 𝟙`:**
   For additive diagonal weak charges `(v₀, v₁)` on `V` and uniform colour charge `w` on `W`
   (`-w` on `W*`), with quarks `u = v₀ - w`, `d = v₁ - w`, proton `p = 2u + d`, neutron
   `n = u + 2d`:
   - `separate_forms_obstruction`: requiring BOTH `Λ²V ≅ 𝟙` (`v₀ + v₁ = 0`) and `Λ³W ≅ 𝟙`
     (`3 * w = 0`) forces `p = v₀`, `n = -v₀`, and `n = 0 → p = 0 ∧ v₀ = 0 ∧ v₁ = 0`.
   - `joint_form_hypercharge_ratio`: requiring only the single 5D form `Λ⁵(V ⊕ W*) ≅ 𝟙`
     (`(v₀ + v₁) - 3 * w = 0`, i.e. `Λ²V = L ≅ Λ³W`) uniquely fixes the cleared hypercharge
     ratio `v₀ + v₁ = 3 * w` (`Y(W) : Y(V) = 2 : 3`, `Y(W*) : Y(V) = -2 : 3`), gives `p = v₀`
     and `n = v₁`, and under a neutral neutron (`n = 0`) yields:
     - exact cleared Standard Model quark charges `3 * u = 2 * p`, `3 * d = -p`,
     - lepton doublet `L_L = V ⊗ L*` (`ν = v₀ - 3w`, `e = v₁ - 3w`) automatically satisfying
       `ν = 0`, `p + e = 0`, and mixed `SU(2)² × U(1)` anomaly cancellation
       `3 * (u + d) + (ν + e) = 0`.

3. **§3 1-Loop `γW` Box `R_ξ` Cancellation & Sirlin Coefficient `c_{γW} = 4` vs `3`:**
   Proves over any `[CommRing R]` that the cleared 1-loop photonic `R_ξ` UV-log coefficient
   `twoGammaAmp` is identically `ξ`-independent whenever `Qu - Qd = Qν - Qe`, evaluates to `8`
   (rate coefficient `c_{γW} = 4`) under the joint 5D form (`3 * Qu = 2`), and drops to `6`
   (rate coefficient `c_{γW} = 3`) under two separate volume forms (`3 * w = 0`).
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.SplitLeviPointedLine

section PointedLineBraiding

variable {R : Type*} [CommRing R] {G : Type*} [AddCommGroup G]

/-- Joyal–Street quadratic form `q : G → Rˣ` with associated bicharacter `b : G → G → Rˣ`
classifying symmetric/braided structures on pointed invertible line objects `L^g` over `[CommRing R]`. -/
structure PointedQuadraticForm (R : Type*) [CommRing R] (G : Type*) [AddCommGroup G] where
  /-- Self-braiding scalar `c_{L^g, L^g} ∈ Rˣ`. -/
  q : G → Rˣ
  /-- Invariance under dualization `q(-g) = q(g)`. -/
  q_neg : ∀ g, q (-g) = q g
  /-- Double-braiding bicharacter `b(g, h) = c_{L^h, L^g} ∘ c_{L^g, L^h}`. -/
  b : G → G → Rˣ
  /-- Defining coboundary relation `b(g, h) = q(g + h) q(g)⁻¹ q(h)⁻¹`. -/
  b_def : ∀ g h, b g h = q (g + h) * (q g)⁻¹ * (q h)⁻¹
  /-- Left multiplicativity of the bicharacter. -/
  b_add_left : ∀ g₁ g₂ h, b (g₁ + g₂) h = b g₁ h * b g₂ h

theorem b_zero_left (Q : PointedQuadraticForm R G) (h : G) : Q.b 0 h = 1 := by
  have h1 := Q.b_add_left 0 0 h
  rw [zero_add] at h1
  have h2 := congrArg (fun x => x * (Q.b 0 h)⁻¹) h1
  simp [mul_assoc] at h2
  exact h2.symm

theorem q_zero (Q : PointedQuadraticForm R G) : Q.q 0 = 1 := by
  have h1 := Q.b_def 0 0
  rw [zero_add, b_zero_left] at h1
  simp at h1
  exact h1

theorem b_symm (Q : PointedQuadraticForm R G) (g h : G) : Q.b g h = Q.b h g := by
  rw [Q.b_def, Q.b_def, add_comm g h, mul_assoc (Q.q (h + g)), mul_comm (Q.q g)⁻¹, ← mul_assoc]

theorem b_add_right (Q : PointedQuadraticForm R G) (g h₁ h₂ : G) :
    Q.b g (h₁ + h₂) = Q.b g h₁ * Q.b g h₂ := by
  rw [b_symm, Q.b_add_left, b_symm _ h₁ g, b_symm _ h₂ g]

theorem b_neg_left (Q : PointedQuadraticForm R G) (g h : G) :
    Q.b (-g) h = (Q.b g h)⁻¹ := by
  have h1 := Q.b_add_left g (-g) h
  rw [add_neg_cancel, b_zero_left] at h1
  have h2 := congrArg (fun x => (Q.b g h)⁻¹ * x) h1
  simp [← mul_assoc] at h2
  exact h2.symm

theorem b_self_eq_sq (Q : PointedQuadraticForm R G) (g : G) :
    Q.b g g = Q.q g * Q.q g := by
  have hneg := Q.b_def (-g) g
  rw [neg_add_cancel, q_zero, Q.q_neg, one_mul, b_neg_left] at hneg
  have hinv := congrArg Inv.inv hneg
  simp [mul_inv_rev] at hinv
  exact hinv

theorem q_double_eq_pow_four (Q : PointedQuadraticForm R G) (g : G) :
    Q.q (g + g) = Q.q g ^ 4 := by
  have h1 := Q.b_def g g
  rw [b_self_eq_sq] at h1
  have h2 := congrArg (fun x => x * Q.q g * Q.q g) h1
  simp only [mul_assoc, inv_mul_cancel_left] at h2
  calc
    Q.q (g + g) = Q.q (g + g) * ((Q.q g)⁻¹ * ((Q.q g)⁻¹ * (Q.q g * Q.q g))) := by
      simp [← mul_assoc]
    _ = Q.q g * (Q.q g * (Q.q g * Q.q g)) := by
      simpa [mul_assoc] using h2.symm
    _ = Q.q g ^ 4 := by
      rw [pow_succ, pow_succ, pow_succ, pow_one]
      simp [mul_assoc]

/-- **Transparent-`L` vs Braided-`L` bifurcation:** an invertible line object `L` (represented by
`g : G`) has trivial self-double-braiding (`b(g, g) = 1`) if and only if `q(g)² = 1`. -/
theorem transparent_self_iff_sq_eq_one (Q : PointedQuadraticForm R G) (g : G) :
    Q.b g g = 1 ↔ Q.q g ^ 2 = 1 := by
  rw [b_self_eq_sq, pow_two]

end PointedLineBraiding

section VolumeFormsAndHypercharge

variable {R : Type*} [CommRing R]

/-- **Two separate volume forms (`#18831` obstruction over any `[CommRing R]`):**
preserving both `Λ²V ≅ 𝟙` (`v₀ + v₁ = 0`) and `Λ³W ≅ 𝟙` (`3 * w = 0`) forces `p = v₀`, `n = -v₀`,
and makes a neutral neutron (`n = 0`) kill every weak and nucleon charge. -/
theorem separate_forms_obstruction (v₀ v₁ w : R)
    (hV : v₀ + v₁ = 0) (hW : 3 * w = 0) :
    let u := v₀ - w
    let d := v₁ - w
    let p := 2 * u + d
    let n := u + 2 * d
    p = v₀ ∧ n = -v₀ ∧ p + n = 0 ∧ (n = 0 → v₀ = 0 ∧ v₁ = 0 ∧ p = 0) := by
  dsimp only
  refine ⟨by linear_combination hV - hW, by linear_combination 2 * hV - hW,
    by linear_combination 3 * hV - 2 * hW, ?_⟩
  intro hn
  have hv0 : v₀ = 0 := by linear_combination -hn + 2 * hV - hW
  have hv1 : v₁ = 0 := by linear_combination hV - hv0
  have hp : 2 * (v₀ - w) + (v₁ - w) = 0 := by linear_combination hV - hW + hv0
  exact ⟨hv0, hv1, hp⟩

/-- **Single joint 5D volume form `Λ⁵(V ⊕ W*) ≅ 𝟙` fixes the hypercharge ratio `v₀ + v₁ = 3 * w`**
(i.e. `Y(W) : Y(V) = 2 : 3` and `Y(W*) : Y(V) = -2 : 3`), simplifies `p = v₀` and `n = v₁`, and
under a neutral neutron (`v₁ = 0`) derives cleared SM quark charges, neutral neutrino, proton–electron
charge neutrality, and mixed `SU(2)² × U(1)` anomaly cancellation over ANY `[CommRing R]`. -/
theorem joint_form_hypercharge_ratio (v₀ v₁ w : R)
    (hJoint : (v₀ + v₁) - 3 * w = 0) :
    let u := v₀ - w
    let d := v₁ - w
    let p := 2 * u + d
    let n := u + 2 * d
    let ν := v₀ - 3 * w
    let e := v₁ - 3 * w
    v₀ + v₁ = 3 * w
      ∧ p = v₀
      ∧ n = v₁
      ∧ 3 * (u + d) + (ν + e) = 0
      ∧ (n = 0 →
          p = 3 * w
            ∧ 3 * u = 2 * p
            ∧ 3 * d = -p
            ∧ ν = 0
            ∧ p + e = 0) := by
  dsimp only
  have hrat : v₀ + v₁ = 3 * w := by linear_combination hJoint
  have hp : 2 * (v₀ - w) + (v₁ - w) = v₀ := by linear_combination hJoint
  have hn : (v₀ - w) + 2 * (v₁ - w) = v₁ := by linear_combination hJoint
  have hanom : 3 * ((v₀ - w) + (v₁ - w)) + ((v₀ - 3 * w) + (v₁ - 3 * w)) = 0 := by
    linear_combination 4 * hJoint
  refine ⟨hrat, hp, hn, hanom, ?_⟩
  intro hneut
  have hv1 : v₁ = 0 := by linear_combination hneut - hJoint
  have hv0 : v₀ = 3 * w := by linear_combination hJoint - hv1
  refine ⟨by linear_combination hp + hv0,
    by linear_combination -2 * hp + hv0,
    by linear_combination hp + 3 * hv1 + hv0,
    by linear_combination hv0,
    by linear_combination 2 * hJoint⟩

/-- Cleared 1-loop photonic `R_ξ` UV-log amplitude coefficient `2 · γ_amp` across wavefunction
renormalization (4 legs), two vertices (Ward `Z₁ = Z₂`), two uncrossed boxes, and two crossed boxes. -/
def twoGammaAmp (ξ Qu Qd Qe Qν : R) : R :=
  -ξ * (Qu ^ 2 + Qd ^ 2 + Qe ^ 2 + Qν ^ 2)
  + 2 * ξ * (Qu * Qd + Qe * Qν)
  - 2 * (3 + ξ) * (Qu * Qe + Qd * Qν)
  + 2 * ξ * (Qu * Qν + Qd * Qe)

/-- **Exact `R_ξ` gauge invariance:** electric charge conservation `Qu - Qd = Qν - Qe` at the
charged-current weak vertex kills the gauge parameter `ξ` identically over any `[CommRing R]`. -/
theorem twoGammaAmp_xi_independent (ξ Qu Qd Qe Qν : R)
    (hQ : Qu - Qd = Qν - Qe) :
    twoGammaAmp ξ Qu Qd Qe Qν = -6 * (Qu * Qe + Qd * Qν) := by
  unfold twoGammaAmp
  have hsq : ((Qu - Qd) - (Qν - Qe)) ^ 2 = 0 := by
    rw [hQ, sub_self]
    ring
  linear_combination -ξ * hsq

/-- **Single joint 5D volume form lifts the 1-loop `γW` rate coefficient from `3` to `4`:**
setting `p = 1` (`3 * w = 1`, `v₁ = 0`, `v₀ = 1`) with `Qν = 0`, `Qe = -1` gives
`3 * (2 * twoGammaAmp) = 24` (rate coefficient `c_{γW} = 4`, cleared of fractions), whereas two
separate volume forms (`Qu + Qd = 0` with `Qu - Qd = 1`) yield `2 * twoGammaAmp = 6`
(rate coefficient `c_{γW} = 3`). -/
theorem gammaW_sirlin_four_under_joint_form (ξ v₀ v₁ w : R)
    (hJoint : (v₀ + v₁) - 3 * w = 0) (hneut : v₁ = 0) (hp : v₀ = 1) :
    3 * (2 * twoGammaAmp ξ (v₀ - w) (v₁ - w) (-1) 0) = 24 := by
  have hQ : (v₀ - w) - (v₁ - w) = (0 : R) - (-1) := by
    linear_combination hp - hneut
  rw [twoGammaAmp_xi_independent ξ _ _ _ _ hQ]
  linear_combination 12 * hJoint + 24 * hp - 12 * hneut

theorem gammaW_sirlin_three_under_separate_forms (ξ Qu Qd : R)
    (hsep : Qu + Qd = 0) (hQ : Qu - Qd = 1) :
    2 * twoGammaAmp ξ Qu Qd (-1) 0 = 6 := by
  have hQ' : Qu - Qd = (0 : R) - (-1) := by linear_combination hQ
  rw [twoGammaAmp_xi_independent ξ _ _ _ _ hQ']
  linear_combination 6 * hsep + 6 * hQ

/-- Compatibility bridge with `QOU.EightfoldWay.JointVolumeForm.nucleon_joint`:
putting `v₀ = h + 3y`, `v₁ = -h + 3y`, `w = 2y` satisfies the joint 5D volume-form equation
identically and recovers `nucleon_joint`. -/
theorem joint_form_of_nucleon_joint (h y : R) :
    ((h + 3 * y) + (-h + 3 * y)) - 3 * (2 * y) = 0
      ∧ (-h + 3 * y = 0 → h + 3 * y = 6 * y) := by
  exact ⟨by ring, (QOU.EightfoldWay.JointVolumeForm.nucleon_joint h y).2.2.2⟩

end VolumeFormsAndHypercharge

end QOU.EightfoldWay.SplitLeviPointedLine
