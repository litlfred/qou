import HeckeTemperleyLieb.GaugeHeckeBraidThreeFaithful

/-!
# Balanced-writhe neutral states on four or more strands

`BraidGroup m` is the braid group on `m + 1` strands and `heckeN m : BraidGroup m →* H_{m+1}(q)ˣ`
sends `σᵢ` to the generator `Tᵢ` of the Hecke algebra over `ℤ[q, q⁻¹]`. A braid is *neutral* when
`heckeN m` sends it to `1`.

* `heckeN`: the representation, for every number of strands; `heckeN_two` identifies `heckeN 2`
  with the representation of `B₃` whose injectivity is proved elsewhere.
* `exponentSum_of_neutral`: a neutral braid has writhe `0`, on any number of strands.
* `NoNeutralStateFourOrMore`: the statement of `conj:physics-sm-completeness-against-qou`. Every
  neutral braid on four or more strands has a split closure. It is a definition of a proposition,
  not an assertion: no instance and no proof is given here. The predicate "has a split closure" is
  a parameter, because link closures are not defined in this library.
* `noNeutralState_of_injective`: the statement follows when every `heckeN m` with `m ≥ 3` is
  injective, for every predicate that holds for the trivial braid.

No measured value enters.
-/

namespace QOU.StandardModel.NeutralStateHigherStrands

open QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree LaurentPolynomial

/-- The Hecke algebra on `m` generators (`m + 1` strands) over `ℤ[q, q⁻¹]`. -/
abbrev HN (m : ℕ) : Type := QOU.SchurWeyl.Hecke L q qi m

/-- The unit `Tᵢ`. -/
noncomputable def genN (m : ℕ) (i : Fin m) : (HN m)ˣ :=
  QOU.SchurWeyl.Hecke.σUnit L q qi m q_mul_qi i

theorem genN_relators (m : ℕ) : ∀ r ∈ braidRelators m, (FreeGroup.lift (genN m)) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    have hc : genN m i * genN m j = genN m j * genN m i := by
      apply Units.ext
      simpa [genN, QOU.SchurWeyl.Hecke.σUnit] using
        (QOU.SchurWeyl.Hecke.σ_commute L q qi m j i hij).symm
    rw [hc]; group
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of, mul_inv_eq_one]
    apply Units.ext
    simpa [genN, QOU.SchurWeyl.Hecke.σUnit] using QOU.SchurWeyl.Hecke.σ_braid L q qi m i h

/-- **The Hecke representation of the braid group on `m + 1` strands**, `σᵢ ↦ Tᵢ`. -/
noncomputable def heckeN (m : ℕ) : BraidGroup m →* (HN m)ˣ :=
  PresentedGroup.toGroup (genN_relators m)

theorem heckeN_σ (m : ℕ) (i : Fin m) : heckeN m (σ i) = genN m i :=
  PresentedGroup.toGroup.of _

/-- On three strands this is the representation of `GaugeHeckeBraidThreeFaithful`. -/
theorem heckeN_two : heckeN 2 = hecke := by
  apply PresentedGroup.ext
  intro i
  exact (heckeN_σ 2 i).trans (hecke_σ i).symm

/-- The character `Tᵢ ↦ q`. -/
noncomputable def charN (m : ℕ) : HN m →ₐ[L] L :=
  QOU.SchurWeyl.Hecke.lift L q qi m (fun _ => q)
    (fun _ => by simp only [smul_eq_mul, mul_one]; ring)
    (fun _ _ => rfl)
    (fun _ _ _ => rfl)

theorem charN_heckeN (m : ℕ) (g : BraidGroup m) :
    (Units.map (charN m : HN m →* L)) (heckeN m g) = zpowersHom Lˣ uq (exponentSum m g) := by
  have : (Units.map (charN m : HN m →* L)).comp (heckeN m)
      = (zpowersHom Lˣ uq).comp (exponentSum m) := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    change charN m ((heckeN m (σ i) : HN m)) = ((zpowersHom Lˣ uq (exponentSum m (σ i)) : Lˣ) : L)
    rw [heckeN_σ, exponentSum_σ]
    simp [genN, QOU.SchurWeyl.Hecke.σUnit, charN, uq]
  exact congrArg (fun f => f g) this

/-- **A neutral braid has writhe `0`**, on any number of strands. -/
theorem exponentSum_of_neutral (m : ℕ) (g : BraidGroup m) (h : heckeN m g = 1) :
    exponentSum m g = 1 := by
  have h1 := charN_heckeN m g
  rw [h, map_one] at h1
  have h2 : ((uq ^ (Multiplicative.toAdd (exponentSum m g)) : Lˣ) : L) = 1 := by
    have := congrArg (fun u : Lˣ => (u : L)) h1.symm
    simpa [zpowersHom_apply] using this
  rw [uq_zpow] at h2
  exact Multiplicative.toAdd.injective (T_eq_one h2)

/-- **The open statement.** Every neutral braid on four or more strands (`m ≥ 3` generators) has a
split closure. `Split m g` stands for "the closure of `g` is a split link". -/
def NoNeutralStateFourOrMore (Split : ∀ m : ℕ, BraidGroup m → Prop) : Prop :=
  ∀ m : ℕ, 3 ≤ m → ∀ g : BraidGroup m, heckeN m g = 1 → Split m g

/-- The open statement follows from injectivity of the Hecke representations on four or more
strands. The closure of the trivial braid on two or more strands is an unlink, so it is split. -/
theorem noNeutralState_of_injective (Split : ∀ m : ℕ, BraidGroup m → Prop)
    (hone : ∀ m : ℕ, 3 ≤ m → Split m 1)
    (hinj : ∀ m : ℕ, 3 ≤ m → Function.Injective (heckeN m)) :
    NoNeutralStateFourOrMore Split := by
  intro m hm g hg
  have : g = 1 := hinj m hm (hg.trans (map_one _).symm)
  rw [this]; exact hone m hm

end QOU.StandardModel.NeutralStateHigherStrands
