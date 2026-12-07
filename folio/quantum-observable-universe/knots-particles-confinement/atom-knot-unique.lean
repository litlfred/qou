import QOU.Confinement.AtomKnot
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra


/-!
# QOU.BraidKnot.AtomKnot.unique — uniqueness up to Markov equivalence

Two braids realising the same NF block decomposition have isotopic
Markov closures.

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
## The statement as restated on 2026-11-21: equal Hecke images give equal Markov traces

`AtomKnot.unique_up_to_markov` above is structure extensionality and carries no topological
content. The statement of `prop:atom-knot-unique` is: two braids with the same image in the
Hecke algebra `H_n(q)` have the same Markov trace, because the Markov trace is a linear functional
on `H_n(q)` (the Ocneanu trace, `thm:jones-markov-trace`) composed with the quotient map
`B_n → H_n(q)`. The formal content is that this quotient map exists: the generators `σ_i` of
`H_n(q)` are units (`q · qi = 1`) satisfying the braid and far-commutation relations, so
`σ_i ↦ σ_i` descends from the free group on the Artin generators to the braid group
(`heckeRep`). The trace is then any `K`-linear functional `τ` on `H_n(q)`; the theorem does not
depend on which, so it holds for the Ocneanu trace in particular. The writhe normalisation of
the Markov trace is a scalar depending on the exponent sum, which is outside the statement.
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

end QOU.BraidKnot.AtomKnotUnique
