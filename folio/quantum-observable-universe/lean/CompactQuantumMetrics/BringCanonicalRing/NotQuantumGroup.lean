import CompactQuantumMetrics.BringCanonicalRing.Basic
import CompactQuantumMetrics.OqSL
import Mathlib.RingTheory.FiniteType

/-!
# The canonical ring of Bring's curve is not a quotient of `O_q(SL₂)`

Let `k` be a non-trivial commutative ring and `q` any unit of `k`, `q = 1` included. No
`k`-algebra map `O_q(SL₂) → BringRing k` is surjective (`not_surjective_OqSL`), so the two rings
are not isomorphic, whatever gradings they are given.

The reason is a count of tangent directions. The four matrix entries generate `O_q(SL₂)`. At any
point where they commute, the equation `ad − q bc = 1` has a unimodular differential, so at most
three of the four directions are independent. The vertex of the cone over Bring's curve has four.
-/

namespace QOU.BringCanonicalRing

open TrivSqZeroExt QOU.AlgebraicSubstrate.OqMat

variable {k : Type*} [CommRing k]

/-- Four elements of `k ⊕ k⁴ε` with `a d + r b c = 1` do not have spanning first-order parts. -/
theorem not_span_snd [Nontrivial k] (a b c d : TrivSqZeroExt k (Fin 4 → k)) (r : k)
    (h : a * d + r • (b * c) = 1) :
    Submodule.span k {a.snd, b.snd, c.snd, d.snd} ≠ ⊤ := by
  intro hspan
  let T : (Fin 4 → k) →ₗ[k] (Fin 4 → k) := Fintype.linearCombination k ![a.snd, b.snd, c.snd, d.snd]
  have hT : ∀ l, T l = l 0 • a.snd + l 1 • b.snd + l 2 • c.snd + l 3 • d.snd := fun l => by
    simp [T, Fintype.linearCombination_apply, Fin.sum_univ_four]
  have hsurj : Function.Surjective T := by
    rw [← LinearMap.range_eq_top, Fintype.range_linearCombination, ← hspan]
    congr 1
    ext v
    simp
    tauto
  have hinj := OrzechProperty.injective_of_surjective_endomorphism T hsurj
  have h0 := congrArg fst h
  have h1 := congrArg snd h
  simp only [fst_add, fst_mul, fst_smul, fst_one, snd_add, snd_mul, snd_smul, snd_one,
    op_smul_eq_smul, smul_eq_mul] at h0 h1
  have hz : T ![d.fst, r * c.fst, r * b.fst, a.fst] = 0 := by
    rw [hT, ← h1]
    funext i
    simp
    ring
  have hl := hinj (hz.trans (map_zero T).symm)
  have ha : a.fst = 0 := by simpa using congrFun hl 3
  have hb : r * b.fst = 0 := by simpa using congrFun hl 2
  rw [ha, zero_mul, zero_add, ← mul_assoc, hb, zero_mul] at h0
  exact zero_ne_one h0

variable {A : Type*} [Ring A] [Algebra k A]

/-- First-order parts of the values of an algebra map lie in the span of those of the
generators. -/
theorem snd_mem_span {S : Set A} (hS : Algebra.adjoin k S = ⊤)
    (f : A →ₐ[k] TrivSqZeroExt k (Fin 4 → k)) (x : A) :
    (f x).snd ∈ Submodule.span k ((fun s => (f s).snd) '' S) := by
  have hx : x ∈ Algebra.adjoin k S := hS ▸ Algebra.mem_top
  induction hx using Algebra.adjoin_induction with
  | mem s hs => exact Submodule.subset_span ⟨s, hs, rfl⟩
  | algebraMap r =>
    rw [AlgHom.commutes, algebraMap_eq_inl, snd_inl]
    exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [map_add, snd_add]; exact Submodule.add_mem _ hx hy
  | mul x y _ _ hx hy =>
    rw [map_mul, snd_mul, op_smul_eq_smul]
    exact Submodule.add_mem _ (Submodule.smul_mem _ _ hy) (Submodule.smul_mem _ _ hx)

/-- The first-order parts of the coordinate functions span. -/
theorem span_tangent : Submodule.span k (Set.range (tangent k)) = ⊤ := by
  rw [eq_top_iff, ← (Pi.basisFun k (Fin 4)).span_eq, Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  refine Submodule.subset_span ⟨i.castSucc, ?_⟩
  rw [Pi.basisFun_apply]
  fin_cases i <;> rfl

/-- The determinant relation of `O_q(SL₂)` in terms of the four generators. -/
theorem slx_det (q : kˣ) : slx k q 2 0 0 * slx k q 2 1 1 +
    (-(q : k)) • (slx k q 2 0 1 * slx k q 2 1 0) = 1 := by
  have h := slx_mul_cofactor (R := k) (q := q) (n := 2) 0 0
  have e0 : (Finset.univ.erase 0 : Finset (Fin 2)) = {1} := by decide
  have e1 : (Finset.univ.erase 1 : Finset (Fin 2)) = {0} := by decide
  simp only [Fin.sum_univ_two, cofactor, e0, e1, minor_singleton_singleton] at h
  simp only [signUnit, Fin.val_zero, Fin.val_one, pow_zero, pow_one, inv_one, mul_one,
    Units.val_one, one_smul, Units.val_neg, mul_smul_comm, if_true] at h
  exact h

/-- **No `k`-algebra map from `O_q(SL₂)` onto the canonical ring of Bring's curve is surjective**,
for every non-trivial commutative ring `k` and every unit `q`. -/
theorem not_surjective_OqSL [Nontrivial k] (q : kˣ) (f : OqSL k q 2 →ₐ[k] BringRing k) :
    ¬ Function.Surjective f := by
  intro hf
  let g := linearPart.comp f
  have hdet := congrArg g (slx_det q)
  rw [map_add, map_smul, map_mul, map_mul, map_one] at hdet
  refine not_span_snd _ _ _ _ _ hdet (eq_top_iff.2 ?_)
  rw [← span_tangent, Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  obtain ⟨x, hx⟩ := hf (coord k i)
  have hgx : (g x).snd = tangent k i := by
    change (linearPart (f x)).snd = _
    rw [hx, linearPart_coord, snd_inr]
  rw [SetLike.mem_coe, ← hgx]
  refine Submodule.span_mono ?_ (snd_mem_span (adjoin_slx k q 2) g x)
  rintro _ ⟨_, ⟨⟨i, j⟩, rfl⟩, rfl⟩
  fin_cases i <;> fin_cases j <;> simp

/-- The canonical ring of Bring's curve is not isomorphic to `O_q(SL₂)`, for any unit `q`. -/
theorem isEmpty_algEquiv [Nontrivial k] (q : kˣ) : IsEmpty (OqSL k q 2 ≃ₐ[k] BringRing k) :=
  ⟨fun e => not_surjective_OqSL q e.toAlgHom e.surjective⟩

end QOU.BringCanonicalRing
