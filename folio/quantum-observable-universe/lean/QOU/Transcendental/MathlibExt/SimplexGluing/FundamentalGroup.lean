import QOU.Transcendental.MathlibExt.SimplexGluing.Hausdorff
import QOU.Transcendental.MathlibExt.SimplexGluing.PathGeneration
import QOU.Transcendental.MathlibExt.SimplexGluing.Segments
import QOU.Transcendental.MathlibExt.SimplexGluing.Transport
import QOU.MathlibExt.PathClass.PathClassMapEq
import QOU.Core.GroupoidLoops
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# SimplexGluing: the fundamental group of the glued space

Let simplices with vertex set `V` be glued along faces, each face to at most one other, and keep the
points with at least `c` nonzero coordinates, `1 ≤ c < |V|`. Suppose the glued space `X` is path
connected.

* `Glue.exists_universal_cocycle`: the fundamental group of `X` carries the **universal flat cocycle**.
  There is a cocycle `κ` on the faces with values in `π₁(X)`, with potentials, and for every cocycle `el`
  with potentials, in any group, there is exactly one homomorphism from `π₁(X)` that sends `κ` to `el`, up
  to a choice in each simplex that is `1` in the base simplex.

So a presentation of `π₁(X)` can be read off from the gluing: this is the theorem of Seifert and van
Kampen for spaces glued from simplices, in any dimension, with or without the vertices.

Archimedean step: T3 `Glue.exists_universal_cocycle`
-/

set_option autoImplicit false

open unitInterval Topology CategoryTheory

namespace QOU.Core.SimplexGluing

namespace Glue

open QOU.Core.GroupoidLoops

variable {T V : Type*} [Fintype V] [DecidableEq V] {c : ℕ} {G : Glue T V}

/-- **The fundamental group carries the universal flat cocycle.** -/
theorem exists_universal_cocycle (hc : 1 ≤ c) (hV : c < Fintype.card V)
    (huniq : ∀ t k t' t'' ρ τ, G t k t' ρ → G t k t'' τ → t' = t'' ∧ ρ = τ)
    [PathConnectedSpace (Space G ℝ c)] (t₀ : T) :
    ∃ (b : Space G ℝ c) (κ : T → V → FundamentalGroup (Space G ℝ c) b),
      (∃ pot, IsPotential G c κ pot) ∧
      ∀ {Γ : Type*} [Group Γ] (el : T → V → Γ), (∃ pot, IsPotential G c el pot) →
        ∃! φ : FundamentalGroup (Space G ℝ c) b →* Γ, ∃ γ : T → Γ, γ t₀ = 1 ∧
          ∀ t k t' ρ, G t k t' ρ → el t k = (γ t)⁻¹ * φ (κ t k) * γ t' := by
  obtain ⟨-, hpt⟩ := t2Space (G := G) (R := ℝ) (c := c)
  obtain ⟨hseg, hmap, hface, hcontr⟩ := Point.exists_segment (V := V) (c := c)
  let B : Centres V ℝ c := centres hc hV.le
  let o : Point V ℝ c := B.m Finset.univ
  haveI : ContractibleSpace (Point V ℝ c) := hcontr ⟨o⟩
  let b : Space G ℝ c := pt G t₀ o
  -- A path to each point.
  have hr : ∃ r : ∀ x : FundamentalGroupoid (Space G ℝ c), (⟨b⟩ : FundamentalGroupoid _) ⟶ x,
      r ⟨b⟩ = 𝟙 _ := by
    let r₀ : ∀ x : FundamentalGroupoid (Space G ℝ c), (⟨b⟩ : FundamentalGroupoid _) ⟶ x :=
      fun x => pathClass (PathConnectedSpace.somePath b x.as)
    exact ⟨fun x => Groupoid.inv (r₀ ⟨b⟩) ≫ r₀ x, by simp⟩
  obtain ⟨r, hr⟩ := hr
  let f : T → C(Point V ℝ c, Space G ℝ c) := fun t => ⟨pt G t, hpt t⟩
  have hcongr : ∀ {x y x' y' : Space G ℝ c} (γ : Path x y) (γ' : Path x' y'), (∀ t, γ t = γ' t) →
      loop r (pathClass γ) = loop r (pathClass γ') := by
    intro x y x' y' γ γ' h
    obtain rfl : x = x' := by rw [← γ.source, ← γ'.source, h]
    obtain rfl : y = y' := by rw [← γ.target, ← γ'.target, h]
    obtain rfl : γ = γ' := Path.ext (funext h)
    rfl
  -- The classes of the segments.
  let H : Holonomy G ℝ c (FundamentalGroup (Space G ℝ c) b) :=
    { s := fun t p q => loop r (mapClass (f t) p q)
      comp := fun t p q u => by
        rw [← mapClass_comp (f t) p q u]
        exact (loop_comp r _ _).symm
      cross := fun t k t' ρ hG p q hp hq => by
        obtain ⟨γ, hγ⟩ := hseg p q
        obtain ⟨γ', hγ'⟩ := hseg (p.map ρ) (q.map ρ)
        rw [← mapClass_eq (f t) γ, ← mapClass_eq (f t') γ']
        refine hcongr _ _ fun s => ?_
        change pt G t (γ s) = pt G t' (γ' s)
        rw [hγ, hγ', ← hmap]
        exact Quot.sound (.rel _ _ (.mk hG (hface p q k s hp hq))) }
  obtain ⟨κ, hκ, hκpot⟩ := H.exists_cocycle B huniq
  refine ⟨b, κ, ⟨_, hκpot⟩, ?_⟩
  rintro Γ _ el ⟨pot, hpot⟩
  obtain ⟨τ, hτ, hτs⟩ := exists_transport hpot hpt
  let φ₀ : FundamentalGroup (Space G ℝ c) b →* Γ := homOf τ hτ ⟨b⟩
  let A : T → Point V ℝ c → Γ := fun t p => τ (r ⟨pt G t p⟩)
  have hφ₀ : ∀ t p q, φ₀ (H.s t p q) = A t p * pot t p.supp * (A t q * pot t q.supp)⁻¹ := by
    intro t p q
    refine (homOf_loop τ hτ r _).trans ?_
    obtain ⟨γ, -⟩ := hseg p q
    rw [← mapClass_eq (f t) γ]
    have := hτs t p q γ
    change A t p * τ (pathClass (γ.map (hpt t))) * (A t q)⁻¹ = _
    rw [this]
    group
  have hA : ∀ t k t' ρ, G t k t' ρ → ∀ p : Point V ℝ c, p.coord k = 0 → A t p = A t' (p.map ρ) := by
    intro t k t' ρ hG p hp
    have : pt G t p = pt G t' (p.map ρ) := Quot.sound (.rel _ _ (.mk hG hp))
    change τ (r ⟨pt G t p⟩) = τ (r ⟨pt G t' (p.map ρ)⟩)
    rw [this]
  let γ₀ : T → Γ := fun t => A t o * pot t o.supp
  have hel : ∀ t k t' ρ, G t k t' ρ → el t k = (γ₀ t)⁻¹ * φ₀ (κ t k) * γ₀ t' :=
    fun t k t' ρ hG => H.el_eq B hV hκ hpot φ₀ A hA hφ₀ hG
  refine ⟨(MulAut.conj (γ₀ t₀)⁻¹).toMonoidHom.comp φ₀, ⟨fun t => (γ₀ t₀)⁻¹ * γ₀ t,
    inv_mul_cancel _, fun t k t' ρ hG => ?_⟩, ?_⟩
  · rw [hel t k t' ρ hG]
    change _ = _ * ((γ₀ t₀)⁻¹ * φ₀ (κ t k) * (γ₀ t₀)⁻¹⁻¹) * _
    group
  -- Uniqueness.
  have uniq : ∀ (φ φ' : FundamentalGroup (Space G ℝ c) b →* Γ) (γ γ' : T → Γ), γ t₀ = 1 → γ' t₀ = 1 →
      (∀ t k t' ρ, G t k t' ρ → el t k = (γ t)⁻¹ * φ (κ t k) * γ t') →
      (∀ t k t' ρ, G t k t' ρ → el t k = (γ' t)⁻¹ * φ' (κ t k) * γ' t') → φ' = φ := by
    intro φ φ' γ γ' h1 h1' h h'
    obtain ⟨a, ha, has, hao⟩ := H.exists_compare hκ h h'
    let a' : Space G ℝ c → Γ := Quot.lift (fun x => a x.1 x.2) fun x y hxy => ha _ _ hxy
    have hall : ∀ (x y : Space G ℝ c) (δ : Path x y),
        φ' (loop r (pathClass δ)) = a' x * φ (loop r (pathClass δ)) * (a' y)⁻¹ := by
      refine pathClosed_all (P := fun x y δ =>
        φ' (loop r (pathClass δ)) = a' x * φ (loop r (pathClass δ)) * (a' y)⁻¹) ⟨?_, ?_⟩ hpt ?_
      · intro x y δ δ' hδ e
        rwa [pathClass_eq_iff.2 hδ] at e
      · intro x y z δ δ' e e'
        rw [pathClass_trans, loop_comp, map_mul, map_mul, e, e']
        group
      · intro t p q δ
        have : pathClass (δ.map (hpt t)) = mapClass (f t) p q := mapClass_eq (f t) δ
        rw [this]
        exact has t p q
    refine MonoidHom.ext fun x => ?_
    obtain ⟨δ, hδ⟩ := pathClass_surjective (Iso.inv x)
    have hx : loop r (pathClass δ) = x := by rw [hδ]; exact loop_inv r hr x
    have := hall _ _ δ
    have hb : a' b = 1 := by
      change a t₀ o = 1
      rw [hao, h1, h1', inv_one, mul_one]
    rwa [hx, hb, one_mul, inv_one, mul_one] at this
  rintro φ' ⟨γ', h1', h'⟩
  refine uniq _ φ' (fun t => (γ₀ t₀)⁻¹ * γ₀ t) γ' (inv_mul_cancel _) h1' (fun t k t' ρ hG => ?_) h'
  rw [hel t k t' ρ hG]
  change _ = _ * ((γ₀ t₀)⁻¹ * φ₀ (κ t k) * (γ₀ t₀)⁻¹⁻¹) * _
  group

end Glue

end QOU.Core.SimplexGluing
