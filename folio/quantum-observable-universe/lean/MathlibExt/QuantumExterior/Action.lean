import MathlibExt.QuantumExterior.Flat

/-!
# The quantum groups act on the quantum exterior algebra

`QExt q n m` is a module algebra for the quantum group of the row index and for the one of the column
index. For neighbouring rows `s`, `t` the operator `rowOp` sends `z_{sj}` to `z_{tj}` and the other
generators to `0`, and

`rowOp (a b) = a (rowOp b) + (rowOp a) (rowK b)`,

where `rowK` scales the generators by the Cartan weights (`rowOp_mul`). This is the action of the
Chevalley generators through the coproduct `Δ(X) = X ⊗ K + 1 ⊗ X`. The column index is the same
through the exchange of the factors.

**Proof.** The operators `(u, v) ↦ (z u + X(z) v, K(z) v)` on pairs satisfy the relations of the
algebra (`IsQExt.pair`).

## Base ring (§7c)

Every commutative ring with a unit `q`, roots of unity and `q = 1` included.

-- Ref: [cautis-kamnitzer-morrison2014] §4.2.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumExterior

variable {R : Type*} [CommRing R] (q : Rˣ) {n m : ℕ} {A : Type*} [Ring A] [Algebra R A]

/-- The Cartan weight of the Chevalley pair `i`, `j`: `q⁻¹` in the row `j`, `q` in the row `i`. -/
def wt (i j x : Fin n) : R := if x = j then ((q⁻¹ : Rˣ) : R) else if x = i then q else 1

/-- The operator on pairs of the generator `z_{xc}`, for the shift of the row `s` to the row `t`. -/
def pairGen (w : Fin n → R) (s t : Fin n) (z : Fin n → Fin m → A) (x : Fin n) (c : Fin m) :
    Module.End R (A × A) where
  toFun v := (z x c * v.1 + if x = s then z t c * v.2 else 0, w x • (z x c * v.2))
  map_add' u v := by
    ext <;> simp only [Prod.fst_add, Prod.snd_add, mul_add] <;> (try split_ifs) <;> module
  map_smul' r v := by
    ext <;> simp only [Prod.smul_fst, Prod.smul_snd, mul_smul_comm, RingHom.id_apply] <;>
      (try split_ifs) <;> module

variable {q} {z : Fin n → Fin m → A}

theorem pairGen_apply (w : Fin n → R) (s t : Fin n) (x : Fin n) (c : Fin m) (v : A × A) :
    pairGen w s t z x c v
      = (z x c * v.1 + if x = s then z t c * v.2 else 0, w x • (z x c * v.2)) := rfl

local macro "normal" h:ident : tactic => `(tactic| (
  simp only [*, if_true, if_false, lt_irrefl, not_lt_of_gt, ne_of_lt, ne_of_gt, mul_add,
    mul_smul_comm, ← mul_assoc, ($h).sq, ($h).col, ($h).row, ($h).comm, ($h).cross, smul_mul_assoc,
    zero_mul, smul_zero, zero_add, add_zero, smul_smul, neg_mul, add_mul, smul_add, smul_neg,
    mul_neg, mul_zero, neg_neg, neg_add, one_smul, neg_zero, one_mul, mul_one]
  try
    have e : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
    generalize ((q⁻¹ : Rˣ) : R) = p at *
    match_scalars <;> grind))

/-- The rows `i`, `j` are neighbours, and `x` is one of them or away from both. -/
theorem row_cases {i j : Fin n} (hij : (j : ℕ) = i + 1) (x : Fin n) :
    x < i ∧ x < j ∨ x = i ∨ x = j ∨ i < x ∧ j < x := by
  simp only [Fin.lt_def, Fin.ext_iff]; omega

/-- Splits off the position of a row. -/
local macro "row " x:ident hij:ident : tactic => `(tactic|
  (rcases row_cases $hij $x with ⟨_, _⟩ | hx | hx | ⟨_, _⟩ <;> try subst hx))

local macro "pair_start" : tactic => `(tactic| (
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, LinearMap.zero_apply,
    LinearMap.neg_apply, LinearMap.add_apply, pairGen_apply]
  refine Prod.ext ?_ ?_ <;> simp only [Prod.smul_fst, Prod.smul_snd, Prod.fst_zero, Prod.snd_zero,
    Prod.fst_neg, Prod.snd_neg, Prod.fst_add, Prod.snd_add, wt]))

theorem IsQExt.pair_sq (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1) (hlt : i < j)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) (x : Fin n) (c : Fin m) :
    pairGen (wt q i j) s t z x c * pairGen (wt q i j) s t z x c = 0 := by
  pair_start <;> rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> row x hij <;> normal h

theorem IsQExt.pair_row (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1) (hlt : i < j)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) (x : Fin n) {c d : Fin m} (hcd : c < d) :
    pairGen (wt q i j) s t z x c * pairGen (wt q i j) s t z x d
      = (-(q : R)) • (pairGen (wt q i j) s t z x d * pairGen (wt q i j) s t z x c) := by
  pair_start <;> rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> row x hij <;> normal h

theorem IsQExt.pair_col (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1) (hlt : i < j)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) {x y : Fin n} (c : Fin m) (hxy : x < y) :
    pairGen (wt q i j) s t z x c * pairGen (wt q i j) s t z y c
      = (-(q : R)) • (pairGen (wt q i j) s t z y c * pairGen (wt q i j) s t z x c) := by
  pair_start <;> rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> row x hij <;> row y hij <;>
    first | (exfalso; omega) | normal h

theorem IsQExt.pair_comm (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1) (hlt : i < j)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) {x y : Fin n} {c d : Fin m} (hxy : x < y) (hcd : c < d) :
    pairGen (wt q i j) s t z x c * pairGen (wt q i j) s t z y d
      = -(pairGen (wt q i j) s t z y d * pairGen (wt q i j) s t z x c) := by
  pair_start <;> rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> row x hij <;> row y hij <;>
    first | (exfalso; omega) | normal h

theorem IsQExt.pair_cross (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1) (hlt : i < j)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) {x y : Fin n} {c d : Fin m} (hxy : x < y) (hcd : d < c) :
    pairGen (wt q i j) s t z x c * pairGen (wt q i j) s t z y d
      = -(pairGen (wt q i j) s t z y d * pairGen (wt q i j) s t z x c)
        + ((q : R) - ((q⁻¹ : Rˣ) : R)) •
          (pairGen (wt q i j) s t z x d * pairGen (wt q i j) s t z y c) := by
  pair_start <;> rcases hst with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> row x hij <;> row y hij <;>
    first | (exfalso; omega) | normal h

/-- **The operators on pairs satisfy the relations again.** -/
theorem IsQExt.pair (h : IsQExt q z) {i j s t : Fin n} (hij : (j : ℕ) = i + 1)
    (hst : s = i ∧ t = j ∨ s = j ∧ t = i) : IsQExt q (pairGen (wt q i j) s t z) :=
  have hlt : i < j := by rw [Fin.lt_def]; omega
  ⟨h.pair_sq hij hlt hst, h.pair_col hij hlt hst, h.pair_row hij hlt hst, h.pair_comm hij hlt hst,
    h.pair_cross hij hlt hst⟩

/-- Scaling the rows keeps the relations. -/
theorem IsQExt.scale (h : IsQExt q z) (w : Fin n → R) : IsQExt q fun x c => w x • z x c where
  sq x c := by simp only [smul_mul_smul_comm, h.sq, smul_zero]
  col c hxy := by simp only [smul_mul_smul_comm, h.col c hxy]; module
  row x _ _ hcd := by simp only [smul_mul_smul_comm, h.row x hcd]; module
  comm hxy hcd := by simp only [smul_mul_smul_comm, h.comm hxy hcd]; module
  cross hxy hcd := by simp only [smul_mul_smul_comm, h.cross hxy hcd]; module

/-! ## The operators on the algebra -/

/-- **The Cartan operators of the row index**: `z_{xc} ↦ w_x z_{xc}`, an algebra map. -/
noncomputable def rowK (w : Fin n → R) : QExt q n m →ₐ[R] QExt q n m := lift (isQExt_gen.scale w)

@[simp] theorem rowK_gen (w : Fin n → R) (x : Fin n) (c : Fin m) :
    rowK w (gen q x c) = w x • gen q x c := by simp [rowK]

/-- A Chevalley move: from the row `s` to the row `t`, where `{s, t} = {i, i + 1}`. -/
structure Move (n : ℕ) where
  /-- the lower row -/
  i : Fin n
  /-- the upper row -/
  j : Fin n
  /-- the source -/
  s : Fin n
  /-- the target -/
  t : Fin n
  succ : (j : ℕ) = i + 1
  ends : s = i ∧ t = j ∨ s = j ∧ t = i

/-- The action on pairs. -/
noncomputable def pairHom (μ : Move n) :
    QExt q n m →ₐ[R] Module.End R (QExt q n m × QExt q n m) :=
  lift (isQExt_gen.pair μ.succ μ.ends)

/-- **The Chevalley operators of the row index**: `z_{sc} ↦ z_{tc}`, and the other generators go to
`0`. -/
noncomputable def rowOp (μ : Move n) : Module.End R (QExt q n m) where
  toFun a := (pairHom μ a (0, 1)).1
  map_add' a b := by rw [map_add]; rfl
  map_smul' r a := by rw [map_smul]; rfl

/-- The Cartan weight of a move. -/
def Move.wt (q : Rˣ) (μ : Move n) : Fin n → R := QuantumExterior.wt q μ.i μ.j

theorem pairHom_apply (μ : Move n) (a : QExt q n m) (u v : QExt q n m) :
    pairHom μ a (u, v) = (a * u + rowOp μ a * v, rowK (μ.wt q) a * v) := by
  have hr : ∀ (a : QExt q n m) (v : QExt q n m × QExt q n m) (c : QExt q n m),
      pairHom μ a (v.1 * c, v.2 * c) = ((pairHom μ a v).1 * c, (pairHom μ a v).2 * c) := by
    intro a
    induction a using QuantumExterior.induction with
    | hs r => intro v c; simp [Algebra.algebraMap_eq_smul_one, Prod.smul_def]
    | hg x j =>
      intro v c
      simp only [pairHom, lift_gen, pairGen_apply, add_mul, smul_mul_assoc, mul_assoc]
      split_ifs <;> simp [mul_assoc]
    | hm a b ha hb => intro v c; simp only [map_mul, Module.End.mul_apply, hb, ha]
    | ha a b ha hb =>
      intro v c; simp only [map_add, LinearMap.add_apply, ha, hb, Prod.fst_add, Prod.snd_add, add_mul]
      rfl
  have h1 : ∀ a u : QExt q n m, pairHom μ a (u, 0) = (a * u, 0) := by
    intro a
    induction a using QuantumExterior.induction with
    | hs r => intro u; simp [Algebra.algebraMap_eq_smul_one, Prod.smul_def]
    | hg x j => intro u; simp [pairHom, pairGen_apply]
    | hm a b ha hb => intro u; simp only [map_mul, Module.End.mul_apply, hb, ha, mul_assoc]
    | ha a b ha hb =>
      intro u; simp only [map_add, LinearMap.add_apply, ha, hb, Prod.mk_add_mk, add_mul, add_zero]
  have h2 : ∀ a : QExt q n m, (pairHom μ a (0, 1)).2 = rowK (μ.wt q) a := by
    intro a
    induction a using QuantumExterior.induction with
    | hs r => simp [Algebra.algebraMap_eq_smul_one]
    | hg x j => simp [pairHom, pairGen_apply, Move.wt]
    | hm a b ha hb =>
      have : pairHom μ b (0, 1) = ((pairHom μ b (0, 1)).1, 0) + (0 * rowK (μ.wt q) b,
          1 * rowK (μ.wt q) b) := by rw [← hb]; simp
      rw [map_mul, Module.End.mul_apply, this, map_add, h1, hr a (0, 1), map_mul, ← ha]
      simp
    | ha a b ha hb => simp only [map_add, LinearMap.add_apply, Prod.snd_add, ha, hb]
  have e : ((u, v) : QExt q n m × QExt q n m) = (u, 0) + (0 * v, 1 * v) := by simp
  rw [e, map_add, h1, hr a (0, 1), h2]
  simp [rowOp]

/-- **The coproduct rule**: the algebra is a module algebra for `Δ(X) = X ⊗ K + 1 ⊗ X`. -/
theorem rowOp_mul (μ : Move n) (a b : QExt q n m) :
    rowOp μ (a * b) = a * rowOp μ b + rowOp μ a * rowK (μ.wt q) b := by
  have h : pairHom μ (a * b) (0, 1) = pairHom μ a (pairHom μ b (0, 1)) := by
    rw [map_mul, Module.End.mul_apply]
  simp only [pairHom_apply] at h
  simpa using congrArg Prod.fst h

@[simp] theorem rowOp_one (μ : Move n) : rowOp μ (1 : QExt q n m) = 0 := by simp [rowOp]

@[simp] theorem rowOp_gen (μ : Move n) (x : Fin n) (c : Fin m) :
    rowOp μ (gen q x c) = if x = μ.s then gen q μ.t c else 0 := by
  simp [rowOp, pairHom, pairGen_apply]

end MathlibExt.QuantumExterior
