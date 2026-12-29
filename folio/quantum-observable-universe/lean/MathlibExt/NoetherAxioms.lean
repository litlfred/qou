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

`FundamentalStrand` collects them with antisymmetry (W2) and chirality (W3).
`FundamentalStrand.degree_and_size`: the size of the fibre is at most the degree, with equality only for the
ranks of the polynomial ring; it is the degree for `k = 2, 3`; a strand of degree three is not its own
antistrand.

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
  haveI := S.nontrivial
  obtain ⟨p⟩ : Nonempty (PrimeSpectrum R) := inferInstance
  obtain ⟨m, b', h⟩ := S.noether p
  obtain rfl := letters_eq b b'
  have one : (∃ e c, Snakes (Y := G.obj Y) e c) → m ≤ 2 := fun ⟨e, c, hs⟩ => by
    simpa using card_le_two_of_continuum _ (h.continuum_pairing e c hs)
  have three : S.degree = 3 → m = 3 := fun h3 => by
    have h3' : S.form.degree = 3 := h3
    have he := h.exact; have hc := h.continuum
    rw [h3'] at he hc
    simpa using card_eq_three he hc
  refine ⟨one, ⟨?_, fun q m' b'' h' => ?_⟩, fun h2 => ?_,
    fun h3 => ⟨three h3, fun e c hs => ?_⟩⟩
  · change m ≤ S.form.degree
    simpa using card_le_degree h.exact h.continuum
  · obtain rfl := letters_eq b b''
    have := ranks_binomial h'.exact h'.continuum
    rw [Fintype.card_fin] at this
    exact ⟨this, fun hn t => sizes_binomial (m := S.form.index + 1) h'.exact h'.continuum
      ((Fintype.card_fin _).trans hn) t⟩
  · have h2' : S.form.degree = 2 := h2
    have he := h.exact; have hc := h.continuum
    rw [h2'] at he hc
    simpa using card_eq_two he hc
  · have := one ⟨e, c, hs⟩; have := three h3; omega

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
