import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module

/-!
# The half twist from Hecke crossings `q − eᵢ`, with no square root

Bean `qou-3aii` (strong CP), follow-up to `QOU.StandardModel.ConjugateSectorMassAllN`.
`TLCableBraiding` builds the half twist `Δ` from the Kauffman crossing `A·1 − A⁻¹·eᵢ`, which
needs `δ = A² + A⁻²`, so a square root `A` of the Hecke parameter. This file builds the same
cable crossings and half twist from the **Hecke crossing** `σᵢ = q·1 − eᵢ`, inverse
`q⁻¹·1 − eᵢ`, over any commutative ring with `q` a unit and `δ = q + q⁻¹`. The two crossings
differ by the scalar `A`, so every identity below is the one in `TLCableBraiding`.

What changes is only the generator block (`X_eq`, `E_eq`, `X_mul_Xi`, `X_braid`,
`XX_mul_E_up/down`). The strand, cable and twist sections are `TLCableBraiding`'s text,
with `A` read as `q`. The result used downstream:

* `D_mul_E`: the half twist reverses its block, `D s n · e_{s+i} = e_{s+n−1−i} · D s n`.
* `D_mul_Di`, `Di_mul_D`: it is invertible.

No empirical input.

-- Ref: [kassel1995] Kassel, *Quantum groups*, XIII.1 (braidings).
-- Ref: [leitner2026] the Temperley–Lieb chapter (bean `hkmt`).
-/

namespace QOU.HeckeTemperleyLieb.TLHeckeHalfTwist

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

variable {K : Type*} [CommRing K] {δ q : K}

/-! ## Generators and Hecke crossings by natural index -/

section Index

variable (δ) in
/-- `e_i` by natural index, `0` when `i ≥ N`. -/
noncomputable def E (N i : ℕ) : TLFin K δ N := if h : i < N then e K δ adjFin ⟨i, h⟩ else 0

variable (δ q) in
/-- The Hecke crossing `σᵢ = q·1 − eᵢ` by natural index, `1` when `i ≥ N`. -/
noncomputable def X (N i : ℕ) : TLFin K δ N := if i < N then q • 1 - E δ N i else 1

variable (δ q) in
/-- `σᵢ⁻¹ = q⁻¹·1 − eᵢ` by natural index, `1` when `i ≥ N`. -/
noncomputable def Xi (N i : ℕ) : TLFin K δ N := if i < N then Ring.inverse q • 1 - E δ N i else 1

variable {N : ℕ}

theorem E_of_lt {i : ℕ} (h : i < N) : E δ N i = e K δ adjFin ⟨i, h⟩ := dif_pos h

theorem E_of_ge {i : ℕ} (h : ¬ i < N) : E δ N i = 0 := dif_neg h

theorem X_eq {i : ℕ} (h : i < N) : X δ q N i = q • 1 - E δ N i := if_pos h

theorem E_eq {i : ℕ} (h : i < N) : E δ N i = q • 1 - X δ q N i := by
  rw [X_eq h]; abel

/-- `eᵢ² = δ eᵢ` by natural index. -/
theorem E_sq {i : ℕ} (h : i < N) : E δ N i * E δ N i = δ • E δ N i := by
  rw [E_of_lt h, e_sq_fin, Algebra.smul_def]

variable (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)

include hq hδ in
theorem X_mul_Xi (i : ℕ) : X δ q N i * Xi δ q N i = 1 := by
  unfold X Xi; split_ifs with h
  · have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, E_sq h, hδ]
    linear_combination (norm := module) hqq • (1 : TLFin K δ N)
  · exact one_mul 1

include hq hδ in
theorem Xi_mul_X (i : ℕ) : Xi δ q N i * X δ q N i = 1 := by
  unfold X Xi; split_ifs with h
  · have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, E_sq h, hδ]
    linear_combination (norm := module) hqq • (1 : TLFin K δ N)
  · exact one_mul 1

/-- Far generators commute. -/
theorem E_comm_E {i j : ℕ} (h : i + 2 ≤ j ∨ j + 2 ≤ i) : Commute (E δ N i) (E δ N j) := by
  unfold E; split_ifs with hi hj hj
  · exact e_commute_fin (by simpa using h)
  all_goals simp

theorem X_comm_E {i j : ℕ} (h : i + 2 ≤ j ∨ j + 2 ≤ i) : Commute (X δ q N i) (E δ N j) := by
  by_cases hi : i < N
  · rw [X_eq hi]
    exact ((Commute.one_left _).smul_left q).sub_left (E_comm_E h)
  · unfold X; rw [if_neg hi]; exact Commute.one_left _

theorem X_comm_X {i j : ℕ} (h : i + 2 ≤ j ∨ j + 2 ≤ i) : Commute (X δ q N i) (X δ q N j) := by
  by_cases hj : j < N
  · rw [X_eq (q := q) hj]
    exact ((Commute.one_right _).smul_right q).sub_right (X_comm_E h)
  · unfold X; rw [if_neg hj]; exact Commute.one_right _

theorem Xi_comm_X {i j : ℕ} (h : i + 2 ≤ j ∨ j + 2 ≤ i) : Commute (Xi δ q N i) (X δ q N j) := by
  unfold Xi; split_ifs with hi
  · exact ((Commute.one_left _).smul_left _).sub_left (X_comm_E (Or.symm h)).symm
  · exact Commute.one_left _

/-- The TL relation `eᵢ eᵢ₊₁ eᵢ = eᵢ` by natural index. -/
theorem E_adj_up {i : ℕ} (h : i + 1 < N) : E δ N i * E δ N (i + 1) * E δ N i = E δ N i := by
  rw [E_of_lt (by omega : i < N), E_of_lt h]; exact e_adjacent_fin (Or.inl rfl)

theorem E_adj_down {i : ℕ} (h : i + 1 < N) :
    E δ N (i + 1) * E δ N i * E δ N (i + 1) = E δ N (i + 1) := by
  rw [E_of_lt (by omega : i < N), E_of_lt h]; exact e_adjacent_fin (Or.inr rfl)

include hq hδ in
/-- **Braid relation for Hecke crossings** (needs only `δ = q + q⁻¹`). -/
theorem X_braid {i : ℕ} (h : i + 1 < N) :
    X δ q N i * X δ q N (i + 1) * X δ q N i = X δ q N (i + 1) * X δ q N i * X δ q N (i + 1) := by
  rw [X_eq (by omega : i < N), X_eq h]
  have s1 := E_sq (δ := δ) (by omega : i < N)
  have s2 := E_sq (δ := δ) h
  have u := E_adj_up (δ := δ) h
  have d := E_adj_down (δ := δ) h
  set a := E δ N i
  set b := E δ N (i + 1)
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    smul_sub, s1, s2, u, d, mul_assoc] at *
  have hδq : q * δ = q * q + 1 := by rw [hδ, mul_add, hqq]
  linear_combination (norm := module) hδq • (a - b)

include hq hδ in
/-- `σᵢσᵢ₊₁ eᵢ = eᵢ₊₁ σᵢσᵢ₊₁`. -/
theorem XX_mul_E_up {i : ℕ} (h : i + 1 < N) :
    X δ q N i * X δ q N (i + 1) * E δ N i = E δ N (i + 1) * (X δ q N i * X δ q N (i + 1)) := by
  rw [E_eq (q := q) (by omega : i < N), E_eq (q := q) h]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
  rw [X_braid hq hδ h, mul_assoc (X δ q N (i + 1))]

include hq hδ in
/-- `σᵢ₊₁σᵢ eᵢ₊₁ = eᵢ σᵢ₊₁σᵢ`. -/
theorem XX_mul_E_down {i : ℕ} (h : i + 1 < N) :
    X δ q N (i + 1) * X δ q N i * E δ N (i + 1) = E δ N i * (X δ q N (i + 1) * X δ q N i) := by
  rw [E_eq (q := q) (by omega : i < N), E_eq (q := q) h]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]
  rw [← X_braid hq hδ h, mul_assoc (X δ q N i)]

end Index

/-! ## One strand past a block -/

section Strand

variable {N : ℕ}

variable (δ q N) in
/-- `H s m = σ_{s+m} ⋯ σ_{s+1} σ_s`. -/
noncomputable def H (s : ℕ) : ℕ → TLFin K δ N
  | 0 => X δ q N s
  | m + 1 => X δ q N (s + m + 1) * H s m

variable (δ q N) in
/-- Its inverse `σ_s⁻¹ ⋯ σ_{s+m}⁻¹`. -/
noncomputable def Hi (s : ℕ) : ℕ → TLFin K δ N
  | 0 => Xi δ q N s
  | m + 1 => Hi s m * Xi δ q N (s + m + 1)

variable (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)

include hq hδ in
theorem H_mul_Hi (s : ℕ) : ∀ m, H δ q N s m * Hi δ q N s m = 1
  | 0 => X_mul_Xi hq hδ s
  | m + 1 => by
    simp only [H, Hi]
    rw [mul_assoc, ← mul_assoc (H δ q N s m), H_mul_Hi s m, one_mul, X_mul_Xi hq hδ]

include hq hδ in
theorem Hi_mul_H (s : ℕ) : ∀ m, Hi δ q N s m * H δ q N s m = 1
  | 0 => Xi_mul_X hq hδ s
  | m + 1 => by
    simp only [H, Hi]
    rw [mul_assoc, ← mul_assoc (Xi δ q N _), Xi_mul_X hq hδ, one_mul, Hi_mul_H s m]

/-- `H s m` commutes with every generator at distance `≥ 2` from `[s, s+m]`. -/
theorem H_comm_E (s : ℕ) : ∀ (m : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + m + 2 ≤ j) →
    Commute (H δ q N s m) (E δ N j)
  | 0, j, h => X_comm_E (by omega)
  | m + 1, j, h => (X_comm_E (by omega)).mul_left (H_comm_E s m (by omega))

theorem H_comm_X (s : ℕ) : ∀ (m : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + m + 2 ≤ j) →
    Commute (H δ q N s m) (X δ q N j)
  | 0, j, h => X_comm_X (by omega)
  | m + 1, j, h => (X_comm_X (by omega)).mul_left (H_comm_X s m (by omega))

/-- Disjoint far blocks commute. -/
theorem H_comm_H (s t m : ℕ) (h : s + m + 2 ≤ t) : ∀ p, Commute (H δ q N s m) (H δ q N t p)
  | 0 => H_comm_X s m (by omega)
  | p + 1 => (H_comm_X s m (by omega)).mul_right (H_comm_H s t m h p)

include hq hδ in
/-- **One strand past a block shifts the block down**: `H s m · e_{s+1+j} = e_{s+j} · H s m`. -/
theorem H_mul_E (s : ℕ) : ∀ (m : ℕ) {j : ℕ}, j < m → s + m < N →
    H δ q N s m * E δ N (s + 1 + j) = E δ N (s + j) * H δ q N s m
  | 0, j, hj, _ => absurd hj (Nat.not_lt_zero _)
  | m + 1, j, hj, hN => by
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
    · simp only [H]
      rw [mul_assoc, H_mul_E s m hj (by omega), ← mul_assoc, ← mul_assoc,
        (X_comm_E (by omega)).eq]
    · cases j with
      | zero =>
        simp only [H, Nat.add_zero]
        have := XX_mul_E_down (N := N) hq hδ (i := s) (by omega)
        simpa [mul_assoc] using this
      | succ j =>
        simp only [H]
        have hc := H_comm_E (N := N) (δ := δ) (q := q) s j (j := s + 1 + (j + 1)) (by omega)
        have key := XX_mul_E_down (N := N) hq hδ (i := s + j + 1) (by omega)
        rw [show s + (j + 1) + 1 = s + j + 1 + 1 by omega, show s + 1 + (j + 1) = s + j + 1 + 1 by
          omega] at *
        rw [show s + (j + 1) = s + j + 1 by omega]
        rw [mul_assoc, mul_assoc, hc.eq, ← mul_assoc, ← mul_assoc, key, mul_assoc, mul_assoc]

include hq hδ in
/-- **Two consecutive strands past a block**: `H s m · H (s+1) m · e_s = e_{s+m+1} · H s m ·
H (s+1) m`. -/
theorem HH_mul_E (s : ℕ) : ∀ (m : ℕ), s + m + 1 < N →
    H δ q N s m * H δ q N (s + 1) m * E δ N s =
      E δ N (s + m + 1) * (H δ q N s m * H δ q N (s + 1) m)
  | 0, hN => by
    simp only [H, Nat.add_zero]
    exact XX_mul_E_up hq hδ (by omega)
  | m + 1, hN => by
    have hc : Commute (H δ q N s m) (X δ q N (s + 1 + m + 1)) := H_comm_X s m (by omega)
    have hsplit : H δ q N s (m + 1) * H δ q N (s + 1) (m + 1) =
        X δ q N (s + m + 1) * X δ q N (s + m + 1 + 1) * (H δ q N s m * H δ q N (s + 1) m) := by
      simp only [H]
      rw [mul_assoc, ← mul_assoc (H δ q N s m), hc.eq]
      rw [show s + 1 + m + 1 = s + m + 1 + 1 by omega]
      simp only [mul_assoc]
    rw [hsplit, mul_assoc, HH_mul_E s m (by omega), ← mul_assoc, XX_mul_E_up hq hδ (by omega)]
    rw [show s + (m + 1) + 1 = s + m + 1 + 1 by omega, mul_assoc]

end Strand

/-! ## The cable crossing -/

section Cable

variable {N : ℕ}

variable (δ q N) in
/-- **The cable crossing** of the block `[s, s+n]` past the block `[s+n+1, s+n+m+1]`:
`C s n m = H s m · H (s+1) m ⋯ H (s+n) m`. -/
noncomputable def C (s : ℕ) : ℕ → ℕ → TLFin K δ N
  | 0, m => H δ q N s m
  | n + 1, m => C s n m * H δ q N (s + n + 1) m

variable (δ q N) in
/-- Its inverse. -/
noncomputable def Ci (s : ℕ) : ℕ → ℕ → TLFin K δ N
  | 0, m => Hi δ q N s m
  | n + 1, m => Hi δ q N (s + n + 1) m * Ci s n m

variable (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)

include hq hδ in
theorem C_mul_Ci (s : ℕ) : ∀ n m, C δ q N s n m * Ci δ q N s n m = 1
  | 0, m => H_mul_Hi hq hδ s m
  | n + 1, m => by
    simp only [C, Ci]
    rw [mul_assoc, ← mul_assoc (H δ q N _ m), H_mul_Hi hq hδ, one_mul, C_mul_Ci s n m]

include hq hδ in
theorem Ci_mul_C (s : ℕ) : ∀ n m, Ci δ q N s n m * C δ q N s n m = 1
  | 0, m => Hi_mul_H hq hδ s m
  | n + 1, m => by
    simp only [C, Ci]
    rw [mul_assoc, ← mul_assoc (Ci δ q N s n m), Ci_mul_C s n m, one_mul, Hi_mul_H hq hδ]

theorem C_comm_E (s : ℕ) : ∀ (n m : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + n + m + 2 ≤ j) →
    Commute (C δ q N s n m) (E δ N j)
  | 0, m, j, h => H_comm_E s m (by omega)
  | n + 1, m, j, h => (C_comm_E s n m (by omega)).mul_left (H_comm_E _ m (by omega))

theorem C_comm_X (s : ℕ) : ∀ (n m : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + n + m + 2 ≤ j) →
    Commute (C δ q N s n m) (X δ q N j)
  | 0, m, j, h => H_comm_X s m (by omega)
  | n + 1, m, j, h => (C_comm_X s n m (by omega)).mul_left (H_comm_X _ m (by omega))

theorem C_comm_H (s n m t : ℕ) (h : s + n + m + 2 ≤ t) :
    ∀ p, Commute (C δ q N s n m) (H δ q N t p)
  | 0 => C_comm_X s n m (by omega)
  | p + 1 => (C_comm_X s n m (by omega)).mul_right (C_comm_H s n m t h p)

include hq hδ in
/-- **Naturality, right block**: `C s n m · e_{s+n+1+j} = e_{s+j} · C s n m` for `j < m`. -/
theorem C_mul_E_right (s : ℕ) : ∀ (n m : ℕ) {j : ℕ}, j < m → s + n + m < N →
    C δ q N s n m * E δ N (s + n + 1 + j) = E δ N (s + j) * C δ q N s n m
  | 0, m, j, hj, hN => by
    simp only [C, Nat.add_zero]; exact H_mul_E hq hδ s m hj (by omega)
  | n + 1, m, j, hj, hN => by
    simp only [C]
    have h1 := H_mul_E (N := N) hq hδ (s + n + 1) m hj (by omega)
    rw [show s + n + 1 + 1 + j = s + n + 1 + 1 + j from rfl] at h1
    rw [show s + (n + 1) + 1 + j = s + n + 1 + 1 + j by omega, mul_assoc, h1,
      show s + n + 1 + j = s + n + 1 + j from rfl, ← mul_assoc, C_mul_E_right s n m hj (by omega),
      mul_assoc]

include hq hδ in
/-- **Naturality, left block**: `C s n m · e_{s+i} = e_{s+m+1+i} · C s n m` for `i < n`. -/
theorem C_mul_E_left (s : ℕ) : ∀ (n m : ℕ) {i : ℕ}, i < n → s + n + m < N →
    C δ q N s n m * E δ N (s + i) = E δ N (s + m + 1 + i) * C δ q N s n m
  | 0, m, i, hi, _ => absurd hi (Nat.not_lt_zero _)
  | n + 1, m, i, hi, hN => by
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · simp only [C]
      rw [mul_assoc, (H_comm_E (s + n + 1) m (j := s + i) (by omega)).eq, ← mul_assoc,
        C_mul_E_left s n m hi (by omega), mul_assoc]
    · cases i with
      | zero =>
        simp only [C, Nat.add_zero]
        have := HH_mul_E (N := N) hq hδ s m (by omega)
        rw [this]
      | succ i =>
        simp only [C]
        have key := HH_mul_E (N := N) hq hδ (s + i + 1) m (by omega)
        have hc := C_comm_E (δ := δ) (q := q) (N := N) s i m (j := s + i + 1 + m + 1) (by omega)
        rw [show s + (i + 1) = s + i + 1 by omega,
          show s + m + 1 + (i + 1) = s + i + 1 + m + 1 by omega]
        rw [mul_assoc (C δ q N s i m * _), mul_assoc (C δ q N s i m), ← mul_assoc (H δ q N (s + i + 1) m),
          key, ← mul_assoc, hc.eq, mul_assoc, mul_assoc]

/-! ### The hexagons -/

/-- `H k (m + p + 1) = H (k + m + 1) p · H k m`. -/
theorem H_split (k m : ℕ) : ∀ p, H δ q N k (m + p + 1) = H δ q N (k + m + 1) p * H δ q N k m
  | 0 => rfl
  | p + 1 => by
    show X δ q N (k + (m + p + 1) + 1) * H δ q N k (m + p + 1) = _
    rw [H_split k m p]
    show _ = X δ q N (k + m + 1 + p + 1) * H δ q N (k + m + 1) p * H δ q N k m
    rw [show k + (m + p + 1) + 1 = k + m + 1 + p + 1 by omega, mul_assoc]

/-- **First hexagon**: splitting the left block, `C s (n+m+1) p = C s n p · C (s+n+1) m p`. -/
theorem C_hex_left (s n p : ℕ) : ∀ m,
    C δ q N s (n + m + 1) p = C δ q N s n p * C δ q N (s + n + 1) m p
  | 0 => rfl
  | m + 1 => by
    show C δ q N s (n + m + 1) p * H δ q N (s + (n + m + 1) + 1) p = _
    rw [C_hex_left s n p m]
    show _ = C δ q N s n p * (C δ q N (s + n + 1) m p * H δ q N (s + n + 1 + m + 1) p)
    rw [show s + (n + m + 1) + 1 = s + n + 1 + m + 1 by omega, mul_assoc]

/-- **Second hexagon**: splitting the right block,
`C s n (m+p+1) = C (s+m+1) n p · C s n m`. -/
theorem C_hex_right (s m p : ℕ) : ∀ n,
    C δ q N s n (m + p + 1) = C δ q N (s + m + 1) n p * C δ q N s n m
  | 0 => H_split s m p
  | n + 1 => by
    show C δ q N s n (m + p + 1) * H δ q N (s + n + 1) (m + p + 1) = _
    rw [C_hex_right s m p n, H_split]
    show _ = C δ q N (s + m + 1) n p * H δ q N (s + m + 1 + n + 1) p *
      (C δ q N s n m * H δ q N (s + n + 1) m)
    have hc := C_comm_H (δ := δ) (q := q) (N := N) s n m (s + n + 1 + m + 1) (by omega) p
    rw [show s + m + 1 + n + 1 = s + n + 1 + m + 1 by omega]
    simp only [mul_assoc]
    rw [← mul_assoc (C δ q N s n m), hc.eq, mul_assoc]

end Cable

/-! ## Placing a smaller algebra on a block of strands -/

section Place

variable {N : ℕ}

variable (δ) in
/-- `pl t M h : TL_{M+1} → TL_{N+1}`, `e_j ↦ e_{t+j}`: the strands `[t, t+M]`. -/
noncomputable def pl (t M : ℕ) (h : t + M ≤ N) : TLFin K δ M →ₐ[K] TLFin K δ N :=
  lift K δ adjFin (fun j => E δ N (t + j))
    (fun j => by (try dsimp only); rw [E_of_lt (by omega)]; exact e_sq _)
    (fun i j hij => by
      (try dsimp only)
      rw [E_of_lt (by omega), E_of_lt (by omega)]
      exact e_adjacent (by simp only [adjFin] at hij ⊢; omega))
    (fun i j hij => by
      (try dsimp only)
      rw [E_of_lt (by omega), E_of_lt (by omega)]
      exact e_farCommute (by simp only [adjFin] at hij ⊢; omega))

@[simp] theorem pl_e (t M : ℕ) (h : t + M ≤ N) (j : Fin M) :
    pl δ t M h (e K δ adjFin j) = E δ N (t + j) := lift_e _ _ _ _ _ _ _ j

theorem pl_E (t M : ℕ) (h : t + M ≤ N) {j : ℕ} (hj : j < M) :
    pl δ t M h (E δ M j) = E δ N (t + j) := by
  rw [E_of_lt hj, pl_e]

theorem pl_X (t M : ℕ) (h : t + M ≤ N) {i : ℕ} (hi : i < M) :
    pl δ t M h (X δ q M i) = X δ q N (t + i) := by
  rw [X_eq hi, X_eq (by omega), map_sub, map_smul, map_one, pl_E t M h hi]

theorem pl_H (t M : ℕ) (h : t + M ≤ N) (a : ℕ) : ∀ m, a + m < M →
    pl δ t M h (H δ q M a m) = H δ q N (t + a) m
  | 0, hm => pl_X t M h (by omega)
  | m + 1, hm => by
    show pl δ t M h (X δ q M (a + m + 1) * H δ q M a m) = X δ q N (t + a + m + 1) * _
    rw [map_mul, pl_X t M h (by omega), pl_H t M h a m (by omega),
      show t + (a + m + 1) = t + a + m + 1 by omega]

theorem pl_C (t M : ℕ) (h : t + M ≤ N) (a m : ℕ) : ∀ n, a + n + m < M →
    pl δ t M h (C δ q M a n m) = C δ q N (t + a) n m
  | 0, hn => pl_H t M h a m (by omega)
  | n + 1, hn => by
    show pl δ t M h (C δ q M a n m * H δ q M (a + n + 1) m) =
      C δ q N (t + a) n m * H δ q N (t + a + n + 1) m
    rw [map_mul, pl_C t M h a m n (by omega), pl_H t M h _ m (by omega),
      show t + (a + n + 1) = t + a + n + 1 by omega]

/-- An algebra map out of `TL` is determined, up to conjugation by `c`, by the generators. -/
theorem conj_of_gens {M : ℕ} {B : Type*} [Ring B] [Algebra K B]
    (f g : TLFin K δ M →ₐ[K] B) (c : B) (hg : ∀ i, c * f (e K δ adjFin i) = g (e K δ adjFin i) * c)
    (x : TLFin K δ M) : c * f x = g x * c := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨j, rfl⟩ := hy; exact hg j
  | algebraMap r => rw [AlgHom.commutes, AlgHom.commutes, Algebra.commutes]
  | add y z _ _ hy hz => rw [map_add, map_add, mul_add, add_mul, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, map_mul, ← mul_assoc, hy, mul_assoc, hz, mul_assoc]

variable (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)

include hq hδ in
/-- **Naturality of the cable crossing, right block.** -/
theorem C_mul_pl_right (s n m : ℕ) (hN : s + n + m < N) (x : TLFin K δ m) :
    C δ q N s n m * pl δ (s + n + 1) m (by omega) x = pl δ s m (by omega) x * C δ q N s n m :=
  conj_of_gens _ _ _ (fun j => by
    rw [pl_e, pl_e]; exact C_mul_E_right hq hδ s n m j.isLt hN) x

include hq hδ in
/-- **Naturality of the cable crossing, left block.** -/
theorem C_mul_pl_left (s n m : ℕ) (hN : s + n + m < N) (x : TLFin K δ n) :
    C δ q N s n m * pl δ s n (by omega) x = pl δ (s + m + 1) n (by omega) x * C δ q N s n m :=
  conj_of_gens _ _ _ (fun i => by
    rw [pl_e, pl_e]; exact C_mul_E_left hq hδ s n m i.isLt hN) x

end Place

/-! ## The half twist and the full twist -/

section Twist

variable {N : ℕ}

variable (δ q N) in
/-- **The half twist** on the strands `[s, s+n]`: `D s 0 = 1`, `D s (n+1) = D (s+1) n · C s n 0`
(move the first `n + 1` strands past the last one, then half-twist them). -/
noncomputable def D : ℕ → ℕ → TLFin K δ N
  | _, 0 => 1
  | s, n + 1 => D (s + 1) n * C δ q N s n 0

variable (δ q N) in
/-- **The full twist** `Θ s n = D s n · D s n` on the strands `[s, s+n]`. -/
noncomputable def Θ (s n : ℕ) : TLFin K δ N := D δ q N s n * D δ q N s n

theorem D_comm_X : ∀ (n s : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + n + 1 ≤ j) →
    Commute (D δ q N s n) (X δ q N j)
  | 0, s, j, _ => Commute.one_left _
  | n + 1, s, j, h => (D_comm_X n (s + 1) (by omega)).mul_left (C_comm_X s n 0 (by omega))

theorem D_comm_E : ∀ (n s : ℕ) {j : ℕ}, (j + 2 ≤ s ∨ s + n + 1 ≤ j) →
    Commute (D δ q N s n) (E δ N j)
  | 0, s, j, _ => Commute.one_left _
  | n + 1, s, j, h => (D_comm_E n (s + 1) (by omega)).mul_left (C_comm_E s n 0 (by omega))

/-- Everything commuting with the crossings `σ_j`, `s ≤ j ≤ s + m`, commutes with `H s m`. -/
theorem H_comm_of (s : ℕ) (y : TLFin K δ N) : ∀ m, (∀ j, s ≤ j → j ≤ s + m → Commute (X δ q N j) y) →
    Commute (H δ q N s m) y
  | 0, h => h s le_rfl (by omega)
  | m + 1, h => (h _ (by omega) (by omega)).mul_left (H_comm_of s y m fun j h1 h2 => h j h1 (by omega))

theorem C_comm_of (s m : ℕ) (y : TLFin K δ N) : ∀ n,
    (∀ j, s ≤ j → j ≤ s + n + m → Commute (X δ q N j) y) → Commute (C δ q N s n m) y
  | 0, h => H_comm_of s y m fun j h1 h2 => h j h1 (by omega)
  | n + 1, h => (C_comm_of s m y n fun j h1 h2 => h j h1 (by omega)).mul_left
      (H_comm_of _ y m fun j h1 h2 => h j (by omega) (by omega))

theorem D_comm_D (s n t p : ℕ) (h : s + n + 1 ≤ t) : Commute (D δ q N s n) (D δ q N t p) := by
  induction n generalizing s with
  | zero => exact Commute.one_left _
  | succ n ih =>
    exact (ih (s + 1) (by omega)).mul_left
      (C_comm_of s 0 _ n fun j _ h2 => (D_comm_X p t (by omega)).symm)

theorem pl_D (t M : ℕ) (h : t + M ≤ N) : ∀ (n a : ℕ), a + n ≤ M →
    pl δ t M h (D δ q M a n) = D δ q N (t + a) n
  | 0, a, _ => map_one _
  | n + 1, a, hn => by
    show pl δ t M h (D δ q M (a + 1) n * C δ q M a n 0) = D δ q N (t + a + 1) n * C δ q N (t + a) n 0
    rw [map_mul, pl_D t M h n (a + 1) (by omega), pl_C t M h a 0 n (by omega)]
    rfl

variable (hq : IsUnit q) (hδ : δ = q + Ring.inverse q)

variable (δ q N) in
/-- The inverse half twist: `Di s (n+1) = Ci s n 0 · Di (s+1) n`. -/
noncomputable def Di : ℕ → ℕ → TLFin K δ N
  | _, 0 => 1
  | s, n + 1 => Ci δ q N s n 0 * Di (s + 1) n

variable (δ q N) in
/-- The inverse full twist. -/
noncomputable def Θi (s n : ℕ) : TLFin K δ N := Di δ q N s n * Di δ q N s n

include hq hδ in
theorem D_mul_Di : ∀ (n s : ℕ), D δ q N s n * Di δ q N s n = 1
  | 0, s => mul_one 1
  | n + 1, s => by
    show D δ q N (s + 1) n * C δ q N s n 0 * (Ci δ q N s n 0 * Di δ q N (s + 1) n) = 1
    rw [mul_assoc, ← mul_assoc (C δ q N s n 0), C_mul_Ci hq hδ, one_mul, D_mul_Di n (s + 1)]

include hq hδ in
theorem Di_mul_D : ∀ (n s : ℕ), Di δ q N s n * D δ q N s n = 1
  | 0, s => mul_one 1
  | n + 1, s => by
    show Ci δ q N s n 0 * Di δ q N (s + 1) n * (D δ q N (s + 1) n * C δ q N s n 0) = 1
    rw [mul_assoc, ← mul_assoc (Di δ q N (s + 1) n), Di_mul_D n (s + 1), one_mul, Ci_mul_C hq hδ]

include hq hδ in
theorem Θ_mul_Θi (s n : ℕ) : Θ δ q N s n * Θi δ q N s n = 1 := by
  rw [Θ, Θi, mul_assoc, ← mul_assoc (D δ q N s n) (Di δ q N s n), D_mul_Di hq hδ, one_mul,
    D_mul_Di hq hδ]

include hq hδ in
theorem Θi_mul_Θ (s n : ℕ) : Θi δ q N s n * Θ δ q N s n = 1 := by
  rw [Θ, Θi, mul_assoc, ← mul_assoc (Di δ q N s n) (D δ q N s n), Di_mul_D hq hδ, one_mul,
    Di_mul_D hq hδ]

include hq hδ in
/-- **Yang–Baxter for blocks**: `C (s+1) n m · C s (n+m+1) 0 = C s m 0 · C s n (m+1)`. -/
theorem C_yang_baxter (s n m : ℕ) (hN : s + n + m + 1 < N) :
    C δ q N (s + 1) n m * C δ q N s (n + m + 1) 0 = C δ q N s m 0 * C δ q N s n (m + 1) := by
  have h2 := C_hex_right (δ := δ) (q := q) (N := N) s 0 m n
  rw [show 0 + m + 1 = m + 1 by omega, show s + 0 + 1 = s + 1 by omega] at h2
  have hnat := C_mul_pl_right (N := N) hq hδ s n (m + 1) (by omega) (C δ q (m + 1) 0 m 0)
  rw [pl_C _ _ _ 0 0 m (by omega), pl_C _ _ _ 0 0 m (by omega)] at hnat
  simp only [Nat.add_zero] at hnat
  rw [C_hex_left, ← mul_assoc, ← h2, hnat]

include hq hδ in
/-- **The half twist on any split**: `D s (n+m+1) = D s m · D (s+m+1) n · C s n m`. -/
theorem D_split (s n : ℕ) (m : ℕ) (hN : s + n + m + 1 ≤ N) :
    D δ q N s (n + m + 1) = D δ q N s m * D δ q N (s + m + 1) n * C δ q N s n m := by
  induction m generalizing s with
  | zero => show D δ q N (s + 1) n * C δ q N s n 0 = 1 * D δ q N (s + 0 + 1) n * _; simp
  | succ m ih =>
    show D δ q N (s + 1) (n + m + 1) * C δ q N s (n + m + 1) 0 =
      D δ q N (s + 1) m * C δ q N s m 0 * D δ q N (s + (m + 1) + 1) n * C δ q N s n (m + 1)
    have hc : Commute (C δ q N s m 0) (D δ q N (s + (m + 1) + 1) n) :=
      C_comm_of s 0 _ m fun j _ h2 => (D_comm_X n _ (by omega)).symm
    rw [ih (s + 1) (by omega), show s + 1 + m + 1 = s + (m + 1) + 1 by omega,
      mul_assoc (D δ q N (s + 1) m * _), C_yang_baxter hq hδ s n m (by omega),
      mul_assoc (D δ q N (s + 1) m), ← mul_assoc (D δ q N (s + (m + 1) + 1) n), ← hc.eq]
    simp only [mul_assoc]

include hq hδ in
/-- **The half twist reverses its block**: `D s n · e_{s+i} = e_{s+n-1-i} · D s n`. -/
theorem D_mul_E : ∀ (n s : ℕ) {i : ℕ}, i < n → s + n ≤ N →
    D δ q N s n * E δ N (s + i) = E δ N (s + n - 1 - i) * D δ q N s n
  | 0, s, i, hi, _ => absurd hi (Nat.not_lt_zero _)
  | n + 1, s, i, hi, hN => by
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | hin
    · show D δ q N (s + 1) n * C δ q N s n 0 * E δ N (s + i) =
        E δ N (s + (n + 1) - 1 - i) * (D δ q N (s + 1) n * C δ q N s n 0)
      have h1 := C_mul_E_left (N := N) hq hδ s n 0 hi (by omega)
      have h2 := D_mul_E n (s + 1) hi (by omega)
      rw [show s + 0 + 1 + i = s + 1 + i by omega] at h1
      rw [mul_assoc, h1, ← mul_assoc, h2, mul_assoc, show s + 1 + n - 1 - i = s + (n + 1) - 1 - i by
        omega]
    · rw [hin]
      have hs := D_split (N := N) hq hδ s 0 n (by omega)
      rw [show 0 + n + 1 = n + 1 by omega] at hs
      rw [hs, show D δ q N (s + n + 1) 0 = 1 from rfl, mul_one]
      cases n with
      | zero =>
        simp only [D, C, H, one_mul, Nat.add_zero]
        by_cases h : s < N
        · rw [X_eq h]
          exact ((Commute.one_left _).smul_left _).sub_left (Commute.refl _)
        · unfold X; rw [if_neg h, one_mul, mul_one]; simp
      | succ n =>
        have h1 := C_mul_E_right (N := N) hq hδ s 0 (n + 1) (j := n) (by omega) (by omega)
        have h2 := D_mul_E (n + 1) s (i := n) (by omega) (by omega)
        rw [show s + 0 + 1 + n = s + (n + 1) by omega] at h1
        rw [mul_assoc, h1, ← mul_assoc, h2, mul_assoc]
        congr 2; omega

include hq hδ in
/-- **The full twist is central in its block**. -/
theorem Θ_mul_E (n s : ℕ) {i : ℕ} (hi : i < n) (hN : s + n ≤ N) :
    Θ δ q N s n * E δ N (s + i) = E δ N (s + i) * Θ δ q N s n := by
  unfold Θ
  have h1 := D_mul_E (N := N) hq hδ n s hi hN
  have h2 := D_mul_E (N := N) hq hδ n s (i := n - 1 - i) (by omega) hN
  rw [show s + (n - 1 - i) = s + n - 1 - i by omega, show s + n - 1 - (n - 1 - i) = s + i by
    omega] at h2
  rw [mul_assoc, h1, ← mul_assoc, h2, mul_assoc]

theorem Θ_comm_E (n s : ℕ) {j : ℕ} (h : j + 2 ≤ s ∨ s + n + 1 ≤ j) :
    Commute (Θ δ q N s n) (E δ N j) :=
  (D_comm_E n s h).mul_left (D_comm_E n s h)

include hq hδ in
/-- **The balancing identity**:
`Θ s (n+m+1) = Θ s n · Θ (s+n+1) m · C s m n · C s n m`. -/
theorem Θ_balance (s n m : ℕ) (hN : s + n + m + 1 ≤ N) :
    Θ δ q N s (n + m + 1) =
      Θ δ q N s n * Θ δ q N (s + n + 1) m * C δ q N s m n * C δ q N s n m := by
  have hsplit1 := D_split (N := N) hq hδ s m n (by omega)
  have hsplit2 := D_split (N := N) hq hδ s n m hN
  rw [show m + n + 1 = n + m + 1 by omega] at hsplit1
  have hnat_l := C_mul_pl_left (N := N) hq hδ s m n (by omega) (D δ q m 0 m)
  have hnat_r := C_mul_pl_right (N := N) hq hδ s m n (by omega) (D δ q n 0 n)
  rw [pl_D s m _ m 0 (by omega), pl_D (s + n + 1) m _ m 0 (by omega)] at hnat_l
  rw [pl_D (s + m + 1) n _ n 0 (by omega), pl_D s n _ n 0 (by omega)] at hnat_r
  simp only [Nat.add_zero] at hnat_l hnat_r
  have hc : Commute (D δ q N s n) (D δ q N (s + n + 1) m) := D_comm_D s n _ m le_rfl
  unfold Θ
  nth_rewrite 2 [hsplit2]
  rw [hsplit1]
  -- `D s n · D' · C s m n · (D s m · D (s+m+1) n · C s n m)`
  rw [show D δ q N s n * D δ q N (s + n + 1) m * C δ q N s m n *
      (D δ q N s m * D δ q N (s + m + 1) n * C δ q N s n m) =
      D δ q N s n * D δ q N (s + n + 1) m * ((C δ q N s m n * D δ q N s m) *
        D δ q N (s + m + 1) n) * C δ q N s n m by simp only [mul_assoc]]
  rw [hnat_l, mul_assoc (D δ q N (s + n + 1) m), hnat_r]
  rw [show D δ q N s n * D δ q N (s + n + 1) m *
      (D δ q N (s + n + 1) m * (D δ q N s n * C δ q N s m n)) * C δ q N s n m =
      D δ q N s n * (D δ q N (s + n + 1) m * D δ q N (s + n + 1) m * D δ q N s n) *
        C δ q N s m n * C δ q N s n m by simp only [mul_assoc]]
  rw [show D δ q N (s + n + 1) m * D δ q N (s + n + 1) m * D δ q N s n =
      D δ q N s n * (D δ q N (s + n + 1) m * D δ q N (s + n + 1) m) by
    rw [mul_assoc, ← hc.eq, ← mul_assoc, ← mul_assoc, hc.eq, mul_assoc]]
  simp only [mul_assoc]

end Twist

end QOU.HeckeTemperleyLieb.TLHeckeHalfTwist
