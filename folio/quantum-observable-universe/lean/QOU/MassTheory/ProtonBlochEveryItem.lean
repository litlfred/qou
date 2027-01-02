import QOU.MassTheory.ProtonBlochRelation

/-!
# The proton identity before the archimedean step: every item in one theorem

`proton_bloch_every_item` states together the four items of the page. `letterClass ζ` is the class
`4[ζ]`, `fig8Class ζ` is `2[ζ]`, and `ProtonBlochRelation` is the identity of the page together with
its two hypotheses, `ħ_q` a unit and `ζ² - ζ + 1 = 0`.
-/

namespace QOU.MassTheory.ProtonRelation

open QOU.Archimedean.PreArchimedeanBloch QOU.MassTheory.MuonRelation

/-- **The proton identity before the archimedean step.** -/
theorem proton_bloch_every_item {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E] (q mE fBor hi : K) (ζ : F)
    (hq : hbarQ q * hi = 1) (hζ : ζ ^ 2 - ζ + 1 = 0) :
    letterClass ζ ∈ BlochGroup F ∧
    (∀ (ι : PreBloch F →+ E) (π : E), ProtonBlochRelation q mE fBor ζ ι π →
      ∀ r : E →+ K, (∀ (k : K) (x : E), r (algebraMap K E k * x) = k * r x) → r 1 = 1 →
        r π = mE * r (ι (letterClass ζ)) * fBor * hi ^ 2 - 12 * mE) ∧
    (∀ (ι : PreBloch F →+ K) (π : K),
      π = mE * ι (letterClass ζ) * fBor * hi ^ 2 - 12 * mE ↔
        ProtonBlochRelation q mE fBor ζ ι π) ∧
    (∀ (ι : PreBloch F →+ E) (μ π : E), MuonBlochRelation q mE ζ ι μ →
      (ProtonBlochRelation q mE fBor ζ ι π ↔
        π = algebraMap K E (2 * fBor) * μ - algebraMap K E (12 * mE))) ∧
    ∀ ι : PreBloch F →+ E, ProtonBlochRelation q mE fBor ζ ι
      (algebraMap K E (2 * fBor) * (algebraMap K E (hi ^ 2 * mE) * ι (fig8Class ζ)) -
        algebraMap K E (12 * mE)) := by
  have hu : IsUnit (hbarQ q) := ⟨⟨_, hi, hq, by rw [mul_comm]; exact hq⟩, rfl⟩
  have hinv : Ring.inverse (hbarQ q ^ 2) = hi ^ 2 := by
    have h := Ring.inverse_mul_cancel _ (hu.pow 2)
    have h2 : hbarQ q ^ 2 * hi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    linear_combination hi ^ 2 * h - Ring.inverse (hbarQ q ^ 2) * h2
  refine ⟨letterClass_mem_blochGroup hζ, fun ι π h r hr h1 => ?_, fun ι π => ⟨fun h => ?_,
    fun h => ?_⟩, fun ι μ π hμ => ⟨fun h => h.eq_two_pin hμ, ?_⟩, fun ι => ?_⟩
  · rw [← hinv]; exact h.toProtonIdentity r hr h1
  · exact ProtonBlochRelation.of_protonIdentity hu hζ (by rw [hinv]; exact h)
  · rw [← hinv]
    exact h.toProtonIdentity (AddMonoidHom.id K) (fun _ _ => rfl) rfl
  · rintro rfl
    exact protonBlochRelation_of_muon hμ
  · rw [← hinv]; exact protonBlochRelation_of_isUnit fBor ι hu hζ

end QOU.MassTheory.ProtonRelation
