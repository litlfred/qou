import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.QuantumGLAction

/-!
# Kohno, Theorem 1.2.8, the `U_q` clause in type A, proved for every `d` and `N`

`KohnoUqTypeA d N`: Kohno's `T_{j,j+1}(q)`, `q = s²`, commutes with the multi-diagonal action
`Δ^{(n)}(e_i)`, `Δ^{(n)}(f_i)`, `Δ^{(n)}(q^{h_i/2})` of `U_q(sl_d)` on `(ℂ^d)^{⊗(N+1)}`, for
Kohno's coproduct `Δ(X) = X ⊗ q^{−h/2} + q^{h/2} ⊗ X`.

## The proof

1. **Reverse the order of `Fin d`.** `T(q) = q · Ř^{rev}(q⁻¹)` (`kohnoT_eq_rCheckN`), so
   conjugating everything by the reversal `a ↦ rev ∘ a` of the sites' basis turns `T` into the
   corpus's Jimbo matrix `Ř(q⁻¹)` at the same two sites (`embedPair_submatrix`,
   `commute_submatrix_iff`). The reversal sends `e_i = E_{i,i+1}` to the raising unit
   `E_{j',i'}`, `f_i` to the lowering unit `E_{i',j'}`, with `i' = rev(i+1)`, `j' = rev i = i'+1`.
2. **Change the coproduct.** With `K = diag(c)`, `K⁻¹ = diag(c⁻¹)` diagonal,
   `Δ_K^{(n)}(X) = K^{⊗n} · Δ_w^{(n)}(K⁻¹X)` for the corpus coproduct
   `Δ_w(Y) = Y ⊗ w + 1 ⊗ Y` with tail weight `w = c⁻²` (`multiDiag_eq_cartan_mul_siteOp`). After
   the reversal `w` is exactly the corpus weight `kap q⁻¹ q i' j'`.
3. **Apply the corpus.** `Ř` commutes with every product-weight diagonal
   (`QuantumGL.embedPair_commute_cartan`) and with `Δ_w^{(n)}` of the two matrix units
   (`QuantumGL.embedPair_commute_siteOp` from the two-site facts
   `rCheckN_commute_wDiag2`, `rCheckN_commute_delta2_single`).

Nothing analytic enters: the statement is a matrix identity over `ℂ` for every `s ≠ 0`.

Cited result proved: kohno1987-aif#theorem:1.2.8 (the `U_q` clause, type A).
-/

namespace QOU.Mass.KohnoThm128

open Matrix
open QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl.QuantumGL (cartan siteOp siteTerm delta2 kap)

variable {d : ℕ}

/-! ## Reversal of the basis on every site -/

/-- `a ↦ rev ∘ a`, the reversal of `Fin d` on every site. -/
def revAll (n : ℕ) : (Fin n → Fin d) ≃ (Fin n → Fin d) :=
  Equiv.arrowCongr (Equiv.refl _) Fin.revPerm

@[simp] theorem revAll_apply {n : ℕ} (a : Fin n → Fin d) (k : Fin n) :
    revAll n a k = Fin.rev (a k) := rfl

@[simp] theorem revAll_symm_apply {n : ℕ} (a : Fin n → Fin d) (k : Fin n) :
    (revAll n).symm a k = Fin.rev (a k) := rfl

theorem embedPair_submatrix {n : ℕ} (i j : Fin n) (M : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    embedPair i j (M.submatrix rev2 rev2) = (embedPair i j M).submatrix (revAll n) (revAll n) := by
  ext a b
  simp only [embedPair_apply, submatrix_apply, revAll_apply, rev2, Equiv.prodCongr_apply,
    Prod.map, Fin.revPerm_apply, Fin.rev_inj]

theorem commute_submatrix_iff {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι ≃ ι)
    (A B : Matrix ι ι ℂ) :
    Commute (A.submatrix e e) B ↔ Commute A (B.submatrix e.symm e.symm) := by
  have hB : B = (B.submatrix e.symm e.symm).submatrix e e := by
    ext x y; simp
  constructor
  · intro h
    simp only [Commute, SemiconjBy] at h ⊢
    set B' := B.submatrix e.symm e.symm
    have h2 : (A * B').submatrix e e = (B' * A).submatrix e e := by
      rw [← submatrix_mul_equiv A B' (⇑e) e (⇑e), ← submatrix_mul_equiv B' A (⇑e) e (⇑e), ← hB]
      exact h
    ext x y
    simpa using congrFun (congrFun h2 (e.symm x)) (e.symm y)
  · intro h
    simp only [Commute, SemiconjBy] at h ⊢
    rw [hB, submatrix_mul_equiv, submatrix_mul_equiv, h]

theorem siteProd_submatrix {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    (siteProd A).submatrix (revAll n).symm (revAll n).symm =
      siteProd fun k => (A k).submatrix Fin.rev Fin.rev := by
  ext a b; simp [siteProd]

theorem multiDiag_submatrix {n : ℕ} (K Ki X : Matrix (Fin d) (Fin d) ℂ) :
    (multiDiag (n := n) K Ki X).submatrix (revAll n).symm (revAll n).symm =
      multiDiag (K.submatrix Fin.rev Fin.rev) (Ki.submatrix Fin.rev Fin.rev)
        (X.submatrix Fin.rev Fin.rev) := by
  unfold multiDiag
  rw [show ∀ (F : Fin n → Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ),
      (∑ k, F k).submatrix (revAll n).symm (revAll n).symm
        = ∑ k, (F k).submatrix (revAll n).symm (revAll n).symm from fun F => by
      ext a b; simp [Matrix.sum_apply]]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [siteProd_submatrix]
  congr 1; funext l; split_ifs <;> rfl

/-! ## Kohno's coproduct is a Cartan twist of the corpus coproduct -/

theorem prod_Ioi_eq {n : ℕ} (k : Fin n) (f : Fin n → ℂ) :
    ∏ m ∈ Finset.Ioi k, f m = ∏ m, if k < m then f m else 1 := by
  rw [← Finset.prod_filter]; congr 1; ext m; simp

/-- **`Δ_K^{(n)}(X) = K^{⊗n} · Δ_w^{(n)}(Y)`** for `K = diag c`, `K⁻¹ = diag ci` with
`c · ci = 1`, `X = diag(c) · Y` and `w = ci²`. -/
theorem multiDiag_eq_cartan_mul_siteOp {n : ℕ} (c ci : Fin d → ℂ) (hc : ∀ x, c x * ci x = 1)
    (X Y : Matrix (Fin d) (Fin d) ℂ) (hX : ∀ x y, X x y = c x * Y x y) :
    multiDiag (n := n) (diagonal c) (diagonal ci) X =
      cartan c * siteOp Y (fun x => ci x * ci x) := by
  unfold multiDiag siteOp
  rw [Matrix.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ext a b
  rw [cartan, Matrix.diagonal_mul]
  simp only [siteProd, of_apply, siteTerm]
  by_cases H : ∀ m, m ≠ k → a m = b m
  · rw [if_pos H, prod_Ioi_eq,
      show Y (a k) (b k) = ∏ m : Fin n, (if m = k then Y (a k) (b k) else 1) by
        rw [Finset.prod_ite_eq']; simp]
    rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun m _ => ?_
    rcases lt_trichotomy m k with h | rfl | h
    · rw [if_pos h, ← H m h.ne, diagonal_apply_eq, if_neg (not_lt.mpr h.le), if_neg h.ne]
      ring
    · simp [hX]
    · rw [if_neg (not_lt.mpr h.le), if_neg h.ne', ← H m h.ne', diagonal_apply_eq, if_pos h,
        if_neg h.ne']
      linear_combination -(ci (a m)) * hc (a m)
  · push_neg at H
    obtain ⟨m, hmk, hm⟩ := H
    rw [if_neg (by push_neg; exact ⟨m, hmk, hm⟩), mul_zero]
    refine Finset.prod_eq_zero (Finset.mem_univ m) ?_
    rcases lt_or_gt_of_ne hmk with h | h
    · rw [if_pos h, diagonal_apply_ne _ hm]
    · rw [if_neg (not_lt.mpr h.le), if_neg hmk, diagonal_apply_ne _ hm]

theorem siteProd_const_diagonal {n : ℕ} (c : Fin d → ℂ) :
    siteProd (n := n) (fun _ => diagonal c) = cartan c := by
  ext a b
  simp only [siteProd, of_apply, cartan, diagonal_apply]
  by_cases h : a = b
  · subst h; simp
  · rw [if_neg h]
    obtain ⟨m, hm⟩ : ∃ m, a m ≠ b m := by by_contra hc; push_neg at hc; exact h (funext hc)
    exact Finset.prod_eq_zero (Finset.mem_univ m) (if_neg hm)

theorem siteOp_smul {n : ℕ} (r : ℂ) (Y : Matrix (Fin d) (Fin d) ℂ) (w : Fin d → ℂ) :
    siteOp (n := n) (r • Y) w = r • siteOp Y w := by
  unfold siteOp
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ext a b
  simp only [siteTerm, of_apply, smul_apply, smul_eq_mul]
  split_ifs <;> ring

theorem delta2_smul (r : ℂ) (Y : Matrix (Fin d) (Fin d) ℂ) (w : Fin d → ℂ) :
    delta2 (r • Y) w = r • delta2 Y w := by
  ext x y; simp only [delta2, of_apply, smul_apply, smul_eq_mul]; ring

/-! ## The theorem -/

set_option maxHeartbeats 1000000 in
/-- **Kohno, Thm 1.2.8, `U_q` clause, type A, for every `d` and `N`.** -/
theorem kohnoUqTypeA (d N : ℕ) : KohnoUqTypeA d N := by
  intro s hs i hi j
  -- the reversed Chevalley pair `i' < j' = i' + 1`
  set i1 : Fin d := ⟨i + 1, hi⟩ with hi1
  set i' : Fin d := Fin.rev i1
  set j' : Fin d := Fin.rev i
  have hj' : (j' : ℕ) = i' + 1 := by simp only [i', j', Fin.val_rev, hi1]; omega
  have hji : j' ≠ i' := fun h => by rw [h] at hj'; omega
  have hsite : ((j.succ : Fin (N + 1)) : ℕ) = (j.castSucc : Fin (N + 1)) + 1 := by simp
  have hsne : (j.castSucc : Fin (N + 1)) ≠ j.succ := Fin.castSucc_lt_succ j |>.ne
  have hq2 : s ^ 2 ≠ 0 := pow_ne_zero 2 hs
  have hqqi : (s ^ 2)⁻¹ * s ^ 2 = 1 := inv_mul_cancel₀ hq2
  -- the reversed weights
  set c : Fin d → ℂ := fun x => if Fin.rev x = i then s else if ((Fin.rev x : Fin d) : ℕ) = i + 1
    then s⁻¹ else 1 with hcdef
  set ci : Fin d → ℂ := fun x => if Fin.rev x = i then s⁻¹ else if ((Fin.rev x : Fin d) : ℕ) = i + 1
    then s⁻¹⁻¹ else 1 with hcidef
  have hrevi : ∀ x : Fin d, (Fin.rev x = i ↔ x = j') := fun x => by
    simp only [j']; exact ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩
  have hrevi1 : ∀ x : Fin d, (((Fin.rev x : Fin d) : ℕ) = i + 1 ↔ x = i') := fun x => by
    constructor
    · intro h; simp only [i']; rw [← Fin.rev_rev x]; congr 1; exact Fin.ext h
    · intro h; rw [h]; simp [i', hi1]
  have hrevi1' : ∀ x : Fin d, (Fin.rev x = i1 ↔ x = i') := fun x => by
    simp only [i']; exact ⟨fun h => by rw [← h, Fin.rev_rev], fun h => by rw [h, Fin.rev_rev]⟩
  have hii1 : i1 ≠ i := fun h => by have := congrArg Fin.val h; simp [hi1] at this
  have cj : c j' = s := by simp only [hcdef, j', Fin.rev_rev, if_true]
  have ci' : c i' = s⁻¹ := by
    simp only [hcdef, i', Fin.rev_rev, hi1, if_true]
    rw [if_neg]; intro h; have := congrArg Fin.val h; simp at this
  have hc : ∀ x, c x * ci x = 1 := fun x => by
    simp only [hcdef, hcidef]; split_ifs <;> field_simp
  have hw : (fun x => ci x * ci x) = kap (s ^ 2)⁻¹ (s ^ 2) i' j' := by
    funext x
    simp only [hcidef, kap]
    by_cases h1 : x = j'
    · rw [if_pos ((hrevi x).mpr h1), if_pos h1]; field_simp
    · rw [if_neg (fun h => h1 ((hrevi x).mp h)), if_neg h1]
      by_cases h2 : x = i'
      · rw [if_pos ((hrevi1 x).mpr h2), if_pos h2]; simp [inv_inv]; ring
      · rw [if_neg (fun h => h2 ((hrevi1 x).mp h)), if_neg h2]; ring
  have hK : (cartanK s i hi).submatrix Fin.rev Fin.rev = diagonal c := by
    ext x y; simp only [cartanK, submatrix_apply, diagonal_apply, Fin.rev_inj, hcdef]
  have hKi : (cartanK s⁻¹ i hi).submatrix Fin.rev Fin.rev = diagonal ci := by
    ext x y; simp only [cartanK, submatrix_apply, diagonal_apply, Fin.rev_inj, hcidef]
  -- `T` is `s²` times the reversed `Ř(q⁻¹)`
  set E := embedPair (n := N + 1) j.castSucc j.succ (rCheckN (d := d) (s ^ 2)⁻¹ (s ^ 2))
  have hT : embedPair (n := N + 1) j.castSucc j.succ (kohnoT (d := d) (s ^ 2)) =
      (s ^ 2) • E.submatrix (revAll (N + 1)) (revAll (N + 1)) := by
    rw [kohnoT_eq_rCheckN hq2, embedPair_smul, embedPair_submatrix]
  have key : ∀ B : Matrix (Fin (N + 1) → Fin d) (Fin (N + 1) → Fin d) ℂ,
      Commute E (B.submatrix (revAll (N + 1)).symm (revAll (N + 1)).symm) →
      Commute (embedPair (n := N + 1) j.castSucc j.succ (kohnoT (d := d) (s ^ 2))) B := by
    intro B h
    rw [hT]; exact ((commute_submatrix_iff _ _ _).mpr h).smul_left _
  have hcart : Commute E (cartan (n := N + 1) c) :=
    QOU.SchurWeyl.QuantumGL.embedPair_commute_cartan _ _ c hsne
  have hWd := QOU.SchurWeyl.QuantumGL.rCheckN_commute_wDiag2 (d := d) ((s ^ 2)⁻¹) (s ^ 2)
    (kap (s ^ 2)⁻¹ (s ^ 2) i' j')
  have hsiteOp : ∀ (r cc : Fin d), ((r = j' ∧ cc = i') ∨ (r = i' ∧ cc = j')) →
      Commute E (siteOp (n := N + 1) (Matrix.single r cc (1 : ℂ)) (kap (s ^ 2)⁻¹ (s ^ 2) i' j')) :=
    fun r cc hrc => QOU.SchurWeyl.QuantumGL.embedPair_commute_siteOp _ _ _ _ hsite hWd
      (QOU.SchurWeyl.QuantumGL.rCheckN_commute_delta2_single _ _ hqqi hj' hrc)
  refine ⟨key _ ?_, key _ ?_, key _ ?_⟩
  · -- `e_i = E_{i,i+1}` ↦ `E_{j',i'}`, `K⁻¹ E = s⁻¹ E`
    rw [multiDiag_submatrix, hK, hKi,
      multiDiag_eq_cartan_mul_siteOp c ci hc _ (s⁻¹ • Matrix.single j' i' (1 : ℂ)) ?_, hw,
      siteOp_smul]
    · exact hcart.mul_right ((hsiteOp j' i' (Or.inl ⟨rfl, rfl⟩)).smul_right _)
    · intro x y
      simp only [submatrix_apply, smul_apply, smul_eq_mul, QOU.SchurWeyl.QuantumGL.single_apply',
        hrevi x, hrevi1' y]
      split_ifs with h
      · obtain ⟨rfl, rfl⟩ := h; rw [cj]; field_simp
      · ring
  · -- `f_i = E_{i+1,i}` ↦ `E_{i',j'}`, `K⁻¹ F = s F`
    rw [multiDiag_submatrix, hK, hKi,
      multiDiag_eq_cartan_mul_siteOp c ci hc _ (s • Matrix.single i' j' (1 : ℂ)) ?_, hw,
      siteOp_smul]
    · exact hcart.mul_right ((hsiteOp i' j' (Or.inr ⟨rfl, rfl⟩)).smul_right _)
    · intro x y
      simp only [submatrix_apply, smul_apply, smul_eq_mul, QOU.SchurWeyl.QuantumGL.single_apply',
        hrevi y, hrevi1' x]
      split_ifs with h
      · obtain ⟨rfl, rfl⟩ := h; rw [ci']; field_simp
      · ring
  · rw [siteProd_submatrix]
    simp only [hK]
    rw [siteProd_const_diagonal]
    exact hcart

end QOU.Mass.KohnoThm128
