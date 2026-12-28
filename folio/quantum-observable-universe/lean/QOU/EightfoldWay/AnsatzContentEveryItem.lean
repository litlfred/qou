import QOU.EightfoldWay.AnsatzContentDichotomy

/-!
# When a mass formula has content: every item in one theorem

`ansatz_content_every_item` states together the four items of the page.
-/

namespace QOU.Eightfold.AnsatzContent

/-- **When a mass formula has content.** -/
theorem ansatz_content_every_item {R : Type*} [CommRing R] :
    (∀ {p n : ℕ} (A : Ansatz R p n) (rel : Rel R n), (∀ v, rel (A v) = 0) →
      (Function.Surjective A → ∀ x, rel x = 0) ∧
      ((¬ ∀ x, rel x = 0) → ∃ x, ∀ v, A v ≠ x)) ∧
    (Nontrivial R →
      ((∀ v, gmoRel (R := R) (gmoAnsatz v) = 0) ∧ (¬ ∀ x, gmoRel (R := R) x = 0) ∧
        ¬ Function.Surjective (gmoAnsatz (R := R))) ∧
      (∀ v, decupletRel (R := R) (decupletAnsatz v) = 0) ∧ (¬ ∀ x, decupletRel (R := R) x = 0) ∧
        ¬ Function.Surjective (decupletAnsatz (R := R))) ∧
    ∀ d : R, Function.Surjective (fun v : Fin 2 → R => ![d + v 0, d * v 0 - v 1]) ∧
      ∀ rel : Rel R 2, (∀ v : Fin 2 → R, rel ![d + v 0, d * v 0 - v 1] = 0) → ∀ x, rel x = 0 :=
  ⟨fun _ _ h => ⟨fun hA => vacuous_of_forces_of_unconstraining hA h,
      fun hv => exists_unreachable_of_discriminating ⟨h, hv⟩⟩,
    fun _ => ⟨⟨gmoAnsatz_forces_gmoRel, gmoRel_not_vacuous, gmoAnsatz_not_unconstraining⟩,
      decupletAnsatz_forces_decupletRel, decupletRel_not_vacuous,
      decupletAnsatz_not_unconstraining⟩,
    fun d => ⟨nonetAnsatz_unconstraining d,
      fun _ h => vacuous_of_forces_of_unconstraining (nonetAnsatz_unconstraining d) h⟩⟩

end QOU.Eightfold.AnsatzContent
