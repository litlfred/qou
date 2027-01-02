import MathlibContrib.LinearAlgebra.Matrix.BondLetterPositiveBasisNoGo
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Determinant

/-!
# No positive basis for a bond letter, over an ordered commutative ring

`E1 d` and `E2 d` are the two generators of the Temperley–Lieb algebra `TL₃` with loop value `d` on `K²`, and
`W q qi = (q - E1)(qi - E2)` is the action of the letter `σ₁ σ₂⁻¹`.

`bond_letter_every_item`: no expansion of the letter with nonnegative coefficients in endomorphisms with nonnegative trace, in particular
in the diagram basis or in the Kazhdan–Lusztig basis.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BondLetterPositiveBasisNoGo

/-- The endomorphism of `K²` with a given array of entries. -/
noncomputable def toEnd (K : Type*) [CommRing K] := (LinearMap.toMatrixAlgEquiv' (R := K) (n := Fin 2)).symm

section Ring

variable {K : Type*} [CommRing K]

noncomputable def E1 (d : K) : Module.End K (Fin 2 → K) := toEnd K (e1 d)
noncomputable def E2 (d : K) : Module.End K (Fin 2 → K) := toEnd K (e2 d)

/-- The bond letter `σ₁ σ₂⁻¹`. -/
noncomputable def W (q qi : K) : Module.End K (Fin 2 → K) := (q • 1 - E1 (q + qi)) * (qi • 1 - E2 (q + qi))

/-- The images of the diagram basis. -/
noncomputable def tlEnd (d : K) : Fin 5 → Module.End K (Fin 2 → K) := ![1, E1 d, E2 d, E1 d * E2 d, E2 d * E1 d]

/-- The images of the Kazhdan–Lusztig basis, with `C₁ = d - E1` and `C₂ = d - E2`. -/
noncomputable def klEnd (d : K) : Fin 6 → Module.End K (Fin 2 → K) :=
  let c₁ := d • 1 - E1 d
  let c₂ := d • 1 - E2 d
  ![1, c₁, c₂, c₁ * c₂, c₂ * c₁, c₁ * c₂ * c₁ - c₁]

theorem trace_toEnd (M) : LinearMap.trace K _ (toEnd K M) = M.trace := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (Fin 2))]
  exact congrArg _ (LinearMap.toMatrixAlgEquiv'.apply_symm_apply M)

theorem det_toEnd (M) : LinearMap.det (toEnd K M) = M.det := by
  rw [← LinearMap.det_toMatrix' (toEnd K M)]
  exact congrArg _ (LinearMap.toMatrixAlgEquiv'.apply_symm_apply M)

theorem W_eq (q qi : K) : W q qi = toEnd K (V q qi) := by
  simp only [W, E1, E2, V, sig, map_mul, map_sub, map_smul, map_one]

theorem E1_apply (d : K) (v : Fin 2 → K) : E1 d v = ![d * v 0 + v 1, 0] := by
  funext i
  change ∑ j, e1 d i j * v j = _
  rw [Fin.sum_univ_two]; fin_cases i <;> simp [e1]

theorem E2_apply (d : K) (v : Fin 2 → K) : E2 d v = ![0, v 0 + d * v 1] := by
  funext i
  change ∑ j, e2 d i j * v j = _
  rw [Fin.sum_univ_two]; fin_cases i <;> simp [e2]

theorem klEnd_eq (d : K) : klEnd d = ![1, toEnd K (C1 d), toEnd K (C2 d), toEnd K (C1 d * C2 d), toEnd K (C2 d * C1 d), 0] := by
  have h1 : d • 1 - E1 d = toEnd K (C1 d) := by simp only [E1, C1, map_sub, map_smul, map_one]
  have h2 : d • 1 - E2 d = toEnd K (C2 d) := by simp only [E2, C2, map_sub, map_smul, map_one]
  simp only [klEnd, h1, h2, ← map_mul, ← map_sub, C_w0_zero, map_zero]

end Ring

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem trace_W_neg (q qi : K) (hqi : q * qi = 1) : LinearMap.trace K _ (W q qi) < 0 := by
  rw [W_eq, trace_toEnd, trace_V_eq_neg q qi hqi]
  linarith [sq_nonneg (q - qi)]

/-- An endomorphism with negative trace is not a nonnegative combination of endomorphisms with nonnegative trace. -/
theorem W_not_in_cone (q qi : K) (hqi : q * qi = 1) {m : ℕ} (b : Fin m → Module.End K (Fin 2 → K)) (c : Fin m → K)
    (hb : ∀ i, 0 ≤ LinearMap.trace K _ (b i)) (hc : ∀ i, 0 ≤ c i) : W q qi ≠ ∑ i, c i • b i := fun h => by
  have h1 := trace_W_neg q qi hqi
  rw [h, map_sum] at h1
  exact absurd h1 (not_lt.2 (Finset.sum_nonneg fun i _ => by rw [map_smul, smul_eq_mul]; exact mul_nonneg (hc i) (hb i)))

theorem tlEnd_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 5) : 0 ≤ LinearMap.trace K _ (tlEnd d i) := by
  have h : tlEnd d = ![1, toEnd K (e1 d), toEnd K (e2 d), toEnd K (e1 d * e2 d), toEnd K (e2 d * e1 d)] := by
    simp only [tlEnd, E1, E2, map_mul]
  have t1 : (e1 d).trace = d := by simp [e1]
  have t2 : (e2 d).trace = d := by simp [e2]
  rw [h]
  fin_cases i <;> simp [-map_mul, trace_toEnd, trace_e1e2, trace_e2e1, t1, t2, hd]

theorem klEnd_trace_nonneg (d : K) (hd : 0 ≤ d) (i : Fin 6) : 0 ≤ LinearMap.trace K _ (klEnd d i) := by
  rw [klEnd_eq]
  fin_cases i <;> simp [-map_mul, trace_toEnd, trace_C1, trace_C2, trace_C1C2, trace_C2C1, hd]

/-- **No positive basis for a bond letter**, every item: the representation, the determinant and the trace of the letter,
no expansion with nonnegative coefficients in any family with nonnegative traces, in particular in
the diagram basis or the Kazhdan–Lusztig basis, and the trace of the cube. Everything is over an ordered commutative ring. -/
theorem bond_letter_every_item (q qi : K) (hq : 0 < q) (hqi : q * qi = 1) :
    ((∀ v, E1 (q + qi) v = ![(q + qi) * v 0 + v 1, 0] ∧ E2 (q + qi) v = ![0, v 0 + (q + qi) * v 1]) ∧
      (∀ e ∈ [E1 (q + qi), E2 (q + qi)], e * e = (q + qi) • e) ∧
      E1 (q + qi) * E2 (q + qi) * E1 (q + qi) = E1 (q + qi) ∧
      E2 (q + qi) * E1 (q + qi) * E2 (q + qi) = E2 (q + qi) ∧
      W q qi = (q • 1 - E1 (q + qi)) * (qi • 1 - E2 (q + qi))) ∧
    (LinearMap.det (W q qi) = 1 ∧ LinearMap.trace K _ (W q qi) = 1 - q ^ 2 - qi ^ 2 ∧
      LinearMap.trace K _ (W q qi) = -(1 + (q - qi) ^ 2) ∧ LinearMap.trace K _ (W q qi) < 0) ∧
    (∀ (m : ℕ) (b : Fin m → Module.End K (Fin 2 → K)) (c : Fin m → K), (∀ i, 0 ≤ LinearMap.trace K _ (b i)) →
      (∀ i, 0 ≤ c i) → W q qi ≠ ∑ i, c i • b i) ∧
    (∀ c : Fin 5 → K, (∀ i, 0 ≤ c i) → W q qi ≠ ∑ i, c i • tlEnd (q + qi) i) ∧
    (∀ c : Fin 6 → K, (∀ i, 0 ≤ c i) → W q qi ≠ ∑ i, c i • klEnd (q + qi) i) ∧
    (LinearMap.trace K _ (W q qi ^ 3) = (1 + (q - qi) ^ 2) * (3 - (1 + (q - qi) ^ 2) ^ 2) ∧
      ((1 + (q - qi) ^ 2) ^ 2 < 3 → 0 < LinearMap.trace K _ (W q qi ^ 3))) := by
  have hi : 0 < qi := (pos_iff_pos_of_mul_pos (hqi ▸ one_pos)).1 hq
  have hd : 0 ≤ q + qi := (add_pos hq hi).le
  have h3 : LinearMap.trace K _ (W q qi ^ 3) = (1 + (q - qi) ^ 2) * (3 - (1 + (q - qi) ^ 2) ^ 2) := by
    rw [W_eq, ← map_pow, trace_toEnd, trace_V_cube q qi hqi]
  refine ⟨⟨fun v => ⟨E1_apply _ v, E2_apply _ v⟩, ?_, ?_, ?_, rfl⟩,
    ⟨by rw [W_eq, det_toEnd, det_V q qi hqi], by rw [W_eq, trace_toEnd, trace_V], by rw [W_eq, trace_toEnd, trace_V_eq_neg q qi hqi],
      trace_W_neg q qi hqi⟩,
    fun _ b c hb hc => W_not_in_cone q qi hqi b c hb hc, fun c hc => W_not_in_cone q qi hqi _ c (tlEnd_trace_nonneg _ hd) hc,
    fun c hc => W_not_in_cone q qi hqi _ c (klEnd_trace_nonneg _ hd) hc, h3, fun hw => ?_⟩
  · simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨by rw [E1, ← map_mul, e1_sq, map_smul], by rw [E2, ← map_mul, e2_sq, map_smul]⟩
  · rw [E1, E2, ← map_mul, ← map_mul, e1_e2_e1]
  · rw [E1, E2, ← map_mul, ← map_mul, e2_e1_e2]
  · rw [h3]
    have : 0 < 1 + (q - qi) ^ 2 := by linarith [sq_nonneg (q - qi)]
    exact mul_pos this (by linarith)

end QOU.Nuclear.BondLetterPositiveBasisNoGo
