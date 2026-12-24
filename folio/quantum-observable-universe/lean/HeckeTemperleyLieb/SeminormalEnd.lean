import HeckeTemperleyLieb.SeminormalRep
import Mathlib.LinearAlgebra.Trace

/-!
# `QOU.SchurWeyl.SeminormalEnd` — the seminormal generators as endomorphisms

Hoefsmit's seminormal generator `σ_k` acts on `SYT μ → K`, the free `K`-module on the standard
tableaux of shape `μ`. Here it is an element of `Module.End K (SYT μ → K)`, built from its
entry function `genEntry`. The entry rules are those of the seminormal form:

* the diagonal entry at `T` is `a(axialDist T k)`;
* when the swap `s_k` is admissible at `T`, the entry at `(s_k·T, T)` is `offDiag`;
* every other entry is `0`.

`genEntry` is, entry for entry and by definition, the coordinate table `SeminormalRep.genMat`
(`genMat_apply_eq_genEntry`, proved by `rfl`), so the relations proved there for the table hold
for `genEnd`. This file gives the basis-free object together with the facts about it that
need no table: its entry rules, the column-support sums, and the trace as a sum of diagonal
entries (`trace_eq_sum_genEnd`), which is how characters of words are computed.

Ring: any commutative ring (no field, no inverse beyond `Ring.inverse`).

Strangler: matrix-use (owner card 2026-12-15, "Port genMat to End first").
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal SeminormalRep

namespace SeminormalEnd

variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

/-- The entry `(T', T)` of the seminormal generator `σ_k`. -/
noncomputable def genEntry (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T' T : StandardYoungTableau μ) : K :=
  if T' = T then seminormalParam q (axialDist T k)
  else if h : SwapAdmissible T k then
    (if T' = swapTableau T k hk hkn h then offDiag q (axialDist T k) else 0)
  else 0

/-- The coordinate table `genMat` has the entries `genEntry`. -/
theorem genMat_apply_eq_genEntry (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T' T : StandardYoungTableau μ) :
    genMat q k hk hkn T' T = genEntry q k hk hkn T' T := rfl

/-- **The seminormal generator `σ_k` as an endomorphism of `SYT μ → K`.** -/
noncomputable def genEnd (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    Module.End K (StandardYoungTableau μ → K) where
  toFun v T' := ∑ T, genEntry q k hk hkn T' T * v T
  map_add' v w := by funext T'; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    funext T'; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun T _ => by ring

theorem genEnd_apply (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (v : StandardYoungTableau μ → K) (T' : StandardYoungTableau μ) :
    genEnd q k hk hkn v T' = ∑ T, genEntry q k hk hkn T' T * v T := rfl

/-- The image of the basis vector at `T` is column `T`. -/
theorem genEnd_single (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T T' : StandardYoungTableau μ) :
    genEnd q k hk hkn (Pi.single T 1) T' = genEntry q k hk hkn T' T := by
  rw [genEnd_apply, Finset.sum_eq_single T]
  · simp
  · intro b _ hb; simp [hb]
  · intro h; exact absurd (Finset.mem_univ T) h

@[simp] theorem genEntry_diag (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (T : StandardYoungTableau μ) :
    genEntry q k hk hkn T T = seminormalParam q (axialDist T k) :=
  genMat_diag q k hk hkn T

theorem genEntry_of_not_admissible (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T' T : StandardYoungTableau μ} (hne : T' ≠ T) (h : ¬ SwapAdmissible T k) :
    genEntry q k hk hkn T' T = 0 :=
  genMat_of_not_admissible q k hk hkn hne h

theorem genEntry_apply_of_ne (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T' T : StandardYoungTableau μ} (hne : T' ≠ T) (h : SwapAdmissible T k)
    (hswap : T' ≠ swapTableau T k hk hkn h) :
    genEntry q k hk hkn T' T = 0 :=
  genMat_apply_of_ne q k hk hkn hne h hswap

theorem genEntry_swap (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (h : SwapAdmissible T k)
    (hne : swapTableau T k hk hkn h ≠ T) :
    genEntry q k hk hkn (swapTableau T k hk hkn h) T = offDiag q (axialDist T k) :=
  genMat_swap q k hk hkn h hne

/-- **Column support, moved case.** -/
theorem sum_mul_genEntry_column (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    {T : StandardYoungTableau μ} (hadm : SwapAdmissible T k)
    (f : StandardYoungTableau μ → K) :
    ∑ S, f S * genEntry q k hk hkn S T
      = f T * seminormalParam q (axialDist T k)
        + f (swapTableau T k hk hkn hadm) * offDiag q (axialDist T k) :=
  sum_mul_genMat_column q k hk hkn hadm f

/-- **Column support, fixed case.** -/
theorem sum_mul_genEntry_column_of_not_admissible (k : ℕ) (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) {T : StandardYoungTableau μ} (hadm : ¬ SwapAdmissible T k)
    (f : StandardYoungTableau μ → K) :
    ∑ S, f S * genEntry q k hk hkn S T = f T * seminormalParam q (axialDist T k) :=
  sum_mul_genMat_column_of_not_admissible q k hk hkn hadm f

/-- **The trace of an endomorphism of `ι → K` is the sum of its diagonal entries**
`f(e_i)_i`. -/
theorem trace_eq_sum {ι : Type*} [Fintype ι] [DecidableEq ι] (f : Module.End K (ι → K)) :
    LinearMap.trace K (ι → K) f = ∑ i, f (Pi.single i 1) i := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K ι)]
  refine Finset.sum_congr rfl fun i _ => ?_
  show (LinearMap.toMatrix (Pi.basisFun K ι) (Pi.basisFun K ι) f) i i = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

end SeminormalEnd

end QOU.SchurWeyl
