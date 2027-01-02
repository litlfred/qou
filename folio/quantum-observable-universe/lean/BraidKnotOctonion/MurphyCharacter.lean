import BraidKnotOctonion.MurphyContents
import BraidKnotOctonion.MurphyLemma314
import MathlibExt.ModularBranching.Triangular
import MathlibExt.ModularBranching.Words

/-!
# The Jucys–Murphy elements are triangular in the Murphy basis of a cell module

Let `q` be a unit of a commutative ring. The additive Jucys–Murphy element of place `l` acts on the
basis vector `T_{d(s)}^* z_λ` of the cell module `S^λ` by the quantum integer of the content of the
entry `l` in the standard tableau `s`, up to basis vectors `T_{d(u)}^* z_λ` with `d(u)` shorter than
`d(s)` (`jm_cellBasis`). Over an Artinian ring in which
different contents differ by units, a field for example, the multiplicity of a word of eigenvalues
in `S^λ` is therefore the length of the ring times the number of the standard tableaux with this
content word (`chS_cellModule`).

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Theorem 3.32
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open Equiv ModularBranching ModularBranching.IsHecke
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.CompositionCosetSum
open QOU.BraidKnot.CompositionMurphy QOU.BraidKnot.HeckeMurphy
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.TableauPerm QOU.BraidKnot.RowStandardTableau
open QOU.BraidKnot.SpechtStandardBasis
open QOU.BraidKnot.HeckeCellularCorollary38 (D)
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphyBasis (tableauToSYT)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_Tw hstar_smul)
open QOU.BraidKnot.MurphySpanning (idealAbove map_mem_of_mem_span_sup starLin hstar_xComp
  hstar_mem_idealAbove exists_rowStd_of_isDistinguishedL)

variable {n : ℕ} {K : Type*} [CommRing K] {q : K} [Invertible q]

section Vectors

variable {M : Type*} [AddCommGroup M] [Module K M] [Module (QOU.Hecke.IwahoriHecke K q n) M]
  [IsScalarTower K (QOU.Hecke.IwahoriHecke K q n) M] {μ : PartOf (n + 1)} {z : M}

omit [Invertible q] in
/-- `T_u z` is the vector of a word whose length is the length of `u`. -/
theorem exists_word (z : M) (u : Perm (Fin (n + 1))) :
    ∃ ω : List ℕ, ω.length = (permCoxeterSystem n).length u ∧ (∀ j ∈ ω, j + 1 < n + 1) ∧
      wv (TT K q n M) z ω = Tw K q n u • z ∧
      ∀ (c : ℕ → K) (l : Fin (n + 1)), wt c ω l = c (u l) := by
  generalize hL : (permCoxeterSystem n).length u = L
  induction L generalizing u with
  | zero =>
    rw [(permCoxeterSystem n).length_eq_zero_iff.mp hL]
    exact ⟨[], rfl, by simp, by rw [Tw_one, one_smul]; rfl, fun c l => rfl⟩
  | succ L ih =>
    have hu1 : u ≠ 1 := by
      rintro rfl; rw [(permCoxeterSystem n).length_one] at hL; omega
    obtain ⟨i, hi⟩ : ∃ i : Fin n, ¬ u i.castSucc < u i.succ := by
      by_contra hcon; push_neg at hcon; exact hu1 (eq_one_of_no_descent u hcon)
    have hdesc : u i.succ < u i.castSucc :=
      lt_of_le_of_ne (not_lt.mp hi) (fun h => Fin.castSucc_lt_succ (i := i) |>.ne (u.injective h.symm))
    have h1 : u * sw i * sw i = u := by rw [mul_assoc, Equiv.swap_mul_self, mul_one]
    have hasc : (u * sw i) i.castSucc < (u * sw i) i.succ := by
      simp only [Perm.mul_apply, sw, Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact hdesc
    have hlen : (permCoxeterSystem n).length (u * sw i) = L := by
      have := (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff (u * sw i) i).mpr hasc
      rw [show u * sw i * Equiv.swap i.castSucc i.succ = u from h1, hL] at this
      omega
    obtain ⟨ω, w1, w2, w3, w4⟩ := ih (u * sw i) hlen
    refine ⟨i :: ω, by simp [w1], ?_, ?_, fun c l => ?_⟩
    · intro j hj
      rcases List.mem_cons.1 hj with rfl | hj
      · have := i.2; omega
      · exact w2 j hj
    · show TT K q n M i (wv (TT K q n M) z ω) = _
      rw [w3, act_apply, gen_of_lt K q i.2, smul_smul, σ_mul_Tw_of_lt K q n i _ hasc]
      exact congrArg (fun w => Tw K q n w • z) h1
    · have e : (Equiv.swap (i : ℕ) (i + 1)) l = ((sw i l : Fin (n + 1)) : ℕ) := by
        have c1 : ((i.castSucc : Fin (n + 1)) : ℕ) = i := rfl
        have c2 : ((i.succ : Fin (n + 1)) : ℕ) = i + 1 := rfl
        simp only [sw, Equiv.swap_apply_def, Fin.ext_iff, c1, c2]
        split_ifs <;> rfl
      show wt c ω (Equiv.swap (i : ℕ) (i + 1) l) = _
      rw [e, w4 c (sw i l), Perm.mul_apply]
      congr 2
      exact congrArg u (Equiv.swap_apply_self _ _ l)

/-- The span of the `T_u z` with `u` of length `< m`. -/
def shortT (K : Type*) [CommRing K] (q : K) [Module K M] [Module (QOU.Hecke.IwahoriHecke K q n) M]
    (z : M) (m : ℕ) : Submodule K M :=
  Submodule.span K {v | ∃ u : Perm (Fin (n + 1)),
    (permCoxeterSystem n).length u < m ∧ Tw K q n u • z = v}

omit [Invertible q] in
theorem gen_mem_shortT {i : ℕ} (hi : i < n) {m : ℕ} {v : M} (hv : v ∈ shortT (n := n) K q z m) :
    TT K q n M i v ∈ shortT (n := n) K q z (m + 1) := by
  have : shortT (n := n) K q z m ≤ (shortT (n := n) K q z (m + 1)).comap (TT K q n M i) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨u, hu, rfl⟩
    show gen K q n i • Tw K q n u • z ∈ shortT (n := n) K q z (m + 1)
    have hlen : (permCoxeterSystem n).length (u * sw ⟨i, hi⟩) < m + 1 := by
      have h1 := (permCoxeterSystem n).length_mul_le u (sw ⟨i, hi⟩)
      have h2 : (permCoxeterSystem n).length (sw (⟨i, hi⟩ : Fin n)) = 1 := by
        rw [← simple_eq_sw]; exact (permCoxeterSystem n).length_simple _
      omega
    have hs : Tw K q n (u * sw ⟨i, hi⟩) • z ∈ shortT (n := n) K q z (m + 1) :=
      Submodule.subset_span ⟨_, hlen, rfl⟩
    rw [gen_of_lt K q hi, smul_smul, σ_mul_Tw]
    split_ifs with h
    · exact hs
    · rw [add_smul, smul_assoc, smul_assoc]
      exact Submodule.add_mem _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨u, by omega, rfl⟩))
        (Submodule.smul_mem _ _ hs)
  exact this hv

omit [Invertible q] in
theorem wv_mem_shortT : ∀ ω : List ℕ, (∀ j ∈ ω, j + 1 < n + 1) →
    wv (TT K q n M) z ω ∈ shortT (n := n) K q z (ω.length + 1)
  | [], _ => Submodule.subset_span ⟨1, by rw [(permCoxeterSystem n).length_one]; exact Nat.one_pos,
      by rw [Tw_one, one_smul]; rfl⟩
  | j :: ω, h => gen_mem_shortT (by have := h j (by simp); omega)
      (wv_mem_shortT ω fun i hi => h i (by simp [hi]))

/-- **Straightening does not increase the length.** `T_u z` is a combination of the
`T_{d(s)}^* z` with `s` standard and `d(s)` at most as long as `u`. -/
theorem IsGen.Tw_smul_mem (hz : IsGen K q μ z) (u : Perm (Fin (n + 1))) :
    Tw K q n u • z ∈ Submodule.span K {v | ∃ s : Specht.Tableau μ.1, IsStandard s ∧
      (permCoxeterSystem n).length (D μ.2 s) ≤ (permCoxeterSystem n).length u ∧
      Tw K q n (D μ.2 s)⁻¹ • z = v} := by
  set A := Submodule.span K {v | ∃ s : Specht.Tableau μ.1, IsStandard s ∧
      (permCoxeterSystem n).length (D μ.2 s) ≤ (permCoxeterSystem n).length u ∧
      Tw K q n (D μ.2 s)⁻¹ • z = v} with hA
  obtain ⟨e, v, he, hv, hev, hred⟩ :=
    QOU.BraidKnot.CompositionCosetReduce.xComp_mul_Tw_reduce K q (rowComp μ.1 μ.2) u⁻¹
  obtain ⟨t, ht, rfl⟩ := exists_rowStd_of_isDistinguishedL μ he
  have hlen := length_mul_eq_add_of_isDistinguishedL he hv
  rw [← hev, (permCoxeterSystem n).length_inv] at hlen
  -- `b x_λ ∈ N` implies `b z ∈ A`
  let B : Submodule K (QOU.Hecke.IwahoriHecke K q n) := Submodule.span K {y |
      ∃ s : Specht.Tableau μ.1,
    IsStandard s ∧ (permCoxeterSystem n).length (D μ.2 s) ≤ (permCoxeterSystem n).length u ∧
      y = Tw K q n (D μ.2 s)⁻¹}
  have h1 := map_mem_of_mem_span_sup K q (starLin K q)
    (M := B.map (LinearMap.mulRight K (xComp K q (rowComp μ.1 μ.2))) ⊔ idealAbove K q μ) ?_ ?_
    (QOU.BraidKnot.MurphyLemma314.xComp_mul_Tw_mem K q μ ht)
  · obtain ⟨_, ⟨b, hb, rfl⟩, c, hc, hbc⟩ := Submodule.mem_sup.1 h1
    have h2 : (Tw K q n u - q ^ (permCoxeterSystem n).length v • b)
        * xComp K q (rowComp μ.1 μ.2) ∈ idealAbove K q μ := by
      have h3 := congrArg (hstar K q n) hred
      rw [hstar_mul, hstar_smul, hstar_Tw, inv_inv, hstar_xComp] at h3
      have h4 : hstar K q n (xComp K q (rowComp μ.1 μ.2) * Tw K q n (D μ.2 t))
          = b * xComp K q (rowComp μ.1 μ.2) + c := hbc.symm
      rw [sub_mul, h3, h4, smul_mul_assoc, smul_add, add_sub_cancel_left]
      exact Submodule.smul_mem _ _ hc
    have h5 := hz _ h2
    rw [sub_smul, sub_eq_zero, smul_assoc] at h5
    rw [h5]
    refine Submodule.smul_mem _ _ ?_
    have h6 : B ≤ A.comap (toGen (K := K) (q := q) z) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨s, h7, h8, rfl⟩
      exact Submodule.subset_span ⟨s, h7, h8, rfl⟩
    exact h6 hb
  · rintro y ⟨s, hs, hst, rfl⟩
    refine Submodule.mem_sup_left ⟨Tw K q n (D μ.2 s)⁻¹, Submodule.subset_span ⟨s, hs, ?_, rfl⟩, ?_⟩
    · have h2 := QOU.BraidKnot.DominanceIsBruhat.dominance_to_bruhatLe μ.2 hs.1 ht hst
      have h3 := QOU.Machinery.CoxeterBruhat.length_le_of_bruhatLe _ h2
      exact h3.trans (show (permCoxeterSystem n).length (D μ.2 t) ≤ _ by omega)
    · simp [starLin, hstar_mul, hstar_xComp, hstar_Tw]
  · intro y hy
    exact Submodule.mem_sup_right (hstar_mem_idealAbove K q μ hy)

end Vectors

/-! ### The Murphy basis of a cell module -/

/-- The permutation `d(s)` of a standard tableau `s`. -/
noncomputable def dS (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) :
    Perm (Fin (n + 1)) :=
  D (shape p).2 (sytToTableau (toBraidKnotSYT s))

theorem cellBasis_eq (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) :
    cellBasis K q p s = Tw K q n (dS p s)⁻¹ • cellGen K q p := by
  refine Subtype.ext ?_
  rw [cellBasis_apply, cellVec, murphyBasis_cellIndex, hstar_Tw]
  rfl

/-- The eigenvalue of the Jucys–Murphy element of place `l` at the standard tableau `s`: the quantum
integer of the content of the entry `l`. -/
noncomputable def cont (K : Type*) [CommRing K] (q : K) [Invertible q] (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) (l : ℕ) : K :=
  if h : l < n + 1 then
    qInt q (⅟q) (refContent (shape p).1 (shape p).2 ((dS p s)⁻¹ ⟨l, h⟩)) else 0

/-- **The Jucys–Murphy elements are triangular in the Murphy basis.** -/
theorem jm_cellBasis (p : Nat.Partition (n + 1))
    (s : QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape p)) {l : ℕ}
    (hl : l < n + 1) :
    LL K q n (cellModule K q p) l (cellBasis K q p s) - cont K q p s l • cellBasis K q p s
      ∈ Submodule.span K (cellBasis K q p '' {t | (permCoxeterSystem n).length (dS p t)
          < (permCoxeterSystem n).length (dS p s)}) := by
  have hA := isAffine (K := K) (q := q) (n := n) (cellModule K q p)
  have hz := isGen_cellGen (K := K) (q := q) p
  obtain ⟨ω, w1, w2, w3, w4⟩ := exists_word (K := K) (q := q) (cellGen K q p) (dS p s)⁻¹
  let c : ℕ → K := fun l => if h : l < n + 1 then
    qInt q (⅟q) (refContent (shape p).1 (shape p).2 ⟨l, h⟩) else 0
  have hc : ∀ l < n + 1, LL K q n (cellModule K q p) l (cellGen K q p) = c l • cellGen K q p :=
    fun l hl => by
      simp only [c, dif_pos hl]
      exact hz.jm_smul ⟨l, hl⟩
  have h1 := hA.x_wv hc ω w2 l hl
  have h2 : wt c ω l = cont K q p s l := by
    have := w4 c ⟨l, hl⟩
    simp only [c, cont, dif_pos hl] at this ⊢
    rw [this, dif_pos (Fin.is_lt _)]
  rw [w3, h2, ← cellBasis_eq, w1, (permCoxeterSystem n).length_inv] at h1
  refine (Submodule.span_le.2 ?_ : short (n + 1) (TT K q n (cellModule K q p)) (cellGen K q p)
    ((permCoxeterSystem n).length (dS p s)) ≤ _) h1
  rintro _ ⟨ω', h3, h4, rfl⟩
  have h5 := wv_mem_shortT (K := K) (q := q) (z := cellGen K q p) ω' h4
  refine (Submodule.span_le.2 ?_ : shortT (n := n) K q (cellGen K q p) (ω'.length + 1) ≤ _) h5
  rintro _ ⟨u, h6, rfl⟩
  refine (Submodule.span_mono ?_) (hz.Tw_smul_mem u)
  rintro _ ⟨t, ht, h7, rfl⟩
  have e : sytToTableau (toBraidKnotSYT (sytEquiv (QOU.Mathlib.partitionShape p)
      (tableauToSYT t ht))) = t := by
    have e1 : toBraidKnotSYT (sytEquiv (QOU.Mathlib.partitionShape p) (tableauToSYT t ht))
        = tableauToSYT t ht := (sytEquiv _).symm_apply_apply _
    rw [e1, QOU.BraidKnot.MurphyBasis.sytToTableau_tableauToSYT]
  refine ⟨sytEquiv _ (tableauToSYT t ht), ?_, ?_⟩
  · show (permCoxeterSystem n).length (dS p _) < (permCoxeterSystem n).length (dS p s)
    rw [dS, e]; omega
  · rw [cellBasis_eq, dS, e]

/-! ### Multiplicities -/

section Mult

variable [DecidableEq K] {S : Finset K} {N : ℕ}

/-- The Jucys–Murphy elements act on `S^λ` with eigenvalues the contents of `λ`. -/
theorem good_cellModule (p : Nat.Partition (n + 1)) (hS : ∀ s, ∀ l < n + 1, cont K q p s l ∈ S)
    (hN : ∀ s, (permCoxeterSystem n).length (dS p s) < N) :
    Good S N (LL K q n (cellModule K q p)) (n + 1) where
  comm i hi j hj := LinearMap.ext ((isAffine (cellModule K q p)).xx i hi j hj)
  ann l hl := ann_triangular (cellBasis K q p) (fun s => (permCoxeterSystem n).length (dS p s))
    (fun s => cont K q p s l) (fun s => jm_cellBasis p s hl) (fun s => hS s l hl) hN

/-- **The multiplicity of a word in `S^λ` is the number of standard tableaux with this content
word**, times the length of the ring, which is `1` over a field. The contents have to lie in a set
whose elements differ by units. -/
theorem chS_cellModule [IsNoetherianRing K] [IsArtinianRing K] [Separated S]
    (p : Nat.Partition (n + 1)) (hS : ∀ s, ∀ l < n + 1, cont K q p s l ∈ S)
    (h : Good S N (LL K q n (cellModule K q p)) (n + 1)) (w : ℕ → K) :
    chS S N (LL K q n (cellModule K q p)) (n + 1) w ⊤
      = (Finset.univ.filter fun s => ∀ l < n + 1, cont K q p s l = w l).card
        * len (⊤ : Submodule K K) :=
  chS_triangular h (cellBasis K q p) (fun s => (permCoxeterSystem n).length (dS p s))
    (cont K q p) hS (fun s _ hl => jm_cellBasis p s hl) w

end Mult

end QOU.BraidKnot.MurphyContents
