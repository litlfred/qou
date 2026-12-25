/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLAction
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# Kohno's `T(q)` commutes with the `U_q(sl_d)` action (Kohno 1987, Thm 1.2.8, `U_q` clause)

Ring-first algebra behind `QOU.Mass.KohnoThm128.KohnoUqTypeA`. Over any commutative ring with
`s · si = 1`, `q = s²`:

* `kohnoTR q` is Kohno's (1.2.9),
  `Σ_α E_αα ⊗ E_αα + q Σ_{α≠β} E_αβ ⊗ E_βα + (1 − q²) Σ_{α>β} E_αα ⊗ E_ββ`.
* `kohnoTR_eq` — `T(q) = q · Ř^{rev}(q⁻¹)`: Jimbo's `Ř` of `TensorEmbeddingGL` with the order of
  `Fin d` reversed on both factors.
* `commute_kron_diag`, `commute_coproduct` — on `V ⊗ V`, `T(q)` commutes with `K ⊗ K` for every
  diagonal `K` and with Kohno's coproduct `Δ(X) = X ⊗ K⁻¹ + K ⊗ X` of `X = E_{i,i+1}`,
  `E_{i+1,i}`, `K = q^{h_i/2}`. Both are read off, through the reversal, from the corpus facts
  `rCheckN_commute_wDiag2` and `rCheckN_commute_delta2_single`: the reversal exchanges `E_i` and
  `F_i`, and `Δ(X) = (K ⊗ K) · K⁻¹(r) · (X ⊗ K⁻² + 1 ⊗ X)` is the corpus coproduct up to the
  factor `K ⊗ K`.
* `embedPair_commute_multiDiag`, `embedPair_commute_siteProd` — on `V^{⊗n}`, `T(q)` at an
  adjacent pair commutes with Kohno's multi-diagonal `Δ⁽ⁿ⁾(X)` and with `K^{⊗n}`: every term of
  `Δ⁽ⁿ⁾(X)` is `G ⊗ Z` with `Z` on the pair, `Z = K ⊗ K` or `K⁻¹ ⊗ K⁻¹` away from it and the two
  terms on the pair adding up to `Δ(X)` (`embedPair_commute_factorOp`).

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8, eq. (1.2.9).
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.

Generic `[CommRing R]` (§7c). No `sorry`, no axiom, no measured input.
-/

namespace QOU.SchurWeyl.KohnoUq

open Matrix QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGL
open scoped Kronecker

variable {R : Type*} [CommRing R] {d : ℕ}

/-! ## `T(q)` and the reversal -/

/-- Kohno's `T(q)`, eq. (1.2.9). -/
def kohnoTR (q : R) : Matrix (Fin d × Fin d) (Fin d × Fin d) R :=
  Matrix.of fun a b =>
    (if a = b ∧ a.1 = a.2 then 1 else 0) + (if a.1 ≠ a.2 ∧ b = (a.2, a.1) then q else 0) +
      (if a = b ∧ a.2 < a.1 then 1 - q ^ 2 else 0)

/-- Reversal of the order of `Fin d` on both tensor factors. -/
def rev2 : Fin d × Fin d ≃ Fin d × Fin d := Equiv.prodCongr Fin.revPerm Fin.revPerm

theorem rev2_rev2 (x : Fin d × Fin d) : rev2 (rev2 x) = x := by
  rcases x with ⟨a, b⟩; simp [rev2]

/-- **`T(q) = q · Ř^{rev}(q⁻¹)`.** -/
theorem kohnoTR_eq {q qi : R} (h : q * qi = 1) :
    kohnoTR (d := d) q = q • (rCheckN (d := d) qi q).submatrix rev2 rev2 := by
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kohnoTR, of_apply, smul_apply (r := _) (A := _), submatrix_apply, rCheckN_apply, rev2,
    Equiv.prodCongr_apply, Prod.map, Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj,
    Fin.rev_lt_rev, smul_eq_mul, ne_eq]
  by_cases hab : a1 = b1 ∧ a2 = b2
  · obtain ⟨rfl, rfl⟩ := hab
    rcases lt_trichotomy a1 a2 with h' | rfl | h'
    · simp [h'.ne, not_lt.mpr h'.le]
    · simp; linear_combination -h
    · simp [h'.ne', h']; linear_combination -h
  · by_cases hc : a1 = b2 ∧ a2 = b1
    · obtain ⟨rfl, rfl⟩ := hc
      have hne : a1 ≠ a2 := fun e => hab ⟨e, e.symm⟩
      simp [hne, hne.symm]
    · have hc' : ¬ (b1 = a2 ∧ b2 = a1) := fun e => hc ⟨e.2.symm, e.1.symm⟩
      rw [if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a1 = a2) from fun e => hab e.1),
        if_neg (show ¬(¬a1 = a2 ∧ b1 = a2 ∧ b2 = a1) from fun e => hc' e.2),
        if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a2 < a1) from fun e => hab e.1), if_neg hab,
        if_neg hc]
      simp

omit [CommRing R] in
theorem submatrix_rev2_rev2 {R : Type*} (Z : Matrix (Fin d × Fin d) (Fin d × Fin d) R) :
    (Z.submatrix rev2 rev2).submatrix rev2 rev2 = Z := by
  ext a b; simp [rev2_rev2]

/-- **Transfer.** `T(q)` commutes with `Z` as soon as `Ř(q⁻¹)` commutes with the reversed `Z`. -/
theorem commute_of_rev {q qi : R} (h : q * qi = 1) {Z : Matrix (Fin d × Fin d) (Fin d × Fin d) R}
    (hZ : rCheckN qi q * Z.submatrix rev2 rev2 = Z.submatrix rev2 rev2 * rCheckN qi q) :
    Commute (kohnoTR q) Z := by
  rw [kohnoTR_eq h]
  refine Commute.smul_left ?_ q
  have e := congrArg (fun M => M.submatrix rev2 rev2) hZ
  rw [← submatrix_mul_equiv _ _ _ rev2, ← submatrix_mul_equiv _ _ _ rev2,
    submatrix_rev2_rev2] at e
  exact e

/-! ## Two-site algebra -/

theorem kron_submatrix_rev2 (A B : Matrix (Fin d) (Fin d) R) :
    (A ⊗ₖ B).submatrix rev2 rev2
      = (A.submatrix Fin.revPerm Fin.revPerm) ⊗ₖ (B.submatrix Fin.revPerm Fin.revPerm) := by
  ext a b; simp [rev2, kroneckerMap_apply]

theorem wDiag2_eq (w : Fin d → R) : wDiag2 w = diagonal w ⊗ₖ diagonal w := by
  rw [wDiag2, diagonal_kronecker_diagonal]

theorem delta2_eq (X : Matrix (Fin d) (Fin d) R) (w : Fin d → R) :
    delta2 X w = X ⊗ₖ diagonal w + 1 ⊗ₖ X := by
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [delta2, of_apply, add_apply (A := _), kroneckerMap_apply, diagonal_apply, one_apply]
  split_ifs <;> simp_all

theorem single_submatrix_rev (r c : Fin d) :
    (Matrix.single r c (1 : R)).submatrix Fin.revPerm Fin.revPerm
      = Matrix.single (Fin.rev r) (Fin.rev c) 1 := by
  ext x y
  simp only [submatrix_apply, Fin.revPerm_apply, single_apply']
  congr 1
  apply propext
  constructor <;> rintro ⟨rfl, rfl⟩ <;> simp

/-- **`T(q)` commutes with `K ⊗ K` for every diagonal `K`.** -/
theorem commute_kron_diag {q qi : R} (h : q * qi = 1) (f : Fin d → R) :
    Commute (kohnoTR q) (diagonal f ⊗ₖ diagonal f) := by
  refine commute_of_rev h ?_
  rw [kron_submatrix_rev2, submatrix_diagonal_equiv, ← wDiag2_eq]
  exact rCheckN_commute_wDiag2 qi q _

/-- The Cartan weight of the pair `(i, i+1)`: `a` on `e_i`, `b` on `e_{i+1}`, `1` elsewhere. -/
def kf (a b : R) (i : Fin d) (x : Fin d) : R :=
  if x = i then a else if (x : ℕ) = i + 1 then b else 1

/-- `q^{h_i/2}` as a diagonal operator on `R^d`: `diag(kf a b i)`. -/
def cartanDiag (a b : R) (i : Fin d) : Matrix (Fin d) (Fin d) R := diagonal (kf a b i)

theorem kf_mul {s si : R} (h : s * si = 1) (i x : Fin d) : kf s si i x * kf si s i x = 1 := by
  unfold kf; split_ifs <;> first | exact h | (rw [mul_comm]; exact h) | simp

/-- `Δ(X) = X ⊗ K⁻¹ + K ⊗ X = (K ⊗ K) · K⁻¹(r) · (X ⊗ K⁻² + 1 ⊗ X)` for `X = E_{rc}`. -/
theorem coproduct_factor (k ki : Fin d → R) (hk : ∀ x, k x * ki x = 1) (r c : Fin d) :
    Matrix.single r c (1 : R) ⊗ₖ diagonal ki + diagonal k ⊗ₖ Matrix.single r c 1
      = (diagonal k ⊗ₖ diagonal k) *
          (ki r • delta2 (Matrix.single r c (1 : R)) (fun x => ki x * ki x)) := by
  rw [delta2_eq, diagonal_kronecker_diagonal]
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  rw [diagonal_mul]
  simp only [add_apply (A := _), smul_apply (r := _) (A := _), kroneckerMap_apply, diagonal_apply, one_apply,
    single_apply', smul_eq_mul]
  have h1 := hk a1; have h2 := hk a2; have h3 := hk r
  split_ifs <;> grind

/-- `Δ(X)` reversed is the corpus coproduct of the reversed `X`, with the reversed weight. -/
theorem delta2_submatrix_rev2 (r c : Fin d) (w : Fin d → R) :
    (delta2 (Matrix.single r c (1 : R)) w).submatrix rev2 rev2
      = delta2 (Matrix.single (Fin.rev r) (Fin.rev c) 1) (w ∘ Fin.revPerm) := by
  have h1 := kron_submatrix_rev2 (Matrix.single r c (1 : R)) (diagonal w)
  have h2 := kron_submatrix_rev2 (1 : Matrix (Fin d) (Fin d) R) (Matrix.single r c 1)
  rw [single_submatrix_rev, submatrix_diagonal_equiv] at h1
  rw [single_submatrix_rev, submatrix_one_equiv] at h2
  rw [delta2_eq, delta2_eq, ← h1, ← h2]
  rfl

/-- **The two-site `U_q` clause.** With `q = s²`, `K = q^{h_i/2} = diag(kf s si i)`,
`T(q)` commutes with `Δ(X) = X ⊗ K⁻¹ + K ⊗ X` for `X = E_{i,i+1}` and `X = E_{i+1,i}`. -/
theorem commute_coproduct {s si : R} (hs : s * si = 1) {i i1 : Fin d} (hi1 : (i1 : ℕ) = i + 1)
    {r c : Fin d} (hrc : (r = i ∧ c = i1) ∨ (r = i1 ∧ c = i)) :
    Commute (kohnoTR (s ^ 2))
      (Matrix.single r c (1 : R) ⊗ₖ diagonal (kf si s i) + diagonal (kf s si i) ⊗ₖ
        Matrix.single r c 1) := by
  have hq : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  have hq' : si ^ 2 * s ^ 2 = 1 := by rw [mul_comm, hq]
  rw [coproduct_factor _ _ (kf_mul hs i) r c]
  refine Commute.mul_right (commute_kron_diag hq _) (Commute.smul_right ?_ _)
  refine commute_of_rev hq ?_
  rw [delta2_submatrix_rev2]
  have hd : 0 < d := Nat.pos_of_ne_zero fun h => by subst h; exact i.elim0
  have hJI : ((Fin.rev i : Fin d) : ℕ) = (Fin.rev i1 : Fin d) + 1 := by
    simp only [Fin.val_rev]; have := i1.isLt; omega
  have hw : ((fun x => kf si s i x * kf si s i x) ∘ Fin.revPerm)
      = kap (si ^ 2) (s ^ 2) (Fin.rev i1) (Fin.rev i) := by
    funext x
    simp only [Function.comp_apply, Fin.revPerm_apply, kf, kap, Fin.ext_iff, Fin.val_rev]
    have := x.isLt; have := i1.isLt
    split_ifs <;> first | ring1 | (exfalso; omega)
  rw [hw]
  refine rCheckN_commute_delta2_single (si ^ 2) (s ^ 2) hq' hJI ?_
  rcases hrc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr ⟨rfl, rfl⟩

/-! ## On `V^{⊗n}` -/

/-- The tensor product `A_0 ⊗ ⋯ ⊗ A_{n−1}` on `(R^d)^{⊗n}`. -/
def siteProd {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) R) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) R :=
  Matrix.of fun a b => ∏ k, A k (a k) (b k)

/-- Kohno's multi-diagonal map `Δ⁽ⁿ⁾(X) = Σ_k K ⊗ ⋯ ⊗ K ⊗ X ⊗ K⁻¹ ⊗ ⋯ ⊗ K⁻¹` (`X` at site
`k`), from `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`. -/
def multiDiag {n : ℕ} (K Kinv X : Matrix (Fin d) (Fin d) R) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) R :=
  ∑ k : Fin n, siteProd fun l => if l < k then K else if l = k then X else Kinv

variable {n : ℕ} {i j : Fin n}

/-- The factors of a site product away from the sites `i, j`. -/
def offProd (i j : Fin n) (A : Fin n → Matrix (Fin d) (Fin d) R) (a b : Fin n → Fin d) : R :=
  ∏ l ∈ (Finset.univ.erase i).erase j, A l (a l) (b l)

theorem siteProd_eq_factorOp (hij : i ≠ j) (A : Fin n → Matrix (Fin d) (Fin d) R) :
    siteProd A = factorOp i j (offProd i j A) (A i ⊗ₖ A j) := by
  ext a b
  simp only [siteProd, factorOp, offProd, of_apply, kroneckerMap_apply]
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i),
    ← Finset.mul_prod_erase _ _ (Finset.mem_erase.mpr ⟨hij.symm, Finset.mem_univ j⟩)]
  ring

theorem offProd_left (A : Fin n → Matrix (Fin d) (Fin d) R) {a a' b : Fin n → Fin d}
    (h : OffAgree i j a a') : offProd i j A a b = offProd i j A a' b :=
  Finset.prod_congr rfl fun l hl => by
    simp only [Finset.mem_erase] at hl; rw [h l hl.2.1 hl.1]

theorem offProd_right (A : Fin n → Matrix (Fin d) (Fin d) R) {a b b' : Fin n → Fin d}
    (h : OffAgree i j b b') : offProd i j A a b = offProd i j A a b' :=
  Finset.prod_congr rfl fun l hl => by
    simp only [Finset.mem_erase] at hl; rw [h l hl.2.1 hl.1]

theorem offProd_congr {A B : Fin n → Matrix (Fin d) (Fin d) R}
    (h : ∀ l, l ≠ i → l ≠ j → A l = B l) : offProd i j A = offProd i j B := by
  funext a b
  exact Finset.prod_congr rfl fun l hl => by
    simp only [Finset.mem_erase] at hl; rw [h l hl.2.1 hl.1]

theorem factorOp_add (G : (Fin n → Fin d) → (Fin n → Fin d) → R)
    (Z₁ Z₂ : Matrix (Fin d × Fin d) (Fin d × Fin d) R) :
    factorOp i j G Z₁ + factorOp i j G Z₂ = factorOp i j G (Z₁ + Z₂) := by
  ext a b; simp [factorOp, mul_add]

/-- A two-site operator commutes with a site product as soon as it commutes with the product's
two factors on its sites. -/
theorem embedPair_commute_siteProd (hij : i ≠ j) {M : Matrix (Fin d × Fin d) (Fin d × Fin d) R}
    (A : Fin n → Matrix (Fin d) (Fin d) R) (hM : Commute M (A i ⊗ₖ A j)) :
    Commute (embedPair i j M) (siteProd A) := by
  rw [siteProd_eq_factorOp hij]
  exact embedPair_commute_factorOp hij M _ _ (fun a a' b h => offProd_left A h)
    (fun a b b' h => offProd_right A h) hM.eq

/-- **A two-site operator on an adjacent pair commutes with Kohno's `Δ⁽ⁿ⁾(X)`** as soon as it
commutes with `K ⊗ K`, `K⁻¹ ⊗ K⁻¹` and `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`. -/
theorem embedPair_commute_multiDiag {N : ℕ} (j : Fin N)
    {M : Matrix (Fin d × Fin d) (Fin d × Fin d) R} {K Kinv X : Matrix (Fin d) (Fin d) R}
    (hK : Commute M (K ⊗ₖ K)) (hKi : Commute M (Kinv ⊗ₖ Kinv))
    (hD : Commute M (X ⊗ₖ Kinv + K ⊗ₖ X)) :
    Commute (embedPair j.castSucc j.succ M) (multiDiag (n := N + 1) K Kinv X) := by
  have hp : ((j.castSucc : Fin (N + 1)) : ℕ) = j := Fin.coe_castSucc j
  have hp' : ((j.succ : Fin (N + 1)) : ℕ) = j + 1 := Fin.val_succ j
  have hlt : j.castSucc < j.succ := Fin.castSucc_lt_succ (i := j)
  have hne : j.castSucc ≠ j.succ := hlt.ne
  set F : Fin (N + 1) → Fin (N + 1) → Matrix (Fin d) (Fin d) R :=
    fun k l => if l < k then K else if l = k then X else Kinv with hF
  have hsplit : multiDiag (n := N + 1) K Kinv X
      = (siteProd (F j.castSucc) + siteProd (F j.succ))
        + ∑ k ∈ (Finset.univ.erase j.castSucc).erase j.succ, siteProd (F k) := by
    rw [multiDiag, ← Finset.add_sum_erase _ _ (Finset.mem_univ j.castSucc),
      ← Finset.add_sum_erase _ _ (Finset.mem_erase.mpr ⟨hne.symm, Finset.mem_univ j.succ⟩),
      add_assoc]
  rw [hsplit]
  refine Commute.add_right ?_ (Commute.sum_right _ _ _ fun k hk => ?_)
  · rw [siteProd_eq_factorOp hne, siteProd_eq_factorOp hne,
      offProd_congr (A := F j.castSucc) (B := F j.succ) ?_, factorOp_add]
    · refine embedPair_commute_factorOp hne M _ _ (fun a a' b h => offProd_left _ h)
        (fun a b b' h => offProd_right _ h) ?_
      have e1 : F j.castSucc j.castSucc = X := by simp [hF]
      have e2 : F j.castSucc j.succ = Kinv := by simp [hF, not_lt.mpr hlt.le, hne.symm]
      have e3 : F j.succ j.castSucc = K := by simp [hF, hlt]
      have e4 : F j.succ j.succ = X := by simp [hF]
      rw [e1, e2, e3, e4]; exact hD.eq
    · intro l hl hl'
      have h1 : l < j.castSucc ↔ l < j.succ := by
        simp only [Fin.lt_iff_val_lt_val, hp, hp']
        have : (l : ℕ) ≠ j := fun e => hl (Fin.ext (e.trans hp.symm))
        have : (l : ℕ) ≠ j + 1 := fun e => hl' (Fin.ext (e.trans hp'.symm))
        omega
      simp only [hF, hl, hl', h1, if_false]
  · have hkp' : k ≠ j.succ := (Finset.mem_erase.mp hk).1
    have hkp : k ≠ j.castSucc := (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1
    refine embedPair_commute_siteProd hne _ ?_
    rcases lt_or_gt_of_ne hkp with h | h
    · have e1 : F k j.castSucc = Kinv := by
        simp [hF, not_lt.mpr h.le, hkp.symm]
      have e2 : F k j.succ = Kinv := by
        simp [hF, not_lt.mpr (h.trans hlt).le, hkp'.symm]
      rw [e1, e2]; exact hKi
    · have h' : j.succ < k := by
        rw [Fin.lt_iff_val_lt_val] at h ⊢
        have : (k : ℕ) ≠ j + 1 := fun e => hkp' (Fin.ext (e.trans hp'.symm))
        omega
      have e1 : F k j.castSucc = K := by simp [hF, h]
      have e2 : F k j.succ = K := by simp [hF, h']
      rw [e1, e2]; exact hK

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A, over any commutative ring.** With `s · si = 1`,
`q = s²`, `K = q^{h_i/2}`, `T(q)` at the sites `j, j+1` of `(R^d)^{⊗(N+1)}` commutes with
`Δ⁽ⁿ⁾(E_{i,i+1})`, `Δ⁽ⁿ⁾(E_{i+1,i})` and `K^{⊗(N+1)}`. -/
theorem kohno_uq_typeA {s si : R} (hs : s * si = 1) {N : ℕ} {i i1 : Fin d}
    (hi1 : (i1 : ℕ) = i + 1) (j : Fin N) :
    Commute (embedPair (n := N + 1) j.castSucc j.succ (kohnoTR (s ^ 2)))
        (multiDiag (cartanDiag s si i) (cartanDiag si s i) (Matrix.single i i1 1)) ∧
      Commute (embedPair (n := N + 1) j.castSucc j.succ (kohnoTR (s ^ 2)))
        (multiDiag (cartanDiag s si i) (cartanDiag si s i) (Matrix.single i1 i 1)) ∧
      Commute (embedPair (n := N + 1) j.castSucc j.succ (kohnoTR (s ^ 2)))
        (siteProd fun _ => cartanDiag s si i) := by
  have hq : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hs, one_pow]
  have hne : (j.castSucc : Fin (N + 1)) ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  refine ⟨?_, ?_, embedPair_commute_siteProd hne _ (commute_kron_diag hq _)⟩
  · exact embedPair_commute_multiDiag j (commute_kron_diag hq _) (commute_kron_diag hq _)
      (commute_coproduct hs hi1 (Or.inl ⟨rfl, rfl⟩))
  · exact embedPair_commute_multiDiag j (commute_kron_diag hq _) (commute_kron_diag hq _)
      (commute_coproduct hs hi1 (Or.inr ⟨rfl, rfl⟩))

end QOU.SchurWeyl.KohnoUq
