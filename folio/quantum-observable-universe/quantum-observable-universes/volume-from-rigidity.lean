import QOU.Core.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.CategoryTheory.Monoidal.Category
import QOU.BraidsAndKnots.WeakDoubletRankNaturality

/-!
# QOU.volume_from_rigidity — Volume form factorisation and `rank(V) = 2` from symplectic self-duality

**Proposition / Lemma** ([`lem:volume-from-rigidity`](volume-from-rigidity.md)).

*Let `(𝐂, ⊗, 𝟙)` be an `R`-linear rigid monoidal category, and let `V` be a
simple object that is symplectically self-dual: there exists an isomorphism
`φ : V ≅ V^∨` with `φ^∨ = −φ` (alternating). Specifically, the evaluation map
`ev_V ∘ (id ⊗ φ)` factors through `Λ²V`, producing a non-degenerate volume
form `ε : Λ²V ≅ 𝟙` of categorical rank `rank(Λ²V) = C(rank V, 2) = 1`, which
forces `rank(V) = 2`.*

LaTeX label: `lem:volume-from-rigidity`

## References

- [kock2004] https://doi.org/10.1017/CBO9780511615443
- [leitner2026] §1-quantum-observable-universe/volume-from-rigidity
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **Volume form factorisation**: for a symplectically self-dual object,
    the evaluation factors through the exterior square. -/
-- Ref: [kock2004], [leitner2026] §1
structure VolumeFormFactorisation (C : Type u) [Category.{v} C]
    [MonoidalCategory C] where
  /-- The fundamental object `V`. -/
  V : C
  /-- The dual `V^∨`. -/
  V_dual : C
  /-- The exterior square `Λ²V`. -/
  exteriorSquare : C
  /-- The symplectic isomorphism `φ : V ⟶ V^∨` with `φ^∨ = -φ`. -/
  phi : V ⟶ V_dual
  /-- The evaluation `ev : V ⊗ V^∨ ⟶ 𝟙`. -/
  eval : (V ⊗ V_dual) ⟶ (𝟙_ C)
  /-- The projection `π : V ⊗ V ⟶ Λ²V`. -/
  proj : (V ⊗ V) ⟶ exteriorSquare
  /-- The volume form `ε : Λ²V ⟶ 𝟙`. -/
  epsilon : exteriorSquare ⟶ (𝟙_ C)
  /-- The factorisation: `ev ∘ (id ⊗ φ) = ε ∘ π`. -/
  factorisation : (V ◁ phi) ≫ eval = proj ≫ epsilon
  /-- **Non-degeneracy**: `ε : Λ²V ⟶ 𝟙` is an isomorphism (`rank(Λ²V) = 1`). -/
  epsilon_iso : IsIso epsilon

/-- Given a volume form factorisation, condition (iii) of the QOU
    (non-degenerate volume form) is satisfied: `ε` is an epimorphism,
    derived from `epsilon_iso`. -/
-- Ref: [leitner2026] §1
theorem volume_form_is_nondegen {C : Type u} [Category.{v} C]
    [MonoidalCategory C] (vff : VolumeFormFactorisation C) :
    Epi vff.epsilon :=
  haveI := vff.epsilon_iso
  inferInstance

/-- Categorical rank of the exterior square `Λ²V` of an object of rank `d`:
    `C(d, 2) = d * (d - 1) / 2`. -/
def exteriorSquareDim (d : ℕ) : ℕ :=
  d * (d - 1) / 2

/-- **Rank forcing from non-degenerate exterior square:**
    `rank(Λ²V) = d * (d - 1) / 2 = 1` if and only if `d = 2`. -/
-- Ref: [leitner2026] §1
theorem exteriorSquareDim_eq_one_iff (d : ℕ) :
    exteriorSquareDim d = 1 ↔ d = 2 := by
  unfold exteriorSquareDim
  constructor
  · intro h
    match d with
    | 0 => simp at h
    | 1 => simp at h
    | 2 => rfl
    | k + 3 =>
      have hge : 6 ≤ (k + 3) * (k + 2) := by
        have h1 : 3 ≤ k + 3 := by omega
        have h2 : 2 ≤ k + 2 := by omega
        exact Nat.mul_le_mul h1 h2
      have hdiv : 3 ≤ (k + 3) * (k + 2) / 2 := by omega
      change (k + 3) * (k + 2) / 2 = 1 at h
      omega
  · rintro rfl
    decide

/-- Abstract context for the `rank(V) = 2` derivation from symplectic
    self-duality and volume-form non-degeneracy (`rank(Λ²V) = 1`). -/
class SymplecticSelfDualContext where
  /-- The simple object `V`. -/
  V : Type
  /-- The dual object `V^∨`. -/
  Vdual : Type
  /-- An isomorphism `φ : V → V^∨`. -/
  φ : V → Vdual
  /-- The dual map `φ^∨ : V → V^∨`. -/
  φDual : V → Vdual
  /-- Negation on `Vdual` (an `R`-linear structure). -/
  neg : Vdual → Vdual
  /-- The alternating condition `φ^∨ = −φ`. -/
  alternating : ∀ v, φDual v = neg (φ v)
  /-- Involution of negation on `Vdual`: `neg (neg w) = w`. -/
  neg_involutive : ∀ w, neg (neg w) = w
  /-- The categorical rank function. -/
  rank : Type → ℕ
  /-- Non-degeneracy of the factored volume form `ε : Λ²V ≅ 𝟙`:
      the exterior square `Λ²V` has rank `C(rank V, 2) = 1`. -/
  exterior_rank_eq_one : exteriorSquareDim (rank V) = 1

/-- **`rank(V) = 2` from symplectic self-duality and non-degenerate `ε : Λ²V ≅ 𝟙`**
    ([`lem:volume-from-rigidity`]). -/
-- Ref: [leitner2026] §1
theorem volume_from_rigidity
    [ctx : SymplecticSelfDualContext] :
    ctx.rank ctx.V = 2 :=
  (exteriorSquareDim_eq_one_iff (ctx.rank ctx.V)).mp ctx.exterior_rank_eq_one

/-- Concrete inhabited model of `SymplecticSelfDualContext` on `ℤ × ℤ`
    with the standard alternating form `φ(x, y) = (-y, x)`. -/
def canonicalSymplecticSelfDualContext : SymplecticSelfDualContext where
  V := ℤ × ℤ
  Vdual := ℤ × ℤ
  φ p := (-p.2, p.1)
  φDual p := (p.2, -p.1)
  neg p := (-p.1, -p.2)
  alternating p := by
    ext <;> simp
  neg_involutive p := by
    ext <;> simp
  rank _ := 2
  exterior_rank_eq_one := rfl

/-- **Conditional on rank-naturality** ([`conj:fibre-rank-naturality`]): if the channel ranks of
the fibre braiding agree with those of a symmetry (`RankNaturality n s r`) and the antisymmetric
channel has rank `1` (`Λ²V ≅ 𝟙`), then `rank(V) = n = 2`. The class carries the conjecture; it is
not asserted for the framework. -/
-- Ref: [leitner2026] §1
theorem volume_from_rigidity_of_rankNaturality {n s : ℕ}
    [h : QOU.BraidsAndKnots.WeakDoublet.RankNaturality n s 1] : n = 2 :=
  h.dim_eq_two

/-- Under rank-naturality the classical count `C(n,2)` of `exteriorSquareDim` is the antisymmetric
channel rank, so the field `exterior_rank_eq_one` of `SymplecticSelfDualContext` is the case `r = 1`. -/
-- Ref: [leitner2026] §1
theorem exteriorSquareDim_eq_rank_of_rankNaturality {n s r : ℕ}
    [h : QOU.BraidsAndKnots.WeakDoublet.RankNaturality n s r] :
    2 * r = n * (n - 1) := by
  have := h.antisym_rank
  have hn : n ≥ 1 ∨ n = 0 := by omega
  rcases hn with hn | rfl
  · zify [hn]; exact this
  · have := h.span
    simp at this; omega


/-- **The pairing is alternating.** With `2` invertible, a bilinear form that
changes sign under transposition (`B w v = −B v w`, the condition `φ^∨ = −φ`
on `B = ev ∘ (id ⊗ φ)`) vanishes on the diagonal, so it factors through the
exterior square `Λ²V`. -/
theorem alternating_of_skew {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    [Invertible (2 : R)] (B : M →ₗ[R] M →ₗ[R] R) (hskew : ∀ v w, B w v = -B v w) (v : M) :
    B v v = 0 := by
  have h : (2 : R) * B v v = 0 := by linear_combination hskew v v
  have := congrArg (⅟(2 : R) * ·) h
  simpa [← mul_assoc] using this

/-- **Volume form from rigidity, conditional on rank naturality.** The skew
pairing is alternating (so it induces `ε` on `Λ²V`), and when `ε` is an
isomorphism (`rank Λ²V = 1`) on a fibre whose channel ranks follow the
classical count (`conj:fibre-rank-naturality`, the class `RankNaturality`),
`rank V = 2`. -/
theorem volume_from_rigidity_conditional {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] [Invertible (2 : R)] (B : M →ₗ[R] M →ₗ[R] R)
    (hskew : ∀ v w, B w v = -B v w) {n s : ℕ}
    [QOU.BraidsAndKnots.WeakDoublet.RankNaturality n s 1] :
    (∀ v, B v v = 0) ∧ n = 2 :=
  ⟨alternating_of_skew B hskew, volume_from_rigidity_of_rankNaturality (s := s)⟩

end QOU
