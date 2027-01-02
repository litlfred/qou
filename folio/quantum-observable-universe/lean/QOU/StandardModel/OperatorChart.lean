import QOU.StandardModel.BraidWordNatural
import QOU.StandardModel.PhotonNatural
import QOU.StandardModel.PhotonScale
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

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.Braid QOU.MassTheory.BridgeAHeckeNStrand
open QOU.StandardModel.BraidWordNatural
open QOU.StandardModel.PhotonNatural (mixed)
open QOU.TwoPhotonExchange (H3Elem)
open QOU.StandardModel.PhotonVolume (vol vol₃ flip flipChange step disc change form)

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
    change (monodromyN X 1 1).asIso.hom = _; rw [map_one]; rfl
  have h1 : (word C 1 (σ 0)).hom.app X = (PhotonNatural.s₀ C).hom.app X := by
    change (monodromyN X 1 (σ 0)).asIso.hom = _
    rw [monodromyN_σ]; exact crossN_succ_zero X 0
  have h2 : (word C 1 (σ 1)).hom.app X = (PhotonNatural.s₁ C).hom.app X := by
    change (monodromyN X 1 (σ 1)).asIso.hom = _
    rw [monodromyN_σ]; exact crossN_succ_succ X 0 0
  have h2' : (word C 1 (σ 1)⁻¹).hom.app X = (PhotonNatural.s₁ C).inv.app X := by
    have e : (monodromyN X 1 (σ 1)) = Aut.of ((PhotonNatural.s₁ C).app X) := Aut.ext (Iso.ext h2)
    change (monodromyN X 1 (σ 1)⁻¹).asIso.hom = _
    rw [map_inv, e]; rfl
  have h3 : (word C 1 ((σ 1)⁻¹ * σ 0)).hom.app X = (PhotonNatural.vertex C).app X := by
    rw [word_mul, Iso.trans_hom, NatTrans.comp_app, h1, h2']; rfl
  simp only [Chart.operator, photonChart, Fin.sum_univ_four, NatTrans.app_add, NatTrans.app_smul]
  change (1 : R) • (word C 1 1).hom.app X + φ.1 • (word C 1 (σ 0)).hom.app X
    + φ.2.1 • (word C 1 (σ 1)).hom.app X + φ.2.2 • (word C 1 ((σ 1)⁻¹ * σ 0)).hom.app X = _
  simp only [PhotonNatural.photon, PhotonNatural.passage, NatTrans.app_add, NatTrans.app_smul,
    NatTrans.id_app]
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
      copyMap g (n + 1) ≫ (monodromyN Y n b).asIso.hom = (monodromyN X n b).asIso.hom ≫ copyMap g (n + 1)) ∧
    (∀ {X Y : C} (g : X ⟶ Y) (M : Fin 2 → Fin 2 → R),
      (g ⊗ₘ (g ⊗ₘ g)) ≫ (mixed C M).app Y = (mixed C M).app X ≫ (g ⊗ₘ (g ⊗ₘ g))) ∧
    (∀ (M : Fin 2 → Fin 2 → R) (X : C),
      (mixed D M).app (F.obj X) ≫ PhotonNatural.compare F X
        = PhotonNatural.compare F X ≫ F.map ((mixed C M).app X)) :=
  ⟨fun g n b => braid_natural g n b, fun g M => (mixed C M).naturality g,
    fun M X => PhotonNatural.mixed_functor F M X⟩

/-- The weights of the photon with colour weights `φ`, as a passage. -/
def chartWeights (h : R) (φ : R × R × R) : Fin 2 → Fin 2 → R :=
  ![![1 + h * φ.2.1, φ.2.1], ![φ.1, φ.2.2]]

/-- **The colour weights are coordinates.** On a particle whose exchange and inverse exchange
differ by `h`: the photon with colour weights `φ` is the passage with weights `chartWeights h φ`;
a passage whose weight `M₀₀ - h M₀₁` on "nothing happens" is a unit is that unit times the photon
of exactly one `φ`; conjugation by the half twist `s₀ s₁ s₀` takes `(φ₀, φ₁, 0)` to `(φ₁, φ₀, 0)`,
so these are the same photon; and in `H₃(q)`, if one passage is `r` times a conjugate of
another, their weights `M₀₀ - h M₀₁` differ by the factor `r`. -/
theorem photon_chart [MonoidalPreadditive C] [MonoidalLinear R C] (h : R) (X : C)
    (hs : (PhotonNatural.s₁ C).hom.app X = (PhotonNatural.s₁ C).inv.app X
      + h • 𝟙 ((PhotonNatural.tripod C).obj X)) :
    (∀ φ : R × R × R, ((photonChart R).operator C φ).app X = (mixed C (chartWeights h φ)).app X) ∧
    (∀ M : Fin 2 → Fin 2 → R, IsUnit (M 0 0 - h * M 0 1) →
      ∃! φ : R × R × R, M = (M 0 0 - h * M 0 1) • chartWeights h φ) ∧
    (∀ φ₀ φ₁ : R,
      (PhotonNatural.s₀ C ≪≫ PhotonNatural.s₁ C ≪≫ PhotonNatural.s₀ C).inv
          ≫ PhotonNatural.photon C φ₀ φ₁ 0
          ≫ (PhotonNatural.s₀ C ≪≫ PhotonNatural.s₁ C ≪≫ PhotonNatural.s₀ C).hom
        = PhotonNatural.photon C φ₁ φ₀ 0 ∧
      PhotonNatural.Same (R := R) C (PhotonNatural.photon C φ₀ φ₁ 0)
        (PhotonNatural.photon C φ₁ φ₀ 0)) ∧
    (∀ (u v : H3Elem R), H3Elem.mul h v u = H3Elem.one →
      ∀ (r : R) (M N : Fin 2 → Fin 2 → R),
      PhotonScale.passage h N
        = H3Elem.smul r (H3Elem.mul h (H3Elem.mul h u (PhotonScale.passage h M)) v) →
      N 0 0 - h * N 0 1 = r * (M 0 0 - h * M 0 1)) := by
  refine ⟨fun φ => (photonChart_app C φ X).trans
    (PhotonNatural.photon_app_eq_mixed C h _ _ _ X hs), ?_,
    fun φ₀ φ₁ => ⟨PhotonNatural.half_twist_photon C φ₀ φ₁, PhotonNatural.same_swap C φ₀ φ₁⟩,
    fun _ _ huv r M N e => PhotonScale.photon_scale h huv r M N e⟩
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
followed by outcome `b` at the second; the discriminant of a sum of two steps is the product of
two volumes, so a single step has discriminant `0`, and a passage of discriminant `0` with a unit
weight is a single step; every passage is a sum of two steps; and the photon with colour weights `φ`
is a single step iff `φ₀₁ = (φ₀ - h φ₀₁) φ₁`, that is, iff `φ = (f + h f g, g, f g)` for some
`f, g`, the colour weights of the ordered wave step `(1 + f σ₀)(1 + g σ₁)`. -/
theorem photon_steps [MonoidalPreadditive C] [MonoidalLinear R C] (h : R) :
    (∀ a b : Fin 2 → R, mixed C (step a b)
      = (a 0 • 𝟙 (PhotonNatural.tripod C) + a 1 • (PhotonNatural.s₀ C).hom)
        ≫ (b 0 • 𝟙 (PhotonNatural.tripod C) + b 1 • (PhotonNatural.s₁ C).inv)) ∧
    (∀ a a' b b' : Fin 2 → R, disc (step a b + step a' b') = vol a a' * vol b b') ∧
    (∀ a b : Fin 2 → R, disc (step a b) = 0) ∧
    (∀ M : Fin 2 → Fin 2 → R, disc M = 0 → ∀ i j, IsUnit (M i j) → ∃ a b, M = step a b) ∧
    (∀ M : Fin 2 → Fin 2 → R, ∃ a a' b b' : Fin 2 → R, M = step a b + step a' b') ∧
    (∀ φ : R × R × R, (∃ a b, chartWeights h φ = step a b)
      ↔ φ.2.2 = (φ.1 - h * φ.2.2) * φ.2.1) ∧
    (∀ φ : R × R × R, φ.2.2 = (φ.1 - h * φ.2.2) * φ.2.1
      ↔ ∃ f g : R, φ = (f + h * (f * g), g, f * g)) := by
  refine ⟨PhotonNatural.mixed_step C, PhotonVolume.disc_step_add_step, PhotonVolume.disc_step,
    PhotonVolume.exists_step, PhotonVolume.exists_two_steps, fun φ => ⟨?_, fun hd => ?_⟩,
    fun φ => ⟨fun hd => ⟨φ.1 - h * φ.2.2, φ.2.1, ?_⟩, ?_⟩⟩
  · rintro ⟨a, b, hab⟩
    have := PhotonVolume.disc_step a b
    rw [← hab] at this
    simp [disc, vol, chartWeights] at this
    linear_combination this
  · refine ⟨![1, φ.1 - h * φ.2.2], ![1 + h * φ.2.1, φ.2.1], ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [chartWeights, step]
    · linear_combination h * hd
    · linear_combination hd
  · rw [← hd]; ext <;> simp
  · rintro ⟨f, g, rfl⟩; ring

end Category

section Volume

variable {R : Type*} [CommRing R]

/-- The derivative of `chartWeights` in the direction `(x, y, z)`. -/
def chartTangent (h x y z : R) : Fin 2 → Fin 2 → R := ![![h * y, y], ![x, z]]

/-- **The volume form on the space of passages.** The volume form on the outcomes of one exchange
is the same in the bases `1, σ` and `1, σ⁻¹`. The degree-four form on passages, divided by
`disc ^ 2`, is unchanged by volume-one changes of outcome at either exchange, by rescaling
the passage, and by moving a tangent vector along the passage. In the colour weights the
numerator is `dφ₀ ∧ dφ₁ ∧ dφ₀₁` and the discriminant is `φ₀₁ - (φ₀ - h φ₀₁) φ₁`. -/
theorem photon_volume (h : R) :
    (∀ a b : Fin 2 → R, vol (flip h a) (flip h b) = vol a b) ∧
    (∀ P Q c t₁ t₂ t₃ : Fin 2 → Fin 2 → R, disc P = 1 → disc Q = 1 →
      disc (change P Q c) = disc c ∧
      form (change P Q c) (change P Q t₁) (change P Q t₂) (change P Q t₃) = form c t₁ t₂ t₃) ∧
    (disc (flipChange h) = 1 ∧ ∀ (a : Fin 2 → R) (i : Fin 2),
      flip h a i = flipChange h i 0 * a 0 + flipChange h i 1 * a 1) ∧
    (∀ (l m₁ m₂ m₃ : R) (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R),
      disc (l • c) ^ 2 = l ^ 4 * disc c ^ 2 ∧
      form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
        = l ^ 4 * form c t₁ t₂ t₃) ∧
    (∀ (l k d m₁ m₂ m₃ : R) (c t₁ t₂ t₃ : Fin 2 → Fin 2 → R), l * k = 1 → disc c * d = 1 →
      disc (l • c) * (k ^ 2 * d) = 1 ∧
      (k ^ 2 * d) ^ 2 * form (l • c) (l • t₁ + m₁ • c) (l • t₂ + m₂ • c) (l • t₃ + m₃ • c)
        = d ^ 2 * form c t₁ t₂ t₃) ∧
    (∀ (φ : R × R × R) (x y z : Fin 3 → R),
      form (chartWeights h φ) (chartTangent h (x 0) (x 1) (x 2))
          (chartTangent h (y 0) (y 1) (y 2)) (chartTangent h (z 0) (z 1) (z 2)) = vol₃ x y z ∧
      disc (chartWeights h φ) = φ.2.2 - (φ.1 - h * φ.2.2) * φ.2.1) := by
  refine ⟨PhotonVolume.vol_flip h, fun P Q c t₁ t₂ t₃ hP hQ => ⟨?_, ?_⟩,
    ⟨PhotonVolume.disc_flipChange h, PhotonVolume.flip_eq h⟩, fun l m₁ m₂ m₃ c t₁ t₂ t₃ => ⟨PhotonVolume.disc_smul_sq l c,
      PhotonVolume.form_smul_add l m₁ m₂ m₃ c t₁ t₂ t₃⟩,
    fun l k d m₁ m₂ m₃ c t₁ t₂ t₃ hl hd =>
      PhotonVolume.volume_smul_add hl m₁ m₂ m₃ c t₁ t₂ t₃ hd, fun φ x y z => ⟨?_, ?_⟩⟩
  · rw [PhotonVolume.disc_change, hP, hQ, one_mul, one_mul]
  · rw [PhotonVolume.form_change, hP, hQ]; ring
  · simp [PhotonVolume.form_eq, vol₃, chartWeights, chartTangent]; ring
  · simp [disc, vol, chartWeights]; ring

end Volume

end QOU.StandardModel.OperatorChart
