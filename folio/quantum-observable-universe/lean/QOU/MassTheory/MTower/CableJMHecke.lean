/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# The Hecke algebra as a Jucys–Murphy tower

`H_n(q)` (`QOU.SchurWeyl.Hecke`, generators `σ_0, …, σ_{n−1}`) is a `JMTower` with window bound
`n`: the generators are `σ_i` inside the window and the scalar `q` past it (a root of the
quadratic relation), and the multiplicative Jucys–Murphy elements are `L_0 = 1`,
`L_{i+1} = s_i L_i s_i`.

* `gen_jm_lt`, `gen_jm_gt`: `σ_i` commutes with `L_j` for `j < i` (far commutation) and for
  `i + 2 ≤ j ≤ n` (the braid relation at `j = i + 2`, then far commutation).
* `jm_comm`: the `L_j` commute (inside the window by the previous facts; past it `L_j` is a scalar
  multiple of `L_n`).
* `heckeTower`: the resulting tower, so the spectral theorem of `CableJMSpectrum` applies to `H_n`.
-/
import QOU.MassTheory.MTower.CableJMSpectrum
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import HeckeTemperleyLieb.BraidMonoidTwist

namespace QOU.MassTheory.MTower.CableJMHecke
open QOU.SchurWeyl QOU.MassTheory.MTower.CableJMSpectrum

variable {R : Type*} [CommRing R] (q qi : R) (n : ℕ)

/-- Generators of `H_n`, extended by the scalar `q` past the window. -/
noncomputable def gen (i : ℕ) : Hecke R q qi n :=
  if h : i < n then Hecke.σ R q qi n ⟨i, h⟩ else q • (1 : Hecke R q qi n)

/-- Multiplicative Jucys–Murphy elements of `H_n`. -/
noncomputable def jm : ℕ → Hecke R q qi n
  | 0 => 1
  | i + 1 => gen q qi n i * jm i * gen q qi n i

variable {q qi n}

theorem gen_quad (hq : q * qi = 1) (i : ℕ) :
    gen q qi n i * gen q qi n i = (q - qi) • gen q qi n i + 1 := by
  unfold gen; split_ifs with h
  · exact Hecke.σ_quadratic_qou R q qi n hq _
  · rw [smul_mul_smul_comm, one_mul, smul_smul, ← sub_eq_zero]
    rw [show (q * q) • (1 : Hecke R q qi n) - (((q - qi) * q) • (1 : Hecke R q qi n) + 1)
      = (q * q - (q - qi) * q - 1) • (1 : Hecke R q qi n) by module]
    rw [show q * q - (q - qi) * q - 1 = q * qi - 1 by ring, hq, sub_self, zero_smul]

theorem gen_far {i j : ℕ} (h : i + 2 ≤ j) : gen q qi n i * gen q qi n j = gen q qi n j * gen q qi n i := by
  unfold gen
  by_cases h2 : j < n
  · rw [dif_pos (by omega : i < n), dif_pos h2]
    exact (Hecke.σ_commute R q qi n ⟨j, h2⟩ ⟨i, by omega⟩ h).symm
  · rw [dif_neg h2, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]

theorem gen_braid {i : ℕ} (h : i + 1 < n) :
    gen q qi n i * gen q qi n (i + 1) * gen q qi n i
      = gen q qi n (i + 1) * gen q qi n i * gen q qi n (i + 1) := by
  unfold gen; rw [dif_pos (by omega), dif_pos h]
  exact Hecke.σ_braid R q qi n ⟨i, by omega⟩ h

/-- The `L_j` are the Murphy elements of the sequence `gen`. -/
theorem jm_eq_murphy : ∀ j, jm q qi n j = BraidMonoidTwist.murphy (gen q qi n) j
  | 0 => rfl
  | j + 1 => by rw [jm, jm_eq_murphy j, BraidMonoidTwist.murphy]

theorem gen_jm_lt {i : ℕ} (j : ℕ) (h : j < i) :
    gen q qi n i * jm q qi n j = jm q qi n j * gen q qi n i := by
  rw [jm_eq_murphy]
  exact BraidMonoidTwist.murphy_comm_up (N := i + 1) (fun _ _ h _ => (gen_far h).symm) j i h
    (Nat.lt_succ_self i)

theorem gen_jm_gt {i : ℕ} (j : ℕ) (h : i + 2 ≤ j) (hj : j ≤ n) :
    gen q qi n i * jm q qi n j = jm q qi n j * gen q qi n i := by
  rw [jm_eq_murphy]
  exact BraidMonoidTwist.murphy_comm_down (fun _ => gen_braid) (fun _ _ h _ => (gen_far h).symm)
    j i h hj

theorem jm_comm_le {j : ℕ} (hj : j ≤ n) (i : ℕ) (hi : i ≤ j) :
    jm q qi n i * jm q qi n j = jm q qi n j * jm q qi n i := by
  rw [jm_eq_murphy, jm_eq_murphy]
  exact BraidMonoidTwist.murphy_comm (fun _ => gen_braid) (fun _ _ h _ => (gen_far h).symm) hj i hi

theorem jm_succ_of_ge {i : ℕ} (hi : n ≤ i) : jm q qi n (i + 1) = (q * q) • jm q qi n i := by
  simp only [jm, gen, dif_neg (show ¬ i < n by omega)]
  rw [smul_mul_assoc, one_mul, mul_smul_comm, mul_one, smul_smul]

theorem jm_eq_smul (j : ℕ) : ∃ c : R, jm q qi n j = c • jm q qi n (min j n) := by
    induction j with
    | zero => exact ⟨1, by simp⟩
    | succ j ih =>
      rcases Nat.lt_or_ge j n with h | h
      · exact ⟨1, by rw [one_smul, min_eq_left (by omega)]⟩
      · obtain ⟨c, hc⟩ := ih
        refine ⟨(q * q) * c, ?_⟩
        rw [jm_succ_of_ge h, hc, smul_smul, min_eq_right h, min_eq_right (by omega)]

theorem jm_comm (i j : ℕ) : jm q qi n i * jm q qi n j = jm q qi n j * jm q qi n i := by
  obtain ⟨a, ha⟩ := jm_eq_smul (q := q) (qi := qi) (n := n) i
  obtain ⟨b, hb⟩ := jm_eq_smul (q := q) (qi := qi) (n := n) j
  have key : jm q qi n (min i n) * jm q qi n (min j n) = jm q qi n (min j n) * jm q qi n (min i n) := by
    rcases le_total (min i n) (min j n) with h | h
    · exact jm_comm_le (min_le_right _ _) _ h
    · exact (jm_comm_le (min_le_right _ _) _ h).symm
  rw [ha, hb, smul_mul_smul_comm, smul_mul_smul_comm, key, mul_comm a b]

theorem gen_jm {i j : ℕ} (h1 : j ≠ i) (h2 : j ≠ i + 1) (hj : j ≤ n) :
    gen q qi n i * jm q qi n j = jm q qi n j * gen q qi n i := by
  rcases Nat.lt_or_ge j i with h | h
  · exact gen_jm_lt j h
  · exact gen_jm_gt j (by omega) hj

/-- **The Hecke algebra `H_n` is a Jucys–Murphy tower** with window bound `n`. -/
noncomputable def heckeTower (hq : q * qi = 1) : JMTower R (Hecke R q qi n) where
  q := q
  qi := qi
  hq := hq
  s := gen q qi n
  L := jm q qi n
  quad := gen_quad hq
  bound := n
  braid := fun _ h => gen_braid h
  far := fun _ _ h => gen_far h
  L0 := rfl
  Lsucc := fun _ => rfl
  Lcomm := jm_comm
  sL := fun _ _ h1 h2 hj => gen_jm h1 h2 hj

end QOU.MassTheory.MTower.CableJMHecke
