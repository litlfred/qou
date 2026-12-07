import MathlibExt.SolutionTorsor
import Mathlib.Algebra.Group.Action.Pretransitive
import Mathlib.Algebra.AddTorsor.Defs
import Mathlib.Algebra.Group.TypeTags.Basic

/-!
# Bridges from `IsSolutionTorsor` to Mathlib's action infrastructure

`IsSolutionTorsor G X` is shown equivalent to Mathlib's `MulAction.IsPretransitive`, plus nonempty,
plus trivial stabilisers. Mathlib has no multiplicative torsor class (its `AddTorsor` is additive
only), so these are the connecting lemmas. Sorry-free, generic, no instance of a nontrivial torsor.
-/

namespace MathlibExt.SolutionTorsor

variable {G : Type*} {X : Type*} [Group G] [MulAction G X]

theorem isSolutionTorsor_iff :
    IsSolutionTorsor G X ↔
      Nonempty X ∧ MulAction.IsPretransitive G X ∧
        ∀ x : X, MulAction.stabilizer G x = ⊥ := by
  constructor
  · intro h
    refine ⟨h.nonempty, ⟨fun x y => IsSolutionTorsor.transitive x y⟩, fun x => ?_⟩
    rw [Subgroup.eq_bot_iff_forall]
    intro g hg
    exact h.free g x hg
  · rintro ⟨hn, hp, hs⟩
    refine ⟨hn, fun g x hx => ?_, fun x y => hp.exists_smul_eq x y⟩
    have : g ∈ MulAction.stabilizer G x := hx
    rw [hs x] at this
    exact (Subgroup.mem_bot.mp this)

/-- A torsor is pretransitive in Mathlib's sense. -/
instance (priority := 100) [IsSolutionTorsor G X] : MulAction.IsPretransitive G X :=
  ⟨fun x y => IsSolutionTorsor.transitive x y⟩

theorem IsSolutionTorsor.stabilizer_eq_bot [IsSolutionTorsor G X] (x : X) :
    MulAction.stabilizer G x = ⊥ :=
  ((isSolutionTorsor_iff.mp inferInstance).2.2) x

/-- Build a torsor from Mathlib's pretransitivity and trivial stabilisers. -/
theorem IsSolutionTorsor.of_pretransitive [Nonempty X] [MulAction.IsPretransitive G X]
    (h : ∀ x : X, MulAction.stabilizer G x = ⊥) : IsSolutionTorsor G X :=
  isSolutionTorsor_iff.mpr ⟨inferInstance, inferInstance, h⟩

/-- Mathlib's additive torsor `AddTorsor A P` gives our torsor for `Multiplicative A`. -/
instance addTorsor_isSolutionTorsor (A P : Type*) [AddGroup A] [AddTorsor A P] :
    IsSolutionTorsor (Multiplicative A) P where
  nonempty := AddTorsor.nonempty
  free g x h := by
    have h' : Multiplicative.toAdd g +ᵥ x = (0 : A) +ᵥ x := by rw [zero_vadd]; exact h
    exact Multiplicative.toAdd.injective (vadd_right_cancel _ h')
  transitive x y := ⟨Multiplicative.ofAdd (y -ᵥ x), by
    show (y -ᵥ x) +ᵥ x = y
    exact vsub_vadd y x⟩

end MathlibExt.SolutionTorsor
