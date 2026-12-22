import QOU.Core.PL.UniformBarycenter
import Mathlib.Analysis.Convex.Star

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.Cech.SimplexPieces — linear pieces of a simplicial complex, over an ordered ring

For a finite simplicial complex `F` on `V`, `Real4 F` is the set of barycentric points over an
ordered commutative ring `K`: nonnegative coordinates summing to `1`, with support in a face. A
linear piece `piece F S L` is cut out by positivity of the coordinates in `S` and of the linear
forms in `L`. It is admissible if every form is nonpositive on the vertices outside `S`.

* `piece_inter`, `Admissible.union`: pieces are closed under intersection.
* `piece_starConvex`: an admissible piece is star-convex about any of its points supported on `S`,
  and `proj_mem` supplies such a point by restricting to `S` and rescaling. The rescaling takes
  the inverse of the total weight on `S` as an explicit argument, so no field is needed.
* `inter_nonempty_iff`: the piece of `S` is nonempty iff `S` lies in a face, over an ordered
  `ℚ`-algebra (the uniform barycentric point is the witness).

The topology of the realisation over `ℝ` is in
`QOU.Transcendental.BraidKnotOctonion.CechPLComplex`. No `sorry`, no axiom, no empirical input.

Archimedean step: none.
-/

namespace CentralExtension.Cech.PL

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

/-- Geometric realisation inside the standard simplex of `K^V`. -/
def Real4 : Set (V → K) :=
  {p | (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ ∃ f ∈ F, ∀ i, 0 < p i → i ∈ f}

/-- Value of the linear form with coefficient vector `ℓ`. -/
def lf (ℓ p : V → K) : K := ∑ w, ℓ w * p w

/-- A **linear piece** of the ambient simplex. -/
def pieceA (S : Finset V) (L : Set (V → K)) : Set (V → K) :=
  {p | p ∈ Real4 F ∧ (∀ v ∈ S, 0 < p v) ∧ ∀ ℓ ∈ L, 0 < lf ℓ p}

/-- A **linear piece** of the realised complex. -/
def piece (S : Finset V) (L : Set (V → K)) : Set {p : V → K // p ∈ Real4 F} :=
  {x | (∀ v ∈ S, 0 < x.1 v) ∧ ∀ ℓ ∈ L, 0 < lf ℓ x.1}

/-- Every form has nonpositive coefficients outside `S`. -/
def Admissible (S : Finset V) (L : Set (V → K)) : Prop := ∀ ℓ ∈ L, ∀ w ∉ S, ℓ w ≤ 0

theorem Admissible.union {S S' : Finset V} {L L' : Set (V → K)} (h : Admissible S L)
    (h' : Admissible S' L') : Admissible (S ∪ S') (L ∪ L') := by
  rintro ℓ (hℓ | hℓ) w hw
  · exact h ℓ hℓ w fun hS => hw (Finset.mem_union_left _ hS)
  · exact h' ℓ hℓ w fun hS => hw (Finset.mem_union_right _ hS)

theorem admissible_empty (S : Finset V) : Admissible S (∅ : Set (V → K)) := fun _ h => h.elim

theorem piece_inter (S S' : Finset V) (L L' : Set (V → K)) :
    piece F S L ∩ piece F S' L' = piece F (S ∪ S') (L ∪ L') := by
  ext x
  simp only [piece, Set.mem_inter_iff, Set.mem_setOf_eq, Finset.mem_union, Set.mem_union]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨fun v hv => hv.elim (h1 v) (h3 v), fun ℓ hℓ => hℓ.elim (h2 ℓ) (h4 ℓ)⟩
  · rintro ⟨h1, h2⟩
    exact ⟨⟨fun v hv => h1 v (Or.inl hv), fun ℓ hℓ => h2 ℓ (Or.inl hℓ)⟩,
      fun v hv => h1 v (Or.inr hv), fun ℓ hℓ => h2 ℓ (Or.inr hℓ)⟩

theorem piece_image (S : Finset V) (L : Set (V → K)) :
    Subtype.val '' piece F S L = pieceA F S L := by
  ext p; constructor
  · rintro ⟨x, hx, rfl⟩; exact ⟨x.2, hx⟩
  · rintro ⟨hp, hS⟩; exact ⟨⟨p, hp⟩, hS, rfl⟩

/-- The restriction of `p` to `S`, rescaled by `r`. -/
def proj (S : Finset V) (r : K) (p : V → K) : V → K := fun w => if w ∈ S then p w * r else 0

theorem lf_proj (S : Finset V) (r : K) (ℓ p : V → K) :
    lf ℓ (proj S r p) = (∑ w ∈ S, ℓ w * p w) * r := by
  unfold lf proj
  simp only [mul_ite, mul_zero]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_mul]
  exact Finset.sum_congr rfl fun w _ => (mul_assoc _ _ _).symm

theorem lf_split (S : Finset V) (ℓ p : V → K) :
    lf ℓ p = ∑ w ∈ S, ℓ w * p w + ∑ w ∈ Finset.univ.filter (· ∉ S), ℓ w * p w := by
  unfold lf
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (· ∈ S)]
  congr 1
  rw [Finset.filter_mem_eq_inter, Finset.univ_inter]

/-- Restricting a point of an admissible piece to `S` and rescaling by the inverse `r` of its
weight on `S` stays in the piece: dropping the outside vertices can only raise the forms. -/
theorem proj_mem {S : Finset V} {L : Set (V → K)} (hL : Admissible S L)
    {p : V → K} (hp : p ∈ pieceA F S L) {r : K} (hr : 0 < r) (hsr : (∑ u ∈ S, p u) * r = 1) :
    proj S r p ∈ pieceA F S L := by
  obtain ⟨⟨hp0, hp1, f, hf, hpf⟩, hpS, hpL⟩ := hp
  refine ⟨⟨fun i => ?_, ?_, f, hf, fun i hi => ?_⟩, fun v hv => ?_, fun ℓ hℓ => ?_⟩
  · unfold proj; split_ifs
    · exact mul_nonneg (hp0 i) hr.le
    · exact le_rfl
  · unfold proj
    rw [Finset.sum_ite_mem, Finset.univ_inter, ← Finset.sum_mul, hsr]
  · unfold proj at hi
    split_ifs at hi with h
    · exact hpf i (hpS i h)
    · exact (lt_irrefl _ hi).elim
  · simp only [proj, if_pos hv]; exact mul_pos (hpS v hv) hr
  · rw [lf_proj]
    apply mul_pos _ hr
    have h1 := hpL ℓ hℓ
    rw [lf_split S] at h1
    have h2 : ∑ w ∈ Finset.univ.filter (· ∉ S), ℓ w * p w ≤ 0 :=
      Finset.sum_nonpos fun w hw => mul_nonpos_of_nonpos_of_nonneg
        (hL ℓ hℓ w (Finset.mem_filter.1 hw).2) (hp0 w)
    linarith

theorem proj_pos_mem {S : Finset V} {r : K} {p : V → K} {w : V} (h : 0 < proj S r p w) :
    w ∈ S := by
  by_contra hw; simp [proj, hw] at h

/-- An admissible piece is star-convex about any of its points supported on `S`. -/
theorem piece_starConvex {S : Finset V} {L : Set (V → K)}
    {c : V → K} (hc : c ∈ pieceA F S L) (hcS : ∀ w, 0 < c w → w ∈ S) :
    StarConvex K c (pieceA F S L) := by
  obtain ⟨⟨hc0, hc1, -, -, -⟩, hcpos, hcL⟩ := hc
  intro p ⟨⟨hp0, hp1, g, hg, hpg⟩, hpS, hpL⟩ a b ha hb hab
  have hlin : ∀ ℓ : V → K, lf ℓ (a • c + b • p) = a * lf ℓ c + b * lf ℓ p := by
    intro ℓ; unfold lf
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add, Finset.sum_add_distrib,
      Finset.mul_sum]
    congr 1 <;> exact Finset.sum_congr rfl fun _ _ => by ring
  have hpos : ∀ x y : K, 0 < x → 0 < y → 0 < a * x + b * y := by
    intro x y hx hy
    rcases ha.eq_or_lt with h | h
    · subst h; have : b = 1 := by linarith
      subst this; simpa using hy
    · exact add_pos_of_pos_of_nonneg (mul_pos h hx) (mul_nonneg hb hy.le)
  refine ⟨⟨fun i => ?_, ?_, g, hg, fun i hi => ?_⟩, fun v hv => ?_, fun ℓ hℓ => ?_⟩
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    exact add_nonneg (mul_nonneg ha (hc0 i)) (mul_nonneg hb (hp0 i))
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hc1, hp1]; linarith
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hi
    by_cases hu : 0 < c i
    · exact hpg i (hpS i (hcS i hu))
    · by_cases hpi : 0 < p i
      · exact hpg i hpi
      · exfalso
        have h1 : c i = 0 := le_antisymm (not_lt.mp hu) (hc0 i)
        have h2 : p i = 0 := le_antisymm (not_lt.mp hpi) (hp0 i)
        rw [h1, h2] at hi; simp at hi
  · simpa only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] using hpos _ _ (hcpos v hv) (hpS v hv)
  · rw [hlin]; exact hpos _ _ (hcL ℓ hℓ) (hpL ℓ hℓ)

section Uniform

variable [Algebra ℚ K]

theorem unif_mem {S : Finset V} (hS : S.Nonempty) {f : Finset V} (hf : f ∈ F) (hSf : S ⊆ f) :
    (QOU.Core.PL.unifW S : V → K) ∈ Real4 F :=
  ⟨QOU.Core.PL.unifW_nonneg S, QOU.Core.PL.unifW_sum hS, f, hf,
    fun _ hi => hSf (QOU.Core.PL.unifW_pos_mem hi)⟩

/-- Nerve: the stars of `S` meet iff `S` lies in a face. -/
theorem inter_nonempty_iff {S : Finset V} (hS : S.Nonempty) :
    (piece F S (∅ : Set (V → K))).Nonempty ↔ ∃ f ∈ F, S ⊆ f := by
  constructor
  · rintro ⟨x, hx, -⟩
    obtain ⟨-, -, f, hf, hpf⟩ := x.2
    exact ⟨f, hf, fun v hv => hpf v (hx v hv)⟩
  · rintro ⟨f, hf, hSf⟩
    exact ⟨⟨QOU.Core.PL.unifW S, unif_mem F hS hf hSf⟩,
      fun v hv => QOU.Core.PL.unifW_pos hv, fun _ h => h.elim⟩

end Uniform

end CentralExtension.Cech.PL
