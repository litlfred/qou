import QOU.Transcendental.MathlibExt.CompactGood

/-!
# Extending local classes over a compact set (Hatcher, Lemma 3.27 (b))

Let `X` be a Hausdorff space locally homeomorphic to a real inner product space of dimension `n + 1`,
and `μ x ∈ H_{n+1}(X, X ∖ x; k)` a class at each point, for any commutative ring `k`. If every point of
a compact set `K` has an open neighbourhood over which `μ` comes from one class, then `μ` comes from
one class over `K` (`extends_of_isCompact`). By `MathlibExt.CompactGood.good_of_isCompact` that class
is unique.

**Why.** `K` is a finite union of compact sets over each of which `μ` extends. Compact sets are good, so
two extensions agree on an intersection, and Mayer–Vietoris glues them
(`MathlibExt.CompactVanishing.extends_biUnion`).
-/

set_option autoImplicit false

namespace MathlibExt.CompactExtends

open Set Module MathlibExt.CompactVanishing MathlibExt.LocalHomology

/-- **Hatcher, Lemma 3.27 (b).** A locally consistent choice of classes extends over a compact set. -/
theorem extends_of_isCompact {k : Type} [CommRing k] {X : Type} [TopologicalSpace X] [T2Space X]
    {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ}
    (hE : finrank ℝ E = n + 1)
    (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))
    {μ : ∀ x : X, relHS k X {x}ᶜ (n + 1)} {K : Set X} (hK : IsCompact K)
    (hμ : ∀ x ∈ K, ∃ B : Set X, IsOpen B ∧ x ∈ B ∧ Extends μ B) : Extends μ K := by
  choose! B hB hxB he using hμ
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover B fun x hx => (hB x hx).mem_nhds (hxB x hx)
  obtain ⟨L, hLc, hLB, rfl⟩ := hK.finite_compact_cover t B (fun x hx => hB x (htK x hx)) ht
  exact extends_biUnion (𝒞 := {A | IsCompact A}) (fun A hA => IsCompact.isClosed hA)
    (fun A hA C hC => IsCompact.inter hA hC)
    (fun A hA => CompactGood.good_of_isCompact hE hloc hA) t L (fun x _ => hLc x)
    fun x hx => (he x (htK x hx)).mono (hLB x)

end MathlibExt.CompactExtends
