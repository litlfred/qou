import MathlibExt.ModifiedTrace.Renormalized

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Modified quantum dimensions and the re-normalised link invariant

Lemmas 1, 2, 11, 16, Theorem 3 and Corollary 17 of Geer, Patureau-Mirand and Turaev, for a ribbon
category `C` that is linear over a commutative ring `R`.

* The paper takes `R = End(𝟙)`. So the statements about `dim` assume that `r ↦ r • 𝟙` is a bijection
  from `R` to `End(𝟙)`.
* The paper assumes that `R` is a domain. Here `R` is any commutative ring, `K` is its ring of
  fractions, and `x ≠ 0` becomes "`x` is not a zero divisor". Over a domain the two agree.
* Ribbon graphs are the morphisms of `RibObj C`, and closed graphs are the endomorphisms of its unit
  object. `links P` is the set of closed graphs with an edge whose colour satisfies `P`. "Cutting an
  edge of `L` coloured `V`" is an endomorphism `T` of the word `V` whose closure `trR T` is `L`. By
  `links.exists_cutting` every graph in `links P` can be cut.

Reference: N. Geer, B. Patureau-Mirand, V. Turaev, *Modified quantum dimensions and re-normalized link
invariants*, Compos. Math. 145 (2009) (arXiv:0711.4229).
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

universe v u w

namespace RibbonGraph

open RibbonTrace

section Functor

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C]

theorem F_comp {X Y Z : RibObj C} (f : X ⟶ Y) (g : Y ⟶ Z) : F (f ≫ g) = F f ≫ F g := by
  obtain ⟨f, rfl⟩ := exists_mk f; obtain ⟨g, rfl⟩ := exists_mk g; rfl

theorem F_whiskerRight {X Y : RibObj C} (f : X ⟶ Y) (Z : RibObj C) : F (f ▷ Z) = F f ▷ obj Z := by
  obtain ⟨f, rfl⟩ := exists_mk f; rfl

/-- `F` carries the closure of a graph to the trace of its value. -/
theorem F_trR {X : RibObj C} (T : X ⟶ X) : F (trR T) = trR (F T) := by
  rw [trR, F_comp, F_comp, F_whiskerRight, F_comp]; rfl

/-- The partial trace without coherence isomorphisms left implicit. -/
theorem ptrR_explicit {D : Type*} [Category D] [MonoidalCategory D] [BraidedCategory D]
    [RightRigidCategory D] [RibbonCategory D] {X Y : D} (f : X ⊗ Y ⟶ X ⊗ Y) :
    ptrR f = (ρ_ X).inv ≫ X ◁ η_ Y Yᘁ ≫ (α_ _ _ _).inv ≫ f ▷ Yᘁ ≫ (X ◁ twist Y) ▷ Yᘁ ≫
      (α_ _ _ _).hom ≫ X ◁ (β_ Y Yᘁ).hom ≫ X ◁ ε_ Y Yᘁ ≫ (ρ_ X).hom := by
  rw [ptrR, rcap]; monoidal

/-- `F` carries a circle around a strand to the circle around the strand in `C`. -/
theorem F_openHopf (V W : C) :
    F (openHopf (RibObj.of V) (RibObj.of W)) = openHopf V W := by
  rw [openHopf, openHopf, ptrR_explicit, ptrR_explicit]; rfl

/-- Closed ribbon graphs with at least one edge whose colour satisfies `P`. -/
def links (P : C → Prop) : Set (𝟙_ (RibObj C) ⟶ 𝟙_ (RibObj C)) :=
  {L | ∃ d : Diagram .unit .unit, mk d = L ∧ d.HasEdge P}

omit [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] in
theorem Coloured.mono {P Q : C → Prop} (h : ∀ V, P V → Q V) {X : RibObj C} :
    Coloured P X → Coloured Q X := by
  induction X with
  | of V => exact h V
  | unit => exact _root_.id
  | tensor _ _ hX hY => exact .imp hX hY
  | dual _ hX => exact hX

omit [BraidedCategory C] [RibbonCategory C] in
theorem Diagram.HasEdge.mono {P Q : C → Prop} (h : ∀ V, P V → Q V) {X Y : RibObj C}
    (d : Diagram X Y) : d.HasEdge P → d.HasEdge Q := by
  induction d with
  | comp _ _ hf hg => exact .imp hf hg
  | whiskerLeft _ _ hf => exact .imp (Coloured.mono h) hf
  | whiskerRight _ _ hf => exact .imp hf (Coloured.mono h)
  | _ => exact .imp (Coloured.mono h) (Coloured.mono h)

theorem links.hasColour {K : Type w} {M : ModifiedTrace C K} {P : C → Prop}
    (h : ∀ V, P V → M.mem V) {L : 𝟙_ (RibObj C) ⟶ 𝟙_ (RibObj C)} (hL : L ∈ links P) :
    HasColour M L := by
  obtain ⟨d, rfl, hd⟩ := hL
  exact Diagram.HasEdge.mono h d hd

omit [BraidedCategory C] [RibbonCategory C] in
theorem trR_mem_links {P : C → Prop} {V : C} (hV : P V) (T : RibObj.of V ⟶ RibObj.of V) :
    trR T ∈ links P := by
  obtain ⟨d, rfl⟩ := exists_mk T
  exact ⟨_, rfl, Or.inl (Or.inr (Or.inl hV))⟩

omit [BraidedCategory C] [RibbonCategory C] in
/-- Every graph in `links P` can be cut at an edge with colour in `P`. -/
theorem links.exists_cutting {P : C → Prop} {L : 𝟙_ (RibObj C) ⟶ 𝟙_ (RibObj C)}
    (hL : L ∈ links P) : ∃ (V : C) (_ : P V) (T : RibObj.of V ⟶ RibObj.of V), trR T = L := by
  obtain ⟨d, rfl, hd⟩ := hL
  obtain ⟨Z, a, b, hZ, e⟩ := exists_level d hd
  obtain ⟨V, hV, T, h⟩ := exists_strand hZ (b ≫ a)
  exact ⟨V, hV, T, by rw [h, trR_comp_comm, e]; exact trR_unit _⟩

end Functor

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [MonoidalPreadditive C]
  {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]
  {K : Type w} [CommRing K] [Algebra R K] [IsFractionRing R K]

/-- The colours in the ideal `I(J)`. -/
def InIdeal {J : C} (hs : IsSimpleObj R J) (W : C) : Prop := Nonempty (IdealDecomposition hs W)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- `A(J) ⊆ I(J)`. -/
theorem inIdeal_of_inClass {J V : C} {hs : IsSimpleObj R J} (hV : InClass hs V) : InIdeal hs V :=
  ⟨{ n := 1, U := fun _ => V, V := fun _ => 𝟙_ C, inClass := fun _ => hV
     f := fun _ => (ρ_ V).inv, g := fun _ => (ρ_ V).hom, sum_eq := by simp }⟩

/-- **The re-normalised Reshetikhin–Turaev invariant** `F'` on closed ribbon graphs with an edge
coloured in the ideal `I(J)`. -/
noncomputable def renormalized (d₀ : K) {J : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    (L : links (InIdeal hs)) : K :=
  invariant (M := modifiedTrace d₀ hs hJ) L.1 (links.hasColour (fun _ h => h.some.mem) L.2)

/-- **Lemma 1.** An object `J` is ambidextrous if the braiding of `J` with itself commutes with every
endomorphism of `J ⊗ J`. A simple object `J` is ambidextrous if its dimension is cancellable, which over
a domain means `dim J ≠ 0`.

Cited result: arxiv-0711.4229v2#lemma:1
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#lemma:1 -/
theorem isAmbidextrous_criteria {J : C} :
    ((∀ f : J ⊗ J ⟶ J ⊗ J, f ≫ (β_ J J).hom = (β_ J J).hom ≫ f) → IsAmbidextrous J) ∧
    (IsSimpleObj R J → (Function.Injective fun r : R => r • dimR J) → IsAmbidextrous J) :=
  ⟨isAmbidextrous_of_braiding_comm, isAmbidextrous_of_dimR⟩

/-- **Lemma 2.** Let `U`, `V`, `W` be simple and `W` ambidextrous. For every ribbon graph `T` with two
inputs and two outputs coloured `U`, `V`,
`S'(U,W) S'(W,V) ⟨T closed at V⟩ = S'(V,W) S'(W,U) ⟨T closed at U⟩`.

Cited result: arxiv-0711.4229v2#lemma:2
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#lemma:2 -/
theorem sPrime_mul_bracket_closure {U V W : C} (hU : IsSimpleObj R U) (hV : IsSimpleObj R V)
    (hW : IsSimpleObj R W) (hA : IsAmbidextrous W)
    (T : RibObj.of U ⊗ RibObj.of V ⟶ RibObj.of U ⊗ RibObj.of V) :
    sPrime U hW * sPrime W hV * hU.bracket (F (ptrR T)) =
      sPrime V hW * sPrime W hU * hV.bracket (F (ptrL T)) := by
  have h := key_lemma hU hV hW hA (F T)
  have e₁ : F (ptrR T) = ptrR (X := U) (Y := V) (F T) := by
    rw [ptrR_explicit, ptrR_explicit]
    obtain ⟨T, rfl⟩ := exists_mk T
    rfl
  have e₂ : F (ptrL T) = ptrL (X := V) (Y := U) (F T) := by
    rw [ptrL_eq_ptrR, ptrL_eq_ptrR, ptrR_explicit, ptrR_explicit]
    obtain ⟨T, rfl⟩ := exists_mk T
    rfl
  rw [e₁, e₂]; exact h

/-- **Theorem 3.** Let `L` be a closed ribbon graph with an edge coloured `V ∈ A(J)`, and let `T_V` be
the graph that cutting this edge gives. Then `F'(L) = d_J(V) ⟨T_V⟩` does not depend on the edge that is
cut and is an isotopy invariant of `L`: there is exactly one function `F'` on isotopy classes with this
value for every cut.

Cited result: arxiv-0711.4229v2#theorem:3
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#theorem:3 -/
theorem existsUnique_renormalized (d₀ : K) {J : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J) :
    ∃! F' : links (InClass hs) → K, ∀ (V : C) (hV : InClass hs V) (T : RibObj.of V ⟶ RibObj.of V),
      F' ⟨trR T, trR_mem_links hV T⟩ =
        modDim d₀ hs hV * algebraMap R K (hV.simple.bracket (F T)) := by
  let M := modifiedTrace d₀ hs hJ
  have hM : ∀ V, InClass hs V → M.mem V := fun _ h => h.mem
  refine ⟨fun L => invariant (M := M) L.1 (links.hasColour hM L.2), fun V hV T => ?_,
    fun G hG => ?_⟩
  · refine (invariant_trR (M := M) (X := .of V) (hM V hV) T _).trans ?_
    exact modifiedTrace_inClass d₀ hs hJ hV _ _
  · funext ⟨L, hL⟩
    obtain ⟨V, hV, T, rfl⟩ := links.exists_cutting hL
    refine (hG V hV T).trans (Eq.symm ?_)
    refine (invariant_trR (M := M) (X := .of V) (hM V hV) T _).trans ?_
    exact modifiedTrace_inClass d₀ hs hJ hV _ _

/-- `F'` on a graph with an edge coloured `W ∈ I(J)`: expand the identity of `W` as `∑ gᵢ ∘ fᵢ` and cut
the edges coloured `Uᵢ ∈ A(J)`. The left side shows that the result does not depend on the expansion. -/
theorem renormalized_trR (d₀ : K) {J : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J) {W : C}
    (D : IdealDecomposition hs W) (T : RibObj.of W ⟶ RibObj.of W)
    (hL : trR T ∈ links (InIdeal hs)) :
    renormalized d₀ hs hJ ⟨trR T, hL⟩ = ∑ i, modDim d₀ hs (D.inClass i) *
      algebraMap R K ((D.inClass i).simple.bracket (ptrR (D.g i ≫ F T ≫ D.f i))) :=
  (invariant_trR (M := modifiedTrace d₀ hs hJ) (X := .of W) D.mem T _).trans
    (modifiedTrace_ideal d₀ hs hJ D _ (F T))

/-- On a graph with an edge coloured `V ∈ A(J)`, `F'` is the invariant of Theorem 3. -/
theorem renormalized_trR_inClass (d₀ : K) {J : C} (hs : IsSimpleObj R J) (hJ : IsAmbidextrous J)
    {V : C} (hV : InClass hs V) (T : RibObj.of V ⟶ RibObj.of V)
    (hL : trR T ∈ links (InIdeal hs)) :
    renormalized d₀ hs hJ ⟨trR T, hL⟩ =
      modDim d₀ hs hV * algebraMap R K (hV.simple.bracket (F T)) :=
  (invariant_trR (M := modifiedTrace d₀ hs hJ) (X := .of V) hV.mem T _).trans
    (modifiedTrace_inClass d₀ hs hJ hV _ (F T))

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **Lemma 11.** Let `J ∈ A(J)`, and let `d` be a function on `A(J)` such that `d(V) ⟨T_V⟩` does not
depend on the edge that is cut. Then `d = d_J` for some `d₀`. This `d₀` is `d(J)`, and it is not zero
unless `d` is zero. The paper takes `d₀ ≠ 0`, so it leaves out the case `d = 0`.

Cited result: arxiv-0711.4229v2#lemma:11
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#lemma:11 -/
theorem exists_eq_modDim {J : C} (hs : IsSimpleObj R J) (hJJ : InClass hs J)
    (d : ∀ V : C, InClass hs V → K)
    (hd : ∀ (V V' : C) (hV : InClass hs V) (hV' : InClass hs V') (T : RibObj.of V ⟶ RibObj.of V)
      (T' : RibObj.of V' ⟶ RibObj.of V'), trR T = trR T' →
        d V hV * algebraMap R K (hV.simple.bracket (F T)) =
          d V' hV' * algebraMap R K (hV'.simple.bracket (F T'))) :
    ∃ d₀ : K, (∀ (V : C) (hV : InClass hs V), d V hV = modDim d₀ hs hV) ∧
      ((∃ V hV, d V hV ≠ 0) → d₀ ≠ 0) := by
  have key : ∀ (V : C) (hV : InClass hs V), d V hV = modDim (d J hJJ) hs hV := by
    intro V hV
    have h := hd V J hV hJJ (openHopf (RibObj.of V) (RibObj.of J))
      (openHopf (RibObj.of J) (RibObj.of V)) (by
      rw [openHopf, openHopf, trR_ptrR, trR_ptrR, trR_comp_comm])
    rw [F_openHopf, F_openHopf] at h
    refine (IsLocalization.map_units K ⟨sPrime J hV.simple, hV.regular⟩).mul_right_cancel ?_
    exact h.trans (modDim_mul (d J hJJ) hs hV).symm
  refine ⟨d J hJJ, key, ?_⟩
  rintro ⟨V, hV, hne⟩ h0
  exact hne (by rw [key V hV, h0, modDim, zero_mul])

/-- **Lemma 16.** `dim V = d₀⁻¹ dim J · d_J(V)` for every `V ∈ A(J)`.

Cited result: arxiv-0711.4229v2#lemma:16
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#lemma:16 -/
theorem dimScalar_eq_modDim (h1 : IsSimpleObj R (𝟙_ C)) (d₀ : Kˣ) {J : C} (hs : IsSimpleObj R J) {V : C}
    (hV : InClass hs V) : algebraMap R K (dimScalar h1 V) =
      ↑d₀⁻¹ * algebraMap R K (dimScalar h1 J) * modDim (d₀ : K) hs hV := by
  rw [mul_assoc, ← dim_eq_modDim h1 (d₀ : K) hs hV, Units.inv_mul_cancel_left]

/-- The ordinary invariant and the re-normalised one: `d₀ F(L) = dim J · F'(L)`. -/
theorem F_eq_renormalized (h1 : IsSimpleObj R (𝟙_ C)) (d₀ : K) {J : C} (hs : IsSimpleObj R J)
    (hJ : IsAmbidextrous J) (L : links (InIdeal hs)) :
    d₀ * algebraMap R K (h1.bracket (F L.1)) =
      algebraMap R K (dimScalar h1 J) * renormalized d₀ hs hJ L := by
  obtain ⟨L, hL⟩ := L
  obtain ⟨W, hW, T, rfl⟩ := links.exists_cutting hL
  refine (congrArg (fun x => d₀ * algebraMap R K (h1.bracket x)) (F_trR T)).trans ?_
  refine (trR_eq_modifiedTrace h1 d₀ hs hJ hW.some.mem (F T)).trans ?_
  exact congrArg _ (invariant_trR (M := modifiedTrace d₀ hs hJ) (X := .of W) hW.some.mem T _).symm

/-- **Corollary 17.** If `dim J = 0`, then `dim V = 0` for all `V ∈ A(J)`, and `F(L) = 0` for all closed
graphs with an edge coloured in `I(J)`. If `dim J` is not a zero divisor, then `F'` is proportional
to `F`.

Cited result: arxiv-0711.4229v2#corollary:17
Cited result: modified-quantum-dimensions-and-re-normalized-link-invariant#corollary:17 -/
theorem dim_eq_zero_and_proportional (h1 : IsSimpleObj R (𝟙_ C)) (d₀ : K) {J : C} (hs : IsSimpleObj R J)
    (hJ : IsAmbidextrous J) :
    (dimR J = 0 → (∀ V, InClass hs V → dimR V = 0) ∧ ∀ L : links (InIdeal hs), F L.1 = 0) ∧
    (dimScalar h1 J ∈ nonZeroDivisors R → ∃ c : K, ∀ L : links (InIdeal hs),
      renormalized d₀ hs hJ L = c * algebraMap R K (h1.bracket (F L.1))) := by
  have inj := IsFractionRing.injective R K
  have hzero : ∀ f : 𝟙_ C ⟶ 𝟙_ C, algebraMap R K (h1.bracket f) = 0 → f = 0 := fun f hf => by
    rw [← h1.bracket_smul f, inj (hf.trans (map_zero _).symm), zero_smul]
  refine ⟨fun h0 => ?_, fun hd => ?_⟩
  · have hd : dimScalar h1 J = 0 := h1.bracket_eq (by rw [zero_smul, h0])
    refine ⟨fun V hV => hzero _ ?_, fun L => hzero _ ?_⟩
    · have := dim_eq_modDim (K := K) h1 1 hs hV
      rwa [hd, map_zero, zero_mul, one_mul] at this
    · have := F_eq_renormalized (K := K) h1 1 hs hJ L
      rwa [hd, map_zero, zero_mul, one_mul] at this
  · refine ⟨d₀ * IsLocalization.mk' K 1 ⟨_, hd⟩, fun L => ?_⟩
    refine (IsLocalization.map_units K ⟨dimScalar h1 J, hd⟩).mul_right_cancel ?_
    have m := IsLocalization.mk'_spec K 1 ⟨dimScalar h1 J, hd⟩
    rw [map_one] at m
    have e := F_eq_renormalized h1 d₀ hs hJ L
    simp only at m ⊢
    linear_combination -e - d₀ * algebraMap R K (h1.bracket (F L.1)) * m

end RibbonGraph
end MathlibExt
