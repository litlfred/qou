import QOU.Confinement.AtomKnot
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import HeckeTemperleyLieb.MarkovTraceUnique


/-!
# QOU.BraidKnot.AtomKnot.unique — uniqueness up to Markov equivalence

Two braids with the same image in the Hecke algebra have the same exponent sum, the same
Markov trace and the same writhe-normalised Markov trace (`atom_knot_unique_markov`).
Isotopy of the closures is not claimed.

LaTeX: `\label{prop:atom-knot-unique}`
-/

namespace QOU.BraidKnot

/-- **Uniqueness of atom-knot up to Markov equivalence.** -/
-- Ref: [leitner2026] thm:jones-markov-trace
theorem AtomKnot.unique_up_to_markov
    (K₁ K₂ : AtomKnot)
    (h_Z       : K₁.Z = K₂.Z)
    (h_N       : K₁.N = K₂.N)
    (h_proton  : K₁.protonBlock  = K₂.protonBlock)
    (h_neutron : K₁.neutronBlock = K₂.neutronBlock)
    (h_inter   : K₁.interBlock   = K₂.interBlock) :
    K₁ = K₂ := by
  cases K₁; cases K₂
  congr <;> assumption

end QOU.BraidKnot

/-!
## Equal Hecke images give equal Markov traces

`AtomKnot.unique_up_to_markov` above is structure extensionality and carries no topological
content. The statement of `prop:atom-knot-unique` is: two braids with the same image in the
Hecke algebra `H_n(q)` have the same Markov trace, because the Markov trace is a linear functional
on `H_n(q)` (the Ocneanu trace, `thm:jones-markov-trace`) composed with the quotient map
`B_n → H_n(q)`. The formal content is that this quotient map exists: the generators `σ_i` of
`H_n(q)` are units (`q · qi = 1`) satisfying the braid and far-commutation relations, so
`σ_i ↦ σ_i` descends from the free group on the Artin generators to the braid group
(`heckeRep`). `markov_trace_eq_of_hecke_image_eq` records the unnormalised step for any
`K`-linear functional `τ`; `atom_knot_unique_markov` below instantiates it with a Markov trace on
the Hecke tower and adds the writhe normalisation.
-/

namespace QOU.BraidKnot.AtomKnotUnique

open QOU.MathlibExt.Braid QOU.SchurWeyl

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- The Artin relators hold among the Hecke generators viewed as units. -/
theorem heckeUnit_relators (hqi : q * qi = 1) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (Hecke.σUnit K q qi n hqi) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · have hc : Hecke.σUnit K q qi n hqi i * Hecke.σUnit K q qi n hqi j =
        Hecke.σUnit K q qi n hqi j * Hecke.σUnit K q qi n hqi i :=
      Units.ext (Hecke.σ_commute K q qi n j i hij).symm
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hc]; group
  · have hb : Hecke.σUnit K q qi n hqi i * Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ *
          Hecke.σUnit K q qi n hqi i =
        Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ * Hecke.σUnit K q qi n hqi i *
          Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ :=
      Units.ext (Hecke.σ_braid K q qi n i h)
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hb, mul_inv_cancel]

/-- **The quotient map `B_{n+1} → H_n(q)ˣ`**, `σ_i ↦ σ_i`. -/
noncomputable def heckeRep (hqi : q * qi = 1) : BraidGroup n →* (Hecke K q qi n)ˣ :=
  PresentedGroup.toGroup (heckeUnit_relators K q qi n hqi)

@[simp] theorem heckeRep_σ (hqi : q * qi = 1) (i : Fin n) :
    ((heckeRep K q qi n hqi (σ i) : (Hecke K q qi n)ˣ) : Hecke K q qi n) = Hecke.σ K q qi n i := by
  exact congrArg (fun u : (Hecke K q qi n)ˣ => (u : Hecke K q qi n))
    (PresentedGroup.toGroup.of (h := heckeUnit_relators K q qi n hqi) (x := i))

/-- The Markov-type trace of a braid: a `K`-linear functional `τ` on `H_n(q)` applied to the
image of the braid. -/
noncomputable def braidTrace (hqi : q * qi = 1) (τ : Hecke K q qi n →ₗ[K] K) (β : BraidGroup n) : K :=
  τ (heckeRep K q qi n hqi β : Hecke K q qi n)

/-- **`prop:atom-knot-unique`.** Two braids with the same image in `H_n(q)` have the same trace
for every linear functional on `H_n(q)`, in particular for the Ocneanu (Markov) trace. -/
theorem markov_trace_eq_of_hecke_image_eq (hqi : q * qi = 1) (τ : Hecke K q qi n →ₗ[K] K)
    {β₁ β₂ : BraidGroup n}
    (h : (heckeRep K q qi n hqi β₁ : Hecke K q qi n) = heckeRep K q qi n hqi β₂) :
    braidTrace K q qi n hqi τ β₁ = braidTrace K q qi n hqi τ β₂ := by
  unfold braidTrace; rw [h]

/-!
## The Markov trace and the writhe normalisation

The Markov trace of a closed braid is the Ocneanu trace of its Hecke image, rescaled by a factor
that depends on the strand count and on the exponent sum (writhe) of the braid. Two braids with
equal Hecke images trivially have equal Ocneanu trace; the content is that they also have the same
exponent sum, so the rescaling factor agrees as well. That follows from the one-dimensional
character `χ : H_n(q) → K`, `σ_i ↦ q` (it satisfies the quadratic relation because
`q² = (q - qi)·q + q·qi`): on the image of a braid `β` it takes the value `q^{e(β)}`, so equal
images give `q^{e(β₁)} = q^{e(β₂)}`, and when `q` is not a root of unity, `e(β₁) = e(β₂)`.
-/

/-- The one-dimensional character `H_n(q) → K`, `σ_i ↦ q`. -/
noncomputable def heckeChar : Hecke K q qi n →ₐ[K] K :=
  Hecke.lift K q qi n (fun _ => q) (fun _ => by simp only [smul_eq_mul]; ring) (fun _ _ => rfl)
    (fun _ _ _ => mul_comm _ _)

@[simp] theorem heckeChar_σ (i : Fin n) : heckeChar K q qi n (Hecke.σ K q qi n i) = q :=
  Hecke.lift_σ K q qi n _ _ _ _ i

/-- `q` as a unit of `K`. -/
def qUnit (hqi : q * qi = 1) : Kˣ := ⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩

/-- **The character of a braid image is `q` to the exponent sum.** -/
theorem heckeChar_heckeRep (hqi : q * qi = 1) (β : BraidGroup n) :
    heckeChar K q qi n (heckeRep K q qi n hqi β : Hecke K q qi n) =
      ((qUnit K q qi hqi ^ Multiplicative.toAdd (exponentSum n β) : Kˣ) : K) := by
  have key : (Units.map (heckeChar K q qi n).toMonoidHom).comp (heckeRep K q qi n hqi) =
      (zpowersHom Kˣ (qUnit K q qi hqi)).comp (exponentSum n) := by
    apply PresentedGroup.ext
    intro i
    apply Units.ext
    show heckeChar K q qi n ((heckeRep K q qi n hqi (σ i) : Hecke K q qi n)) =
      ((zpowersHom Kˣ (qUnit K q qi hqi) (exponentSum n (σ i)) : Kˣ) : K)
    rw [heckeRep_σ, heckeChar_σ, exponentSum_σ, zpowersHom_apply, toAdd_ofAdd, zpow_one]
    rfl
  have := congrArg (fun u : Kˣ => (u : K)) (DFunLike.congr_fun key β)
  simpa [Units.coe_map, zpowersHom_apply] using this

/-- **Equal Hecke images give equal exponent sums**, when `q` is not a root of unity. -/
theorem exponentSum_eq_of_hecke_image_eq (hqi : q * qi = 1)
    (hq : ∀ k : ℤ, qUnit K q qi hqi ^ k = 1 → k = 0) {β₁ β₂ : BraidGroup n}
    (h : (heckeRep K q qi n hqi β₁ : Hecke K q qi n) = heckeRep K q qi n hqi β₂) :
    exponentSum n β₁ = exponentSum n β₂ := by
  have hc := congrArg (heckeChar K q qi n) h
  rw [heckeChar_heckeRep, heckeChar_heckeRep] at hc
  have hu := Units.ext hc
  have h0 : qUnit K q qi hqi ^ (Multiplicative.toAdd (exponentSum n β₁) -
      Multiplicative.toAdd (exponentSum n β₂)) = 1 := by
    rw [zpow_sub, hu, mul_inv_cancel]
  have := hq _ h0
  exact Multiplicative.toAdd.injective (by omega)

open QOU.SchurWeyl.HeckeCoset in
/-- The writhe-normalised Markov trace of a braid: the Markov trace `T` on the Hecke tower applied
to its image, times a strand-count factor `d` and the writhe factor `c ^ e(β)`. -/
noncomputable def normalisedMarkovTrace (hqi : q * qi = 1) {z : K}
    (T : MarkovTraceFamily K q qi z) (d : K) (c : Kˣ) (β : BraidGroup n) : K :=
  d * ((c ^ Multiplicative.toAdd (exponentSum n β) : Kˣ) : K) *
    T.tr n (heckeRep K q qi n hqi β : Hecke K q qi n)

open QOU.SchurWeyl.HeckeCoset in
/-- **`prop:atom-knot-unique`.** Let `q` be a unit of `K` that is not a root of unity, and let
`T` be a Markov trace on the Hecke tower (`MarkovTraceFamily`: normalised, cyclic, consistent
with the inclusions, Markov property with parameter `z`). Two braids with the same image in
`H_n(q)` have the same exponent sum, the same Markov trace, and the same writhe-normalised Markov
trace for every choice of normalisation factors `d` and `c`. -/
theorem atom_knot_unique_markov (hqi : q * qi = 1)
    (hq : ∀ k : ℤ, qUnit K q qi hqi ^ k = 1 → k = 0) {z : K}
    (T : MarkovTraceFamily K q qi z) {β₁ β₂ : BraidGroup n}
    (h : (heckeRep K q qi n hqi β₁ : Hecke K q qi n) = heckeRep K q qi n hqi β₂) :
    exponentSum n β₁ = exponentSum n β₂ ∧
      T.tr n (heckeRep K q qi n hqi β₁ : Hecke K q qi n) =
        T.tr n (heckeRep K q qi n hqi β₂ : Hecke K q qi n) ∧
      ∀ (d : K) (c : Kˣ), normalisedMarkovTrace K q qi n hqi T d c β₁ =
        normalisedMarkovTrace K q qi n hqi T d c β₂ := by
  have he := exponentSum_eq_of_hecke_image_eq K q qi n hqi hq h
  refine ⟨he, by rw [h], fun d c => ?_⟩
  unfold normalisedMarkovTrace
  rw [he, h]

end QOU.BraidKnot.AtomKnotUnique
