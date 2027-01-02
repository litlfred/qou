import MathlibExt.CauchyBinet
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.LinearCombination

/-!
# Independent rows ⇒ some `r × r` minor is nonzero

For `M : Matrix (Fin r) (Fin n) R` over a commutative ring, linearly independent rows mean that
**no nonzero `a : R` kills every `r × r` minor** (McCoy). Over a nontrivial ring, `a = 1` gives a
nonzero minor.

**Mathlib does not have this.** It has the square characterisation
(`Matrix.linearIndependent_rows_iff_isUnit`, `m × m` over a field) and the rank API, but nothing
connecting independence to minors of a *rectangular* matrix.

## Why it is wanted here

This is the missing hypothesis of `CauchyBinet.det_gram_map_ne_zero`, which takes "one `r × r`
minor of the integer matrix `M` is nonzero" and returns "`det (N Nᵀ) ≠ 0` over every commutative
ring of characteristic zero". Linear independence of the rows is what a caller actually has. The
composite at the bottom is `det_gram_map_ne_zero_of_linearIndependent`:

  `M : Matrix (Fin r) (Fin n) ℤ` with `ℚ`-independent rows
    ⟹ `det (N Nᵀ) ≠ 0` for `N = M.map (Int.cast : ℤ → k)`, any `[CommRing k] [CharZero k]`.

## Proof

Let `a ≠ 0`, and take the largest `s` such that `a` does not kill some `s × s` minor, on rows
`f` and columns `g`. If `s < r`, add a row `i` outside `f`. The cofactors of the
`(s+1) × (s+1)` matrices on the rows `i, f` and the columns `k, g` along their first column do
not depend on `k`. Expanding along that column, `a` times these cofactors is a relation
between the rows `i, f` of `M`, because `a` kills every `(s+1) × (s+1)` minor. The
coefficient of row `i` is `a` times the chosen `s × s` minor, which is not zero. So `s = r`,
and sorting the columns gives a `Selector`.
-/

namespace RankMinor

open Matrix Finset CauchyBinet

section McCoy

variable {R : Type*} [CommRing R]

/-- **One step of McCoy's argument.** If `a` does not kill the minor on rows `f` and columns `g`,
and `i` is a row outside `f`, then `a` does not kill some minor one size larger, on the rows
`i, f`. -/
theorem exists_mul_det_cons_ne_zero {ι κ : Type*} {s : ℕ} {M : Matrix ι κ R}
    (hM : LinearIndependent R M.row) {a : R} {f : Fin s → ι} {g : Fin s → κ}
    (h : a * (M.submatrix f g).det ≠ 0) {i : ι} (hf : Function.Injective (Fin.cons i f : _ → ι)) :
    ∃ k, a * (M.submatrix (Fin.cons i f : Fin (s + 1) → ι) (Fin.cons k g : Fin (s + 1) → κ)).det
      ≠ 0 := by
  by_contra hall
  push_neg at hall
  let c : Fin (s + 1) → R := fun j =>
    a * ((-1) ^ (j : ℕ) * (M.submatrix ((Fin.cons i f : Fin (s + 1) → ι) ∘ j.succAbove) g).det)
  have hrel : ∑ j, c j • (M.row ∘ (Fin.cons i f : Fin (s + 1) → ι)) j = 0 := by
    funext k
    rw [Pi.zero_apply, ← hall k, det_succ_column_zero, Finset.sum_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hsub : (M.submatrix (Fin.cons i f : Fin (s + 1) → ι)
        (Fin.cons k g : Fin (s + 1) → κ)).submatrix j.succAbove Fin.succ
        = M.submatrix ((Fin.cons i f : Fin (s + 1) → ι) ∘ j.succAbove) g := by
      ext x y; simp
    rw [hsub]
    simp only [c, Pi.smul_apply, Function.comp_apply, row_apply, smul_eq_mul, submatrix_apply,
      Fin.cons_zero]
    ring
  have h0 := Fintype.linearIndependent_iff.mp (hM.comp _ hf) c hrel 0
  refine h ?_
  have hz : (Fin.cons i f : Fin (s + 1) → ι) ∘ (0 : Fin (s + 1)).succAbove = f := by
    ext x; simp
  simpa [c, hz] using h0

/-- **McCoy.** If the rows of `M` are independent, no nonzero `a` kills every maximal minor:
for some strictly increasing choice of `r` columns, `a` times the minor is not zero. -/
theorem exists_selector_mul_det_ne_zero {r n : ℕ} (M : Matrix (Fin r) (Fin n) R)
    (hM : LinearIndependent R M.row) {a : R} (ha : a ≠ 0) :
    ∃ f : Selector r n, a * (minorA M f).det ≠ 0 := by
  have key : ∀ s ≤ r, ∃ (f : Fin s → Fin r) (g : Fin s → Fin n), Function.Injective f ∧
      a * (M.submatrix f g).det ≠ 0 := by
    intro s
    induction s with
    | zero => exact fun _ => ⟨Fin.elim0, Fin.elim0, fun x => x.elim0, by simpa using ha⟩
    | succ s ih =>
      intro hs
      obtain ⟨f, g, hf, h⟩ := ih (by omega)
      obtain ⟨i, hi⟩ : ∃ i, i ∉ Set.range f := by
        by_contra hall
        push_neg at hall
        have := Fintype.card_le_of_surjective f hall
        simp only [Fintype.card_fin] at this
        omega
      have hinj : Function.Injective (Fin.cons i f : Fin (s + 1) → Fin r) :=
        Fin.cons_injective_iff.mpr ⟨hi, hf⟩
      obtain ⟨k, hk⟩ := exists_mul_det_cons_ne_zero hM h hinj
      exact ⟨_, _, hinj, hk⟩
  obtain ⟨f, g, hf, h⟩ := key r le_rfl
  -- the rows `f` are a permutation of all rows
  let e : Equiv.Perm (Fin r) := Equiv.ofBijective f (Finite.injective_iff_bijective.mp hf)
  have hrow : (M.submatrix f g).det = (Equiv.Perm.sign e : R) * (M.submatrix id g).det :=
    det_permute e (M.submatrix id g)
  -- the columns `g` are distinct, so they sort into a selector
  have hg : Function.Injective g := by
    by_contra hg
    exact h (by rw [hrow, det_submatrix_eq_zero_of_not_injective M hg, mul_zero, mul_zero])
  refine ⟨sortSelector hg, fun h0 => h ?_⟩
  have hsort : (M.submatrix id g).det
      = (Equiv.Perm.sign (sortPerm hg) : R) * (minorA M (sortSelector hg)).det := by
    rw [minorA, ← det_submatrix_comp_perm M (sortSelector hg).1 (sortPerm hg)]
    congr 2
    exact funext fun i => (sortSelector_comp_sortPerm hg i).symm
  rw [hrow, hsort]
  linear_combination (Equiv.Perm.sign e : R) * (Equiv.Perm.sign (sortPerm hg) : R) * h0

/-- **Independent rows ⇒ a nonzero maximal minor**, over any nontrivial commutative ring.
This is the hypothesis `CauchyBinet.det_gram_map_ne_zero` asks for. -/
theorem exists_selector_det_ne_zero [Nontrivial R] {r n : ℕ} (M : Matrix (Fin r) (Fin n) R)
    (hM : LinearIndependent R M.row) : ∃ f : Selector r n, (minorA M f).det ≠ 0 := by
  simpa using exists_selector_mul_det_ne_zero M hM one_ne_zero

end McCoy

/-! ## Composite — the statement a caller actually has hypotheses for

An integer matrix with `ℚ`-independent rows has a nonsingular Gram matrix over
*every* commutative ring of characteristic zero. Nothing here is ordered except `ℤ`, which is
the whole point: the conclusion travels to `ℂ` without the form ever being
positive definite there.

The minor argument runs over `ℚ`, the sum of squares
runs over `ℤ` (ordered, so Cauchy–Binet gives positivity), and only the final
`≠ 0` crosses into `k`. -/

/-- Casting commutes with taking a minor. -/
theorem map_minorA {r n : ℕ} {R S : Type*} [CommRing R] [CommRing S]
    (φ : R →+* S) (M : Matrix (Fin r) (Fin n) R) (f : Selector r n) :
    minorA (M.map φ) f = (minorA M f).map φ := rfl

/-- **The composite.** `M` integer with `ℚ`-linearly independent rows ⇒
`det (N Nᵀ) ≠ 0` where `N` is `M` cast into any commutative ring of characteristic zero. -/
theorem det_gram_map_ne_zero_of_linearIndependent {r n : ℕ} {k : Type*}
    [CommRing k] [CharZero k] (M : Matrix (Fin r) (Fin n) ℤ)
    (hM : LinearIndependent ℚ (M.map (Int.cast : ℤ → ℚ)).row) :
    ((M.map (Int.cast : ℤ → k)) * (M.map (Int.cast : ℤ → k))ᵀ).det ≠ 0 := by
  obtain ⟨f, hf⟩ := exists_selector_det_ne_zero _ hM
  -- a minor nonzero over ℚ is a minor nonzero over ℤ, `Int.cast` being injective
  refine det_gram_map_ne_zero M (f₀ := f) ?_
  intro hz
  refine hf ?_
  have hcast : minorA (M.map (Int.cast : ℤ → ℚ)) f = (minorA M f).map (Int.cast : ℤ → ℚ) :=
    map_minorA (Int.castRingHom ℚ) M f
  -- `RingHom.map_det` is stated with `mapMatrix`, which is `Matrix.map` on the
  -- nose but not syntactically; bridge it before rewriting
  have hmm : (Int.castRingHom ℚ).mapMatrix (minorA M f)
      = (minorA M f).map (Int.cast : ℤ → ℚ) := rfl
  have hdet := (Int.castRingHom ℚ).map_det (minorA M f)
  rw [hmm] at hdet
  rw [hcast, ← hdet, hz]
  simp

/-! ## The same, over arbitrary finite index types

`Selector r n` is `Fin`-indexed by construction (`StrictMono` needs an order),
so everything above is stated for `Matrix (Fin r) (Fin n)`. A caller's matrix
is usually indexed by whatever its data is indexed by — a set of tableaux, a
quotient — so it has to be reindexed through `Fintype.equivFin` first. That is
pure bookkeeping and belongs here, not at each call site. -/

/-- **Index-type-agnostic form.** Same statement as
`det_gram_map_ne_zero_of_linearIndependent`, with the row and column indices
arbitrary finite types. -/
theorem det_gram_map_ne_zero_of_linearIndependent' {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] {k : Type*} [CommRing k] [CharZero k] (M : Matrix ι κ ℤ)
    (hM : LinearIndependent ℚ (M.map (Int.cast : ℤ → ℚ)).row) :
    ((M.map (Int.cast : ℤ → k)) * (M.map (Int.cast : ℤ → k))ᵀ).det ≠ 0 := by
  set eι := Fintype.equivFin ι with heι
  set eκ := Fintype.equivFin κ with heκ
  -- transport `M` to `Fin`-indices
  set M' : Matrix (Fin (Fintype.card ι)) (Fin (Fintype.card κ)) ℤ :=
    M.submatrix eι.symm eκ.symm with hM'
  -- independence survives: the rows are reindexed by a bijection *and* have
  -- their entries permuted, the latter being a linear equivalence of `κ → ℚ`
  have hM'ind : LinearIndependent ℚ (M'.map (Int.cast : ℤ → ℚ)).row := by
    have hrow : (M'.map (Int.cast : ℤ → ℚ)).row
        = (LinearEquiv.funCongrLeft ℚ ℚ eκ.symm) ∘
            ((M.map (Int.cast : ℤ → ℚ)).row ∘ eι.symm) := rfl
    rw [hrow]
    refine (hM.comp _ eι.symm.injective).map' _ (LinearMap.ker_eq_bot.mpr ?_)
    exact (LinearEquiv.funCongrLeft ℚ ℚ eκ.symm).injective
  have key := det_gram_map_ne_zero_of_linearIndependent (k := k) M' hM'ind
  -- and the Gram determinant is unchanged: the two reindexings cancel
  have hgram : (M'.map (Int.cast : ℤ → k)) * (M'.map (Int.cast : ℤ → k))ᵀ
      = ((M.map (Int.cast : ℤ → k)) * (M.map (Int.cast : ℤ → k))ᵀ).submatrix
          eι.symm eι.symm := by
    show ((M.map (Int.cast : ℤ → k)).submatrix eι.symm eκ.symm)
        * ((M.map (Int.cast : ℤ → k)).submatrix eι.symm eκ.symm)ᵀ = _
    rw [Matrix.transpose_submatrix, Matrix.submatrix_mul_equiv]
  rwa [hgram, Matrix.det_submatrix_equiv_self] at key

end RankMinor
