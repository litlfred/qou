import QOU.StandardModel.BraidWordNatural
import QOU.StandardModel.PhotonNatural
import QOU.StandardModel.PhotonVolume

/-!
# Operators on copies of a particle, and their charts

* `CopiesOperator`: an operator on `n + 1` copies is a natural endomorphism of the functor
  `X ↦ X ⊗ ⋯ ⊗ X`.
* `Chart`: finitely many braid words and a rule that turns parameters into weights on them. Its
  `operator` is the weighted sum, and is again natural.
* `wordChart`: a particle given by one braid word. `photonChart`: the photon with colour weights.
* `natural_operators`: naturality of the words and of the passages, and transport of passages along
  braided functors.
* `photon_chart`, `photon_steps`, `photon_volume`: the colour weights as coordinates, the single
  steps as a quadric, and the volume form.

-- Ref: [leitner2026] def:photon, def:operator-chart, def:photon-chart
-/

set_option autoImplicit false

namespace QOU.StandardModel.OperatorChart

open CategoryTheory MonoidalCategory Matrix
open QOU.MathlibExt.Braid QOU.MassTheory.BridgeAHeckeNStrand
open QOU.StandardModel.BraidWordNatural
open QOU.StandardModel.PhotonNatural (mixed)
open QOU.StandardModel.PhotonVolume (vol flip flipMatrix step form)

/-- An operator on `n + 1` copies of a particle: a natural endomorphism of the copies functor. -/
abbrev CopiesOperator (C : Type*) [Category C] [MonoidalCategory C] (n : ℕ) :=
  copies C n ⟶ copies C n

/-- **A chart of operators on `n + 2` copies**: braid words, read in the order in which the
crossings happen, and a weight on each word for every value of the parameters `P`. -/
structure Chart (R : Type*) (n : ℕ) (ι P : Type*) where
  word : ι → (BraidGroup (n + 1))ᵐᵒᵖ
  weight : P → ι → R

section Category

variable {R : Type*} [CommRing R]
variable (C : Type*) [Category C] [MonoidalCategory C] [Preadditive C] [Linear R C]
variable [BraidedCategory C]

/-- The operator with parameters `p` on the chart. -/
noncomputable def Chart.operator {n : ℕ} {ι P : Type*} [Fintype ι] (c : Chart R n ι P) (p : P) :
    CopiesOperator C (n + 1) :=
  ∑ i, c.weight p i • (BraidWordNatural.word C n (c.word i).unop).hom

variable (R) in
/-- The chart of a particle given by one braid word. -/
def wordChart {n : ℕ} (b : (BraidGroup (n + 1))ᵐᵒᵖ) : Chart R n Unit Unit :=
  ⟨fun _ => b, fun _ _ => 1⟩

theorem wordChart_operator {n : ℕ} (b : (BraidGroup (n + 1))ᵐᵒᵖ) :
    (wordChart R b).operator C () = (word C n b.unop).hom := by
  simp [Chart.operator, wordChart]

variable (R) in
/-- The chart of the photon: the words `1, σ₀, σ₁, σ₀σ₁⁻¹` with weights `1, φ₀, φ₁, φ₀₁`. -/
def photonChart : Chart R 1 (Fin 4) (R × R × R) where
  word := ![1, .op (σ 0), .op (σ 1), .op (σ 0) * (.op (σ 1))⁻¹]
  weight φ := ![1, φ.1, φ.2.1, φ.2.2]

/-- The photon chart gives the operator `1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀σ₁⁻¹` on three copies. -/
theorem photonChart_app (φ : R × R × R) (X : C) :
    ((photonChart R).operator C φ).app X
      = (PhotonNatural.photon C φ.1 φ.2.1 φ.2.2).app X := by
  have h0 : ((word C 1 (1 : BraidGroup 2)).hom.app X) = 𝟙 (X ⊗ (X ⊗ X)) := by
    change (monodromyN X 1 1).hom = _; rw [map_one]; rfl
  have h1 : (word C 1 (σ 0)).hom.app X = (PhotonNatural.s₀ C).hom.app X := by
    change (monodromyN X 1 (σ 0)).hom = _
    rw [monodromyN_σ]; exact crossN_succ_zero X 0
  have h2 : (word C 1 (σ 1)).hom.app X = (PhotonNatural.s₁ C).hom.app X := by
    change (monodromyN X 1 (σ 1)).hom = _
    rw [monodromyN_σ]; exact crossN_succ_succ X 0 0
  have h2' : (word C 1 (σ 1)⁻¹).hom.app X = (PhotonNatural.s₁ C).inv.app X := by
    have e : (monodromyN X 1 (σ 1)) = (PhotonNatural.s₁ C).app X := Iso.ext h2
    change (monodromyN X 1 (σ 1)⁻¹).hom = _
    rw [map_inv, e]; rfl
  have h3 : (word C 1 ((σ 1)⁻¹ * σ 0)).hom.app X = (PhotonNatural.vertex C).app X := by
    rw [word_mul, Iso.trans_hom, NatTrans.comp_app, h1, h2']; rfl
  simp only [Chart.operator, photonChart, Fin.sum_univ_four, NatTrans.app_add, NatTrans.app_smul]
  simp only [Matrix.cons_val, MulOpposite.unop_one, MulOpposite.unop_op, MulOpposite.unop_mul,
    MulOpposite.unop_inv, PhotonNatural.photon, PhotonNatural.passage, NatTrans.app_add,
    NatTrans.app_smul, NatTrans.id_app]
  erw [h0, h1, h2, h3]
  rfl

/-- **Naturality.** Braid words on any number of copies, and passages on three copies, commute
with every process applied to all copies; and a linear braided functor carries passages to the
passages with the same weights. -/
theorem natural_operators {D : Type*} [Category D] [MonoidalCategory D] [Preadditive D]
    [Linear R D] [BraidedCategory D] [MonoidalPreadditive C] [MonoidalLinear R C]
    [MonoidalPreadditive D] [MonoidalLinear R D] (F : C ⥤ D) [F.Braided] [F.Additive]
    [F.Linear R] :
    (∀ {X Y : C} (g : X ⟶ Y) (n : ℕ) (b : BraidGroup (n + 1)),
      copyMap g (n + 1) ≫ (monodromyN Y n b).hom = (monodromyN X n b).hom ≫ copyMap g (n + 1)) ∧
    (∀ {X Y : C} (g : X ⟶ Y) (M : Matrix (Fin 2) (Fin 2) R),
      (g ⊗ₘ (g ⊗ₘ g)) ≫ (mixed C M).app Y = (mixed C M).app X ≫ (g ⊗ₘ (g ⊗ₘ g))) ∧
    (∀ (M : Matrix (Fin 2) (Fin 2) R) (X : C),
      (mixed D M).app (F.obj X) ≫ PhotonNatural.compare F X
        = PhotonNatural.compare F X ≫ F.map ((mixed C M).app X)) :=
  ⟨fun g n b => braid_natural g n b, fun g M => (mixed C M).naturality g,
    fun M X => PhotonNatural.mixed_functor F M X⟩

/-- The weights of the photon with colour weights `φ`, as a passage. -/
def chartWeights (h : R) (φ : R × R × R) : Matrix (Fin 2) (Fin 2) R :=
  !![1 + h * φ.2.1, φ.2.1; φ.1, φ.2.2]

/-- `chartWeights` is the photon of `PhotonVolume` with the second exchange written as `σ₁⁻¹`. -/
theorem chartWeights_eq (h : R) (φ : R × R × R) :
    chartWeights h φ = PhotonVolume.photon h φ.1 φ.2.1 φ.2.2 * (flipMatrix h)ᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [chartWeights, PhotonVolume.photon, flipMatrix, mul_apply, Fin.sum_univ_two, mul_comm]

/-- **The colour weights are coordinates.** On a particle whose exchange and inverse exchange
differ by `h`: the photon with colour weights `φ` is the passage with weights `chartWeights h φ`;
a passage whose weight `M₀₀ - h M₀₁` on "nothing happens" is a unit is that unit times the photon
of exactly one `φ`; and the half twist identifies `(φ₀, φ₁, 0)` with `(φ₁, φ₀, 0)`. -/
theorem photon_chart [MonoidalPreadditive C] [MonoidalLinear R C] (h : R) (X : C)
    (hs : (PhotonNatural.s₁ C).hom.app X = (PhotonNatural.s₁ C).inv.app X
      + h • 𝟙 ((PhotonNatural.tripod C).obj X)) :
    (∀ φ : R × R × R, ((photonChart R).operator C φ).app X = (mixed C (chartWeights h φ)).app X) ∧
    (∀ M : Matrix (Fin 2) (Fin 2) R, IsUnit (M 0 0 - h * M 0 1) →
      ∃! φ : R × R × R, M = (M 0 0 - h * M 0 1) • chartWeights h φ) ∧
    (∀ φ₀ φ₁ : R, PhotonNatural.Same (R := R) C (PhotonNatural.photon C φ₀ φ₁ 0)
      (PhotonNatural.photon C φ₁ φ₀ 0)) := by
  refine ⟨fun φ => (photonChart_app C φ X).trans
    (PhotonNatural.photon_app_eq_mixed C h _ _ _ X hs), ?_, PhotonNatural.same_swap C⟩
  rintro M ⟨u, hu⟩
  have e : (M 0 0 - h * M 0 1) * (↑u⁻¹ : R) = 1 := by rw [← hu]; exact u.mul_inv
  refine ⟨(↑u⁻¹ * M 1 0, ↑u⁻¹ * M 0 1, ↑u⁻¹ * M 1 1), ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [chartWeights]
    · linear_combination (-(h * M 0 1)) * e
    · linear_combination (-(M 0 1)) * e
    · linear_combination (-(M 1 0)) * e
    · linear_combination (-(M 1 1)) * e
  · rintro ⟨x, y, z⟩ hM
    have h01 := congrFun (congrFun hM 0) 1
    have h10 := congrFun (congrFun hM 1) 0
    have h11 := congrFun (congrFun hM 1) 1
    simp [chartWeights] at h01 h10 h11
    simp only [Prod.mk.injEq]
    refine ⟨?_, ?_, ?_⟩
    · linear_combination (-(↑u⁻¹ : R)) * h10 - x * e
    · linear_combination (-(↑u⁻¹ : R)) * h01 - y * e
    · linear_combination (-(↑u⁻¹ : R)) * h11 - z * e

/-- **Single steps.** The passage with weights `a bᵀ` is outcome `a` at the first exchange
followed by outcome `b` at the second; the determinant of a sum of two steps is the product of
two volumes, so a single step has determinant `0`; every passage is a sum of two steps; and the
photon with colour weights `φ` is a single step iff `φ₀₁ = (φ₀ - h φ₀₁) φ₁`. -/
theorem photon_steps [MonoidalPreadditive C] [MonoidalLinear R C] (h : R) :
    (∀ a b : Fin 2 → R, mixed C (step a b)
      = (a 0 • 𝟙 (PhotonNatural.tripod C) + a 1 • (PhotonNatural.s₀ C).hom)
        ≫ (b 0 • 𝟙 (PhotonNatural.tripod C) + b 1 • (PhotonNatural.s₁ C).inv)) ∧
    (∀ a a' b b' : Fin 2 → R, (step a b + step a' b').det = vol a a' * vol b b') ∧
    (∀ a b : Fin 2 → R, (step a b).det = 0) ∧
    (∀ M : Matrix (Fin 2) (Fin 2) R, ∃ a a' b b' : Fin 2 → R, M = step a b + step a' b') ∧
    (∀ φ : R × R × R, (∃ a b, chartWeights h φ = step a b)
      ↔ φ.2.2 = (φ.1 - h * φ.2.2) * φ.2.1) := by
  refine ⟨PhotonNatural.mixed_step C, PhotonVolume.det_step_add_step, PhotonVolume.det_step,
    PhotonVolume.exists_two_steps, fun φ => ⟨?_, fun hd => ?_⟩⟩
  · rintro ⟨a, b, hab⟩
    have := PhotonVolume.det_step a b
    rw [← hab, chartWeights, det_fin_two_of] at this
    linear_combination this
  · refine ⟨![1, φ.1 - h * φ.2.2], ![1 + h * φ.2.1, φ.2.1], ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [chartWeights, step, vecMulVec_apply]
    · linear_combination h * hd
    · linear_combination hd

end Category

section Volume

variable {R : Type*} [CommRing R]

/-- The derivative of `chartWeights` in the direction `(x, y, z)`. -/
def chartTangent (h x y z : R) : Matrix (Fin 2) (Fin 2) R := !![h * y, y; x, z]

/-- **The volume form on the space of passages.** The volume form on the outcomes of one exchange
is the same in the bases `1, σ` and `1, σ⁻¹`. The degree-four form on passages, divided by
`det ^ 2`, is unchanged by determinant-one changes of outcome at either exchange, by rescaling
the passage, and by moving a tangent vector along the passage. In the colour weights the
numerator is `dφ₀ ∧ dφ₁ ∧ dφ₀₁` and the determinant is `φ₀₁ - (φ₀ - h φ₀₁) φ₁`. -/
theorem photon_volume (h : R) :
    (∀ a b : Fin 2 → R, vol (flip h a) (flip h b) = vol a b) ∧
    (∀ P Q c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R, P.det = 1 → Q.det = 1 →
      (P * c * Qᵀ).det = c.det ∧
      form (P * c * Qᵀ) (P * t₁ * Qᵀ) (P * t₂ * Qᵀ) (P * t₃ * Qᵀ) = form c t₁ t₂ t₃) ∧
    (∀ (l m₁ m₂ m₃ : R) (c t₁ t₂ t₃ : Matrix (Fin 2) (Fin 2) R),
      (l • c).det ^ 2 = l ^ 4 * c.det ^ 2 ∧
      form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
        = l ^ 4 * form c t₁ t₂ t₃) ∧
    (∀ (φ : R × R × R) (x y z : Fin 3 → R),
      form (chartWeights h φ) (chartTangent h (x 0) (y 0) (z 0))
          (chartTangent h (x 1) (y 1) (z 1)) (chartTangent h (x 2) (y 2) (z 2))
        = (Matrix.of fun i => ![x i, y i, z i]).det ∧
      (chartWeights h φ).det = φ.2.2 - (φ.1 - h * φ.2.2) * φ.2.1) := by
  refine ⟨PhotonVolume.vol_flip h, fun P Q c t₁ t₂ t₃ hP hQ => ⟨?_, ?_⟩,
    fun l m₁ m₂ m₃ c t₁ t₂ t₃ => ⟨PhotonVolume.det_smul_sq l c,
      PhotonVolume.form_smul_add l m₁ m₂ m₃ c t₁ t₂ t₃⟩, fun φ x y z => ⟨?_, ?_⟩⟩
  · rw [det_mul, det_mul, det_transpose, hP, hQ, one_mul, mul_one]
  · rw [PhotonVolume.form_congr, hP, hQ]; ring
  · have ht : ∀ x y z : R, chartTangent h x y z
        = PhotonVolume.tangent h x y z * (flipMatrix h)ᵀ := by
      intro x y z
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [chartTangent, PhotonVolume.tangent, flipMatrix, mul_apply, Fin.sum_univ_two, mul_comm]
    have := PhotonVolume.form_congr 1 (flipMatrix h) (PhotonVolume.photon h φ.1 φ.2.1 φ.2.2)
      (PhotonVolume.tangent h (x 0) (y 0) (z 0)) (PhotonVolume.tangent h (x 1) (y 1) (z 1))
      (PhotonVolume.tangent h (x 2) (y 2) (z 2))
    simp only [Matrix.one_mul, det_one, PhotonVolume.det_flipMatrix, one_pow] at this
    rw [chartWeights_eq, ht, ht, ht, this, PhotonVolume.form_chart, one_mul, one_mul]
  · rw [chartWeights, det_fin_two_of]; ring

end Volume

end QOU.StandardModel.OperatorChart
