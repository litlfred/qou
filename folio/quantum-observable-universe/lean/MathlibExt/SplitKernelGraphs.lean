import Mathlib.LinearAlgebra.Prod

/-!
# Submodules that meet a kernel only in zero

`r : M → N` is a linear map with a section `l`, over a commutative ring, and a family of operators acts on `M` and on `N`, compatibly with
`l` and `r`. "Stable" means stable under these operators.

* `graph_every_item`: a stable submodule `S` of `M` meets `ker r` only in `0` exactly when it is the graph
  `{l s + h s : s ∈ S₀}` of a map `h : S₀ → ker r` which commutes with the operators, for a stable submodule `S₀` of `N`. Then `S₀` is
  `r(S)`, the map `h` is unique, and `r` maps `S` isomorphically onto `S₀`.

*Proof.* If `S ∩ ker r = 0` then `r` is injective on `S`. For `s = r x` with `x ∈ S` put `h s = x - l s`. This lies in `ker r`, and it
commutes with the operators because the element of `S` over `a s` is `a x`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.SplitKernelGraphs

variable {R M N J : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- A submodule that every operator maps into itself. -/
def Stable (a : J → M →ₗ[R] M) (S : Submodule R M) : Prop := ∀ j, ∀ x ∈ S, a j x ∈ S

/-- `{l s + h s : s ∈ S₀}`. -/
def graph (l : N →ₗ[R] M) (r : M →ₗ[R] N) (S₀ : Submodule R N) (h : S₀ →ₗ[R] LinearMap.ker r) : Submodule R M :=
  LinearMap.range (l ∘ₗ S₀.subtype + (LinearMap.ker r).subtype ∘ₗ h)

variable {l : N →ₗ[R] M} {r : M →ₗ[R] N}

theorem mem_graph {S₀ : Submodule R N} {h : S₀ →ₗ[R] LinearMap.ker r} {x : M} :
    x ∈ graph l r S₀ h ↔ ∃ s : S₀, l s + h s = x := Iff.rfl

theorem r_graph (hlr : ∀ s, r (l s) = s) {S₀ : Submodule R N} (h : S₀ →ₗ[R] LinearMap.ker r) (s : S₀) : r (l s + h s) = s := by
  rw [map_add, hlr, LinearMap.mem_ker.1 (h s).2, add_zero]

theorem map_graph (hlr : ∀ s, r (l s) = s) (S₀ : Submodule R N) (h : S₀ →ₗ[R] LinearMap.ker r) : (graph l r S₀ h).map r = S₀ := by
  ext t
  constructor
  · rintro ⟨_, ⟨s, rfl⟩, rfl⟩; exact (r_graph hlr h s).symm ▸ s.2
  · exact fun ht => ⟨_, ⟨⟨t, ht⟩, rfl⟩, r_graph hlr h ⟨t, ht⟩⟩

theorem graph_inf (hlr : ∀ s, r (l s) = s) (S₀ : Submodule R N) (h : S₀ →ₗ[R] LinearMap.ker r) :
    graph l r S₀ h ⊓ LinearMap.ker r = ⊥ := by
  rw [eq_bot_iff]
  rintro _ ⟨⟨s, rfl⟩, hs⟩
  have h0 : (s : N) = 0 := (r_graph hlr h s).symm.trans hs
  have h1 : s = 0 := Subtype.ext h0
  rw [h1, map_zero]; exact zero_mem _

theorem graph_injective (hlr : ∀ s, r (l s) = s) {S₀ : Submodule R N} {h h' : S₀ →ₗ[R] LinearMap.ker r}
    (e : graph l r S₀ h = graph l r S₀ h') : h = h' := by
  refine LinearMap.ext fun s => ?_
  obtain ⟨t, ht⟩ := mem_graph.1 (e.le (mem_graph.2 ⟨s, rfl⟩ : l s + h s ∈ graph l r S₀ h))
  have k : t = s := Subtype.ext (by rw [← r_graph hlr h' t, ht, r_graph hlr h s])
  rw [k] at ht
  exact Subtype.ext (add_left_cancel ht).symm

theorem r_injOn {S : Submodule R M} (hS : S ⊓ LinearMap.ker r = ⊥) {x y : M} (hx : x ∈ S) (hy : y ∈ S) (e : r x = r y) : x = y := by
  have h : x - y ∈ S ⊓ LinearMap.ker r := ⟨S.sub_mem hx hy, by rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, e, sub_self]⟩
  rw [hS, Submodule.mem_bot] at h
  exact sub_eq_zero.1 h

theorem exists_graph (hlr : ∀ s, r (l s) = s) (S : Submodule R M) (hS : S ⊓ LinearMap.ker r = ⊥) :
    ∃ h : S.map r →ₗ[R] LinearMap.ker r, S = graph l r (S.map r) h := by
  let ρ : S →ₗ[R] S.map r := (r.domRestrict S).codRestrict _ fun x => ⟨x, x.2, rfl⟩
  have hρ : Function.Bijective ρ := ⟨fun x y e => Subtype.ext (r_injOn hS x.2 y.2 (congrArg Subtype.val e)),
    by rintro ⟨_, x, hx, rfl⟩; exact ⟨⟨x, hx⟩, rfl⟩⟩
  let E := LinearEquiv.ofBijective ρ hρ
  have hE : ∀ s : S.map r, r (E.symm s) = s := fun s => congrArg Subtype.val (E.apply_symm_apply s)
  let h : S.map r →ₗ[R] LinearMap.ker r := (S.subtype ∘ₗ E.symm.toLinearMap - l ∘ₗ (S.map r).subtype).codRestrict _ fun s => by
    change r (E.symm s - l s) = 0
    rw [map_sub, hE, hlr, sub_self]
  have hh : ∀ s : S.map r, l s + h s = (E.symm s : M) := fun s => add_sub_cancel (l (s : N)) _
  refine ⟨h, le_antisymm (fun x hx => mem_graph.2 ⟨E ⟨x, hx⟩, ?_⟩) ?_⟩
  · exact (hh _).trans (congrArg Subtype.val (E.symm_apply_apply ⟨x, hx⟩))
  · rintro _ ⟨s, rfl⟩
    change l s + (h s : M) ∈ S
    rw [hh]; exact (E.symm s).2

/-- **Submodules that meet the kernel only in zero are graphs.** -/
theorem graph_every_item (hlr : ∀ s, r (l s) = s) (a : J → M →ₗ[R] M) (b : J → N →ₗ[R] N) (hl : ∀ j s, a j (l s) = l (b j s))
    (hr : ∀ j x, r (a j x) = b j (r x)) :
    -- a stable submodule that meets the kernel only in zero is a graph over its image, for a unique map, which commutes with the operators
    (∀ S : Submodule R M, Stable a S → S ⊓ LinearMap.ker r = ⊥ → Stable b (S.map r) ∧
      (∀ x ∈ S, ∀ y ∈ S, r x = r y → x = y) ∧
      ∃! h : S.map r →ₗ[R] LinearMap.ker r, S = graph l r (S.map r) h ∧
        ∀ j (s t : S.map r), (t : N) = b j s → (h t : M) = a j (h s)) ∧
    -- every such graph is stable and meets the kernel only in zero
    ∀ (S₀ : Submodule R N) (h : S₀ →ₗ[R] LinearMap.ker r), Stable b S₀ → (∀ j (s t : S₀), (t : N) = b j s → (h t : M) = a j (h s)) →
      Stable a (graph l r S₀ h) ∧ graph l r S₀ h ⊓ LinearMap.ker r = ⊥ ∧ (graph l r S₀ h).map r = S₀ := by
  refine ⟨fun S hS h0 => ⟨?_, fun x hx y hy e => r_injOn h0 hx hy e, ?_⟩, fun S₀ h hb hh => ⟨?_, graph_inf hlr S₀ h, map_graph hlr S₀ h⟩⟩
  · rintro j _ ⟨x, hx, rfl⟩; exact ⟨a j x, hS j x hx, hr j x⟩
  · obtain ⟨h, e⟩ := exists_graph hlr S h0
    refine ⟨h, ⟨e, fun j s t hst => ?_⟩, fun h' h2 => graph_injective hlr (h2.1.symm.trans e)⟩
    have m : ∀ s : S.map r, l s + h s ∈ S := fun s => e.ge (mem_graph.2 ⟨s, rfl⟩)
    have k := r_injOn h0 (m t) (hS j _ (m s)) (by rw [r_graph hlr, hr, r_graph hlr, hst])
    rw [map_add, hl, hst] at k
    exact add_left_cancel k
  · rintro j _ ⟨s, rfl⟩
    refine ⟨⟨b j s, hb j s s.2⟩, ?_⟩
    change l (b j s) + (h ⟨b j s, _⟩ : M) = a j (l s + h s)
    rw [hh j s ⟨b j s, hb j s s.2⟩ rfl, map_add, hl]

end MathlibExt.SplitKernelGraphs
