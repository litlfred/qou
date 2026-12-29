import QOU.QuantumGroup.QuantumPlaneCoactionSpectrum
import QOU.FluidDynamics.q_ns_haar_field_invariance_full

/-!
# Schur orthogonality of the coaction coefficients across degrees

The coaction of `O_q(SU(2))` on the quantum plane has matrix coefficients `t_{ab,j} = mc a b j`
(`QuantumPlaneCoactionSpectrum`): the `j`-th coefficient of `x^a y^b`, of degree `k = a + b`.
Here, over a commutative ring:

* `IsInvariant`: a functional `h` with `h ∘ X₊ = 0`, `h ∘ X₋ = 0` and `h ∘ θ_{u,v} = h` for every
  torus automorphism. The Haar state is one (`haarState_isInvariant` in
  `q_ns_component_haar_biorth`).
* `IsInvariant.transpose`: `h(x · X₊X₋ y) = q² h(X₋X₊ x · K² y)`, from the twisted Leibniz rules.
* `IsRow.lapPM`, `IsRow.lapMP`, `IsRow.K_eq`: a row of coefficients consists of eigenvectors of
  `X₊X₋`, `X₋X₊` and `K`, with eigenvalues read off from the ladder.
* `IsInvariant.eq_zero_of_weight`: `h(x y) = 0` unless the torus weights of `x` and `y` cancel.
* `eig_ne`, via `sym_prod_ne`: for weights that cancel, the two sides of the transpose identity
  differ by a unit times `(q^{k+1} + q^{-k-1}) - (q^{k'+1} + q^{-k'-1})`, the difference of the
  Casimir eigenvalues, which vanishes only for `k = k'`.
* `mc_mul_eq_zero`: **over a domain in which `q` is not a root of unity, every invariant
  functional kills `t_{ab,j} · t_{a'b',j'}` when `a + b ≠ a' + b'`.**

So coefficients of different spin are orthogonal for the Haar state; with `mc_eq_F` (the
little q-Jacobi form of every entry) this is the orthogonality of the little q-Jacobi entries
across degrees. Not stated here: the pairing within one degree (it needs the antipode and gives
the weights `1/[k+1]`).

Ring-first; no measured value.
-/

namespace QOU.QuantumGroup.QuantumPlaneSchurOrthogonality

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.QuantumPlaneCoactionSpectrum

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "qi" => (((q⁻¹ : Rˣ) : R))

/-! ## Torus weights -/

theorem torus_generators (u v : Rˣ) :
    torusScaleAlgHom q u v (α q) = (u : R) • α q ∧ torusScaleAlgHom q u v (β q) = (v : R) • β q ∧
    torusScaleAlgHom q u v (γ q) = ((v⁻¹ : Rˣ) : R) • γ q ∧
    torusScaleAlgHom q u v (δ q) = ((u⁻¹ : Rˣ) : R) • δ q := by
  simp [torusScaleAlgHom]

theorem torus_pow_smul (u v : Rˣ) {x : OqSU2 R q} {c : R}
    (hx : torusScaleAlgHom q u v x = c • x) (n : ℕ) :
    torusScaleAlgHom q u v (x ^ n) = c ^ n • x ^ n := by
  rw [map_pow, hx, smul_pow]

/-- A PBW monomial of weight `(e₁, e₂)` is a torus eigenvector, of eigenvalue `u^{e₁} v^{e₂}`. -/
theorem torus_pbwMono (u v : Rˣ) (i : MonoIdx) :
    torusScaleAlgHom q u v (pbwMono q i) =
      ((u ^ i.1 * v ^ ((i.2.1 : ℤ) - i.2.2) : Rˣ) : R) • pbwMono q i := by
  obtain ⟨ga, gb, gg, gd⟩ := torus_generators q u v
  obtain ⟨e, s, t⟩ := i
  have hY : torusScaleAlgHom q u v (monoY q s t) =
      ((v ^ ((s : ℤ) - t) : Rˣ) : R) • monoY q s t := by
    rw [monoY, map_mul, torus_pow_smul q u v gb, torus_pow_smul q u v gg, smul_mul_smul_comm,
      ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_mul, zpow_sub,
      zpow_natCast, zpow_natCast, inv_pow]
  simp only [pbwMono]
  split_ifs with he
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, e = n := ⟨e.toNat, (Int.toNat_of_nonneg he).symm⟩
    rw [Int.toNat_natCast, monoA, map_mul, torus_pow_smul q u v ga, hY, smul_mul_smul_comm,
      ← Units.val_pow_eq_pow_val, ← Units.val_mul, zpow_natCast]
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, -e = n := ⟨(-e).toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
    rw [hn, Int.toNat_natCast, monoD, map_mul, torus_pow_smul q u v gd, hY, smul_mul_smul_comm,
      ← Units.val_pow_eq_pow_val, ← Units.val_mul]
    congr 3
    rw [show e = -(n : ℤ) by omega, zpow_neg, zpow_natCast, inv_pow]

theorem torus_of_InW (u v : Rˣ) {e₁ e₂ : ℤ} {x : OqSU2 R q} (hx : InW q e₁ e₂ x) :
    torusScaleAlgHom q u v x = ((u ^ e₁ * v ^ e₂ : Rˣ) : R) • x := by
  induction hx with
  | zero => simp
  | add _ _ ihx ihy => rw [map_add, ihx, ihy, smul_add]
  | smul r _ ih => rw [map_smul, ih, smul_comm]
  | mono i h1 h2 => rw [torus_pbwMono, h1, h2]


/-! ## Invariant functionals and the transpose of `X₊X₋` -/

/-- A functional killed by both off-diagonal fields and invariant under the torus. The Haar state
is one (`haarState_isInvariant`). -/
structure IsInvariant (h : OqSU2 R q → R) : Prop where
  add : ∀ x y, h (x + y) = h x + h y
  smul : ∀ (r : R) x, h (r • x) = r * h x
  plus : ∀ x, h (fieldPlus q x) = 0
  minus : ∀ x, h (fieldMinus q x) = 0
  torus : ∀ u v x, h (torusScaleAlgHom q u v x) = h x

theorem IsInvariant.map_zero {h : OqSU2 R q → R} (hh : IsInvariant q h) : h 0 = 0 := by
  simpa using hh.smul 0 0

theorem K_fieldMinus (y : OqSU2 R q) :
    K q (fieldMinus q y) = ((q : R) * q) • fieldMinus q (K q y) := by
  have := QOU.FluidDynamics.HaarFieldInvarianceFull.torus_fieldMinus q q⁻¹ q⁻¹⁻¹ y
  simpa [K] using this

/-- **`X₊X₋` moved across an invariant functional**: `h(x · X₊X₋ y) = q² h(X₋X₊ x · K² y)`. -/
theorem IsInvariant.transpose {h : OqSU2 R q → R} (hh : IsInvariant q h) (x y : OqSU2 R q) :
    h (x * fieldPlus q (fieldMinus q y)) =
      (q : R) * q * h (fieldMinus q (fieldPlus q x) * K q (K q y)) := by
  have e1 := hh.plus (x * fieldMinus q y)
  rw [fieldPlus_mul, hh.add, K_fieldMinus, mul_smul_comm, hh.smul] at e1
  have e2 := hh.minus (fieldPlus q x * K q y)
  rw [fieldMinus_mul, hh.add] at e2
  linear_combination e1 - (q : R) * q * e2

/-! ## The ladder of a row, read as eigenvalues -/

theorem qi_pow_mul_pow (n : ℕ) : qi ^ n * (q : R) ^ n = 1 := by
  rw [← mul_pow, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_pow]

theorem sym_mul_sub (n : ℕ) : ((q : R) - qi) * sym (q : R) qi n = (q : R) ^ n - qi ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sym_succ, mul_add, mul_left_comm, ih, pow_succ, pow_succ]
    ring

variable {q}

theorem IsRow.lapPM {k : ℕ} {c : ℕ → OqSU2 R q} (hc : IsRow q k c) (j : ℕ) :
    fieldPlus q (fieldMinus q (c j)) =
      (sym (q : R) qi (j + 1) * ((q : R) ^ (j + 1) * qi ^ (k - j) * sym (q : R) qi (k - j))) • c j := by
  rcases Nat.lt_or_ge j k with hj | hj
  · obtain ⟨n, rfl⟩ : ∃ n, k = j + n + 1 := ⟨k - j - 1, by omega⟩
    rw [hc.minus, map_smul, hc.plus j n rfl, smul_smul, show j + n + 1 - j = n + 1 by omega]
  · rw [hc.minus, hc.vanish (j + 1) (by omega), smul_zero, map_zero,
      show k - j = 0 by omega, sym_zero, mul_zero, mul_zero, zero_smul]

theorem IsRow.lapMP {k : ℕ} {c : ℕ → OqSU2 R q} (hc : IsRow q k c) {j : ℕ} (hj : j ≤ k) :
    fieldMinus q (fieldPlus q (c j)) =
      (sym (q : R) qi j * ((q : R) ^ j * qi ^ (k + 1 - j) * sym (q : R) qi (k + 1 - j))) • c j := by
  rcases j with _ | i
  · rw [hc.plus_zero, map_zero, sym_zero, zero_mul, zero_smul]
  · obtain ⟨n, rfl⟩ : ∃ n, k = i + n + 1 := ⟨k - i - 1, by omega⟩
    rw [hc.plus i n rfl, map_smul, hc.minus, smul_smul, show i + n + 1 + 1 - (i + 1) = n + 1 by omega]
    congr 1; ring

theorem IsRow.K_eq {k : ℕ} {c : ℕ → OqSU2 R q} (hc : IsRow q k c) {j : ℕ} (hj : j ≤ k) :
    K q (c j) = ((q : R) ^ j * qi ^ (k - j)) • c j :=
  hc.wt j (k - j) (by omega)

/-! ## Separation of the eigenvalues -/

variable (q)

theorem pow_inj [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1) {x y : ℕ}
    (h : (q : R) ^ x = (q : R) ^ y) : x = y := by
  wlog hxy : x ≤ y generalizing x y
  · exact (this h.symm (by omega)).symm
  obtain ⟨d, rfl⟩ : ∃ d, y = x + d := ⟨y - x, by omega⟩
  rcases Nat.eq_zero_or_pos d with hd | hd
  · omega
  exfalso
  refine hq d hd ?_
  have hu : IsUnit ((q : R) ^ x) := q.isUnit.pow x
  apply hu.mul_left_cancel
  rw [mul_one, ← pow_add, ← h]

/-- If `A + C = B + D`, then `[A][B] = [C][D]` forces `A + B = C + D` (over a domain, `q` not a
root of unity, `0 < A`): `(q − q⁻¹)²([A][B] − [C][D]) = q^{A+B} + q^{−A−B} − q^{C+D} − q^{−C−D}`. -/
theorem sym_prod_ne [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1) {A B C D : ℕ}
    (hx : A + C = B + D) (hA : 0 < A) (hST : A + B ≠ C + D) :
    sym (q : R) qi A * sym (q : R) qi B ≠ sym (q : R) qi C * sym (q : R) qi D := by
  intro h
  have hsub : ((q : R) ^ A - qi ^ A) * ((q : R) ^ B - qi ^ B) =
      ((q : R) ^ C - qi ^ C) * ((q : R) ^ D - qi ^ D) := by
    rw [← sym_mul_sub, ← sym_mul_sub, ← sym_mul_sub, ← sym_mul_sub]
    linear_combination ((q : R) - qi) ^ 2 * h
  have e1 := qi_pow_mul_pow q A
  have e2 := qi_pow_mul_pow q B
  have e3 := qi_pow_mul_pow q C
  have e4 := qi_pow_mul_pow q D
  have e5 : (q : R) ^ A * (q : R) ^ C = (q : R) ^ B * (q : R) ^ D := by
    rw [← pow_add, ← pow_add, hx]
  have key : ((q : R) ^ A * (q : R) ^ B - (q : R) ^ C * (q : R) ^ D) *
      ((q : R) ^ A * (q : R) ^ B * (q : R) ^ C * (q : R) ^ D - 1) = 0 := by
    generalize (q : R) ^ A = a at *
    generalize qi ^ A = ai at *
    generalize (q : R) ^ B = b at *
    generalize qi ^ B = bi at *
    generalize (q : R) ^ C = c at *
    generalize qi ^ C = ci at *
    generalize (q : R) ^ D = d at *
    generalize qi ^ D = di at *
    linear_combination (a * b * c * d) * hsub + (b * c * d * (b - bi)) * e1
      + (c * d * (a - 1) * (a + 1)) * e2 + (-(a * b * d * (d - di))) * e3
      + (-(a * b * (c - 1) * (c + 1))) * e4 + (a * d - b * c) * e5
  rcases mul_eq_zero.mp key with h1 | h1
  · rw [← pow_add, ← pow_add] at h1
    exact hST (pow_inj q hq (sub_eq_zero.mp h1))
  · refine hq (A + B + C + D) (by omega) ?_
    rw [pow_add, pow_add, pow_add]
    exact sub_eq_zero.mp h1

/-- **The eigenvalue gap.** With `k = j + n`, `k' = j' + n'` and total weight zero
(`n + n' = j + j'`), the two sides of the transpose identity differ unless `k = k'`. -/
theorem eig_ne [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1) {j n j' n' : ℕ}
    (hc : n + n' = j + j') (hk : j' + n' ≠ j + n) :
    sym (q : R) qi (j' + 1) * ((q : R) ^ (j' + 1) * qi ^ n' * sym (q : R) qi n') ≠
      (q : R) * q * (sym (q : R) qi j * ((q : R) ^ j * qi ^ (n + 1) * sym (q : R) qi (n + 1))) *
        (((q : R) ^ j' * qi ^ n') * ((q : R) ^ j' * qi ^ n')) := by
  intro heq
  apply sym_prod_ne q hq (A := j' + 1) (B := n') (C := j) (D := n + 1)
    (by omega : j' + 1 + j = n' + (n + 1)) (by omega) (by omega : j' + 1 + n' ≠ j + (n + 1))
  have hU : IsUnit ((q : R) * q * (q : R) ^ j * (q : R) ^ j' * (q : R) ^ j') :=
    (((q.isUnit.mul q.isUnit).mul (q.isUnit.pow j)).mul (q.isUnit.pow j')).mul (q.isUnit.pow j')
  apply hU.mul_left_cancel
  rw [show (q : R) ^ (j' + 1) = (q : R) ^ j' * q from pow_succ _ _,
    show qi ^ (n + 1) = qi ^ n * qi from pow_succ _ _] at heq
  have h1 := qi_pow_mul_pow q n'
  have h2 := qi_pow_mul_pow q n
  have h3 : qi * (q : R) = 1 := by simp
  have h4 : (q : R) ^ n * (q : R) ^ n' = (q : R) ^ j * (q : R) ^ j' := by
    rw [← pow_add, ← pow_add, hc]
  linear_combination ((q : R) ^ n * q * (q : R) ^ n' * (q : R) ^ n') * heq
    + ((q : R) ^ n * (q : R) ^ j' * q ^ 2 * (-(sym (q : R) qi (j' + 1) * sym (q : R) qi n') * (q : R) ^ n'
      + sym (q : R) qi j * sym (q : R) qi (n + 1) * (q : R) ^ j * qi ^ n * (q : R) ^ j' * (q : R) ^ n'
        * qi ^ n' * q * qi
      + sym (q : R) qi j * sym (q : R) qi (n + 1) * (q : R) ^ j * qi ^ n * (q : R) ^ j' * q * qi)) * h1
    + (sym (q : R) qi j * sym (q : R) qi (n + 1) * (q : R) ^ j * ((q : R) ^ j') ^ 2 * q ^ 3 * qi) * h2
    + (sym (q : R) qi j * sym (q : R) qi (n + 1) * (q : R) ^ j * ((q : R) ^ j') ^ 2 * q ^ 2) * h3
    + (-(sym (q : R) qi (j' + 1) * sym (q : R) qi n') * (q : R) ^ j' * q ^ 2) * h4

theorem zpow_ne_one (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1) {w : ℤ} (hw : w ≠ 0) :
    ((q ^ w : Rˣ) : R) ≠ 1 := by
  intro h
  rcases w with n | n
  · refine hq n (Nat.pos_of_ne_zero fun h0 => hw (by simp [h0])) ?_
    simpa using h
  · refine hq (n + 1) (by omega) ?_
    have h3 : ((q ^ (n + 1) : Rˣ) : R) = 1 := by
      have := (q ^ (n + 1)).mul_inv
      rwa [show ((q ^ (n + 1))⁻¹ : Rˣ) = q ^ Int.negSucc n from (zpow_negSucc q n).symm, h,
        mul_one] at this
    simpa using h3

variable {q}

/-- **Weights must cancel.** If `x`, `y` have torus weights whose sum is not zero, every
torus-invariant functional kills `x y`. -/
theorem IsInvariant.eq_zero_of_weight [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1)
    {h : OqSU2 R q → R} (hh : IsInvariant q h) {e₁ e₂ f₁ f₂ : ℤ} {x y : OqSU2 R q}
    (hx : InW q e₁ e₂ x) (hy : InW q f₁ f₂ y) (hw : e₁ + f₁ ≠ 0 ∨ e₂ + f₂ ≠ 0) :
    h (x * y) = 0 := by
  have step : ∀ u v : Rˣ, ((u ^ (e₁ + f₁) * v ^ (e₂ + f₂) : Rˣ) : R) * h (x * y) = h (x * y) := by
    intro u v
    have e := hh.torus u v (x * y)
    rw [map_mul, torus_of_InW q u v hx, torus_of_InW q u v hy, smul_mul_smul_comm, hh.smul,
      ← Units.val_mul] at e
    rw [zpow_add, zpow_add, mul_mul_mul_comm (u ^ e₁)]; exact e
  rcases hw with hw | hw
  · have := step q 1
    simp only [one_zpow, mul_one] at this
    have h0 : (((q ^ (e₁ + f₁) : Rˣ) : R) - 1) * h (x * y) = 0 := by linear_combination this
    exact (mul_eq_zero.mp h0).resolve_left (sub_ne_zero.mpr (zpow_ne_one q hq hw))
  · have := step 1 q
    simp only [one_zpow, one_mul] at this
    have h0 : (((q ^ (e₂ + f₂) : Rˣ) : R) - 1) * h (x * y) = 0 := by linear_combination this
    exact (mul_eq_zero.mp h0).resolve_left (sub_ne_zero.mpr (zpow_ne_one q hq hw))

/-- **Schur orthogonality across degrees.** Over a domain in which `q` is not a root of unity,
every functional killed by `X₊`, `X₋` and invariant under the torus (the Haar state is one) kills
`t_{ab,j} · t_{a'b',j'}` whenever the degrees `a + b` and `a' + b'` differ. -/
theorem mc_mul_eq_zero [IsDomain R] (hq : ∀ n : ℕ, 0 < n → (q : R) ^ n ≠ 1)
    {h : OqSU2 R q → R} (hh : IsInvariant q h) {a b a' b' : ℕ} (hk : a + b ≠ a' + b')
    (j j' : ℕ) : h (mc (q := q) a b j * mc (q := q) a' b' j') = 0 := by
  have rx := mc_isRow (q := q) a b
  have ry := mc_isRow (q := q) a' b'
  rcases Nat.lt_or_ge (a + b) j with hj | hj
  · rw [rx.vanish j hj, zero_mul, hh.map_zero]
  rcases Nat.lt_or_ge (a' + b') j' with hj' | hj'
  · rw [ry.vanish j' hj', mul_zero, hh.map_zero]
  by_cases hw : ((a : ℤ) - j) + ((a' : ℤ) - j') ≠ 0 ∨ ((j : ℤ) - b) + ((j' : ℤ) - b') ≠ 0
  · exact hh.eq_zero_of_weight hq (mc_mem_W q a b j) (mc_mem_W q a' b' j') hw
  push_neg at hw
  obtain ⟨n, hn⟩ : ∃ n, a + b = j + n := ⟨a + b - j, by omega⟩
  obtain ⟨n', hn'⟩ : ∃ n', a' + b' = j' + n' := ⟨a' + b' - j', by omega⟩
  have T := IsInvariant.transpose q hh (mc (q := q) a b j) (mc (q := q) a' b' j')
  rw [IsRow.lapPM ry j', IsRow.lapMP rx hj, IsRow.K_eq ry hj', map_smul, IsRow.K_eq ry hj', smul_smul,
    mul_smul_comm, smul_mul_smul_comm, hh.smul, hh.smul,
    show a' + b' - j' = n' by omega, show a + b + 1 - j = n + 1 by omega] at T
  have hne := eig_ne q hq (j := j) (n := n) (j' := j') (n' := n') (by omega) (by omega)
  have h0 : (sym (q : R) qi (j' + 1) * ((q : R) ^ (j' + 1) * qi ^ n' * sym (q : R) qi n') -
      (q : R) * q * (sym (q : R) qi j * ((q : R) ^ j * qi ^ (n + 1) * sym (q : R) qi (n + 1))) *
        (((q : R) ^ j' * qi ^ n') * ((q : R) ^ j' * qi ^ n'))) *
      h (mc (q := q) a b j * mc (q := q) a' b' j') = 0 := by
    linear_combination T
  exact (mul_eq_zero.mp h0).resolve_left (sub_ne_zero.mpr hne)

end QOU.QuantumGroup.QuantumPlaneSchurOrthogonality
