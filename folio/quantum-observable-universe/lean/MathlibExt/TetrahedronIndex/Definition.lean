import MathlibExt.TetrahedronIndex.Module

/-!
# The definition of a tetrahedron index

-- Ref: [garoufalidis2012] Garoufalidis, arXiv 1208.1663, Section 3
-/

set_option autoImplicit false

namespace TetrahedronIndex

open HahnSeries

/-- **Garoufalidis, the definition of a tetrahedron index**, over a commutative ring `R`; the source
has `R = ℤ`. With `t = q^{1/2}`, a function `f : ℤ² → R((t))` lies in `V = indices R` if and only if

* `q^{e/2} f(m+1, e) + q^{-m/2} f(m, e+1) - f(m, e) = 0`,
* `q^{e/2} f(m-1, e) + q^{-m/2} f(m, e-1) - f(m, e) = 0`, and
* `f(m, e) ∈ q^{em/2} R((q))`

for all `m` and `e`. It lies in `V₊ = positiveIndices R` if and only if, in addition, all `f(m, e)`
are `q`-positive: they have no negative powers of `q`.

Cited result: arxiv-1208.1663v2#definition:3.1 -/
theorem mem_indices_iff (R : Type*) [CommRing R] (f : ℤ → ℤ → HahnSeries ℤ R) :
    (f ∈ indices R ↔
      (∀ m e, single e 1 * f (m + 1) e + single (-m) 1 * f m (e + 1) - f m e = 0) ∧
      (∀ m e, single e 1 * f (m - 1) e + single (-m) 1 * f m (e - 1) - f m e = 0) ∧
      ∀ m e, ∃ g : HahnSeries ℤ R, f m e = single (e * m) 1 * subst R g) ∧
    (f ∈ positiveIndices R ↔ f ∈ indices R ∧ ∀ m e, ∀ k < 0, (f m e).coeff k = 0) := by
  refine ⟨?_, Iff.rfl⟩
  simp only [← pw_tUnit]
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨h.rec1, h.rec2, fun m e => ?_⟩
    obtain ⟨g, hg⟩ := h' m e
    exact ⟨g, by rw [hg, ← mul_assoc, ← pw_add, add_neg_cancel, pw_zero, one_mul]⟩
  · rintro ⟨h, h', h''⟩
    refine ⟨⟨h, h'⟩, fun m e => ?_⟩
    obtain ⟨g, hg⟩ := h'' m e
    exact ⟨g, by rw [hg, ← mul_assoc, ← pw_add, neg_add_cancel, pw_zero, one_mul]⟩

end TetrahedronIndex
