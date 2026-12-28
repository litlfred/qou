import MathlibExt.CechColimit
import MathlibExt.CechGermClass

/-!
# The presheaf of regular functions, and the vanishing of its Čech `H²`

For a germ class `𝓖` on `X` with values in an abelian group `A`, `germPresheaf 𝓖` is the presheaf of
groups whose sections over `V` are the functions `V → A` that are regular at each point of `V`.
`class_eq_one` restates `exists_primitive` for it: on a cover of dimension two with a partition of
unity, and with lifts along `e : E → A` on triple intersections, every class in
`Ȟ²(U, germPresheaf 𝓖)` is trivial. This is the form in which `yekutieli_gerbe_tower_lift_iff` uses
the band of a gerbe. `exists_value` and `pull_class_eq_one_of_value` are the steps from classes to
functions and back, on any refinement.

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace NerveNormalize Filter Topology

namespace CentralExtension.Cech

section Presheaf

variable {X A : Type} [TopologicalSpace X] [AddCommGroup A] (𝓖 : GermClass X A)

/-- The functions on `V` that are regular at each point of `V`. -/
def GermClass.sections (V : Opens X) : Subgroup (V → Multiplicative A) where
  carrier := {f | ∀ x : V, ∃ F : X → A, 𝓖.At F x ∧ ∀ v : V, F v = (f v).toAdd}
  one_mem' x := ⟨fun _ => 0, 𝓖.zero x, fun _ => rfl⟩
  mul_mem' hf hg x := by
    obtain ⟨F, hF, hF'⟩ := hf x
    obtain ⟨G, hG, hG'⟩ := hg x
    exact ⟨_, 𝓖.add hF hG, fun v => by simp [hF', hG']⟩
  inv_mem' hf x := by
    obtain ⟨F, hF, hF'⟩ := hf x
    exact ⟨_, 𝓖.neg hF, fun v => by simp [hF']⟩

/-- The presheaf of regular functions. -/
def germPresheaf : (Opens X)ᵒᵖ ⥤ GrpCat.{0} where
  obj V := GrpCat.of (𝓖.sections V.unop)
  map {V W} i := GrpCat.ofHom
    { toFun := fun f => ⟨fun w => f.1 ⟨w, leOfHom i.unop w.2⟩, fun x => by
        obtain ⟨F, hF, hF'⟩ := f.2 ⟨x, leOfHom i.unop x.2⟩
        exact ⟨F, hF, fun v => hF' ⟨v, leOfHom i.unop v.2⟩⟩⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  map_id _ := rfl
  map_comp _ _ := rfl

theorem germPresheaf_comm (V : (Opens X)ᵒᵖ) (f g : (germPresheaf 𝓖).obj V) : f * g = g * f :=
  Subtype.ext (mul_comm (f : 𝓖.sections V.unop).1 (g : 𝓖.sections V.unop).1)

/-- The value of a section at a point. -/
def germVal {V : (Opens X)ᵒᵖ} (f : (germPresheaf 𝓖).obj V) (x : V.unop) : A :=
  ((f : 𝓖.sections V.unop).1 x).toAdd

end Presheaf

variable {X I A : Type} [TopologicalSpace X] [LinearOrder I] {U : I → Opens X} [AddCommGroup A]

/-- The values of a 2-cocycle are regular functions that satisfy the cocycle identity. -/
theorem exists_value (𝓖 : GermClass X A) (c : CechGerbe.TwoCocycle U (germPresheaf 𝓖)) :
    ∃ W : I → I → I → X → A, (∀ (i j k : I) (x : X) {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j)
        (d : T ⟶ U k) (h : x ∈ T), W i j k x = germVal 𝓖 (c.ev i j k a b d) ⟨x, h⟩) ∧
      (∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (W i j k) x) ∧
      ∀ x, IsCocycle (fun s => ∀ i ∈ s, x ∈ U i) fun i j k => W i j k x := by
  have h : ∀ (i j k : I) (x : X), ∃ z : A, ∀ {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j)
      (d : T ⟶ U k) (h : x ∈ T), z = germVal 𝓖 (c.ev i j k a b d) ⟨x, h⟩ := by
    intro i j k x
    by_cases hx : x ∈ U i ⊓ U j ⊓ U k
    · refine ⟨germVal 𝓖 (c.ev i j k (homOfLE (inf_le_left.trans inf_le_left))
        (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right)) ⟨x, hx⟩,
        fun {T} a b d h => ?_⟩
      have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf (leOfHom a) (leOfHom b)) (leOfHom d)
      exact congrArg (fun f => germVal 𝓖 f ⟨x, h⟩)
        (c.ev_precomp i j k (homOfLE hT) (homOfLE (inf_le_left.trans inf_le_left))
          (homOfLE (inf_le_left.trans inf_le_right)) (homOfLE inf_le_right))
    · exact ⟨0, fun a b d h => absurd ⟨⟨leOfHom a h, leOfHom b h⟩, leOfHom d h⟩ hx⟩
  choose W hW using h
  refine ⟨W, hW, fun i j k x hi hj hk => ?_, fun x i j k l hQ => ?_⟩
  · have hx : x ∈ U i ⊓ U j ⊓ U k := ⟨⟨hi, hj⟩, hk⟩
    let a : U i ⊓ U j ⊓ U k ⟶ U i := homOfLE (inf_le_left.trans inf_le_left)
    let b : U i ⊓ U j ⊓ U k ⟶ U j := homOfLE (inf_le_left.trans inf_le_right)
    let d : U i ⊓ U j ⊓ U k ⟶ U k := homOfLE inf_le_right
    obtain ⟨F, hF, hF'⟩ := (c.ev i j k a b d : 𝓖.sections _).2 ⟨x, hx⟩
    refine 𝓖.congr hF ?_
    filter_upwards [(U i ⊓ U j ⊓ U k).isOpen.mem_nhds hx] with y hy
    exact (hF' ⟨y, hy⟩).trans (hW i j k y a b d hy).symm
  · have hx : x ∈ U i ⊓ U j ⊓ (U k ⊓ U l) :=
      ⟨⟨hQ i (by simp), hQ j (by simp)⟩, hQ k (by simp), hQ l (by simp)⟩
    let a : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U i := homOfLE (inf_le_left.trans inf_le_left)
    let b : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U j := homOfLE (inf_le_left.trans inf_le_right)
    let d : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U k := homOfLE (inf_le_right.trans inf_le_left)
    let f : U i ⊓ U j ⊓ (U k ⊓ U l) ⟶ U l := homOfLE (inf_le_right.trans inf_le_right)
    have h := congrArg (fun g => germVal 𝓖 g ⟨x, hx⟩) (c.cocycle i j k l a b d f)
    dsimp only
    rw [hW i j k x a b d hx, hW i k l x a d f hx, hW j k l x b d f hx, hW i j l x a b f hx]
    exact h

omit [LinearOrder I] in
/-- **A cocycle with a regular primitive on a refinement has trivial class there.** The hypothesis
is about functions; the conclusion is about the class of the pullback. -/
theorem pull_class_eq_one_of_value (𝓖 : GermClass X A) {J : Type} {V : J → Opens X} (r : J → I)
    (f : ∀ j, V j ⟶ U (r j)) (c : CechGerbe.TwoCocycle U (germPresheaf 𝓖))
    {W : I → I → I → X → A} (hW : ∀ (i j k : I) (x : X) {T : Opens X} (a : T ⟶ U i) (b : T ⟶ U j)
      (d : T ⟶ U k) (h : x ∈ T), W i j k x = germVal 𝓖 (c.ev i j k a b d) ⟨x, h⟩)
    {g : J → J → X → A} (hg : ∀ i j x, x ∈ V i → x ∈ V j → 𝓖.At (g i j) x)
    (hgW : ∀ i j k x, x ∈ V i → x ∈ V j → x ∈ V k →
      W (r i) (r j) (r k) x = g i j x + g j k x - g i k x) :
    (c.pull r f).class = 1 := by
  rw [CechGerbe.TwoCocycle.class_eq_one_iff (germPresheaf_comm 𝓖)]
  refine ⟨{ ev := fun i j T a b => (⟨fun x => .ofAdd (g i j x), fun x =>
              ⟨g i j, hg i j x (leOfHom a x.2) (leOfHom b x.2), fun _ => rfl⟩⟩ : 𝓖.sections T)
            ev_precomp := fun i j T T' φ a b => rfl }, fun i j k T a b d => ?_⟩
  refine Subtype.ext (funext fun x => ?_)
  have h := hgW i j k x (leOfHom a x.2) (leOfHom b x.2) (leOfHom d x.2)
  rw [hW _ _ _ x (a ≫ f i) (b ≫ f j) (d ≫ f k) x.2, sub_eq_add_neg] at h
  exact congrArg Multiplicative.ofAdd h

/-- The same for a cover whose members are shrunk, with the primitive given for all cocycles. -/
theorem pull_class_eq_one_of_primitive (𝓖 : GermClass X A) {V : I → Opens X} (f : ∀ i, V i ⟶ U i)
    (hprim : ∀ W : I → I → I → X → A,
      (∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (W i j k) x) →
      (∀ x, IsCocycle (fun s => ∀ i ∈ s, x ∈ U i) fun i j k => W i j k x) →
      ∃ g : I → I → X → A, (∀ i j x, x ∈ V i → x ∈ V j → 𝓖.At (g i j) x) ∧
        ∀ i j k x, x ∈ V i → x ∈ V j → x ∈ V k → W i j k x = g i j x + g j k x - g i k x)
    (c : CechGerbe.TwoCocycle U (germPresheaf 𝓖)) : (c.pull id f).class = 1 := by
  obtain ⟨W, hW, hWr, hWc⟩ := exists_value 𝓖 c
  obtain ⟨g, hg, hgW⟩ := hprim W hWr hWc
  exact pull_class_eq_one_of_value 𝓖 id f c hW hg hgW

variable {X I E A : Type} [TopologicalSpace X] [LinearOrder I] {U : I → Opens X}
  [AddCommGroup E] [AddCommGroup A] [Module ℝ E]

/-- **`Ȟ²(U, 𝓖) = 1` on a cover of dimension two.** -/
theorem class_eq_one (𝓔 : GermClass X E) (𝓖 : GermClass X A) (ρ : PartitionOfUnity I X)
    (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    (hsmul : ∀ m L x, 𝓔.At L x → 𝓔.At (fun y => ρ m y • L y) x)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (e : E →+ A) (he : ∀ L x, 𝓔.At L x → 𝓖.At (fun y => e (L y)) x)
    (hlift : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : X → A,
      (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → 𝓖.At f x) →
      ∃ L : X → E, ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → 𝓔.At L x ∧ e (L x) = f x)
    (c : CechGerbe.TwoCocycle U (germPresheaf 𝓖)) : c.class = 1 := by
  have h := pull_class_eq_one_of_primitive 𝓖 (fun i => 𝟙 (U i))
    (exists_primitive 𝓔 𝓖 ρ hρ hsmul h4 e he hlift) c
  have hc : c.pull id (fun i => 𝟙 (U i)) = c := by
    cases c
    simp [CechGerbe.TwoCocycle.pull, pullTwoCochain]
  rwa [hc] at h

end CentralExtension.Cech
