import MathlibExt.KoszulPair.QuantumForm
import MathlibExt.NoetherAxioms

/-!
# N0 and N2 for a strand with the quantum volume form, in every degree

Let the volume form of a strand have, in one basis of its fibre over `R`, the coefficients of `quantumForm p` with
units `p` of `R` (for quantum `SU(k)`: `p a b = q`). Then over every residue field of `R`

* `exact_of_quantumForm`: the chain of the volume form is exact (N2), and its ring grows like a power (N0);
* `noetherAxioms_iff_of_quantumForm`: for `k ≥ 3`, N0 and N2 hold exactly if the strand has no pairing with itself.

Nothing is asked of the `q`-integers.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint Module RegularRank

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C}

/-- The coefficients over a larger ring are the images of the coefficients over `R`. -/
theorem coeffRev_algebraMap (κ : Type w) [CommRing κ] [Algebra R κ] {X : Type*} (φ : X → (F.obj Y →ₗ[R] R)) :
    ∀ (m : ℕ) (w : List X) (z : F.obj (pow Y m)),
      coeffRev F Y (fun a => Algebra.linearMap R κ ∘ₗ φ a) m w z = algebraMap R κ (coeffRev F Y φ m w z)
  | 0, [], _ => (map_zero _).symm
  | 0, [_], _ => rfl
  | 0, _ :: _ :: _, _ => (map_zero _).symm
  | _ + 1, [], _ => (map_zero _).symm
  | m + 1, a :: w, z => by
    have h : TensorProduct.lift ((LinearMap.mul R κ).compl₁₂
        (coeffRev F Y (fun a => Algebra.linearMap R κ ∘ₗ φ a) m w) (Algebra.linearMap R κ ∘ₗ φ a)) =
        Algebra.linearMap R κ ∘ₗ TensorProduct.lift ((LinearMap.mul R R).compl₁₂ (coeffRev F Y φ m w) (φ a)) :=
      TensorProduct.ext' fun y z => by
        simp [coeffRev_algebraMap κ φ m w]
    exact LinearMap.congr_fun h _

variable {k : ℕ} (x : Basis (Fin k) R (F.obj Y))

omit [MonoidalCategory C] [F.Monoidal] in
theorem coordinates_basis (κ : Type w) [CommRing κ] [Algebra R κ] (a : Fin k) :
    coordinates F Y (Algebra.TensorProduct.basis κ x) a = Algebra.linearMap R κ ∘ₗ x.coord a := by
  refine x.ext fun i => ?_
  change (Algebra.TensorProduct.basis κ x).coord a (1 ⊗ₜ[R] x i) = algebraMap R κ (x.repr (x i) a)
  rw [← Algebra.TensorProduct.basis_apply, Basis.coord_apply, Basis.repr_self, Basis.repr_self,
    Finsupp.single_apply, Finsupp.single_apply, apply_ite (algebraMap R κ), map_one, map_zero]

/-- The coefficients of the quantum form over every `R`-algebra. -/
theorem coefficients_of_quantumForm {m : ℕ} {ω : 𝟙_ C ⟶ pow Y m} {p : Fin k → Fin k → Rˣ}
    (h : ∀ w, coeffRev F Y x.coord m w.reverse (transcribed F Y ω) = quantumForm p w)
    (κ : Type w) [CommRing κ] [Algebra R κ] : coefficients F Y (Algebra.TensorProduct.basis κ x) ω =
      quantumForm fun a b => Units.map (algebraMap R κ : R →* κ) (p a b) := by
  funext w
  have e : coordinates F Y (Algebra.TensorProduct.basis κ x) = fun a => Algebra.linearMap R κ ∘ₗ x.coord a :=
    funext (coordinates_basis F x κ)
  rw [coefficients, e, coeffRev_algebraMap, h, quantumForm, quantumForm, map_partialForm]

/-- **N2, and N0 for the ring of the volume form**, over every nonzero `R`-algebra. -/
theorem exact_of_quantumForm (S : VolumeForm Y) (hk : S.degree = k) {p : Fin k → Fin k → Rˣ}
    (h : ∀ w, coeffRev F Y x.coord _ w.reverse (transcribed F Y S.coform) = quantumForm p w)
    (κ : Type w) [CommRing κ] [Nontrivial κ] [Algebra R κ] :
    (formChain (coefficients F Y (Algebra.TensorProduct.basis κ x) S.coform) S.degree).Exact S.degree ∧
      (formChain (coefficients F Y (Algebra.TensorProduct.basis κ x) S.coform) S.degree).Continuum := by
  rw [coefficients_of_quantumForm F x h, hk]
  exact ⟨formChain_exact _, formChain_continuum _⟩

/-- **N0 and N2 in every degree**, for a strand without a pairing with itself. -/
theorem noetherAxioms_of_quantumForm (S : VolumeForm Y) (hk : S.degree = k) {p : Fin k → Fin k → Rˣ}
    (h : ∀ w, coeffRev F Y x.coord _ w.reverse (transcribed F Y S.coform) = quantumForm p w)
    (hp : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), ¬ Snakes e c) : NoetherAxioms F S := fun P =>
  have hs := exact_of_quantumForm F x S hk h P.asIdeal.ResidueField
  ⟨k, Algebra.TensorProduct.basis _ x, hs.2, fun e c hc => absurd hc (hp e c), hs.1⟩

/-- **From degree three on**, a strand with the quantum volume form satisfies N0 and N2 exactly if it has no
pairing with itself. -/
theorem noetherAxioms_iff_of_quantumForm [Nontrivial R] (S : VolumeForm Y) (hk : S.degree = k) (h3 : 3 ≤ k)
    {p : Fin k → Fin k → Rˣ}
    (h : ∀ w, coeffRev F Y x.coord _ w.reverse (transcribed F Y S.coform) = quantumForm p w) :
    NoetherAxioms F S ↔ ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), ¬ Snakes e c :=
  ⟨fun hS e c hs => by have := (hS.degree_and_size F x).1 ⟨e, c, hs⟩; omega, noetherAxioms_of_quantumForm F x S hk h⟩

end MathlibExt.Noether
