import MathlibExt.FundamentalStrand
import MathlibExt.VolumeFormGrowth
import MathlibExt.HiddenCharge
import Mathlib.RingTheory.Spectrum.Prime.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.TensorProduct.Free
import MathlibExt.VacuumSnake

/-!
# The Noether axioms on a strand

`Y` is an object of a braided category with a volume form of degree `k`, seen through a monoidal functor `F`
to modules over `R`. Over a field `κ` over `R`, with a basis `b` of `κ ⊗ F Y`, the coform of the volume form
is a function on words (`coefficients`). The axioms ask, over every residue field of `R`:

* **N0** (continuum): the parts of the ring of the volume form, and of every ring `T(Y)/(c)` for a pairing
  with coform `c`, grow like a power of the degree;
* **N2** (one volume): the chain of the volume form is exact.

**N1** (no hidden symmetry) is `HiddenFree`: a state of `Y ⊗ Y*` that closes to zero is zero, and the closing
map is not a monomorphism.

`NoetherAxioms.degree_and_size`, `NoetherAxioms.letters_of_degree_two`,
`NoetherAxioms.letters_of_degree_three`: under N0 and N2 alone over any nonzero commutative ring,
the size of a free fibre is at most the degree (with equality iff the partials have binomial ranks),
equals `2` in degree two, and equals `3` (three letters, with no self-pairing) in degree three.
`dualBasis_of_exactPairing`, `NoetherAxioms.exterior_ranks_of_degree_three`: dual fibres inherit
free rank `n`, giving exterior-level sizes `1, 3, 3, 1` once `Λ² W ≅ W'`.
`FundamentalStrand` collects N0, N1, N2 with antisymmetry (W2) and chirality (W3), and
`FundamentalStrand.degree_and_size` derives `[Nontrivial R]` from W3.

`noetherAxioms_of_two_letters`: N0 and N2 hold in degree two when the coforms are antidiagonal in one basis.
`axioms_of_one_state`: if there is one state up to scalars, N1 says that the loop value is not a zero divisor.
-/

set_option autoImplicit false

universe w v u v₀ u₀

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint Module RegularRank

section Coefficients

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] (Y : C) {κ : Type w} [CommRing κ] [Algebra R κ] {X : Type*}

/-- The coefficient of a reversed word in an element of `F (Y^{⊗(m+1)})`, for `κ`-valued coordinates `φ` of
the letters. -/
noncomputable def coeffRev (φ : X → (F.obj Y →ₗ[R] κ)) :
    ∀ m, List X → (F.obj (pow Y m) →ₗ[R] κ)
  | 0 => fun w => match w with
    | [a] => φ a
    | _ => 0
  | m + 1 => fun w => match w with
    | [] => 0
    | a :: w => TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (coeffRev φ m w) (φ a)) ∘ₗ
        (Functor.OplaxMonoidal.δ F (pow Y m) Y).hom

/-- The coordinates of the letters in a basis of `κ ⊗ F Y`. -/
noncomputable def coordinates (b : Basis X κ (κ ⊗[R] F.obj Y)) (a : X) : F.obj Y →ₗ[R] κ :=
  ((b.coord a).restrictScalars R) ∘ₗ TensorProduct.mk R κ (F.obj Y) 1

/-- **The coefficients** of a coform of degree `m + 1` in a basis of `κ ⊗ F Y`, as a function on words. -/
noncomputable def coefficients (b : Basis X κ (κ ⊗[R] F.obj Y)) {m : ℕ} (ω : 𝟙_ C ⟶ pow Y m) :
    List X → κ := fun w => coeffRev F Y (coordinates F Y b) m w.reverse (transcribed F Y ω)

variable {Y}

/-- **N0 and N2 over one field**, in a basis with `n` letters. -/
structure AxiomsAt (S : VolumeForm Y) {n : ℕ} (b : Basis (Fin n) κ (κ ⊗[R] F.obj Y)) : Prop where
  /-- N0, for the ring of the volume form. -/
  continuum : (formChain (coefficients F Y b S.coform) S.degree).Continuum
  /-- N0, for every pairing. -/
  continuum_pairing : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), Snakes e c →
    (formChain (coefficients F Y (m := 1) b c) 2).Continuum
  /-- N2: the chain of the volume form is exact. -/
  exact : (formChain (coefficients F Y b S.coform) S.degree).Exact S.degree

/-- **N0 (Continuum) and N2 (One volume)**: over every residue field of `R`. The conditions do not depend on
the basis, so one basis is enough. -/
def NoetherAxioms (S : VolumeForm Y) : Prop :=
  ∀ p : PrimeSpectrum R, ∃ (n : ℕ) (b : Basis (Fin n) p.asIdeal.ResidueField
    (p.asIdeal.ResidueField ⊗[R] F.obj Y)), AxiomsAt F S b

end Coefficients

section DegreeTwo

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C} {κ : Type w} [CommRing κ] [Algebra R κ]

omit [F.Monoidal] in
theorem glue_zero (g : F.obj Y →ₗ[R] κ) :
    TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (0 : F.obj Y →ₗ[R] κ) g) = 0 :=
  TensorProduct.ext' fun _ _ => by simp

theorem coefficients_two {x : Basis (Fin 2) R (F.obj Y)} {c : 𝟙_ C ⟶ Y ⊗ Y} {u v : R}
    (hc : (Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c) =
      u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) :
    coefficients F Y (m := 1) (Algebra.TensorProduct.basis κ x) c =
      pairForm (algebraMap R κ u) (algebraMap R κ v) := by
  have hφ : ∀ a i, coordinates F Y (Algebra.TensorProduct.basis κ x) a (x i) = if i = a then 1 else 0 := by
    intro a i
    change (Algebra.TensorProduct.basis κ x).coord a (1 ⊗ₜ[R] x i) = _
    rw [← Algebra.TensorProduct.basis_apply, Basis.coord_apply, Basis.repr_self, Finsupp.single_apply]
  funext w
  rcases w with _ | ⟨a, _ | ⟨b, _ | ⟨d, w⟩⟩⟩
  · exact (LinearMap.zero_apply _).trans (by simp [pairForm])
  · change TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (0 : F.obj Y →ₗ[R] κ) _) _ = _
    rw [glue_zero]
    exact (LinearMap.zero_apply _).trans (by simp [pairForm])
  · have h : coefficients F Y (m := 1) (Algebra.TensorProduct.basis κ x) c [a, b] =
        TensorProduct.lift ((LinearMap.mul R κ).compl₁₂
          (coordinates F Y (Algebra.TensorProduct.basis κ x) a)
          (coordinates F Y (Algebra.TensorProduct.basis κ x) b))
          ((Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c)) := rfl
    rw [h, hc]
    simp only [map_add, map_smul, TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, LinearMap.mul_apply', hφ]
    fin_cases a <;> fin_cases b <;> simp [pairForm, Algebra.smul_def]
  · have h1 : ∀ (l : List (Fin 2)), 3 ≤ l.length → ∀ y,
        coeffRev F Y (coordinates F Y (Algebra.TensorProduct.basis κ x)) 1 l y = 0 := by
      rintro (_ | ⟨a, _ | ⟨b, _ | ⟨d, l⟩⟩⟩) hl y <;> simp at hl
      change TensorProduct.lift ((LinearMap.mul R κ).compl₁₂ (0 : F.obj Y →ₗ[R] κ) _) _ = _
      rw [glue_zero]
      rfl
    exact (h1 (a :: b :: d :: w).reverse (by simp) _).trans (by simp [pairForm])

/-- The coefficients of an antidiagonal coform of a pairing are units. -/
theorem isUnit_of_snakes {x : Basis (Fin 2) R (F.obj Y)} {e : Y ⊗ Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ Y ⊗ Y}
    (hs : Snakes e c) {u v : R} (hc : (Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c) =
      u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) : IsUnit u ∧ IsUnit v := by
  obtain ⟨E, hE⟩ := VacuumAlgebra.nondegenerate_of_snake x _ _ (FibreLoopScalar.snake_transport F c e hs.1)
  have key : ∀ i j, VacuumAlgebra.coformCoeffs x ((Functor.LaxMonoidal.ε F ≫ F.map c ≫
      Functor.OplaxMonoidal.δ F Y Y).hom (1 : R)) i j =
        (if i = 0 ∧ j = 1 then u else 0) + (if i = 1 ∧ j = 0 then v else 0) := fun i j => by
    change VacuumAlgebra.coformCoeffs x ((Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c)) i j = _
    rw [hc]
    fin_cases i <;> fin_cases j <;> simp [VacuumAlgebra.coformCoeffs, Basis.tensorProduct_repr_tmul_apply]
  have h0 := hE 0 0
  have h1 := hE 1 1
  simp only [key, Fin.sum_univ_two] at h0 h1
  exact ⟨IsUnit.of_mul_eq_one (E 1 0) (by simpa using h0), IsUnit.of_mul_eq_one (E 0 1) (by simpa using h1)⟩

/-- **Two letters**: if every coform of a pairing is `u x₀ ⊗ x₁ + v x₁ ⊗ x₀` in one basis `x₀`, `x₁` of the
fibre, then a volume form of degree two satisfies N0 and N2. -/
theorem noetherAxioms_of_two_letters (S : VolumeForm Y) (h2 : S.degree = 2) (x : Basis (Fin 2) R (F.obj Y))
    (hx : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), Snakes e c → ∃ u v : R,
      (Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c) =
        u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) : NoetherAxioms F S := by
  intro p
  refine ⟨2, Algebra.TensorProduct.basis _ x, ?_⟩
  have hu : ∀ u : R, IsUnit u → ∃ u', algebraMap R p.asIdeal.ResidueField u * u' = 1 := fun u h =>
    (h.map _).exists_right_inv
  have hp : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), Snakes e c →
      (formChain (coefficients F Y (m := 1) (Algebra.TensorProduct.basis p.asIdeal.ResidueField x) c) 2).Continuum ∧
      (formChain (coefficients F Y (m := 1) (Algebra.TensorProduct.basis p.asIdeal.ResidueField x) c) 2).Exact 2 :=
    fun e c hs => by
      obtain ⟨u, v, h⟩ := hx e c hs
      obtain ⟨h1, h2⟩ := isUnit_of_snakes F hs h
      rw [coefficients_two F h]
      obtain ⟨u', e1⟩ := hu u h1
      obtain ⟨v', e2⟩ := hu v h2
      exact ⟨continuum_two e1, formChain_exact_two e1 e2⟩
  obtain ⟨i, T, π, hπ, vi, c, sn⟩ := S
  obtain rfl : i = 0 := by simpa [VolumeForm.degree] using h2
  exact ⟨(hp _ c sn).1, fun e c hs => (hp e c hs).1, (hp _ c sn).2⟩

end DegreeTwo

section Hidden

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]

/-- **N1 (No hidden symmetry)**: `Y` has a dual `D`, with closing map `Y ⊗ D ⟶ 𝟙`; a state of `Y ⊗ D` that
closes to zero is zero, and the closing map is not a monomorphism, so there is a symmetry to be seen. -/
def HiddenFree (Y : C) : Prop :=
  ∃ (D : C) (_ : ExactPairing D Y), HiddenCharge.NoHiddenCharge Y D (ε_ D Y) ∧ ¬ Mono (ε_ D Y)

omit [Preadditive C] in
/-- The closing maps of two duals agree along the isomorphism between the duals. -/
theorem dualIso_closing {Y D D' : C} (p : ExactPairing D Y) (p' : ExactPairing D' Y) :
    Y ◁ (leftDualIso p p').hom ≫ p'.evaluation = p.evaluation :=
  (@leftAdjointMate_comp_evaluation C _ _ Y Y ⟨D'⟩ ⟨D⟩ (𝟙 Y)).trans (by
    rw [id_whiskerRight, Category.id_comp]; rfl)

/-- N1 does not depend on the dual. -/
theorem noHiddenCharge_dual [MonoidalPreadditive C] {Y D D' : C} (p : ExactPairing D Y) (p' : ExactPairing D' Y)
    (h : HiddenCharge.NoHiddenCharge Y D p.evaluation) : HiddenCharge.NoHiddenCharge Y D' p'.evaluation := by
  intro s hs
  have h1 := h (s ≫ Y ◁ (leftDualIso p' p).hom) (by rw [Category.assoc, dualIso_closing p' p, hs])
  have h2 := congrArg (· ≫ Y ◁ (leftDualIso p' p).inv) h1
  simpa [← MonoidalCategory.whiskerLeft_comp] using h2

/-- **A state that closes to zero** refutes N1. -/
theorem not_hiddenFree [MonoidalPreadditive C] {Y D : C} (p : ExactPairing D Y) (s : 𝟙_ C ⟶ Y ⊗ D) (h0 : s ≠ 0)
    (hs : s ≫ p.evaluation = 0) : ¬ HiddenFree Y := fun ⟨_, p', h, _⟩ => h0 (noHiddenCharge_dual p' p h s hs)

/-- **N1 for a strand with one state.** Let every state of `Y ⊗ Y` be a multiple of the coform `c` of a pairing `e`,
let `e` be no monomorphism, and let `c ≫ e` be the scalar `d`. Then N1 holds exactly if `r d = 0` implies `r = 0`. -/
theorem hiddenFree_iff_of_one_state [MonoidalPreadditive C] {R : Type w} [CommRing R] [Linear R C] {Y : C}
    {e : Y ⊗ Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ Y ⊗ Y} (hs : Snakes e c) (hc : ∀ s : 𝟙_ C ⟶ Y ⊗ Y, ∃ r : R, s = r • c)
    (h0 : ∀ r : R, r • c = 0 → r = 0) (h1 : ∀ r : R, r • 𝟙 (𝟙_ C) = 0 → r = 0) {d : R}
    (hd : c ≫ e = d • 𝟙 (𝟙_ C)) (he : ¬ Mono e) : HiddenFree Y ↔ ∀ r : R, r * d = 0 → r = 0 := by
  let p : ExactPairing Y Y :=
    { coevaluation' := c
      evaluation' := e
      coevaluation_evaluation' := by
        rw [← cancel_epi (ρ_ Y).inv, ← cancel_mono (λ_ Y).hom]
        simpa using hs.2
      evaluation_coevaluation' := by
        rw [← cancel_epi (λ_ Y).inv, ← cancel_mono (ρ_ Y).hom]
        simpa using hs.1 }
  have key : ∀ r : R, (r • c) ≫ e = (r * d) • 𝟙 (𝟙_ C) := fun r => by
    rw [Linear.smul_comp, hd, smul_smul]
  constructor
  · rintro ⟨D, p', h, -⟩ r hr
    exact h0 r (noHiddenCharge_dual p' p h (r • c) ((key r).trans (by rw [hr, zero_smul])))
  · refine fun h => ⟨Y, p, fun s hs' => ?_, he⟩
    obtain ⟨r, rfl⟩ := hc s
    rw [h r (h1 _ ((key r).symm.trans hs')), zero_smul]

end Hidden

section OneState

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
  [MonoidalPreadditive C] [Linear R C] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] [F.Additive] [F.Linear R] {Y : C}
  {e : Y ⊗ Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ Y ⊗ Y} {x : Basis (Fin 2) R (F.obj Y)} {u v : R}

theorem coform_smul (r : R) :
    VacuumAlgebra.transcribedCoform F (r • c) = r • VacuumAlgebra.transcribedCoform F c := by
  change (Functor.LaxMonoidal.ε F ≫ F.map (r • c) ≫ Functor.OplaxMonoidal.δ F Y Y).hom (1 : R) = _
  rw [F.map_smul, Linear.smul_comp, Linear.comp_smul]
  rfl

/-- The coordinates of `t` in the basis `xᵢ ⊗ xⱼ`. -/
theorem repr_antidiagonal (i j : Fin 2) :
    (x.tensorProduct x).repr (u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) (i, j) =
      (if i = 0 ∧ j = 1 then u else 0) + (if i = 1 ∧ j = 0 then v else 0) := by
  fin_cases i <;> fin_cases j <;> simp [Basis.tensorProduct_repr_tmul_apply]

/-- The pairing of an antidiagonal coform is no monomorphism. -/
theorem not_mono_of_antidiagonal [Nontrivial R] (hs : Snakes e c)
    (hc : (Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c) =
      u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) {d : R} (hd : c ≫ e = d • 𝟙 (𝟙_ C)) : ¬ Mono e := by
  intro he
  obtain ⟨hu, hv⟩ := isUnit_of_snakes F hs hc
  have h1 : e ≫ c = d • 𝟙 (Y ⊗ Y) := by
    rw [← cancel_mono e, Category.assoc, hd, Linear.comp_smul, Linear.smul_comp, Category.comp_id, Category.id_comp]
  let E : F.obj Y ⊗[R] F.obj Y →ₗ[R] R := (Functor.LaxMonoidal.μ F Y Y ≫ F.map e ≫ Functor.OplaxMonoidal.η F).hom
  have hE : ∀ y : F.obj Y ⊗[R] F.obj Y, E y • VacuumAlgebra.transcribedCoform F c = d • y := fun y => by
    have h2 : (Functor.LaxMonoidal.μ F Y Y ≫ F.map e ≫ Functor.OplaxMonoidal.η F) ≫
        Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F Y Y = d • 𝟙 (F.obj Y ⊗ F.obj Y) := by
      have h3 : F.map e ≫ F.map c = d • 𝟙 _ := by rw [← F.map_comp, h1, F.map_smul, F.map_id]
      simp only [Category.assoc, Functor.Monoidal.η_ε_assoc, reassoc_of% h3, Linear.smul_comp, Category.id_comp,
        Linear.comp_smul, Functor.Monoidal.μ_δ]
    have h3 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h2) y
    refine .trans ?_ h3
    have h4 := (Functor.LaxMonoidal.ε F ≫ F.map c ≫ Functor.OplaxMonoidal.δ F Y Y).hom.map_smul (E y) (1 : R)
    rw [smul_eq_mul, mul_one] at h4
    exact h4.symm
  have h4 : ∀ i j, E (x i ⊗ₜ x j) • (u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) = d • (x i ⊗ₜ[R] x j) :=
    fun i j => by rw [← hE]; exact congrArg (E (x i ⊗ₜ x j) • ·) hc.symm
  have h7 : ∀ i j k l, E (x i ⊗ₜ x j) * ((if k = 0 ∧ l = 1 then u else 0) + (if k = 1 ∧ l = 0 then v else 0)) =
      d * if i = k ∧ j = l then 1 else 0 := fun i j k l => by
    have h8 := congrArg (fun t => (x.tensorProduct x).repr t (k, l)) (h4 i j)
    simp only [map_smul, Finsupp.smul_apply, repr_antidiagonal, smul_eq_mul] at h8
    rw [h8, Basis.tensorProduct_repr_tmul_apply, Basis.repr_self, Basis.repr_self, Finsupp.single_apply,
      Finsupp.single_apply]
    split_ifs <;> simp_all
  have hd0 : d = 0 := by simpa using (h7 0 0 0 0).symm
  have hE0 : ∀ i j, E (x i ⊗ₜ x j) = 0 := fun i j => by
    have := h7 i j 0 1
    rw [hd0, zero_mul] at this
    simpa using (hu.mul_left_eq_zero).1 (by simpa using this)
  have h9 : ∀ y, E y = 0 := fun y => LinearMap.congr_fun ((x.tensorProduct x).ext (f₁ := E) (f₂ := 0) fun ⟨i, j⟩ => by
    simpa using hE0 i j) y
  obtain ⟨y, hy⟩ := VacuumAlgebra.surjective_of_snake x _ _ (FibreLoopScalar.snake_transport F c e hs.1)
    two_pos (1 : R)
  exact one_ne_zero (hy.symm.trans (h9 y))

/-- **A strand with one state.** Let every state of `Y ⊗ Y` be a multiple of an antidiagonal coform of a pairing, with
loop value `d`. Then N0 and N2 hold for every volume form of degree two on `Y`, and N1 holds exactly if `d` is not a
zero divisor. -/
theorem axioms_of_one_state [Nontrivial R] (hs : Snakes e c) (hst : ∀ s : 𝟙_ C ⟶ Y ⊗ Y, ∃ r : R, s = r • c)
    (hc : (Functor.OplaxMonoidal.δ F Y Y).hom (transcribed F Y (m := 1) c) =
      u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) {d : R} (hd : c ≫ e = d • 𝟙 (𝟙_ C)) :
    (∀ S : VolumeForm Y, S.degree = 2 → NoetherAxioms F S) ∧ (HiddenFree Y ↔ ∀ r : R, r * d = 0 → r = 0) := by
  have hr : ∀ r : R, VacuumAlgebra.transcribedCoform F (r • c) =
      (r * u) • (x 0 ⊗ₜ[R] x 1) + (r * v) • (x 1 ⊗ₜ[R] x 0) := fun r => by
    rw [coform_smul, show VacuumAlgebra.transcribedCoform F c = _ from hc, smul_add, smul_smul, smul_smul]
  refine ⟨fun S h2 => noetherAxioms_of_two_letters F S h2 x fun e' c' _ => ?_,
    hiddenFree_iff_of_one_state hs hst (fun r h => ?_) (fun r h => ?_) hd (not_mono_of_antidiagonal F hs hc hd)⟩
  · obtain ⟨r, rfl⟩ := hst c'
    exact ⟨_, _, hr r⟩
  · have h1 := hr r
    rw [h, ← zero_smul R c, coform_smul, zero_smul] at h1
    have h2 := congrArg (fun t => (x.tensorProduct x).repr t (0, 1)) h1
    simp only [repr_antidiagonal] at h2
    exact (isUnit_of_snakes F hs hc).1.mul_left_eq_zero.1 (by simpa using h2.symm)
  · have h1 := congrArg (fun f => (Functor.OplaxMonoidal.η F).hom ((F.map f).hom
      ((Functor.LaxMonoidal.ε F).hom (1 : R)))) h
    rw [F.map_smul, F.map_zero, F.map_id] at h1
    have h2 : (Functor.OplaxMonoidal.η F).hom ((Functor.LaxMonoidal.ε F).hom (1 : R)) = (1 : R) :=
      LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.Monoidal.ε_η F)) (1 : R)
    have h3 : (Functor.OplaxMonoidal.η F).hom (r • (Functor.LaxMonoidal.ε F).hom (1 : R)) = (0 : R) :=
      h1.trans (map_zero _)
    rw [map_smul, h2] at h3
    simpa using h3

end OneState

section RankFromNoether

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

omit [MonoidalCategory C] [F.Monoidal] in
/-- The size of a free fibre is the same over every nonzero `R`-algebra. -/
theorem letters_eq_of_basis {Y : C} {n m : ℕ} (b : Basis (Fin n) R (F.obj Y))
    {κ : Type w} [CommRing κ] [Nontrivial κ] [Algebra R κ]
    (b' : Basis (Fin m) κ (κ ⊗[R] F.obj Y)) : m = n := by
  have h := finrank_eq_card_basis b'
  rw [finrank_eq_card_basis (Algebra.TensorProduct.basis κ b)] at h
  simpa using h.symm

/-- **Degree and fibre size from N0 and N2 alone**, over any nonzero commutative ring `R`
(without N1, W2, W3, braiding or balance):
1. A pairing and coform satisfying the snake identities force `n ≤ 2`.
2. `n ≤ S.degree`, with equality iff the partials of length `j` have dimension `S.degree.choose j`
   over every residue field, in which case the part of degree `t` has the polynomial-ring dimension.
3. If `S.degree = 2`, then `n = 2`.
4. If `S.degree = 3`, then `n = 3` (three letters) and `Y` has no self-pairing with snakes. -/
theorem NoetherAxioms.degree_and_size [Nontrivial R] {Y : C} {S : VolumeForm Y}
    (hS : NoetherAxioms F S) {n : ℕ} (b : Basis (Fin n) R (F.obj Y)) :
    ((∃ e c, Snakes (Y := Y) e c) → n ≤ 2) ∧
    (n ≤ S.degree ∧ ∀ (p : PrimeSpectrum R) (m : ℕ)
      (b' : Basis (Fin m) p.asIdeal.ResidueField (p.asIdeal.ResidueField ⊗[R] F.obj Y)),
      AxiomsAt F S b' →
        (n = S.degree ↔ ∀ j, finrank p.asIdeal.ResidueField
          (L (coefficients F Y b' S.coform) S.degree j) = S.degree.choose j) ∧
        (n = S.degree → ∀ t, finrank p.asIdeal.ResidueField
          ((formChain (coefficients F Y b' S.coform) S.degree).B t) =
            (S.degree - 1 + t).choose (S.degree - 1))) ∧
    (S.degree = 2 → n = 2) ∧
    (S.degree = 3 → n = 3 ∧ ∀ e c, ¬ Snakes (Y := Y) e c) := by
  obtain ⟨p⟩ : Nonempty (PrimeSpectrum R) := inferInstance
  obtain ⟨m, b', h⟩ := hS p
  obtain rfl := letters_eq_of_basis F b b'
  have one : (∃ e c, Snakes (Y := Y) e c) → m ≤ 2 := fun ⟨e, c, hs⟩ => by
    simpa using card_le_two_of_continuum _ (h.continuum_pairing e c hs)
  have three : S.degree = 3 → m = 3 := fun h3 => by
    have he := h.exact; have hc := h.continuum
    rw [h3] at he hc
    simpa using card_eq_three he hc
  refine ⟨one, ⟨?_, fun q m' b'' h' => ?_⟩, fun h2 => ?_,
    fun h3 => ⟨three h3, fun e c hs => ?_⟩⟩
  · simpa using card_le_degree h.exact h.continuum
  · obtain rfl := letters_eq_of_basis F b b''
    have := ranks_binomial h'.exact h'.continuum
    rw [Fintype.card_fin] at this
    exact ⟨this, fun hn t => sizes_binomial (m := S.index + 1) h'.exact h'.continuum
      ((Fintype.card_fin _).trans hn) t⟩
  · have he := h.exact; have hc := h.continuum
    rw [h2] at he hc
    simpa using card_eq_two he hc
  · have := one ⟨e, c, hs⟩; have := three h3; omega

/-- **Two letters follow from degree two under N0 and N2**, over any nonzero commutative ring. -/
theorem NoetherAxioms.letters_of_degree_two [Nontrivial R] {Y : C} {S : VolumeForm Y}
    (hS : NoetherAxioms F S) (h2 : S.degree = 2) {n : ℕ} (b : Basis (Fin n) R (F.obj Y)) :
    n = 2 :=
  (hS.degree_and_size F b).2.2.1 h2

/-- **Three letters follow from degree three under N0 and N2**, over any nonzero commutative ring,
and a strand of degree three is not its own antistrand (`qou-sm3f`). -/
theorem NoetherAxioms.letters_of_degree_three [Nontrivial R] {Y : C} {S : VolumeForm Y}
    (hS : NoetherAxioms F S) (h3 : S.degree = 3) {n : ℕ} (b : Basis (Fin n) R (F.obj Y)) :
    n = 3 ∧ ∀ e c, ¬ Snakes (Y := Y) e c :=
  (hS.degree_and_size F b).2.2.2 h3

/-- The vacuum fibre `F (𝟙_ C)` is free of rank one over `R`. -/
noncomputable def unitBasis : Basis (Fin 1) R (F.obj (𝟙_ C)) :=
  (Basis.singleton (Fin 1) R).map (Functor.Monoidal.εIso F).toLinearEquiv

/-- Over any commutative ring `R`, if `F Y` has a free basis of `n` letters and `D` is a dual of `Y`
in `C`, then `F D` has an explicit free basis of `n` letters. -/
noncomputable def dualBasis_of_exactPairing {Y D : C} [ExactPairing Y D] {n : ℕ}
    (b : Basis (Fin n) R (F.obj Y)) : Basis (Fin n) R (F.obj D) := by
  let η' : 𝟙_ (ModuleCat.{w} R) ⟶ tensorObj (F.obj Y) (F.obj D) :=
    Functor.LaxMonoidal.ε F ≫ F.map (η_ Y D) ≫ Functor.OplaxMonoidal.δ F Y D
  let ε' : tensorObj (F.obj D) (F.obj Y) ⟶ 𝟙_ (ModuleCat.{w} R) :=
    Functor.LaxMonoidal.μ F D Y ≫ F.map (ε_ Y D) ≫ Functor.OplaxMonoidal.η F
  let proj : Fin n → (F.obj Y ⊗[R] F.obj D →ₗ[R] F.obj D) := fun i =>
    (TensorProduct.lid R (F.obj D)).toLinearMap ∘ₗ (b.coord i).rTensor (F.obj D)
  let d : Fin n → F.obj D := fun i => proj i (η'.hom (1 : R))
  have hdecomp : ∀ t : F.obj Y ⊗[R] F.obj D, t = ∑ i : Fin n, b i ⊗ₜ[R] proj i t := by
    intro t
    induction t using TensorProduct.inductionOn with
    | tmul y z =>
      have hy : ∑ i : Fin n, (b.coord i y) • b i = y := b.sum_repr y
      calc y ⊗ₜ[R] z = (∑ i : Fin n, (b.coord i y) • b i) ⊗ₜ[R] z := by rw [hy]
        _ = ∑ i : Fin n, b i ⊗ₜ[R] ((b.coord i y) • z) := by
          rw [TensorProduct.sum_tmul]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [TensorProduct.smul_tmul]
        _ = ∑ i : Fin n, b i ⊗ₜ[R] proj i (y ⊗ₜ[R] z) := rfl
    | add s t hs ht =>
      simp only [map_add, TensorProduct.tmul_add, Finset.sum_add_distrib]
      rw [← hs, ← ht]
  have hη : η'.hom (1 : R) = ∑ i : Fin n, b i ⊗ₜ[R] d i := hdecomp (η'.hom (1 : R))
  have hsL : (λ_ (F.obj Y)).inv ≫ η' ▷ F.obj Y ≫ (α_ (F.obj Y) (F.obj D) (F.obj Y)).hom ≫
      F.obj Y ◁ ε' ≫ (ρ_ (F.obj Y)).hom = 𝟙 (F.obj Y) := by
    have h : (λ_ Y).inv ≫ η_ Y D ▷ Y ≫ (α_ Y D Y).hom ≫ Y ◁ ε_ Y D ≫ (ρ_ Y).hom = 𝟙 Y := by
      rw [ExactPairing.evaluation_coevaluation_assoc, Iso.inv_hom_id_assoc, Iso.inv_hom_id]
    have hm := congrArg F.map h
    simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
      Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor_inv,
      Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator,
      CategoryTheory.Functor.map_id] at hm
    rw [← hm]
    simp only [η', ε', MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
      Category.assoc, Functor.Monoidal.μ_δ_assoc]
  have hsR : (ρ_ (F.obj D)).inv ≫ F.obj D ◁ η' ≫ (α_ (F.obj D) (F.obj Y) (F.obj D)).inv ≫
      ε' ▷ F.obj D ≫ (λ_ (F.obj D)).hom = 𝟙 (F.obj D) := by
    have h : (ρ_ D).inv ≫ D ◁ η_ Y D ≫ (α_ D Y D).inv ≫ ε_ Y D ▷ D ≫ (λ_ D).hom = 𝟙 D := by
      rw [ExactPairing.coevaluation_evaluation_assoc, Iso.inv_hom_id_assoc, Iso.inv_hom_id]
    have hm := congrArg F.map h
    simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
      Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_rightUnitor_inv,
      Functor.Monoidal.map_leftUnitor, Functor.Monoidal.map_associator_inv,
      CategoryTheory.Functor.map_id] at hm
    rw [← hm]
    simp only [η', ε', MonoidalCategory.whiskerLeft_comp, MonoidalCategory.comp_whiskerRight,
      Category.assoc, Functor.Monoidal.μ_δ_assoc]
  have horth : ∀ i j : Fin n, ε'.hom (d i ⊗ₜ[R] b j) = if i = j then 1 else 0 := by
    intro i j
    have hx := congrArg (fun φ : F.obj Y ⟶ F.obj Y => (b.coord i) (φ.hom (b j))) hsL
    have key : ∀ t : F.obj Y ⊗[R] F.obj D,
        (ρ_ (F.obj Y)).hom.hom ((F.obj Y ◁ ε').hom
          ((α_ (F.obj Y) (F.obj D) (F.obj Y)).hom.hom (t ⊗ₜ[R] b j))) =
        TensorProduct.rid R (F.obj Y)
          ((LinearMap.lTensor (F.obj Y) ε'.hom)
            (TensorProduct.assoc R (F.obj Y) (F.obj D) (F.obj Y) (t ⊗ₜ[R] b j))) := fun _ => rfl
    have h0 : (λ_ (F.obj Y)).inv.hom (b j) = (1 : R) ⊗ₜ[R] b j := rfl
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, h0, ModuleCat.hom_id,
      LinearMap.id_apply] at hx
    have hx' := (congrArg (b.coord i) (key (η'.hom (1 : R)))).symm.trans hx
    rw [hη] at hx'
    simp only [TensorProduct.sum_tmul, map_sum, TensorProduct.assoc_tmul, LinearMap.lTensor_tmul,
      TensorProduct.rid_tmul, map_smul, Basis.coord_apply, Basis.repr_self,
      Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero] at hx'
    rw [Finset.sum_ite_eq' Finset.univ i] at hx'
    simpa [eq_comm] using hx'
  have hspan : ∀ z : F.obj D, ∑ i : Fin n, (ε'.hom (z ⊗ₜ[R] b i)) • d i = z := by
    intro z
    have hz := congrArg (fun φ : F.obj D ⟶ F.obj D => φ.hom z) hsR
    have key : ∀ t : F.obj Y ⊗[R] F.obj D,
        (λ_ (F.obj D)).hom.hom ((ε' ▷ F.obj D).hom
          ((α_ (F.obj D) (F.obj Y) (F.obj D)).inv.hom (z ⊗ₜ[R] t))) =
        TensorProduct.lid R (F.obj D)
          ((LinearMap.rTensor (F.obj D) ε'.hom)
            ((TensorProduct.assoc R (F.obj D) (F.obj Y) (F.obj D)).symm (z ⊗ₜ[R] t))) := fun _ => rfl
    have h0 : (ρ_ (F.obj D)).inv.hom z = z ⊗ₜ[R] (1 : R) := rfl
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, h0, ModuleCat.hom_id,
      LinearMap.id_apply] at hz
    have hz' := (key (η'.hom (1 : R))).symm.trans hz
    rw [hη] at hz'
    simpa only [TensorProduct.tmul_sum, map_sum, TensorProduct.assoc_symm_tmul,
      LinearMap.rTensor_tmul, TensorProduct.lid_tmul] using hz'
  refine Basis.mk (v := d) ?_ ?_
  · rw [Fintype.linearIndependent_iff]
    intro c hc j
    let evalJ : F.obj D →ₗ[R] R := ε'.hom ∘ₗ (TensorProduct.mk R (F.obj D) (F.obj Y)).flip (b j)
    have hj := congrArg evalJ hc
    simp only [evalJ, map_sum, map_smul, map_zero, LinearMap.comp_apply, LinearMap.flip_apply,
      TensorProduct.mk_apply, horth, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true] at hj
    exact hj
  · intro z _
    rw [← hspan z]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

/-- **Exterior-level fibre sizes `1, 2, 1` in degree two under N0 and N2.** -/
theorem NoetherAxioms.exterior_ranks_of_degree_two [Nontrivial R] {V E₀ E₁ E₂ : C}
    {SV : VolumeForm V} (hV : NoetherAxioms F SV) (h2 : SV.degree = 2) {nV : ℕ}
    (bV : Basis (Fin nV) R (F.obj V)) (i₀ : E₀ ≅ 𝟙_ C) (i₁ : E₁ ≅ V) (i₂ : E₂ ≅ 𝟙_ C) :
    nV = 2 ∧
    Nonempty (Basis (Fin (Nat.choose 2 0)) R (F.obj E₀)) ∧
    Nonempty (Basis (Fin (Nat.choose 2 1)) R (F.obj E₁)) ∧
    Nonempty (Basis (Fin (Nat.choose 2 2)) R (F.obj E₂)) := by
  obtain rfl := hV.letters_of_degree_two F h2 bV
  exact ⟨rfl,
    ⟨(unitBasis F).map (F.mapIso i₀.symm).toLinearEquiv⟩,
    ⟨bV.map (F.mapIso i₁.symm).toLinearEquiv⟩,
    ⟨(unitBasis F).map (F.mapIso i₂.symm).toLinearEquiv⟩⟩

/-- **Exterior-level fibre sizes `1, 3, 3, 1` in degree three under N0, N2 and volume duality
(`E₂ ≅ W'`).** Three letters (`nW = 3`) and non-self-duality follow from `SW.degree = 3` under N0
and N2, and the dual-fibre basis gives three states at level two as well (`rem:sm-axioms-account`). -/
theorem NoetherAxioms.exterior_ranks_of_degree_three [Nontrivial R] {W W' E₀ E₁ E₂ E₃ : C}
    [ExactPairing W W'] {SW : VolumeForm W} (hW : NoetherAxioms F SW) (h3 : SW.degree = 3)
    {nW : ℕ} (bW : Basis (Fin nW) R (F.obj W))
    (i₀ : E₀ ≅ 𝟙_ C) (i₁ : E₁ ≅ W) (i₂ : E₂ ≅ W') (i₃ : E₃ ≅ 𝟙_ C) :
    nW = 3 ∧
    (∀ e c, ¬ Snakes (Y := W) e c) ∧
    Nonempty (Basis (Fin (Nat.choose 3 0)) R (F.obj E₀)) ∧
    Nonempty (Basis (Fin (Nat.choose 3 1)) R (F.obj E₁)) ∧
    Nonempty (Basis (Fin (Nat.choose 3 2)) R (F.obj E₂)) ∧
    Nonempty (Basis (Fin (Nat.choose 3 3)) R (F.obj E₃)) := by
  obtain ⟨rfl, hns⟩ := hW.letters_of_degree_three F h3 bW
  exact ⟨rfl, hns,
    ⟨(unitBasis F).map (F.mapIso i₀.symm).toLinearEquiv⟩,
    ⟨bW.map (F.mapIso i₁.symm).toLinearEquiv⟩,
    ⟨(dualBasis_of_exactPairing F bW).map (F.mapIso i₂.symm).toLinearEquiv⟩,
    ⟨(unitBasis F).map (F.mapIso i₃.symm).toLinearEquiv⟩⟩

end RankFromNoether

section Strand

variable {R : Type w} [CommRing R] {B : Type u₀} [Category.{v₀} B] [MonoidalCategory B] [BraidedCategory B]
  {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]
  [Preadditive C] [Linear R C] (G : B ⥤ C) (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- **Fundamental strand** of degree `k`: a volume form of degree `k` with N0, N1, N2, W2 and W3. -/
structure FundamentalStrand (Y : B) where
  /-- The volume form. -/
  form : VolumeForm (G.obj Y)
  /-- One turn of the strand in time. -/
  turn : Rˣ
  /-- The value of a crossing on the volume form. -/
  crossing : R
  /-- **N0 (Continuum)** and **N2 (One volume)**. -/
  noether : NoetherAxioms F form
  /-- **N1 (No hidden symmetry)**. -/
  hidden : HiddenFree (G.obj Y)
  /-- **W2 (Antisymmetry)**. -/
  antisymmetric : Antisymmetric form turn crossing
  /-- **W3 (Chirality)**: one strand carried once around another is not the identity. -/
  chirality : (G ⋙ F).map ((β_ Y Y).hom ≫ (β_ Y Y).hom) ≠ 𝟙 ((G ⋙ F).obj (Y ⊗ Y))

namespace FundamentalStrand

variable {G F} {Y : B} (S : FundamentalStrand G F Y)

/-- The degree of a fundamental strand. -/
def degree : ℕ := S.form.degree

include S in
/-- Chirality needs a nonzero ring. -/
theorem nontrivial : Nontrivial R := by
  by_contra h
  haveI := not_nontrivial_iff_subsingleton.1 h
  refine S.chirality (ModuleCat.hom_ext (LinearMap.ext fun x => ?_))
  have : Subsingleton ((G ⋙ F).obj (Y ⊗ Y)) := Module.subsingleton R _
  exact Subsingleton.elim _ _

/-- The size of the fibre is the same over every residue field. -/
theorem letters_eq {n m : ℕ} (b : Basis (Fin n) R (F.obj (G.obj Y))) {κ : Type w} [CommRing κ] [Nontrivial κ] [Algebra R κ]
    (b' : Basis (Fin m) κ (κ ⊗[R] F.obj (G.obj Y))) : m = n := by
  have h := finrank_eq_card_basis b'
  rw [finrank_eq_card_basis (Algebra.TensorProduct.basis κ b)] at h
  simpa using h.symm

/-- **The size of a fundamental strand.** Let the fibre be free of rank `n` and let `k` be the degree.

1. If the strand has a pairing and a coform with the snake identities, then `n ≤ 2`.
2. `n ≤ k`. Over every residue field, `n = k` exactly when the partials of length `j` of the volume form span
   a space of dimension `k.choose j` for every `j`, and then the part of degree `t` of its ring has the dimension
   of the polynomials of degree `t` in `k` letters.
3. If `k = 2`, then `n = 2`. If `k = 3`, then `n = 3` and there is no such pairing. -/
theorem degree_and_size {n : ℕ} (b : Basis (Fin n) R (F.obj (G.obj Y))) :
    ((∃ e c, Snakes (Y := G.obj Y) e c) → n ≤ 2) ∧
    (n ≤ S.degree ∧ ∀ (p : PrimeSpectrum R) (m : ℕ) (b' : Basis (Fin m) p.asIdeal.ResidueField
      (p.asIdeal.ResidueField ⊗[R] F.obj (G.obj Y))), AxiomsAt F S.form b' →
        (n = S.degree ↔ ∀ j, finrank p.asIdeal.ResidueField
          (L (coefficients F _ b' S.form.coform) S.degree j) = S.degree.choose j) ∧
        (n = S.degree → ∀ t, finrank p.asIdeal.ResidueField ((formChain (coefficients F _ b' S.form.coform)
          S.degree).B t) = (S.degree - 1 + t).choose (S.degree - 1))) ∧
    (S.degree = 2 → n = 2) ∧
    (S.degree = 3 → n = 3 ∧ ∀ e c, ¬ Snakes (Y := G.obj Y) e c) := by
  have := S.nontrivial
  exact S.noether.degree_and_size F b

end FundamentalStrand

/-- **The degree of a fundamental strand bounds its rank**: the statement of the paper. Items 1 to 3 are
`FundamentalStrand.degree_and_size`. Item 4: if an object `Z` has a volume form of degree two and a basis `x₀`, `x₁`
of its fibre in which every coform of `Z` is `u x₀ ⊗ x₁ + v x₁ ⊗ x₀`, then it satisfies N0 and N2. -/
theorem fundamental_strand_degree {Y : B} (S : FundamentalStrand G F Y) {n : ℕ} (b : Basis (Fin n) R (F.obj (G.obj Y))) :
    (((∃ e c, Snakes (Y := G.obj Y) e c) → n ≤ 2) ∧
    (n ≤ S.degree ∧ ∀ (p : PrimeSpectrum R) (m : ℕ) (b' : Basis (Fin m) p.asIdeal.ResidueField
      (p.asIdeal.ResidueField ⊗[R] F.obj (G.obj Y))), AxiomsAt F S.form b' →
        (n = S.degree ↔ ∀ j, finrank p.asIdeal.ResidueField
          (L (coefficients F _ b' S.form.coform) S.degree j) = S.degree.choose j) ∧
        (n = S.degree → ∀ t, finrank p.asIdeal.ResidueField ((formChain (coefficients F _ b' S.form.coform)
          S.degree).B t) = (S.degree - 1 + t).choose (S.degree - 1))) ∧
    (S.degree = 2 → n = 2) ∧
    (S.degree = 3 → n = 3 ∧ ∀ e c, ¬ Snakes (Y := G.obj Y) e c)) ∧
    ∀ (Z : C) (T : VolumeForm Z), T.degree = 2 → ∀ x : Basis (Fin 2) R (F.obj Z),
      (∀ (e : Z ⊗ Z ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Z ⊗ Z), Snakes e c → ∃ u v : R,
        (Functor.OplaxMonoidal.δ F Z Z).hom (transcribed F Z (m := 1) c) =
          u • (x 0 ⊗ₜ[R] x 1) + v • (x 1 ⊗ₜ[R] x 0)) → NoetherAxioms F T :=
  ⟨S.degree_and_size b, fun _ T h2 x hx => noetherAxioms_of_two_letters F T h2 x hx⟩

end Strand

end MathlibExt.Noether
