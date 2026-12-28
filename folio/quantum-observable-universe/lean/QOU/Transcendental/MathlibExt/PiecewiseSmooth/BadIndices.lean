import QOU.Transcendental.MathlibExt.PiecewiseSmooth.BadCells

/-!
# Good and bad indices of a kite

Yekutieli divides a kite in a polyhedron `X` into `4^k` small kites. Let `α` be a 1-form and `β` a
2-form on `X`, both piecewise smooth. An index is **good** when both forms are smooth on the plane
part of the small kite with this index, and **bad** otherwise. The number of bad indices is at most
`a₁ 2^k`, where `a₁` does not depend on the kite.

**The constants of the source.** The source takes `a₀ = 2m` and `a₁ = 2 ∑ len(Z_j)`, for `m` line
segments `Z_j` that contain the points where the forms are not smooth. With these constants the
estimate is false, because a small kite is divided into as many parts as a large one. Let `X` be the
square `[0, 1/8]²`, `α = |x - y| dx` and `β = dα`. The diagonal contains the points where the forms
are not smooth, so `m = 1` and `len(Z₁) = √2 / 8`. The kite `τ(x, y) = (x/8, y/8)` has the `2^k`
bad indices on the diagonal, and for `k = 2` this is `4 > 2 + √2`. Here `a₀ = 0` and `a₁ = 3 l`,
where `l` is the number of segments, so the lemma itself is true.

Archimedean step: T1 exists_ncard_bad_le

-- Ref: [yekutieli2015] arXiv:1007.1250, Definition 4.4.12 and Lemma 4.4.13
-/

set_option autoImplicit false

namespace MathlibExt.PiecewiseSmooth

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- The form `η` is **piecewise smooth** on `Z`: it is smooth on each triangle of a division of `Z`
into finitely many triangles and segments. -/
def IsPiecewiseSmooth {r : ℕ} (Z : Set E) (η : E → E [⋀^Fin r]→L[ℝ] F) : Prop :=
  ∃ m l : ℕ, Nonempty (Pieces Z η m l)

/-- The set of **good** indices of the kite `τ = o + L` in the `k`-th division: both forms are
smooth on the part `Z_i = τ(cell i)`. -/
def good (α : E → E [⋀^Fin 1]→L[ℝ] F) (β : E → E [⋀^Fin 2]→L[ℝ] G) (o : E)
    (L : ℝ × ℝ →L[ℝ] E) (k : ℕ) : Set (Fin (2 ^ k) × Fin (2 ^ k)) :=
  {i | SmoothOn o L α (cell (2 ^ k) i) ∧ SmoothOn o L β (cell (2 ^ k) i)}

/-- The set of **bad** indices: those that are not good. -/
def bad (α : E → E [⋀^Fin 1]→L[ℝ] F) (β : E → E [⋀^Fin 2]→L[ℝ] G) (o : E)
    (L : ℝ × ℝ →L[ℝ] E) (k : ℕ) : Set (Fin (2 ^ k) × Fin (2 ^ k)) :=
  (good α β o L k)ᶜ

/-- **The number of bad indices.** Let `α` and `β` be piecewise smooth on the polyhedron `Z`. There
are constants `a₀` and `a₁` such that every nondegenerate kite `τ = o + L` with `τ(I²) ⊆ Z` has at
most `a₀ + a₁ 2^k` bad indices in the `k`-th division, for every `k`.

Cited result: arxiv-1007.1250v4#lemma:4.4.13
Cited result: arxiv-1007.1250v4#definition:4.4.12 -/
-- Ref: [yekutieli2015] Definition 4.4.12 and Lemma 4.4.13
theorem exists_ncard_bad_le {Z : Set E} {α : E → E [⋀^Fin 1]→L[ℝ] F}
    {β : E → E [⋀^Fin 2]→L[ℝ] G} (hα : IsPiecewiseSmooth Z α) (hβ : IsPiecewiseSmooth Z β) :
    ∃ a₀ a₁ : ℕ, ∀ (o : E) (L : ℝ × ℝ →L[ℝ] E), Function.Injective L →
      (∀ p ∈ square, o + L p ∈ Z) → ∀ k, (bad α β o L k).ncard ≤ a₀ + a₁ * 2 ^ k := by
  obtain ⟨_, l, ⟨D⟩⟩ := hα
  obtain ⟨_, l', ⟨D'⟩⟩ := hβ
  refine ⟨0, 3 * l + 3 * l', fun o L hL hZ k => ?_⟩
  have h2 : 0 < 2 ^ k := Nat.two_pow_pos k
  have hs : bad α β o L k ⊆ {i | ¬SmoothOn o L α (cell (2 ^ k) i)} ∪
      {i | ¬SmoothOn o L β (cell (2 ^ k) i)} := fun i hi => by
    by_contra h
    exact hi ⟨not_not.1 fun h' => h (Or.inl h'), not_not.1 fun h' => h (Or.inr h')⟩
  refine (Set.ncard_le_ncard hs (Set.toFinite _)).trans ((Set.ncard_union_le _ _).trans ?_)
  rw [zero_add, add_mul]
  exact add_le_add (ncard_not_smoothOn_le D hL hZ h2) (ncard_not_smoothOn_le D' hL hZ h2)

end MathlibExt.PiecewiseSmooth
