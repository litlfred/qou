/-
F12n-BDV: the Bichon–De Rijdt–Vaes rank step in Lean (pre-registration:
`f12n_bdv_preregistration.md`). Owner, verbatim (relayed): *"work on lean BDV proof"*.

E ∈ GL_n(ℂ) with inverse X; Ē is the entrywise conjugate; ‖E‖² = Σ_ij |E_ij|² (`frob`).
The cup is X ∈ V⊗V, the cap is the bilinear form E, and the loop is cap(cup) = Σ E_ij X_ij =
tr(E⁻¹Eᵗ) (`loop_eq_trace`).

Proved (sorry-free, standard axioms):
* B1 `zigzag_left`/`zigzag_right`, `U_sq` (U² = loop·U), `TL_relation` (U₁U₂U₁ = U₁ on
  V^{⊗3}): E gives a rank-n representation of TL(loop).
* B2 `dagger_gives_conj_condition`: cap = λ·conj(cup) (E = λ·X̄) ⇒ E·Ē = λ·1.
* B3 `loop_frob`: E·Ē = c·1 ⇒ c·loop = ‖E‖².
* B4 `rank_le_frob`: E·Ē = c·1 ⇒ n·|c| ≤ ‖E‖² (Cauchy–Schwarz via 2|a||b| ≤ |a|² + |b|²; no
  spectral theorem).
* B5 `bdv_rank_bound`: loop = −[2]_q (q > 0) and E·Ē = c·1 ⇒ n ≤ [2]_q and n even;
  `bdv_rank_two`: if moreover [2]_q < 4 then n = 2.
* B6 `bdv_rank_two_q0`: the same at q₀ = 110998/100000, end to end.

Cited, as single named premises (see the pre-registration for exact statements and sources):
P-EO (every fibre functor comes from such an E with loop = −[2]_q; Etingof–Ostrik
math/0302130 §Examples, Bichon math/0111114), P-TL (Rep U_q(sl₂) = idempotent completion of
TL(−[2])), P-dag (a unitary fibre functor's cap is a scalar multiple of the conjugate of its cup,
i.e. E = λ·X̄; BDV math/0502018, Thm "fiberao"/Cor. "moneqao").
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

namespace F12nBDV

open Matrix ComplexConjugate

variable {n : ℕ}

/-- Entrywise complex conjugate, as a ring hom on matrices. -/
noncomputable def cbar (M : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  (starRingEnd ℂ).mapMatrix M

/-- ‖E‖² = Σ_ij |E_ij|². -/
noncomputable def frob (E : Matrix (Fin n) (Fin n) ℂ) : ℝ := ∑ i, ∑ j, Complex.normSq (E i j)

/-- The loop value cap(cup) = Σ_ij E_ij X_ij. -/
noncomputable def loop (E X : Matrix (Fin n) (Fin n) ℂ) : ℂ := ∑ i, ∑ j, E i j * X i j

theorem loop_eq_trace (E X : Matrix (Fin n) (Fin n) ℂ) : loop E X = trace (X * Eᵀ) := by
  simp [loop, trace, Matrix.mul_apply, mul_comm]

/-! ## B1: the TL representation built from E -/

theorem zigzag_left (E X : Matrix (Fin n) (Fin n) ℂ) (h : E * X = 1) (k j : Fin n) :
    ∑ a, E k a * X a j = if k = j then 1 else 0 := by
  have := congrFun (congrFun h k) j
  simpa [Matrix.mul_apply, Matrix.one_apply] using this

theorem zigzag_right (E X : Matrix (Fin n) (Fin n) ℂ) (h : X * E = 1) (i k : Fin n) :
    ∑ b, X i b * E b k = if i = k then 1 else 0 := by
  have := congrFun (congrFun h i) k
  simpa [Matrix.mul_apply, Matrix.one_apply] using this

/-- U = cup ∘ cap on V ⊗ V. -/
noncomputable def U (E X : Matrix (Fin n) (Fin n) ℂ) (ψ : Fin n → Fin n → ℂ) : Fin n → Fin n → ℂ :=
  fun a b => X a b * ∑ c, ∑ d, E c d * ψ c d

theorem U_sq (E X : Matrix (Fin n) (Fin n) ℂ) (ψ : Fin n → Fin n → ℂ) :
    U E X (U E X ψ) = fun a b => loop E X * U E X ψ a b := by
  funext a b
  simp only [U, loop]
  have : ∀ c d, E c d * (X c d * ∑ c', ∑ d', E c' d' * ψ c' d')
      = (E c d * X c d) * ∑ c', ∑ d', E c' d' * ψ c' d' := fun c d => by ring
  simp_rw [this, ← Finset.sum_mul]
  ring

/-- U on the first two factors of V^{⊗3}. -/
noncomputable def U1 (E X : Matrix (Fin n) (Fin n) ℂ) (ψ : Fin n → Fin n → Fin n → ℂ) :
    Fin n → Fin n → Fin n → ℂ :=
  fun a b c => X a b * ∑ x, ∑ y, E x y * ψ x y c

/-- U on the last two factors of V^{⊗3}. -/
noncomputable def U2 (E X : Matrix (Fin n) (Fin n) ℂ) (ψ : Fin n → Fin n → Fin n → ℂ) :
    Fin n → Fin n → Fin n → ℂ :=
  fun a b c => X b c * ∑ y, ∑ z, E y z * ψ a y z

/-- **The Temperley–Lieb relation U₁U₂U₁ = U₁**, from the two zigzags alone. -/
theorem TL_relation (E X : Matrix (Fin n) (Fin n) ℂ) (hEX : E * X = 1) (hXE : X * E = 1)
    (ψ : Fin n → Fin n → Fin n → ℂ) : U1 E X (U2 E X (U1 E X ψ)) = U1 E X ψ := by
  let φ : Fin n → ℂ := fun c => ∑ x, ∑ y, E x y * ψ x y c
  have hU1 : U1 E X ψ = fun a b c => X a b * φ c := rfl
  -- step 1: U₂(U₁ψ)(a,b,c) = X b c · φ a
  have h1 : U2 E X (U1 E X ψ) = fun a b c => X b c * φ a := by
    rw [hU1]
    funext a b c
    simp only [U2]
    congr 1
    have : ∀ y z, E y z * (X a y * φ z) = (X a y * E y z) * φ z := fun y z => by ring
    simp_rw [this]
    rw [Finset.sum_comm]
    simp_rw [← Finset.sum_mul, zigzag_right E X hXE a]
    simp [ite_mul, Finset.sum_ite_eq]
  rw [h1, hU1]
  funext a b c
  simp only [U1]
  congr 1
  have : ∀ x y, E x y * (X y c * φ x) = (E x y * X y c) * φ x := fun x y => by ring
  simp_rw [this, ← Finset.sum_mul, zigzag_left E X hEX]
  simp [ite_mul, Finset.sum_ite_eq']

/-! ## B2: dagger compatibility gives the Ē-condition -/

theorem cbar_mul (A B : Matrix (Fin n) (Fin n) ℂ) : cbar (A * B) = cbar A * cbar B := by
  simp [cbar, map_mul]

theorem cbar_one : cbar (1 : Matrix (Fin n) (Fin n) ℂ) = 1 := by simp [cbar, map_one]

theorem dagger_gives_conj_condition (E X : Matrix (Fin n) (Fin n) ℂ) (hXE : X * E = 1) (l : ℂ)
    (h : E = l • cbar X) : E * cbar E = l • 1 := by
  calc E * cbar E = (l • cbar X) * cbar E := by rw [← h]
    _ = l • (cbar X * cbar E) := by rw [Matrix.smul_mul]
    _ = l • 1 := by rw [← cbar_mul, hXE, cbar_one]

/-! ## B3: the loop equals ‖E‖²/c -/

theorem inv_eq_conj (E X : Matrix (Fin n) (Fin n) ℂ) (hXE : X * E = 1) (c : ℂ) (hc : c ≠ 0)
    (h : E * cbar E = c • 1) : X = c⁻¹ • cbar E := by
  calc X = X * (c⁻¹ • (c • (1 : Matrix (Fin n) (Fin n) ℂ))) := by
          rw [smul_smul, inv_mul_cancel₀ hc, one_smul, Matrix.mul_one]
    _ = c⁻¹ • (X * (E * cbar E)) := by rw [h, Matrix.mul_smul]
    _ = c⁻¹ • cbar E := by rw [← Matrix.mul_assoc, hXE, Matrix.one_mul]

theorem loop_frob (E X : Matrix (Fin n) (Fin n) ℂ) (hXE : X * E = 1) (c : ℂ) (hc : c ≠ 0)
    (h : E * cbar E = c • 1) : c * loop E X = (frob E : ℂ) := by
  rw [inv_eq_conj E X hXE c hc h]
  simp only [loop, frob, cbar, Matrix.smul_apply, RingHom.mapMatrix_apply, Matrix.map_apply,
    smul_eq_mul, Finset.mul_sum]
  push_cast
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [← Complex.mul_conj]
  field_simp

/-! ## B4: n·|c| ≤ ‖E‖² -/

theorem cross_le (a : Fin n → Fin n → ℝ) :
    ∑ i, ∑ j, a i j * a j i ≤ ∑ i, ∑ j, a i j ^ 2 := by
  have h : ∀ i j, a i j * a j i ≤ (a i j ^ 2 + a j i ^ 2) / 2 := fun i j => by
    nlinarith [sq_nonneg (a i j - a j i)]
  have h2 : ∑ i, ∑ j, 2 * (a i j * a j i) ≤ ∑ i, ∑ j, (a i j ^ 2 + a j i ^ 2) :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by linarith [h i j]
  have e1 : ∑ i, ∑ j, 2 * (a i j * a j i) = 2 * ∑ i, ∑ j, a i j * a j i := by
    simp [Finset.mul_sum]
  have e2 : ∑ i, ∑ j, (a i j ^ 2 + a j i ^ 2) = ∑ i, ∑ j, a i j ^ 2 + ∑ i, ∑ j, a j i ^ 2 := by
    simp [Finset.sum_add_distrib]
  have e3 : ∑ i, ∑ j, a j i ^ 2 = ∑ i, ∑ j, a i j ^ 2 := Finset.sum_comm
  linarith

theorem rank_le_frob (E X : Matrix (Fin n) (Fin n) ℂ) (hEX : E * X = 1) (hXE : X * E = 1)
    (c : ℂ) (hc : c ≠ 0) (h : E * cbar E = c • 1) : (n : ℝ) * ‖c‖ ≤ frob E := by
  have hX := inv_eq_conj E X hXE c hc h
  have htr : (n : ℂ) = c⁻¹ * ∑ i, ∑ j, E i j * conj (E j i) := by
    have := congrArg trace hEX
    rw [trace_one, Fintype.card_fin] at this
    rw [← this, hX]
    simp [trace, Matrix.mul_apply, cbar, Finset.mul_sum, mul_left_comm]
  have hcpos : 0 < ‖c‖ := norm_pos_iff.2 hc
  have hbound : (n : ℝ) ≤ ‖c‖⁻¹ * ∑ i, ∑ j, ‖E i j‖ * ‖E j i‖ := by
    have : (n : ℝ) = ‖(n : ℂ)‖ := by simp
    rw [this, htr, norm_mul, norm_inv]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
    rw [norm_mul, Complex.norm_conj]
  have hfrob : frob E = ∑ i, ∑ j, ‖E i j‖ ^ 2 := by
    simp [frob, Complex.normSq_eq_norm_sq]
  have hcross := cross_le (fun i j => ‖E i j‖)
  rw [hfrob]
  calc (n : ℝ) * ‖c‖ ≤ (‖c‖⁻¹ * ∑ i, ∑ j, ‖E i j‖ * ‖E j i‖) * ‖c‖ :=
        mul_le_mul_of_nonneg_right hbound hcpos.le
    _ = ∑ i, ∑ j, ‖E i j‖ * ‖E j i‖ := by field_simp
    _ ≤ _ := hcross

/-! ## B5: the chain -/

theorem c_ne_zero (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n) (hEX : E * X = 1)
    (hXE : X * E = 1) (c : ℂ) (h : E * cbar E = c • 1) : c ≠ 0 := by
  intro hc0
  rw [hc0, zero_smul] at h
  have h2 : cbar E = 0 := by
    calc cbar E = (X * E) * cbar E := by rw [hXE, Matrix.one_mul]
      _ = 0 := by rw [Matrix.mul_assoc, h, Matrix.mul_zero]
  have hE : E = 0 := by
    ext i j
    have := congrFun (congrFun h2 i) j
    simpa [cbar] using this
  rw [hE, Matrix.zero_mul] at hEX
  have := congrFun (congrFun hEX ⟨0, hn⟩) ⟨0, hn⟩
  simp at this

theorem det_conj_condition (E : Matrix (Fin n) (Fin n) ℂ) (c : ℂ) (h : E * cbar E = c • 1) :
    c ^ n = (Complex.normSq E.det : ℂ) := by
  have := congrArg det h
  rw [det_mul, det_smul, det_one, mul_one, Fintype.card_fin] at this
  rw [← this, ← Complex.mul_conj]
  congr 1
  simp [cbar, RingHom.map_det]

/-- **BDV rank bound.** With the Bichon loop value −[2]_q and the unitary (Ē) condition,
n ≤ [2]_q and n is even. -/
theorem bdv_rank_bound (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n) (hEX : E * X = 1)
    (hXE : X * E = 1) (q : ℝ) (hq : 0 < q) (hloop : loop E X = -((q + q⁻¹ : ℝ) : ℂ)) (c : ℂ)
    (h : E * cbar E = c • 1) : (n : ℝ) ≤ q + q⁻¹ ∧ Even n := by
  have hc := c_ne_zero E X hn hEX hXE c h
  have ht : 0 < q + q⁻¹ := by positivity
  have hcl := loop_frob E X hXE c hc h
  rw [hloop] at hcl
  -- c = −‖E‖²/[2] (real)
  have hcval : c = ((-(frob E / (q + q⁻¹)) : ℝ) : ℂ) := by
    have ht' : ((q + q⁻¹ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
    have : c = -(frob E : ℂ) / ((q + q⁻¹ : ℝ) : ℂ) := by
      rw [eq_div_iff ht']; linear_combination -hcl
    rw [this]; push_cast; ring
  have hrank := rank_le_frob E X hEX hXE c hc h
  have hS : 0 < frob E := by
    have : 0 < (n : ℝ) * ‖c‖ := mul_pos (by exact_mod_cast hn) (norm_pos_iff.2 hc)
    linarith
  rw [hcval, Complex.norm_real, Real.norm_eq_abs, abs_neg,
    abs_of_pos (div_pos hS ht)] at hrank
  refine ⟨?_, ?_⟩
  · have h' := mul_le_mul_of_nonneg_right hrank ht.le
    rw [mul_assoc, div_mul_cancel₀ _ ht.ne'] at h'
    have h'' : (n : ℝ) * frob E ≤ (q + q⁻¹) * frob E := by linarith
    exact le_of_mul_le_mul_right h'' hS
  · have hdet := det_conj_condition E c h
    rw [hcval] at hdet
    have hd : E.det ≠ 0 := by
      intro h0
      have := congrArg det hEX
      rw [det_mul, h0, zero_mul, det_one] at this
      exact zero_ne_one this
    have hpos : 0 < (-(frob E / (q + q⁻¹))) ^ n := by
      have : ((-(frob E / (q + q⁻¹))) ^ n : ℝ) = Complex.normSq E.det := by
        exact_mod_cast hdet
      rw [this]; exact Complex.normSq_pos.2 hd
    rcases Nat.even_or_odd n with he | ho
    · exact he
    · exact absurd hpos (not_lt.2 (Odd.pow_nonpos ho (by
        have := div_pos hS ht; linarith)))

/-- **Rank two** whenever [2]_q < 4. -/
theorem bdv_rank_two (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n) (hEX : E * X = 1)
    (hXE : X * E = 1) (q : ℝ) (hq : 0 < q) (h4 : q + q⁻¹ < 4)
    (hloop : loop E X = -((q + q⁻¹ : ℝ) : ℂ)) (c : ℂ) (h : E * cbar E = c • 1) : n = 2 := by
  obtain ⟨hle, ⟨k, hk⟩⟩ := bdv_rank_bound E X hn hEX hXE q hq hloop c h
  have : (n : ℝ) < 4 := lt_of_le_of_lt hle h4
  have hn4 : n < 4 := by exact_mod_cast this
  omega

/-- **B6: end to end at q₀ = 110998/100000.** -/
theorem bdv_rank_two_q0 (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n) (hEX : E * X = 1)
    (hXE : X * E = 1)
    (hloop : loop E X = -(((110998 / 100000 : ℝ) + (110998 / 100000 : ℝ)⁻¹ : ℝ) : ℂ)) (c : ℂ)
    (h : E * cbar E = c • 1) : n = 2 :=
  bdv_rank_two E X hn hEX hXE _ (by norm_num) (by norm_num) hloop c h

/-- Consistency: the standard rank-2 E = antidiag(1, −q⁻¹) has loop −[2]_q and E·Ē = −q⁻¹·1, so
the hypotheses of B5 are satisfiable (for real q). -/
theorem standard_E_satisfies (q : ℝ) (hq : q ≠ 0) :
    let E : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; -((q : ℂ)⁻¹), 0]
    let X : Matrix (Fin 2) (Fin 2) ℂ := !![0, -(q : ℂ); 1, 0]
    E * X = 1 ∧ X * E = 1 ∧ loop E X = -((q + q⁻¹ : ℝ) : ℂ) ∧
      E * cbar E = (-((q : ℂ)⁻¹)) • 1 := by
  intro E X
  have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [E, X, Matrix.mul_apply, hq']
  · ext i j; fin_cases i <;> fin_cases j <;> simp [E, X, Matrix.mul_apply, hq']
  · simp [loop, E, X, Fin.sum_univ_two]; ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [E, cbar, Matrix.mul_apply, Fin.sum_univ_two, Complex.conj_ofReal]

end F12nBDV
