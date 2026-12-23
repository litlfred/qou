import QOU.MassTheory.FiveTwoTriangulationComparison
import QOU.MassTheory.PreBlochPlace
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.RingTheory.AdjoinRoot

/-!
# The two `5₂` triangulation classes: their exact difference

Let `y³ − 2y² + 3y − 1 = 0` in a commutative ring `F`. The three-tetrahedron class `3[y]` and the
layered four-tetrahedron class `2[θ] + 2[ε]` of `S³ ∖ 5₂` satisfy

`2[θ] + 2[ε] = 3[y] + 2σ`, `σ = [y] + [1 − y]` (`layeredClass_eq_add`),

because `θ = 1 − y⁻¹`. The element `2σ` is killed by `3`, and it decides the comparison:

* if `x² − x + 1` has a root in `F`, then `2σ = 0` and the two classes are **equal**
  (`layeredClass_eq_fiveTwoClass`). This covers `ℂ`, and needs no other hypothesis on `F`.
* if `F` maps to `ℚ₅`, then `2σ ≠ 0` and the two classes are **different**
  (`layeredClass_ne_of_padic`). The trace field `ℚ[y]/(y³ − 2y² + 3y − 1)` does, since `y = 2` is a
  simple root modulo `5`, and the difference has order exactly `3`
  (`addOrderOf_difference`, `five_two_comparison_statement`).

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [dupont-sah1982] Dupont, Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195.
-/

namespace QOU.Archimedean.FiveTwoTriangulationDifference

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.PreBlochSymmetry
  QOU.Archimedean.PreBlochPlace Polynomial

section General

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] {y : F}
  (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
include hy

omit [Nontrivial F] [DecidableEq F] in
theorem isUnit_shape : IsUnit y ∧ IsUnit (1 - y) ∧ IsUnit (y ^ 2 - y + 1) :=
  ⟨isUnit_of_mul_eq_one _ (y ^ 2 - 2 * y + 3) (by linear_combination hy),
    isUnit_of_mul_eq_one _ (y ^ 2 - y + 2) (by linear_combination -hy),
    isUnit_of_mul_eq_one _ (y ^ 2 - 2 * y + 2) (by linear_combination (y - 1) * hy)⟩

/-- `2⟨y⟩ = 0`. -/
theorem two_smul_invSum_shape : (2 : ℕ) • invSum y = 0 := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  have e : (y ^ 2 - y + 1) * (y ^ 2 - 2 * y + 2) = 1 := by linear_combination (y - 1) * hy
  refine two_smul_invSum_of_aux (a := y ^ 2 - 2 * y + 2)
    (isUnit_of_mul_eq_one _ _ ((mul_comm _ _).trans e)) h0 ?_ h1 ?_
  · rw [show 1 - (y ^ 2 - 2 * y + 2) = -((1 - y) * (1 - y)) by ring]
    exact (h1.mul h1).neg
  · rw [show 1 - (y ^ 2 - 2 * y + 2) * y = y by linear_combination -hy]
    exact h0

/-- **The exact difference**: `2[θ] + 2[ε] = 3[y] + 2([y] + [1 − y])`. -/
theorem layeredClass_eq_add :
    layeredClass (y ^ 2 - y + 1) = fiveTwoClass y + (2 : ℕ) • reflSum y := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  have hi : y * (y ^ 2 - 2 * y + 3) = 1 := by linear_combination hy
  have hθ : -((y ^ 2 - y + 1) + (y ^ 2 - y + 1) ^ 2) = 1 - (y ^ 2 - 2 * y + 3) := by
    linear_combination (-y) * hy
  have hadm : Admissible (1 - (y ^ 2 - 2 * y + 3)) y := by
    refine ⟨isUnit_of_mul_eq_one _ (-y ^ 2 + y - 1) (by linear_combination (y - 1) * hy), ?_,
      h0, h1, isUnit_of_mul_eq_one _ (y - 1) (by linear_combination -hy)⟩
    rw [sub_sub_cancel]
    exact isUnit_of_mul_eq_one _ _ ((mul_comm _ _).trans hi)
  have r1 := reflSum_eq hadm
  rw [reflSum_one_sub] at r1
  have r2 := two_smul_invSum_shape hy
  rw [invSum_eq hi] at r2
  have r3 := cls_eps_cube_eq_two_smul (eps_cubic hy)
  rw [eps_cube hy] at r3
  have r4 : fiveTwoClass y = (3 : ℕ) • cls y := by
    rw [fiveTwoClass_eq_six_smul hy, r3, smul_smul]; rfl
  rw [layeredClass_eq, hθ, r4, ← r1, reflSum]
  linear_combination (norm := module) -r3 - r2

/-- `6([y] + [1 − y]) = 0`. -/
theorem three_smul_two_smul_reflSum : (3 : ℕ) • (2 : ℕ) • reflSum y = 0 := by
  have h := three_smul_fiveTwoClass_eq hy
  rw [layeredClass_eq_add hy, smul_add, left_eq_add] at h
  exact_mod_cast h

/-- The two classes are equal exactly when `2([y] + [1 − y]) = 0`. -/
theorem layeredClass_eq_iff :
    layeredClass (y ^ 2 - y + 1) = fiveTwoClass y ↔ (2 : ℕ) • reflSum y = 0 := by
  rw [layeredClass_eq_add hy, add_eq_left]

/-- **The two `5₂` classes are equal** over every commutative ring with a root of
`x² − x + 1`. -/
theorem layeredClass_eq_fiveTwoClass {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) :
    layeredClass (y ^ 2 - y + 1) = fiveTwoClass y := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  have hz : ζ * (1 - ζ) = 1 := by linear_combination -hζ
  have hadm : Admissible y ζ := by
    refine ⟨h0, h1, isUnit_of_mul_eq_one _ _ hz,
      isUnit_of_mul_eq_one _ _ ((mul_comm _ _).trans hz),
      isUnit_of_mul_isUnit_left (y := y - 1 + ζ) ?_⟩
    rwa [show (y - ζ) * (y - 1 + ζ) = y ^ 2 - y + 1 by linear_combination -hζ]
  rw [layeredClass_eq_iff hy, reflSum_eq hadm]
  refine two_smul_reflSum_of_phi6 hζ h0 h1 (isUnit_of_mul_isUnit_left (y := 1 - y * (1 - ζ)) ?_)
  rwa [show (1 - y * ζ) * (1 - y * (1 - ζ)) = y ^ 2 - y + 1 by linear_combination (-y ^ 2) * hζ]

/-- A place with a five-term function that has `2s ≠ 0` separates the two classes. -/
theorem layeredClass_ne_of_place {k A : Type*} [CommRing k] [Nontrivial k] [AddCommGroup A]
    (P : Place F k) (G : FiveTermFunction k A) (hs : G.s + G.s ≠ 0) :
    layeredClass (y ^ 2 - y + 1) ≠ fiveTwoClass y := by
  obtain ⟨h0, h1, -⟩ := isUnit_shape hy
  rw [Ne, layeredClass_eq_iff hy]
  exact two_smul_reflSum_ne P G hs h0 h1

end General

/-- The place of `ℚ_p` given by `ℤ_p` and reduction modulo `p`. -/
noncomputable def padicPlace (p : ℕ) [Fact p.Prime] : Place ℚ_[p] (ZMod p) where
  O := PadicInt.subring p
  res := PadicInt.toZMod
  total {x y} h := by
    by_contra hc
    push_neg at hc
    obtain ⟨hx, hy⟩ := hc
    have hx' : 1 < ‖x‖ := not_le.1 hx
    have hy' : 1 < ‖y‖ := not_le.1 hy
    have := congrArg norm h
    rw [norm_mul, norm_one] at this
    nlinarith
  unit {x y} h hx hr := by
    let z : ℤ_[p] := ⟨x, hx⟩
    have hx2 : ‖x‖ = 1 := by
      by_contra hne
      have hlt : ‖z‖ < 1 := lt_of_le_of_ne (PadicInt.norm_le_one z) hne
      have : z ∈ RingHom.ker (PadicInt.toZMod (p := p)) := by
        rw [PadicInt.ker_toZMod, IsLocalRing.mem_maximalIdeal, PadicInt.mem_nonunits]
        exact hlt
      exact hr this
    have := congrArg norm h
    rw [norm_mul, norm_one, hx2, one_mul] at this
    exact this.le

instance fact_prime_five : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩

/-- **The two `5₂` classes are different** over every commutative ring that maps to `ℚ₅`. -/
theorem layeredClass_ne_of_padic {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    (σ : F →+* ℚ_[5]) {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    layeredClass (y ^ 2 - y + 1) ≠ fiveTwoClass y :=
  layeredClass_ne_of_place hy ((padicPlace 5).comap σ) modFive (by decide)

/-- `y³ − 2y² + 3y − 1` has a root in `ℚ₅`, congruent to `2`. -/
theorem exists_padic_root : ∃ y : ℚ_[5], y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 := by
  let f : ℤ[X] := X ^ 3 - 2 * X ^ 2 + 3 * X - 1
  have e1 : f.aeval (2 : ℤ_[5]) = 5 := by
    simp [f, map_ofNat]; norm_num
  have e2 : f.derivative.aeval (2 : ℤ_[5]) = ((7 : ℤ) : ℤ_[5]) := by
    simp [f, derivative_pow, map_ofNat]; norm_num
  have e3 : ‖((7 : ℤ) : ℤ_[5])‖ = 1 :=
    le_antisymm (PadicInt.norm_le_one _) (not_lt.1 fun h => by
      rw [PadicInt.norm_intCast_lt_one_iff] at h
      norm_num at h)
  have e4 : ‖(5 : ℤ_[5])‖ < 1 := by
    exact_mod_cast (PadicInt.norm_intCast_lt_one_iff (p := 5) (z := 5)).2 (by norm_num)
  obtain ⟨z, hz, -⟩ := hensels_lemma (F := f) (a := (2 : ℤ_[5])) (by
    rw [e1, e2, e3, one_pow]; exact e4)
  refine ⟨z, ?_⟩
  have h : z ^ 3 - 2 * z ^ 2 + 3 * z - 1 = 0 := by simpa [f, map_ofNat] using hz
  exact_mod_cast congrArg (PadicInt.Coe.ringHom (p := 5)) h

/-- The trace field `ℚ[y]/(y³ − 2y² + 3y − 1)` of `S³ ∖ 5₂`. -/
abbrev TraceField : Type := AdjoinRoot (X ^ 3 - 2 * X ^ 2 + 3 * X - 1 : ℚ[X])

theorem exists_traceField_hom : Nonempty (TraceField →+* ℚ_[5]) := by
  obtain ⟨y, hy⟩ := exists_padic_root
  exact ⟨AdjoinRoot.lift (algebraMap ℚ ℚ_[5]) y (by simpa [eval₂_sub, eval₂_add] using hy)⟩

instance : Nontrivial TraceField :=
  exists_traceField_hom.some.domain_nontrivial

theorem traceField_root :
    (AdjoinRoot.root _ : TraceField) ^ 3 - 2 * (AdjoinRoot.root _ : TraceField) ^ 2 +
      3 * (AdjoinRoot.root _ : TraceField) - 1 = 0 := by
  have h := AdjoinRoot.eval₂_root (X ^ 3 - 2 * X ^ 2 + 3 * X - 1 : ℚ[X])
  simpa [eval₂_sub, eval₂_add] using h

/-- **The difference of the two `5₂` classes has order `3`** over every commutative ring that maps
to `ℚ₅`. -/
theorem addOrderOf_difference {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    (σ : F →+* ℚ_[5]) {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    addOrderOf (layeredClass (y ^ 2 - y + 1) - fiveTwoClass y) = 3 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  refine addOrderOf_eq_prime ?_ (sub_ne_zero.2 (layeredClass_ne_of_padic σ hy))
  rw [layeredClass_eq_add hy, add_sub_cancel_left]
  exact three_smul_two_smul_reflSum hy

/-- **Comparison of the two `5₂` classes.** (1) They differ by `2([y] + [1 − y])`, which `3` kills.
(2) They are equal if `x² − x + 1` has a root in `F`. (3) Over the trace field they are different,
and the difference has order `3`. -/
theorem five_two_comparison_statement {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    [DecidableEq TraceField] {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    (layeredClass (y ^ 2 - y + 1) = fiveTwoClass y + (2 : ℕ) • (cls y + cls (1 - y)) ∧
      (3 : ℕ) • (2 : ℕ) • (cls y + cls (1 - y)) = 0) ∧
    (∀ ζ : F, ζ ^ 2 - ζ + 1 = 0 → layeredClass (y ^ 2 - y + 1) = fiveTwoClass y) ∧
    addOrderOf (layeredClass ((AdjoinRoot.root _ : TraceField) ^ 2 - AdjoinRoot.root _ + 1) -
      fiveTwoClass (AdjoinRoot.root _ : TraceField)) = 3 :=
  ⟨⟨layeredClass_eq_add hy, three_smul_two_smul_reflSum hy⟩,
    fun _ hζ => layeredClass_eq_fiveTwoClass hy hζ,
    addOrderOf_difference exists_traceField_hom.some traceField_root⟩

/-- Over `ℚ` the constant `[x] + [1 − x]` is not killed by `2`: the `2`-adic place has residue field
`ℤ/2`. So the vanishing over an algebraically closed field does not descend to `ℚ`. -/
theorem two_smul_reflSum_rat : (2 : ℕ) • reflSum (2 : ℚ) ≠ 0 :=
  two_smul_reflSum_ne ((padicPlace 2).comap (algebraMap ℚ ℚ_[2])) modTwo (by decide)
    (isUnit_iff_ne_zero.2 (by norm_num)) (isUnit_iff_ne_zero.2 (by norm_num))

end QOU.Archimedean.FiveTwoTriangulationDifference
