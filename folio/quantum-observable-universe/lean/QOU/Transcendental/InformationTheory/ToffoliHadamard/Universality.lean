import QOU.Transcendental.InformationTheory.ToffoliHadamard.ThreeWireCompiler
import QOU.Transcendental.InformationTheory.ToffoliHadamard.SmallUnitarySteps
import Mathlib.Analysis.SpecialFunctions.Log.Base

/-!
# Toffoli and Hadamard are universal for quantum computation

Theorem 2 of D. Aharonov, *A simple proof that Toffoli and Hadamard are quantum universal*,
arXiv:quant-ph/0301040, with an explicit size bound. It is also the Hadamard case of Theorem 1.1 of
Y. Shi, *Both Toffoli and controlled-NOT need little help to do universal quantum computation*,
arXiv:quant-ph/0205115, which `UniversalGates.Toffoli` proves for every gate.

Why it holds. One extra wire carries the imaginary parts, so a complex gate on two wires becomes an
orthogonal operator on three. On three wires Toffoli and Hadamard gates generate a dense subgroup of
the rotations, and the Solovay–Kitaev theorem makes the approximating circuits short. Placed in the
full register, a compiled gate has the same error whatever the state of the other wires, and errors
add along the circuit. The distance between output distributions is at most the distance between
final states.

The hypothesis `2 ≤ m` is needed. For `m = 1` the compiled circuit has two wires, so it contains no
Toffoli gate, and the Hadamard gates on two wires generate a finite group.

Archimedean step: T3 `toffoli_hadamard_universality`
-/

namespace QOU.InformationTheory.ToffoliHadamard

/-- **Toffoli and Hadamard are computationally universal.** There are constants `c` and `d` such that
for every `m ≥ 2`, every circuit `C` of `T` unitary gates on at most two of `m` wires each, every
normalised initial state and every `0 < ε ≤ 1`, some circuit of Toffoli and Hadamard gates on `m + 1`
wires has size at most `c T (1 + log (T / ε)) ^ d` and an output distribution on the first `m` wires
within `ε` of that of `C` in total variation. The initial state is encoded by `encodeReal`, which
only adds an ancilla in state `0` when the amplitudes are real, as for a basis state.

Cited result: arxiv-quant-ph-0301040v1#theorem:2 -/
theorem toffoli_hadamard_universality {s : ℝ} (hs : 2 * s ^ 2 = 1) :
    ∃ c d : ℕ, ∀ m : ℕ, 2 ≤ m → ∀ (C : List (SmallGate ℝ m)) (ψ₀ : ComplexQState ℝ m),
      ∑ x, complexBorn ψ₀ x = 1 → ∀ ε : ℝ, 0 < ε → ε ≤ 1 →
      ∃ C' : THCircuit (m + 1), (∀ g ∈ C', g.IsProper) ∧
        (C'.length : ℝ) ≤ c * C.length * (1 + Real.log (C.length / ε)) ^ d ∧
        totalVariation s (marginalBorn (evalTHCircuit s C' (encodeReal ψ₀)))
          (complexBorn (evalComplexCircuit (C.map SmallGate.kernel) ψ₀)) ≤ ε := by
  have hnorm : ∀ v : WireSpace 3, ‖v‖ ^ 2 = normSq (R := ℝ) v := fun v => by
    rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
    simp [normSq]
  -- one gate on two wires, compiled on three, with constants independent of the gate
  obtain ⟨c, d, H⟩ : ∃ c d : ℕ, ∀ (V : ComplexGate ℝ 2), V.IsUnitary → ∀ n : ℕ, ∃ C : THCircuit 3,
      (∀ g ∈ C, g.IsProper) ∧ C.length ≤ c * (n + 1) ^ d ∧ ∀ Ψ : RealQState ℝ 3,
        normSq (fun y => evalTHCircuit s C Ψ y - applyRealOp (encodeRealGate V) Ψ y) ≤
          ((1 / 2) ^ n) ^ 2 * normSq Ψ := by
    obtain ⟨c, d, r, hr, H⟩ := three_wire_compiler hs
    refine ⟨c, d, fun V hV n => ?_⟩
    obtain ⟨us, hus, hprod⟩ := exists_near_one_list hV hr
    obtain ⟨C, hC, hl, hn⟩ := H us hus n
    refine ⟨C, hC, hl, fun Ψ => ?_⟩
    rw [hprod] at hn
    let v : WireSpace 3 := WithLp.toLp 2 Ψ
    have h1 := ContinuousLinearMap.le_of_opNorm_le _ hn v
    rw [ContinuousLinearMap.sub_apply, norm_sub_rev] at h1
    have h2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
    rw [mul_pow, hnorm, hnorm] at h2
    refine (le_of_eq (congrArg normSq (funext fun y => ?_))).trans h2
    exact congrArg (· - applyRealOp (encodeRealGate V) Ψ y)
      (congrFun (prod_gateU_apply hs C v) y).symm
  refine ⟨c * 2 ^ d, d, fun m hm C₁ ψ₀ hψ ε hε hε1 => ?_⟩
  choose f hf1 hf2 using fun g : SmallGate ℝ m => exists_two_qubit hm g
  set C := C₁.map f with hCdef
  have hC : ∀ g ∈ C, g.1.IsUnitary := by
    intro g hg
    obtain ⟨g', -, rfl⟩ := List.mem_map.1 hg
    exact hf1 g'
  have hC₁ : C₁.map SmallGate.kernel = C.map fun g => placeKernel g.2 g.1 := by
    rw [hCdef, List.map_map]; exact List.map_congr_left fun g _ => (hf2 g).symm
  have hlen₁ : C₁.length = C.length := by rw [hCdef, List.length_map]
  rw [hC₁, hlen₁]
  clear hf2 hC₁ hlen₁ hCdef
  clear_value C
  have hΦ : normSq (encodeReal ψ₀) = 1 := by rw [normSq_encodeReal_eq_sum_complexBorn, hψ]
  rcases C.eq_nil_or_concat with rfl | ⟨C₀, g₀, hCg⟩
  · refine ⟨[], by simp, by simp, ?_⟩
    have : marginalBorn (evalTHCircuit s [] (encodeReal ψ₀)) = complexBorn ψ₀ := by
      rw [evalTHCircuit_nil, marginalBorn_encodeReal_eq_complexBorn]
    rw [this]
    simp [evalComplexCircuit, totalVariation, hε.le]
  have hT : (1 : ℝ) ≤ C.length := by
    rw [hCg]; simp
  set T : ℝ := (C.length : ℝ) with hTdef
  have hx1 : 1 ≤ T / ε := by rw [le_div_iff₀ hε]; linarith
  have hx0 : 0 < T / ε := by linarith
  have hlog : 0 ≤ Real.log (T / ε) := Real.log_nonneg hx1
  set n := ⌈Real.logb 2 (T / ε)⌉₊ with hn
  have hlogb : 0 ≤ Real.logb 2 (T / ε) := Real.logb_nonneg (by norm_num) hx1
  have hn1 : (n : ℝ) + 1 ≤ 2 * (1 + Real.log (T / ε)) := by
    have h1 := Nat.ceil_lt_add_one hlogb
    have h2 : Real.logb 2 (T / ε) ≤ 2 * Real.log (T / ε) := by
      rw [Real.logb, div_le_iff₀ (Real.log_pos (by norm_num))]
      have h3 : (1 : ℝ) / 2 ≤ Real.log 2 := by
        have := Real.one_sub_inv_le_log_of_pos (show (0 : ℝ) < 2 by norm_num)
        linarith
      nlinarith
    rw [← hn] at h1; linarith
  have hδ : T * (1 / 2) ^ n ≤ ε := by
    have h1 : T / ε ≤ 2 ^ n := by
      rw [← Real.rpow_natCast, ← Real.logb_le_iff_le_rpow (by norm_num) hx0]
      exact Nat.le_ceil _
    rw [div_le_iff₀ hε] at h1
    rw [one_div, inv_pow, ← div_eq_mul_inv, div_le_iff₀ (by positivity)]
    linarith
  choose! D hD1 hD2 hD3 using fun V hV => H V hV n
  let Γ := {g : ComplexGate ℝ 2 × (Fin 2 ↪ Fin m) // g.1.IsUnitary}
  let U : Γ → BitVec (m + 1) → BitVec (m + 1) → ℝ := fun g => encodeRealGate (placeKernel g.1.2 g.1.1)
  have hw : ∀ g : Γ, Function.Injective (withLast g.1.2) := fun g => withLast_injective g.1.2.injective
  let D' : Γ → THCircuit (m + 1) := fun g => (D g.1.1).map (THGate.place _ (hw g))
  have hUe : ∀ g, U g = placeKernel (withLast g.1.2) (encodeRealGate g.1.1) := fun g =>
    encodeRealGate_place _ _
  have hU : ∀ g Φ, normSq (applyRealOp (U g) Φ) = normSq Φ := fun g Φ => by
    rw [hUe]; exact normSq_placeKernel (hw g) (normSq_encodeRealGate g.2) Φ
  have hD : ∀ g Φ, normSq Φ = 1 →
      L2Within (evalTHCircuit s (D' g) Φ) (applyRealOp (U g) Φ) ((1 / 2) ^ n) := fun g Φ h => by
    refine ⟨by positivity, ?_⟩
    have := normSq_place_sub_le (hw g) (D g.1.1) _ (hD3 g.1.1 g.2) Φ
    rwa [h, mul_one, ← hUe] at this
  let L : List Γ := C.attachWith _ hC
  have hL : L.map Subtype.val = C := List.attachWith_map_subtype_val _
  have hLl : (L.length : ℝ) = T := by rw [hTdef, ← hL, List.length_map]
  have hmain := L2Within_flatMap hs U D' hU hD L _ hΦ
  rw [hLl] at hmain
  have hsim := encodeReal_simulates_circuit (C.map fun g => placeKernel g.2 g.1) ψ₀
  have hmap : (C.map fun g => placeKernel (R := ℝ × ℝ) g.2 g.1).map encodeRealGate = L.map U := by
    conv_lhs => rw [← hL]
    rw [List.map_map, List.map_map]; rfl
  rw [hmap] at hsim
  refine ⟨L.flatMap D', ?_, ?_, ?_⟩
  · intro g hg
    obtain ⟨a, -, ha⟩ := List.mem_flatMap.1 hg
    obtain ⟨g', hg', rfl⟩ := List.mem_map.1 ha
    exact (hD1 _ a.2 g' hg').place (hw a)
  · have hlen : (L.flatMap D').length ≤ L.length * (c * (n + 1) ^ d) := by
      rw [List.length_flatMap]
      refine (List.sum_le_card_nsmul _ (c * (n + 1) ^ d) ?_).trans_eq (by simp)
      intro x hx
      obtain ⟨a, -, rfl⟩ := List.mem_map.1 hx
      simpa [D'] using hD2 _ a.2
    calc ((L.flatMap D').length : ℝ) ≤ L.length * (c * ((n : ℝ) + 1) ^ d) := by exact_mod_cast hlen
      _ ≤ T * (c * (2 * (1 + Real.log (T / ε))) ^ d) := by rw [hLl]; gcongr
      _ = _ := by push_cast; rw [mul_pow]; ring
  · rw [← hsim.2]
    refine totalVariation_marginalBorn_le_of_L2Within hs ?_ ?_
      ⟨hε.le, hmain.2.trans (pow_le_pow_left₀ hmain.1 hδ 2)⟩
    · rw [evalTHCircuit_normSq_preserved hs, hΦ]
    · rw [normSq_evalRealOpCircuit U hU, hΦ]

end QOU.InformationTheory.ToffoliHadamard
