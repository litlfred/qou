import QOU.MassTheory.UniversalExtendedClass
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Data.ZMod.Basic

/-!
# The universal Bloch class of the figure-eight knot

The complete structure of the figure-eight complement has two tetrahedra with the gluing rows
`z₀ z₁ (1 − z₀)(1 − z₁) = 1` and `z₁ (1 − z₀) = 1`.

* `sol_iff`: over every commutative ring, a solution is one element `ζ` with `ζ² − ζ + 1 = 0`, and both
  shapes are `ζ`.
* `ringEquiv`: **the universal gluing ring is `ℤ[x]/(x² − x + 1)`**.
* `nzClass_eq`: the class of every solution is `2[ζ]`, so `fig8Class` over every ring is the image of
  the class over `ℤ[x]/(x² − x + 1)`.
* `extUniv_mem`: the universal extended class is in the extended Bloch group.
* `addOrderOf_gen_eq_zero`: over a ring that maps to `𝔽₃` there is no five-term relation, so each
  generator of the pre-Bloch group has infinite order. The ring `ℤ[x]/(x² − x + 1)` maps to `𝔽₃`
  (`x ↦ 2`), so a relation between triangulations needs a further unit, such as `3⁻¹`.

-- Ref: [thurston1980] Thurston, The geometry and topology of three-manifolds, Princeton notes, Ch. 4.
-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

namespace QOU.Archimedean.FigureEightUniversalClass

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.PreBlochRingHom
  QOU.Archimedean.UniversalGluingRing QOU.Core.ExtendedBlochRing Matrix Polynomial

noncomputable section

/-- The exponents of `z₀, z₁`. -/
def figA : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 0, 1]

/-- The exponents of `1 − z₀, 1 − z₁`. -/
def figB : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 1, 0]

theorem figAB_isSymm : (figA * figBᵀ).IsSymm := by
  unfold figA figB; decide

theorem det_figB : figB.det = -1 := by
  simp [figB, Matrix.det_fin_two]

variable {R : Type*} [CommRing R]

/-- The two rows, in `R`. -/
theorem sol_eqs (s : NZSolution R (Fin 2) figA figB) :
    (s.w 0 : R) * (1 - s.w 1) = 1 ∧ (s.w 1 : R) * (1 - s.w 0) = 1 := by
  have h0 := congrArg (Units.val) (s.rows 0)
  have h1 := congrArg (Units.val) (s.rows 1)
  simp only [Fin.prod_univ_two, figA, figB, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_fin_one, zpow_one, zpow_zero, one_mul, mul_one, Units.val_mul,
    Units.val_one, s.hw'] at h0 h1
  have h2 : (s.w 1 : R) * (1 - s.w 0) = 1 := by linear_combination h1
  exact ⟨by linear_combination h0 - (s.w 0 : R) * (1 - s.w 1) * h2, h2⟩

/-- Both shapes are equal. -/
theorem sol_eq (s : NZSolution R (Fin 2) figA figB) : (s.w 1 : R) = s.w 0 := by
  linear_combination (sol_eqs s).2 - (sol_eqs s).1

/-- The shape is a root of `x² − x + 1`. -/
theorem sol_root (s : NZSolution R (Fin 2) figA figB) : (s.w 0 : R) ^ 2 - s.w 0 + 1 = 0 := by
  have h := (sol_eqs s).1
  rw [sol_eq] at h
  linear_combination -h

/-- The unit `ζ`, with inverse `1 − ζ`. -/
def rootUnit {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : Rˣ :=
  ⟨ζ, 1 - ζ, by linear_combination -h, by linear_combination -h⟩

/-- The solution at a root. -/
def rootSol {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : NZSolution R (Fin 2) figA figB where
  w _ := rootUnit h
  w' _ := (rootUnit h)⁻¹
  hw' _ := rfl
  rows k := by
    fin_cases k <;> simp [Fin.prod_univ_two, figA, figB]

/-- **Solutions over `R` are the roots of `x² − x + 1` in `R`.** -/
def solEquiv : NZSolution R (Fin 2) figA figB ≃ {ζ : R // ζ ^ 2 - ζ + 1 = 0} where
  toFun s := ⟨s.w 0, sol_root s⟩
  invFun ζ := rootSol ζ.2
  left_inv s := NZSolution.ext_w fun i => by
    fin_cases i
    · rfl
    · exact (sol_eq s).symm
  right_inv _ := rfl

/-- The polynomial `x² − x + 1`. -/
def phi6 : ℤ[X] := X ^ 2 - X + 1

theorem eval₂_phi6 {S : Type*} [CommRing S] (f : ℤ →+* S) (r : S) :
    phi6.eval₂ f r = r ^ 2 - r + 1 := by
  simp [phi6]

theorem root_eq : (AdjoinRoot.root phi6) ^ 2 - AdjoinRoot.root phi6 + 1 = 0 :=
  (eval₂_phi6 _ _).symm.trans (AdjoinRoot.eval₂_root phi6)

theorem eval_root {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) : phi6.eval₂ (Int.castRingHom R) ζ = 0 :=
  (eval₂_phi6 _ _).trans h

/-- **The universal gluing ring of the figure-eight knot is `ℤ[x]/(x² − x + 1)`.** -/
def ringEquiv : GluingRing figA figB ≃+* AdjoinRoot phi6 :=
  RingEquiv.ofRingHom (lift (rootSol root_eq))
    (AdjoinRoot.lift (Int.castRingHom _) _ (eval_root (sol_root (univ figA figB))))
    (by
      refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
      rw [RingHom.comp_apply, AdjoinRoot.lift_root, lift_univ_w]
      rfl)
    (by
      refine UniversalGluingRing.hom_ext fun i => ?_
      rw [RingHom.comp_apply, lift_univ_w]
      change AdjoinRoot.lift _ _ _ (AdjoinRoot.root phi6) = _
      rw [AdjoinRoot.lift_root]
      fin_cases i
      · rfl
      · exact (sol_eq (univ figA figB)).symm)

/-- **The class of every solution is `2[ζ]`.** -/
theorem nzClass_eq [Nontrivial R] [DecidableEq R] (s : NZSolution R (Fin 2) figA figB) :
    nzClass s = fig8Class (s.w 0 : R) := by
  rw [nzClass, nzSum, Fin.sum_univ_two, sol_eq, ← two_nsmul]
  rfl

/-- **The figure-eight class over every ring is the image of the universal one.** -/
theorem preMap_fig8 [Nontrivial R] [DecidableEq R] [Nontrivial (GluingRing figA figB)]
    [DecidableEq (GluingRing figA figB)] {ζ : R} (h : ζ ^ 2 - ζ + 1 = 0) :
    preMap (lift (rootSol h)) (nzClass (univ figA figB)) = fig8Class ζ := by
  rw [preMap_lift_univ, nzClass_eq]
  rfl

/-- **The universal extended class of the figure-eight knot is in the extended Bloch group.** -/
theorem extUniv_mem : extUniv figA figB ∈ ExtBloch (univLog figA figB) := by
  have h := det_smul_extUniv_mem figAB_isSymm
  rw [det_figB, neg_one_zsmul] at h
  exact neg_mem_iff.1 h

/-! ### No five-term relation over a ring that maps to `𝔽₃` -/

/-- Over a ring that maps to `𝔽₃` there is no admissible pair. -/
theorem not_admissible (φ : R →+* ZMod 3) (x y : R) : ¬ Admissible x y := by
  rintro ⟨hx, hx1, hy, hy1, hxy⟩
  have h : ∀ a b : ZMod 3, a ≠ 0 → 1 - a ≠ 0 → b ≠ 0 → 1 - b ≠ 0 → a - b ≠ 0 → False := by decide
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  refine h (φ x) (φ y) (hx.map φ).ne_zero ?_ (hy.map φ).ne_zero ?_ ?_
  · simpa using (hx1.map φ).ne_zero
  · simpa using (hy1.map φ).ne_zero
  · simpa using (hxy.map φ).ne_zero

/-- So the pre-Bloch group is free. -/
theorem pentagonSubgroup_eq_bot [Nontrivial R] [DecidableEq R] (φ : R →+* ZMod 3) :
    pentagonSubgroup R = ⊥ := by
  rw [pentagonSubgroup, AddSubgroup.closure_eq_bot_iff]
  rintro _ ⟨x, y, h, -⟩
  exact (not_admissible φ x y h).elim

/-- **Each generator has infinite order.** -/
theorem addOrderOf_gen_eq_zero [Nontrivial R] [DecidableEq R] (φ : R →+* ZMod 3) {z : R}
    (hz : IsUnit z) (hz1 : IsUnit (1 - z)) :
    addOrderOf (QuotientAddGroup.mk (gen z) : PreBloch R) = 0 := by
  rw [addOrderOf_eq_zero_iff']
  intro n hn h
  rw [← QuotientAddGroup.mk_nsmul, QuotientAddGroup.eq_zero_iff, pentagonSubgroup_eq_bot φ,
    AddSubgroup.mem_bot] at h
  have h' := congrArg (FreeAbelianGroup.lift fun _ => (1 : ℤ)) h
  rw [map_nsmul, gen, dite_eq_left ⟨hz, hz1⟩, FreeAbelianGroup.lift_apply_of, map_zero] at h'
  simp at h'
  omega

/-- The map `x ↦ 2` from `ℤ[x]/(x² − x + 1)` to `𝔽₃`. -/
def toF3 : AdjoinRoot phi6 →+* ZMod 3 :=
  AdjoinRoot.lift (Int.castRingHom _) 2 (eval_root (by decide))

end

end QOU.Archimedean.FigureEightUniversalClass
