import MathlibExt.ConsecutiveWord
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Tactic.Ring

/-!
# Weight-space traces of a braid-group image are mirror symmetric (abstract part)

Thread "Prove the 3D binding network conjectures" (2026-12-15). Garside's half twist `Δ`
(`delta_mul`) conjugates `s_i` to `s_{k-1-i}` using only Artin's relations, in any monoid. In any
`R`-algebra with a cyclic functional `τ`, a unit `F` that reverses the generators and the weights
gives `Y = Δ⁻¹F`, which commutes with the generated subalgebra, so `τ(P_m X) = τ(P_{-m} X)`
(`trace_weight_mirror`). Ring-first: no module, no matrix, no field. The Jimbo realisation on
`(R²)^{⊗A}` is `HeckeWeightTraceMirrorJimbo.lean`.
-/

namespace QOU.Nuclear.HeckeWeightTraceMirror

open ConsecutiveWord (asc asc_zero_succ)

section Garside

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- Artin's relations among the first `n` generators `s 0, …, s (n-1)`. -/
structure BraidRel (n : ℕ) : Prop where
  braid : ∀ i, i + 1 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  far : ∀ i j, i + 2 ≤ j → j < n → s i * s j = s j * s i

/-- The half twist on the generators `s 0, …, s (k-1)`: `delta s (k+1) = asc s 0 (k+1) * delta s k`. -/
def delta : ℕ → M
  | 0 => 1
  | k + 1 => asc s 0 (k + 1) * delta k

variable {s} {n : ℕ} (h : BraidRel s n)
include h

theorem cyc_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : asc s 0 j * s i = s i * asc s 0 j :=
  (ConsecutiveWord.commute_asc fun l _ hl => (h.far l i (by omega) hi).symm).symm

theorem delta_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : delta s j * s i = s i * delta s j := by
  induction j with
  | zero => simp [delta]
  | succ j ih =>
    simp only [delta]
    rw [mul_assoc, ih (by omega), ← mul_assoc, cyc_comm h hji hi, mul_assoc]

/-- The shift: `asc s 0 k * s j = s (j+1) * asc s 0 k` for `j + 2 ≤ k`. -/
theorem cyc_shift {k j : ℕ} (hjk : j + 2 ≤ k) (hk : k ≤ n) :
    asc s 0 k * s j = s (j + 1) * asc s 0 k :=
  (ConsecutiveWord.gen_mul_asc (Nat.zero_le j) (by omega) (h.braid j (by omega))
    (fun i _ hi => (h.far i (j + 1) (by omega) (by omega)).symm)
    fun i hi hi' => h.far j i hi (by omega)).symm

theorem cyc_mul_cyc {k j : ℕ} (hjk : j + 1 ≤ k) (hk : k ≤ n) :
    asc s 0 k * asc s 0 j = asc s 1 j * asc s 0 k := by
  rw [← ConsecutiveWord.asc_shift s 0 1]
  exact ConsecutiveWord.mul_asc_of_semiconj fun i _ hi => by
    rw [add_comm 1 i]; exact cyc_shift h (by omega) hk

/-- Step (ii): `c_{m+2}² = c_{m+1} c_{m+2} s_m`. -/
theorem cyc_sq_step (m : ℕ) (hm : m + 2 ≤ n) :
    asc s 0 (m + 2) * asc s 0 (m + 2) = asc s 0 (m + 1) * asc s 0 (m + 2) * s m := by
  have e2 : asc s 0 (m + 2) = asc s 0 m * s m * s (m + 1) := by
    rw [asc_zero_succ, asc_zero_succ]
  have e1 : asc s 0 (m + 1) = asc s 0 m * s m := asc_zero_succ s m
  have hc : s (m + 1) * asc s 0 m = asc s 0 m * s (m + 1) := (cyc_comm h (le_refl _) (by omega)).symm
  calc asc s 0 (m + 2) * asc s 0 (m + 2)
      = asc s 0 (m + 1) * (s (m + 1) * asc s 0 m) * s m * s (m + 1) := by
        rw [e2, e1]; simp only [mul_assoc]
    _ = asc s 0 (m + 1) * asc s 0 m * (s (m + 1) * s m * s (m + 1)) := by
        rw [hc]; simp only [mul_assoc]
    _ = asc s 0 (m + 1) * asc s 0 m * (s m * s (m + 1) * s m) := by
        rw [h.braid m (by omega)]
    _ = asc s 0 (m + 1) * asc s 0 (m + 2) * s m := by
        rw [e2]; simp only [mul_assoc]

/-- The key identity `c_k² = s_0 c_k c_{k-1}`, written for `k = m + 1`. -/
theorem cyc_sq (m : ℕ) (hm : m + 1 ≤ n) :
    asc s 0 (m + 1) * asc s 0 (m + 1) = s 0 * asc s 0 (m + 1) * asc s 0 m := by
  cases m with
  | zero => simp [asc, zero_add]
  | succ m =>
    rw [cyc_sq_step h m (by omega)]
    have hi : s 0 * asc s 0 (m + 2) * asc s 0 m = asc s 0 (m + 1) * asc s 0 (m + 2) := by
      rw [mul_assoc, cyc_mul_cyc h (by omega) (by omega), ← mul_assoc, ← ConsecutiveWord.asc_succ']
    rw [← hi]
    have e1 : asc s 0 (m + 1) = asc s 0 m * s m := asc_zero_succ s m
    rw [e1]; simp only [mul_assoc]

/-- **Garside.** The half twist conjugates `s i` to `s (k-1-i)`. -/
theorem delta_mul {k : ℕ} (hk : k ≤ n) :
    ∀ i j, i + j + 1 = k → delta s k * s i = s j * delta s k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro i j hij
    cases k with
    | zero => omega
    | succ k =>
      cases j with
      | succ j =>
        simp only [delta]
        rw [mul_assoc, ih k (by omega) (by omega) i j (by omega), ← mul_assoc,
          cyc_shift h (by omega) hk, mul_assoc]
      | zero =>
        have hi : i = k := by omega
        subst hi
        cases i with
        | zero => simp [delta, asc, zero_add]
        | succ m =>
          have ed : delta s (m + 2) = asc s 0 (m + 2) * asc s 0 (m + 1) * delta s m := by
            simp only [delta, mul_assoc]
          rw [ed, mul_assoc, delta_comm h (le_refl _) (by omega), ← mul_assoc,
            mul_assoc (asc s 0 (m + 2)), ← asc_zero_succ s (m + 1),
            cyc_sq h (m + 1) hk]
          simp only [mul_assoc]

end Garside

section Mirror

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

theorem delta_isUnit {G : ℕ → E} {n : ℕ} (hG : ∀ i, i < n → IsUnit (G i)) :
    ∀ k, k ≤ n → IsUnit (delta G k) := by
  have hc : ∀ k, k ≤ n → IsUnit (asc G 0 k) := fun k hk =>
    ConsecutiveWord.asc_mem (H := IsUnit.submonoid E) fun i _ hi => hG i (by omega)
  intro k; induction k with
  | zero => intro _; exact isUnit_one
  | succ k ih => intro hk; exact (hc (k + 1) hk).mul (ih (by omega))

theorem delta_commute {G : ℕ → E} {X : E} {n : ℕ}
    (hX : ∀ i, i < n → Commute X (G i)) : ∀ k, k ≤ n → Commute X (delta G k) := by
  have hc : ∀ k, k ≤ n → Commute X (asc G 0 k) := fun k hk =>
    ConsecutiveWord.commute_asc fun i _ hi => hX i (by omega)
  intro k; induction k with
  | zero => intro _; exact Commute.one_right X
  | succ k ih => intro hk; exact (hc (k + 1) hk).mul_right (ih (by omega))

/-- **Weight-space traces of a braid-group image are mirror symmetric.** In an `R`-algebra `E`
with a cyclic functional `τ` (`τ(ab) = τ(ba)`, e.g. a trace), let `G 0, …, G (k-1)` be units
satisfying Artin's relations, `P m` elements commuting with every `G i` (weight projectors), and
`F` a unit with `F G_i = G_{k-1-i} F` and
`F P_m = P_{-m} F` (flip every spin and reverse the strands). Then for every `h` in the algebra
generated by the `G i`, `τ(P_m h) = τ(P_{-m} h)`. No field, no semisimplicity: the half twist
`Δ` (Garside) turns `F` into `Y = Δ⁻¹F`, which commutes with every `G i` and exchanges `P_m`
with `P_{-m}`. -/
theorem trace_weight_mirror (τ : E → R) (hτ : ∀ a b : E, τ (a * b) = τ (b * a)) {G : ℕ → E} {k : ℕ} (hB : BraidRel G k)
    (hG : ∀ i, i < k → IsUnit (G i)) {P : ℤ → E}
    (hPG : ∀ m i, i < k → Commute (P m) (G i))
    {F : E} (hF : IsUnit F)
    (hFG : ∀ i j, i + j + 1 = k → F * G i = G j * F) (hFP : ∀ m, F * P m = P (-m) * F)
    (m : ℤ) {h : E} (hh : h ∈ Algebra.adjoin R (G '' {i | i < k})) :
    τ (P m * h) = τ (P (-m) * h) := by
  obtain ⟨D, hD⟩ := delta_isUnit hG k le_rfl
  obtain ⟨Fu, hFu⟩ := hF
  have hDG : ∀ i j, i + j + 1 = k → (D : E) * G i = G j * D := by
    intro i j hij; rw [hD]; exact delta_mul hB le_rfl i j hij
  have hDinv : ∀ i j, i + j + 1 = k →
      ((D⁻¹ : (E)ˣ) : E) * G j = G i * ((D⁻¹ : (E)ˣ) : E) := by
    intro i j hij
    calc ((D⁻¹ : (E)ˣ) : E) * G j
        = ((D⁻¹ : (E)ˣ) : E) * (G j * D) * ((D⁻¹ : (E)ˣ) : E) := by
          simp only [mul_assoc, Units.mul_inv, mul_one]
      _ = ((D⁻¹ : (E)ˣ) : E) * (D * G i) * ((D⁻¹ : (E)ˣ) : E) := by
          rw [hDG i j hij]
      _ = G i * ((D⁻¹ : (E)ˣ) : E) := by
          rw [← mul_assoc, Units.inv_mul, one_mul]
  have hPD : ∀ m, Commute (P m) ((D⁻¹ : (E)ˣ) : E) := by
    intro m
    have : Commute (P m) (D : E) := by
      rw [hD]; exact delta_commute (hPG m) k le_rfl
    exact this.units_inv_right
  set Y : (E)ˣ := D⁻¹ * Fu with hY
  have hYG : ∀ i, i < k → Commute (Y : E) (G i) := by
    intro i hi
    show (Y : E) * G i = G i * Y
    simp only [hY, Units.val_mul, mul_assoc, hFu]
    rw [hFG i (k - 1 - i) (by omega), ← mul_assoc, hDinv i (k - 1 - i) (by omega), mul_assoc]
  have hYP : (Y : E) * P m = P (-m) * Y := by
    simp only [hY, Units.val_mul, mul_assoc, hFu]
    rw [hFP m, ← mul_assoc, (hPD (-m)).eq.symm, mul_assoc]
  have hYh : Commute (Y : E) h := by
    have hle : Algebra.adjoin R (G '' {i | i < k}) ≤
        Subalgebra.centralizer R {(Y : E)} := by
      rw [Algebra.adjoin_le_iff]
      rintro _ ⟨i, hi, rfl⟩
      show G i ∈ Subalgebra.centralizer R _
      rw [Subalgebra.mem_centralizer_iff]
      intro g hg
      rw [Set.mem_singleton_iff] at hg
      subst hg
      exact (hYG i hi).eq
    have := hle hh
    rw [Subalgebra.mem_centralizer_iff] at this
    exact this _ (Set.mem_singleton _)
  calc τ (P m * h)
      = τ (((Y : E) * (P m * h)) * ((Y⁻¹ : (E)ˣ) : E)) := by
        rw [mul_assoc, hτ (Y : E), mul_assoc, Units.inv_mul, mul_one]
    _ = τ (P (-m) * h) := by
        rw [← mul_assoc, hYP, mul_assoc, mul_assoc, ← mul_assoc (Y : E) h, hYh.eq,
          mul_assoc, Units.mul_inv, mul_one]

end Mirror

end QOU.Nuclear.HeckeWeightTraceMirror
