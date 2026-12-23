import QOU.Transcendental.MathlibExt.SimplexGluing.Space
import QOU.Transcendental.MathlibExt.CoveringAction.OfMulAction

/-!
# SimplexGluing: cocycles give covering spaces

Let `el` be a cocycle on the faces of a gluing with values in a group `Γ`, with potentials on the faces
that carry points (in dimension three with the vertices removed: the product round each edge is `1`).
The simplices indexed by `T × Γ` with the lifted gluing form a space on which `Γ` acts.

* `Glue.isCoveringMap_proj`: its map to the glued space is a covering map, and its fibres are the orbits
  of `Γ`, on which `Γ` acts freely.

Archimedean step: T3 `Glue.isCoveringMap_proj`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T I Γ : Type*} [Fintype I] [DecidableEq I] {R : Type*} [CommRing R] [LinearOrder R]
  {c : ℕ} {G : Glue T I} [Group Γ] {el : T → I → Γ}

/-- Forgetting the sheet. -/
def proj (G : Glue T I) (el : T → I → Γ) (R : Type*) [CommRing R] [LinearOrder R] (c : ℕ) :
    Space (lift G el) R c → Space G R c :=
  Quot.map (fun a => ⟨a.1.1, a.2⟩) fun _ _ h => h.of_lift

/-- The group acts on the sheets. -/
instance : MulAction Γ (Space (lift G el) R c) where
  smul g := Quot.map (fun a => ⟨(a.1.1, g * a.1.2), a.2⟩) fun _ _ h => h.smul g
  one_smul := by
    rintro ⟨⟨t, h⟩, p⟩
    exact congrArg (fun x => pt (lift G el) (t, x) p) (one_mul h)
  mul_smul := by
    rintro g g' ⟨⟨t, h⟩, p⟩
    exact congrArg (fun x => pt (lift G el) (t, x) p) (mul_assoc g g' h)

/-- **A cocycle with potentials gives a covering space**, on which the group acts freely with the fibres
as orbits. -/
theorem isCoveringMap_proj [IsStrictOrderedRing R] [DenselyOrdered R] [TopologicalSpace R]
    [OrderTopology R] {pot : T → Finset I → Γ} (hpot : IsPotential G c el pot) :
    IsCoveringMap (proj G el R c) ∧
    (∀ x y : Space (lift G el) R c, proj G el R c x = proj G el R c y ↔ ∃ g : Γ, g • x = y) ∧
    ∀ (x : Space (lift G el) R c) (g : Γ), g • x = x → g = 1 := by
  obtain ⟨heq, -⟩ := isOpen_nbhdSet (G := G) (R := R) (c := c)
  obtain ⟨heq', hop⟩ := isOpen_nbhdSet (G := lift G el) (R := R) (c := c)
  have hc : Continuous (proj G el R c) := by
    refine continuous_quot_lift _ (continuous_sigma fun a => ?_)
    exact continuous_quot_mk.comp (continuous_sigmaMk (σ := fun _ : T => Point I R c) (i := a.1))
  have hq : Topology.IsQuotientMap (proj G el R c) := by
    refine .of_comp (f := fun p : Total T I R c => pt (lift G el) (p.1, 1) p.2) ?_ hc ?_
    · exact continuous_sigma fun t =>
        continuous_quot_mk.comp (continuous_sigmaMk (σ := fun _ : T × Γ => Point I R c) (i := (t, 1)))
    · exact isQuotientMap_quot_mk
  haveI : ContinuousConstSMul Γ (Space (lift G el) R c) := ⟨fun g => by
    refine continuous_quot_lift _ (continuous_sigma fun a => ?_)
    exact continuous_quot_mk.comp
      (continuous_sigmaMk (σ := fun _ : T × Γ => Point I R c) (i := (a.1, g * a.2)))⟩
  have horb : ∀ x y : Space (lift G el) R c,
      proj G el R c x = proj G el R c y ↔ ∃ g : Γ, g • x = y := by
    rintro ⟨⟨t, h⟩, p⟩ ⟨⟨s, k⟩, q⟩
    constructor
    · intro e
      obtain ⟨g', hg'⟩ := ((heq _ _ _ _).1 e).exists_lift el h
      refine ⟨k * g'⁻¹, (heq' _ _ _ _).2 ?_⟩
      have := hg'.smul (k * g'⁻¹)
      simpa only [inv_mul_cancel_right] using this
    · rintro ⟨g, e⟩
      exact (heq _ _ _ _).2 (Rel.of_lift ((heq' (t, g * h) (s, k) p q).1 e))
  refine ⟨IsCoveringMap.of_mulAction hq horb ?_, horb, ?_⟩
  · rintro ⟨⟨t, h⟩, p⟩
    obtain ⟨ε, hε, hp, -, hsep⟩ := exists_disjoint (T := T × Γ) p p
    obtain ⟨h1, h2, h3⟩ := hop ε (t, h) p hε hp
    refine ⟨_, h1, h2, ?_⟩
    rintro g hg ⟨⟨s, k⟩, q⟩ hy hy'
    obtain ⟨r, hr, hn⟩ := (h3 _ _).1 hy
    have hz : ((s, g * k), q) ∈ nbhd (lift G el) ε ((t, g * h), p) := ⟨r, hr.smul g, hn⟩
    exact hg (eq_one_of_rel_lift hpot (hsep _ _ _ _ ((h3 (s, g * k) q).1 hy') hz))
  · rintro ⟨⟨t, h⟩, p⟩ g e
    exact eq_one_of_rel_lift hpot ((heq' (t, g * h) (t, h) p p).1 e).symm

end Glue

end QOU.Core.SimplexGluing
