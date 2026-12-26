import BraidKnotOctonion.Sl3AltIwahori
import HeckeTemperleyLieb.CompositionMurphy
import BraidKnotOctonion.SeminormalBlockFixedVanishing

/-!
# The Murphy symmetriser in the `σ`-presentation: in-block eigenvalue `−q⁻¹`

Bean `qou-img9`, plan §7 step 2 brick 2d (issue #14857).

`Sl3AltIwahori.toIwahoriSq` identifies the skein Hecke algebra `C = Hecke R q qi n`
(`σ² = (q − qi)σ + 1`, `q·qi = 1`) with the Iwahori–Hecke algebra at `Q = qi²`, by
`σ_i ↦ −q T_i`. Murphy's symmetriser `x_c = Σ_{w ∈ S_c} T_w` of a composition `c` satisfies
`T_i x_c = Q x_c` for every simple reflection `s_i` of the Young subgroup `S_c`
(`CompositionMurphy.σ_mul_xComp`). Transporting back,

    σ_i · x_c = −q · qi² · x_c = −qi · x_c

(`σ_mul_xCompC`): in `C` the symmetriser is an eigenvector of every in-block `σ_i` with
eigenvalue `−q⁻¹`, the same-column eigenvalue of the seminormal form. This is the hypothesis of
`SeminormalBlockFixed.seminormalRepOf_eq_zero_of_eigen_col`.

Ring-first: any commutative ring with `q · qi = 1`.

-- Ref: [mathas1999] Mathas (1999), Lemma 3.2; [dipper-james1986] Dipper–James (1986), §3
-/

namespace QOU.BraidKnot.MurphyXSigmaEigen

open Equiv
open QOU.SchurWeyl
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionMurphy
open QOU.BraidKnot.Sl3AltIwahori

variable (R : Type*) [CommRing R] {q qi : R} {n : ℕ}

/-- **Murphy's symmetriser of `c`, in the `σ`-presentation `C`.** -/
noncomputable def xCompC (hqi : q * qi = 1) (c : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] : Hecke R q qi n :=
  (toIwahoriSq R n hqi).symm (xComp R (qi ^ 2) c)

/-- **`σ_i x_c = −q⁻¹ x_c`** for every `i` with `i, i + 1` in one block of `c`. -/
theorem σ_mul_xCompC (hqi : q * qi = 1) (c : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] (i : Fin n)
    (hblock : c.index i.castSucc = c.index i.succ) :
    Hecke.σ R q qi n i * xCompC R hqi c = (-qi) • xCompC R hqi c := by
  have hq2 : q * qi ^ 2 = qi := by linear_combination qi * hqi
  apply (toIwahoriSq R n hqi).injective
  rw [map_mul, map_smul, xCompC, AlgEquiv.apply_symm_apply, toIwahoriSq_σ, neg_mul,
    smul_mul_assoc, σ_mul_xComp R (qi ^ 2) c i hblock, smul_smul, hq2, neg_smul]

/-! ### The block index of a composition, and the vanishing of `x_c` -/

/-- The block of the entry `e ∈ {1, …, n+1}` (label `e − 1`) in the composition `c`. -/
def compBlk (c : Composition (n + 1)) (e : ℕ) : ℕ :=
  if h : e - 1 < n + 1 then (c.index ⟨e - 1, h⟩ : ℕ) else c.length

theorem compBlk_monotone (c : Composition (n + 1)) : Monotone (compBlk c) := by
  intro a b hab
  unfold compBlk
  by_cases hb : b - 1 < n + 1
  · have ha : a - 1 < n + 1 := by omega
    rw [dif_pos ha, dif_pos hb]
    by_contra hlt
    push_neg at hlt
    have h1 : c.sizeUpTo (c.index ⟨a - 1, ha⟩ : ℕ) ≤ a - 1 :=
      c.sizeUpTo_index_le ⟨a - 1, ha⟩
    have h2 : b - 1 < c.sizeUpTo ((c.index ⟨b - 1, hb⟩ : ℕ) + 1) :=
      c.lt_sizeUpTo_index_succ ⟨b - 1, hb⟩
    have h3 : c.sizeUpTo ((c.index ⟨b - 1, hb⟩ : ℕ) + 1) ≤ c.sizeUpTo (c.index ⟨a - 1, ha⟩ : ℕ) :=
      c.monotone_sizeUpTo (Nat.succ_le_of_lt hlt)
    omega
  · rw [dif_neg hb]
    split_ifs with ha
    · exact (c.index _).isLt.le
    · exact le_rfl

theorem index_eq_of_compBlk_eq (c : Composition (n + 1)) (i : Fin n)
    (h : compBlk c ((i : ℕ) + 1) = compBlk c ((i : ℕ) + 1 + 1)) :
    c.index i.castSucc = c.index i.succ := by
  unfold compBlk at h
  rw [dif_pos (by omega), dif_pos (by omega)] at h
  exact Fin.ext (by first | simpa [Fin.castSucc, Fin.succ, Fin.castAdd, Fin.castLE] using h | convert h using 3)

/-- **`x_c` acts by zero on the seminormal module `S(μ)`** when, for some `j`, the first `j`
blocks of `c` hold more labels than the first `j` columns of `μ` hold cells, that is unless
`μ' ⊵ c`. -/
theorem seminormalRepOf_xCompC_eq_zero [DecidableEq R] {μ : YoungDiagram}
    (hqi : q * qi = 1) (hgu : GenericParameter.GenericUnits q) (hN : μ.cells.card = n + 1)
    (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)]
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : R,
      (Seminormal.seminormalParam q d - (-qi)) * x = 0 → x = 0)
    {j : ℕ} (hj : (μ.cells.filter fun x => x.2 < j).card
      < ((Finset.Icc 1 μ.cells.card).filter fun e => compBlk c e < j).card) :
    SeminormalRep.seminormalRepOf q qi hqi hgu n hN (xCompC R hqi c) = 0 :=
  QOU.BraidKnot.SeminormalBlockFixed.seminormalRepOf_eq_zero_of_eigen_col q qi hqi hgu n hN
    (-qi) (compBlk c) (compBlk_monotone c) _
    (fun i hb => σ_mul_xCompC R hqi c i (index_eq_of_compBlk_eq c i hb)) hnzd hj

end QOU.BraidKnot.MurphyXSigmaEigen
