import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Burnside's theorem

Let `K` be a commutative ring and `V` a finitely generated `K`-module. Let `A` be an algebra of
endomorphisms of `V` that leaves no proper nonzero submodule invariant and whose commutant is `K`.
Then `A` is the algebra of all endomorphisms of `V` (`eq_top`).

The proof is Jacobson's density argument. For a finite set `s`, the vectors killed by every
element of `A` that kills `s` are the span of `s` (`mem_span_of_ann`). So an element of `A` can be
prescribed on `s` and then on one more vector outside the span of `s` (`exists_agree`).

Over an algebraically closed field the commutant is `K` by Schur's lemma
(`scalar_of_isAlgClosed`), and this is Burnside's theorem (`span_eq_top`).
-/

namespace MathlibExt.Burnside

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

/-- No submodule other than `0` and `V` is invariant, and `V ≠ 0`. -/
def Irreducible (A : Set (Module.End K V)) : Prop :=
  (∃ v : V, v ≠ 0) ∧ ∀ W : Submodule K V, (∀ a ∈ A, ∀ v ∈ W, a v ∈ W) → W = ⊥ ∨ W = ⊤

/-- Every endomorphism that commutes with `A` is a scalar. -/
def ScalarCommutant (A : Set (Module.End K V)) : Prop :=
  ∀ f : Module.End K V, (∀ a ∈ A, f * a = a * f) → ∃ t : K, ∀ v, f v = t • v

variable {A : Subalgebra K (Module.End K V)}

/-- The vectors `a w`, for `a ∈ A` that kills `s`. -/
def orbit (A : Subalgebra K (Module.End K V)) (s : Set V) (w : V) : Submodule K V where
  carrier := {v | ∃ a ∈ A, (∀ u ∈ s, a u = 0) ∧ a w = v}
  zero_mem' := ⟨0, zero_mem _, fun _ _ => rfl, rfl⟩
  add_mem' := by
    rintro _ _ ⟨a, ha, h, rfl⟩ ⟨b, hb, h', rfl⟩
    exact ⟨a + b, add_mem ha hb, fun u hu => by simp [h u hu, h' u hu], rfl⟩
  smul_mem' := by
    rintro t _ ⟨a, ha, h, rfl⟩
    exact ⟨t • a, A.smul_mem ha t, fun u hu => by simp [h u hu], rfl⟩

theorem orbit_eq_top (hA : Irreducible (A : Set (Module.End K V))) {s : Set V} {w : V}
    (h : ∃ a ∈ A, (∀ u ∈ s, a u = 0) ∧ a w ≠ 0) : orbit A s w = ⊤ := by
  obtain ⟨a, ha, hs, hw⟩ := h
  refine (hA.2 (orbit A s w) ?_).resolve_left fun hb => hw ?_
  · rintro b hb _ ⟨a, ha, h, rfl⟩
    exact ⟨b * a, mul_mem hb ha, fun u hu => by simp [h u hu], rfl⟩
  · have : a w ∈ orbit A s w := ⟨a, ha, hs, rfl⟩
    rwa [hb, Submodule.mem_bot] at this

/-- **Density.** A vector killed by every element of `A` that kills the finite set `s` lies in the
span of `s`. -/
theorem mem_span_of_ann (hA : Irreducible (A : Set (Module.End K V)))
    (hC : ScalarCommutant (A : Set (Module.End K V))) {s : Set V} (hs : s.Finite) :
    ∀ v, (∀ a ∈ A, (∀ u ∈ s, a u = 0) → a v = 0) → v ∈ Submodule.span K s := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    intro v h
    have := h 1 (one_mem _) (by simp)
    simp at this
    simp [this]
  | @insert w s _ _ ih =>
    intro v hv
    by_cases hw : ∀ a ∈ A, (∀ u ∈ s, a u = 0) → a w = 0
    · refine Submodule.span_mono (Set.subset_insert _ _) (ih v fun a ha h => hv a ha ?_)
      rintro u (rfl | hu)
      · exact hw a ha h
      · exact h u hu
    push_neg at hw
    have ht := orbit_eq_top hA hw
    have hex : ∀ u : V, ∃ a ∈ A, (∀ u ∈ s, a u = 0) ∧ a w = u := fun u => by
      have : u ∈ orbit A s w := ht ▸ Submodule.mem_top
      exact this
    choose g gA gs gw using hex
    have wd : ∀ a ∈ A, (∀ u ∈ s, a u = 0) → a v = g (a w) v := fun a ha h => by
      have := hv (a - g (a w)) (sub_mem ha (gA _)) (by
        rintro u (rfl | hu)
        · simp [gw]
        · simp [h u hu, gs _ u hu])
      exact sub_eq_zero.1 (by simpa using this)
    let f : Module.End K V :=
      { toFun := fun u => g u v
        map_add' := fun x y => by
          have := wd (g x + g y) (add_mem (gA x) (gA y)) fun u hu => by simp [gs _ u hu]
          simpa [gw] using this.symm
        map_smul' := fun t x => by
          have := wd (t • g x) (A.smul_mem (gA x) t) fun u hu => by simp [gs _ u hu]
          simpa [gw] using this.symm }
    obtain ⟨t, ht⟩ := hC f fun a ha => LinearMap.ext fun u => by
      have := wd (a * g u) (mul_mem ha (gA u)) fun u' hu => by simp [gs _ u' hu]
      simpa [gw, f] using this.symm
    have hm : v - t • w ∈ Submodule.span K s := ih _ fun a ha h => by
      have h1 : a v = t • a w := (wd a ha h).trans (ht (a w))
      simp [h1]
    have := add_mem (Submodule.span_mono (Set.subset_insert w s) hm)
      (Submodule.smul_mem _ t (Submodule.subset_span (Set.mem_insert w s)))
    simpa using this

/-- An element of `A` takes prescribed values, those of an endomorphism, on a finite set. -/
theorem exists_agree (hA : Irreducible (A : Set (Module.End K V)))
    (hC : ScalarCommutant (A : Set (Module.End K V))) (f : Module.End K V) {s : Set V}
    (hs : s.Finite) : ∃ a ∈ A, ∀ u ∈ s, a u = f u := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, zero_mem _, by simp⟩
  | @insert w s _ hfin ih =>
    obtain ⟨a, ha, h⟩ := ih
    by_cases hw : ∀ b ∈ A, (∀ u ∈ s, b u = 0) → b w = 0
    · refine ⟨a, ha, ?_⟩
      have hspan := mem_span_of_ann hA hC hfin w hw
      rintro u (rfl | hu)
      · exact LinearMap.eqOn_span (f := a) (g := f) (fun x hx => h x hx) hspan
      · exact h u hu
    push_neg at hw
    have : f w - a w ∈ orbit A s w := orbit_eq_top hA hw ▸ Submodule.mem_top
    obtain ⟨b, hb, h1, h2⟩ := this
    refine ⟨a + b, add_mem ha hb, ?_⟩
    rintro u (rfl | hu)
    · simp [h2]
    · simp [h u hu, h1 u hu]

/-- **Burnside's theorem over a commutative ring.** An irreducible algebra of endomorphisms of a
finitely generated module, with scalar commutant, is the whole endomorphism algebra. -/
theorem eq_top [Module.Finite K V] (hA : Irreducible (A : Set (Module.End K V)))
    (hC : ScalarCommutant (A : Set (Module.End K V))) : A = ⊤ := by
  obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := K) (M := V)
  refine eq_top_iff.2 fun f _ => ?_
  obtain ⟨a, ha, h⟩ := exists_agree hA hC f s.finite_toSet
  have : a = f := LinearMap.ext_on hs fun u hu => h u hu
  exact this ▸ ha

/-- **Schur's lemma** over an algebraically closed field. -/
theorem scalar_of_isAlgClosed (hK : IsField K) (hc : @IsAlgClosed K hK.toField)
    [Module.Finite K V] {A : Set (Module.End K V)} (hA : Irreducible A) : ScalarCommutant A := by
  intro f hf
  letI := hK.toField
  haveI : Nontrivial V := ⟨⟨hA.1.choose, 0, hA.1.choose_spec⟩⟩
  obtain ⟨t, ht⟩ := Module.End.exists_eigenvalue (K := K) (V := V) f
  refine ⟨t, fun v => ?_⟩
  have := (hA.2 (Module.End.eigenspace f t) fun a ha v hv => ?_).resolve_left ht
  · exact Module.End.mem_eigenspace_iff.1 (this ▸ Submodule.mem_top)
  · rw [Module.End.mem_eigenspace_iff] at hv ⊢
    have h1 := LinearMap.congr_fun (hf a ha) v
    simp only [Module.End.mul_apply] at h1
    rw [h1, hv, map_smul]

/-- **Burnside's theorem**: over an algebraically closed field an irreducible monoid of
endomorphisms of a finite-dimensional space spans the endomorphism algebra. -/
theorem span_eq_top (hK : IsField K) (hc : @IsAlgClosed K hK.toField) [Module.Finite K V]
    (H : Submonoid (Module.End K V)) (hA : Irreducible (H : Set (Module.End K V))) :
    Submodule.span K (H : Set (Module.End K V)) = ⊤ := by
  have hsub : (H : Set (Module.End K V)) ⊆ Algebra.adjoin K (H : Set (Module.End K V)) :=
    Algebra.subset_adjoin
  have h1 : Algebra.adjoin K (H : Set (Module.End K V)) = ⊤ :=
    eq_top ⟨hA.1, fun W hW => hA.2 W fun a ha => hW a (hsub ha)⟩ fun f hf =>
      scalar_of_isAlgClosed hK hc hA f fun a ha => hf a (hsub ha)
  have h2 := Algebra.adjoin_eq_span K (H : Set (Module.End K V))
  rw [h1, Submonoid.closure_eq] at h2
  rw [← h2]; rfl

end MathlibExt.Burnside
