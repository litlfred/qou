import MathlibExt.Cluster.ConjugateSurfacePairing
import MathlibExt.Cluster.SpiderMovePartition

/-!
# The spider move is the cluster mutation at the central face (Goncharov–Kenyon, Lemma 4.8)

The seed of a bipartite graph `Γ` on a surface has the lattice `H₁` of the conjugate surface, its
intersection form `ε`, and the classes `γ_F` of the faces. Let `F` be a face with the four sides
`b, c, d, e`, and `F₁, …, F₄` the faces on the other side of `b, c, e, d`.

* `exchange_star`: `ε(γ_{F₁}, γ_F) = ε(γ_{F₃}, γ_F) = -1` and
  `ε(γ_{F₂}, γ_F) = ε(γ_{F₄}, γ_F) = 1`, formula (32), and the class of a face without a side in
  common with `F` is orthogonal to `γ_F`;
* `isMutX_iff_faceMutation`: the weights of the faces change by the cluster Poisson mutation (40) at
  `γ_F` exactly when those of `F, F₁, …, F₄` change by the formula (39) of the spider move and the
  others stay. The weights are units of a commutative ring.

## References

* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. Éc. Norm.
  Supér. 46 (2013), section 4.2, (32), (39), (40), Lemma 4.8. [goncharov-kenyon2013]
-/

namespace MathlibExt.Cluster.SpiderMove

open ConjugateSurface

variable {E W B : Type*} [Fintype E] [DecidableEq E] [DecidableEq W] [DecidableEq B]
  {s : E → W} {t : E → B} {r r' : E → ℤ}

variable {I : Type*}

/-- The face `k` has the sides `b, c, d, e`, and `f₁, f₂, f₃, f₄` are the faces on the other side of
`b, c, e, d`. The boundary of `k` passes the sides with the weights `-1, 1, 1, -1` (`faceChain`),
and that of a neighbour passes the common side in the other direction. No other face has one of these
sides. The faces are given by their classes `γ`. -/
structure IsStar (γ : I → cycles s t) (b c d e : E) (k f₁ f₂ f₃ f₄ : I) : Prop where
  centre : (γ k : E → ℤ) = faceChain b c d e
  one : ((γ f₁ : E → ℤ) b, (γ f₁ : E → ℤ) c, (γ f₁ : E → ℤ) d, (γ f₁ : E → ℤ) e) = (1, 0, 0, 0)
  two : ((γ f₂ : E → ℤ) b, (γ f₂ : E → ℤ) c, (γ f₂ : E → ℤ) d, (γ f₂ : E → ℤ) e) = (0, -1, 0, 0)
  three : ((γ f₃ : E → ℤ) b, (γ f₃ : E → ℤ) c, (γ f₃ : E → ℤ) d, (γ f₃ : E → ℤ) e) = (0, 0, 0, 1)
  four : ((γ f₄ : E → ℤ) b, (γ f₄ : E → ℤ) c, (γ f₄ : E → ℤ) d, (γ f₄ : E → ℤ) e) = (0, 0, -1, 0)
  other : ∀ i, i ≠ k → i ≠ f₁ → i ≠ f₂ → i ≠ f₃ → i ≠ f₄ →
    ((γ i : E → ℤ) b, (γ i : E → ℤ) c, (γ i : E → ℤ) d, (γ i : E → ℤ) e) = (0, 0, 0, 0)

/-- The exchange matrix `ε i j = (γ i, γ j)` of the seed of the graph. -/
def exchange (hr : Ranked s r) (hr' : Ranked t r') (γ : I → cycles s t) (i j : I) : ℤ :=
  form hr hr' (γ i) (γ j)

theorem form_antisymm (hr : Ranked s r) (hr' : Ranked t r') (x y : cycles s t) :
    form hr hr' x y = -form hr hr' y x := by
  have h := form_self hr hr' (x + y)
  simp only [map_add, AddMonoidHom.add_apply, form_self] at h
  omega

variable {γ : I → cycles s t} {b c d e : E} {k f₁ f₂ f₃ f₄ : I}

/-- Formula (32): the pairings of the faces with the central face. -/
theorem exchange_star (hr : Ranked s r) (hr' : Ranked t r') (hF : IsFace s t r r' b c d e)
    (h : IsStar γ b c d e k f₁ f₂ f₃ f₄) :
    exchange hr hr' γ k k = 0 ∧ exchange hr hr' γ f₁ k = -1 ∧ exchange hr hr' γ f₂ k = 1 ∧
      exchange hr hr' γ f₃ k = -1 ∧ exchange hr hr' γ f₄ k = 1 ∧
      ∀ i, i ≠ k → i ≠ f₁ → i ≠ f₂ → i ≠ f₃ → i ≠ f₄ → exchange hr hr' γ i k = 0 := by
  have key : ∀ i w x y z,
      ((γ i : E → ℤ) b, (γ i : E → ℤ) c, (γ i : E → ℤ) d, (γ i : E → ℤ) e) = (w, x, y, z) →
      exchange hr hr' γ i k = -(w + x + y + z) := fun i w x y z hi => by
    simp only [Prod.mk.injEq] at hi
    obtain ⟨h1, h2, h3, h4⟩ := hi
    rw [exchange, form_antisymm, form_face hr hr' hF (γ k) (γ i) h.centre, h1, h2, h3, h4]
  exact ⟨form_self hr hr' _, key _ _ _ _ _ h.one, key _ _ _ _ _ h.two, key _ _ _ _ _ h.three,
    key _ _ _ _ _ h.four, fun i h0 h1 h2 h3 h4 => key _ _ _ _ _ (h.other i h0 h1 h2 h3 h4)⟩

/-- **Goncharov–Kenyon, Lemma 4.8.** Let `Γ` be a bipartite ribbon graph, given by its edges with
their ends and the cyclic orders at the vertices. Let `γ` be the classes of the faces of `Γ` in the
lattice `H₁` of the conjugate surface with its intersection form, and `k` a face with four sides,
with the neighbours `f₁, f₂, f₃, f₄`. Let `X` and `X'` give a unit of a commutative ring for each face.
Then `X'` is the cluster Poisson mutation (40) of `X` at `γ_k` exactly when the weights of
`k, f₁, …, f₄` change by the formula (39) of the spider move and all other weights stay.
Ref: [goncharov-kenyon2013] Lemma 4.8.
Cited result: arxiv-1107.5588v2#lemma:4.8 -/
theorem isMutX_iff_faceMutation {R : Type*} [CommRing R] [DecidableEq I] (hr : Ranked s r)
    (hr' : Ranked t r') (hF : IsFace s t r r' b c d e) (h : IsStar γ b c d e k f₁ f₂ f₃ f₄)
    (X X' : I → Rˣ) :
    Seed.IsMutX (exchange hr hr' γ) k X X' ↔
      FaceMutation (X k) (X f₁) (X f₂) (X f₃) (X f₄) (X' k) (X' f₁) (X' f₂) (X' f₃) (X' f₄) ∧
        ∀ i, i ≠ k → i ≠ f₁ → i ≠ f₂ → i ≠ f₃ → i ≠ f₄ → X' i = X i := by
  obtain ⟨e0, e1, e2, e3, e4, e5⟩ := exchange_star hr hr' hF h
  constructor
  · intro hX
    exact ⟨faceMutation_of_isMutX hX e0 e1 e2 e3 e4,
      fun i h0 h1 h2 h3 h4 => hX.zero i h0 (e5 i h0 h1 h2 h3 h4)⟩
  · rintro ⟨hf, ho⟩
    have minus : ∀ f, exchange hr hr' γ f k = -1 → (X' f : R) = X f * (1 + X k) →
        ∃ u : Rˣ, (u : R) = 1 + ((X k ^ (-(exchange hr hr' γ f k).sign) : Rˣ) : R) ∧
          X' f = X f * u ^ (-exchange hr hr' γ f k) := fun f he hw => by
      refine ⟨(X f)⁻¹ * X' f, ?_, ?_⟩
      · rw [he, Units.val_mul, hw, Units.inv_mul_cancel_left]; simp
      · rw [he, neg_neg, zpow_one, mul_inv_cancel_left]
    have plus : ∀ f, exchange hr hr' γ f k = 1 → (X' f : R) * (1 + ((X k)⁻¹ : Rˣ)) = X f →
        ∃ u : Rˣ, (u : R) = 1 + ((X k ^ (-(exchange hr hr' γ f k).sign) : Rˣ) : R) ∧
          X' f = X f * u ^ (-exchange hr hr' γ f k) := fun f he hw => by
      refine ⟨(X' f)⁻¹ * X f, ?_, ?_⟩
      · rw [he, Units.val_mul, ← hw, Units.inv_mul_cancel_left]; simp
      · rw [he, zpow_neg_one, mul_inv_rev, inv_inv, mul_inv_cancel_left]
    refine ⟨eq_inv_of_mul_eq_one_right hf.centre, fun i hi h0 => ?_, fun i hi h0 => ?_⟩
    · refine ho i hi ?_ ?_ ?_ ?_ <;> rintro rfl <;> omega
    · by_cases h1 : i = f₁
      · subst h1; exact minus _ e1 hf.one
      by_cases h2 : i = f₂
      · subst h2; exact plus _ e2 hf.two
      by_cases h3 : i = f₃
      · subst h3; exact minus _ e3 hf.three
      by_cases h4 : i = f₄
      · subst h4; exact plus _ e4 hf.four
      exact absurd (e5 i hi h1 h2 h3 h4) h0

end MathlibExt.Cluster.SpiderMove
