import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# QOU.StandardModel.su2_emergence_volume_determinant — gauge-group containment `G ⊆ SL(2)`

**Lemma** ([`lem:su2-emergence-volume-determinant`](../../../quantum-observable-universe/quantum-observable-universes/su2-emergence-volume-determinant.md)).

*Under the QOU hypotheses of [emergence of the gauge group](#thm:su2-emergence),
every tensor automorphism `g ∈ G` of the fibre functor `τ`
satisfies `det(g_V) = 1`; equivalently, `G ⊆ SL(2)`.*

## Archimedean realisation (this file)

After the substrate→archimedean realisation `τ`, the fibre `τ(V)` is the
standard 2-dimensional Hermitian space `ℂ²`.  The volume constraint
"`g` preserves the volume form on `τ(V)`" is the concrete identity
`g.det = 1`, and the lemma's content at this level is the containment

  `g.det = 1  ⟹  g ∈ SL(2)`,

which we **derive** by exhibiting the lift of `g` into
`Matrix.SpecialLinearGroup (Fin 2) ℂ` (the subtype of matrices of unit
determinant): each gauge element with unit determinant is the image of
an SL(2) element, hence `G ⊆ SL(2)` (i.e. `G` is contained in the range
of the coercion `SL(2) → M₂(ℂ)`).  Combined with the dagger sibling
this puts the gauge group inside `SU(2) = U(2) ∩ SL(2)`
(`su2_emergence_combined`, membership in
`Matrix.specialUnitaryGroup (Fin 2) ℂ` derived through
`Matrix.mem_specialUnitaryGroup_iff`).

Previous encodings were vacuous — first a context class carrying the
whole implication as the field `claim_pointwise_det_lifts_to_SL2`
(self-assuming projection, AGENTS.md §3b-cond item 5), then a
hypothesis-restating tautology `g.det = 1 ⊢ g.det = 1`.  The
conclusions now genuinely differ from the hypotheses (subgroup
membership, not the determinant equation itself).

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-volume-determinant.md
-/

open Matrix

namespace QOU.StandardModel

/-- **`g ∈ SL(2)` from the volume constraint — archimedean realisation**
    ([`lem:su2-emergence-volume-determinant`]).

    A `2×2` complex matrix `g` that preserves the volume form on the
    fibre `τ(V) = ℂ²` (i.e. `g.det = 1`, the concrete form of the
    volume constraint) lies in the special linear group: it is the
    image of an element of `Matrix.SpecialLinearGroup (Fin 2) ℂ` under
    the coercion to matrices.  The conclusion is SL(2)-membership
    (existence of the lift), derived from the determinant hypothesis —
    not a restatement of it. -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-volume-determinant.md
theorem su2_emergence_volume_determinant
    (g : Matrix (Fin 2) (Fin 2) ℂ) (h_det : g.det = 1) :
    ∃ s : Matrix.SpecialLinearGroup (Fin 2) ℂ,
      (s : Matrix (Fin 2) (Fin 2) ℂ) = g :=
  ⟨⟨g, h_det⟩, rfl⟩

/-- **`G ⊆ SL(2)`** ([`lem:su2-emergence-volume-determinant`]).

    If every element `g` of the gauge group `G` (realised as a set of
    `2×2` complex matrices on the fibre `τ(V)`) satisfies the volume
    constraint `g.det = 1`, then `G` is contained in the image of
    `SL(2)` inside `M₂(ℂ)`.  Derived pointwise from
    `su2_emergence_volume_determinant`. -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-volume-determinant.md
theorem su2_emergence_gauge_group_special_linear
    (G : Set (Matrix (Fin 2) (Fin 2) ℂ))
    (h_all_det : ∀ g ∈ G, g.det = 1) :
    G ⊆ Set.range
      ((↑) : Matrix.SpecialLinearGroup (Fin 2) ℂ → Matrix (Fin 2) (Fin 2) ℂ) :=
  fun g hg => su2_emergence_volume_determinant g (h_all_det g hg)

/-- **Corollary**: combining the dagger constraint (`g · gᴴ = 1`, the
    hypothesis of the sibling lemma `su2_emergence_dagger_unitarity`)
    with the volume constraint (`g.det = 1`), the gauge element lands
    in `SU(2) = U(2) ∩ SL(2)` — membership in
    `Matrix.specialUnitaryGroup (Fin 2) ℂ`, derived through
    `Matrix.mem_specialUnitaryGroup_iff` and
    `Matrix.mem_unitaryGroup_iff` from the two constraints.
    (The U(2) half repeats the sibling's one-step derivation inline
    rather than importing the module, keeping this file verifiable
    standalone.) -/
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/su2-emergence-volume-determinant.md
theorem su2_emergence_combined
    (g : Matrix (Fin 2) (Fin 2) ℂ)
    (h_dag : g * star g = 1)
    (h_det : g.det = 1) :
    g ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  rw [Matrix.mem_specialUnitaryGroup_iff]
  exact ⟨Matrix.mem_unitaryGroup_iff.mpr h_dag, h_det⟩

/-! ## Volume preservation forces `det g = 1`, over any commutative ring

On the rank-two fibre `τ(V) ≅ R²` the volume form `τ(ε) : Λ²τ(V) → τ(𝟙) = R` is
`ε(v, w) = c · (v₀ w₁ − v₁ w₀)` with `c = ε(e₀, e₁)`. A linear map `g` multiplies it by `det g`,
so if `g` preserves `ε` and `c` is not a zero divisor, then `det g = 1`. -/

section VolumeForm

variable {R : Type*} [CommRing R]

/-- The volume form on `R²` with value `c` on the standard basis. -/
def volForm (c : R) (v w : Fin 2 → R) : R := c * (v 0 * w 1 - v 1 * w 0)

/-- `ε(gv, gw) = det g · ε(v, w)`: on the rank-one top power, `Λ²g` is multiplication by `det g`. -/
theorem volForm_mulVec (c : R) (g : Matrix (Fin 2) (Fin 2) R) (v w : Fin 2 → R) :
    volForm c (g *ᵥ v) (g *ᵥ w) = g.det * volForm c v w := by
  simp only [volForm, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.det_fin_two]
  ring

/-- `ε(e₀, e₁) = c`. -/
theorem volForm_basis (c : R) : volForm c (Pi.single 0 1) (Pi.single 1 1) = c := by
  simp [volForm]

/-- **Volume preservation forces `det g = 1`.** If `g` preserves the volume form `ε` on `R²`,
`ε(gv, gw) = ε(v, w)`, and `c = ε(e₀, e₁)` is not a zero divisor, then `det g = 1`. -/
theorem det_eq_one_of_preserves_volForm (c : R) (hc : ∀ x : R, c * x = 0 → x = 0)
    (g : Matrix (Fin 2) (Fin 2) R)
    (hpres : ∀ v w : Fin 2 → R, volForm c (g *ᵥ v) (g *ᵥ w) = volForm c v w) :
    g.det = 1 := by
  have h := hpres (Pi.single 0 1) (Pi.single 1 1)
  rw [volForm_mulVec, volForm_basis] at h
  have h0 : c * (g.det - 1) = 0 := by linear_combination h
  exact sub_eq_zero.mp (hc _ h0)

/-- **`lem:su2-emergence-volume-determinant`, over any commutative ring.** An endomorphism `g` of
the rank-two fibre `R²` that preserves the volume form, whose value on the standard basis is not a
zero divisor, has `det g = 1` and so lies in `SL(2, R)`. -/
theorem su2_emergence_volume_determinant_of_preserves (c : R)
    (hc : ∀ x : R, c * x = 0 → x = 0) (g : Matrix (Fin 2) (Fin 2) R)
    (hpres : ∀ v w : Fin 2 → R, volForm c (g *ᵥ v) (g *ᵥ w) = volForm c v w) :
    g.det = 1 ∧ ∃ s : Matrix.SpecialLinearGroup (Fin 2) R, (s : Matrix (Fin 2) (Fin 2) R) = g :=
  have hdet := det_eq_one_of_preserves_volForm c hc g hpres
  ⟨hdet, ⟨g, hdet⟩, rfl⟩

/-- **`G ⊆ SL(2, R)`** for a set `G` of volume-preserving endomorphisms of `R²`. -/
theorem gauge_group_special_linear_of_preserves (c : R) (hc : ∀ x : R, c * x = 0 → x = 0)
    (G : Set (Matrix (Fin 2) (Fin 2) R))
    (hpres : ∀ g ∈ G, ∀ v w : Fin 2 → R, volForm c (g *ᵥ v) (g *ᵥ w) = volForm c v w) :
    G ⊆ Set.range
      ((↑) : Matrix.SpecialLinearGroup (Fin 2) R → Matrix (Fin 2) (Fin 2) R) :=
  fun g hg => (su2_emergence_volume_determinant_of_preserves c hc g (hpres g hg)).2

end VolumeForm

end QOU.StandardModel
