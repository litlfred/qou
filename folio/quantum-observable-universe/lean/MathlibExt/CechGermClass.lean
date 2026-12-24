import MathlibExt.CechAveragedCochain

/-!
# Čech `H²` vanishes on a cover of dimension two, for any class of functions with partitions of unity

A `GermClass X A` is a notion of regularity at a point for functions `X → A` that depends only on
the germ and is closed under addition and negation: continuity, differentiability, smoothness.

Let `U` be an open cover of `X` such that no four distinct members meet, with a partition of unity
`ρ` subordinate to it. Let `𝓔` be a germ class with values in a real vector space `E` that is stable
under multiplication by each `ρₘ`, let `𝓖` be a germ class with values in an abelian group `A`, and
let `e : E → A` be a homomorphism carrying `𝓔` to `𝓖`. If every regular function on a triple
intersection of distinct members is `e ∘ L` with `L` regular there, then every regular Čech
2-cocycle is the coboundary of a regular 1-cochain (`exists_primitive`).

**Why.** Normalise the cocycle to an alternating one, lift it through `e` on distinct triples, and
extend the lift by alternation. With no quadruple intersections the lift is a cocycle, and its
average against `ρ` is a primitive. The last step is a hypothesis of `exists_primitive_of_solve`, so
that classes without partitions of unity, such as holomorphic functions, are covered as well.

No topology on `E` or `A`, and no condition on `X`, is used beyond the partition of unity.
`QOU.Transcendental.LiftingDescent.CechBand.class_eq_one` is the case of continuous functions.

## References
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open TopologicalSpace NerveNormalize Filter Topology

namespace CentralExtension.Cech

/-- A notion of regularity at a point that depends only on the germ, closed under sums and
negatives. -/
structure GermClass (X A : Type*) [TopologicalSpace X] [AddCommGroup A] where
  /-- `f` is regular at `x`. -/
  At : (X → A) → X → Prop
  congr : ∀ {f g x}, At f x → f =ᶠ[𝓝 x] g → At g x
  zero : ∀ x, At (fun _ => 0) x
  add : ∀ {f g x}, At f x → At g x → At (fun y => f y + g y) x
  neg : ∀ {f x}, At f x → At (fun y => -f y) x

namespace GermClass

variable {X A : Type*} [TopologicalSpace X] [AddCommGroup A] (𝓖 : GermClass X A)

theorem sub {f g : X → A} {x : X} (hf : 𝓖.At f x) (hg : 𝓖.At g x) :
    𝓖.At (fun y => f y - g y) x := by
  simpa only [sub_eq_add_neg] using 𝓖.add hf (𝓖.neg hg)

theorem sum {κ : Type*} (s : Finset κ) {f : κ → X → A} {x : X} (hf : ∀ m ∈ s, 𝓖.At (f m) x) :
    𝓖.At (fun y => ∑ m ∈ s, f m y) x := by
  induction s using Finset.cons_induction with
  | empty => simpa using 𝓖.zero x
  | cons a s ha ih =>
    simp only [Finset.sum_cons]
    exact 𝓖.add (hf a (by simp)) (ih fun m hm => hf m (by simp [hm]))

end GermClass

variable {X I E A : Type} [TopologicalSpace X] [LinearOrder I] {U : I → Opens X}
  [AddCommGroup E] [AddCommGroup A]

/-- The alternating extension of a regular cochain is regular. -/
theorem GermClass.altExtend (𝓔 : GermClass X E) {l : I → I → I → X → E} {x : X}
    (hl : ∀ i j k, x ∈ U i → x ∈ U j → x ∈ U k → 𝓔.At (l i j k) x) {i j k : I} (hi : x ∈ U i)
    (hj : x ∈ U j) (hk : x ∈ U k) :
    𝓔.At (fun y => Cech.altExtend (fun a b c => l a b c y) i j k) x := by
  unfold Cech.altExtend
  split_ifs
  exacts [hl _ _ _ hi hj hk, hl _ _ _ hk hi hj, 𝓔.neg (hl _ _ _ hi hk hj), 𝓔.zero x,
    𝓔.neg (hl _ _ _ hj hi hk), 𝓔.neg (hl _ _ _ hk hj hi), hl _ _ _ hj hk hi, 𝓔.zero x, 𝓔.zero x]

/-- The correction term of the normalisation is regular. -/
theorem GermClass.normalise_pair (𝓖 : GermClass X A) {c : I → I → I → X → A}
    (hcr : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (c i j k) x) (i j : I) (x : X)
    (hi : x ∈ U i) (hj : x ∈ U j) :
    𝓖.At (fun x => w1 (fun a b d => c a b d x) i j + w2 (fun a b d => c a b d x) i j) x := by
  refine 𝓖.add (hcr i i j x hi hi hj) ?_
  unfold w2
  split_ifs
  · exact 𝓖.zero x
  · unfold V1 cob w1
    exact 𝓖.sub (hcr j i j x hj hi hj) (𝓖.sub (𝓖.add (hcr j j i x hj hj hi)
      (hcr i i j x hi hi hj)) (hcr j j j x hj hj hj))

/-- The normalised cocycle is regular. -/
theorem GermClass.normalise (𝓖 : GermClass X A) {c : I → I → I → X → A}
    (hcr : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (c i j k) x) (i j k : I) (x : X)
    (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k) :
    𝓖.At (fun x => V2 (fun a b d => c a b d x) i j k) x := by
  simp only [V2_eq_sub_cob]
  exact 𝓖.sub (hcr i j k x hi hj hk) (𝓖.sub (𝓖.add (𝓖.normalise_pair hcr i j x hi hj)
    (𝓖.normalise_pair hcr j k x hj hk)) (𝓖.normalise_pair hcr i k x hi hk))

/-- Lifts of the values of a cocycle along `e` give lifts of the normalised cocycle. -/
theorem exists_lift_normalise (𝓔 : GermClass X E) (e : E →+ A) {c : I → I → I → X → A}
    (hlift : ∀ i j k, ∃ L : X → E, ∀ x, x ∈ U i → x ∈ U j → x ∈ U k →
      𝓔.At L x ∧ e (L x) = c i j k x) (i j k : I) :
    ∃ L : X → E, ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k →
      𝓔.At L x ∧ e (L x) = V2 (fun a b d => c a b d x) i j k := by
  choose L hL using hlift
  refine ⟨fun x => V2 (fun a b d => L a b d x) i j k, fun x ⟨hi, hj, hk⟩ =>
    ⟨𝓔.normalise (fun a b d x ha hb hd => (hL a b d x ha hb hd).1) i j k x hi hj hk, ?_⟩⟩
  have hw2 : ∀ a b, x ∈ U a → x ∈ U b →
      e (w2 (fun a b d => L a b d x) a b) = w2 (fun a b d => c a b d x) a b := fun a b ha hb => by
    unfold w2
    split_ifs
    · exact map_zero e
    · simp only [V1, cob, w1, map_sub, map_add, (hL b a b x hb ha hb).2, (hL b b a x hb hb ha).2,
        (hL a a b x ha ha hb).2, (hL b b b x hb hb hb).2]
  simp only [V2, V1, cob, w1, map_sub, map_add, hw2 i j hi hj, hw2 j k hj hk, hw2 i k hi hk,
    (hL i j k x hi hj hk).2, (hL i i j x hi hi hj).2, (hL j j k x hj hj hk).2,
    (hL i i k x hi hi hk).2]

/-- **From an additive primitive to a multiplicative one.** Let `V` refine `U` by shrinking its
members. If the normalised cocycle is `e ∘ L` with `L` regular on triple intersections of `U`, and every alternating regular `E`-valued cochain on `U` is the coboundary of a regular 1-cochain on
`V`, then every regular 2-cocycle on `U` is the coboundary of a regular 1-cochain on `V`. -/
theorem exists_primitive_of_solve {V : I → Opens X} (hVU : ∀ i, V i ≤ U i) (𝓔 : GermClass X E)
    (𝓖 : GermClass X A)
    (hsolve : ∀ l : I → I → I → X → E,
      (∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓔.At (l i j k) x) →
      ∃ a : I → I → X → E, (∀ i j x, x ∈ V i → x ∈ V j → 𝓔.At (a i j) x) ∧
        ∀ i j k x, x ∈ V i → x ∈ V j → x ∈ V k →
          cob (fun b c => a b c x) i j k = Cech.altExtend (fun b c d => l b c d x) i j k)
    (e : E →+ A) (he : ∀ L x, 𝓔.At L x → 𝓖.At (fun y => e (L y)) x)
    (c : I → I → I → X → A)
    (hlift : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∃ L : X → E, ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k →
      𝓔.At L x ∧ e (L x) = V2 (fun a b d => c a b d x) i j k)
    (hcr : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (c i j k) x)
    (hcc : ∀ x, IsCocycle (fun s => ∀ i ∈ s, x ∈ U i) fun i j k => c i j k x) :
    ∃ g : I → I → X → A, (∀ i j x, x ∈ V i → x ∈ V j → 𝓖.At (g i j) x) ∧
      ∀ i j k x, x ∈ V i → x ∈ V j → x ∈ V k → c i j k x = g i j x + g j k x - g i k x := by
  let W : I → I → X → A := fun i j x =>
    w1 (fun a b d => c a b d x) i j + w2 (fun a b d => c a b d x) i j
  have hWr : ∀ i j x, x ∈ U i → x ∈ U j → 𝓖.At (W i j) x := 𝓖.normalise_pair hcr
  let N : I → I → I → X → A := fun i j k x => V2 (fun a b d => c a b d x) i j k
  have hN : ∀ i j k x, N i j k x = c i j k x - cob (fun a b => W a b x) i j k := fun i j k x =>
    V2_eq_sub_cob i j k
  have hl : ∀ i j k, ∃ L : X → E, ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → 𝓔.At L x ∧
      (i ≠ j → j ≠ k → i ≠ k → e (L x) = N i j k x) := by
    intro i j k
    by_cases h : i ≠ j ∧ j ≠ k ∧ i ≠ k
    · obtain ⟨L, h1⟩ := hlift i j k h.1 h.2.1 h.2.2
      exact ⟨L, fun x hx => ⟨(h1 x hx).1, fun _ _ _ => (h1 x hx).2⟩⟩
    · exact ⟨fun _ => 0, fun x _ => ⟨𝓔.zero x, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩⟩
  choose l hl using hl
  obtain ⟨a, har, ha⟩ := hsolve l fun i j k x hi hj hk => (hl i j k x ⟨hi, hj, hk⟩).1
  refine ⟨fun i j x => e (a i j x) + W i j x, fun i j x hi hj => 𝓖.add (he _ x (har i j x hi hj))
    (hWr i j x (hVU i hi) (hVU j hj)), fun i j k x hi hj hk => ?_⟩
  have h1 := ha i j k x hi hj hk
  replace hi := hVU i hi
  replace hj := hVU j hj
  replace hk := hVU k hk
  have hQ : Simplicial fun s : Finset I => ∀ i ∈ s, x ∈ U i :=
    ⟨fun hts hs i hi => hs i (hts hi)⟩
  have h2 : e (altExtend (fun a b d => l a b d x) i j k) = N i j k x := by
    refine map_altExtend e _ (fun a b d => N a b d x) (fun a => x ∈ U a)
      (fun a b d ha hb hd h h' h'' => (hl a b d x ⟨ha, hb, hd⟩).2 h h' h'')
      (fun a b d ha hb hd => ?_) hi hj hk
    refine V2_alt hQ (hcc x) (x := a) (y := b) (z := d) ?_ (by simp) (by simp) (by simp)
    intro t ht
    simp only [Finset.mem_insert, Finset.mem_singleton] at ht
    rcases ht with rfl | rfl | rfl <;> assumption
  rw [← h1, hN] at h2
  simp only [cob, map_add, map_sub] at h2
  change c i j k x = (e (a i j x) + W i j x) + (e (a j k x) + W j k x) -
    (e (a i k x) + W i k x)
  linear_combination (norm := abel) -h2

variable [Module ℝ E]

/-- The average of a regular cochain against a partition of unity is regular. -/
theorem GermClass.average (𝓔 : GermClass X E) (ρ : PartitionOfUnity I X)
    (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    (hsmul : ∀ m L x, 𝓔.At L x → 𝓔.At (fun y => ρ m y • L y) x) {l : I → I → I → X → E} {x : X}
    (hl : ∀ i j k, x ∈ U i → x ∈ U j → x ∈ U k → 𝓔.At (l i j k) x) {i j : I} (hi : x ∈ U i)
    (hj : x ∈ U j) : 𝓔.At (Cech.average ρ l i j) x := by
  obtain ⟨N, hN, hfin⟩ := ρ.locallyFinite x
  refine 𝓔.congr (𝓔.sum hfin.toFinset
    (f := fun m y => ρ m y • Cech.altExtend (fun a b c => l a b c y) m i j) fun m _ => ?_) ?_
  · by_cases hx : x ∈ tsupport (ρ m)
    · exact hsmul m _ x (𝓔.altExtend hl (hρ m hx) hi hj)
    · refine 𝓔.congr (𝓔.zero x) ?_
      filter_upwards [(isClosed_tsupport (ρ m)).isOpen_compl.mem_nhds hx] with y hy
      rw [image_eq_zero_of_notMem_tsupport hy, zero_smul]
  · filter_upwards [hN] with y hy
    refine (finsum_eq_sum_of_support_subset _ fun m hm => ?_).symm
    simp only [Set.Finite.coe_toFinset, Set.mem_setOf_eq]
    refine ⟨y, fun h => hm ?_, hy⟩
    change ρ m y • _ = (0 : E)
    rw [h, zero_smul]

/-- **`Ȟ² = 0` on a cover of dimension two.** Every regular 2-cocycle is the coboundary of a regular
1-cochain. -/
theorem exists_primitive (𝓔 : GermClass X E) (𝓖 : GermClass X A) (ρ : PartitionOfUnity I X)
    (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    (hsmul : ∀ m L x, 𝓔.At L x → 𝓔.At (fun y => ρ m y • L y) x)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (e : E →+ A) (he : ∀ L x, 𝓔.At L x → 𝓖.At (fun y => e (L y)) x)
    (hlift : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : X → A,
      (∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → 𝓖.At f x) →
      ∃ L : X → E, ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → 𝓔.At L x ∧ e (L x) = f x)
    (V : I → I → I → X → A)
    (hVr : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → 𝓖.At (V i j k) x)
    (hVc : ∀ x, IsCocycle (fun s => ∀ i ∈ s, x ∈ U i) fun i j k => V i j k x) :
    ∃ g : I → I → X → A, (∀ i j x, x ∈ U i → x ∈ U j → 𝓖.At (g i j) x) ∧
      ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → V i j k x = g i j x + g j k x - g i k x := by
  exact exists_primitive_of_solve (fun _ => le_rfl) 𝓔 𝓖 (fun l hl => ⟨average ρ l,
    fun i j x hi hj => 𝓔.average ρ hρ hsmul (fun a b c ha hb hc => hl a b c x ha hb hc) hi hj,
    fun i j k x hi hj hk => cob_average ρ hρ h4 l hi hj hk⟩) e he V (fun i j k h h' h'' =>
    hlift i j k h h' h'' _ fun x hx => 𝓖.normalise hVr i j k x hx.1 hx.2.1 hx.2.2) hVr hVc

end CentralExtension.Cech
