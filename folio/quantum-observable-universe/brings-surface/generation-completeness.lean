import Mathlib.Data.Nat.Basic

/-!
# QOU.Archimedean.generation_completeness — All embeddable knots are reachable

Every knot embeddable in Bring's surface (`g(K) ≤ 4`) is reachable from the
generator set `𝒢` by a finite sequence of Skein crossing changes.

LaTeX label: `thm:generation-completeness`

## Mathematical structure

A `GenerationScheme` over a type `K` of knot types carries:
- the generator predicate `isGenerator` with distinguished `unknot ∈ 𝒢`,
- a symmetric one-step Skein crossing-change relation (`crossingChange_symm`:
  a crossing change is an involution on diagrams),
- Seifert genus `seifertGenus : K → ℕ` (used only to name the embeddable
  knots), and
- `unknotting_finite`: every knot reaches the unknot by finitely many crossing
  changes (finite unknotting number). This field is the classical fact that
  any diagram becomes an unknot diagram after changing some of its crossings
  (make it descending; Lickorish, *An Introduction to Knot Theory*, Ch. 1). It is cited, not
  derived from diagrams here (bean qou-76q6).

`reachable_of_unknotting` reverses an unknotting sequence with
`crossingChange_symm`; it needs no genus bound. `generation_completeness`
specialises it to the embeddable knots `g(k) ≤ 4`, as in the statement.

## References

- [leitner2026] §5/generation-completeness
- [kauffman1991] https://doi.org/10.1142/1116
- [lickorish1997] https://doi.org/10.1007/978-1-4612-0691-0, Ch. 1
-/

namespace QOU.Archimedean

/-- The Seifert genus bound `g(Σ₄) = 4` imposed by Bring's surface. -/
def genusBound : ℕ := 4

/-- `ReachableIn r n a b`: `b` is obtained from `a` by **exactly `n`** steps
    of the one-step relation `r`. -/
inductive ReachableIn {K : Type*} (r : K → K → Prop) : ℕ → K → K → Prop
  | refl (a : K) : ReachableIn r 0 a a
  | step {n : ℕ} {a b c : K} (hab : ReachableIn r n a b) (hbc : r b c) :
      ReachableIn r (n + 1) a c

/-- Zero steps reach only the starting point. -/
theorem ReachableIn.eq_of_zero {K : Type*} {r : K → K → Prop} {a b : K}
    (h : ReachableIn r 0 a b) : a = b := by
  cases h
  rfl

/-- Prepending a single `r`-step at the start of an `n`-step path produces an
    `(n + 1)`-step path. -/
theorem ReachableIn.head {K : Type*} {r : K → K → Prop} {n : ℕ} {a b c : K}
    (hab : r a b) (hbc : ReachableIn r n b c) : ReachableIn r (n + 1) a c := by
  induction hbc with
  | refl _ => exact ReachableIn.step (ReachableIn.refl a) hab
  | step _ hlast ih => exact ReachableIn.step (ih hab) hlast

/-- If `r` is symmetric (every Skein crossing change is an involution), any
    `n`-step path from `a` to `b` reverses to an `n`-step path from `b` to `a`. -/
theorem ReachableIn.symm {K : Type*} {r : K → K → Prop}
    (hsym : ∀ ⦃x y : K⦄, r x y → r y x) {n : ℕ} {a b : K}
    (h : ReachableIn r n a b) : ReachableIn r n b a := by
  induction h with
  | refl x => exact ReachableIn.refl x
  | step _ hbc ih => exact ReachableIn.head (hsym hbc) ih

/-- **A generation scheme** over a type `K` of knot types: generators, Skein
    crossing changes, Seifert genus, and finite unknotting numbers. -/
-- Ref: [kauffman1991] Kauffman, "Knots and Physics," World Scientific 1991
-- Ref: [lickorish1997] Lickorish, "An Introduction to Knot Theory," Ch. 1 (unknotting number)
structure GenerationScheme (K : Type*) where
  /-- Membership in the generator set `𝒢`. -/
  isGenerator : K → Prop
  /-- The unknot `T_{1,0}`. -/
  unknot : K
  /-- `T_{1,0} ∈ 𝒢`. -/
  unknot_generator : isGenerator unknot
  /-- One Skein crossing change. -/
  crossingChange : K → K → Prop
  /-- Every Skein crossing change is an involution (symmetric relation). -/
  crossingChange_symm : ∀ ⦃k₁ k₂ : K⦄, crossingChange k₁ k₂ → crossingChange k₂ k₁
  /-- Seifert genus `g(k)`. -/
  seifertGenus : K → ℕ
  /-- The unknot has Seifert genus `0`. -/
  unknot_genus : seifertGenus unknot = 0
  /-- Finite unknotting number: every knot reaches the unknot by finitely many
      crossing changes (cited classical fact). -/
  unknotting_finite : ∀ k, ∃ n, ReachableIn crossingChange n k unknot

variable {K : Type*} (S : GenerationScheme K)

/-- A knot type is embeddable in Bring's surface `Σ₄` iff `g(k) ≤ 4`. -/
def isEmbeddable (k : K) : Prop := S.seifertGenus k ≤ genusBound

/-- The unknot is embeddable in Bring's surface (`0 ≤ 4`). -/
theorem unknot_isEmbeddable : isEmbeddable S S.unknot := by
  unfold isEmbeddable genusBound
  rw [S.unknot_genus]
  omega

/-- A knot type is **reachable from `𝒢`** if some generator reaches it by a
    finite sequence of Skein crossing changes. -/
def Reachable (k : K) : Prop :=
  ∃ (g : K) (n : ℕ), S.isGenerator g ∧ ReachableIn S.crossingChange n g k

/-- **Every knot is reachable from the unknot.** Reverse an unknotting
    sequence `k → … → unknot` step by step: each crossing change is an
    involution, so the same changes lead from the unknot back to `k`. -/
-- Ref: [lickorish1997] Lickorish, "An Introduction to Knot Theory," Ch. 1
theorem reachable_of_unknotting (k : K) : Reachable S k := by
  obtain ⟨n, hn⟩ := S.unknotting_finite k
  exact ⟨S.unknot, n, S.unknot_generator, hn.symm S.crossingChange_symm⟩

/-- **Generation completeness** (`thm:generation-completeness`):
    let `k` be any knot type with Seifert genus `g(k) ≤ 4` (`isEmbeddable S k`).
    Then `k` is reachable from the generator set `𝒢` by a finite sequence of
    Skein crossing changes. The genus bound is not used. -/
-- Ref: [leitner2026] §5/generation-completeness
theorem generation_completeness (k : K) (_h_embed : isEmbeddable S k) :
    Reachable S k :=
  reachable_of_unknotting S k

/-- Physical state admissibility under the Bring spectral filter: a knot state
    survives the mass functional iff `g(k) ≤ 4` and it is generated from `𝒢`. -/
def passesSpectralFilter (k : K) : Prop :=
  isEmbeddable S k ∧ Reachable S k

/-- **Spectral-filter completeness corollary**:
    because every embeddable knot is reachable from `𝒢`, physical admissibility
    under the generation scheme is equivalent to the genus bound `g(k) ≤ 4`. -/
-- Ref: [leitner2026] §5/generation-completeness
theorem passesSpectralFilter_iff_isEmbeddable (k : K) :
    passesSpectralFilter S k ↔ isEmbeddable S k :=
  ⟨fun h => h.1, fun h => ⟨h, generation_completeness S k h⟩⟩

/-- Concrete non-vacuity witness for `GenerationScheme` on `ℕ` (indexed by
    unknotting depth, with `seifertGenus n = n / 2`). -/
def modelGenerationScheme : GenerationScheme ℕ where
  isGenerator n := n = 0
  unknot := 0
  unknot_generator := rfl
  crossingChange a b := a = b + 1 ∨ b = a + 1
  crossingChange_symm := by
    intro a b h
    exact h.symm
  seifertGenus n := n / 2
  unknot_genus := rfl
  unknotting_finite := by
    intro k
    refine ⟨k, ?_⟩
    induction k with
    | zero => exact ReachableIn.refl 0
    | succ m ih => exact ReachableIn.head (Or.inl rfl) ih

end QOU.Archimedean
