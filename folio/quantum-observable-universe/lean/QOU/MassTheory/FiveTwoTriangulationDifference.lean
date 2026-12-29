import QOU.MassTheory.FiveTwoTriangulationComparison
import QOU.MassTheory.PreBlochPrincipalPlace
import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Algebra.Polynomial.SpecificDegree
import Mathlib.RingTheory.AdjoinRoot

/-!
# The two `5₂` triangulation classes: their exact difference

Let `y³ − 2y² + 3y − 1 = 0` in a commutative ring `F`. The three-tetrahedron class `3[y]` and the
layered four-tetrahedron class `2[θ] + 2[ε]` of `S³ ∖ 5₂` satisfy

`2[θ] + 2[ε] = 3[y] + 2σ`, `σ = [y] + [1 − y]` (`layeredClass_eq_add`),

because `θ = 1 − y⁻¹`. The element `2σ` is killed by `3`, and it decides the comparison:

* if `x² − x + 1` has a root in `F`, then `2σ = 0` and the two classes are **equal**
  (`layeredClass_eq_fiveTwoClass`). This covers `ℂ`, and needs no other hypothesis on `F`.
* if `F` has a place with values in `ℤ/5`, then `2σ ≠ 0`, the two classes are **different**, and
  the difference has order `3` (`addOrderOf_difference`). The trace field
  `ℚ[y]/(y³ − 2y² + 3y − 1)` has one: in `ℤ[y]` the element `y − 2` divides `5` and generates the
  kernel of `y ↦ 2 ∈ ℤ/5` (`exists_traceField_place`, `five_two_comparison_statement`).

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
  ⟨IsUnit.of_mul_eq_one (a := _) (y ^ 2 - 2 * y + 3) (by linear_combination hy),
    IsUnit.of_mul_eq_one (a := _) (y ^ 2 - y + 2) (by linear_combination -hy),
    IsUnit.of_mul_eq_one (a := _) (y ^ 2 - 2 * y + 2) (by linear_combination (y - 1) * hy)⟩

/-- `2⟨y⟩ = 0`. -/
theorem two_smul_invSum_shape : (2 : ℕ) • invSum y = 0 := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  have e : (y ^ 2 - y + 1) * (y ^ 2 - 2 * y + 2) = 1 := by linear_combination (y - 1) * hy
  refine two_smul_invSum_of_aux (a := y ^ 2 - 2 * y + 2)
    (IsUnit.of_mul_eq_one (a := _) _ ((mul_comm _ _).trans e)) h0 ?_ h1 ?_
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
    refine ⟨IsUnit.of_mul_eq_one (a := _) (-y ^ 2 + y - 1) (by linear_combination (y - 1) * hy), ?_,
      h0, h1, IsUnit.of_mul_eq_one (a := _) (y - 1) (by linear_combination -hy)⟩
    rw [sub_sub_cancel]
    exact IsUnit.of_mul_eq_one (a := _) _ ((mul_comm _ _).trans hi)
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

omit [Nontrivial F] [DecidableEq F] in
/-- `y − ζ` is a unit for every root `ζ` of `x² − x + 1`, since `(y − ζ)(y − ζ⁻¹) = ε`. -/
theorem admissible_phi6 {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) : Admissible y ζ := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  have hz : ζ * (1 - ζ) = 1 := by linear_combination -hζ
  refine ⟨h0, h1, IsUnit.of_mul_eq_one (a := _) _ hz,
    IsUnit.of_mul_eq_one (a := _) _ ((mul_comm _ _).trans hz),
    isUnit_of_mul_isUnit_left (y := y - 1 + ζ) ?_⟩
  rwa [show (y - ζ) * (y - 1 + ζ) = y ^ 2 - y + 1 by linear_combination -hζ]

/-- **The two `5₂` classes are equal** over every commutative ring with a root of
`x² − x + 1`. -/
theorem layeredClass_eq_fiveTwoClass {ζ : F} (hζ : ζ ^ 2 - ζ + 1 = 0) :
    layeredClass (y ^ 2 - y + 1) = fiveTwoClass y := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  rw [layeredClass_eq_iff hy, reflSum_eq (admissible_phi6 hy hζ)]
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

/-- **The difference of the two `5₂` classes has order `3`** over every commutative ring with a
place whose residues lie in `ℤ/5`. -/
theorem addOrderOf_difference {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    (P : Place F (ZMod 5)) {y : F} (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    addOrderOf (layeredClass (y ^ 2 - y + 1) - fiveTwoClass y) = 3 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Fact (1 < 5) := ⟨by decide⟩
  refine addOrderOf_eq_prime ?_
    (sub_ne_zero.2 (layeredClass_ne_of_place hy P modFive (by decide)))
  rw [layeredClass_eq_add hy, add_sub_cancel_left]
  exact three_smul_two_smul_reflSum hy

section TraceField

/-- The cubic of the shape `y`, over `ℤ`. -/
noncomputable def shapeCubic : ℤ[X] := X ^ 3 - 2 * X ^ 2 + 3 * X - 1

theorem shapeCubic_monic : shapeCubic.Monic := by
  unfold shapeCubic; monicity!

theorem shapeCubic_natDegree : shapeCubic.natDegree = 3 := by
  unfold shapeCubic; compute_degree!

theorem shapeCubic_irreducible : Irreducible shapeCubic := by
  have key : ∀ a : ZMod 2, a ^ 3 - 2 * a ^ 2 + 3 * a - 1 ≠ 0 := by decide
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  refine shapeCubic_monic.irreducible_of_irreducible_map (Int.castRingHom (ZMod 2)) _ ?_
  have hd : (shapeCubic.map (Int.castRingHom (ZMod 2))).natDegree = 3 := by
    rw [shapeCubic_monic.natDegree_map, shapeCubic_natDegree]
  rw [(shapeCubic_monic.map _).irreducible_iff_roots_eq_zero_of_degree_le_three
    (by rw [hd]; norm_num) hd.le, Multiset.eq_zero_iff_forall_notMem]
  intro a ha
  have h := (mem_roots'.1 ha).2
  simp only [shapeCubic, IsRoot.def, Polynomial.map_sub, Polynomial.map_add, Polynomial.map_mul,
    Polynomial.map_pow, map_X, Polynomial.map_one, Polynomial.map_ofNat, eval_sub, eval_add,
    eval_mul, eval_pow, eval_X, eval_one, eval_ofNat] at h
  exact key a h

/-- The order `ℤ[y]` of the trace field. -/
abbrev ShapeOrder : Type := AdjoinRoot shapeCubic

instance : IsDomain ShapeOrder := AdjoinRoot.isDomain_of_prime shapeCubic_irreducible.prime

instance : IsNoetherianRing ShapeOrder := inferInstanceAs (IsNoetherianRing (_ ⧸ _))

instance : CharZero ShapeOrder := by
  refine charZero_of_injective_ringHom (f := AdjoinRoot.of shapeCubic)
    ((injective_iff_map_eq_zero _).2 fun n hn => ?_)
  by_contra h0
  refine shapeCubic_monic.not_dvd_of_natDegree_lt (C_ne_zero.2 h0) ?_ (AdjoinRoot.mk_eq_zero.1 hn)
  rw [natDegree_C, shapeCubic_natDegree]; norm_num

theorem shapeOrder_root : (AdjoinRoot.root shapeCubic) ^ 3 - 2 * (AdjoinRoot.root shapeCubic) ^ 2 +
    3 * (AdjoinRoot.root shapeCubic) - 1 = 0 := by
  have h : AdjoinRoot.mk shapeCubic shapeCubic = 0 := AdjoinRoot.mk_self
  have e : AdjoinRoot.mk shapeCubic shapeCubic = (AdjoinRoot.root shapeCubic) ^ 3 -
      2 * (AdjoinRoot.root shapeCubic) ^ 2 + 3 * (AdjoinRoot.root shapeCubic) - 1 := by
    conv_lhs => arg 2; rw [shapeCubic]
    simp only [map_sub, map_add, map_mul, map_pow, AdjoinRoot.mk_X, map_one, map_ofNat]
  rw [← e, h]

/-- Reduction `ℤ[y] → ℤ/5`, `y ↦ 2`. -/
noncomputable def shapeResidue : ShapeOrder →+* ZMod 5 :=
  AdjoinRoot.lift (Int.castRingHom (ZMod 5)) 2 (by
    simp only [shapeCubic, eval₂_sub, eval₂_add, eval₂_mul, eval₂_pow, eval₂_X, eval₂_one,
      eval₂_ofNat]
    decide)

/-- The kernel of the reduction is generated by `y − 2`, which divides `5`. -/
theorem shapeResidue_eq_zero_iff (a : ShapeOrder) :
    shapeResidue a = 0 ↔ AdjoinRoot.root shapeCubic - 2 ∣ a := by
  constructor
  · obtain ⟨g, rfl⟩ := AdjoinRoot.mk_surjective a
    intro h
    obtain ⟨q, hq⟩ := X_sub_C_dvd_sub_C_eval (a := (2 : ℤ)) (p := g)
    have h5 : (5 : ℤ) ∣ g.eval 2 := by
      refine (ZMod.intCast_zmod_eq_zero_iff_dvd _ 5).1 ?_
      rw [shapeResidue, AdjoinRoot.lift_mk] at h
      rw [← h, ← eq_intCast (Int.castRingHom (ZMod 5)), ← eval₂_at_apply]
      norm_num
    obtain ⟨m, hm⟩ := h5
    have e : g = (X - C 2) * q + C (5 * m) := by rw [← hq, hm]; ring
    rw [e, map_add, map_mul]
    refine dvd_add (Dvd.dvd.mul_right (by simp [map_ofNat]) _) ?_
    refine ⟨-(AdjoinRoot.root shapeCubic ^ 2 + 3) * AdjoinRoot.mk shapeCubic (C m), ?_⟩
    have e2 : AdjoinRoot.mk shapeCubic (C (5 * m)) = 5 * AdjoinRoot.mk shapeCubic (C m) := by
      rw [C_mul, map_mul]; congr 1
    rw [e2]
    linear_combination (AdjoinRoot.mk shapeCubic (C m)) * shapeOrder_root
  · rintro ⟨b, rfl⟩
    simp [shapeResidue, map_ofNat]

/-- The trace field `ℚ[y]/(y³ − 2y² + 3y − 1)` of `S³ ∖ 5₂`. -/
abbrev TraceField : Type := AdjoinRoot (X ^ 3 - 2 * X ^ 2 + 3 * X - 1 : ℚ[X])

theorem traceField_root :
    (AdjoinRoot.root _ : TraceField) ^ 3 - 2 * (AdjoinRoot.root _ : TraceField) ^ 2 +
      3 * (AdjoinRoot.root _ : TraceField) - 1 = 0 := by
  have h := AdjoinRoot.eval₂_root (X ^ 3 - 2 * X ^ 2 + 3 * X - 1 : ℚ[X])
  simpa [eval₂_sub, eval₂_add] using h

instance : Nontrivial TraceField := by
  refine AdjoinRoot.nontrivial _ (ne_of_gt ?_)
  rw [show (X ^ 3 - 2 * X ^ 2 + 3 * X - 1 : ℚ[X]).degree = 3 by compute_degree!]
  decide

/-- **The trace field has a place with values in `ℤ/5`**, at which `y` has residue `2`. -/
theorem exists_traceField_place : Nonempty (Place TraceField (ZMod 5)) := by
  have : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have : (RingHom.ker shapeResidue).IsPrime := RingHom.ker_isPrime _
  refine exists_place_of_charZero shapeResidue (fun a h => isUnit_iff_ne_zero.2 h)
    shapeResidue_eq_zero_iff fun K _ _ ι => ⟨AdjoinRoot.lift (algebraMap ℚ K)
      (ι (AdjoinRoot.root _)) ?_⟩
  have h := congrArg ι shapeOrder_root
  simpa [eval₂_sub, eval₂_add, map_ofNat] using h

end TraceField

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
    addOrderOf_difference exists_traceField_place.some traceField_root⟩

/-- Over `ℚ` the constant `[x] + [1 − x]` is not killed by `2`: the `2`-adic place has residue field
`ℤ/2`. So the vanishing over an algebraically closed field does not descend to `ℚ`. -/
theorem two_smul_reflSum_rat : (2 : ℕ) • reflSum (2 : ℚ) ≠ 0 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : (RingHom.ker (Int.castRingHom (ZMod 2))).IsPrime := RingHom.ker_isPrime _
  obtain ⟨P⟩ := exists_place_of_charZero (F := ℚ) (Int.castRingHom (ZMod 2))
    (fun a h => isUnit_iff_ne_zero.2 h) (π := 2)
    (fun a => ZMod.intCast_zmod_eq_zero_iff_dvd a 2) fun K _ _ _ => ⟨algebraMap ℚ K⟩
  exact two_smul_reflSum_ne P modTwo (by decide)
    (isUnit_iff_ne_zero.2 (by norm_num)) (isUnit_iff_ne_zero.2 (by norm_num))

end QOU.Archimedean.FiveTwoTriangulationDifference
