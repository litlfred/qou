/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The Jucys–Murphy spectral theorem, ring-first

A `JMTower` is a tower of generators `s_i` with `s_i² = (q − q⁻¹) s_i + 1`, far commutation, the
braid relation below `bound`, and Jucys–Murphy elements `L_0 = 1`, `L_{i+1} = s_i L_i s_i`, which
commute with each other and with the `s_i` they do not touch (`L_j` for `j ≤ bound`). The bound
lets a finite Hecke algebra `H_n` be a tower (`heckeTower`, with `s_i = q` past the window);
results hold at levels `≤ bound + 1`. The base is any commutative ring in which
`q^{2d} − 1` is a unit for every `d ≠ 0` (`hgen`); no field, no division, no matrices.

* `adj_zero`, `rowcol_zero`, `swap_ne`: the local rules on joint eigenvectors. Equal neighbouring
  contents give `0`; the pattern `(c, c ± 1, c)` gives `0` (row and column relations against the
  braid relation); the intertwiner `Φ_k` is invertible on contents at distance `≥ 2`.
* `spec_isCont`: so the joint spectrum is a set of content vectors (Okounkov–Vershik,
  `CableContentVectors.isCont_of_localRules`).
* `CH_all`: by induction on `n`, `L_n` acts on every joint eigenspace of `L_0, …, L_{n−1}` through
  a polynomial with simple roots. The step pulls the nodal polynomial across `Φ_n`, uses
  `Φ_n² = −(L_n − q² L_{n+1})(L_n − q⁻² L_{n+1})`, and drops the nodes that are not content
  vectors; the two new nodes `c ± 1` are then distinct from the old ones
  (`not_adjacent_nodes`).
* `proj`, `sum_proj`, `proj_mul_proj`, `JE_proj`, `proj_eq_zero`: the projectors
  `π_v = ℓ_{v_{n−1}}(L_{n−1}) ⋯ ℓ_{v_0}(L_0)` (Lagrange components over `[−k, k]`) add up to
  `1`, are orthogonal idempotents, satisfy `L_k π_v = q^{2 v_k} π_v`, and vanish unless `v`
  is a content vector.

-- Ref: [okounkov-vershik1996] A. Okounkov, A. Vershik, Selecta Math. 2 (1996) 581–605.
-/
import QOU.MassTheory.MTower.CableJMBranching
import QOU.MassTheory.MTower.CableContentVectors

namespace QOU.MassTheory.MTower.CableJMSpectrum
open Polynomial Finset
open QOU.MassTheory.MTower.CableIntertwinerUnits QOU.MassTheory.MTower.CableJMSpectrumStep
open QOU.MassTheory.MTower.CableJMBranching QOU.MassTheory.MTower.CableContentVectors

variable {R : Type*} [CommRing R]

/-- A braided tower with Jucys–Murphy elements: `s_i² = (q − q⁻¹) s_i + 1`, braid relation,
`L_0 = 1`, `L_{i+1} = s_i L_i s_i`, the `L` commute, and `s_i` commutes with `L_j`, `j ∉ {i, i+1}`. -/
structure JMTower (R : Type*) [CommRing R] (B : Type*) [Ring B] [Algebra R B] where
  q : R
  qi : R
  hq : q * qi = 1
  s : ℕ → B
  L : ℕ → B
  quad : ∀ i, s i * s i = (q - qi) • s i + 1
  bound : ℕ
  braid : ∀ i, i + 1 < bound → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  far : ∀ i j, i + 2 ≤ j → s i * s j = s j * s i
  L0 : L 0 = 1
  Lsucc : ∀ i, L (i + 1) = s i * L i * s i
  Lcomm : ∀ i j, L i * L j = L j * L i
  sL : ∀ i j, j ≠ i → j ≠ i + 1 → j ≤ bound → s i * L j = L j * s i

variable {B : Type*} [Ring B] [Algebra R B] (T : JMTower R B)

namespace JMTower

/-- `q²` as a unit. -/
def Q2 : Rˣ := (Units.mkOfMulEqOne T.q T.qi T.hq) ^ 2

/-- The eigenvalue of content `d`: `q^{2d}`. -/
def ev (d : ℤ) : R := ((T.Q2 ^ d : Rˣ) : R)

theorem ev_add (a b : ℤ) : T.ev (a + b) = T.ev a * T.ev b := by
  simp [ev, zpow_add]

theorem ev_zero : T.ev 0 = 1 := by simp [ev]

theorem ev_one : T.ev 1 = T.q ^ 2 := by simp [ev, Q2]

theorem ev_neg_one : T.ev (-1) = T.qi ^ 2 := by
  have h : T.ev 1 * T.ev (-1) = 1 := by rw [← ev_add]; simp [ev_zero]
  rw [ev_one] at h
  calc T.ev (-1) = (T.q * T.qi) ^ 2 * T.ev (-1) := by rw [T.hq]; ring
    _ = T.qi ^ 2 * (T.q ^ 2 * T.ev (-1)) := by ring
    _ = T.qi ^ 2 := by rw [h, mul_one]

theorem isUnit_ev (d : ℤ) : IsUnit (T.ev d) := Units.isUnit _

/-- Joint eigenvector on the first `m` Jucys–Murphy elements with content vector `w`. -/
def JE (m : ℕ) (w : ℕ → ℤ) (x : B) : Prop := ∀ k < m, T.L k * x = T.ev (w k) • x


/-- The intertwiner at `k`. -/
def Φ (k : ℕ) : B := phi (T.q - T.qi) (T.s k) (T.L k) (T.L (k + 1))

theorem rl (k : ℕ) : T.s k * T.L k = T.L (k + 1) * T.s k - (T.q - T.qi) • T.L (k + 1) :=
  rel_left _ _ _ _ (T.quad k) (T.Lsucc k)

theorem rr (k : ℕ) : T.s k * T.L (k + 1) = T.L k * T.s k + (T.q - T.qi) • T.L (k + 1) :=
  rel_right _ _ _ _ (T.quad k) (T.Lsucc k)

theorem Φ_comm_L {k j : ℕ} (h1 : j ≠ k) (h2 : j ≠ k + 1) (hj : j ≤ T.bound) :
    T.Φ k * T.L j = T.L j * T.Φ k := by
  unfold Φ phi
  have e1 := T.sL k j h1 h2 hj
  have e2 := T.Lcomm k j
  have e3 := T.Lcomm (k + 1) j
  simp only [add_mul, mul_add, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, e2, e3]
  rw [← mul_assoc, e1, mul_assoc, ← mul_assoc (T.s k), e1, mul_assoc]

/-- **Intertwiners move joint eigenvectors** to the swapped content vector. -/
theorem JE_Φ {m : ℕ} (hm : m ≤ T.bound + 1) {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) {k : ℕ}
    (hk : k + 1 < m) :
    T.JE m (sw k w) (T.Φ k * x) := by
  intro j hj
  have hα := hx k (by omega)
  have hβ := hx (k + 1) hk
  have he := phi_eigen (T.rl k) (T.rr k) (T.Lcomm k (k + 1)) hα hβ
  by_cases h1 : j = k
  · subst h1; rw [sw_apply_left]; exact he.1
  by_cases h2 : j = k + 1
  · subst h2; rw [sw_apply_right]; exact he.2
  rw [show sw k w j = w j by unfold sw; rw [if_neg h1, if_neg h2], ← mul_assoc,
    ← T.Φ_comm_L h1 h2 (by omega), mul_assoc, hx j hj, mul_smul_comm]

theorem Φ_sq_JE {m : ℕ} {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) {k : ℕ} (hk : k + 1 < m) :
    T.Φ k * (T.Φ k * x)
      = ((T.q - T.qi) ^ 2 * T.ev (w k) * T.ev (w (k + 1)) - (T.ev (w k) - T.ev (w (k + 1))) ^ 2) • x :=
  phi_sq_eigen (T.rl k) (T.rr k) (T.Lcomm k (k + 1)) (T.quad k) (hx k (by omega)) (hx (k + 1) hk)


/-- `L_n` on the joint eigenspace of the first `n` contents is killed by a product of distinct
`X − q^{2d}`. -/
def CH (n : ℕ) : Prop :=
  ∀ u x, T.JE n u x → ∃ N : Finset ℤ, aeval (T.L n) (∏ d ∈ N, (X - C (T.ev d))) * x = 0

variable {T}
variable (hgen : ∀ d : ℤ, d ≠ 0 → IsUnit (T.ev d - 1))
include hgen

theorem isUnit_ev_sub {a b : ℤ} (h : a ≠ b) : IsUnit (T.ev a - T.ev b) := by
  have : T.ev a - T.ev b = T.ev b * (T.ev (a - b) - 1) := by
    rw [mul_sub, ← ev_add, mul_one]; ring_nf
  rw [this]; exact (T.isUnit_ev b).mul (hgen _ (sub_ne_zero.2 h))

theorem isUnit_h : IsUnit (T.q - T.qi) := by
  have h1 := hgen 1 one_ne_zero
  rw [ev_one] at h1
  have : T.q - T.qi = T.qi * (T.q ^ 2 - 1) := by linear_combination (-T.q) * T.hq
  rw [this]
  exact (IsUnit.of_mul_eq_one_right (b := _) _ T.hq).mul h1

/-- A simple-root annihilator makes a generalised eigenvector honest. -/
theorem sub_mul_eq_zero_of_sq' {N : Finset ℤ} {L y : B} {c : ℤ}
    (hQ : aeval L (∏ d ∈ N, (X - C (T.ev d))) * y = 0)
    (hsq : (L - T.ev c • 1) * ((L - T.ev c • 1) * y) = 0) : (L - T.ev c • 1) * y = 0 := by
  set z := (L - T.ev c • 1) * y
  have hz : L * z = T.ev c • z := by
    have := hsq; rw [sub_mul, smul_mul_assoc, one_mul, sub_eq_zero] at this; exact this
  set Q1 : R[X] := ∏ d ∈ N.erase c, (X - C (T.ev d))
  have hXL : aeval L (X - C (T.ev c)) = L - T.ev c • 1 := by
    simp [Algebra.algebraMap_eq_smul_one]
  have hQ1 : aeval L Q1 * z = 0 := by
    by_cases hc : c ∈ N
    · have : (X - C (T.ev c)) * Q1 = ∏ d ∈ N, (X - C (T.ev d)) :=
        Finset.mul_prod_erase N (fun d => X - C (T.ev d)) hc
      rw [← mul_assoc, ← hXL, ← map_mul, mul_comm, this, hQ]
    · have : Q1 = ∏ d ∈ N, (X - C (T.ev d)) := by simp [Q1, Finset.erase_eq_of_notMem hc]
      rw [this]
      have hcm := commute_aeval (X := L - T.ev c • 1) (a := L) (by noncomm_ring) (∏ d ∈ N, (X - C (T.ev d)))
      simp only [z]; rw [← mul_assoc, ← hcm, mul_assoc, hQ, mul_zero]
  rw [aeval_mul_of_eigen hz] at hQ1
  have hu : IsUnit (Q1.eval (T.ev c)) := by
    rw [eval_prod]
    refine Finset.prod_induction _ IsUnit (fun a b ha hb => ha.mul hb) isUnit_one fun d hd => ?_
    simpa using isUnit_ev_sub hgen (Finset.ne_of_mem_erase hd).symm
  exact hu.smul_left_cancel.1 (by rw [hQ1, smul_zero])


theorem isUnit_h' : IsUnit (T.q + T.qi) := by
  have h2 := hgen 2 two_ne_zero
  have e2 : T.ev 2 = T.q ^ 2 * T.q ^ 2 := by rw [show (2 : ℤ) = 1 + 1 by norm_num, ev_add, ev_one]
  rw [e2, show T.q ^ 2 * T.q ^ 2 - 1 = (T.q ^ 2 + 1) * (T.q ^ 2 - 1) by ring] at h2
  have : T.q + T.qi = T.qi * (T.q ^ 2 + 1) := by linear_combination (-T.q) * T.hq
  rw [this]
  exact (IsUnit.of_mul_eq_one_right (b := _) _ T.hq).mul (isUnit_of_mul_isUnit_left h2)

omit hgen in
theorem JE_mono {m m' : ℕ} {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) (h : m' ≤ m) : T.JE m' w x :=
  fun k hk => hx k (by omega)

/-- **Equal neighbours are empty.** -/
theorem adj_zero {k : ℕ} (hkN : k ≤ T.bound) (hCH : T.CH k) {w : ℕ → ℤ} {x : B} (hx : T.JE (k + 2) w x)
    (heq : w (k + 1) = w k) : x = 0 := by
  set α := T.ev (w k)
  set y := T.s k * x
  have hy : T.JE k w y := fun j hj => by
    simp only [y]; rw [← mul_assoc, ← T.sL k j (by omega) (by omega) (by omega), mul_assoc, hx j (by omega),
      mul_smul_comm]
  obtain ⟨N, hN⟩ := hCH w y hy
  have hxk : T.L k * x = α • x := hx k (by omega)
  have hxk1 : T.L (k + 1) * x = α • x := by rw [hx (k + 1) (by omega), heq]
  have hLy : (T.L k - α • 1) * y = -((T.q - T.qi) * α) • x := by
    have h1 : T.s k * (T.L (k + 1) * x) = T.L k * y + ((T.q - T.qi) * α) • x := by
      rw [← mul_assoc, T.rr k, add_mul, smul_mul_assoc, hxk1, mul_assoc, smul_smul]
    rw [hxk1, mul_smul_comm] at h1
    rw [sub_mul, smul_mul_assoc, one_mul, h1, neg_smul]; abel
  have hsq : (T.L k - α • 1) * ((T.L k - α • 1) * y) = 0 := by
    rw [hLy, mul_smul_comm, show (T.L k - α • 1) * x = 0 by
      rw [sub_mul, hxk, smul_mul_assoc, one_mul, sub_self], smul_zero]
  have h0 := sub_mul_eq_zero_of_sq' hgen hN hsq
  rw [hLy, neg_smul, neg_eq_zero] at h0
  exact ((isUnit_h hgen).mul (T.isUnit_ev _)).smul_left_cancel.1 (by rw [h0, smul_zero])


theorem isUnit_ev_one_sub (c : ℤ) : IsUnit (T.ev c * (1 - T.q ^ 2)) := by
  have h := (hgen 1 one_ne_zero).neg
  rw [ev_one, neg_sub] at h
  exact (T.isUnit_ev c).mul h

theorem isUnit_ev_one_sub' (c : ℤ) : IsUnit (T.ev c * (1 - T.qi ^ 2)) := by
  have h := (hgen (-1) (by norm_num)).neg
  rw [ev_neg_one, neg_sub] at h
  exact (T.isUnit_ev c).mul h

omit hgen in
theorem ev_succ (c : ℤ) : T.ev (c + 1) = T.q ^ 2 * T.ev c := by rw [ev_add, ev_one, mul_comm]

omit hgen in
theorem ev_pred (c : ℤ) : T.ev (c - 1) = T.qi ^ 2 * T.ev c := by
  rw [sub_eq_add_neg, ev_add, ev_neg_one, mul_comm]

/-- A vanishing intertwiner on a row pair `(c, c+1)` forces `s_k x = q x`. -/
theorem s_row {m k : ℕ} {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) (hk : k + 1 < m)
    (hw : w (k + 1) = w k + 1) (h0 : T.Φ k * x = 0) : T.s k * x = T.q • x := by
  obtain ⟨v, hv⟩ := (isUnit_ev_one_sub hgen (w k)).exists_right_inv
  refine s_mul_of_phi_row T.hq (hx k (by omega)) ?_ hv h0
  rw [hx (k + 1) hk, hw, ev_succ]

/-- A vanishing intertwiner on a column pair `(c, c−1)` forces `s_k x = −q⁻¹ x`. -/
theorem s_col {m k : ℕ} {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) (hk : k + 1 < m)
    (hw : w (k + 1) = w k - 1) (h0 : T.Φ k * x = 0) : T.s k * x = (-T.qi) • x := by
  obtain ⟨v, hv⟩ := (isUnit_ev_one_sub' hgen (w k)).exists_right_inv
  refine s_mul_of_phi_col T.hq (hx k (by omega)) ?_ hv h0
  rw [hx (k + 1) hk, hw, ev_pred]

/-- `Φ_k x = 0` and `Φ_{k+1} x = 0` on `(c, c±1, c)`. -/
theorem phi_zero_left {k : ℕ} (hkN : k + 2 ≤ T.bound) (hCH : T.CH (k + 1)) {w : ℕ → ℤ} {x : B} (hx : T.JE (k + 3) w x)
    (h2 : w (k + 2) = w k) : T.Φ k * x = 0 :=
  adj_zero hgen (k := k + 1) (by omega) hCH (T.JE_Φ (by omega) hx (k := k) (by omega)) (by
    rw [show k + 1 + 1 = k + 2 by rfl, sw_apply_of_gt _ (by omega), sw_apply_right, h2])

theorem phi_zero_right {k : ℕ} (hkN : k + 2 ≤ T.bound) (hCH : T.CH k) {w : ℕ → ℤ} {x : B} (hx : T.JE (k + 3) w x)
    (h2 : w (k + 2) = w k) : T.Φ (k + 1) * x = 0 :=
  adj_zero hgen (k := k) (by omega) hCH (JE_mono (T.JE_Φ (by omega) hx (k := k + 1) (by omega))
    (by omega)) (by
    rw [sw_apply_left, sw_apply_of_lt _ (by omega : k < k + 1), h2])

/-- **No `(c, c±1, c)`.** -/
theorem rowcol_zero {k : ℕ} (hkN : k + 2 ≤ T.bound) (hCH : T.CH k) (hCH' : T.CH (k + 1)) {w : ℕ → ℤ} {x : B}
    (hx : T.JE (k + 3) w x) (h2 : w (k + 2) = w k)
    (h1 : w (k + 1) = w k + 1 ∨ w (k + 1) = w k - 1) : x = 0 := by
  have hl := phi_zero_left hgen hkN hCH' hx h2
  have hr := phi_zero_right hgen hkN hCH hx h2
  obtain ⟨u, hu⟩ := (isUnit_h' hgen).exists_right_inv
  rcases h1 with h1 | h1
  · have a := s_row hgen hx (by omega) h1 hl
    have b := s_col hgen hx (k := k + 1) (by omega) (by rw [h2, h1]; ring) hr
    exact eq_zero_of_row_col T.hq (T.braid k (by omega)) a b hu
  · have a := s_col hgen hx (by omega) h1 hl
    have b := s_row hgen hx (k := k + 1) (by omega) (by rw [h2, h1]; ring) hr
    exact eq_zero_of_row_col T.hq (T.braid k (by omega)).symm b a hu

/-- The joint spectrum of `L_0, …, L_{m-1}`. -/
def Spec (m : ℕ) : Set (ℕ → ℤ) := {w | ∃ x : B, x ≠ 0 ∧ T.JE m w x}

theorem w0_zero {m : ℕ} (hm : 0 < m) {w : ℕ → ℤ} (hw : w ∈ T.Spec m) : w 0 = 0 := by
  obtain ⟨x, hx0, hx⟩ := hw
  by_contra h
  have h1 := hx 0 hm
  rw [T.L0, one_mul] at h1
  have h2 : (T.ev (w 0) - 1) • x = 0 := by rw [sub_smul, ← h1, one_smul, sub_self]
  exact hx0 ((hgen _ h).smul_left_cancel.1 (by rw [h2, smul_zero]))

omit hgen in
/-- On a joint eigenvector with contents `(a, b)`, `Φ²` acts by `−(q^{2a} − q^{2(b+1)})(q^{2a} − q^{2(b−1)})`. -/
theorem Φ_sq_scalar (a b : ℤ) :
    (T.q - T.qi) ^ 2 * T.ev a * T.ev b - (T.ev a - T.ev b) ^ 2
      = -((T.ev a - T.ev (b + 1)) * (T.ev a - T.ev (b - 1))) := by
  rw [ev_succ, ev_pred]
  linear_combination (-2 * T.ev a * T.ev b + (T.q * T.qi + 1) * T.ev b ^ 2) * T.hq

/-- **Admissible swaps are invertible.** -/
theorem swap_ne {m k : ℕ} {w : ℕ → ℤ} {x : B} (hx : T.JE m w x) (hx0 : x ≠ 0) (hk : k + 1 < m)
    (h2 : 2 ≤ |w k - w (k + 1)|) : T.Φ k * x ≠ 0 := by
  intro h0
  have hsq := T.Φ_sq_JE hx hk
  rw [h0, mul_zero, T.Φ_sq_scalar] at hsq
  have hu : IsUnit (-((T.ev (w k) - T.ev (w (k + 1) + 1)) * (T.ev (w k) - T.ev (w (k + 1) - 1)))) :=
    ((isUnit_ev_sub hgen (by rw [le_abs] at h2; omega)).mul
      (isUnit_ev_sub hgen (by rw [le_abs] at h2; omega))).neg
  exact hx0 (hu.smul_left_cancel.1 (by rw [← hsq, smul_zero]))

/-- **The joint spectrum obeys the local rules**, given semisimplicity below. -/
theorem localRules {m : ℕ} (hm : m ≤ T.bound + 1) (hCH : ∀ k, k + 2 ≤ m → T.CH k) : LocalRules m (T.Spec m) where
  adj := fun v ⟨x, hx0, hx⟩ k hk heq =>
    hx0 (adj_zero hgen (by omega) (hCH k (by omega)) (JE_mono hx (by omega)) heq.symm)
  rowcol := fun v ⟨x, hx0, hx⟩ k hk h2 =>
    ⟨fun h => hx0 (rowcol_zero hgen (by omega) (hCH k (by omega)) (hCH (k + 1) (by omega))
        (JE_mono hx (by omega)) h2 (Or.inl h)),
     fun h => hx0 (rowcol_zero hgen (by omega) (hCH k (by omega)) (hCH (k + 1) (by omega))
        (JE_mono hx (by omega)) h2 (Or.inr h))⟩
  swap := fun v ⟨x, hx0, hx⟩ k hk h2 => ⟨T.Φ k * x, swap_ne hgen hx hx0 hk h2, T.JE_Φ hm hx hk⟩

/-- **Spectrum ⊆ content vectors.** -/
theorem spec_isCont {m : ℕ} (hm : 0 < m) (hmN : m ≤ T.bound + 1) (hCH : ∀ k, k + 2 ≤ m → T.CH k) {w : ℕ → ℤ}
    (hw : w ∈ T.Spec m) : IsCont m w :=
  isCont_of_localRules (localRules hgen hmN hCH) (fun _ hv => w0_zero hgen hm hv) hw

/-- Lagrange components over a Finset of contents. -/
noncomputable def comp (N : Finset ℤ) (L y : B) (d : N) : B :=
  aeval L (lagPoly (fun i : N => T.ev i) d) * y

omit hgen in
theorem nodal_coe (N : Finset ℤ) :
    nodal (fun i : N => T.ev i) = ∏ d ∈ N, (X - C (T.ev d)) := by
  unfold nodal; exact Finset.prod_coe_sort N (fun d => X - C (T.ev d))

theorem sep (N : Finset ℤ) : ∀ i j : N, i ≠ j → IsUnit (T.ev i - T.ev j) :=
  fun _ _ h => isUnit_ev_sub hgen (fun e => h (Subtype.ext e))

/-- **Dropping silent nodes.** If every Lagrange component outside `P` vanishes, the nodal
polynomial of the nodes in `P` already kills `y`. -/
theorem nodal_filter {N : Finset ℤ} {L y : B} (hN : aeval L (∏ d ∈ N, (X - C (T.ev d))) * y = 0)
    (P : ℤ → Prop) [DecidablePred P] (hz : ∀ d : N, ¬ P d → T.comp N L y d = 0) :
    aeval L (∏ d ∈ N.filter P, (X - C (T.ev d))) * y = 0 := by
  rw [← nodal_coe] at hN
  rcases isEmpty_or_nonempty N with hN0 | hN0
  · have : N = ∅ := Finset.eq_empty_of_forall_notMem (fun d hd => hN0.false ⟨d, hd⟩)
    subst this; rw [nodal_coe] at hN; simpa using hN
  rw [← sum_lag (sep hgen N) (L := L) (f := y), Finset.mul_sum]
  refine Finset.sum_eq_zero fun d _ => ?_
  by_cases hP : P d
  · rw [aeval_mul_of_eigen (eigen_lag hN d)]
    have : (∏ e ∈ N.filter P, (X - C (T.ev e))).eval (T.ev d) = 0 := by
      rw [eval_prod]
      exact Finset.prod_eq_zero (Finset.mem_filter.2 ⟨d.2, hP⟩) (by simp)
    rw [this, zero_smul]
  · have := hz d hP; unfold comp at this; rw [this, mul_zero]

omit hgen in
/-- A Lagrange component of a joint eigenvector is a joint eigenvector one step further. -/
theorem comp_JE {n : ℕ} {u : ℕ → ℤ} {y : B} (hy : T.JE n u y) {N : Finset ℤ}
    (hN : aeval (T.L n) (∏ d ∈ N, (X - C (T.ev d))) * y = 0) (d : N) :
    T.JE (n + 1) (Function.update u n d) (T.comp N (T.L n) y d) := by
  intro j hj
  rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
  · rw [Function.update_of_ne (by omega)]
    unfold comp
    rw [← mul_assoc, commute_aeval (T.Lcomm j n), mul_assoc, hy j hj, mul_smul_comm]
  · rw [Function.update_self]
    rw [← nodal_coe] at hN
    exact eigen_lag hN d

omit hgen in
/-- **Base case**: `L_0 = 1`. -/
theorem CH_zero : T.CH 0 := fun _ x _ => ⟨{0}, by simp [T.L0, ev_zero]⟩

/-- **Induction step.** -/
theorem CH_succ {n : ℕ} (hn : n + 1 ≤ T.bound) (hCH : ∀ k ≤ n, T.CH k) : T.CH (n + 1) := by
  intro u x hx
  have hCH' : ∀ k, k + 2 ≤ n + 1 → T.CH k := fun k hk => hCH k (by omega)
  by_cases hu : IsCont (n + 1) u
  swap
  · refine ⟨∅, ?_⟩
    have : x = 0 := by
      by_contra h0; exact hu (spec_isCont hgen (by omega) (by omega) hCH' ⟨x, h0, hx⟩)
    simp [this]
  set c := u n with hc
  set y := T.Φ n * x with hy_def
  have hy : T.JE n u y := fun j hj => by
    rw [hy_def, ← mul_assoc, ← T.Φ_comm_L (by omega) (by omega) (by omega), mul_assoc, hx j (by omega),
      mul_smul_comm]
  obtain ⟨N, hN⟩ := hCH n le_rfl u y hy
  set N₀ := N.filter (fun d => IsCont (n + 1) (Function.update u n d)) with hN₀_def
  have hN₀ : aeval (T.L n) (∏ d ∈ N₀, (X - C (T.ev d))) * y = 0 := by
    refine nodal_filter hgen hN _ fun d hd => ?_
    by_contra h0
    exact hd (spec_isCont hgen (by omega) (by omega) hCH' ⟨_, h0, comp_JE hy hN d⟩)
  -- c ± 1 are not nodes
  have hnot : ∀ e ∈ N₀, e ≠ c + 1 ∧ e ≠ c - 1 := by
    intro e he
    have he' := (Finset.mem_filter.1 he).2
    have hagree : ∀ i < n, u i = Function.update u n e i :=
      fun i hi => (Function.update_of_ne (by omega) _ _).symm
    refine ⟨fun h => not_adjacent_nodes hagree hu he' rfl (by rw [Function.update_self, h]), fun h => ?_⟩
    exact not_adjacent_nodes (fun i hi => (hagree i hi).symm) he' hu
      (Function.update_self ..) (by rw [h]; ring)
  set P : R[X] := ∏ d ∈ N₀, (X - C (T.ev d)) with hP
  set L := T.L n
  set L' := T.L (n + 1)
  set α := T.ev c
  set z := aeval L' P * x with hz_def
  have hΦz : T.Φ n * z = 0 := by
    rw [hz_def, ← mul_assoc, Φ, intertwine_aeval (phi_mul_L' (T.rl n) (T.rr n) (T.Lcomm n (n + 1))) P, mul_assoc]
    exact hN₀
  have h2 : (L - T.q ^ 2 • L') * ((L - T.qi ^ 2 • L') * z) = 0 := by
    have := congrArg (T.Φ n * ·) hΦz
    simp only [mul_zero] at this
    rw [← mul_assoc, Φ, phi_sq_factor T.hq (T.quad n) (T.Lsucc n) (T.Lcomm n (n + 1)), neg_mul,
      neg_eq_zero, mul_assoc] at this
    exact this
  have hLz : L * z = α • z := by
    rw [hz_def, ← mul_assoc, commute_aeval (T.Lcomm n (n + 1)) P, mul_assoc, hx n (by omega)]
    exact mul_smul_comm _ _ _
  set e1 := T.ev (c + 1)
  set e2 := T.ev (c - 1)
  set w := (L' - e1 • 1) * z with hw_def
  have hqq : T.qi ^ 2 * T.q ^ 2 = 1 := by rw [← mul_pow, mul_comm, T.hq, one_pow]
  have hw1 : (L - T.qi ^ 2 • L') * z = (-T.qi ^ 2) • w := by
    have he1 : T.qi ^ 2 * e1 = α := by
      simp only [e1, α]; rw [ev_succ, ← mul_assoc, hqq, one_mul]
    rw [hw_def, sub_mul, hLz, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← he1]
    module
  have hLL : L * L' = L' * L := T.Lcomm n (n + 1)
  have hLw : L * w = α • w := by
    rw [hw_def, sub_mul, smul_mul_assoc, one_mul, mul_sub, mul_smul_comm, ← mul_assoc, hLL,
      mul_assoc, hLz, mul_smul_comm]
    module
  have hw2 : (L - T.q ^ 2 • L') * w = (-T.q ^ 2) • ((L' - e2 • 1) * w) := by
    have he2 : T.q ^ 2 * e2 = α := by
      simp only [e2, α]; rw [ev_pred, ← mul_assoc, mul_comm (T.q ^ 2), hqq, one_mul]
    rw [sub_mul, hLw, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul, ← he2]
    module
  rw [hw1, mul_smul_comm, hw2, smul_smul,
    show -T.qi ^ 2 * -T.q ^ 2 = (1 : R) by linear_combination hqq, one_smul] at h2
  have hn1 : c + 1 ∉ N₀ := fun h => (hnot _ h).1 rfl
  have hn2 : c - 1 ∉ insert (c + 1) N₀ := by
    rw [Finset.mem_insert]; rintro (h | h)
    · omega
    · exact (hnot _ h).2 rfl
  refine ⟨insert (c - 1) (insert (c + 1) N₀), ?_⟩
  rw [Finset.prod_insert hn2, Finset.prod_insert hn1]
  simp only [map_mul, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one, mul_assoc]
  exact h2

/-- **Semisimplicity at every level.** -/
theorem CH_all (n : ℕ) (hn : n ≤ T.bound) : T.CH n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    cases n with
    | zero => exact T.CH_zero
    | succ n => exact CH_succ hgen hn fun k hk => ih k (by omega) (by omega)

/-- **Every joint eigenvalue vector is a content vector.** -/
theorem eq_zero_of_not_isCont {m : ℕ} (hm : 0 < m) (hmN : m ≤ T.bound + 1) {w : ℕ → ℤ} {x : B} (hx : T.JE m w x)
    (hw : ¬ IsCont m w) : x = 0 := by
  by_contra h0
  exact hw (spec_isCont hgen hm hmN (fun k hk => CH_all hgen k (by omega)) ⟨x, h0, hx⟩)

/-- The candidate contents at level `k`: `[−k, k]`. -/
def nodes (k : ℕ) : Finset ℤ := Finset.Icc (-(k : ℤ)) k

omit hgen in
theorem zero_mem_nodes (k : ℕ) : (0 : ℤ) ∈ nodes k := by simp [nodes]

/-- **Uniform semisimplicity**: on every joint eigenspace, `L_n` is killed by the nodal polynomial
of `[−n, n]`. -/
theorem CHI (n : ℕ) (hn : n ≤ T.bound) {u : ℕ → ℤ} {x : B} (hx : T.JE n u x) :
    aeval (T.L n) (∏ d ∈ nodes n, (X - C (T.ev d))) * x = 0 := by
  obtain ⟨N, hN⟩ := CH_all hgen n hn u x hx
  have hf := nodal_filter hgen hN (· ∈ nodes n) fun d hd => by
    by_contra h0
    have hc := (spec_isCont hgen (by omega) (by omega) (fun k hk => CH_all hgen k (by omega))
      ⟨_, h0, comp_JE hx hN d⟩).abs_le n (by omega)
    rw [Function.update_self] at hc
    exact hd (by simp only [nodes, Finset.mem_Icc]; rw [abs_le] at hc; exact hc)
  have hsub : N.filter (· ∈ nodes n) ⊆ nodes n := fun d hd => (Finset.mem_filter.1 hd).2
  rw [← Finset.prod_sdiff hsub, map_mul, mul_assoc, hf, mul_zero]

/-- Index type: a candidate content at each level below `n`. -/
abbrev Idx (n : ℕ) := (k : Fin n) → ↥(nodes k)

/-- The content vector of an index, extended by `0`. -/
def vec {n : ℕ} (v : Idx n) (k : ℕ) : ℤ := if h : k < n then (v ⟨k, h⟩ : ℤ) else 0

/-- **Jucys–Murphy projectors**: `π_v = ℓ_{v_{n−1}}(L_{n−1}) ⋯ ℓ_{v_0}(L_0)`. -/
noncomputable def proj : (n : ℕ) → Idx n → B
  | 0, _ => 1
  | n + 1, v => aeval (T.L n) (lagPoly (fun i : ↥(nodes n) => T.ev i) (v (Fin.last n)))
      * proj n (Fin.init v)

omit hgen in
theorem JE_congr {m : ℕ} {u u' : ℕ → ℤ} (h : ∀ k < m, u k = u' k) {x : B} (hx : T.JE m u x) :
    T.JE m u' x := fun k hk => by rw [← h k hk]; exact hx k hk

/-- `L_k π_v = q^{2 v_k} π_v`. -/
theorem JE_proj : ∀ (n : ℕ), n ≤ T.bound + 1 → ∀ v : Idx n, T.JE n (vec v) (T.proj n v)
  | 0, _, _ => fun k hk => absurd hk (Nat.not_lt_zero _)
  | n + 1, hn, v => by
    have ih := JE_proj n (by omega) (Fin.init v)
    have hJ := comp_JE ih (CHI hgen n (by omega) ih) (v (Fin.last n))
    refine JE_congr (fun k hk => ?_) hJ
    unfold vec
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
    · rw [Function.update_of_ne (by omega), dif_pos hk, dif_pos (by omega)]; rfl
    · rw [Function.update_self, dif_pos hk]; rfl

/-- **Completeness**: `Σ_v π_v = 1`. -/
theorem sum_proj : ∀ n : ℕ, ∑ v : Idx n, T.proj n v = 1
  | 0 => by simp [proj]
  | n + 1 => by
    rw [Fintype.sum_equiv (Fin.snocEquiv fun k : Fin (n + 1) => ↥(nodes k)).symm (T.proj (n + 1))
      (fun p => aeval (T.L n) (lagPoly (fun i : ↥(nodes n) => T.ev i) p.1) * T.proj n p.2)
      (fun v => rfl), Fintype.sum_prod_type]
    simp only [← Finset.mul_sum]
    erw [sum_proj n]
    simp only [mul_one]
    haveI : Nonempty ↥(nodes n) := ⟨⟨0, zero_mem_nodes n⟩⟩
    rw [← map_sum]; erw [sum_lagPoly (sep hgen (nodes n))]; rw [map_one]

/-- `π_w` acts on a joint eigenvector of contents `vec v` by `δ_{wv}`. -/
theorem proj_mul_JE : ∀ (n : ℕ) (v w : Idx n) {x : B}, T.JE n (vec v) x →
    T.proj n w * x = (if w = v then (1 : R) else 0) • x
  | 0, v, w, x, _ => by simp [proj, Subsingleton.elim w v]
  | n + 1, v, w, x, hx => by
    have hx' : T.JE n (vec (Fin.init v)) x := fun k hk => by
      have := hx k (by omega)
      unfold vec at this ⊢
      rw [dif_pos (by omega : k < n + 1)] at this; rw [dif_pos hk]; exact this
    have hn : T.L n * x = T.ev (v (Fin.last n)) • x := by
      have := hx n (by omega); unfold vec at this; rwa [dif_pos (by omega)] at this
    show aeval (T.L n) _ * T.proj n (Fin.init w) * x = _
    rw [mul_assoc, proj_mul_JE n (Fin.init v) (Fin.init w) hx', mul_smul_comm,
      aeval_mul_of_eigen hn]
    erw [eval_lagPoly (sep hgen (nodes n)) (w (Fin.last n)) (v (Fin.last n))]
    rw [smul_smul]
    congr 1
    by_cases hl : v (Fin.last n) = w (Fin.last n)
    · by_cases hi : Fin.init w = Fin.init v
      · have : w = v := by
          rw [← Fin.snoc_init_self w, ← Fin.snoc_init_self v, hi, hl]
        simp [this]
      · have : w ≠ v := fun h => hi (by rw [h])
        simp [hi, this]
    · have : w ≠ v := fun h => hl (by rw [h])
      simp [hl, this]

/-- **Orthogonal idempotents.** -/
theorem proj_mul_proj (n : ℕ) (hn : n ≤ T.bound + 1) (v w : Idx n) :
    T.proj n w * T.proj n v = (if w = v then (1 : R) else 0) • T.proj n v :=
  proj_mul_JE hgen n v w (JE_proj hgen n hn v)

/-- **Only content vectors survive.** -/
theorem proj_eq_zero {n : ℕ} (hn : 0 < n) (hnN : n ≤ T.bound + 1) (v : Idx n)
    (hv : ¬ IsCont n (vec v)) : T.proj n v = 0 :=
  eq_zero_of_not_isCont hgen hn hnN (JE_proj hgen n hnN v) hv

end JMTower

end QOU.MassTheory.MTower.CableJMSpectrum
