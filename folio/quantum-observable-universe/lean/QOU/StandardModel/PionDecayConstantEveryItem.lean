import QOU.StandardModel.PionDecayConstantUndetermined

/-!
# The chiral relations leave the decay constant of the pion free: every item in one theorem

`pion_decay_constant_every_item` states together the four items of the page, for `Relations`, the
ten leading-order chiral relations of the page over a background.
-/

namespace QOU.StandardModel.PionDecayConstantUndetermined

/-- **The chiral relations leave the decay constant of the pion free.** -/
theorem pion_decay_constant_every_item :
    (∀ {R : Type*} [CommRing R] (b : Background R),
      (IsUnit (2 : R) → IsUnit (3 : R) → IsUnit b.p → IsUnit b.mq → IsUnit (b.mN + b.mpi) →
        IsUnit b.Mrho → ∀ f : R, IsUnit f → ∃! u : Unknowns R, Relations b u ∧ u.f = f) ∧
      (∀ u : Unknowns R, Relations b u → IsUnit b.mN → IsUnit u.g → ∀ c : R,
        u.f = c * b.mN ↔ c * u.g = b.gA) ∧
      (IsUnit (6 : R) → ∀ u v : Unknowns R, Relations b u → Relations b v →
        u.chi * v.f ^ 2 = v.chi * u.f ^ 2)) ∧
    (∀ {R : Type*} [CommRing R] [PartialOrder R] [IsStrictOrderedRing R] (p : R), 0 < p →
      ¬ ∃ φ : Background R → R, ∀ (b : Background R) (u : Unknowns R), b.p = p → 0 < u.f →
        Relations b u → u.f = φ b) :=
  ⟨fun b => ⟨fun h2 h3 hp hq hD hM _ hf => existsUnique_solution b h2 h3 hp hq hD hM hf,
      fun _ h hN hg c => reading_iff_coupling h hN hg c,
      fun h6 _ _ hu hv => susceptibility_ratio hu hv h6⟩,
    fun _ hp => not_function_of_background hp⟩

end QOU.StandardModel.PionDecayConstantUndetermined
