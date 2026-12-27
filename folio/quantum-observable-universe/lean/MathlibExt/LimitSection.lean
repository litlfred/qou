/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.LocalSections
import MathlibExt.CycleClass

/-!
# The section of a sequence of chains

Let `u r` be a sequence of chains of a space `X`. It is *stable* on a set `B` from `r₀` on if there all `u r` are cycles
relative to the complement of `B` with the same class. If every point has an open neighbourhood on which the sequence is
stable, then the classes at the points form a section of the local homology (`exists_section`). So on a connected manifold
the classes are determined by the class at one point. The sequence replaces a locally finite cycle.

The coefficients are in any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LimitSection

open Set MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing MathlibExt.LocalSections
  MathlibExt.CycleClass MathlibExt.SingularSubdivision MathlibExt.SingularAffine MathlibExt.MayerVietorisChains
  MathlibExt.SingularNaturality MathlibExt.RelativeChains MathlibExt.SmallSingularChains

variable {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] {n : ℕ}

/-- Relative cycles that differ by a boundary have the same class. -/
theorem relCls_eq {A : Set X} {c c' : relCyc (onSetCpx k (inS A)) n} {b : SC (singular X) k (n + 2)}
    (h : c.1 - c'.1 - sbd (n + 1) b ∈ (onSetCpx k (inS A)).N (n + 1)) : relCls _ n c = relCls _ n c' := by
  rw [← sub_eq_zero, ← map_sub]
  exact (relCls_eq_zero_iff _ n _).2 ⟨b, h⟩

theorem onSet_le {A B : Set X} (h : A ⊆ B) (n : ℕ) : (onSetCpx k (inS A)).N n ≤ (onSetCpx k (inS B)).N n :=
  onSet_mono (A := inS A) (B := inS B) (fun _ (hσ : ∃ _ : Unit, _) => ⟨(), hσ.choose_spec.trans h⟩) n

theorem relCyc_mono {A B : Set X} (h : A ⊆ B) {c : SC (singular X) k (n + 1)} (hc : c ∈ relCyc (onSetCpx k (inS A)) n) :
    c ∈ relCyc (onSetCpx k (inS B)) n := onSet_le h n hc

/-- Restriction to a smaller set does not change the chain. -/
theorem restrict_relCls {A B : Set X} (h : A ⊆ B) (c : relCyc (onSetCpx k (inS Bᶜ)) n) :
    restrictHS k h (n + 1) (relCls _ n c) = relCls _ n ⟨c.1, relCyc_mono (compl_subset_compl.2 h) c.2⟩ :=
  homologyMap_cls n _ _

/-- From `r₀` on, all `u r` are cycles relative to the complement of `B`, with the same class. -/
def Stable (u : ℕ → SC (singular X) k (n + 1)) (B : Set X) (r₀ : ℕ) : Prop :=
  ∀ r ≥ r₀, u r ∈ relCyc (onSetCpx k (inS Bᶜ)) n ∧
    ∀ r' ≥ r₀, ∃ b, u r - u r' - sbd (n + 1) b ∈ (onSetCpx k (inS Bᶜ)).N (n + 1)

/-- **The classes of a stable sequence form a section.** -/
theorem exists_section {u : ℕ → SC (singular X) k (n + 1)} (h : ∀ x, ∃ B r₀, IsOpen B ∧ x ∈ B ∧ Stable u B r₀) :
    ∃ s ∈ sections k X n, ∀ (B : Set X) (r₀ : ℕ), Stable u B r₀ → ∀ x ∈ B, ∀ r ≥ r₀,
      ∀ hu : u r ∈ relCyc (onSetCpx k (inS ({x}ᶜ : Set X))) n, relCls _ n ⟨u r, hu⟩ = s x := by
  choose B r₀ hB hxB hs using h
  have hsub : ∀ {B : Set X} {x : X}, x ∈ B → Bᶜ ⊆ ({x}ᶜ : Set X) := fun h =>
    compl_subset_compl.2 (singleton_subset_iff.2 h)
  let s : ∀ x : X, relHS k X {x}ᶜ (n + 1) := fun x =>
    relCls _ n ⟨u (r₀ x), relCyc_mono (hsub (hxB x)) (hs x _ le_rfl).1⟩
  have key : ∀ (B : Set X) (r₁ : ℕ), Stable u B r₁ → ∀ x ∈ B, ∀ r ≥ r₁,
      ∀ hu : u r ∈ relCyc (onSetCpx k (inS ({x}ᶜ : Set X))) n, relCls _ n ⟨u r, hu⟩ = s x := by
    intro C r₁ hC x hx r hr hu
    obtain ⟨b, hb⟩ := (hC r hr).2 _ (le_max_left r₁ (r₀ x))
    obtain ⟨b', hb'⟩ := (hs x _ le_rfl).2 _ (le_max_right r₁ (r₀ x))
    refine relCls_eq (b := b - b') ?_
    have := Submodule.sub_mem _ (onSet_le (hsub hx) _ hb) (onSet_le (hsub (hxB x)) _ hb')
    rw [map_sub]
    convert this using 1
    abel
  refine ⟨s, fun x => ⟨B x, hB x, hxB x, relCls _ n ⟨u (r₀ x), (hs x _ le_rfl).1⟩, fun y hy => ?_⟩, key⟩
  rw [restrict_relCls]
  exact key _ _ (hs x) y hy _ le_rfl _

end MathlibExt.LimitSection

end
