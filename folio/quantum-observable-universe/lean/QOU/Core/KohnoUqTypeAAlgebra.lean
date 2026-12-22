import BraidKnotOctonion.QuantumGLAction

/-!
# Kohno, Theorem 1.2.8, the `U_q` clause in type A: the algebra, over a commutative ring

Split from the transcendental module `QOU.Transcendental.MassTheory.KohnoThm128.KohnoUqTypeAProof`
(per-theorem strangler): everything here is algebraic and holds over any commutative ring `R`
with `s` a unit (`s * t = 1`). The transcendental module only reads it at `R = ℂ`.

Kohno's operator is `T(q) = q · Ř^{rev}(q⁻¹)`, `q = s²` (`kohnoT_eq_rCheckN`), with `Ř` the
corpus's Jimbo matrix and `rev` the reversal of `Fin d`. Kohno's coproduct is
`Δ(X) = X ⊗ K⁻¹ + K ⊗ X`, `K = q^{h_i/2} = diag(s at i, t at i+1, 1 elsewhere)`.

## The proof

1. **Reverse the order of `Fin d`** on every site (`revAllR`). This conjugates `T` at sites
   `j, j+1` into `q · Ř(q⁻¹)` at the same sites (`embedPair_submatrixR`,
   `commute_submatrix_iffR`), and the multi-diagonal action into the same action of the
   reversed generators (`multiDiagR_submatrix`): `e_i = E_{i,i+1}` becomes the raising unit
   `E_{j',i'}`, `f_i` the lowering unit `E_{i',j'}`, with `i' = rev(i+1)` and `j' = rev i = i'+1`.
2. **Change the coproduct.** For diagonal `K = diag c`, `K⁻¹ = diag ci`,
   `Δ_K^{(n)}(X) = K^{⊗n} · Δ_w^{(n)}(K⁻¹ X)`, with the corpus coproduct
   `Δ_w(Y) = Y ⊗ w + 1 ⊗ Y` and `w = ci²` (`multiDiagR_eq_cartan_mul_siteOp`). After the
   reversal, `w` is exactly the corpus weight `kap t² s² i' j'`.
3. **Apply the corpus.** `Ř` commutes with every product-weight diagonal
   (`QuantumGL.embedPair_commute_cartan`) and with `Δ_w^{(n)}` of both matrix units
   (`QuantumGL.embedPair_commute_siteOp`, from `rCheckN_commute_wDiag2` and
   `rCheckN_commute_delta2_single`).

The statements index entries and reverse a basis, so they stay coordinate (`Matrix`)
statements (skill matrix-to-end, case 3).
-/

namespace QOU.Mass.KohnoThm128

open Matrix
open QOU.IwahoriHecke.TensorEmbedGL
open QOU.SchurWeyl.QuantumGL (cartan siteOp siteTerm kap)

variable {R : Type*} [CommRing R] {d : ℕ}

/-! ## Generic forms of the objects of `KohnoUqTypeA` -/

/-- Reversal of `Fin d` on both tensor factors. -/
def rev2R : Fin d × Fin d ≃ Fin d × Fin d := Equiv.prodCongr Fin.revPerm Fin.revPerm

/-- `A_0 ⊗ ⋯ ⊗ A_{n−1}` on `(R^d)^{⊗n}`. -/
def siteProdR {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) R) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) R :=
  Matrix.of fun a b => ∏ k, A k (a k) (b k)

/-- Kohno's multi-diagonal map `Δ^{(n)}(X) = Σ_k K^{⊗ k} ⊗ X ⊗ (K⁻¹)^{⊗(n−k−1)}`. -/
def multiDiagR {n : ℕ} (K Kinv X : Matrix (Fin d) (Fin d) R) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) R :=
  ∑ k : Fin n, siteProdR fun l => if l < k then K else if l = k then X else Kinv

/-- `diag(a at i, b at i+1, 1 elsewhere)`; Kohno's `q^{h_i/2}` is `a = s`, `b = s⁻¹`. -/
def cartanKR (a b : R) (i : Fin d) : Matrix (Fin d) (Fin d) R :=
  Matrix.diagonal fun x => if x = i then a else if (x : ℕ) = i + 1 then b else 1

/-! ## Reversal of the basis on every site -/

/-- `a ↦ rev ∘ a`. -/
def revAllR (n : ℕ) : (Fin n → Fin d) ≃ (Fin n → Fin d) :=
  Equiv.arrowCongr (Equiv.refl _) Fin.revPerm

@[simp] theorem revAllR_apply {n : ℕ} (a : Fin n → Fin d) (k : Fin n) :
    revAllR n a k = Fin.rev (a k) := rfl

@[simp] theorem revAllR_symm_apply {n : ℕ} (a : Fin n → Fin d) (k : Fin n) :
    (revAllR n).symm a k = Fin.rev (a k) := rfl

theorem embedPair_submatrixR {n : ℕ} (i j : Fin n) (M : Matrix (Fin d × Fin d) (Fin d × Fin d) R) :
    embedPair i j (M.submatrix rev2R rev2R) =
      (embedPair i j M).submatrix (revAllR n) (revAllR n) := by
  ext a b
  simp only [embedPair_apply, submatrix_apply, revAllR_apply, rev2R, Equiv.prodCongr_apply,
    Prod.map, Fin.revPerm_apply, Fin.rev_inj]

theorem commute_submatrix_iffR {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι ≃ ι)
    (A B : Matrix ι ι R) :
    Commute (A.submatrix e e) B ↔ Commute A (B.submatrix e.symm e.symm) := by
  have hB : B = (B.submatrix e.symm e.symm).submatrix e e := by ext x y; simp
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

theorem siteProdR_submatrix {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) R) :
    (siteProdR A).submatrix (revAllR n).symm (revAllR n).symm =
      siteProdR fun k => (A k).submatrix Fin.rev Fin.rev := by
  ext a b; simp [siteProdR]

theorem multiDiagR_submatrix {n : ℕ} (K Ki X : Matrix (Fin d) (Fin d) R) :
    (multiDiagR (n := n) K Ki X).submatrix (revAllR n).symm (revAllR n).symm =
      multiDiagR (K.submatrix Fin.rev Fin.rev) (Ki.submatrix Fin.rev Fin.rev)
        (X.submatrix Fin.rev Fin.rev) := by
  unfold multiDiagR
  rw [show ∀ (F : Fin n → Matrix (Fin n → Fin d) (Fin n → Fin d) R),
      (∑ k, F k).submatrix (revAllR n).symm (revAllR n).symm
        = ∑ k, (F k).submatrix (revAllR n).symm (revAllR n).symm from fun F => by
      ext a b; simp [Matrix.sum_apply]]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [siteProdR_submatrix]
  congr 1; funext l; split_ifs <;> rfl

/-! ## Kohno's coproduct is a Cartan twist of the corpus coproduct -/

theorem prod_Ioi_eqR {n : ℕ} (k : Fin n) (f : Fin n → R) :
    ∏ m ∈ Finset.Ioi k, f m = ∏ m, if k < m then f m else 1 := by
  rw [← Finset.prod_filter]; congr 1; ext m; simp

/-- **`Δ_K^{(n)}(X) = K^{⊗n} · Δ_w^{(n)}(Y)`** for `K = diag c`, `K⁻¹ = diag ci` with
`c · ci = 1`, `X = diag(c) · Y` and `w = ci²`. -/
theorem multiDiagR_eq_cartan_mul_siteOp {n : ℕ} (c ci : Fin d → R) (hc : ∀ x, c x * ci x = 1)
    (X Y : Matrix (Fin d) (Fin d) R) (hX : ∀ x y, X x y = c x * Y x y) :
    multiDiagR (n := n) (diagonal c) (diagonal ci) X =
      cartan c * siteOp Y (fun x => ci x * ci x) := by
  unfold multiDiagR siteOp
  rw [Matrix.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ext a b
  rw [cartan, Matrix.diagonal_mul]
  simp only [siteProdR, of_apply, siteTerm]
  by_cases H : ∀ m, m ≠ k → a m = b m
  · rw [if_pos H, prod_Ioi_eqR,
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

theorem siteProdR_const_diagonal {n : ℕ} (c : Fin d → R) :
    siteProdR (n := n) (fun _ => diagonal c) = cartan c := by
  ext a b
  simp only [siteProdR, of_apply, cartan, diagonal_apply]
  by_cases h : a = b
  · subst h; simp
  · rw [if_neg h]
    obtain ⟨m, hm⟩ : ∃ m, a m ≠ b m := by by_contra hc; push_neg at hc; exact h (funext hc)
    exact Finset.prod_eq_zero (Finset.mem_univ m) (if_neg hm)

theorem siteOp_smulR {n : ℕ} (r : R) (Y : Matrix (Fin d) (Fin d) R) (w : Fin d → R) :
    siteOp (n := n) (r • Y) w = r • siteOp Y w := by
  unfold siteOp
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ext a b
  simp only [siteTerm, of_apply, smul_apply, smul_eq_mul]
  split_ifs <;> ring

/-! ## The theorem over a commutative ring -/

set_option maxHeartbeats 1000000 in
/-- **Kohno, Thm 1.2.8, `U_q` clause, type A, over a commutative ring.** For `s * t = 1`, the
operator `s² · Ř^{rev}(t², s²)` at sites `j, j+1` of `(R^d)^{⊗(N+1)}` commutes with Kohno's
`Δ^{(n)}(e_i)`, `Δ^{(n)}(f_i)` and `K^{⊗n}`, `K = diag(s at i, t at i+1)`. -/
theorem kohnoUq_commute (N : ℕ) (s t : R) (hst : s * t = 1) (i : Fin d) (hi : (i : ℕ) + 1 < d)
    (j : Fin N) :
    let T := embedPair (n := N + 1) j.castSucc j.succ
      ((s ^ 2) • (rCheckN (d := d) (t ^ 2) (s ^ 2)).submatrix rev2R rev2R)
    let K := cartanKR s t i
    let Ki := cartanKR t s i
    let i1 : Fin d := ⟨i + 1, hi⟩
    Commute T (multiDiagR K Ki (Matrix.single i i1 1)) ∧
      Commute T (multiDiagR K Ki (Matrix.single i1 i 1)) ∧
      Commute T (siteProdR fun _ => K) := by
  intro T K Ki i1
  set i' : Fin d := Fin.rev i1
  set j' : Fin d := Fin.rev i
  have hi1 : i1 = ⟨i + 1, hi⟩ := rfl
  have hj' : (j' : ℕ) = i' + 1 := by simp only [i', j', Fin.val_rev, hi1]; omega
  have hji : j' ≠ i' := fun h => by rw [h] at hj'; omega
  have hsite : ((j.succ : Fin (N + 1)) : ℕ) = (j.castSucc : Fin (N + 1)) + 1 := by simp
  have hsne : (j.castSucc : Fin (N + 1)) ≠ j.succ := (Fin.castSucc_lt_succ j).ne
  have hqqi : t ^ 2 * s ^ 2 = 1 := by rw [← mul_pow, mul_comm, hst, one_pow]
  have hii1 : i1 ≠ i := fun h => by have := congrArg Fin.val h; simp [hi1] at this
  have hrevi : ∀ x : Fin d, (Fin.rev x = i ↔ x = j') := fun x =>
    ⟨fun h => by rw [show j' = Fin.rev i from rfl, ← h, Fin.rev_rev],
      fun h => by rw [h, show j' = Fin.rev i from rfl, Fin.rev_rev]⟩
  have hrevi1 : ∀ x : Fin d, (Fin.rev x = i1 ↔ x = i') := fun x =>
    ⟨fun h => by rw [show i' = Fin.rev i1 from rfl, ← h, Fin.rev_rev],
      fun h => by rw [h, show i' = Fin.rev i1 from rfl, Fin.rev_rev]⟩
  have hval : ∀ x : Fin d, ((x : ℕ) = i + 1 ↔ x = i1) := fun x =>
    ⟨fun h => Fin.ext h, fun h => by rw [h]⟩
  -- the reversed weights
  set c : Fin d → R := fun x => if x = j' then s else if x = i' then t else 1 with hcdef
  set ci : Fin d → R := fun x => if x = j' then t else if x = i' then s else 1 with hcidef
  have hc : ∀ x, c x * ci x = 1 := fun x => by
    simp only [hcdef, hcidef]; split_ifs
    · exact hst
    · rw [mul_comm]; exact hst
    · ring
  have hw : (fun x => ci x * ci x) = kap (t ^ 2) (s ^ 2) i' j' := by
    funext x; simp only [hcidef, kap]; split_ifs <;> first | ring | (exfalso; tauto)
  have hrevK : ∀ a b : R, (cartanKR a b i).submatrix Fin.rev Fin.rev =
      diagonal fun x => if x = j' then a else if x = i' then b else 1 := fun a b => by
    ext x y
    simp only [cartanKR, submatrix_apply, diagonal_apply, Fin.rev_inj, hrevi, hval, hrevi1]
  have hK : K.submatrix Fin.rev Fin.rev = diagonal c := hrevK s t
  have hKi : Ki.submatrix Fin.rev Fin.rev = diagonal ci := hrevK t s
  set E := embedPair (n := N + 1) j.castSucc j.succ (rCheckN (d := d) (t ^ 2) (s ^ 2))
  have key : ∀ B : Matrix (Fin (N + 1) → Fin d) (Fin (N + 1) → Fin d) R,
      Commute E (B.submatrix (revAllR (N + 1)).symm (revAllR (N + 1)).symm) → Commute T B := by
    intro B h
    have hT : T = (s ^ 2) • E.submatrix (revAllR (N + 1)) (revAllR (N + 1)) := by
      simp only [T, E, embedPair_smul, embedPair_submatrixR]
    rw [hT]; exact ((commute_submatrix_iffR _ _ _).mpr h).smul_left _
  have hcart : Commute E (cartan (n := N + 1) c) :=
    QOU.SchurWeyl.QuantumGL.embedPair_commute_cartan _ _ c hsne
  have hWd := QOU.SchurWeyl.QuantumGL.rCheckN_commute_wDiag2 (d := d) (t ^ 2) (s ^ 2)
    (kap (t ^ 2) (s ^ 2) i' j')
  have hsiteOp : ∀ (r cc : Fin d), ((r = j' ∧ cc = i') ∨ (r = i' ∧ cc = j')) →
      Commute E (siteOp (n := N + 1) (Matrix.single r cc (1 : R)) (kap (t ^ 2) (s ^ 2) i' j')) :=
    fun r cc hrc => QOU.SchurWeyl.QuantumGL.embedPair_commute_siteOp _ _ _ _ hsite hWd
      (QOU.SchurWeyl.QuantumGL.rCheckN_commute_delta2_single _ _ hqqi hj' hrc)
  refine ⟨key _ ?_, key _ ?_, key _ ?_⟩
  · -- `e_i = E_{i,i+1}` ↦ `E_{j',i'}`, and `K⁻¹ E = t E`
    rw [multiDiagR_submatrix, hK, hKi,
      multiDiagR_eq_cartan_mul_siteOp c ci hc _ (t • Matrix.single j' i' (1 : R)) ?_, hw,
      siteOp_smulR]
    · exact hcart.mul_right ((hsiteOp j' i' (Or.inl ⟨rfl, rfl⟩)).smul_right _)
    · intro x y
      simp only [submatrix_apply, smul_apply, smul_eq_mul, QOU.SchurWeyl.QuantumGL.single_apply',
        hrevi x, hrevi1 y]
      split_ifs with h
      · obtain ⟨rfl, rfl⟩ := h; simp only [hcdef, if_true]; linear_combination -hst
      · ring
  · -- `f_i = E_{i+1,i}` ↦ `E_{i',j'}`, and `K⁻¹ F = s F`
    rw [multiDiagR_submatrix, hK, hKi,
      multiDiagR_eq_cartan_mul_siteOp c ci hc _ (s • Matrix.single i' j' (1 : R)) ?_, hw,
      siteOp_smulR]
    · exact hcart.mul_right ((hsiteOp i' j' (Or.inr ⟨rfl, rfl⟩)).smul_right _)
    · intro x y
      simp only [submatrix_apply, smul_apply, smul_eq_mul, QOU.SchurWeyl.QuantumGL.single_apply',
        hrevi y, hrevi1 x]
      split_ifs with h
      · obtain ⟨rfl, rfl⟩ := h
        simp only [hcdef, if_neg hji.symm, if_true]; linear_combination -hst
      · ring
  · rw [siteProdR_submatrix]
    simp only [hK]
    rw [siteProdR_const_diagonal]
    exact hcart

end QOU.Mass.KohnoThm128
