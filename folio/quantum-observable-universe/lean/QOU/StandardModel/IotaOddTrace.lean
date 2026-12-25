import Mathlib.Tactic

/-!
# The `(1, 0, −1)` weights are forced by the involution `σ ↦ −σ⁻¹`

`ι : σᵢ ↦ −σᵢ⁻¹` is an involution of the Hecke algebra `H₃(q)` (it respects
`(σ − q)(σ + q⁻¹) = 0` and the braid relation). It swaps the trivial block
`σ ↦ q` with the sign block `σ ↦ −q⁻¹`, and maps the 2-dimensional hook
representation to an equivalent one.

Words in `σᵢ^{±1}` are lists of letters `(i, b)` (`b = true` for `σᵢ`,
`false` for `σᵢ⁻¹`); `ι` sends `(i, b)` to `(i, !b)` with a factor `−1`.
For weights `w = (w₃, w₂₁, w₁₁₁)` on the three blocks,

`iota_odd_iff`: `τ_w(ι x) = −τ_w(x)` for every word `x` **iff**
`w₂₁ = 0` and `w₁₁₁ = −w₃`.

So the weights the α_em linchpin needs (`t35_weights_unique`) are exactly
the `ι`-odd block functionals. The overall scale `w₃` is not fixed by this.
-/

namespace QOU.AlphaEM.IotaOdd

open Matrix

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- A letter: generator index and sign (`true` = `σᵢ`, `false` = `σᵢ⁻¹`). -/
abbrev Letter := Fin 2 × Bool

/-- Hook representation on the generators (as in `T35TenLinchpinFromH3`). -/
noncomputable def hookGen (q : K) : Fin 2 → Matrix (Fin 2) (Fin 2) K
  | 0 => !![q, 1; 0, -(ri q)]
  | 1 => !![-(ri q), 0; 1, q]

/-- Hook inverse, `σ⁻¹ = σ − (q − q⁻¹)` by the Hecke relation. -/
noncomputable def hookGenInv (q : K) : Fin 2 → Matrix (Fin 2) (Fin 2) K
  | 0 => !![(ri q), 1; 0, -q]
  | 1 => !![-q, 0; 1, (ri q)]

theorem hookGen_mul_inv (q : K) (hq : IsUnit q) (i : Fin 2) :
    hookGen q i * hookGenInv q i = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  fin_cases i <;>
  · ext a b; fin_cases a <;> fin_cases b <;>
      simp [hookGen, hookGenInv, Matrix.mul_apply, Fin.sum_univ_two] <;>
      linear_combination e

noncomputable def hookLetter (q : K) : Letter → Matrix (Fin 2) (Fin 2) K
  | (i, true) => hookGen q i
  | (i, false) => hookGenInv q i

/-- `ι` on a letter: flip the sign, times `−1`. -/
noncomputable def iotaHook (q : K) : Letter → Matrix (Fin 2) (Fin 2) K
  | (i, true) => -hookGenInv q i
  | (i, false) => -hookGen q i

noncomputable def symLetter (q : K) : Letter → K
  | (_, true) => q
  | (_, false) => (ri q)

noncomputable def altLetter (q : K) : Letter → K
  | (_, true) => -(ri q)
  | (_, false) => -q

noncomputable def hookWord (q : K) (w : List Letter) : Matrix (Fin 2) (Fin 2) K :=
  (w.map (hookLetter q)).prod
noncomputable def iotaHookWord (q : K) (w : List Letter) : Matrix (Fin 2) (Fin 2) K :=
  (w.map (iotaHook q)).prod
noncomputable def symWord (q : K) (w : List Letter) : K := (w.map (symLetter q)).prod
noncomputable def altWord (q : K) (w : List Letter) : K := (w.map (altLetter q)).prod

/-- The intertwiner between the hook representation and its `ι`-twist. -/
noncomputable def P (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-1, -((q ^ 2 + 1) * ri q); (q ^ 2 + 1) * ri q, 1]

theorem P_letter (q : K) (hq : IsUnit q) (l : Letter) :
    P q * hookLetter q l = iotaHook q l * P q := by
  obtain ⟨i, b⟩ := l
  fin_cases i <;> cases b <;>
  · ext a c; fin_cases a <;> fin_cases c <;>
      simp [P, hookLetter, iotaHook, hookGen, hookGenInv, Matrix.mul_apply,
        Fin.sum_univ_two] <;>
      first
        | ring1
        | linear_combination q * Ring.mul_inverse_cancel q hq
        | linear_combination (-q) * Ring.mul_inverse_cancel q hq

theorem P_word (q : K) (hq : IsUnit q) (w : List Letter) :
    P q * hookWord q w = iotaHookWord q w * P q := by
  induction w with
  | nil => simp [hookWord, iotaHookWord]
  | cons l w ih =>
    simp only [hookWord, iotaHookWord, List.map_cons, List.prod_cons] at *
    rw [← Matrix.mul_assoc, P_letter q hq l, Matrix.mul_assoc, ih, Matrix.mul_assoc]

theorem det_P (q : K) (hq : IsUnit q) :
    (P q).det = (q ^ 2 + 1 + ri (q ^ 2)) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [← Ring.inverse_pow]
  simp [P, Matrix.det_fin_two_of]
  · linear_combination ((q^2 + 2)*((ri q)*q + 1)) * e

/-- The `ι`-twisted hook has the same character on every word. -/
theorem trace_iota_hook (q : K) (hq : IsUnit q) (h3 : IsUnit (q ^ 2 + 1 + ri (q ^ 2)))
    (w : List Letter) : (iotaHookWord q w).trace = (hookWord q w).trace := by
  have hu : IsUnit (P q).det := by rw [det_P q hq]; exact h3
  have e : iotaHookWord q w = P q * hookWord q w * (P q)⁻¹ := by
    rw [P_word q hq, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hu, Matrix.mul_one]
  rw [e, Matrix.trace_mul_cycle, Matrix.nonsing_inv_mul _ hu, Matrix.one_mul]

/-- Block functional with weights `(w₃, w₂₁, w₁₁₁)`. -/
noncomputable def tau (q w3 w21 w111 : K) (w : List Letter) : K :=
  w3 * symWord q w + w21 * (hookWord q w).trace + w111 * altWord q w

/-- `τ` on the `ι`-image of a word: the 1-dim blocks swap, the hook is kept
    up to the intertwiner `P`. -/
noncomputable def tauIota (q w3 w21 w111 : K) (w : List Letter) : K :=
  w3 * altWord q w + w21 * (iotaHookWord q w).trace + w111 * symWord q w

/-- **The `(1,0,−1)` weights are exactly the `ι`-odd block functionals.** -/
theorem iota_odd_iff (q w3 w21 w111 : K) (hq : IsUnit q) (h2 : IsUnit (2 : K))
    (h3 : IsUnit (q ^ 2 + 1 + ri (q ^ 2))) :
    (∀ w, tauIota q w3 w21 w111 w = -tau q w3 w21 w111 w) ↔
      (w21 = 0 ∧ w111 = -w3) := by
  constructor
  · intro h
    have e := Ring.mul_inverse_cancel q hq
    have ex : ri (q ^ 2) = ri q ^ 2 := (Ring.inverse_pow q 2).symm
    have e0 := h []
    have e2 := h [(0, true), (1, true)]
    simp [tau, tauIota, symWord, altWord, hookWord, iotaHookWord, hookLetter,
      iotaHook, symLetter, altLetter, hookGen, hookGenInv, Matrix.trace_fin_two] at e0 e2
    have hA : w3 + w111 + 2 * w21 = 0 := h2.mul_right_eq_zero.mp (by linear_combination e0)
    have hw : w21 * (q ^ 2 + 1 + ri (q ^ 2)) = 0 := by
      refine h2.mul_right_eq_zero.mp ?_
      rw [ex]
      linear_combination (-4 * w21) * e + (ri q ^ 2 + q ^ 2) * hA - e2
    have h21 : w21 = 0 := h3.mul_left_eq_zero.mp hw
    exact ⟨h21, by linear_combination hA - 2 * h21⟩
  · rintro ⟨h21, h111⟩ w
    simp only [tau, tauIota, h21, h111, trace_iota_hook q hq h3]
    ring

end QOU.AlphaEM.IotaOdd
