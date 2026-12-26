import MathlibExt.CoefficientChange
import MathlibExt.FundamentalClass

/-!
# Orientability, and closed manifolds that are not orientable (Hatcher, Theorem 3.26 (b))

Let `X` be a Hausdorff space locally homeomorphic to a real inner product space of dimension `n + 1`,
and `k` any commutative ring.

* An orientation over a ring `Z` gives one over every `Z`-algebra `k` (`orientation_of_base`). If `2 ≠ 0`
  in `k`, a connected `X` is orientable over `k` exactly when it is over `ℤ` (`orientation_iff_int`), and if `2 = 0` in `k` then every
  such `X` is orientable over `k` (`orientation_of_two_eq_zero`).
* A class `α ∈ H_{n+1}(X, X ∖ x; k)` with `2 α = 0` is the value of a section (`exists_section_eq`). If
  `X` is connected and some section has a value `α` with `2 α ≠ 0`, then `X` is orientable over `ℤ`,
  hence over `k` (`orientation_base_of_section`).
* So for a closed connected `M` that is not orientable over `k`, the map
  `H_{n+1}(M; k) → H_{n+1}(M, M ∖ x; k)` is injective with image the classes `α` with `2 α = 0`
  (`range_toPoint_of_not_orientable`).

**Why.** The group `H_{n+1}(X, X ∖ x; ℤ)` is infinite cyclic, so it has exactly two generators `±g`, and
the image of `g` generates `H_{n+1}(X, X ∖ x; k)`, because the integral local homology vanishes below
degree `n + 1` (`MathlibExt.CoefficientChange.span_range_cbH`). Write a value of a section as `r` times
that image. On a cell all these generators come from one class, so the values of a section on a
connected space are `± r g` with the same `r`. If `2 r = 0` the sign does not matter, and `r g` defines
a section. If `2 r ≠ 0` the section singles out one of the two generators at every point, consistently,
which is an orientation over `ℤ`. Of `ℤ` this uses only that its units are `±1`, so the lemmas are stated
for a homomorphism `Z → k` from any such commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Orientability

open Set CategoryTheory CategoryTheory.Limits Module MathlibExt.SingularNaturality
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CompactVanishing
  MathlibExt.LocalSections MathlibExt.FundamentalClass MathlibExt.ChartCellNhds
  MathlibExt.CoefficientChange

variable {Z k : Type} [CommRing Z] [CommRing k] (f : Z →+* k) {X : Type} [TopologicalSpace X] {n : ℕ}

/-- The image in `H_i(X, X ∖ A; k)` of a class over `Z`. -/
def ofBase (A : Set X) (i : ℕ) : relHS Z X Aᶜ i →ₛₗ[f] relHS k X Aᶜ i :=
  cbH f (inS Aᶜ) i

/-- Change of coefficients commutes with restriction. -/
theorem restrict_ofBase {A B : Set X} (h : A ⊆ B) (i : ℕ) (α : relHS Z X Bᶜ i) :
    restrictHS k h i (ofBase f B i α) = ofBase f A i (restrictHS Z h i α) :=
  relH_cbH f (le_compl Z h) (le_compl k h) i α

/-- `g` generates the local homology over `Z` at `x`. -/
def IsGen (x : X) (g : relHS Z X {x}ᶜ (n + 1)) : Prop := Submodule.span Z {g} = ⊤

theorem IsGen.neg {x : X} {g : relHS Z X {x}ᶜ (n + 1)} (h : IsGen x g) : IsGen x (-g) := by
  rw [IsGen, ← Set.neg_singleton, Submodule.span_neg]
  exact h

variable (hZ : ∀ a b : Z, a * b = 1 → a = 1 ∨ a = -1)

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  (hE : finrank ℝ E = n + 1)
  (hloc : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ E))

section T1

variable [T1Space X]

include hE hloc

theorem bijective_smul_gen {x : X} {μ : relHS k X {x}ᶜ (n + 1)} (hμ : Submodule.span k {μ} = ⊤) :
    Function.Bijective fun r : k => r • μ := by
  obtain ⟨U, hU, hx, ⟨h⟩⟩ := hloc x
  obtain ⟨e⟩ := manifold_local_top k hU hx h hE
  exact bijective_smul_of_span e hμ

theorem exists_gen (x : X) : ∃ g : relHS Z X {x}ᶜ (n + 1), IsGen x g := by
  obtain ⟨U, hU, hx, ⟨h⟩⟩ := hloc x
  obtain ⟨e⟩ := manifold_local_top Z hU hx h hE
  refine ⟨e.inv (1 : Z), eq_top_iff.2 fun y _ => Submodule.mem_span_singleton.2
    ⟨(e.hom y : Z), ?_⟩⟩
  have h1 : (e.hom y : Z) • (1 : Z) = e.hom y := by simp
  rw [← map_smul]
  refine (congrArg e.inv h1).trans ?_
  rw [← ConcreteCategory.comp_apply, e.hom_inv_id]
  rfl

include hZ in
/-- **If the units of `Z` are `±1`, the local homology over `Z` has two generators, up to sign.** -/
theorem IsGen.eq_or_eq_neg {x : X} {g g' : relHS Z X {x}ᶜ (n + 1)} (h : IsGen x g)
    (h' : IsGen x g') : g' = g ∨ g' = -g := by
  obtain ⟨a, ha⟩ := (bijective_smul_gen hE hloc h).2 g'
  obtain ⟨b, hb⟩ := (bijective_smul_gen hE hloc h').2 g
  have hab : a * b = 1 := (bijective_smul_gen hE hloc h').1 (by
    change (a * b) • g' = (1 : Z) • g'
    rw [mul_smul, show b • g' = g from hb, show a • g = g' from ha, one_smul])
  rcases hZ a b hab with rfl | rfl
  · exact Or.inl (by rw [← ha]; exact one_smul Z g)
  · exact Or.inr (by rw [← ha]; exact neg_one_smul Z g)

/-- **A generator over `Z` generates over `k`.** -/
theorem IsGen.span_ofBase {x : X} {g : relHS Z X {x}ᶜ (n + 1)} (h : IsGen x g) :
    Submodule.span k {ofBase f {x} (n + 1) g} = ⊤ := by
  obtain ⟨U, hU, hx, ⟨e⟩⟩ := hloc x
  rw [eq_top_iff, ← span_range_cbH f (inS ({x}ᶜ : Set X)) (N := n + 1)
    fun i hi α => (ModuleCat.isZero_iff_subsingleton.1
      (manifold_local_ne Z hU hx e hE hi.ne)).elim α 0, Submodule.span_le]
  rintro _ ⟨α, rfl⟩
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.1 (h.ge (Submodule.mem_top (x := α)))
  exact Submodule.mem_span_singleton.2 ⟨f a, (LinearMap.map_smulₛₗ _ a g).symm⟩

end T1

variable [T2Space X]

include hE hloc

/-- Around each point, inside any open set, there is a set `C` with a class over `Z` that restricts to
a generator at every point of `C`, and from which restriction to points is injective. -/
theorem exists_cell_gen {x : X} {B : Set X} (hB : IsOpen B) (hxB : x ∈ B) :
    ∃ C ⊆ B, x ∈ interior C ∧ ∃ g : relHS Z X Cᶜ (n + 1),
      ∀ (y : X) (hy : y ∈ C), IsGen y (restrictHS Z (singleton_subset_iff.2 hy) (n + 1) g) ∧
        Function.Injective (restrictHS k (singleton_subset_iff.2 hy) (n + 1)) := by
  obtain ⟨U, hU, hxU, ⟨h⟩⟩ := hloc x
  obtain ⟨C, hC, hCB, hxC⟩ := exists_cell_nhds hU h hxU hB hxB
  have hbij : ∀ (l : Type) [CommRing l] (y : X) (hy : y ∈ C),
      Function.Bijective (restrictHS l (singleton_subset_iff.2 hy) (n + 1)) := fun l _ y hy =>
    haveI := ChartCellGood.isIso_restrict_cell l hU h hC hy (n + 1)
    ConcreteCategory.bijective_of_isIso _
  have hxC' := interior_subset hxC
  obtain ⟨g₀, hg₀⟩ := exists_gen (Z := Z) hE hloc x
  obtain ⟨g, hg⟩ := (hbij Z x hxC').2 g₀
  have hspan : ∀ β : relHS Z X Cᶜ (n + 1), ∃ a : Z, a • g = β := fun β => by
    obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.1
      (hg₀.ge (Submodule.mem_top (x := restrictHS Z (singleton_subset_iff.2 hxC') (n + 1) β)))
    exact ⟨a, (hbij Z x hxC').1 (by rw [map_smul, hg, ha])⟩
  refine ⟨C, hCB, hxC, g, fun y hy => ⟨eq_top_iff.2 fun γ _ => ?_, (hbij k y hy).1⟩⟩
  obtain ⟨β, rfl⟩ := (hbij Z y hy).2 γ
  obtain ⟨a, rfl⟩ := hspan β
  exact Submodule.mem_span_singleton.2 ⟨a, (map_smul _ _ _).symm⟩

include hZ in
/-- If `2 r = 0`, choosing `r` times a generator over `Z` at each point is a section, whatever the
signs. -/
theorem mem_sections_of_two_mul {r : k} (hr : 2 * r = 0) {g : ∀ x : X, relHS Z X {x}ᶜ (n + 1)}
    (hg : ∀ x, IsGen x (g x)) : (fun x => r • ofBase f {x} (n + 1) (g x)) ∈ sections k X n := by
  have hneg : ∀ (x : X) (a : relHS k X {x}ᶜ (n + 1)), r • -a = r • a := fun x a => by
    rw [smul_neg, neg_eq_iff_add_eq_zero, ← two_smul k (r • a), smul_smul, hr, zero_smul]
  intro x
  obtain ⟨C, -, hxC, G, hG⟩ := exists_cell_gen (Z := Z) (k := k) hE hloc isOpen_univ (mem_univ x)
  refine ⟨interior C, isOpen_interior, hxC, Extends.mono interior_subset
    ⟨r • ofBase f C (n + 1) G, fun y hy => ?_⟩⟩
  rw [map_smul, restrict_ofBase]
  rcases IsGen.eq_or_eq_neg hZ hE hloc (hg y) (hG y hy).1 with h | h
  · rw [h]
  · rw [h, map_neg, hneg]

include f hZ in
/-- **A class killed by `2` is the value of a section.** -/
theorem exists_section_eq (x : X) {α : relHS k X {x}ᶜ (n + 1)} (hα : (2 : k) • α = 0) :
    ∃ s ∈ sections k X n, s x = α := by
  choose g hg using fun y : X => exists_gen (Z := Z) hE hloc y
  have hb := bijective_smul_gen hE hloc (IsGen.span_ofBase f hE hloc (hg x))
  obtain ⟨r, rfl⟩ := hb.2 α
  refine ⟨_, mem_sections_of_two_mul f hZ hE hloc (hb.1 ?_) hg, rfl⟩
  change (2 * r) • ofBase f {x} (n + 1) (g x) = (0 : k) • ofBase f {x} (n + 1) (g x)
  rw [mul_smul, hα, zero_smul]

include f hZ in
/-- **Every manifold is orientable over a ring in which `2 = 0`.** -/
theorem orientation_of_two_eq_zero' (h2 : (2 : k) = 0) : Nonempty (Orientation k X n) := by
  choose g hg using fun y : X => exists_gen (Z := Z) hE hloc y
  refine ⟨⟨_, fun x => ?_, mem_sections_of_two_mul f hZ hE hloc (r := (1 : k)) (by rw [h2, zero_mul])
    hg⟩⟩
  rw [one_smul]
  exact IsGen.span_ofBase f hE hloc (hg x)

omit [T2Space X] in
include f in
/-- **An orientation over `Z` gives an orientation over every `k`.** -/
theorem orientation_of_base [T1Space X] (o : Orientation Z X n) : Nonempty (Orientation k X n) :=
  ⟨⟨fun x => ofBase f {x} (n + 1) (o.μ x), fun x => IsGen.span_ofBase f hE hloc (o.gen x), fun x => by
    obtain ⟨B, hB, hx, α, hα⟩ := o.locallyConsistent x
    exact ⟨B, hB, hx, ofBase f B (n + 1) α, fun y hy => by rw [restrict_ofBase, hα y hy]⟩⟩⟩

include f hZ in
/-- **A section with a value not killed by `2` orients a connected manifold over `Z`.** -/
theorem orientation_base_of_section [PreconnectedSpace X]
    {s : ∀ x : X, relHS k X {x}ᶜ (n + 1)} (hs : s ∈ sections k X n) {x₀ : X}
    (h₀ : (2 : k) • s x₀ ≠ 0) : Nonempty (Orientation Z X n) := by
  obtain ⟨g₀, hg₀⟩ := exists_gen (Z := Z) hE hloc x₀
  obtain ⟨r, hr⟩ := (bijective_smul_gen hE hloc (IsGen.span_ofBase f hE hloc hg₀)).2 (s x₀)
  have hr2 : 2 * r ≠ 0 := fun h => h₀ (by
    rw [← hr]
    change (2 : k) • r • ofBase f {x₀} (n + 1) g₀ = 0
    rw [smul_smul, h, zero_smul])
  have key : ∀ x : X, ∃ C : Set X, x ∈ interior C ∧ ∀ (y : X) (hy : y ∈ C) (g), IsGen y g →
      s y = r • ofBase f {y} (n + 1) g → ∃ G : relHS Z X Cᶜ (n + 1),
        restrictHS Z (singleton_subset_iff.2 hy) (n + 1) G = g ∧
        ∀ (z : X) (hz : z ∈ C), IsGen z (restrictHS Z (singleton_subset_iff.2 hz) (n + 1) G) ∧
          s z = r • ofBase f {z} (n + 1) (restrictHS Z (singleton_subset_iff.2 hz) (n + 1) G) :=
    fun x => by
    obtain ⟨B, hB, hxB, he⟩ := hs x
    obtain ⟨C, hCB, hxC, G, hG⟩ := exists_cell_gen (Z := Z) (k := k) hE hloc hB hxB
    obtain ⟨β, hβ⟩ := he.mono hCB
    refine ⟨C, hxC, fun y hy g hg hsy => ?_⟩
    have main : ∀ G' : relHS Z X Cᶜ (n + 1),
        restrictHS Z (singleton_subset_iff.2 hy) (n + 1) G' = g →
        ∀ (z : X) (hz : z ∈ C),
          s z = r • ofBase f {z} (n + 1) (restrictHS Z (singleton_subset_iff.2 hz) (n + 1) G') :=
      fun G' hG' z hz => by
        have : β = r • ofBase f C (n + 1) G' := (hG y hy).2 (by
          rw [hβ y hy, map_smul, restrict_ofBase, hG', hsy])
        rw [← hβ z hz, this, map_smul, restrict_ofBase]
    rcases IsGen.eq_or_eq_neg hZ hE hloc (hG y hy).1 hg with h | h
    · exact ⟨G, h.symm, fun z hz => ⟨(hG z hz).1, main G h.symm z hz⟩⟩
    · have h' : restrictHS Z (singleton_subset_iff.2 hy) (n + 1) (-G) = g := by rw [map_neg, h]
      exact ⟨-G, h', fun z hz => ⟨by rw [map_neg]; exact (hG z hz).1.neg, main (-G) h' z hz⟩⟩
  have huniv : {x | ∃ g, IsGen x g ∧ s x = r • ofBase f {x} (n + 1) g} = univ := by
    refine (isClopen_of_local fun x => ?_).eq_univ ⟨x₀, g₀, hg₀, hr.symm⟩
    obtain ⟨C, hxC, hC⟩ := key x
    have hx := interior_subset hxC
    refine ⟨C, hxC, fun y hy => ⟨fun ⟨g, hg, h⟩ => ?_, fun ⟨g, hg, h⟩ => ?_⟩⟩
    · obtain ⟨G, -, hG⟩ := hC y hy g hg h
      exact ⟨_, hG x hx⟩
    · obtain ⟨G, -, hG⟩ := hC x hx g hg h
      exact ⟨_, hG y hy⟩
  choose μ hμ hsμ using fun x : X => huniv.ge (mem_univ x)
  refine ⟨⟨μ, hμ, fun x => ?_⟩⟩
  obtain ⟨C, hxC, hC⟩ := key x
  obtain ⟨G, -, hG⟩ := hC x (interior_subset hxC) _ (hμ x) (hsμ x)
  obtain ⟨G, hGx, hG⟩ := hC x (interior_subset hxC) _ (hμ x) (hsμ x)
  refine ⟨interior C, isOpen_interior, hxC, Extends.mono interior_subset ⟨G, fun z hz => ?_⟩⟩
  obtain ⟨hz1, hz2⟩ := hG z hz
  rcases IsGen.eq_or_eq_neg hZ hE hloc hz1 (hμ z) with h | h
  · exact h.symm
  · exfalso
    have h3 := (hsμ z).symm.trans hz2
    rw [h, map_neg, smul_neg, neg_eq_iff_add_eq_zero, ← two_smul k (r • _), smul_smul] at h3
    exact hr2 ((bijective_smul_gen hE hloc (IsGen.span_ofBase f hE hloc hz1)).1
      (h3.trans (zero_smul k _).symm))

/-- **Every manifold is orientable over a ring in which `2 = 0`.** -/
theorem orientation_of_two_eq_zero (h2 : (2 : k) = 0) : Nonempty (Orientation k X n) :=
  orientation_of_two_eq_zero' (Int.castRingHom k)
      (fun _ _ => Int.eq_one_or_neg_one_of_mul_eq_one) hE hloc h2

/-- **If `2 ≠ 0` in `k`, a connected manifold is orientable over `k` exactly when it is over `ℤ`.** -/
theorem orientation_iff_int [PreconnectedSpace X] (h2 : (2 : k) ≠ 0) :
    Nonempty (Orientation k X n) ↔ Nonempty (Orientation ℤ X n) := by
  refine ⟨fun ⟨o⟩ => ?_, fun ⟨o⟩ => orientation_of_base (Int.castRingHom k) hE hloc o⟩
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x⟩⟩
  · exact ⟨⟨fun x => isEmptyElim x, fun x => isEmptyElim x, fun x => isEmptyElim x⟩⟩
  · refine orientation_base_of_section (Int.castRingHom k)
      (fun _ _ => Int.eq_one_or_neg_one_of_mul_eq_one) hE hloc o.locallyConsistent (x₀ := x) fun h => h2 ?_
    exact (bijective_smul_gen hE hloc (o.gen x)).1 (h.trans (zero_smul k _).symm)

/-- **Hatcher, Theorem 3.26 (b).** For a closed connected manifold `M` of dimension `n + 1` that is not
orientable over `k`, the injective map `H_{n+1}(M; k) → H_{n+1}(M, M ∖ x; k)` has image the classes
killed by `2`. -/
theorem range_toPoint_of_not_orientable [CompactSpace X] [PreconnectedSpace X]
    (hno : ¬ Nonempty (Orientation k X n)) (x : X) :
    Function.Injective (toRelHS k {x} (n + 1)) ∧
      Set.range (toRelHS k {x} (n + 1)) = {α | (2 : k) • α = 0} := by
  refine ⟨toPoint_injective hE hloc x, Subset.antisymm ?_ fun α hα => ?_⟩
  · rintro _ ⟨c, rfl⟩
    by_contra h
    obtain ⟨o⟩ := orientation_base_of_section
      (Int.castRingHom k)
      (fun _ _ => Int.eq_one_or_neg_one_of_mul_eq_one) hE hloc
      (toPoint_mem_sections c) h
    exact hno (orientation_of_base (Int.castRingHom k) hE hloc o)
  · obtain ⟨s, hs, rfl⟩ := exists_section_eq
      (Int.castRingHom k)
      (fun _ _ => Int.eq_one_or_neg_one_of_mul_eq_one) hE hloc x hα
    obtain ⟨c, hc, -⟩ := exists_unique_class hE hloc hs
    exact ⟨c, hc x⟩

end MathlibExt.Orientability

end
