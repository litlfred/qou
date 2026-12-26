import BraidKnotOctonion.QuantumMatrixWeylEqRMatrix

/-!
# The R-matrix of the columns and the generators of quantum `gl`

Notation of `QuantumMatrixWeylEqRMatrix`: `P` is the space of polynomials in `x₀, …, x_n`, and `P ⊗ P`
that of quantum matrices with two rows. The generators `E_p = E_{p,p+1}`, `F_p = E_{p+1,p}` and
`K_p = q^{D_p − D_{p+1}}` of `U_q(gl_{n+1})` act on `P ⊗ P` through the coproduct
`Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F` (`colActE`, `colActF`).

* `rootVec_succ`, `rootVec_succ'`: the root vectors `E_{ij}` are iterated `q`-commutators of the
  generators.
* `rowE_colActE`, …: `Δ(E_p)`, `Δ(F_p)` commute with `E`, `F` of `U_q(sl₂)` on the rows.
* `columnR_colActE`, `columnR_colActF`: `R Δ(X) = Δᵒᵖ(X) R` for `X = E_p, F_p`.

**Proof of the last item.** The quantum Weyl element `T` of the rows is a polynomial in the `E` and `F` of
the rows, so it commutes with `Δ(X)`; and `T = τ R (−q)^D` by `weylOp_eq_columnR`, where `(−q)^D` also
commutes with `Δ(X)`.

-- Ref: [toledano-laredo2000] §5–6.
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si q qi : R} {n : ℕ}

/-! ### Exponents after a move -/

section Moves

variable (a : Fin n → ℕ)

lemma sum_ite_val (f : Fin n → ℕ) {i : ℕ} (hi : i < n) :
    (∑ l : Fin n, if (l : ℕ) = i then f l else 0) = f ⟨i, hi⟩ := by
  rw [sum_eq_single_of_mem (⟨i, hi⟩ : Fin n) (mem_univ _) fun l _ hl => if_neg fun h => hl (Fin.ext h)]
  exact if_pos rfl

lemma ev_eq {i : ℕ} (hi : i < n) : ev i a = a ⟨i, hi⟩ := sum_ite_val a hi

lemma ev_up {i : ℕ} (hi : i < n) (j : ℕ) : ev j (up i a) = ev j a + if j = i then 1 else 0 := by
  by_cases h : j = i
  · subst h; rw [ev_eq _ hi, ev_eq _ hi, up, if_pos rfl, if_pos rfl]
  · rw [if_neg h, add_zero]
    refine sum_congr rfl fun l _ => ?_
    by_cases h1 : (l : ℕ) = j
    · rw [if_pos h1, if_pos h1, up, if_neg (by omega)]
    · rw [if_neg h1, if_neg h1]

lemma ev_dn {i : ℕ} (hi : i < n) (j : ℕ) : ev j (dn i a) = ev j a - if j = i then 1 else 0 := by
  by_cases h : j = i
  · subst h; rw [ev_eq _ hi, ev_eq _ hi, dn, if_pos rfl, if_pos rfl]
  · rw [if_neg h, Nat.sub_zero]
    refine sum_congr rfl fun l _ => ?_
    by_cases h1 : (l : ℕ) = j
    · rw [if_pos h1, if_pos h1, dn, if_neg (by omega)]
    · rw [if_neg h1, if_neg h1]

/-- A sum of exponents over a set of indices, after adding one at `i`. -/
lemma sumOn_up (S : ℕ → Prop) [DecidablePred S] {i : ℕ} (hi : i < n) :
    (∑ l : Fin n, if S l then up i a l else 0) =
      (∑ l : Fin n, if S l then a l else 0) + if S i then 1 else 0 := by
  have : ∀ l : Fin n, (if S l then up i a l else 0) =
      (if S l then a l else 0) + if (l : ℕ) = i then (if S l then 1 else 0) else 0 := fun l => by
    rw [up]; split_ifs <;> omega
  rw [sum_congr rfl fun l _ => this l, sum_add_distrib, sum_ite_val _ hi]

/-- A sum of exponents over a set of indices, after removing one at `i`. -/
lemma sumOn_dn (S : ℕ → Prop) [DecidablePred S] {i : ℕ} (hi : i < n) (h0 : ev i a ≠ 0) :
    (∑ l : Fin n, if S l then dn i a l else 0) + (if S i then 1 else 0) =
      ∑ l : Fin n, if S l then a l else 0 := by
  rw [← sumOn_up (dn i a) S hi]
  refine sum_congr rfl fun l _ => ?_
  rw [ev_eq _ hi] at h0
  by_cases h : (l : ℕ) = i
  · obtain rfl : l = ⟨i, hi⟩ := Fin.ext h
    rw [up, dn, if_pos rfl, if_pos rfl, Nat.sub_add_cancel (Nat.pos_of_ne_zero h0)]
  · rw [up, dn, if_neg h, if_neg h]

lemma above_up {i : ℕ} (hi : i < n) (j : ℕ) :
    above j (up i a) = above j a + if j < i then 1 else 0 := sumOn_up a (j < ·) hi

lemma above_dn {i : ℕ} (hi : i < n) (j : ℕ) (h0 : ev i a ≠ 0) :
    above j (dn i a) + (if j < i then 1 else 0) = above j a := sumOn_dn a (j < ·) hi h0

lemma below_up {i : ℕ} (hi : i < n) (j : ℕ) :
    below j (up i a) = below j a + if i < j then 1 else 0 := sumOn_up a (· < j) hi

lemma below_dn {i : ℕ} (hi : i < n) (j : ℕ) (h0 : ev i a ≠ 0) :
    below j (dn i a) + (if i < j then 1 else 0) = below j a := sumOn_dn a (· < j) hi h0

lemma above_eq (i : ℕ) : above i a = ev (i + 1) a + above (i + 1) a := by
  rw [above, ev, above, ← sum_add_distrib]
  exact sum_congr rfl fun l _ => by split_ifs <;> omega

lemma below_succ (i : ℕ) : below (i + 1) a = ev i a + below i a := by
  rw [below, ev, below, ← sum_add_distrib]
  exact sum_congr rfl fun l _ => by split_ifs <;> omega

/-- Moves with the same total effect agree. -/
lemma up_dn_self {i : ℕ} (hi : i < n) (h0 : ev i a ≠ 0) : up i (dn i a) = a := by
  rw [ev_eq _ hi] at h0
  funext l
  by_cases h : (l : ℕ) = i
  · obtain rfl : l = ⟨i, hi⟩ := Fin.ext h
    rw [up, dn, if_pos rfl, if_pos rfl, Nat.sub_add_cancel (Nat.pos_of_ne_zero h0)]
  · rw [up, dn, if_neg h, if_neg h]

lemma dn_up_self (i : ℕ) : dn i (up i a) = a := by
  funext l; rw [dn, up]; split_ifs <;> omega

lemma up_dn_comm {i j : ℕ} (h : i ≠ j) : up i (dn j a) = dn j (up i a) := by
  funext l; simp only [up, dn] <;> split_ifs <;> omega

lemma up_up_comm (i j : ℕ) : up i (up j a) = up j (up i a) := by
  funext l; simp only [up]; split_ifs <;> omega

lemma dn_dn_comm (i j : ℕ) : dn i (dn j a) = dn j (dn i a) := by
  funext l; simp only [dn]; split_ifs <;> omega

lemma above_dn_of_le {i j : ℕ} (h : i ≤ j) : above j (dn i a) = above j a :=
  sum_congr rfl fun l _ => by simp only [dn]; split_ifs <;> omega

lemma above_up_of_le {i j : ℕ} (h : i ≤ j) : above j (up i a) = above j a :=
  sum_congr rfl fun l _ => by simp only [up]; split_ifs <;> omega

lemma below_dn_of_le {i j : ℕ} (h : j ≤ i) : below j (dn i a) = below j a :=
  sum_congr rfl fun l _ => by simp only [dn]; split_ifs <;> omega

lemma below_up_of_le {i j : ℕ} (h : j ≤ i) : below j (up i a) = below j a :=
  sum_congr rfl fun l _ => by simp only [up]; split_ifs <;> omega

section Pair

variable {p : ℕ} (hp : p + 1 < n)
include hp

lemma above_left {l : ℕ} (hl : l ≠ p) (h : ev (p + 1) a ≠ 0) :
    above l (up p (dn (p + 1) a)) = above l a := by
  have := above_dn a hp l h
  rw [above_up _ (by omega)]
  split_ifs at this ⊢ <;> omega

lemma above_right {l : ℕ} (hl : l ≠ p) (h : ev p a ≠ 0) :
    above l (up (p + 1) (dn p a)) = above l a := by
  have := above_dn a (by omega) l h
  rw [above_up _ hp]
  split_ifs at this ⊢ <;> omega

lemma below_left {l : ℕ} (hl : l ≠ p + 1) (h : ev (p + 1) a ≠ 0) :
    below l (up p (dn (p + 1) a)) = below l a := by
  have := below_dn a hp l h
  rw [below_up _ (by omega)]
  split_ifs at this ⊢ <;> omega

lemma below_right {l : ℕ} (hl : l ≠ p + 1) (h : ev p a ≠ 0) :
    below l (up (p + 1) (dn p a)) = below l a := by
  have := below_dn a (by omega) l h
  rw [below_up _ hp]
  split_ifs at this ⊢ <;> omega

lemma ev_left (l : ℕ) : ev l (up p (dn (p + 1) a)) =
    if l = p then ev l a + 1 else if l = p + 1 then ev l a - 1 else ev l a := by
  rw [ev_up _ (by omega), ev_dn _ hp]
  split_ifs <;> omega

lemma ev_right (l : ℕ) : ev l (up (p + 1) (dn p a)) =
    if l = p + 1 then ev l a + 1 else if l = p then ev l a - 1 else ev l a := by
  rw [ev_up _ hp, ev_dn _ (by omega)]
  split_ifs <;> omega

end Pair

end Moves

/-! ### The action on the columns -/

/-- `K_p = q^{D_p − D_{p+1}}` on one row; with `q` and `q⁻¹` exchanged, its inverse. -/
noncomputable def colK (q qi : R) (n p : ℕ) : Module.End R (Fock R n) :=
  monOp id fun a => q ^ ev p a * qi ^ ev (p + 1) a

/-- `Δ(E_p) = E_p ⊗ K_p + 1 ⊗ E_p`. -/
noncomputable def colActE (q qi : R) (n p : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (rootVec q qi q n p (p + 1) ⊗ₜ[R] colK q qi n p) +
    opT _ _ (monOp id (fun _ => 1) ⊗ₜ[R] rootVec q qi q n p (p + 1))

/-- `Δ(F_p) = F_p ⊗ 1 + K_p⁻¹ ⊗ F_p`. -/
noncomputable def colActF (q qi : R) (n p : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (rootVec q qi qi n (p + 1) p ⊗ₜ[R] monOp id (fun _ => 1)) +
    opT _ _ (colK qi q n p ⊗ₜ[R] rootVec q qi qi n (p + 1) p)

lemma between_succ (p : ℕ) (a : Fin n → ℕ) : between p (p + 1) a = 0 :=
  sum_eq_zero fun l _ => if_neg (by omega)

lemma colActE_rowMon (p : ℕ) (a b : Fin (n + 1) → ℕ) : colActE q qi n p (rowMon R a b) =
    (qintOf q qi (ev (p + 1) a) * (q ^ ev p b * qi ^ ev (p + 1) b)) •
        rowMon R (up p (dn (p + 1) a)) b +
      qintOf q qi (ev (p + 1) b) • rowMon R a (up p (dn (p + 1) b)) := by
  rw [colActE, LinearMap.add_apply, rootVec, colK, opT_rowMon, opT_rowMon, between_succ,
    between_succ, pow_zero, mul_one, mul_one, one_mul]; rfl

lemma colActF_rowMon (p : ℕ) (a b : Fin (n + 1) → ℕ) : colActF q qi n p (rowMon R a b) =
    qintOf q qi (ev p a) • rowMon R (up (p + 1) (dn p a)) b +
      (qi ^ ev p a * q ^ ev (p + 1) a * qintOf q qi (ev p b)) •
        rowMon R a (up (p + 1) (dn p b)) := by
  rw [colActF, LinearMap.add_apply, rootVec, colK, opT_rowMon, opT_rowMon, between_comm,
    between_succ, between_comm, between_succ, pow_zero, mul_one, mul_one, mul_one]; rfl

/-- The part of `E` of the rows on column `l`. -/
noncomputable def rowEl (q qi : R) (n l : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (monOp (up l) (fun a => q ^ above l a) ⊗ₜ[R]
    monOp (dn l) (fun b => qintOf q qi (ev l b) * qi ^ above l b))

/-- The part of `F` of the rows on column `l`. -/
noncomputable def rowFl (q qi : R) (n l : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (monOp (dn l) (fun a => qintOf q qi (ev l a) * qi ^ below l a) ⊗ₜ[R]
    monOp (up l) (fun b => q ^ below l b))

lemma rowEl_rowMon (l : ℕ) (a b : Fin (n + 1) → ℕ) : rowEl q qi n l (rowMon R a b) =
    (q ^ above l a * (qintOf q qi (ev l b) * qi ^ above l b)) • rowMon R (up l a) (dn l b) :=
  opT_rowMon _ _ _ _ _ _

lemma rowFl_rowMon (l : ℕ) (a b : Fin (n + 1) → ℕ) : rowFl q qi n l (rowMon R a b) =
    (qintOf q qi (ev l a) * qi ^ below l a * q ^ below l b) • rowMon R (dn l a) (up l b) :=
  opT_rowMon _ _ _ _ _ _

/-- To compare two multiples of monomials it is enough to do so where the coefficient does not vanish. -/
lemma smul_rowMon_congr {c c' : R} {a b a' b' : Fin (n + 1) → ℕ} {x y : ℕ}
    (hx : x = 0 → c = 0 ∧ c' = 0) (hy : y = 0 → c = 0 ∧ c' = 0)
    (h : x ≠ 0 → y ≠ 0 → c = c' ∧ a = a' ∧ b = b') : c • rowMon R a b = c' • rowMon R a' b' := by
  by_cases h0 : x = 0
  · rw [(hx h0).1, (hx h0).2, zero_smul, zero_smul]
  by_cases h1 : y = 0
  · rw [(hy h1).1, (hy h1).2, zero_smul, zero_smul]
  obtain ⟨rfl, rfl, rfl⟩ := h h0 h1; rfl

/-- `E` on a column `l ≠ p, p+1` commutes with `Δ(E_p)`. -/
lemma rowEl_colActE_of_ne {l p : ℕ} (hl : l < n + 1) (hp : p + 1 < n + 1) (h1 : l ≠ p)
    (h2 : l ≠ p + 1) : Commute (rowEl q qi n l) (colActE q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActE_rowMon, rowEl_rowMon, map_add, map_smul,
    map_smul, map_smul, rowEl_rowMon, rowEl_rowMon, colActE_rowMon, smul_add]
  simp only [smul_smul, ev_up _ hl, ev_dn _ hl, if_neg (Ne.symm h1), if_neg (Ne.symm h2), add_zero,
    Nat.sub_zero, ev_left _ hp, if_neg h1, if_neg h2]
  congr 1
  · refine smul_rowMon_congr (x := ev (p + 1) a) (y := ev l b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, rfl⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_left _ hp h1 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev (p + 1) b) (y := ev l b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, rfl, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_left _ hp h1 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

/-- `E` on a column `l ≠ p, p+1` commutes with `Δ(F_p)`. -/
lemma rowEl_colActF_of_ne {l p : ℕ} (hl : l < n + 1) (hp : p + 1 < n + 1) (h1 : l ≠ p)
    (h2 : l ≠ p + 1) : Commute (rowEl q qi n l) (colActF q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActF_rowMon, rowEl_rowMon, map_add, map_smul,
    map_smul, map_smul, rowEl_rowMon, rowEl_rowMon, colActF_rowMon, smul_add]
  simp only [smul_smul, ev_up _ hl, ev_dn _ hl, if_neg (Ne.symm h1), if_neg (Ne.symm h2), add_zero,
    Nat.sub_zero, ev_right _ hp, if_neg h1, if_neg h2]
  congr 1
  · refine smul_rowMon_congr (x := ev p a) (y := ev l b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, rfl⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_right _ hp h1 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev p b) (y := ev l b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, rfl, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [above_right _ hp h1 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

/-- `F` on a column `l ≠ p, p+1` commutes with `Δ(E_p)`. -/
lemma rowFl_colActE_of_ne {l p : ℕ} (hl : l < n + 1) (hp : p + 1 < n + 1) (h1 : l ≠ p)
    (h2 : l ≠ p + 1) : Commute (rowFl q qi n l) (colActE q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActE_rowMon, rowFl_rowMon, map_add, map_smul,
    map_smul, map_smul, rowFl_rowMon, rowFl_rowMon, colActE_rowMon, smul_add]
  simp only [smul_smul, ev_up _ hl, ev_dn _ hl, if_neg (Ne.symm h1), if_neg (Ne.symm h2), add_zero,
    Nat.sub_zero, ev_left _ hp, if_neg h1, if_neg h2]
  congr 1
  · refine smul_rowMon_congr (x := ev (p + 1) a) (y := ev l a) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, rfl⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [below_left _ hp h2 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev (p + 1) b) (y := ev l a) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, rfl, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [below_left _ hp h2 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

/-- `F` on a column `l ≠ p, p+1` commutes with `Δ(F_p)`. -/
lemma rowFl_colActF_of_ne {l p : ℕ} (hl : l < n + 1) (hp : p + 1 < n + 1) (h1 : l ≠ p)
    (h2 : l ≠ p + 1) : Commute (rowFl q qi n l) (colActF q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActF_rowMon, rowFl_rowMon, map_add, map_smul,
    map_smul, map_smul, rowFl_rowMon, rowFl_rowMon, colActF_rowMon, smul_add]
  simp only [smul_smul, ev_up _ hl, ev_dn _ hl, if_neg (Ne.symm h1), if_neg (Ne.symm h2), add_zero,
    Nat.sub_zero, ev_right _ hp, if_neg h1, if_neg h2]
  congr 1
  · refine smul_rowMon_congr (x := ev p a) (y := ev l a) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, rfl⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [below_right _ hp h2 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev p b) (y := ev l a) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, rfl, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [below_right _ hp h2 h]; ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega

/-- Eight terms, matched in the pattern `1`, `4`, `2 + 3`. -/
lemma add_pattern {M : Type*} [AddCommGroup M] {t₁ t₂ t₃ t₄ r₁ r₂ r₃ r₄ : M} (h₁ : t₁ = r₁)
    (h₄ : t₄ = r₄) (h : t₂ + t₃ = r₂ + r₃) : t₁ + t₂ + (t₃ + t₄) = r₁ + r₂ + (r₃ + r₄) := by
  rw [h₁, h₄, show r₁ + t₂ + (t₃ + r₄) = r₁ + (t₂ + t₃) + r₄ by abel, h]; abel

/-- Eight terms, matched in the pattern `2`, `3`, `1 + 4`. -/
lemma add_pattern' {M : Type*} [AddCommGroup M] {t₁ t₂ t₃ t₄ r₁ r₂ r₃ r₄ : M} (h₂ : t₂ = r₂)
    (h₃ : t₃ = r₃) (h : t₁ + t₄ = r₁ + r₄) : t₁ + t₂ + (t₃ + t₄) = r₁ + r₂ + (r₃ + r₄) := by
  rw [h₂, h₃, show t₁ + r₂ + (r₃ + t₄) = (t₁ + t₄) + r₂ + r₃ by abel, h]; abel

lemma ne_of_ev_ne {p : ℕ} {a : Fin (n + 1) → ℕ} (h : ev p a ≠ 0) (l : Fin (n + 1))
    (hl : (l : ℕ) = p) : a l ≠ 0 := by
  subst hl; rwa [ev_eq _ l.isLt] at h

/-- Four multiples of one monomial, two on each side. -/
lemma four_terms {c₁ c₂ c₃ c₄ : R} {u v u₁ v₁ u₂ v₂ u₃ v₃ u₄ v₄ : Fin (n + 1) → ℕ}
    (h₁ : c₁ ≠ 0 → u₁ = u ∧ v₁ = v) (h₂ : c₂ ≠ 0 → u₂ = u ∧ v₂ = v)
    (h₃ : c₃ ≠ 0 → u₃ = u ∧ v₃ = v) (h₄ : c₄ ≠ 0 → u₄ = u ∧ v₄ = v) (hc : c₁ + c₂ = c₃ + c₄) :
    c₁ • rowMon R u₁ v₁ + c₂ • rowMon R u₂ v₂ = c₃ • rowMon R u₃ v₃ + c₄ • rowMon R u₄ v₄ := by
  have h : ∀ {c : R} {u' v'}, (c ≠ 0 → u' = u ∧ v' = v) → c • rowMon R u' v' = c • rowMon R u v := by
    intro c u' v' h
    by_cases h0 : c = 0
    · rw [h0, zero_smul, zero_smul]
    · rw [(h h0).1, (h h0).2]
  rw [h h₁, h h₂, h h₃, h h₄, ← add_smul, ← add_smul, hc]

/-- `E` on the columns `p`, `p+1` commutes with `Δ(E_p)`. -/
lemma rowEl_colActE {p : ℕ} (hp : p + 1 < n + 1) :
    Commute (rowEl q qi n p + rowEl q qi n (p + 1)) (colActE q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  have e1 : ¬ p = p + 1 := by omega
  have e2 : ¬ p + 1 = p := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActE_rowMon, LinearMap.add_apply,
    LinearMap.add_apply, map_add, map_add, map_add]
  simp only [map_smul, rowEl_rowMon, colActE_rowMon, smul_add, smul_smul, above_eq _ p,
    ev_up _ hp, ev_dn _ hp, ev_up _ hp0, ev_dn _ hp0, above_up_of_le _ (Nat.le_succ p),

    above_dn_of_le _ (le_refl (p + 1)), if_neg e1, if_neg e2, if_true, add_zero, Nat.sub_zero]
  refine add_pattern ?_ ?_ ?_
  · refine smul_rowMon_congr (x := ev (p + 1) a) (y := ev p b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
    · funext l; simp only [dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev (p + 1) b) (y := ev (p + 1) b - 1) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [up] <;> split_ifs <;> omega
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine four_terms (u := up p a) (v := dn (p + 1) b) (fun h => ?_) (fun h => ?_) (fun h => ?_)
      (fun h => ?_) ?_
    iterate 4
      · refine ⟨funext fun l => ?_, funext fun l => ?_⟩
        all_goals
          try have : (l : ℕ) = p → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          simp only [up, dn] <;> split_ifs <;> omega
    rcases Nat.eq_zero_or_pos (ev (p + 1) b) with h | h
    · rw [h, qintOf_zero]; ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' h
      rw [hm, Nat.add_sub_cancel]
      linear_combination qintOf q qi (m + 1) * q ^ above (p + 1) a * qi ^ above (p + 1) b * qi ^ m *
        (q ^ ev (p + 1) a * qintOf_succ q qi (ev p b) - q ^ ev p b * qintOf_succ q qi (ev (p + 1) a))

/-- `E` on the columns `p`, `p+1` commutes with `Δ(F_p)`. -/
lemma rowEl_colActF {p : ℕ} (hp : p + 1 < n + 1) :
    Commute (rowEl q qi n p + rowEl q qi n (p + 1)) (colActF q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  have e1 : ¬ p = p + 1 := by omega
  have e2 : ¬ p + 1 = p := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActF_rowMon, LinearMap.add_apply,
    LinearMap.add_apply, map_add, map_add, map_add]
  simp only [map_smul, rowEl_rowMon, colActF_rowMon, smul_add, smul_smul, above_eq _ p,
    ev_up _ hp, ev_dn _ hp, ev_up _ hp0, ev_dn _ hp0,
    above_dn_of_le _ (Nat.le_succ p), above_up_of_le _ (le_refl (p + 1)),
    if_neg e1, if_neg e2, if_true, add_zero, Nat.sub_zero]
  refine add_pattern' ?_ ?_ ?_
  · refine smul_rowMon_congr (x := ev p b) (y := ev p b - 1) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [up] <;> split_ifs <;> omega
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev p a) (y := ev (p + 1) b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one]
      ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
    · funext l; simp only [dn] <;> split_ifs <;> omega
  · refine four_terms (u := up (p + 1) a) (v := dn p b) (fun h => ?_) (fun h => ?_) (fun h => ?_)
      (fun h => ?_) ?_
    iterate 4
      · refine ⟨funext fun l => ?_, funext fun l => ?_⟩
        all_goals
          try have : (l : ℕ) = p → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          simp only [up, dn] <;> split_ifs <;> omega
    linear_combination q ^ (ev (p + 1) a + above (p + 1) a) * qintOf q qi (ev p b) *
      qi ^ above (p + 1) b * (qi ^ ev p a * qintOf_succ' q qi (ev (p + 1) b) -
        qi ^ ev (p + 1) b * qintOf_succ' q qi (ev p a))

/-- `F` on the columns `p`, `p+1` commutes with `Δ(E_p)`. -/
lemma rowFl_colActE {p : ℕ} (hp : p + 1 < n + 1) :
    Commute (rowFl q qi n p + rowFl q qi n (p + 1)) (colActE q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  have e1 : ¬ p = p + 1 := by omega
  have e2 : ¬ p + 1 = p := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActE_rowMon, LinearMap.add_apply,
    LinearMap.add_apply, map_add, map_add, map_add]
  simp only [map_smul, rowFl_rowMon, colActE_rowMon, smul_add, smul_smul, below_succ _ p,
    ev_up _ hp, ev_dn _ hp, ev_up _ hp0, ev_dn _ hp0,
    below_dn_of_le _ (Nat.le_succ p), below_up_of_le _ (le_refl p),
    if_neg e1, if_neg e2, if_true, add_zero, Nat.sub_zero]
  refine add_pattern' ?_ ?_ ?_
  · refine smul_rowMon_congr (x := ev p a) (y := ev (p + 1) b) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one]
      ring
    · funext l; simp only [dn] <;> split_ifs <;> omega
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev (p + 1) a) (y := ev (p + 1) a - 1) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
    · funext l; simp only [up] <;> split_ifs <;> omega
  · refine four_terms (u := dn (p + 1) a) (v := up p b) (fun h => ?_) (fun h => ?_) (fun h => ?_)
      (fun h => ?_) ?_
    iterate 4
      · refine ⟨funext fun l => ?_, funext fun l => ?_⟩
        all_goals
          try have : (l : ℕ) = p → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          simp only [up, dn] <;> split_ifs <;> omega
    linear_combination qintOf q qi (ev (p + 1) a) * qi ^ below p a * q ^ (below p b + ev p b) *
      (qi ^ ev (p + 1) b * qintOf_succ' q qi (ev p a) - qi ^ ev p a * qintOf_succ' q qi (ev (p + 1) b))

/-- `F` on the columns `p`, `p+1` commutes with `Δ(F_p)`. -/
lemma rowFl_colActF {p : ℕ} (hp : p + 1 < n + 1) :
    Commute (rowFl q qi n p + rowFl q qi n (p + 1)) (colActF q qi n p) := by
  refine ext_rowMon fun a b => ?_
  have hp0 : p < n + 1 := by omega
  have e1 : ¬ p = p + 1 := by omega
  have e2 : ¬ p + 1 = p := by omega
  rw [Module.End.mul_apply, Module.End.mul_apply, colActF_rowMon, LinearMap.add_apply,
    LinearMap.add_apply, map_add, map_add, map_add]
  simp only [map_smul, rowFl_rowMon, colActF_rowMon, smul_add, smul_smul, below_succ _ p,
    ev_up _ hp, ev_dn _ hp, ev_up _ hp0, ev_dn _ hp0, below_up_of_le _ (Nat.le_succ p),

    below_dn_of_le _ (le_refl p), if_neg e1, if_neg e2, if_true, add_zero, Nat.sub_zero]
  refine add_pattern ?_ ?_ ?_
  · refine smul_rowMon_congr (x := ev p a) (y := ev p a - 1) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
    · funext l; simp only [up] <;> split_ifs <;> omega
  · refine smul_rowMon_congr (x := ev p b) (y := ev (p + 1) a) (fun h => ?_) (fun h => ?_)
      fun h h' => ⟨?_, ?_, ?_⟩
    · rw [h, qintOf_zero]; constructor <;> ring
    · rw [h, qintOf_zero]; constructor <;> ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
      obtain ⟨m', hm'⟩ := Nat.exists_eq_succ_of_ne_zero h'
      try rw [hm]
      try rw [hm']
      simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel]
      ring
    · funext l; simp only [dn] <;> split_ifs <;> omega
    · funext l; simp only [up, dn] <;> split_ifs <;> omega
  · refine four_terms (u := dn p a) (v := up (p + 1) b) (fun h => ?_) (fun h => ?_) (fun h => ?_)
      (fun h => ?_) ?_
    iterate 4
      · refine ⟨funext fun l => ?_, funext fun l => ?_⟩
        all_goals
          try have : (l : ℕ) = p → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → a l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          try have : (l : ℕ) = p + 1 → b l ≠ 0 :=
            ne_of_ev_ne (fun z => h (by rw [z, qintOf_zero]; ring)) l
          simp only [up, dn] <;> split_ifs <;> omega
    rcases Nat.eq_zero_or_pos (ev p a) with h | h
    · rw [h, qintOf_zero]; ring
    · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' h
      rw [hm, Nat.add_sub_cancel]
      linear_combination qintOf q qi (m + 1) * qi ^ below p a * q ^ below p b * qi ^ m *
        (q ^ ev p b * qintOf_succ q qi (ev (p + 1) a) - q ^ ev (p + 1) a * qintOf_succ q qi (ev p b))

/-! ### The two actions commute -/

lemma commute_sum_range {D : Type*} [Ring D] {f : ℕ → D} {c : D} {p : ℕ} (hp : p + 1 < n + 1)
    (h1 : ∀ l < n + 1, l ≠ p → l ≠ p + 1 → Commute (f l) c) (h2 : Commute (f p + f (p + 1)) c) :
    Commute (∑ l ∈ range (n + 1), f l) c := by
  rw [← add_sum_erase _ _ (mem_range.2 (show p < n + 1 by omega)),
    ← add_sum_erase _ _ (mem_erase.2 ⟨p.succ_ne_self, mem_range.2 hp⟩), ← add_assoc]
  refine h2.add_left (Commute.sum_left _ _ _ fun l hl => ?_)
  obtain ⟨hl1, hl2⟩ := mem_erase.1 hl
  obtain ⟨hl2, hl3⟩ := mem_erase.1 hl2
  exact h1 l (mem_range.1 hl3) hl2 hl1

theorem rowE_colActE {p : ℕ} (hp : p + 1 < n + 1) : Commute (rowE q qi n) (colActE q qi n p) :=
  commute_sum_range (f := rowEl q qi n) hp (fun _ hl => rowEl_colActE_of_ne hl hp) (rowEl_colActE hp)

theorem rowE_colActF {p : ℕ} (hp : p + 1 < n + 1) : Commute (rowE q qi n) (colActF q qi n p) :=
  commute_sum_range (f := rowEl q qi n) hp (fun _ hl => rowEl_colActF_of_ne hl hp) (rowEl_colActF hp)

lemma rowF_eq_sum : rowF q qi n = ∑ l ∈ range (n + 1), rowFl q qi n l := rfl

theorem rowF_colActE {p : ℕ} (hp : p + 1 < n + 1) : Commute (rowF q qi n) (colActE q qi n p) :=
  commute_sum_range (f := rowFl q qi n) hp (fun _ hl => rowFl_colActE_of_ne hl hp) (rowFl_colActE hp)

theorem rowF_colActF {p : ℕ} (hp : p + 1 < n + 1) : Commute (rowF q qi n) (colActF q qi n p) :=
  commute_sum_range (f := rowFl q qi n) hp (fun _ hl => rowFl_colActF_of_ne hl hp) (rowFl_colActF hp)

/-! ### Root vectors as commutators -/

lemma ext_single {f g : Module.End R (Fock R n)}
    (h : ∀ a, f (Finsupp.single a 1) = g (Finsupp.single a 1)) : f = g :=
  Finsupp.basisSingleOne.ext fun a => by simpa using h a

lemma rootVec_single (u : R) (i j : ℕ) (a : Fin (n + 1) → ℕ) :
    rootVec q qi u n i j (Finsupp.single a 1) =
      (qintOf q qi (ev j a) * u ^ between i j a) • Finsupp.single (up i (dn j a)) 1 :=
  monOp_single _ _ _

lemma between_step {i j : ℕ} (h : i < j) (a : Fin (n + 1) → ℕ) :
    between i (j + 1) a = between i j a + ev j a := by
  rw [between, between, ev, ← sum_add_distrib]
  exact sum_congr rfl fun l _ => by split_ifs <;> omega

/-- **`E_{i,j+1} = E_{ij} E_{j,j+1} − q⁻¹ E_{j,j+1} E_{ij}`** for `i < j`. -/
theorem rootVec_succ {i j : ℕ} (h : i < j) (hj : j + 1 < n + 1) : rootVec q qi q n i (j + 1) =
    rootVec q qi q n i j * rootVec q qi q n j (j + 1) -
      qi • (rootVec q qi q n j (j + 1) * rootVec q qi q n i j) := by
  refine ext_single fun a => ?_
  have hj0 : j < n + 1 := by omega
  have hi : i < n + 1 := by omega
  have hb : between i j (up j (dn (j + 1) a)) = between i j a :=
    sum_congr rfl fun l _ => by simp only [up, dn]; split_ifs <;> omega
  rw [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply]
  simp only [rootVec_single, map_smul, smul_smul, between_succ, pow_zero, mul_one, hb,
    between_step h, ev_up _ hj0, ev_up _ hi, ev_dn _ hj, ev_dn _ hj0, if_true,
    if_neg (show ¬ j = j + 1 by omega), if_neg (show ¬ j + 1 = j by omega),
    if_neg (show ¬ j + 1 = i by omega), add_zero, Nat.sub_zero]
  have e1 : up i (dn j (up j (dn (j + 1) a))) = up i (dn (j + 1) a) := by rw [dn_up_self]
  rw [e1]
  by_cases h0 : ev j a = 0
  · rw [h0, qintOf_zero, zero_mul, zero_mul, mul_zero, zero_smul, sub_zero, zero_add, qintOf_one,
      add_zero, one_mul]
  · have e2 : up j (dn (j + 1) (up i (dn j a))) = up i (dn (j + 1) a) := by
      funext l
      have := ne_of_ev_ne h0 l
      simp only [up, dn]; split_ifs <;> omega
    rw [e2, ← sub_smul]
    congr 1
    linear_combination -(qintOf q qi (ev (j + 1) a) * q ^ between i j a) * qintOf_succ q qi (ev j a)

/-- **`E_{j+1,i} = E_{j+1,j} E_{ji} − q E_{ji} E_{j+1,j}`** for `i < j`. -/
theorem rootVec_succ' {i j : ℕ} (h : i < j) (hj : j + 1 < n + 1) : rootVec q qi qi n (j + 1) i =
    rootVec q qi qi n (j + 1) j * rootVec q qi qi n j i -
      q • (rootVec q qi qi n j i * rootVec q qi qi n (j + 1) j) := by
  refine ext_single fun a => ?_
  have hj0 : j < n + 1 := by omega
  have hi : i < n + 1 := by omega
  have hb : between j i (up (j + 1) (dn j a)) = between j i a :=
    sum_congr rfl fun l _ => by simp only [up, dn]; split_ifs <;> omega
  rw [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply]
  simp only [rootVec_single, map_smul, smul_smul, between_comm (j + 1), between_succ, pow_zero,
    mul_one, hb, between_step h, between_comm i j, ev_up _ hj0, ev_up _ hj, ev_dn _ hj0, ev_dn _ hi,
    if_true, if_neg (show ¬ i = j + 1 by omega), if_neg (show ¬ i = j by omega),
    if_neg (show ¬ j = i by omega), add_zero, Nat.sub_zero]
  have e1 : up (j + 1) (dn j (up j (dn i a))) = up (j + 1) (dn i a) := by rw [dn_up_self]
  rw [e1]
  by_cases h0 : ev j a = 0
  · rw [h0, qintOf_zero, zero_mul, mul_zero, zero_smul, sub_zero, zero_add, qintOf_one,
      add_zero, mul_one]
  · have e2 : up j (dn i (up (j + 1) (dn j a))) = up (j + 1) (dn i a) := by
      funext l
      have := ne_of_ev_ne h0 l
      simp only [up, dn]; split_ifs <;> omega
    rw [e2, ← sub_smul]
    congr 1
    linear_combination -(qintOf q qi (ev i a) * qi ^ between j i a) * qintOf_succ' q qi (ev j a)

/-! ### The R-matrix intertwines the coproduct and its opposite -/

/-- `Δᵒᵖ(E_p) = K_p ⊗ E_p + E_p ⊗ 1`. -/
noncomputable def colActEop (q qi : R) (n p : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (colK q qi n p ⊗ₜ[R] rootVec q qi q n p (p + 1)) +
    opT _ _ (rootVec q qi q n p (p + 1) ⊗ₜ[R] monOp id (fun _ => 1))

/-- `Δᵒᵖ(F_p) = 1 ⊗ F_p + F_p ⊗ K_p⁻¹`. -/
noncomputable def colActFop (q qi : R) (n p : ℕ) : Module.End R (Fock R n ⊗[R] Fock R n) :=
  opT _ _ (monOp id (fun _ => 1) ⊗ₜ[R] rootVec q qi qi n (p + 1) p) +
    opT _ _ (rootVec q qi qi n (p + 1) p ⊗ₜ[R] colK qi q n p)

/-- The exchange of the rows. -/
noncomputable abbrev rowFlip (R : Type u) [CommRing R] (n : ℕ) :
    Fock R n ⊗[R] Fock R n ≃ₗ[R] Fock R n ⊗[R] Fock R n :=
  TensorProduct.comm R (Fock R n) (Fock R n)

lemma flip_colActE (p : ℕ) (w : Fock R n ⊗[R] Fock R n) :
    rowFlip R n (colActEop q qi n p w) = colActE q qi n p (rowFlip R n w) := by
  induction w with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul x y => exact (map_add (rowFlip R n) _ _).trans rfl

lemma flip_colActF (p : ℕ) (w : Fock R n ⊗[R] Fock R n) :
    rowFlip R n (colActFop q qi n p w) = colActF q qi n p (rowFlip R n w) := by
  induction w with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul x y => exact (map_add (rowFlip R n) _ _).trans rfl

section Intertwine

variable (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2))
  (hu : ∀ n, IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)))
include hsi hu' hu

/-- An operator `c` that commutes with the rows and preserves the degrees of both rows satisfies
`τ R c = c τ R` on monomials. -/
lemma columnR_comm {c : Module.End R (Fock R n ⊗[R] Fock R n)}
    (hE : Commute (rowE (s ^ 2) (si ^ 2) n) c) (hF : Commute (rowF (s ^ 2) (si ^ 2) n) c)
    (a b : Fin (n + 1) → ℕ) {K : ℕ} (hK : ∑ l, a l + ∑ l, b l < K)
    {α β : R} {a₁ b₁ a₂ b₂ : Fin (n + 1) → ℕ}
    (hc : c (rowMon R a b) = α • rowMon R a₁ b₁ + β • rowMon R a₂ b₂)
    (h1 : α ≠ 0 → ∑ l, a₁ l = ∑ l, a l ∧ ∑ l, b₁ l = ∑ l, b l)
    (h2 : β ≠ 0 → ∑ l, a₂ l = ∑ l, a l ∧ ∑ l, b₂ l = ∑ l, b l) :
    rowFlip R n (columnR s si K n (c (rowMon R a b))) = c (rowFlip R n (columnR s si K n (rowMon R a b))) := by
  have hv : ∀ {γ : R} {a' b' : Fin (n + 1) → ℕ},
      (γ ≠ 0 → ∑ l, a' l = ∑ l, a l ∧ ∑ l, b' l = ∑ l, b l) →
      weylOp (rowRepn hsi hu' hu n) K (((∑ l, a l : ℕ) : ℤ) - (∑ l, b l : ℕ)) (γ • rowMon R a' b') =
        (-s ^ 2) ^ (∑ l, a l) • rowFlip R n (columnR s si K n (γ • rowMon R a' b')) := by
    intro γ a' b' h
    by_cases h0 : γ = 0
    · rw [h0, zero_smul]; simp only [map_zero, smul_zero]
    obtain ⟨e1, e2⟩ := h h0
    have := weylOp_eq_columnR (hsi := hsi) hu' hu K a' b' (by rwa [e1, e2])
    rw [e1, e2, rowDeg, diagOp_rowMon, e1] at this
    simp only [map_smul] at this ⊢
    rw [this, smul_comm]
  have h3 := map_weylOp (rowRepn hsi hu' hu n) (rowRepn hsi hu' hu n) c
    (fun x => (LinearMap.congr_fun hE.eq x).symm) (fun x => (LinearMap.congr_fun hF.eq x).symm) K
    (((∑ l, a l : ℕ) : ℤ) - (∑ l, b l : ℕ)) (rowMon R a b)
  have h4 := hv (γ := 1) (a' := a) (b' := b) fun _ => ⟨rfl, rfl⟩
  rw [one_smul] at h4
  have h5 := (hv h1).symm
  have h6 := (hv h2).symm
  have h7 : (-s ^ 2) ^ (∑ l, a l) • rowFlip R n (columnR s si K n (c (rowMon R a b))) =
      (-s ^ 2) ^ (∑ l, a l) • c (rowFlip R n (columnR s si K n (rowMon R a b))) := by
    rw [← map_smul c, ← h4, h3, hc, map_add, map_add, map_add, smul_add, h5, h6]
  have hs : IsUnit ((-s ^ 2) ^ (∑ l, a l)) :=
    ((isUnit_iff_exists_inv.2 ⟨si, hsi⟩).pow 2).neg.pow _
  exact hs.smul_left_cancel.1 h7

omit hsi hu' hu in
lemma sum_move {i j : ℕ} (hi : i < n + 1) (hj : j < n + 1) {a : Fin (n + 1) → ℕ} {c : R}
    (h : qintOf (s ^ 2) (si ^ 2) (ev j a) * c ≠ 0) : ∑ l, up i (dn j a) l = ∑ l, a l := by
  rw [sum_up i hi, sum_dn j hj a fun h0 => h (by rw [h0, qintOf_zero, zero_mul])]

/-- **`R Δ(E_p) = Δᵒᵖ(E_p) R`** on monomials of total degree less than the cut-off `K`. -/
theorem columnR_colActE {p : ℕ} (hp : p + 1 < n + 1) (a b : Fin (n + 1) → ℕ) {K : ℕ}
    (hK : ∑ l, a l + ∑ l, b l < K) :
    columnR s si K n (colActE (s ^ 2) (si ^ 2) n p (rowMon R a b)) =
      colActEop (s ^ 2) (si ^ 2) n p (columnR s si K n (rowMon R a b)) := by
  refine (rowFlip R n).injective ?_
  rw [flip_colActE]
  exact columnR_comm hsi hu' hu (rowE_colActE hp) (rowF_colActE hp) a b hK
    (colActE_rowMon p a b) (fun h => ⟨sum_move (by omega) hp h, rfl⟩)
    (fun h => ⟨rfl, sum_move (s := s) (si := si) (c := (1 : R)) (by omega) hp (by rwa [mul_one])⟩)

/-- **`R Δ(F_p) = Δᵒᵖ(F_p) R`** on monomials of total degree less than the cut-off `K`. -/
theorem columnR_colActF {p : ℕ} (hp : p + 1 < n + 1) (a b : Fin (n + 1) → ℕ) {K : ℕ}
    (hK : ∑ l, a l + ∑ l, b l < K) :
    columnR s si K n (colActF (s ^ 2) (si ^ 2) n p (rowMon R a b)) =
      colActFop (s ^ 2) (si ^ 2) n p (columnR s si K n (rowMon R a b)) := by
  refine (rowFlip R n).injective ?_
  rw [flip_colActF]
  exact columnR_comm hsi hu' hu (rowE_colActF hp) (rowF_colActF hp) a b hK
    (colActF_rowMon p a b) (fun h => ⟨sum_move (s := s) (si := si) (c := (1 : R)) hp (by omega) (by rwa [mul_one]), rfl⟩)
    (fun h => ⟨rfl, sum_move hp (by omega) (by rwa [mul_comm] at h)⟩)

end Intertwine

end QOU.Mass.QuantumSl2.Alg
