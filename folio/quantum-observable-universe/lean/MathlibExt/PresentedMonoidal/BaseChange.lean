/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.PresentedMonoidal.Category
import Mathlib.Algebra.MonoidAlgebra.MapDomain

/-!
# Linear monoidal categories by generators and relations: extension of scalars

Let `K` be a commutative algebra over `R` such that `R → K` has an `R`-linear retraction. A
combination of strings over `R` that is a consequence of the relations over `K` is a consequence of
the relations over `R`.
-/

set_option autoImplicit false

namespace MathlibExt.PresentedMonoidal

noncomputable section

variable {R : Type*} [CommRing R] {A : Type*} {σ : Signature A}
variable (K : Type*) [CommRing K] [Algebra R K]

/-- Extension of scalars on combinations of strings. -/
def scal : PA R σ →+* PA K σ := MonoidAlgebra.mapRingHom _ (algebraMap R K)

theorem scal_single (m : FreeMonoid (Step σ)) (r : R) :
    scal K (MonoidAlgebra.single m r : PA R σ) = MonoidAlgebra.single m (algebraMap R K r) :=
  MonoidAlgebra.mapRingHom_single _ _ _

theorem scal_pth (π : List (Step σ)) : scal K (pth π : PA R σ) = pth π := by
  rw [pth, scal_single, map_one]; rfl

theorem scal_smul (r : R) (f : PA R σ) : scal K (r • f) = algebraMap R K r • scal K f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [smul_add, map_add, hf, hg, map_add, smul_add]
  | single m c =>
    rw [MonoidAlgebra.smul_single, scal_single, scal_single, MonoidAlgebra.smul_single, smul_eq_mul, map_mul]
    rfl

theorem scal_whiskA (a b : List A) (f : PA R σ) :
    scal K (whiskA a b f) = whiskA a b (scal K f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => simp only [map_add, hf, hg]
  | single m c => rw [whiskA_single, scal_single, scal_single, whiskA_single]

theorem scal_mem {x y : List A} {f : PA R σ} (hf : f ∈ supp R σ x y) : scal K f ∈ supp K σ x y := by
  refine supp_induction (P := fun f => scal K f ∈ supp K σ x y) (by simp) (fun f g hf hg => ?_)
    (fun c f hf => ?_) (fun π hπ => ?_) hf
  · beta_reduce at *; rw [map_add]; exact add_mem hf hg
  · beta_reduce at *; rw [scal_smul]; exact Submodule.smul_mem _ _ hf
  · beta_reduce; rw [scal_pth]; exact pth_mem_supp hπ

/-- The relations over an extension of scalars. -/
def Relations.scal (P : Relations R σ) : Relations K σ where
  Rel := P.Rel
  src := P.src
  tgt := P.tgt
  lhs ρ := PresentedMonoidal.scal K (P.lhs ρ)
  rhs ρ := PresentedMonoidal.scal K (P.rhs ρ)
  lhs_mem ρ := scal_mem K (P.lhs_mem ρ)
  rhs_mem ρ := scal_mem K (P.rhs_mem ρ)

variable {K}

/-- A linear retraction, coefficient by coefficient. -/
def retr (r : K →ₗ[R] R) : PA K σ →ₗ[R] PA R σ :=
  (MonoidAlgebra.coeffLinearEquiv R).symm.toLinearMap ∘ₗ Finsupp.mapRange.linearMap r ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv R).toLinearMap

theorem retr_smul_scal (r : K →ₗ[R] R) (c : K) (f : PA R σ) :
    retr r (c • scal K f) = r c • f := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, smul_add, map_add, hf, hg, smul_add]
  | single m d =>
    rw [scal_single, MonoidAlgebra.smul_single, MonoidAlgebra.smul_single]
    refine (congrArg MonoidAlgebra.ofCoeff (Finsupp.mapRange_single (f := r) (hf := map_zero r))).trans ?_
    rw [smul_eq_mul, smul_eq_mul, mul_comm c, ← Algebra.smul_def, map_smul, smul_eq_mul, mul_comm]
    rfl

/-- **Descent of relations** along an extension of scalars with a linear retraction. -/
theorem mem_rels_of_scal (r : K →ₗ[R] R) (hr : r 1 = 1) {P : Relations R σ} {x y : List A}
    {f : PA R σ} (hf : scal K f ∈ rels (P.scal K) x y) : f ∈ rels P x y := by
  have key : ∀ g ∈ rels (P.scal K) x y, ∀ c : K, retr r (c • g) ∈ rels P x y := by
    intro g hg
    induction hg using Submodule.span_induction with
    | mem g hg =>
      intro c
      obtain ⟨ρ, a, b, π, π', h1, h2, rfl⟩ := hg
      obtain ⟨ρ', e1, e2, e3⟩ : ∃ ρ' : Relator P, ρ.src = ρ'.src ∧ ρ.tgt = ρ'.tgt ∧
          ρ.rel = scal K ρ'.rel := by
        cases ρ with
        | given ρ => exact ⟨.given ρ, rfl, rfl, (map_sub (scal K) (P.lhs ρ) (P.rhs ρ)).symm⟩
        | ichg g g' m =>
          refine ⟨.ichg g g' m, rfl, rfl, ?_⟩
          rw [Relator.rel, Relator.rel, map_sub]
          exact congrArg₂ _ (scal_pth K _).symm (scal_pth K _).symm
      rw [e3, ← scal_pth (R := R) K π, ← scal_pth (R := R) K π', ← scal_whiskA, ← map_mul,
        ← map_mul, retr_smul_scal]
      exact Submodule.smul_mem _ _ (Submodule.subset_span
        ⟨ρ', a, b, π, π', e1 ▸ h1, e2 ▸ h2, rfl⟩)
    | zero => intro c; simp
    | add g g' _ _ h h' => intro c; rw [smul_add, map_add]; exact add_mem (h c) (h' c)
    | smul d g _ h => intro c; rw [smul_smul]; exact h _
  have := key _ hf 1
  rwa [retr_smul_scal, hr, one_smul] at this

end

end MathlibExt.PresentedMonoidal
