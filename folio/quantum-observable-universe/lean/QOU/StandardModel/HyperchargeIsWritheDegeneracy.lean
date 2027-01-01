import HeckeTemperleyLieb.BraidedStrandAction
import HeckeTemperleyLieb.ConjugationGroupoidRealization

/-!
# What `conj:sm-hypercharge-invariant` asserts

The conjecture asks for functions `I₃, Y` on the states of a groupoid, constant along arrows, with
`Q = I₃ + Y/2` and `Y` not a function of the writhe `w`. Nothing fixes `I₃`.

* `hypercharge_exists_iff`: for a charge `Q` constant along arrows, such `I₃, Y` exist if and only
  if two states with no arrow between them have equal writhe.
* `conjugation_hypercharge_iff`: on the conjugation groupoid of a group, with `w` a homomorphism
  to `ℤ`, they exist if and only if `w` is not injective.
* `braid_hypercharge`, `braidTwo_no_hypercharge`: with `w` the exponent sum, they exist for braids
  on three or more strands, and do not exist on two strands, for every invariant charge `Q`.

So the statement is a property of the writhe alone. It puts no condition on the value of `Y`, and a
proof of it is no evidence for a weak hypercharge.

-- Ref: [leitner2026] conj:sm-hypercharge-invariant
-/

set_option autoImplicit false

namespace QOU.StandardModel.HyperchargeIsWritheDegeneracy

open CategoryTheory QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.HeckeTemperleyLieb.ConjugationGroupoid

universe u v

/-- The content field of the class `HyperchargeInvariant`. -/
def HasHypercharge (S : Type u) [Groupoid.{v} S] (Q : S → ℚ) (w : S → ℤ) : Prop :=
  ∃ I3 Y : S → ℚ,
    (∀ {X X' : S}, (X ⟶ X') → I3 X = I3 X') ∧
    (∀ {X X' : S}, (X ⟶ X') → Y X = Y X') ∧
    (∀ X, Q X = I3 X + Y X / 2) ∧
    ¬∃ f : ℤ → ℚ, ∀ X, Y X = f (w X)

/-- **The statement is writhe degeneracy.** -/
theorem hypercharge_exists_iff {S : Type u} [Groupoid.{v} S] (Q : S → ℚ) (w : S → ℤ)
    (hQ : ∀ {X X' : S}, (X ⟶ X') → Q X = Q X') :
    HasHypercharge S Q w ↔ ∃ X₀ X₁ : S, w X₀ = w X₁ ∧ IsEmpty (X₀ ⟶ X₁) := by
  constructor
  · rintro ⟨_, Y, _, hY, _, hnf⟩
    by_contra hall
    push Not at hall
    apply hnf
    refine ⟨Function.extend w Y 0, fun X => ?_⟩
    have hfac : Function.FactorsThrough Y w := fun a b hab => by
      obtain ⟨f⟩ := hall a b hab
      exact hY f
    exact (hfac.extend_apply 0 X).symm
  · rintro ⟨X₀, X₁, hw, hsep⟩
    have horb : ∀ {X X' : S}, (X ⟶ X') → (Nonempty (X₀ ⟶ X) ↔ Nonempty (X₀ ⟶ X')) :=
      fun f => ⟨fun ⟨g⟩ => ⟨g ≫ f⟩, fun ⟨g⟩ => ⟨g ≫ Groupoid.inv f⟩⟩
    let Y : S → ℚ := Set.indicator {X | Nonempty (X₀ ⟶ X)} fun _ => 2
    have hin : ∀ X, Nonempty (X₀ ⟶ X) → Y X = 2 := fun _ h =>
      Set.indicator_of_mem (s := {X | Nonempty (X₀ ⟶ X)}) h _
    have hout : ∀ X, ¬Nonempty (X₀ ⟶ X) → Y X = 0 := fun _ h =>
      Set.indicator_of_notMem (s := {X | Nonempty (X₀ ⟶ X)}) h _
    have hY : ∀ {X X' : S}, (X ⟶ X') → Y X = Y X' := fun {X X'} f => by
      by_cases h : Nonempty (X₀ ⟶ X)
      · rw [hin X h, hin X' ((horb f).1 h)]
      · rw [hout X h, hout X' fun h' => h ((horb f).2 h')]
    refine ⟨fun X => Q X - Y X / 2, Y, fun f => ?_, hY, fun X => ?_, ?_⟩
    · simp only [hQ f, hY f]
    · exact (sub_add_cancel _ _).symm
    · rintro ⟨g, hg⟩
      have h0 : (2 : ℚ) = g (w X₀) := (hin X₀ ⟨𝟙 X₀⟩).symm.trans (hg X₀)
      have h1 : (0 : ℚ) = g (w X₁) := (hout X₁ (not_nonempty_iff.2 hsep)).symm.trans (hg X₁)
      rw [← hw, ← h0] at h1
      exact absurd h1 (by norm_num)

section Conjugation

variable {G : Type u} [Group G]

/-- The writhe of a state: the exponent sum of its group element. -/
def writheOf (e : G →* Multiplicative ℤ) (X : ConjGroupoid G) : ℤ :=
  Multiplicative.toAdd (e X.back)

/-- On the conjugation groupoid of `G`, a hypercharge in the sense of the conjecture exists if and
only if the writhe homomorphism is not injective. -/
theorem conjugation_hypercharge_iff (e : G →* Multiplicative ℤ) (Q : ConjGroupoid G → ℚ)
    (hQ : ∀ {X X' : ConjGroupoid G}, (X ⟶ X') → Q X = Q X') :
    HasHypercharge (ConjGroupoid G) Q (writheOf e) ↔ ¬Function.Injective e := by
  rw [hypercharge_exists_iff Q (writheOf e) hQ]
  constructor
  · rintro ⟨X₀, X₁, hw, hsep⟩ he
    have hb : X₀.back = X₁.back := he (Multiplicative.toAdd.injective hw)
    exact hsep.false (Functor.Elements.homMk (1 : ConjAct G) (by
      change (1 : ConjAct G) • X₀.back = X₁.back
      rw [one_smul, hb]))
  · intro he
    rw [injective_iff_map_eq_one] at he
    push Not at he
    obtain ⟨g, hg, hg1⟩ := he
    refine ⟨state 1, state g, ?_, ⟨fun f => hg1 ?_⟩⟩
    · change Multiplicative.toAdd (e 1) = Multiplicative.toAdd (e g)
      rw [hg, map_one]
    · let c : ConjAct G := f.hom
      have hf : c • (1 : G) = g := f.map_val
      rw [ConjAct.smul_def] at hf
      simpa using hf.symm

end Conjugation

/-- On three or more strands the exponent sum is not injective: `σ₀` and `σ₁` have the same one. -/
theorem exponentSum_not_injective (n : ℕ) : ¬Function.Injective (exponentSum (n + 2)) := by
  intro h
  have hσ : (σ 0 : BraidGroup (n + 2)) = σ 1 := h (by rw [exponentSum_σ, exponentSum_σ])
  have hp := congrArg (fun b => braidPerm (n + 2) b 0) hσ
  simp only [braidPerm_σ] at hp
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def] at hp
  simp only [Fin.ext_iff] at hp
  have h2 : 2 % (n + 2 + 1) = 2 := Nat.mod_eq_of_lt (by omega)
  simp [h2] at hp

/-- **Three or more strands: the statement holds** for every invariant charge. -/
theorem braid_hypercharge (n : ℕ) (Q : ConjGroupoid (BraidGroup (n + 2)) → ℚ)
    (hQ : ∀ {X X' : ConjGroupoid (BraidGroup (n + 2))}, (X ⟶ X') → Q X = Q X') :
    HasHypercharge (ConjGroupoid (BraidGroup (n + 2))) Q (writheOf (exponentSum (n + 2))) :=
  (conjugation_hypercharge_iff _ Q hQ).2 (exponentSum_not_injective n)

/-- On two strands the exponent sum is injective. -/
theorem exponentSum_one_injective : Function.Injective (exponentSum 1) := by
  have hinv : ((zpowersHom (BraidGroup 1)) (σ 0)).comp (exponentSum 1) = MonoidHom.id _ := by
    apply PresentedGroup.ext
    intro i
    have hi : i = 0 := Subsingleton.elim _ _
    subst hi
    change zpowersHom (BraidGroup 1) (σ 0) (exponentSum 1 (σ 0)) = σ 0
    rw [exponentSum_σ]
    simp
  exact Function.LeftInverse.injective (g := zpowersHom (BraidGroup 1) (σ 0))
    fun b => DFunLike.congr_fun hinv b

/-- **Two strands: the statement fails** for every invariant charge. -/
theorem braidTwo_no_hypercharge (Q : ConjGroupoid (BraidGroup 1) → ℚ)
    (hQ : ∀ {X X' : ConjGroupoid (BraidGroup 1)}, (X ⟶ X') → Q X = Q X') :
    ¬HasHypercharge (ConjGroupoid (BraidGroup 1)) Q (writheOf (exponentSum 1)) :=
  fun h => (conjugation_hypercharge_iff _ Q hQ).1 h exponentSum_one_injective

end QOU.StandardModel.HyperchargeIsWritheDegeneracy
