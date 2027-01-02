import BraidKnotOctonion.MurphyCellularSimple
import BraidKnotOctonion.HeckeFirstRowInvariant
import HeckeTemperleyLieb.MathasYoungEigen
import MathlibExt.ModularBranching.Contents
import MathlibExt.ModularBranching.JucysMurphy
import MathlibExt.ModularBranching.QInt

/-!
# The Jucys–Murphy elements act on the generator of a cell module by contents

Over any commutative ring in which `q` is invertible, the additive Jucys–Murphy element of place `l`
acts on the generator of the cell module `S^λ` by the quantum integer of the content of the box at
place `l` of the tableau `t^λ` (`jm_cellGen`). Along a row this is the relation
`T_l z = q z`. For the first box of a row the Garnir relation with the row above determines the
eigenvalue: an element on which the generators of a Young subgroup act by `q` from the left lies in
the right ideal of its `x_ν` (`exists_xComp_mul_of_eigen`).

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Proposition 3.7 and Theorem 3.32
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open Equiv ModularBranching ModularBranching.IsHecke
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy QOU.BraidKnot.HeckeMurphy
open QOU.BraidKnot.HeckeCellularYoungBridge QOU.BraidKnot.HeckeCellularGarnirComposition
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphySpanning (idealAbove garnir_mem_idealAbove)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open QOU.BraidKnot (rowPrefix rowPrefix_succ rowPrefix_zero)
open QOU.BraidKnot.HeckeFirstRowInvariant (orbit_mul_sw_of_eigen)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-! ### The Hecke algebra as an algebra with the relations of `IsHecke` -/

/-- The generators, indexed by the natural numbers. -/
noncomputable def gen (n : ℕ) (j : ℕ) : QOU.Hecke.IwahoriHecke K q n :=
  if h : j < n then σ K q n ⟨j, h⟩ else 0

theorem gen_of_lt {j : ℕ} (h : j < n) : gen K q n j = σ K q n ⟨j, h⟩ := dif_pos h

theorem isHecke_gen : IsHecke q (n + 1) (gen K q n) where
  quad j hj := by
    rw [gen_of_lt K q (by omega : j < n)]
    simpa [Algebra.smul_def] using σ_quadratic K q n ⟨j, by omega⟩
  braid j hj := by
    rw [gen_of_lt K q (by omega : j < n), gen_of_lt K q (by omega : j + 1 < n)]
    exact σ_braid K q n ⟨j, by omega⟩ (by show j + 1 < n; omega)
  far i j hi hj := by
    rw [gen_of_lt K q (by omega : i < n), gen_of_lt K q (by omega : j < n)]
    exact (σ_commute K q n ⟨j, by omega⟩ ⟨i, by omega⟩ (by show i + 2 ≤ j; omega)).symm

/-! ### Elements on which a Young subgroup acts by `q` -/

variable {K q}

theorem orbit_mul_of_eigen [Invertible q] (c : Composition (n + 1))
    {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : ∀ i : Fin n, c.index i.castSucc = c.index i.succ → σ K q n i * y = q • y)
    (w : Perm (Fin (n + 1))) : ∀ v ∈ youngOfComp c,
    orbitMap K q n y (w * v) = orbitMap K q n y w := by
  suffices h : ∀ L, ∀ v ∈ youngOfComp c, (permCoxeterSystem n).length v = L →
      orbitMap K q n y (w * v) = orbitMap K q n y w from fun v hv => h _ v hv rfl
  intro L
  induction L with
  | zero =>
    intro v _ hL
    rw [(permCoxeterSystem n).length_eq_zero_iff.mp hL, mul_one]
  | succ L ih =>
    intro v hv hL
    have hv1 : v ≠ 1 := by
      rintro rfl; rw [(permCoxeterSystem n).length_one] at hL; omega
    obtain ⟨i, hi⟩ : ∃ i : Fin n, ¬ v i.castSucc < v i.succ := by
      by_contra hcon; push_neg at hcon; exact hv1 (eq_one_of_no_descent v hcon)
    have hdesc : v i.succ < v i.castSucc :=
      lt_of_le_of_ne (not_lt.mp hi) (fun h => Fin.castSucc_lt_succ (i := i) |>.ne (v.injective h.symm))
    have hblock := descent_same_block c hv hdesc
    have hlen : (permCoxeterSystem n).length (v * sw i) = L := by
      have h1 : v * sw i * sw i = v := by rw [mul_assoc, Equiv.swap_mul_self, mul_one]
      have := (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff (v * sw i) i).mpr (by
        simp only [Perm.mul_apply, sw, Equiv.swap_apply_left, Equiv.swap_apply_right]
        exact hdesc)
      rw [show v * sw i * Equiv.swap i.castSucc i.succ = v from h1, hL] at this
      omega
    rw [← ih (v * sw i) (mul_mem hv (mem_youngOfComp_sw.mpr hblock)) hlen, ← mul_assoc,
      orbit_mul_sw_of_eigen q i y (hy i hblock)]

/-- **An element on which the generators of `S_c` act by `q` from the left lies in `x_c H`.** -/
theorem exists_xComp_mul_of_eigen [Invertible q] (c : Composition (n + 1))
    [DecidablePred (· ∈ youngOfComp c)] {y : QOU.Hecke.IwahoriHecke K q n}
    (hy : ∀ i : Fin n, c.index i.castSucc = c.index i.succ → σ K q n i * y = q • y) :
    ∃ h, y = xComp K q c * h := by
  haveI := fun e => QOU.BraidKnot.MurphyFirstRowIdeal.decIsDistinguishedL c e
  let E : Finset (Perm (Fin (n + 1))) := Finset.univ.filter fun e => IsDistinguishedL c e
  refine ⟨∑ e ∈ E, orbitMap K q n y e • Tw K q n e, ?_⟩
  have h1 : y = ∑ w, orbitMap K q n y w • Tw K q n w := by
    refine orbitMap_injective K q n (Finsupp.ext fun u => ?_)
    rw [map_sum]
    simp only [map_smul, orbitMap_Tw, Finsupp.finset_sum_apply, Finsupp.smul_apply,
      Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ u, if_pos (Finset.mem_univ u)]
  rw [Finset.mul_sum]
  have h2 : ∀ e ∈ E, xComp K q c * (orbitMap K q n y e • Tw K q n e)
      = ∑ v ∈ ({w | w ∈ youngOfComp c} : Finset (Perm (Fin (n + 1)))),
          orbitMap K q n y (e * v) • Tw K q n (e * v) := fun e he => by
    rw [mul_smul_comm, QOU.BraidKnot.CompositionCosetSum.xComp_mul_Tw K q c
      (Finset.mem_filter.1 he).2, Finset.smul_sum]
    exact Finset.sum_congr rfl fun v hv => by
      rw [orbit_mul_of_eigen c hy e v (by simpa using hv)]
  rw [Finset.sum_congr rfl h2, ← Finset.sum_product'
    (f := fun e v => orbitMap K q n y (e * v) • Tw K q n (e * v))]
  conv_lhs => rw [h1]
  symm
  refine Finset.sum_bij (fun p _ => p.1 * p.2) (fun _ _ => Finset.mem_univ _) ?_ ?_
    (fun _ _ => rfl)
  · rintro ⟨e₁, v₁⟩ h₁ ⟨e₂, v₂⟩ h₂ heq
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and, E] at h₁ h₂ heq
    have he : e₁ = e₂ := eq_of_mul_mem h₁.1 h₂.1 (by
      have : e₂⁻¹ * e₁ = v₂ * v₁⁻¹ := by
        rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← heq, mul_inv_cancel_right]
      rw [this]; exact mul_mem h₂.2 (inv_mem h₁.2))
    subst he
    rw [mul_left_cancel heq]
  · intro w _
    obtain ⟨e, ⟨he, hm⟩, -⟩ := existsUnique_isDistinguishedL c w
    refine ⟨(e, e⁻¹ * w), ?_, by simp⟩
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and, E]
    exact ⟨he, by have := inv_mem hm; simpa [mul_inv_rev] using this⟩

/-! ### The Garnir relation with the first box of a row -/

/-- The action of the generators, as linear maps over the base ring. -/
noncomputable abbrev TT (K : Type*) [CommRing K] (q : K) (n : ℕ) (M : Type*) [AddCommGroup M]
    [Module K M]
    [Module (QOU.Hecke.IwahoriHecke K q n) M] [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M]
    (j : ℕ) : Module.End K M := act K M (gen K q n j)

/-- The action of the additive Jucys–Murphy elements. -/
noncomputable abbrev LL (K : Type*) [CommRing K] (q : K) [Invertible q] (n : ℕ) (M : Type*)
    [AddCommGroup M] [Module K M]
    [Module (QOU.Hecke.IwahoriHecke K q n) M] [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M]
    (l : ℕ) : Module.End K M := act K M (jm (⅟q) (gen K q n) l)

theorem isAffine [Invertible q] (M : Type*) [AddCommGroup M] [Module K M]
    [Module (QOU.Hecke.IwahoriHecke K q n) M] [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M] :
    IsAffine q (n + 1) (TT K q n M) (LL K q n M) :=
  (isHecke_gen K q).isAffine_jm (invOf_mul_self q)

theorem rowOf_eq_iff {μ : YoungDiagram} (h : Specht.nOf μ = n + 1) (i : ℕ) (X : Fin (n + 1)) :
    rowOf h X = i ↔ rowPrefix μ i ≤ X ∧ (X : ℕ) < rowPrefix μ (i + 1) := by
  rw [← le_rowOf_iff h i X, ← not_le, ← le_rowOf_iff h (i + 1) X]
  omega

variable [Invertible q]

omit [Invertible q] in
/-- The generators of a row act by `q` on `x_λ`. -/
theorem gen_mul_xComp {μ : YoungDiagram} (h : Specht.nOf μ = n + 1) {i l : ℕ}
    (hl : rowPrefix μ i ≤ l) (hl' : l + 1 < rowPrefix μ (i + 1)) (hn : l < n) :
    gen K q n l * xComp K q (rowComp μ h) = q • xComp K q (rowComp μ h) := by
  rw [gen_of_lt K q hn]
  refine σ_mul_xComp K q _ _ (Fin.ext ?_)
  show rowOf h _ = rowOf h _
  rw [(rowOf_eq_iff h i (Fin.castSucc ⟨l, hn⟩)).2 ⟨hl, by show l < _; omega⟩,
    (rowOf_eq_iff h i (Fin.succ ⟨l, hn⟩)).2 ⟨by show _ ≤ l + 1; omega, hl'⟩]

/-- **The Garnir relation** for the first box of row `i + 1`, with an element `a` that commutes with
the generators away from this box. -/
theorem garnir_sum_mem (μ : PartOf (n + 1)) {i : ℕ} (hg : (i + 1, 0) ∈ μ.1)
    (a : QOU.Hecke.IwahoriHecke K q n)
    (ha : ∀ j, j + 1 < n + 1 → rowPrefix μ.1 (i + 1) ≠ j → rowPrefix μ.1 (i + 1) ≠ j + 1 →
      gen K q n j * a = a * gen K q n j) :
    ∑ d ∈ Finset.range (μ.1.rowLen i + 1),
      mv (TT K q n (QOU.Hecke.IwahoriHecke K q n)) (rowPrefix μ.1 (i + 1)) d
        (a * xComp K q (rowComp μ.1 μ.2)) ∈ idealAbove K q μ := by
  have hA := isAffine (K := K) (q := q) (n := n) (QOU.Hecke.IwahoriHecke K q n)
  have hp := rowPrefix_succ μ.1 i
  have hp' := rowPrefix_succ μ.1 (i + 1)
  have h0 : 0 < μ.1.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
  have hle : rowPrefix μ.1 (i + 1 + 1) ≤ n + 1 := by
    have := (rowComp μ.1 μ.2).sizeUpTo_le (i + 1 + 1)
    rwa [sizeUpTo_rowComp] at this
  set h := rowPrefix μ.1 (i + 1) with hh
  have hrow : ∀ j i', rowPrefix μ.1 i' ≤ j → j + 1 < rowPrefix μ.1 (i' + 1) → j < n → h ≠ j →
      h ≠ j + 1 → TT K q n (QOU.Hecke.IwahoriHecke K q n) j
        (a * xComp K q (rowComp μ.1 μ.2)) = q • (a * xComp K q (rowComp μ.1 μ.2)) := by
    intro j i' h1 h2 h3 h4 h5
    rw [act_apply, smul_eq_mul, ← mul_assoc, ha j (by omega) h4 h5, mul_assoc,
      gen_mul_xComp μ.2 h1 h2 h3, mul_smul_comm]
  have hT : ∀ j, h - μ.1.rowLen i ≤ j → j + 1 < h →
      TT K q n (QOU.Hecke.IwahoriHecke K q n) j
        (a * xComp K q (rowComp μ.1 μ.2)) = q • (a * xComp K q (rowComp μ.1 μ.2)) :=
    fun j h1 h2 => hrow j i (by omega) h2 (by omega) (by omega) (by omega)
  haveI : DecidablePred (· ∈ youngOfComp (garnirComposition μ.2 i 0)) := fun w =>
    decidable_of_iff _ (mem_youngOfComp (c := garnirComposition μ.2 i 0) (σ := w)).symm
  obtain ⟨y, hy⟩ := exists_xComp_mul_of_eigen (K := K) (q := q) (garnirComposition μ.2 i 0)
    (y := ∑ d ∈ Finset.range (μ.1.rowLen i + 1),
      mv (TT K q n (QOU.Hecke.IwahoriHecke K q n)) h d
        (a * xComp K q (rowComp μ.1 μ.2))) (by
    intro j hj
    have hjn := j.2
    have e : ∀ v : QOU.Hecke.IwahoriHecke K q n, σ K q n j * v
        = TT K q n (QOU.Hecke.IwahoriHecke K q n) j v := fun v => by
      rw [act_apply, gen_of_lt K q hjn, smul_eq_mul]
    rw [e]
    have c1 : ((j.castSucc : Fin (n + 1)) : ℕ) = j := rfl
    have c2 : ((j.succ : Fin (n + 1)) : ℕ) = j + 1 := rfl
    rcases (index_garnirComposition_eq_iff μ.2 hg _ _).1 hj with ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
    · rw [c1] at h1
      rw [c2] at h2
      exact hA.T_sum_mv (by omega) (by omega) hT (by omega) (by omega)
    · obtain ⟨r1, r2⟩ := (rowOf_eq_iff μ.2 _ _).1 h3
      obtain ⟨r3, r4⟩ := (rowOf_eq_iff μ.2 _ j.succ).1 rfl
      rw [c1] at h1 r1 r2
      rw [c2] at h2 r3 r4
      have h4 : (j : ℕ) + 1 < h - μ.1.rowLen i ∨ h < j := by omega
      rw [map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl fun d hd => ?_
      have hd := Finset.mem_range.1 hd
      rw [← map_smul, ← hrow j _ r1 r4 hjn (by omega) (by omega)]
      rcases h4 with h4 | h4
      · exact hA.T_mv_low (by omega) (by omega) (.inl (by omega)) _
      · exact hA.T_mv_out (by omega) h4 (by omega) _)
  rw [hy]
  have := garnir_mem_idealAbove K q μ i 0 hg 1 y
  rw [one_mul] at this
  convert this

/-! ### Contents -/

section Contents

variable {M : Type*} [AddCommGroup M]

/-- A vector of shape `λ`: it satisfies all relations of `x_λ` modulo the ideal above `λ`. The
generator of the cell module `S^λ` is the universal one. -/
def IsGen (K : Type*) [CommRing K] (q : K) [Invertible q]
    [Module (QOU.Hecke.IwahoriHecke K q n) M] (μ : PartOf (n + 1)) (z : M) : Prop :=
  ∀ b : QOU.Hecke.IwahoriHecke K q n,
    b * xComp K q (rowComp μ.1 μ.2) ∈ idealAbove K q μ → b • z = 0

variable [Module K M] [Module (QOU.Hecke.IwahoriHecke K q n) M]
  [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M] {μ : PartOf (n + 1)} {z : M}

theorem IsGen.gen_smul (hz : IsGen K q μ z) {i l : ℕ} (h1 : rowPrefix μ.1 i ≤ l)
    (h2 : l + 1 < rowPrefix μ.1 (i + 1)) (h3 : l < n) : TT K q n M l z = q • z := by
  have := gen_mul_xComp (K := K) (q := q) μ.2 h1 h2 h3
  rw [act_apply, ← sub_eq_zero, ← algebraMap_smul (QOU.Hecke.IwahoriHecke K q n) q z, ← sub_smul]
  refine hz _ ?_
  rw [sub_mul, ← Algebra.smul_def, this, sub_self]
  exact Submodule.zero_mem _

/-- The action on a vector, as a linear map over the base ring. -/
noncomputable def toGen (z : M) : QOU.Hecke.IwahoriHecke K q n →ₗ[K] M where
  toFun b := b • z
  map_add' a b := add_smul a b z
  map_smul' r b := smul_assoc r b z

theorem IsGen.garnir (hz : IsGen K q μ z) {i : ℕ} (hg : (i + 1, 0) ∈ μ.1)
    (a : QOU.Hecke.IwahoriHecke K q n)
    (ha : ∀ j, j + 1 < n + 1 → rowPrefix μ.1 (i + 1) ≠ j → rowPrefix μ.1 (i + 1) ≠ j + 1 →
      gen K q n j * a = a * gen K q n j) :
    ∑ d ∈ Finset.range (μ.1.rowLen i + 1),
      mv (TT K q n M) (rowPrefix μ.1 (i + 1)) d (a • z) = 0 := by
  have h5 := garnir_sum_mem (K := K) (q := q) μ hg a ha
  have h6 : ∀ d b, mv (TT K q n (QOU.Hecke.IwahoriHecke K q n)) (rowPrefix μ.1 (i + 1)) d b
      * xComp K q (rowComp μ.1 μ.2)
      = mv (TT K q n (QOU.Hecke.IwahoriHecke K q n)) (rowPrefix μ.1 (i + 1)) d
        (b * xComp K q (rowComp μ.1 μ.2)) := fun d b =>
    IsAffine.map_mv (f := LinearMap.mulRight K (xComp K q (rowComp μ.1 μ.2)))
      (fun j v => by simp [mul_assoc]) _ d b
  have h7 : ∀ d b, mv (TT K q n M) (rowPrefix μ.1 (i + 1)) d (b • z)
      = mv (TT K q n (QOU.Hecke.IwahoriHecke K q n)) (rowPrefix μ.1 (i + 1)) d b • z :=
    fun d b => (IsAffine.map_mv (f := toGen (K := K) (q := q) z)
      (fun j v => smul_assoc (gen K q n j) v z) _ d b).symm
  rw [Finset.sum_congr rfl fun d _ => h7 d a, ← Finset.sum_smul]
  refine hz _ ?_
  rw [Finset.sum_mul, Finset.sum_congr rfl fun d _ => h6 d a]
  exact h5

/-- The content of place `l` in the tableau `t^λ`: column minus row. -/
def refContent (μ : YoungDiagram) (h : Specht.nOf μ = n + 1) (X : Fin (n + 1)) : ℤ :=
  ((X : ℕ) : ℤ) - rowPrefix μ (rowOf h X) - rowOf h X

/-- The Jucys–Murphy element of the box in row `i` and column `j`. -/
theorem IsGen.jm_box (hz : IsGen K q μ z) : ∀ i j, j < μ.1.rowLen i → rowPrefix μ.1 i + j < n + 1 →
    LL K q n M (rowPrefix μ.1 i + j) z = qInt q (⅟q) ((j : ℤ) - i) • z := by
  have hu := invOf_mul_self q
  have hA := isAffine (K := K) (q := q) (n := n) M
  have hcol : ∀ i j, rowPrefix μ.1 i + (j + 1) < rowPrefix μ.1 (i + 1) →
      rowPrefix μ.1 i + (j + 1) < n + 1 →
      LL K q n M (rowPrefix μ.1 i + j) z = qInt q (⅟q) ((j : ℤ) - i) • z →
      LL K q n M (rowPrefix μ.1 i + (j + 1)) z = qInt q (⅟q) (((j + 1 : ℕ) : ℤ) - i) • z := by
    intro i j h1 h2 h3
    have h4 := hA.x_next_col (by omega) (hz.gen_smul (i := i) (l := rowPrefix μ.1 i + j) (by omega)
      (by omega) (by omega)) h3
    rw [← Nat.add_assoc, h4, ← qInt_add_one hu]
    congr 2
    push_cast; ring
  intro i
  induction i with
  | zero =>
    intro j
    induction j with
    | zero =>
      intro _ _
      rw [rowPrefix_zero]
      show jm (⅟q) (gen K q n) 0 • z = _
      simp [jm]
    | succ j ihj =>
      intro h1 h2
      have h3 := rowPrefix_succ μ.1 0
      exact hcol 0 j (by omega) h2 (ihj (by omega) (by omega))
  | succ i ihi =>
    intro j
    induction j with
    | zero =>
      intro h1 h2
      have h3 := rowPrefix_succ μ.1 i
      have hle : μ.1.rowLen (i + 1) ≤ μ.1.rowLen i := μ.1.rowLen_anti i (i + 1) (by omega)
      have hg : (i + 1, 0) ∈ μ.1 := YoungDiagram.mem_iff_lt_rowLen.2 h1
      have h8 := ihi 0 (by omega) (by omega)
      have e1 : rowPrefix μ.1 (i + 1) - μ.1.rowLen i = rowPrefix μ.1 i + 0 := by omega
      have h9 : LL K q n M (rowPrefix μ.1 (i + 1) - μ.1.rowLen i) z
          = (1 + q * qInt q (⅟q) (((0 : ℕ) : ℤ) - ((i + 1 : ℕ) : ℤ))) • z := by
        rw [e1, h8, ← qInt_add_one hu]
        congr 2
        push_cast; ring
      have g1 := hz.garnir hg 1 fun j _ _ _ => by rw [mul_one, one_mul]
      rw [one_smul] at g1
      have g2 := hz.garnir hg (jm (⅟q) (gen K q n) (rowPrefix μ.1 (i + 1))) fun j h9 h10 h11 =>
        (isHecke_gen K q).T_jm_far hu h9 (by omega) h10 h11
      exact hA.x_next_row (isUnit_of_invertible q) (h := rowPrefix μ.1 (i + 1))
        (m := μ.1.rowLen i) (by omega) (by omega)
        (fun j h9 h10 => hz.gen_smul (i := i) (by omega) (by omega) (by omega)) h9 g1 g2
    | succ j ihj =>
      intro h1 h2
      have h3 := rowPrefix_succ μ.1 (i + 1)
      exact hcol (i + 1) j (by omega) h2 (ihj (by omega) (by omega))

/-- **The Jucys–Murphy elements act on a vector of shape `λ` by contents.** -/
theorem IsGen.jm_smul (hz : IsGen K q μ z) (X : Fin (n + 1)) :
    LL K q n M X z = qInt q (⅟q) (refContent μ.1 μ.2 X) • z := by
  obtain ⟨h1, h2⟩ := (rowOf_eq_iff μ.2 _ X).1 rfl
  have h3 := rowPrefix_succ μ.1 (rowOf μ.2 X)
  have h4 := hz.jm_box (rowOf μ.2 X) (X - rowPrefix μ.1 (rowOf μ.2 X)) (by omega) (by omega)
  rw [Nat.add_sub_cancel' h1] at h4
  rw [h4, refContent]
  congr 2
  push_cast [Nat.cast_sub h1]
  ring

end Contents

theorem isGen_cellGen (p : Nat.Partition (n + 1)) : IsGen K q (shape p) (cellGen K q p) := by
  intro b hb
  refine Subtype.ext ?_
  show b • (Submodule.Quotient.mk (xComp K q (rowComp (shape p).1 (shape p).2)) :
    _ ⧸ idealAboveL K q p) = 0
  rw [← Submodule.Quotient.mk_smul]
  exact (Submodule.Quotient.mk_eq_zero _).2 hb

end QOU.BraidKnot.MurphyContents
