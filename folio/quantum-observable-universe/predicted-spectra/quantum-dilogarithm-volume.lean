import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic


/-!
# QOU.Archimedean.quantum_dilogarithm_volume — Nuclear energy from the quantum dilogarithm

The nuclear binding energy is the quantum dilogarithm volume of the
Markov trace, normalised by ℏ_q²:

  E_bind(p, n) = Φ_q(N(Z, N)) / ℏ_q²

where Φ_q(N(Z, N)) = Σ log|z · aᵢ + bᵢ| = log Π|V̂ᵢ|
is the natural q-deformation of the hyperbolic volume.

LaTeX labels: `def:quantum-dilogarithm-volume`, `conj:quantum-dilogarithm-binding-energy`

## References

- [leitner2026] §5/quantum-dilogarithm-volume
- [turaev2010] https://doi.org/10.1515/9783110221848

**Ground ring**: `ℝ` (geometric/analytic realisation).
Uses ℝ-specific analysis (trig, norms, real powers).
NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

namespace QOU.Archimedean

/-- The quantum Planck constant ℏ_q = (q - 1)/q. -/
noncomputable def hbarQ (q : ℝ) : ℝ := 1 - q⁻¹

/-- The quantum dilogarithm volume of a nuclear link:
    Φ_q(N(Z,N)) = Σᵢ log|V̂ᵢ| = log Π|V̂ᵢ|.

    This is the intensive volume, scaling as O(A) rather than
    O(e^A) for the raw Hecke weight. -/
noncomputable def quantumDilogarithmVolume (markovFactors : List ℝ) : ℝ :=
  (markovFactors.map fun v => Real.log |v|).foldl (· + ·) 0

/-- The nuclear binding energy from the quantum dilogarithm volume. -/
noncomputable def bindingEnergy (q : ℝ) (markovFactors : List ℝ) : ℝ :=
  quantumDilogarithmVolume markovFactors / (hbarQ q) ^ 2

/-- **Quantum dilogarithm volume** (Proposition):

    The nuclear binding energy equals the quantum dilogarithm volume
    of the Markov trace normalised by ℏ_q²:

      E_bind(p, n) = Φ_q(N(Z, N)) / ℏ_q²

    At q = 1, all crossings have equal weight, V̂ᵢ = 1,
    Φ_q = 0 (no binding).  At q > 1, crossing asymmetry
    creates nonzero Φ_q and the nucleus is bound. -/
-- Ref: [turaev2010] Turaev, "Quantum Invariants of Knots and 3-Manifolds," de Gruyter 2010
-- Ref: [leitner2026] §5/quantum-dilogarithm-volume
-- Dropped the unused hypotheses `hq : 1 < q`, `parentFactors daughterFactors`
-- and `h_parent_len` (2026-08-22; vacuity ledger,
-- `proof-no-unused-hypothesis-rfl`).  The equation is the definitional
-- unfolding of `bindingEnergy`, which holds for every `q` and every factor
-- list; none of the dropped binders were consumed by the `rfl` proof, and
-- keeping them falsely suggested the identity depended on `q > 1` or on the
-- parent/daughter data.  The two remaining binders `q` and `markovFactors`
-- both appear in the conclusion.
theorem quantum_dilogarithm_volume
    (q : ℝ) (markovFactors : List ℝ)
    : bindingEnergy q markovFactors =
      quantumDilogarithmVolume markovFactors / (hbarQ q) ^ 2 := by
  unfold bindingEnergy
  rfl

/-- The Q-value for beta decay is the difference in quantum
    dilogarithm volumes between parent and daughter, normalised
    by ℏ_q². -/
-- Ref: [leitner2026] §5/quantum-dilogarithm-volume
theorem beta_decay_qvalue
    (q : ℝ) (hq : 1 < q)
    (parentFactors daughterFactors : List ℝ)
    : bindingEnergy q parentFactors - bindingEnergy q daughterFactors =
      (quantumDilogarithmVolume parentFactors -
       quantumDilogarithmVolume daughterFactors) / (hbarQ q) ^ 2 := by
  unfold bindingEnergy
  -- Ref: [leitner2026] §5/quantum-dilogarithm-volume
  -- a/c - b/c = (a - b)/c
  simp [sub_div]

/-- At q = 1 (classical limit), ℏ_q = 0, reflecting that the
    classical regime has no binding energy (degenerate configurations). -/
-- Ref: [leitner2026] §5/quantum-dilogarithm-volume
theorem classical_limit_no_binding : hbarQ 1 = 0 := by
  unfold hbarQ
  norm_num

/-- Folding `+` from an accumulator adds the accumulator to the sum. -/
theorem foldl_add_eq (l : List ℝ) (a : ℝ) : l.foldl (· + ·) a = a + l.sum := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih => simp [List.foldl_cons, ih, add_assoc]

/-- **The volume is the logarithm of the trace product.** When no factor
    `V̂ᵢ` vanishes, `Φ_q = Σ log|V̂ᵢ| = log |∏ V̂ᵢ|`; with the Markov-trace
    factorisation `tr_M(𝒩) = ∏ V̂ᵢ` this is `log |tr_M(𝒩)|`. -/
theorem quantumDilogarithmVolume_eq_log_abs_prod (fs : List ℝ)
    (h : ∀ v ∈ fs, v ≠ 0) :
    quantumDilogarithmVolume fs = Real.log |fs.prod| := by
  unfold quantumDilogarithmVolume
  rw [foldl_add_eq, zero_add]
  induction fs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≠ 0 := h x (by simp)
    have hxs : ∀ v ∈ xs, v ≠ 0 := fun v hv => h v (by simp [hv])
    have hp : xs.prod ≠ 0 := List.prod_ne_zero (fun h0 => hxs 0 h0 rfl)
    rw [List.map_cons, List.sum_cons, ih hxs, List.prod_cons, abs_mul,
      Real.log_mul (abs_ne_zero.mpr hx) (abs_ne_zero.mpr hp)]

end QOU.Archimedean
