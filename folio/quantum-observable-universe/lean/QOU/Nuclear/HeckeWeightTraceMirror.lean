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

section Garside

variable {M : Type*} [Monoid M] (s : ℕ → M)

/-- Artin's relations among the first `n` generators `s 0, …, s (n-1)`. -/
structure BraidRel (n : ℕ) : Prop where
  braid : ∀ i, i + 1 < n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)
  far : ∀ i j, i + 2 ≤ j → j < n → s i * s j = s j * s i

/-- `cyc s k = s 0 * s 1 * ⋯ * s (k-1)`. -/
def cyc : ℕ → M
  | 0 => 1
  | k + 1 => cyc k * s k

/-- `sc s k = s 1 * s 2 * ⋯ * s k`, the shifted product. -/
def sc : ℕ → M
  | 0 => 1
  | k + 1 => sc k * s (k + 1)

/-- The half twist on the generators `s 0, …, s (k-1)`: `delta s (k+1) = cyc s (k+1) * delta s k`. -/
def delta : ℕ → M
  | 0 => 1
  | k + 1 => cyc s (k + 1) * delta k

variable {s} {n : ℕ} (h : BraidRel s n)
include h

theorem cyc_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : cyc s j * s i = s i * cyc s j := by
  induction j with
  | zero => simp [cyc]
  | succ j ih =>
    simp only [cyc]
    rw [mul_assoc, h.far j i (by omega) hi, ← mul_assoc, ih (by omega), mul_assoc]

theorem delta_comm {j i : ℕ} (hji : j + 1 ≤ i) (hi : i < n) : delta s j * s i = s i * delta s j := by
  induction j with
  | zero => simp [delta]
  | succ j ih =>
    simp only [delta]
    rw [mul_assoc, ih (by omega), ← mul_assoc, cyc_comm h hji hi, mul_assoc]

/-- The shift: `cyc s k * s j = s (j+1) * cyc s k` for `j + 2 ≤ k`. -/
theorem cyc_shift {k j : ℕ} (hjk : j + 2 ≤ k) (hk : k ≤ n) :
    cyc s k * s j = s (j + 1) * cyc s k := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [cyc]
    rcases Nat.lt_or_ge (j + 2) (k + 1) with hlt | hge
    · rw [mul_assoc, ← h.far j k (by omega) (by omega), ← mul_assoc, ih (by omega) (by omega),
        mul_assoc]
    · have hj : j + 1 = k := by omega
      subst hj
      cases j with
      | zero =>
        simp only [cyc, one_mul]
        rw [h.braid 0 (by omega), mul_assoc]
      | succ j =>
        have e1 : cyc s (j + 1 + 1) = cyc s (j + 1) * s (j + 1) := rfl
        rw [e1, mul_assoc, mul_assoc, ← mul_assoc (s (j + 1)),
          h.braid (j + 1) (by omega), ← mul_assoc, ← mul_assoc, ← mul_assoc,
          cyc_comm h (le_refl _) (by omega)]
        simp only [mul_assoc]

omit h in
theorem s0_sc (k : ℕ) : s 0 * sc s k = cyc s (k + 1) := by
  induction k with
  | zero => simp [sc, cyc]
  | succ k ih => rw [sc, ← mul_assoc, ih]; rfl

theorem cyc_mul_cyc {k j : ℕ} (hjk : j + 1 ≤ k) (hk : k ≤ n) :
    cyc s k * cyc s j = sc s j * cyc s k := by
  induction j with
  | zero => simp [cyc, sc]
  | succ j ih =>
    simp only [cyc, sc]
    rw [← mul_assoc, ih (by omega), mul_assoc, cyc_shift h (by omega) hk, ← mul_assoc]

/-- Step (ii): `c_{m+2}² = c_{m+1} c_{m+2} s_m`. -/
theorem cyc_sq_step (m : ℕ) (hm : m + 2 ≤ n) :
    cyc s (m + 2) * cyc s (m + 2) = cyc s (m + 1) * cyc s (m + 2) * s m := by
  have e2 : cyc s (m + 2) = cyc s m * s m * s (m + 1) := rfl
  have e1 : cyc s (m + 1) = cyc s m * s m := rfl
  have hc : s (m + 1) * cyc s m = cyc s m * s (m + 1) := (cyc_comm h (le_refl _) (by omega)).symm
  calc cyc s (m + 2) * cyc s (m + 2)
      = cyc s (m + 1) * (s (m + 1) * cyc s m) * s m * s (m + 1) := by
        rw [e2, e1]; simp only [mul_assoc]
    _ = cyc s (m + 1) * cyc s m * (s (m + 1) * s m * s (m + 1)) := by
        rw [hc]; simp only [mul_assoc]
    _ = cyc s (m + 1) * cyc s m * (s m * s (m + 1) * s m) := by
        rw [h.braid m (by omega)]
    _ = cyc s (m + 1) * cyc s (m + 2) * s m := by
        rw [e2]; simp only [mul_assoc]

/-- The key identity `c_k² = s_0 c_k c_{k-1}`, written for `k = m + 1`. -/
theorem cyc_sq (m : ℕ) (hm : m + 1 ≤ n) :
    cyc s (m + 1) * cyc s (m + 1) = s 0 * cyc s (m + 1) * cyc s m := by
  cases m with
  | zero => simp [cyc]
  | succ m =>
    rw [cyc_sq_step h m (by omega)]
    have hi : s 0 * cyc s (m + 2) * cyc s m = cyc s (m + 1) * cyc s (m + 2) := by
      rw [mul_assoc, cyc_mul_cyc h (by omega) (by omega), ← mul_assoc, s0_sc]
    rw [← hi]
    have e1 : cyc s (m + 1) = cyc s m * s m := rfl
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
        | zero => simp [delta, cyc]
        | succ m =>
          have ed : delta s (m + 2) = cyc s (m + 2) * cyc s (m + 1) * delta s m := by
            simp only [delta, mul_assoc]
          rw [ed, mul_assoc, delta_comm h (le_refl _) (by omega), ← mul_assoc,
            mul_assoc (cyc s (m + 2)), show cyc s (m + 1) * s (m + 1) = cyc s (m + 2) from rfl,
            cyc_sq h (m + 1) hk]
          simp only [mul_assoc]

end Garside

section Mirror

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

theorem delta_isUnit {G : ℕ → E} {n : ℕ} (hG : ∀ i, i < n → IsUnit (G i)) :
    ∀ k, k ≤ n → IsUnit (delta G k) := by
  have hc : ∀ k, k ≤ n → IsUnit (cyc G k) := by
    intro k; induction k with
    | zero => intro _; exact isUnit_one
    | succ k ih => intro hk; exact (ih (by omega)).mul (hG k (by omega))
  intro k; induction k with
  | zero => intro _; exact isUnit_one
  | succ k ih => intro hk; exact (hc (k + 1) hk).mul (ih (by omega))

theorem delta_commute {G : ℕ → E} {X : E} {n : ℕ}
    (hX : ∀ i, i < n → Commute X (G i)) : ∀ k, k ≤ n → Commute X (delta G k) := by
  have hc : ∀ k, k ≤ n → Commute X (cyc G k) := by
    intro k; induction k with
    | zero => intro _; exact Commute.one_right X
    | succ k ih => intro hk; exact (ih (by omega)).mul_right (hX k (by omega))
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
