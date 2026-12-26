import Mathlib.Tactic
import QOU.Nuclear.PauliLadderFermiSpacing
import QOU.Nuclear.FermiSpacingFromWeylCount
import QOU.Nuclear.LayerSpacingConjectures

/-!
# `QOU.Nuclear.PauliLadderSpacingFreedom` — what the ladder premises say about the Fermi energy

Beans `qou-v0gn`, `qou-cojh`. `FermiSpacing` says `3·A·d_A = 8·ε`. Here:

* `eight_mul_eq_zero_of_all`: asked at `A = 0` as well, that law forces `8·ε = 0`. The class
  therefore asks it for `0 < A` only.
* `fermiSpacing_exists`: for every `ε` there are a spacing and a correction satisfying the class,
  when the positive integers are units. So the ladder identities and the spacing law do not fix `ε`.
* `weyl_data_exists`: the level-count premises of `spacing_of_weyl` hold for every unit `ε`, so
  they do not fix it either.
* `epsF_unique`: one spacing at one `A > 0` fixes `ε`. Exactly one number is missing.
* `epsF_eq_zero_of_no_correction`: if one even-even nucleus with `N ≠ Z` has no ladder energy, as
  for nucleons fixed one to a site, then `ε = 0`.
* `layer_width_eq_zero`: on the fold closures `FermiSpacing` and `LayerSpacingLaw` hold together
  only for `w = 0` and `c₀ = 4·ε`.
* `ladder_ne_gas`, `ladder_lt_gas`: at `Z = 0` the ladder energy is not the Fermi-gas energy it is
  read from; the gas costs more. The ladder is the quadratic term of the gas only.

No measured value and no energy scale.
-/

namespace QOU.Nuclear.PauliLadderSpacingFreedom

open QOU.Nuclear.PauliLadderFermiSpacing QOU.Nuclear.LayerSpacingConjectures
  QOU.Nuclear.FoldLevelLadder

section Ring

variable {R : Type*} [CommRing R]

/-- The spacing law asked for every `A`, zero included, forces `8·ε = 0`. -/
theorem eight_mul_eq_zero_of_all {ε : R} {d : ℕ → R}
    (h : ∀ A : ℕ, d A * (3 * (A : R)) = 8 * ε) : 8 * ε = 0 := by
  simpa using (h 0).symm

/-- Every `ε` occurs: the class does not fix the Fermi energy. -/
theorem fermiSpacing_exists (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (ε : R) :
    ∃ (d : ℕ → R) (corr : ℕ → ℕ → R), FermiSpacing R ε d corr := by
  refine ⟨fun A => 8 * ε * Ring.inverse ((3 * A : ℕ) : R),
    fun N Z => ladderShift (8 * ε * Ring.inverse ((3 * (N + Z) : ℕ) : R)) N Z, ⟨?_, fun _ _ => rfl⟩⟩
  intro A hA
  have h := Ring.inverse_mul_cancel _ (hu (3 * A) (by omega))
  push_cast at h ⊢
  linear_combination 8 * ε * h

/-- The premises of `spacing_of_weyl` hold for every unit `ε` and every `A > 0`. -/
theorem weyl_data_exists (hu : ∀ n : ℕ, 0 < n → IsUnit (n : R)) (ε : R) (hε : IsUnit ε)
    (A : ℕ) (hA : 0 < A) :
    ∃ C u k N N' d : R, N = C * k ^ 3 ∧ ε = u * k ^ 2 ∧ N' * (2 * u * k) = 3 * C * k ^ 2 ∧
      4 * N = A ∧ d * N' = 1 := by
  obtain ⟨e, he⟩ := hε.exists_right_inv
  obtain ⟨f, hf⟩ := (hu 4 (by norm_num)).exists_right_inv
  obtain ⟨g, hg⟩ := (hu 8 (by norm_num)).exists_right_inv
  obtain ⟨a, ha⟩ := (hu (3 * A) (by omega)).exists_right_inv
  push_cast at hf hg ha
  refine ⟨A * f, ε, 1, A * f, 3 * A * g * e, 8 * ε * a, by ring, by ring, ?_, ?_, ?_⟩
  · linear_combination 6 * A * g * he - 6 * A * g * hf + 3 * A * f * hg
  · linear_combination (A : R) * hf
  · linear_combination 8 * g * ε * e * ha + ε * e * hg + he

end Ring

section Domain

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- One spacing at one nucleus fixes `ε`. -/
theorem epsF_unique {ε ε' : R} {d d' : ℕ → R} {corr corr' : ℕ → ℕ → R}
    (h : FermiSpacing R ε d corr) (h' : FermiSpacing R ε' d' corr') {A : ℕ} (hA : 0 < A)
    (hd : d A = d' A) : ε = ε' := by
  have h1 := h.spacing_eq A hA
  have h2 := h'.spacing_eq A hA
  exact mul_left_cancel₀ (by norm_num : (8 : R) ≠ 0) (by rw [← h1, ← h2, hd])

/-- No ladder energy at one even-even nucleus with `N ≠ Z` forces `ε = 0`. -/
theorem epsF_eq_zero_of_no_correction (h2 : IsUnit (2 : R)) {ε : R} {d : ℕ → R}
    {corr : ℕ → ℕ → R} [FermiSpacing R ε d corr] {a b : ℕ} (hab : a ≠ b)
    (h0 : corr (2 * a) (2 * b) = 0) : ε = 0 := by
  have h := asymmetry_coefficient (epsF := ε) (spacing := d) (correction := corr) h2 a b (by omega)
  rw [h0, zero_mul] at h
  refine (mul_eq_zero.mp h.symm).resolve_right (pow_ne_zero 2 (sub_ne_zero.mpr ?_))
  exact_mod_cast fun e : 2 * a = 2 * b => hab (by omega)

/-- At a fold closure the Fermi spacing reads `(n+2)·ω = 4·ε`. -/
theorem layer_eq_fermi {ε : R} {d dl ω a : ℕ → R} {corr : ℕ → ℕ → R} (h : FermiSpacing R ε d corr)
    {n : ℕ} (hn : 1 ≤ n) (hA : IsAsymCoeff ω dl a n) (hd : dl n = d (foldClosure n)) :
    ((n : R) + 2) * ω n = 4 * ε := by
  have hpos : 0 < foldClosure n := by
    have h3 := three_mul_foldClosure n
    have : 0 < 2 * n * (n + 1) * (n + 2) := by positivity
    omega
  have h1 := h.spacing_eq _ hpos
  have h2 := twelve_asymCoeff hA
  refine mul_left_cancel₀ (by norm_num : (2 : R) ≠ 0) ?_
  rw [← hd] at h1
  linear_combination (-2 : R) * h2 + 3 * hA.2 + h1

/-- The two spacing laws hold on the same ladder only in the radius-law case. -/
theorem layer_width_eq_zero {ε c₀ w : R} {d dl ω a : ℕ → R} {corr : ℕ → ℕ → R}
    (h : FermiSpacing R ε d corr) (hl : LayerSpacingLaw ω c₀ w)
    (hA : ∀ n, 1 ≤ n → IsAsymCoeff ω dl a n) (hd : ∀ n, 1 ≤ n → dl n = d (foldClosure n)) :
    w = 0 ∧ c₀ = 4 * ε := by
  have e : ∀ n : ℕ, 1 ≤ n → c₀ + ((n : R) + 2) * w = 4 * ε := fun n hn => by
    rw [← hl.law n hn, mul_comm]; exact layer_eq_fermi h hn (hA n hn) (hd n hn)
  have e1 := e 1 le_rfl
  have e2 := e 2 (by norm_num)
  push_cast at e1 e2
  have hw : w = 0 := by linear_combination e2 - e1
  exact ⟨hw, by rw [hw] at e1; linear_combination e1⟩

/-- **The ladder is not the gas.** `c³ = 4` is the ratio of the Fermi energies at `Z = 0` and at
`N = Z`, cubed (density doubled, exponent `2/3`). The gas energy above the symmetric one is `E`
with `5·E = 3·A·ε·(c − 1)`; the ladder with the same `ε` has `3·E = ε·A`. Both cannot hold. -/
theorem ladder_ne_gas {ε c E : R} {A : ℕ} (hA : A ≠ 0) (hε : ε ≠ 0) (hc : c ^ 3 = 4)
    (hgas : 5 * E = 3 * A * ε * (c - 1)) : 3 * E ≠ ε * A := by
  intro hl
  have hA' : (A : R) * ε ≠ 0 := mul_ne_zero (by exact_mod_cast hA) hε
  have h9 : 9 * c = 14 := mul_left_cancel₀ hA' (by linear_combination 5 * hl - 3 * hgas)
  have : (2916 : R) = 2744 := by
    linear_combination (-729 : R) * hc + ((9 * c) ^ 2 + 14 * (9 * c) + 196) * h9
  norm_num at this

end Domain

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- At `Z = 0` the gas energy exceeds the ladder energy. -/
theorem ladder_lt_gas {ε c E : R} {A : ℕ} (hA : 0 < A) (hε : 0 < ε) (hc : c ^ 3 = 4)
    (hgas : 5 * E = 3 * A * ε * (c - 1)) : ε * A < 3 * E := by
  have h9 : 14 < 9 * c := by
    by_contra h
    have h' : 9 * c ≤ 14 := not_lt.mp h
    have : (9 * c) ^ 3 ≤ 14 ^ 3 := (Odd.strictMono_pow (by decide : Odd 3)).monotone h'
    have e : (9 * c) ^ 3 = 2916 := by linear_combination (729 : R) * hc
    rw [e] at this; norm_num at this
  have hA' : (0 : R) < A := by exact_mod_cast hA
  have := mul_pos (mul_pos hA' hε) (sub_pos.mpr h9)
  linarith

end Ordered

end QOU.Nuclear.PauliLadderSpacingFreedom
