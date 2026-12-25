import Mathlib.Topology.Algebra.MulAction

/-!
# Principal bundles, and the trivialisation given by a section

`IsPrincipalBundle G π` says that `π : P → X` is a principal `G`-bundle for a topological group `G`:
the group acts continuously and freely on `P`, the projection is continuous, the fibres of `π` are
the orbits, the element of `G` that carries one point of a fibre to another depends continuously on
the two points, and `π` has a continuous section near each point of `X`.

`exists_trivialisation`: a continuous global section `s` gives a homeomorphism `X × G ≃ P` over `X`,
namely `(x, g) ↦ g • s x`.

Archimedean step: T3 exists_trivialisation
-/

namespace PrincipalBundle

open Set Topology

/-- `π : P → X` is a principal `G`-bundle. -/
structure IsPrincipalBundle (G : Type*) {P X : Type*} [Group G] [TopologicalSpace G]
    [TopologicalSpace P] [TopologicalSpace X] [MulAction G P] (π : P → X) : Prop where
  /-- The projection is continuous. -/
  continuous_proj : Continuous π
  /-- The action preserves the fibres. -/
  proj_smul : ∀ (g : G) (p : P), π (g • p) = π p
  /-- The action is free. -/
  free : ∀ (g : G) (p : P), g • p = p → g = 1
  /-- The action is transitive on fibres, and the group element depends continuously on the two
  points. -/
  translation : ∃ τ : P × P → G, ContinuousOn τ {z | π z.1 = π z.2} ∧
    ∀ z : P × P, π z.1 = π z.2 → τ z • z.1 = z.2
  /-- There are continuous local sections. -/
  local_section : ∀ x : X, ∃ U ∈ 𝓝 x, ∃ σ : X → P, ContinuousOn σ U ∧ ∀ y ∈ U, π (σ y) = y

/-- `f` lifts to `P` over the set `S`. -/
def LiftsOn {P X Z : Type*} [TopologicalSpace P] [TopologicalSpace Z] (π : P → X) (f : Z → X)
    (S : Set Z) : Prop :=
  ∃ F : Z → P, ContinuousOn F S ∧ ∀ z ∈ S, π (F z) = f z

/-- A global section trivialises the bundle: `(x, g) ↦ g • s x` is an equivariant homeomorphism
over the base. -/
theorem exists_trivialisation {G P X : Type*} [Group G] [TopologicalSpace G]
    [TopologicalSpace P] [TopologicalSpace X] [MulAction G P] [ContinuousSMul G P] {π : P → X}
    (hπ : IsPrincipalBundle G π) {s : X → P} (hs : Continuous s)
    (hs' : ∀ x, π (s x) = x) :
    ∃ Φ : X × G ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  obtain ⟨τ, hτ, hτ'⟩ := hπ.translation
  have hf : ∀ p, π (s (π p)) = π p := fun p => hs' _
  refine ⟨{ toFun := fun z => z.2 • s z.1
            invFun := fun p => (π p, τ (s (π p), p))
            left_inv := fun z => ?_
            right_inv := fun p => hτ' (s (π p), p) (hf p)
            continuous_toFun := continuous_snd.smul (hs.comp continuous_fst)
            continuous_invFun := hπ.continuous_proj.prodMk
              (hτ.comp_continuous ((hs.comp hπ.continuous_proj).prodMk continuous_id) hf) },
    fun _ _ => rfl, fun z => (hπ.proj_smul _ _).trans (hs' _)⟩
  obtain ⟨x, g⟩ := z
  have hx : π (g • s x) = x := (hπ.proj_smul _ _).trans (hs' x)
  refine Prod.ext hx ?_
  have h := hτ' (s x, g • s x) (by rw [hx, hs'])
  have h2 : (g⁻¹ * τ (s x, g • s x)) • s x = s x := by rw [mul_smul, h, inv_smul_smul]
  have h3 := hπ.free _ _ h2
  simp only [hx]
  exact (inv_mul_eq_one.1 h3).symm

end PrincipalBundle
