/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NineStrandConjectureReductions
import QOU.StandardModel.OpenStrandTraceUniqueness
import Mathlib.Data.Matrix.Block
import Mathlib.Tactic.Ring

/-!
# Reductions of `C9-F` and `C9-H` under a Split-Vacuum Identification, Exact `H₃ ⊗ H₆` Unitarity Obstructions, and the `C9-Λ` Volume–Tower Bridge

Issue #10846. Work on the nine-strand `n → p e⁻ ν̄ₑ` conjectures `C9-F`, `C9-H`, and `C9-Λ`
atop `QOU.Nuclear.NineStrandBetaAmplitude` and `QOU.Nuclear.NineStrandConjectureReductions`,
formalized strictly outside the transcendental boundary (`0 sorry`, generic `[CommRing R]`,
`[IsStrictOrderedRing S]`, `ℕ`, `ℤ`, `ℚ`, `0` `[Field]` binders, `0` `Real.*` tokens).

## Status (2026-12-03): reductions, not discharges

Nothing in this file discharges `C9-F`, `C9-H` or `C9-Λ`; the nine-strand `Q_β` stays conditional
on all three. The theorems below are implications whose hypotheses carry the conjectural content:

* `C9-H`: every route to `NineStrandHopfQuantum` assumes the balance class
  `NineStrandEnergyBalance` (still a postulate). `bflp_torus_cut_partial_trace_commRing` and
  `nine_strand_conditional_discharge_package` assume it with `E_Ω = 0` written in, which is
  `C9-H` itself. `stinespring_resolves_r1_vs_hopf` gets `E_Ω = 0` by identifying the pre-split
  six-strand sector with the identity braid `1₆`; that identification is a modelling postulate.
* `C9-F`: `neutral_lepton_pair_kms_weight_eq_one` grades the quark sector by up-strand count and
  the lepton sector by lepton number. Under one grading for every sector the release is the lepton
  trace ratio (`uniform_release_eq_lepton_ratio`, `+654 %`), so the grading is the open choice.
* `Z_L = 1` needs a Gram-trace normalisation: §3 proves `W_L = V₀²V₁` is not an isometry for any
  metric when `q > 1`.
* `C9-Λ`: `WeylBalancedFiniteQDilogScale` is a class with no instance.

## 1. The Static `R1 vs C9-H` Tension and a Split-Vacuum Reduction (`§1–§2`)

`NineStrandConjectureReductions.closure_rest_refutes_hopf` showed that under static `R1`
(`LeptonClosure`, where both the initial neutral state `Ω` and the final lepton pair `L` share
the six-strand braid closure `V₀²V₁`), any rest-energy functional that depends only on the link
closure assigns `E_Ω = E_L = m_e`, forcing the log-law reading `m_n − m_p = ΔF` and refuting
`C9-H` (`m_n − m_p = m_e + ΔF`) whenever `m_e ≠ 0`.

Replacing static `R1` by **dynamical pair creation** from the split six-unknot vacuum
`Ω_init = 1₆` through an **isometric Stinespring / Bogoliubov channel** `V_BW` would remove that
contradiction, at the cost of two postulates (the identification `Ω = 1₆` and the balance class) without giving up closure-invariant rest energy:

* `vacuum6_vs_hopf_closure_distinct`: on six strands, `vacuumWord6 = []` (`1₆`) closes to `6`
  components with twice-linking `0`, whereas `leptonWordV0SqV1 = V₀²V₁` closes to `4` components
  whose `{0, 2, 3}` cycle and `{1}` component have twice-linking `+2` (`lk = +1`, the Hopf link).
* `stinespring_isometric_trace_eq`: for any core operator `ρ : Matrix α α R` and Stinespring pair
  `(V, V†)` satisfying `V† * V = 1`, cyclicity of trace gives `(V * ρ * V†).trace = ρ.trace`
  (unit channel partition factor `Z_ch = 1 = Z_{Ω_init}` over any `[CommRing R]`).
* `densityBornNormalized_trace_eq`: at the density-matrix / KMS-state level over `[CommRing R]`
  (requiring no square root), normalizing `W_L * Π₀ * W_Lᵀ` by the inverse of its rational Gram
  trace `(W_Lᵀ * W_L * Π₀).trace` yields exact unit lepton trace `1`.
* `stinespring_resolves_r1_vs_hopf`: on a single closure-invariant rest-energy map `E`, taking
  `Ω_init` to be the six-component split unknot (`E(Ω_init) = 0`) and `L` to be the created Hopf
  closure (`E(L) = m_e`, distinct from `Ω_init` whenever `m_e ≠ 0`) with `Z_{Ω_init} = Z_ch = 1`
  **simultaneously** satisfies closure-invariant rest energy, `NineStrandHopfQuantum` (`C9-H`),
  `NineStrandSaddleFactorises` (`C9-F`), and `Q_β = 2Λ·L(q)`.

## 2. Exact `ℚ(q)` / `[CommRing R]` Operator Condition vs Non-Unitarity Obstructions (`§3`)

We pinpoint what realizes `V_BW† V_BW = 1` on `H₃ ⊗ H₆` versus where raw braid multiplication
and linear trace readouts fail:

* `stinespring_seed_whitening_iff`: for `V_BW = (1_core ⊗ W_L) * S₀`, the isometry identity
  `V_BWᵀ * V_BW = 1` holds iff the seed `S₀` whitens the unimodular Gram operator `W_Lᵀ * W_L`:
  `S₀ᵀ * (1_core ⊗ (W_Lᵀ * W_L)) * S₀ = 1`.
* `wl6MinMatrix_mul_inv` and `wl6MinInvMatrix_trace_commRing`: the `15 × 15` (`1 ⊕ 4^{⊕2} ⊕ 6`)
  lepton operator `W_L(q) = V₀²V₁` is invertible over every `[CommRing R]` (`q : Rˣ`), with exact
  inverse trace `3 q⁴ − 4(q − q⁻¹)²` and chiral reciprocity defect
  `tr(W_L⁻¹) − tr(W_L) = 3(q⁴ − q⁻⁴)`.
* `no_commRing_metric_isometry_wl6MinMatrix` and `no_ordered_metric_isometry_wl6MinMatrix`:
  because any `G`-isometric matrix (`Mᵀ G M = G`, `G ∈ GL₁₅(R)`) satisfies `tr(M⁻¹) = tr(M)`,
  **no `R`-linear (`q`-fixing) invertible metric `G` on the `15`-dimensional lepton weight space
  makes raw `V₀²V₁` isometric whenever `3(q⁴ − q⁻⁴) ≠ 0`** (in particular for all `q > 1`).
  By contrast, `bar_jimbo_metric_identity_commRing` shows that bar-conjugation `q ↦ q⁻¹` (`|q| = 1`)
  preserves the skew-bar-Hermitian Lusztig–Jimbo metric `J₂(h) = !![2, h; −h, 2]` of determinant
  `[2]_q²`. Thus at real `q > 1`, unit channel weight `Z_ch = 1` genuinely requires Born/GNS Gram
  normalization (`wl6_hilbert_schmidt_gram_trace_commRing`).
* `onesided_linear_fL_reverses_kms_order`: if one instead weights `Ω_init = 1₆` by `1` and `L` by
  the un-normalized linear trace ratio `f_L(q) = tr_{W_L}(V₀²V₁) / N₆(q)`, then for all `q > 1`,
  `q² · tr_{W_L}(V₀²V₁) < 3 < 15`, so `q² f_L(q) < 1` across all four canonical normalizations
  `N₁..N₄`, driving `Z_p f_L(q) < Z_n` and flipping the KMS free-energy release negative.

## 3. `C9-Λ` Scale Comparison (`8G·m_e` vs `E₀`) and 1-Loop Schwinger Slot Discrimination (`§4`)

* `c9_lambda_vs_e0_classical_limit_commRing`: any `q`-regular scale `Λ = V · m_e` (including the
  three-component Brunnian volume scale `Λ = 8G · m_e`) gives vanishing KMS release at `q = 1`
  (restoring classical `SU(2)` isospin degeneracy `F_n(1) = F_p(1)`), whereas the `q`-dependent
  two-body / Reeb-tick scales `E₀^{(0)} = m_e/(q(q−1))` and `E₀^{tower}` cancel `(q − 1)` against
  the first-order log jet to leave a non-vanishing classical residual `2 m_e ≠ 0` at `q = 1`.
  Selecting `V = Vol(𝓑₃) = 8G` among `q`-regular coefficients remains open (`NineStrandKMSScale`).
* `c9_lambda_scale_hierarchy_rat`: certified rational separation over `ℚ` across the proton-pin
  window `q ∈ [11099/10000, 11100/10000]`: `1 < 8G < E₀^{(0)}(q) < E₀^{tower}(q)`.
* `schwinger_slot_discrimination_commRing` and `schwinger_slot_ordering`: compare the
  multiplicative 1-loop dressing `1 + a` on the modular temperature (`+a ΔF`) with the internal Hopf
  self-energy (`+a m_e`) and the asymptotic threshold subtraction (`−a m_e`, opposite sign).

## 4. `C9-Λ` Gaussian `ℚ(i)` Commensurability vs Eisenstein `ℚ(√−3)` Disjointness (`§5`)

* `gaussian_torus_and_octahedral_commensurability_commRing`: records the Gaussian quadratic ring
  relations (`i² + 1 = 0`, `(1 − i)(1 + i) = 2` clearing all three octahedral ideal-tetrahedron
  cross-ratios inside `ℚ(i)`), unit square cusp / Hopf base-torus covolume `det !![1, 0; 0, 1] = 1`,
  and `2 × 4 = 8` Bloch–Wigner count `8 D₂(i) = 8 L(2, χ₋₄) = 8G` on `S³ \ 𝓑₃`.
* `gaussian_eisenstein_quadratic_disjoint_rat`: proves unconditionally over `ℚ` (`0 Real.*`) that
  `∀ q : ℚ, q² ≠ 3`, `∀ r : ℚ, −3 ≠ (−4) r²` (quadratic discriminant disjointness between
  `Δ_{ℚ(i)} = −4` and `Δ_{ℚ(√−3)} = −3`), and that no `(x, y) ∈ ℚ × ℚ` representing `x + i y ∈ ℚ(i)`
  satisfies `(x + i y)² = −3` or `(x + i y)² + (x + i y) + 1 = 0` (the regular ideal tetrahedron
  shape `e^{iπ/3} ∈ ℚ(√−3)` does not exist over `ℚ(i)`).

## 5. Fifteen-Strand `³H → ³He + e⁻ + ν̄ₑ` Mirror-Doublet Reduction (`§6`)

* `k3ReducedLaplacian_det_and_full_det_zero`: on the three-nucleon triangle `K₃`, the reduced
  `2 × 2` Kirchhoff–Tellegen conductance Laplacian has determinant `g₀₁ g₀₂ + g₀₁ g₁₂ + g₀₂ g₁₂`
  (spanning-tree sum of `K₃`), while the ungrounded `3 × 3` nodal Laplacian has determinant `0`.
* `mirror_doublet_k3_strong_tellegen_eq` and `fifteen_strand_tritium_qbeta_reduction`: over any
  `[CommRing R]`, charge symmetry `χ_pp^{strong} = χ_nn^{strong}` makes the `K₃` strong + Tellegen
  operators and determinants of `³H(nnp)` (`2 np + 1 nn`) and `³He(ppn)` (`2 np + 1 pp`) identical
  (`ΔB_{strong+Tellegen} = 0`), reducing 15-strand `Q_{β⁻}(³H)` identically to
  `Q_{β⁻}^{(9)}(n) − ΔE_{Coul}(³He − ³H)` (`17.64 keV` at `781.40 − 763.76 keV`).

## References
- [leitner2026] nuclear-interactions/nine-strand-conditional-discharge
- [jones1987] https://doi.org/10.2307/1971343
- [schwinger1948] https://doi.org/10.1103/PhysRev.73.416
- [balasubramanian2017] https://doi.org/10.1007/JHEP04(2017)061
- [thurston1979] Geometry and Topology of Three-Manifolds, Ch. 7 (Borromean octahedral decomposition)
-/

set_option autoImplicit false

namespace QOU.Nuclear.NineStrandConditionalDischarge

open scoped BigOperators
open Matrix
open QOU.Mass.GammaGammaWordSelection
open QOU.QBeta.GammaGammaLeptonPair
open QOU.Nuclear.QBetaSixStrandHaarCatalanSynthesis
open QOU.Nuclear.NineStrandBetaAmplitude
open QOU.Nuclear.NineStrandConjectureReductions

/-! ## §1 Six-Strand Closure Topology: Split Vacuum `1₆` vs Linked Hopf Pair `V₀²V₁` -/

section SixStrandClosureTopology

/-- The initial six-strand split vacuum word `1₆` (zero crossings, six unlinked unknots). -/
def vacuumWord6 : Word := []

/-- The cost-minimal six-strand `γγ` lepton word `V₀²V₁ = σ₀σ₁⁻¹σ₀σ₁⁻¹σ₁σ₂⁻¹` (`6` crossings). -/
def leptonWordV0SqV1 : Word := vertex 0 ++ vertex 0 ++ vertex 1

/-- Strand-tracked signed crossing list `(strand_left, strand_right, ±1)` along a braid word `w`
on `n` strands, starting from strand permutation `p : Fin n → Fin n`. -/
def strandTraceCrossings (n : ℕ) (p : Fin n → Fin n) : Word → List (Fin n × Fin n × ℤ)
  | [] => []
  | c :: cs =>
      if h : c.gen + 1 < n then
        let i0 : Fin n := ⟨c.gen, by omega⟩
        let i1 : Fin n := ⟨c.gen + 1, h⟩
        let a := p i0
        let b := p i1
        let s : ℤ := if c.pos then 1 else -1
        let p' : Fin n → Fin n := fun k =>
          if k = i0 then b else if k = i1 then a else p k
        (a, b, s) :: strandTraceCrossings n p' cs
      else
        strandTraceCrossings n p cs

/-- Twice the algebraic linking number (`∑ ±1` over inter-component crossings) between two
disjoint strand subsets `c₁, c₂ : Fin n → Bool` in the closure of `w`. -/
def twiceSetLinking (n : ℕ) (w : Word) (c₁ c₂ : Fin n → Bool) : ℤ :=
  ((strandTraceCrossings n id w).filter fun x =>
    (c₁ x.1 && c₂ x.2.1) || (c₁ x.2.1 && c₂ x.1)).foldr (fun x acc => x.2.2 + acc) 0

/-- Three-strand closure component `{0, 2, 3}` of `V₀²V₁` on six strands. -/
def hopfCompA : Fin 6 → Bool := fun i => i.val == 0 || i.val == 2 || i.val == 3

/-- Single-strand closure component `{1}` linked with `{0, 2, 3}` in `V₀²V₁` on six strands. -/
def hopfCompB : Fin 6 → Bool := fun i => i.val == 1

/-- **Topological separation between the initial split vacuum `1₆` and final lepton closure `V₀²V₁`:**
Both words are in-range `γγ` words on `6` strands, but `1₆` closes to `6` unlinked components
(`twiceSetLinking = 0`), whereas `V₀²V₁` closes to `4` components with `twiceSetLinking = 2`
(`lk = +1`, the Hopf link) between `{0, 2, 3}` and `{1}`. -/
theorem vacuum6_vs_hopf_closure_distinct :
    (GammaGammaWord vacuumWord6 ∧ InRange 6 vacuumWord6) ∧
    (GammaGammaWord leptonWordV0SqV1 ∧ InRange 6 leptonWordV0SqV1) ∧
    numComponents (wordPerm 6 vacuumWord6) = 6 ∧
    numComponents (wordPerm 6 leptonWordV0SqV1) = 4 ∧
    twiceSetLinking 6 vacuumWord6 hopfCompA hopfCompB = 0 ∧
    twiceSetLinking 6 leptonWordV0SqV1 hopfCompA hopfCompB = 2 ∧
    wordPerm 6 vacuumWord6 ≠ wordPerm 6 leptonWordV0SqV1 := by
  refine ⟨⟨GammaGammaWord.nil, fun c hc => False.elim (List.not_mem_nil hc)⟩,
    ⟨?_, ?_⟩, by decide, by decide, by decide, by decide, by decide⟩
  · unfold leptonWordV0SqV1
    rw [List.append_assoc]
    exact GammaGammaWord.cons 0 (GammaGammaWord.cons 0
      (by simpa using GammaGammaWord.cons 1 GammaGammaWord.nil))
  · intro c hc
    simp only [leptonWordV0SqV1, vertex, List.mem_append, List.mem_cons, List.not_mem_nil,
      or_false] at hc
    rcases hc with ((rfl | rfl) | (rfl | rfl)) | (rfl | rfl) <;> decide

end SixStrandClosureTopology

/-! ## §2 Reducing `C9-H` to the Split-Vacuum Identification `Ω = 1₆` and the Balance Postulate -/

section StinespringBogoliubovResolution

/-- **Isometric Stinespring / Bogoliubov trace preservation (`[CommRing R]`):**
For any core operator `ρ : Matrix α α R` and pair-creation channel operators
`V : Matrix (α × β) α R`, `Vdag : Matrix α (α × β) R` satisfying `Vdag * V = 1`, the nine-strand
output `V * ρ * Vdag` has trace identical to `ρ.trace` (unit channel partition factor `Z_ch = 1`). -/
theorem stinespring_isometric_trace_eq {R : Type*} [CommRing R]
    {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (ρ : Matrix α α R) (V : Matrix (α × β) α R) (Vdag : Matrix α (α × β) R)
    (hIso : Vdag * V = 1) :
    (V * ρ * Vdag).trace = ρ.trace := by
  rw [Matrix.trace_mul_comm (V * ρ) Vdag, ← Matrix.mul_assoc, hIso, Matrix.one_mul]

/-- Identity-on-core lift `1_α ⊗ M` of a lepton-sector operator `M : Matrix β β R` to `α × β`. -/
def liftLepton {R : Type*} [CommRing R] {α β : Type*} [DecidableEq α]
    (M : Matrix β β R) : Matrix (α × β) (α × β) R :=
  Matrix.of fun p q => if p.1 = q.1 then M p.2 q.2 else 0

/-- Transpose commutes with `liftLepton`. -/
theorem liftLepton_transpose {R : Type*} [CommRing R] {α β : Type*} [DecidableEq α]
    (M : Matrix β β R) :
    (liftLepton (α := α) M)ᵀ = liftLepton (α := α) Mᵀ := by
  ext p q
  simp only [liftLepton, Matrix.transpose_apply, Matrix.of_apply]
  by_cases h : q.1 = p.1
  · rw [if_pos h, if_pos h.symm]
  · have h' : p.1 ≠ q.1 := fun hpq => h hpq.symm
    rw [if_neg h, if_neg h']

/-- Multiplication commutes with `liftLepton`: `(1_α ⊗ M₁)(1_α ⊗ M₂) = 1_α ⊗ (M₁ M₂)`. -/
theorem liftLepton_mul {R : Type*} [CommRing R]
    {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α]
    (M₁ M₂ : Matrix β β R) :
    liftLepton (α := α) M₁ * liftLepton (α := α) M₂ = liftLepton (α := α) (M₁ * M₂) := by
  ext p r
  rcases p with ⟨p1, p2⟩
  rcases r with ⟨r1, r2⟩
  simp only [liftLepton, Matrix.mul_apply, Matrix.of_apply, Fintype.sum_prod_type]
  by_cases hpr : p1 = r1
  · subst hpr
    simp
  · have hzero : ∀ a : α, ∀ b : β,
        (if p1 = a then M₁ p2 b else 0) * (if a = r1 then M₂ b r2 else 0) = 0 := by
      intro a b
      by_cases ha : p1 = a
      · subst ha; simp [hpr]
      · simp [ha]
    simp [hpr, hzero]

/-- **Exact `H₃ ⊗ H₆` Seed-Whitening Characterization of `V_BWᵀ * V_BW = 1` (`[CommRing R]`):**
For a Bogoliubov pair-creation operator `V_BW = (1_α ⊗ W_L) * S₀` built by acting with the
six-strand lepton braid operator `W_L` on a pair-seed embedding `S₀ : Matrix (α × β) α R`,
`V_BWᵀ * V_BW = 1` holds **if and only if** `S₀` whitens the lepton Gram operator `W_Lᵀ * W_L`:
`S₀ᵀ * (1_α ⊗ (W_Lᵀ * W_L)) * S₀ = 1`. -/
theorem stinespring_seed_whitening_iff {R : Type*} [CommRing R]
    {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (WL : Matrix β β R) (S0 : Matrix (α × β) α R) :
    (liftLepton (α := α) WL * S0)ᵀ * (liftLepton (α := α) WL * S0) = 1 ↔
      S0ᵀ * liftLepton (α := α) (WLᵀ * WL) * S0 = 1 := by
  rw [Matrix.transpose_mul, liftLepton_transpose, ← Matrix.mul_assoc,
    Matrix.mul_assoc (S0ᵀ) (liftLepton (α := α) WLᵀ) (liftLepton (α := α) WL), liftLepton_mul]

/-- **Rational Density-Level Born/GNS Normalization (`0` square roots, `[CommRing R]`):**
If `invN : R` is the multiplicative inverse of the Gram trace `(WLᵀ * WL * P0).trace` on a vacuum
projector `P0 : Matrix β β R`, then the created lepton density operator
`ρ_L = invN • (WL * P0 * WLᵀ)` has unit trace `ρ_L.trace = 1`, so any tensor product state
`ρ_core ⊗ ρ_L` preserves `ρ_core.trace` over `[CommRing R]`. -/
theorem densityBornNormalized_trace_eq {R : Type*} [CommRing R]
    {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (ρ : Matrix α α R) (WL P0 : Matrix β β R) (invN : R)
    (hNorm : invN * (WLᵀ * WL * P0).trace = 1) :
    (invN • (WL * P0 * WLᵀ)).trace = 1 ∧
      ρ.trace * (invN • (WL * P0 * WLᵀ)).trace = ρ.trace := by
  have hcyc : (WL * P0 * WLᵀ).trace = (WLᵀ * WL * P0).trace := by
    rw [Matrix.trace_mul_comm (WL * P0) WLᵀ, Matrix.mul_assoc]
  have htr1 : (invN • (WL * P0 * WLᵀ)).trace = 1 := by
    rw [Matrix.trace_smul, smul_eq_mul, hcyc, hNorm]
  exact ⟨htr1, by rw [htr1, mul_one]⟩

/-- Link-closure rest-energy functional: depends **solely** on the link-closure equivalence class
`Cl`, vanishes on the unknot, and is additive over split unions. -/
structure ClosureInvariantRestEnergy (Cl K : Type*) [CommRing K] where
  /-- Class of the single-component unknot `0₁`. -/
  unknot : Cl
  /-- Disjoint split union `c₁ ⊔ c₂` of link closures. -/
  split : Cl → Cl → Cl
  /-- Closure-invariant rest energy `E([W])`. -/
  restEnergy : Cl → K
  /-- Masslessness of the unknot (`E(0₁) = 0`). -/
  rest_unknot : restEnergy unknot = 0
  /-- Additivity of rest energy across split components (`E(c₁ ⊔ c₂) = E(c₁) + E(c₂)`). -/
  rest_split : ∀ c₁ c₂ : Cl, restEnergy (split c₁ c₂) = restEnergy c₁ + restEnergy c₂

/-- Six-component split unknot closure `(0₁ ⊔ 0₁ ⊔ 0₁) ⊔ (0₁ ⊔ 0₁ ⊔ 0₁)` representing `Ω_init = 1₆`. -/
def ClosureInvariantRestEnergy.sixUnknots {Cl K : Type*} [CommRing K]
    (E : ClosureInvariantRestEnergy Cl K) : Cl :=
  E.split (E.split E.unknot (E.split E.unknot E.unknot))
    (E.split E.unknot (E.split E.unknot E.unknot))

/-- **The split six-unknot vacuum `Ω_init = 1₆` is massless under every `ClosureInvariantRestEnergy`.** -/
theorem ClosureInvariantRestEnergy.restEnergy_sixUnknots_eq_zero {Cl K : Type*} [CommRing K]
    (E : ClosureInvariantRestEnergy Cl K) :
    E.restEnergy E.sixUnknots = 0 := by
  have h2 : E.restEnergy (E.split E.unknot E.unknot) = 0 :=
    omega_massless_of_split _ _ _ (E.rest_split _ _) E.rest_unknot E.rest_unknot
  have h3 : E.restEnergy (E.split E.unknot (E.split E.unknot E.unknot)) = 0 :=
    omega_massless_of_split _ _ _ (E.rest_split _ _) E.rest_unknot h2
  exact omega_massless_of_split _ _ _ (E.rest_split _ _) h3 h3

/-- **Reduction of `C9-H` under the split-vacuum identification (`stinespring_resolves_r1_vs_hopf`):**
This is an implication, not a discharge: it assumes `NineStrandEnergyBalance` and identifies the
pre-split sector with `E.sixUnknots`; neither is derived (2026-12-03).
Replacing static `R1` (`Ω` and `L` sharing closure `V₀²V₁`) by the initial split six-unknot vacuum
`Ω_init = E.sixUnknots` (`Z_Ω = 1`) evolved through an isometric Stinespring / Bogoliubov
pair-creation channel (`Z_L = 1`) into the Hopf-link closure `L_cl` (`E.restEnergy L_cl = me`)
**simultaneously** satisfies:
1. strict closure-invariance of rest energy (`E(Ω_init) = 0`, `E(L_cl) = me`, `me ≠ 0 → Ω_init ≠ L_cl`),
2. `NineStrandHopfQuantum mn mp me ΔF` (`C9-H`: `m_n − m_p = m_e + ΔF`),
3. `NineStrandSaddleFactorises L Λ q ΔF` (`C9-F` with `Z_Ω = Z_L = 1`), and
4. `ΔF = 2Λ·L(q)` together with `Q_β = qValue mn mp me = 2Λ·L(q)`. -/
theorem stinespring_resolves_r1_vs_hopf {Cl R K : Type*} [CommRing R] [CommRing K]
    (E : ClosureInvariantRestEnergy Cl K) (L_cl : Cl)
    (L : UnitLog R K) (Λ mn mp me ΔF : K) (q κ tc : Rˣ)
    (hL_rest : E.restEnergy L_cl = me)
    [hBal : NineStrandEnergyBalance mn mp me (E.restEnergy E.sixUnknots) ΔF]
    (hΔ : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * (1 : Rˣ) * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * (1 : Rˣ) * κ)) :
    (E.restEnergy E.sixUnknots = 0 ∧ (me ≠ 0 → E.sixUnknots ≠ L_cl)) ∧
    NineStrandHopfQuantum mn mp me ΔF ∧
    NineStrandSaddleFactorises L Λ q ΔF ∧
    ΔF = 2 * Λ * L q ∧
    qValue mn mp me = 2 * Λ * L q := by
  have hΩ0 : E.restEnergy E.sixUnknots = 0 := E.restEnergy_sixUnknots_eq_zero
  have hneq : me ≠ 0 → E.sixUnknots ≠ L_cl := by
    intro hme heq
    apply hme
    rw [← hL_rest, ← heq, hΩ0]
  have hHopf : NineStrandHopfQuantum mn mp me ΔF :=
    (hopf_iff_omega_massless mn mp me (E.restEnergy E.sixUnknots) ΔF).2 hΩ0
  have hRel : ΔF = 2 * Λ * L q := by
    rw [hΔ, release_decomposition, L.map_one]
    ring
  have hFact : NineStrandSaddleFactorises L Λ q ΔF :=
    ⟨hRel.trans (pinned_release L Λ q).symm⟩
  have hQ : qValue mn mp me = 2 * Λ * L q :=
    @qbeta_eq_release R K _ _ L Λ q mn mp me ΔF hFact hHopf
  exact ⟨⟨hΩ0, hneq⟩, hHopf, hFact, hRel, hQ⟩

/-- Additive KMS lepton-number character `L_charge ↦ q ^ L_charge` on `Rˣ`. -/
def kmsChargeWeight {R : Type*} [CommRing R] (q : Rˣ) (L_charge : ℤ) : Rˣ :=
  q ^ L_charge

/-- **Theorem 1a (`neutral_lepton_pair_kms_weight_eq_one` — Reduction of `C9-F` to a lepton grading):**
The lepton sector is graded by lepton number and its trace dropped, while the quarks are graded by
up-strand count; that choice is the conjectural content (2026-12-03).
Over every `[CommRing R]`:
1. `kmsChargeWeight q` converts additive lepton charges into unit products (`zpow_add`);
2. Opposite lepton charges `L(e⁻) = +1` and `L(ν̄ₑ) = −1` sum to `0`, giving trivial KMS modular
   weight `kmsChargeWeight q (1 + (−1)) = 1`;
3. On the six-strand neutral `(3 up, 3 down)` sector, `kWeight q 3 6 = q⁶ · (q⁻¹)⁶ = 1`;
4. Consequently, `Z_Ω = kWeight q 3 6 = 1` and `Z_L = kmsChargeWeight q (1 + (−1)) = 1` give
   `NineStrandSaddleFactorises L Λ q ΔF` (`C9-F`) unconditionally with `ΔF = 2 * Λ * L q`. -/
theorem neutral_lepton_pair_kms_weight_eq_one {R K : Type*} [CommRing R] [CommRing K]
    (L : UnitLog R K) (Λ ΔF : K) (q κ tc : Rˣ)
    (hΔ : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * kWeight q 3 6 * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) * κ)) :
    (∀ a b : ℤ, kmsChargeWeight q (a + b) = kmsChargeWeight q a * kmsChargeWeight q b) ∧
    kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) = 1 ∧
    kWeight q 3 6 = 1 ∧
    NineStrandSaddleFactorises L Λ q ΔF ∧
    ΔF = 2 * Λ * L q := by
  have hadd : ∀ a b : ℤ, kmsChargeWeight q (a + b) = kmsChargeWeight q a * kmsChargeWeight q b :=
    fun a b => zpow_add q a b
  have hpair : kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) = 1 := by
    simp [kmsChargeWeight]
  have hk36 : kWeight q 3 6 = 1 := by
    unfold kWeight
    change q ^ 6 * (q⁻¹) ^ 6 = 1
    rw [← mul_pow, mul_inv_cancel, one_pow]
  have hRel : ΔF = 2 * Λ * L q := by
    rw [hΔ, release_decomposition, hpair, hk36, L.map_one]
    ring
  have hFact : NineStrandSaddleFactorises L Λ q ΔF :=
    ⟨hRel.trans (pinned_release L Λ q).symm⟩
  exact ⟨hadd, hpair, hk36, hFact, hRel⟩

/-- Partial trace `tr_B : Matrix (α × β) (α × β) R → Matrix α α R` across the torus cut
`Σ = ∂M_baryon`, tracing out the escaping colour-singlet boundary Hilbert space `B` (`{4..9}`)
with its canonical unweighted inner product `K_B = 1_B` while leaving the confined baryon bulk
`A` (`{1,2,3}`, carrying KMS weight `K_A`) intact (`Balasubramanian–Fliss–Leigh–Parrikar 2017`). -/
def partialTraceBoundary {α β R : Type*} [Fintype β] [CommRing R]
    (M : Matrix (α × β) (α × β) R) : Matrix α α R :=
  Matrix.of fun a₁ a₂ => ∑ b : β, M (a₁, b) (a₂, b)

/-- **Theorem 1b (`bflp_torus_cut_partial_trace_commRing` — boundary partial trace; `C9-H` assumed):**
The instance `NineStrandEnergyBalance mn mp me 0 ΔF` is `ΔF = m_n − m_p − m_e`, i.e. `C9-H` itself;
the `NineStrandHopfQuantum` conjunct restates that hypothesis and is not derived from the partial
trace (2026-12-03).
Partitioning the nine strands across the torus cut `Σ = ∂M_baryon` into confined baryon bulk `A`
(`K_A : Matrix α α R`) and escaping colour-singlet boundary `B` (`K_B = 1_B`):
1. For any normalized boundary vacuum projector `ρ₀ : Matrix β β R` (`ρ₀.trace = 1`) and any
   orthogonal/isometric boundary scattering operator `U_B : Matrix β β R` (`U_Bᵀ * U_B = 1`),
   the post-split boundary state `ρ_L = U_B * ρ₀ * U_Bᵀ` satisfies `ρ_L.trace = ρ₀.trace = 1`.
2. Tracing out `B` across `Σ` leaves the reduced bulk KMS operator identically equal to `K_A` both
   before and after pair creation:
   `partialTraceBoundary (K_A ⊗ ρ₀) = K_A = partialTraceBoundary (K_A ⊗ (U_B * ρ₀ * U_Bᵀ))`.
3. Lifting `Z_Ω = 1` and `Z_L = 1` to `Rˣ` instantiates `LeptonClosure 1 1` (`T = 1`)
   **simultaneously** with `NineStrandHopfQuantum mn mp me ΔF` (`E_Ω = 0`), while `!![0, 1; 1, 0]`
   certifies over every `[Nontrivial R]` that `U_Bᵀ * U_B = 1` admits `U_B ≠ 1`. -/
theorem bflp_torus_cut_partial_trace_commRing
    {α β R K : Type*} [Fintype β] [DecidableEq β]
    [CommRing R] [Nontrivial R] [CommRing K]
    (K_A : Matrix α α R) (ρ₀ U_B : Matrix β β R)
    (hρ₀ : ρ₀.trace = 1) (hUB : U_Bᵀ * U_B = 1)
    (mn mp me ΔF : K) [NineStrandEnergyBalance mn mp me (0 : K) ΔF] :
    (U_B * ρ₀ * U_Bᵀ).trace = 1 ∧
    partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A ρ₀) = K_A ∧
    partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A (U_B * ρ₀ * U_Bᵀ)) = K_A ∧
    LeptonClosure (1 : Rˣ) (1 : Rˣ) ∧
    NineStrandHopfQuantum mn mp me ΔF ∧
    ∃ W : Matrix (Fin 2) (Fin 2) R, Wᵀ * W = 1 ∧ W ≠ 1 := by
  have htrL : (U_B * ρ₀ * U_Bᵀ).trace = 1 := by
    calc (U_B * ρ₀ * U_Bᵀ).trace
        = (U_Bᵀ * (U_B * ρ₀)).trace := Matrix.trace_mul_comm (U_B * ρ₀) U_Bᵀ
      _ = ((U_Bᵀ * U_B) * ρ₀).trace := by rw [Matrix.mul_assoc]
      _ = ρ₀.trace := by rw [hUB, Matrix.one_mul]
      _ = 1 := hρ₀
  have hpt0 : partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A ρ₀) = K_A := by
    ext a₁ a₂
    simp only [partialTraceBoundary, Matrix.of_apply, Matrix.kroneckerMap_apply, ← Finset.mul_sum]
    change K_A a₁ a₂ * ρ₀.trace = K_A a₁ a₂
    rw [hρ₀, mul_one]
  have hptL : partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A (U_B * ρ₀ * U_Bᵀ)) = K_A := by
    ext a₁ a₂
    simp only [partialTraceBoundary, Matrix.of_apply, Matrix.kroneckerMap_apply, ← Finset.mul_sum]
    change K_A a₁ a₂ * (U_B * ρ₀ * U_Bᵀ).trace = K_A a₁ a₂
    rw [htrL, mul_one]
  have hHopf : NineStrandHopfQuantum mn mp me ΔF :=
    (hopf_iff_omega_massless mn mp me (0 : K) ΔF).2 rfl
  refine ⟨htrL, hpt0, hptL, ⟨⟨1, rfl, rfl⟩⟩, hHopf, ?_⟩
  refine ⟨!![0, 1; 1, 0], ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  · intro hEq
    have h00 : (!![(0 : R), 1; 1, 0] : Matrix (Fin 2) (Fin 2) R) 0 0 =
        (1 : Matrix (Fin 2) (Fin 2) R) 0 0 := congrArg (fun M => M 0 0) hEq
    simp at h00

/-- First generator `ρ_{(2,1)}(σ₁) = !![q, 0; 1, −q⁻¹]` of the two-dimensional `(2,1)` colour
irrep of `H₃(q)` over `[CommRing R]`. -/
def rho21S1 {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(q : R), 0; 1, -(((q⁻¹ : Rˣ) : R))]

/-- Second generator `ρ_{(2,1)}(σ₂) = !![−q⁻¹, 1; 0, q]` of the `(2,1)` colour irrep of `H₃(q)`. -/
def rho21S2 {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![-(((q⁻¹ : Rˣ) : R)), 1; 0, (q : R)]

/-- Half-twist Garside element `Δ₃ = σ₁ σ₂ σ₁` in the `(2,1)` colour irrep of `H₃(q)`. -/
def rho21Delta3 {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  rho21S1 q * rho21S2 q * rho21S1 q

/-- Pre-`τ` fundamental quark KMS ribbon weight `K_q = diag(q, q⁻¹)` on `Fin 2`. -/
def quarkRibbonK {R : Type*} [CommRing R] (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  Matrix.diagonal ![(q : R), ((q⁻¹ : Rˣ) : R)]

/-- Bundled witness structure for **Owner Target Theorem #5 (`PartialTauBoundaryWeightDrop`)**:
colour-singlet leptons (`χ_{(2,1)}(Δ₃) = 0`) factor through the unweighted post-`τ` module trace
(`K_lep = 1`, `f_lep X = X.trace` via `OpenStrandTraceUniqueness.tracial_eq_smul_trace`), whereas
confined quarks retain the non-tracial pre-`τ` ribbon KMS weight `K_q = diag(q, q⁻¹)`. -/
structure PartialTauBoundaryWeightDrop (R : Type*) [CommRing R] (β : Type*)
    [Fintype β] [DecidableEq β] (q : Rˣ) (f_lep : Matrix β β R →ₗ[R] R) : Prop where
  /-- Exact vanishing `χ_{(2,1)}(Δ₃) = 0` of the `(2,1)` colour character on the half-twist `Δ₃`. -/
  delta3_colour_trace_zero : (rho21Delta3 q).trace = 0
  /-- Post-`τ` traciality forces `K_lep = I`: `f_lep X = X.trace` for every boundary operator `X`. -/
  post_tau_unweighted_trace : ∀ X : Matrix β β R, f_lep X = X.trace ∧ f_lep X = (1 * X).trace
  /-- Every isometric boundary pair-creation channel preserves `Z_L = Z_Ω = 1` under `f_lep`. -/
  isometric_pair_unit_weight :
    ∀ (b₀ : β) (U_B : Matrix β β R), U_Bᵀ * U_B = 1 →
      f_lep (Matrix.single b₀ b₀ 1) = 1 ∧
      f_lep (U_B * Matrix.single b₀ b₀ 1 * U_Bᵀ) = 1
  /-- Confined quark ribbon weight `K_q = diag(q, q⁻¹)` is non-tracial whenever `q ≠ q⁻¹`, and
      drives the `q²` proton-to-neutron core KMS weight ratio. -/
  pre_tau_quark_ribbon_split :
    (((q : R) ≠ ((q⁻¹ : Rˣ) : R)) →
      ¬ ∀ A B : Matrix (Fin 2) (Fin 2) R,
        (quarkRibbonK q * (A * B)).trace = (quarkRibbonK q * (B * A)).trace) ∧
    kWeight q 2 3 = q ^ 2 * kWeight q 1 3

/-- **Owner Target Theorem #5 (`partial_tau_boundary_weight_drop`, `[CommRing R]`):**
1. On `(2,1)`, `ρ_{(2,1)}(σ₁)` and `ρ_{(2,1)}(σ₂)` satisfy the braid relation
   `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂ = !![0, −1; −1, 0]`, `Δ₃² = 1`, and **`χ_{(2,1)}(Δ₃) = 0`** identically.
2. Because colour-singlet leptons have zero `(2,1)` colour projection and factor through a post-`τ`
   tracial functional `f_lep` on `M_β(R)` normalized on a vacuum state (`f_lep E_{b₀ b₀} = 1`),
   `OpenStrandTraceUniqueness.tracial_eq_smul_trace` forces `f_lep X = X.trace` (`K_lep = I`),
   giving `Z_Ω = Z_L = 1` for every boundary isometry `U_B` (`U_Bᵀ U_B = 1`) while confined quarks
   retain `K_q = diag(q, q⁻¹)` (`kWeight q 2 3 = q² · kWeight q 1 3`), relocating the 2-bit
   post-hoc closure choice in `C9-F`. -/
theorem partial_tau_boundary_weight_drop {R : Type*} [CommRing R]
    {β : Type*} [Fintype β] [DecidableEq β]
    (q : Rˣ) (f_lep : Matrix β β R →ₗ[R] R)
    (hf_tr : ∀ A B : Matrix β β R, f_lep (A * B) = f_lep (B * A))
    (b₀ : β) (hb₀ : f_lep (Matrix.single b₀ b₀ 1) = 1) :
    (rho21S1 q * rho21S2 q * rho21S1 q = rho21S2 q * rho21S1 q * rho21S2 q ∧
      rho21Delta3 q = !![(0 : R), -1; -1, 0] ∧
      rho21Delta3 q * rho21Delta3 q = 1) ∧
    PartialTauBoundaryWeightDrop R β q f_lep := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  have hqi : (((q⁻¹ : Rˣ) : R)) * (q : R) = 1 := Units.inv_mul q
  have hAB : rho21S1 q * rho21S2 q = !![(-1 : R), (q : R); -(((q⁻¹ : Rˣ) : R)), 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [rho21S1, rho21S2, Matrix.mul_apply, Fin.sum_univ_two, hq, hqi]
  have hdel : rho21Delta3 q = !![(0 : R), -1; -1, 0] := by
    unfold rho21Delta3
    rw [hAB]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [rho21S1, Matrix.mul_apply, Fin.sum_univ_two, hq, hqi]
  have hbraid : rho21S1 q * rho21S2 q * rho21S1 q = rho21S2 q * rho21S1 q * rho21S2 q := by
    have hBA : rho21S2 q * rho21S1 q = !![(0 : R), -(((q⁻¹ : Rˣ) : R)); (q : R), -1] := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [rho21S1, rho21S2, Matrix.mul_apply, Fin.sum_univ_two, hq, hqi]
    have hrhs : rho21S2 q * rho21S1 q * rho21S2 q = !![(0 : R), -1; -1, 0] := by
      rw [hBA]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [rho21S2, Matrix.mul_apply, Fin.sum_univ_two, hq, hqi]
    exact hdel.trans hrhs.symm
  have hdel_sq : rho21Delta3 q * rho21Delta3 q = 1 := by
    rw [hdel]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  have htr0 : (rho21Delta3 q).trace = 0 := by
    rw [hdel]
    simp [Matrix.trace, Fin.sum_univ_two]
  have hf_eq : ∀ X : Matrix β β R, f_lep X = X.trace := by
    intro X
    rw [QOU.StandardModel.OpenStrandTraceUniqueness.tracial_eq_smul_trace f_lep hf_tr b₀ X,
      hb₀, one_mul]
  refine ⟨⟨hbraid, hdel, hdel_sq⟩, ⟨htr0, ?_, ?_, ?_⟩⟩
  · intro X
    exact ⟨hf_eq X, by rw [hf_eq X, Matrix.one_mul]⟩
  · intro b₁ U_B hUB
    have he1 : (Matrix.single b₁ b₁ (1 : R)).trace = 1 := by
      simp [Matrix.trace, Matrix.single]
    have htrU : (U_B * Matrix.single b₁ b₁ (1 : R) * U_Bᵀ).trace = 1 := by
      calc (U_B * Matrix.single b₁ b₁ (1 : R) * U_Bᵀ).trace
          = (U_Bᵀ * (U_B * Matrix.single b₁ b₁ (1 : R))).trace :=
            Matrix.trace_mul_comm (U_B * Matrix.single b₁ b₁ (1 : R)) U_Bᵀ
        _ = ((U_Bᵀ * U_B) * Matrix.single b₁ b₁ (1 : R)).trace := by rw [Matrix.mul_assoc]
        _ = (Matrix.single b₁ b₁ (1 : R)).trace := by rw [hUB, Matrix.one_mul]
        _ = 1 := he1
    exact ⟨(hf_eq _).trans he1, (hf_eq _).trans htrU⟩
  · refine ⟨?_, kWeight_p_eq_sq_mul_n q⟩
    intro hne htr_q
    have h01 :=
      QOU.StandardModel.OpenStrandTraceUniqueness.diag_twisted_tracial_forces_scalar
        ![(q : R), ((q⁻¹ : Rˣ) : R)] htr_q 0 1
    exact hne (by simpa using h01)

end StinespringBogoliubovResolution

/-! ## §3 Exact `[CommRing R]` Operator Conditions vs Non-Unitarity and `f_L(q) < 1` Obstructions -/

section ExactLeptonOperatorObstructions

/-- **Universal Trace-Reciprocity Obstruction to Metric Isometry (`[CommRing R]`):**
In any matrix ring over a commutative ring `R`, if `M` has right inverse `Minv` (`M * Minv = 1`)
and preserves an invertible bilinear form `G : (Matrix n n R)ˣ` (`Mᵀ * G * M = G`, fixing scalars),
then `Minv = G⁻¹ * Mᵀ * G` and consequently **`Minv.trace = M.trace`**. -/
theorem isometry_forces_trace_inv_eq_trace {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (M Minv : Matrix n n R) (G : (Matrix n n R)ˣ)
    (hM : M * Minv = 1)
    (hIso : Mᵀ * (G : Matrix n n R) * M = (G : Matrix n n R)) :
    Minv = ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ * (G : Matrix n n R) ∧
      Minv.trace = M.trace := by
  have hGl : ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * (G : Matrix n n R) = 1 := Units.inv_mul G
  have hGr : (G : Matrix n n R) * ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) = 1 := Units.mul_inv G
  have hEq : ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ * (G : Matrix n n R) = Minv := by
    calc ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ * (G : Matrix n n R)
        = ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ * (G : Matrix n n R) * (M * Minv) := by
          rw [hM, Matrix.mul_one]
      _ = ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * (Mᵀ * (G : Matrix n n R) * M) * Minv := by
          simp only [Matrix.mul_assoc]
      _ = (((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * (G : Matrix n n R)) * Minv := by
          rw [hIso]
      _ = Minv := by rw [hGl, Matrix.one_mul]
  refine ⟨hEq.symm, ?_⟩
  calc Minv.trace
      = (((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ * (G : Matrix n n R)).trace := by rw [hEq]
    _ = ((G : Matrix n n R) * (((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R) * Mᵀ)).trace :=
        Matrix.trace_mul_comm _ _
    _ = (((G : Matrix n n R) * ((G⁻¹ : (Matrix n n R)ˣ) : Matrix n n R)) * Mᵀ).trace := by
        rw [Matrix.mul_assoc]
    _ = Mᵀ.trace := by rw [hGr, Matrix.one_mul]
    _ = M.trace := Matrix.trace_transpose M

private theorem trace_fromBlocks_eq {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n]
    (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R) :
    (Matrix.fromBlocks A B C D).trace = A.trace + D.trace := by
  simp [Matrix.trace, Fintype.sum_sum_type]

/-- Direct-sum index `(1 ⊕ 4) ⊕ (4 ⊕ 6)` (`dim = 15`) of the `K^{⊗6} = q⁻²` lepton weight space `W_L`. -/
abbrev WL6Idx : Type := (Unit ⊕ Fin 4) ⊕ (Fin 4 ⊕ Fin 6)

/-- Cleared `u • σ₀⁻¹ = u • σ₀ − (u² − 1) • 1` on `downs = 3` (`Fin 4`). -/
def qAct4Down3S0Inv {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.of fun i j => match i.val, j.val with
  | 0, 0 => -(u ^ 2 - 1) | 0, 1 => u | 1, 0 => u
  | 2, 2 => 1 | 3, 3 => 1 | _, _ => 0

/-- Cleared `u • σ₂ = u • σ₂⁻¹ + (u² − 1) • 1` on `downs = 3` (`Fin 4`). -/
def qAct4Down3S2 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  Matrix.of fun i j => match i.val, j.val with
  | 0, 0 => u ^ 2 | 1, 1 => u ^ 2
  | 2, 3 => u | 3, 2 => u | 3, 3 => u ^ 2 - 1 | _, _ => 0

/-- Cleared `u • σ₀⁻¹ = u • σ₀ − (u² − 1) • 1` on `downs = 2` (`Fin 6`). -/
def qAct4Down2S0Inv {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  Matrix.of fun i j => match i.val, j.val with
  | 0, 0 => 1
  | 1, 1 => -(u ^ 2 - 1) | 1, 3 => u
  | 2, 2 => -(u ^ 2 - 1) | 2, 4 => u
  | 3, 1 => u | 4, 2 => u
  | 5, 5 => 1 | _, _ => 0

/-- Cleared `u • σ₂ = u • σ₂⁻¹ + (u² − 1) • 1` on `downs = 2` (`Fin 6`). -/
def qAct4Down2S2 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  Matrix.of fun i j => match i.val, j.val with
  | 0, 0 => u ^ 2
  | 1, 2 => u | 2, 1 => u | 2, 2 => u ^ 2 - 1
  | 3, 4 => u | 4, 3 => u | 4, 4 => u ^ 2 - 1
  | 5, 5 => u ^ 2 | _, _ => 0

/-- Cleared inverse active vertices `u² V₀⁻¹` and `u² V₁⁻¹` on `downs = 3` (`Fin 4`). -/
def q2V0InvDown3 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  qAct4Down3S1 u * qAct4Down3S0Inv u

/-- Cleared inverse active vertex `u² V₁⁻¹ = (u σ₂)(u σ₁⁻¹)` on `downs = 3` (`Fin 4`). -/
def q2V1InvDown3 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  qAct4Down3S2 u * qAct4Down3S1Inv u

/-- Cleared inverse active vertex `u² V₀⁻¹ = (u σ₁)(u σ₀⁻¹)` on `downs = 2` (`Fin 6`). -/
def q2V0InvDown2 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  qAct4Down2S1 u * qAct4Down2S0Inv u

/-- Cleared inverse active vertex `u² V₁⁻¹ = (u σ₂)(u σ₁⁻¹)` on `downs = 2` (`Fin 6`). -/
def q2V1InvDown2 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  qAct4Down2S2 u * qAct4Down2S1Inv u

/-- Cleared 3-vertex forward operator `u⁶ (V₀²V₁)` on `downs = 3` (`Fin 4`). -/
def q6W3 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  q2V0Down3 u * q2V0Down3 u * q2V1Down3 u

/-- Cleared 3-vertex inverse operator `u⁶ (V₁⁻¹V₀⁻²)` on `downs = 3` (`Fin 4`). -/
def q6W3Inv {R : Type*} [CommRing R] (u : R) : Matrix (Fin 4) (Fin 4) R :=
  q2V1InvDown3 u * q2V0InvDown3 u * q2V0InvDown3 u

/-- Cleared 3-vertex forward operator `u⁶ (V₀²V₁)` on `downs = 2` (`Fin 6`). -/
def q6W2 {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  q2V0Down2 u * q2V0Down2 u * q2V1Down2 u

/-- Cleared 3-vertex inverse operator `u⁶ (V₁⁻¹V₀⁻²)` on `downs = 2` (`Fin 6`). -/
def q6W2Inv {R : Type*} [CommRing R] (u : R) : Matrix (Fin 6) (Fin 6) R :=
  q2V1InvDown2 u * q2V0InvDown2 u * q2V0InvDown2 u

/-- Full `15 × 15` (`1 ⊕ 4^{⊕2} ⊕ 6`) `W_L` representation matrix of `V₀²V₁` over `[CommRing R]`. -/
def wl6MinMatrix {R : Type*} [CommRing R] (q : Rˣ) : Matrix WL6Idx WL6Idx R :=
  Matrix.fromBlocks
    (Matrix.fromBlocks (1 : Matrix Unit Unit R) 0 0 ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3 (q : R)))
    0 0
    (Matrix.fromBlocks ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3 (q : R)) 0 0
      ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W2 (q : R)))

/-- Full `15 × 15` (`1 ⊕ 4^{⊕2} ⊕ 6`) explicit inverse `(V₀²V₁)⁻¹` on `W_L` over `[CommRing R]`. -/
def wl6MinInvMatrix {R : Type*} [CommRing R] (q : Rˣ) : Matrix WL6Idx WL6Idx R :=
  Matrix.fromBlocks
    (Matrix.fromBlocks (1 : Matrix Unit Unit R) 0 0 ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3Inv (q : R)))
    0 0
    (Matrix.fromBlocks ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3Inv (q : R)) 0 0
      ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W2Inv (q : R)))

/-- Lean v4.35 port: `simp` no longer reduces `↑(3 : Fin 4)` inside the matrix `match`es. -/
private theorem fin4_val_three : ((3 : Fin 4) : ℕ) = 3 := rfl
private theorem fin6_val_three : ((3 : Fin 6) : ℕ) = 3 := rfl
private theorem fin6_val_four : ((4 : Fin 6) : ℕ) = 4 := rfl
private theorem fin6_val_five : ((5 : Fin 6) : ℕ) = 5 := rfl

private theorem diag_smul_one_apply {R : Type*} [CommRing R] {n : Type*} [DecidableEq n]
    (c : R) (i j : n) :
    (c • (1 : Matrix n n R)) i j = if i = j then c else 0 := by
  by_cases h : i = j <;> simp [h]

private theorem cleared_down3_s0_inv {R : Type*} [CommRing R] (u : R) :
    qAct4Down3S0 u * qAct4Down3S0Inv u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_four, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down3S0, qAct4Down3S0Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down3S0, qAct4Down3S0Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down3_s1_inv_left {R : Type*} [CommRing R] (u : R) :
    qAct4Down3S1Inv u * qAct4Down3S1 u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_four, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down3S1Inv, qAct4Down3S1, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down3S1Inv, qAct4Down3S1, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down3_s1_inv_right {R : Type*} [CommRing R] (u : R) :
    qAct4Down3S1 u * qAct4Down3S1Inv u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_four, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down3S1, qAct4Down3S1Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down3S1, qAct4Down3S1Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down3_s2_inv {R : Type*} [CommRing R] (u : R) :
    qAct4Down3S2Inv u * qAct4Down3S2 u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_four, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down3S2Inv, qAct4Down3S2, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down3S2Inv, qAct4Down3S2, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down2_s0_inv {R : Type*} [CommRing R] (u : R) :
    qAct4Down2S0 u * qAct4Down2S0Inv u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_six, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down2S0, qAct4Down2S0Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down2S0, qAct4Down2S0Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down2_s1_inv_left {R : Type*} [CommRing R] (u : R) :
    qAct4Down2S1Inv u * qAct4Down2S1 u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_six, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down2S1Inv, qAct4Down2S1, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down2S1Inv, qAct4Down2S1, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down2_s1_inv_right {R : Type*} [CommRing R] (u : R) :
    qAct4Down2S1 u * qAct4Down2S1Inv u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_six, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down2S1, qAct4Down2S1Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down2S1, qAct4Down2S1Inv, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_down2_s2_inv {R : Type*} [CommRing R] (u : R) :
    qAct4Down2S2Inv u * qAct4Down2S2 u = (u ^ 2) • 1 := by
  ext i j; rw [Matrix.mul_apply, Fin.sum_univ_six, diag_smul_one_apply]
  by_cases hij : i = j
  · subst hij; rw [if_pos rfl]
    fin_cases i <;> (simp only [qAct4Down2S2Inv, qAct4Down2S2, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring)
  · rw [if_neg hij]
    fin_cases i <;> fin_cases j <;>
      (first | exact absurd rfl hij |
        (simp only [qAct4Down2S2Inv, qAct4Down2S2, Matrix.of_apply, Fin.val_mk, Fin.val_zero, Fin.val_one, Fin.val_two, fin4_val_three, fin6_val_three, fin6_val_four, fin6_val_five]; ring))

private theorem cleared_vertex_mul_inv {R : Type*} [CommRing R] (u : R) :
    q2V0Down3 u * q2V0InvDown3 u = (u ^ 4) • 1 ∧
    q2V1Down3 u * q2V1InvDown3 u = (u ^ 4) • 1 ∧
    q2V0Down2 u * q2V0InvDown2 u = (u ^ 4) • 1 ∧
    q2V1Down2 u * q2V1InvDown2 u = (u ^ 4) • 1 := by
  have hs0_3 := cleared_down3_s0_inv u
  have hs1_3 := cleared_down3_s1_inv_left u
  have hs1_3' := cleared_down3_s1_inv_right u
  have hs2_3 := cleared_down3_s2_inv u
  have hs0_2 := cleared_down2_s0_inv u
  have hs1_2 := cleared_down2_s1_inv_left u
  have hs1_2' := cleared_down2_s1_inv_right u
  have hs2_2 := cleared_down2_s2_inv u
  have hpow : u ^ 2 * u ^ 2 = u ^ 4 := by ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold q2V0Down3 q2V0InvDown3
    calc (qAct4Down3S0 u * qAct4Down3S1Inv u) * (qAct4Down3S1 u * qAct4Down3S0Inv u)
        = qAct4Down3S0 u * (qAct4Down3S1Inv u * qAct4Down3S1 u) * qAct4Down3S0Inv u := by
          rw [Matrix.mul_assoc (qAct4Down3S0 u), ← Matrix.mul_assoc (qAct4Down3S1Inv u),
            ← Matrix.mul_assoc (qAct4Down3S0 u)]
      _ = (u ^ 2) • (qAct4Down3S0 u * qAct4Down3S0Inv u) := by
          rw [hs1_3, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = (u ^ 4) • 1 := by rw [hs0_3, smul_smul, hpow]
  · unfold q2V1Down3 q2V1InvDown3
    calc (qAct4Down3S1 u * qAct4Down3S2Inv u) * (qAct4Down3S2 u * qAct4Down3S1Inv u)
        = qAct4Down3S1 u * (qAct4Down3S2Inv u * qAct4Down3S2 u) * qAct4Down3S1Inv u := by
          rw [Matrix.mul_assoc (qAct4Down3S1 u), ← Matrix.mul_assoc (qAct4Down3S2Inv u),
            ← Matrix.mul_assoc (qAct4Down3S1 u)]
      _ = (u ^ 2) • (qAct4Down3S1 u * qAct4Down3S1Inv u) := by
          rw [hs2_3, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = (u ^ 4) • 1 := by rw [hs1_3', smul_smul, hpow]
  · unfold q2V0Down2 q2V0InvDown2
    calc (qAct4Down2S0 u * qAct4Down2S1Inv u) * (qAct4Down2S1 u * qAct4Down2S0Inv u)
        = qAct4Down2S0 u * (qAct4Down2S1Inv u * qAct4Down2S1 u) * qAct4Down2S0Inv u := by
          rw [Matrix.mul_assoc (qAct4Down2S0 u), ← Matrix.mul_assoc (qAct4Down2S1Inv u),
            ← Matrix.mul_assoc (qAct4Down2S0 u)]
      _ = (u ^ 2) • (qAct4Down2S0 u * qAct4Down2S0Inv u) := by
          rw [hs1_2, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = (u ^ 4) • 1 := by rw [hs0_2, smul_smul, hpow]
  · unfold q2V1Down2 q2V1InvDown2
    calc (qAct4Down2S1 u * qAct4Down2S2Inv u) * (qAct4Down2S2 u * qAct4Down2S1Inv u)
        = qAct4Down2S1 u * (qAct4Down2S2Inv u * qAct4Down2S2 u) * qAct4Down2S1Inv u := by
          rw [Matrix.mul_assoc (qAct4Down2S1 u), ← Matrix.mul_assoc (qAct4Down2S2Inv u),
            ← Matrix.mul_assoc (qAct4Down2S1 u)]
      _ = (u ^ 2) • (qAct4Down2S1 u * qAct4Down2S1Inv u) := by
          rw [hs2_2, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul]
      _ = (u ^ 4) • 1 := by rw [hs1_2', smul_smul, hpow]

/-- **Invertibility of `wl6MinMatrix q` over every `[CommRing R]` (`q : Rˣ`):**
`wl6MinMatrix q * wl6MinInvMatrix q = 1`. -/
theorem wl6MinMatrix_mul_inv {R : Type*} [CommRing R] (q : Rˣ) :
    wl6MinMatrix q * wl6MinInvMatrix q = 1 := by
  obtain ⟨hv0_3, hv1_3, hv0_2, hv1_2⟩ := cleared_vertex_mul_inv (q : R)
  have h12 : (((q⁻¹ : Rˣ) : R) ^ 6 * ((q⁻¹ : Rˣ) : R) ^ 6) * (q : R) ^ 12 = 1 := by
    have hinv12 : (((q⁻¹ : Rˣ) : R)) ^ 12 * (q : R) ^ 12 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    calc (((q⁻¹ : Rˣ) : R) ^ 6 * ((q⁻¹ : Rˣ) : R) ^ 6) * (q : R) ^ 12
        = (((q⁻¹ : Rˣ) : R)) ^ 12 * (q : R) ^ 12 := by ring
      _ = 1 := hinv12
  have hw3 : q6W3 (q : R) * q6W3Inv (q : R) = ((q : R) ^ 12) • 1 := by
    unfold q6W3 q6W3Inv
    calc (q2V0Down3 (q : R) * q2V0Down3 (q : R) * q2V1Down3 (q : R)) *
            (q2V1InvDown3 (q : R) * q2V0InvDown3 (q : R) * q2V0InvDown3 (q : R))
        = q2V0Down3 (q : R) * q2V0Down3 (q : R) *
            (q2V1Down3 (q : R) * q2V1InvDown3 (q : R)) *
            q2V0InvDown3 (q : R) * q2V0InvDown3 (q : R) := by simp only [Matrix.mul_assoc]
      _ = ((q : R) ^ 4) • (q2V0Down3 (q : R) *
            (q2V0Down3 (q : R) * q2V0InvDown3 (q : R)) * q2V0InvDown3 (q : R)) := by
          rw [hv1_3, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.smul_mul,
            Matrix.mul_assoc (q2V0Down3 (q : R)) (q2V0Down3 (q : R)) (q2V0InvDown3 (q : R))]
      _ = ((q : R) ^ 4) • (q2V0Down3 (q : R) * (((q : R) ^ 4) • 1) * q2V0InvDown3 (q : R)) := by
          congr 2; rw [hv0_3]
      _ = ((q : R) ^ 4 * (q : R) ^ 4) • (q2V0Down3 (q : R) * q2V0InvDown3 (q : R)) := by
          rw [Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, smul_smul]
      _ = ((q : R) ^ 12) • 1 := by
          rw [hv0_3, smul_smul]
          congr 1; ring
  have hw2 : q6W2 (q : R) * q6W2Inv (q : R) = ((q : R) ^ 12) • 1 := by
    unfold q6W2 q6W2Inv
    calc (q2V0Down2 (q : R) * q2V0Down2 (q : R) * q2V1Down2 (q : R)) *
            (q2V1InvDown2 (q : R) * q2V0InvDown2 (q : R) * q2V0InvDown2 (q : R))
        = q2V0Down2 (q : R) * q2V0Down2 (q : R) *
            (q2V1Down2 (q : R) * q2V1InvDown2 (q : R)) *
            q2V0InvDown2 (q : R) * q2V0InvDown2 (q : R) := by simp only [Matrix.mul_assoc]
      _ = ((q : R) ^ 4) • (q2V0Down2 (q : R) *
            (q2V0Down2 (q : R) * q2V0InvDown2 (q : R)) * q2V0InvDown2 (q : R)) := by
          rw [hv1_2, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.smul_mul,
            Matrix.mul_assoc (q2V0Down2 (q : R)) (q2V0Down2 (q : R)) (q2V0InvDown2 (q : R))]
      _ = ((q : R) ^ 4) • (q2V0Down2 (q : R) * (((q : R) ^ 4) • 1) * q2V0InvDown2 (q : R)) := by
          congr 2; rw [hv0_2]
      _ = ((q : R) ^ 4 * (q : R) ^ 4) • (q2V0Down2 (q : R) * q2V0InvDown2 (q : R)) := by
          rw [Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, smul_smul]
      _ = ((q : R) ^ 12) • 1 := by
          rw [hv0_2, smul_smul]
          congr 1; ring
  have hsm3 : ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3 (q : R)) *
      ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W3Inv (q : R)) = 1 := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hw3, smul_smul, h12, one_smul]
  have hsm2 : ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W2 (q : R)) *
      ((((q⁻¹ : Rˣ) : R) ^ 6) • q6W2Inv (q : R)) = 1 := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hw2, smul_smul, h12, one_smul]
  unfold wl6MinMatrix wl6MinInvMatrix
  simp [Matrix.fromBlocks_multiply, hsm3, hsm2, Matrix.fromBlocks_one]

/-- **Exact Forward, Inverse, and Chiral Reciprocity-Defect Traces on `W_L` (`[CommRing R]`):**
1. `(wl6MinMatrix q).trace = 3 * (q⁻¹)⁴ − 4 * (q − q⁻¹)²`,
2. `(wl6MinInvMatrix q).trace = 3 * q⁴ − 4 * (q − q⁻¹)²`,
3. `(wl6MinInvMatrix q).trace − (wl6MinMatrix q).trace = 3 * (q⁴ − (q⁻¹)⁴)`. -/
theorem wl6MinInvMatrix_trace_commRing {R : Type*} [CommRing R] (q : Rˣ) :
    (wl6MinMatrix q).trace =
      3 * (((q⁻¹ : Rˣ) : R)) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
    (wl6MinInvMatrix q).trace =
      3 * (q : R) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
    (wl6MinInvMatrix q).trace - (wl6MinMatrix q).trace =
      3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4) := by
  have htr_fwd : (wl6MinMatrix q).trace =
      trWL6MinWord q (fun u => q2V0Down3 u * q2V0Down3 u * q2V1Down3 u)
        (fun u => q2V0Down2 u * q2V0Down2 u * q2V1Down2 u) := by
    unfold wl6MinMatrix trWL6MinWord q6W3 q6W2
    simp only [trace_fromBlocks_eq, Matrix.trace_one, Fintype.card_unit, Nat.cast_one,
      Matrix.trace_smul, smul_eq_mul]
    have hq6 : (((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    linear_combination -hq6
  have hf := (six_strand_min_lepton_trace_commRing (R := R) q).1
  rw [htr_fwd] at *
  have htr3i : ∀ u : R, (q6W3Inv u).trace = u ^ 10 - u ^ 8 + 2 * u ^ 6 - u ^ 4 := by
    intro u
    have hv3 : (3 : Fin 4).val = 3 := rfl
    simp only [q6W3Inv, q2V0InvDown3, q2V1InvDown3, qAct4Down3S0Inv, qAct4Down3S2,
      qAct4Down3S1Inv, qAct4Down3S1, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
      Matrix.of_apply, Fin.sum_univ_four, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two,
      hv3, zero_mul, mul_zero, mul_one, zero_add, add_zero]
    ring
  have htr2i : ∀ u : R, (q6W2Inv u).trace = u ^ 10 - 2 * u ^ 8 + 3 * u ^ 6 - 2 * u ^ 4 := by
    intro u
    have hv3 : (3 : Fin 6).val = 3 := rfl
    have hv4 : (4 : Fin 6).val = 4 := rfl
    have hv5 : (5 : Fin 6).val = 5 := rfl
    simp only [q6W2Inv, q2V0InvDown2, q2V1InvDown2, qAct4Down2S0Inv, qAct4Down2S2,
      qAct4Down2S1Inv, qAct4Down2S1, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply,
      Matrix.of_apply, Fin.sum_univ_six, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two,
      hv3, hv4, hv5, zero_mul, mul_zero, mul_one, zero_add, add_zero]
    ring
  have hinv_eq : (wl6MinInvMatrix q).trace =
      3 * (q : R) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 := by
    unfold wl6MinInvMatrix
    simp only [trace_fromBlocks_eq, Matrix.trace_one, Fintype.card_unit, Nat.cast_one,
      Matrix.trace_smul, smul_eq_mul, htr3i, htr2i]
    have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
    have hq4 : (((q⁻¹ : Rˣ) : R)) ^ 4 * (q : R) ^ 4 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    have hq6 : (((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    have hrh : (q : R) ^ 2 - 1 = (q : R) * ((q : R) - (((q⁻¹ : Rˣ) : R))) := by
      rw [mul_sub, hq]; ring
    calc (1 + (((q⁻¹ : Rˣ) : R)) ^ 6 * ((q : R) ^ 10 - (q : R) ^ 8 + 2 * (q : R) ^ 6 - (q : R) ^ 4)) +
            ((((q⁻¹ : Rˣ) : R)) ^ 6 * ((q : R) ^ 10 - (q : R) ^ 8 + 2 * (q : R) ^ 6 - (q : R) ^ 4) +
              (((q⁻¹ : Rˣ) : R)) ^ 6 * ((q : R) ^ 10 - 2 * (q : R) ^ 8 + 3 * (q : R) ^ 6 - 2 * (q : R) ^ 4))
        = 1 + 3 * ((((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6) * (q : R) ^ 4 +
            7 * ((((q⁻¹ : Rˣ) : R)) ^ 6 * (q : R) ^ 6) -
            4 * ((((q⁻¹ : Rˣ) : R)) ^ 4 * (q : R) ^ 4) * (((q⁻¹ : Rˣ) : R)) ^ 2 *
              ((q : R) ^ 4 + 1) := by ring
      _ = 3 * (q : R) ^ 4 + 8 - 4 * (((q⁻¹ : Rˣ) : R)) ^ 2 * ((q : R) ^ 4 + 1) := by
          rw [hq6, hq4]; ring
      _ = 3 * (q : R) ^ 4 + 8 - 4 * ((((q⁻¹ : Rˣ) : R)) ^ 2 *
            ((q : R) ^ 2 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 + 2 * (q : R) ^ 2)) := by
          have hexp : (q : R) ^ 4 + 1 =
              (q : R) ^ 2 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 + 2 * (q : R) ^ 2 := by
            have : (q : R) ^ 2 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 = ((q : R) ^ 2 - 1) ^ 2 := by
              rw [hrh]; ring
            rw [this]; ring
          rw [hexp]; ring
      _ = 3 * (q : R) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 := by
          have hq2 : (((q⁻¹ : Rˣ) : R)) ^ 2 * (q : R) ^ 2 = 1 := by
            rw [← mul_pow, Units.inv_mul, one_pow]
          linear_combination -4 * (((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 + 2) * hq2
  refine ⟨hf, hinv_eq, ?_⟩
  rw [hf, hinv_eq]
  ring

/-- **No-Go Theorem for Raw Braid Metric Isometry on `W_L` (`[CommRing R]`):**
Whenever `3 * (q⁴ − (q⁻¹)⁴) ≠ 0`, **no** invertible `15 × 15` bilinear form
`G : (Matrix WL6Idx WL6Idx R)ˣ` (not even one mixing irreducible blocks) satisfies
`(wl6MinMatrix q)ᵀ * G * wl6MinMatrix q = G`. -/
theorem no_commRing_metric_isometry_wl6MinMatrix {R : Type*} [CommRing R] (q : Rˣ)
    (hq4 : 3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4) ≠ 0)
    (G : (Matrix WL6Idx WL6Idx R)ˣ) :
    (wl6MinMatrix q)ᵀ * (G : Matrix WL6Idx WL6Idx R) * wl6MinMatrix q ≠
      (G : Matrix WL6Idx WL6Idx R) := by
  intro hIso
  have htr := (isometry_forces_trace_inv_eq_trace (wl6MinMatrix q) (wl6MinInvMatrix q) G
    (wl6MinMatrix_mul_inv q) hIso).2
  have hdef := (wl6MinInvMatrix_trace_commRing q).2.2
  apply hq4
  rw [← hdef, htr, sub_self]

/-- **Strict Ordered-Ring Obstruction (`q > 1`):**
Over any strict ordered commutative ring `S` (including `ℚ` and `ℝ`), for every `q : Sˣ` with
`1 < (q : S)`, **no** invertible `15 × 15` metric `G` makes `wl6MinMatrix q` (`V₀²V₁`) isometric. -/
theorem no_ordered_metric_isometry_wl6MinMatrix
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : 1 < (q : S)) (G : (Matrix WL6Idx WL6Idx S)ˣ) :
    (wl6MinMatrix q)ᵀ * (G : Matrix WL6Idx WL6Idx S) * wl6MinMatrix q ≠
      (G : Matrix WL6Idx WL6Idx S) := by
  apply no_commRing_metric_isometry_wl6MinMatrix q _ G
  have hqpos : 0 < (q : S) := by linarith
  have hq : (q : S) * (((q⁻¹ : Sˣ) : S)) = 1 := Units.mul_inv q
  have hqipos : 0 < (((q⁻¹ : Sˣ) : S)) := by
    by_contra hle; push_neg at hle
    have : (q : S) * (((q⁻¹ : Sˣ) : S)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hqi_lt1 : (((q⁻¹ : Sˣ) : S)) < 1 := by nlinarith
  have hqi4 : (((q⁻¹ : Sˣ) : S)) ^ 4 < 1 := by
    calc (((q⁻¹ : Sˣ) : S)) ^ 4 < 1 ^ 4 := pow_lt_pow_left₀ hqi_lt1 hqipos.le (by omega)
      _ = 1 := one_pow 4
  have hq4 : (1 : S) < (q : S) ^ 4 := one_lt_pow₀ hq1 (by omega)
  have hpos : 0 < 3 * ((q : S) ^ 4 - (((q⁻¹ : Sˣ) : S)) ^ 4) := by linarith
  exact ne_of_gt hpos

/-- Mixed-weight `2 × 2` Jimbo `R`-block `B(h) = !![0, 1; 1, h]` (`h = q − q⁻¹`). -/
def jimboBlock {R : Type*} [CommRing R] (h : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, 1; 1, h]

/-- Cleared Lusztig–Jimbo skew-bar-Hermitian metric `J₂(h) = !![2, h; −h, 2]` (`J₂(−h)ᵀ = J₂(h)`). -/
def barJimboMetric {R : Type*} [CommRing R] (h : R) : Matrix (Fin 2) (Fin 2) R :=
  !![2, h; -h, 2]

/-- **Bar-Involutive (`q ↦ q⁻¹`, `h ↦ −h`) Unitarity vs Real-`q` Non-Unitarity (`[CommRing R]`):**
Under Kazhdan–Lusztig bar-conjugation `h ↦ −h` (which agrees with complex conjugation on `|q| = 1`,
not on real `q > 1`), `jimboBlock` preserves `barJimboMetric h` identically with determinant
`[2]_q² = (q + q⁻¹)²`. -/
theorem bar_jimbo_metric_identity_commRing {R : Type*} [CommRing R] (q : Rˣ) :
    let h : R := (q : R) - (((q⁻¹ : Rˣ) : R))
    (jimboBlock (-h))ᵀ * barJimboMetric h * jimboBlock h = barJimboMetric h ∧
      (barJimboMetric (-h))ᵀ = barJimboMetric h ∧
      (barJimboMetric h).det = ((q : R) + (((q⁻¹ : Rˣ) : R))) ^ 2 := by
  intro h
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      (simp [jimboBlock, barJimboMetric, Matrix.mul_apply, Fin.sum_univ_two]; try ring)
  · ext i j; fin_cases i <;> fin_cases j <;> simp [barJimboMetric]
  · simp only [barJimboMetric, Matrix.det_fin_two_of]
    dsimp [h]
    linear_combination -4 * hq

/-- **Exact `ℤ[q, q⁻¹]` Hilbert–Schmidt Gram Trace of `V₀²V₁` on `W_L` (`[CommRing R]`):**
At real `q`, Born/GNS normalization divides by the rational Gram trace:
1. `((wl6MinMatrix q)ᵀ * wl6MinMatrix q).trace = (q⁻¹)⁸ * (3 q¹⁴ − 2 q¹² + 2 q¹⁰ + 12 q⁸ − 7 q⁶ + 10 q⁴ − 6 q² + 3)`
   (`= 15` at `q = 1`),
2. on the single coordinate seed `Sum.inl (Sum.inr 3) : WL6Idx`, the exact Gram norm is
   `q⁴ − q² + 1`. -/
theorem wl6_hilbert_schmidt_gram_trace_commRing {R : Type*} [CommRing R] (q : Rˣ) :
    ((wl6MinMatrix q)ᵀ * wl6MinMatrix q).trace =
      (((q⁻¹ : Rˣ) : R)) ^ 8 *
        (3 * (q : R) ^ 14 - 2 * (q : R) ^ 12 + 2 * (q : R) ^ 10 + 12 * (q : R) ^ 8 -
          7 * (q : R) ^ 6 + 10 * (q : R) ^ 4 - 6 * (q : R) ^ 2 + 3) ∧
    ((wl6MinMatrix (1 : Rˣ))ᵀ * wl6MinMatrix (1 : Rˣ)).trace = 15 ∧
    ((wl6MinMatrix q)ᵀ * wl6MinMatrix q) (Sum.inl (Sum.inr 3)) (Sum.inl (Sum.inr 3)) =
      (q : R) ^ 4 - (q : R) ^ 2 + 1 := by
  have htr_hs3 : ∀ u : R, ((q6W3 u)ᵀ * q6W3 u).trace =
      u ^ 18 - u ^ 16 + u ^ 14 + 3 * u ^ 12 - 2 * u ^ 10 + 3 * u ^ 8 - 2 * u ^ 6 + u ^ 4 := by
    intro u
    have hv3 : (3 : Fin 4).val = 3 := rfl
    simp only [q6W3, q2V0Down3, q2V1Down3, qAct4Down3S0, qAct4Down3S1Inv, qAct4Down3S1,
      qAct4Down3S2Inv, Matrix.trace, Matrix.diag_apply, Matrix.transpose_apply, Matrix.mul_apply,
      Matrix.of_apply, Fin.sum_univ_four, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two,
      hv3, zero_mul, mul_zero, mul_one, zero_add, add_zero]
    ring
  have htr_hs2 : ∀ u : R, ((q6W2 u)ᵀ * q6W2 u).trace =
      u ^ 18 + 5 * u ^ 12 - 3 * u ^ 10 + 4 * u ^ 8 - 2 * u ^ 6 + u ^ 4 := by
    intro u
    have hv3 : (3 : Fin 6).val = 3 := rfl
    have hv4 : (4 : Fin 6).val = 4 := rfl
    have hv5 : (5 : Fin 6).val = 5 := rfl
    simp only [q6W2, q2V0Down2, q2V1Down2, qAct4Down2S0, qAct4Down2S1Inv, qAct4Down2S1,
      qAct4Down2S2Inv, Matrix.trace, Matrix.diag_apply, Matrix.transpose_apply, Matrix.mul_apply,
      Matrix.of_apply, Fin.sum_univ_six, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two,
      hv3, hv4, hv5, zero_mul, mul_zero, mul_one, zero_add, add_zero]
    ring
  have hhs : ∀ r : Rˣ, ((wl6MinMatrix r)ᵀ * wl6MinMatrix r).trace =
      (((r⁻¹ : Rˣ) : R)) ^ 8 *
        (3 * (r : R) ^ 14 - 2 * (r : R) ^ 12 + 2 * (r : R) ^ 10 + 12 * (r : R) ^ 8 -
          7 * (r : R) ^ 6 + 10 * (r : R) ^ 4 - 6 * (r : R) ^ 2 + 3) := by
    intro r
    unfold wl6MinMatrix
    simp only [Matrix.fromBlocks_transpose, Matrix.transpose_zero, Matrix.transpose_one,
      Matrix.transpose_smul, Matrix.fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul,
      smul_zero, add_zero, zero_add, Matrix.one_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      trace_fromBlocks_eq, Matrix.trace_one, Fintype.card_unit, Nat.cast_one,
      Matrix.trace_smul, smul_eq_mul, htr_hs3, htr_hs2]
    have hr4 : (((r⁻¹ : Rˣ) : R)) ^ 4 * (r : R) ^ 4 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    have hr12 : (((r⁻¹ : Rˣ) : R)) ^ 12 * (r : R) ^ 12 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    calc (1 + (((r⁻¹ : Rˣ) : R) ^ 6 * ((r⁻¹ : Rˣ) : R) ^ 6) *
              ((r : R) ^ 18 - (r : R) ^ 16 + (r : R) ^ 14 + 3 * (r : R) ^ 12 -
                2 * (r : R) ^ 10 + 3 * (r : R) ^ 8 - 2 * (r : R) ^ 6 + (r : R) ^ 4)) +
            ((((r⁻¹ : Rˣ) : R) ^ 6 * ((r⁻¹ : Rˣ) : R) ^ 6) *
              ((r : R) ^ 18 - (r : R) ^ 16 + (r : R) ^ 14 + 3 * (r : R) ^ 12 -
                2 * (r : R) ^ 10 + 3 * (r : R) ^ 8 - 2 * (r : R) ^ 6 + (r : R) ^ 4) +
            (((r⁻¹ : Rˣ) : R) ^ 6 * ((r⁻¹ : Rˣ) : R) ^ 6) *
              ((r : R) ^ 18 + 5 * (r : R) ^ 12 - 3 * (r : R) ^ 10 + 4 * (r : R) ^ 8 -
                2 * (r : R) ^ 6 + (r : R) ^ 4))
        = (1 - ((((r⁻¹ : Rˣ) : R)) ^ 12 * (r : R) ^ 12)) +
            (((r⁻¹ : Rˣ) : R)) ^ 8 * ((((r⁻¹ : Rˣ) : R)) ^ 4 * (r : R) ^ 4) *
              (3 * (r : R) ^ 14 - 2 * (r : R) ^ 12 + 2 * (r : R) ^ 10 + 12 * (r : R) ^ 8 -
                7 * (r : R) ^ 6 + 10 * (r : R) ^ 4 - 6 * (r : R) ^ 2 + 3) := by ring
      _ = (((r⁻¹ : Rˣ) : R)) ^ 8 *
            (3 * (r : R) ^ 14 - 2 * (r : R) ^ 12 + 2 * (r : R) ^ 10 + 12 * (r : R) ^ 8 -
              7 * (r : R) ^ 6 + 10 * (r : R) ^ 4 - 6 * (r : R) ^ 2 + 3) := by
          rw [hr12, hr4]; ring
  refine ⟨hhs q, ?_, ?_⟩
  · rw [hhs (1 : Rˣ), inv_one, Units.val_one]; ring
  · have he33 : ∀ u : R, ((q6W3 u)ᵀ * q6W3 u) 3 3 = u ^ 16 - u ^ 14 + u ^ 12 := by
      intro u
      have hv3 : (3 : Fin 4).val = 3 := rfl
      simp only [q6W3, q2V0Down3, q2V1Down3, qAct4Down3S0, qAct4Down3S1Inv, qAct4Down3S1,
        qAct4Down3S2Inv, Matrix.transpose_apply, Matrix.mul_apply, Matrix.of_apply,
        Fin.sum_univ_four, Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two, hv3,
        zero_mul, mul_zero, mul_one, zero_add, add_zero]
      ring
    unfold wl6MinMatrix
    simp only [Matrix.fromBlocks_transpose, Matrix.transpose_zero, Matrix.transpose_one,
      Matrix.transpose_smul, Matrix.fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul,
      smul_zero, add_zero, zero_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
      Matrix.fromBlocks_apply₁₁, Matrix.fromBlocks_apply₂₂, Matrix.smul_apply, smul_eq_mul, he33]
    have hq12 : (((q⁻¹ : Rˣ) : R)) ^ 12 * (q : R) ^ 12 = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    calc (((q⁻¹ : Rˣ) : R) ^ 6 * ((q⁻¹ : Rˣ) : R) ^ 6) *
            ((q : R) ^ 16 - (q : R) ^ 14 + (q : R) ^ 12)
        = ((((q⁻¹ : Rˣ) : R)) ^ 12 * (q : R) ^ 12) * ((q : R) ^ 4 - (q : R) ^ 2 + 1) := by ring
      _ = (q : R) ^ 4 - (q : R) ^ 2 + 1 := by rw [hq12, one_mul]

/-- **Un-Normalized Linear `f_L(q)` Obstruction (`onesided_linear_fL_reverses_kms_order`):**
If `Ω_init = 1₆` carries weight `1` while the created state `V₀²V₁` is weighted by the un-normalized
linear trace `f_L(q) = tr_{W_L}(V₀²V₁) / N₆(q)`, then for **every** `q > 1`:
`q² · tr_{W_L}(V₀²V₁) < 3 < 15 < 15 q²` and `15 < (q + q⁻¹)⁵ < (q + q⁻¹)⁶`,
so `q² · tr_{W_L}(V₀²V₁) < N₆(q)` across all four canonical normalizations `N₁..N₄`
(reversing the KMS ordering `Z_p f_L(q) < Z_n` and flipping the release sign negative). -/
theorem onesided_linear_fL_reverses_kms_order
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : 1 < (q : S)) :
    (q : S) ^ 2 * (wl6MinMatrix q).trace < 3 ∧
      (3 : S) < 15 ∧
      (15 : S) < 15 * (q : S) ^ 2 ∧
      (15 : S) < ((q : S) + (((q⁻¹ : Sˣ) : S))) ^ 5 ∧
      ((q : S) + (((q⁻¹ : Sˣ) : S))) ^ 5 < ((q : S) + (((q⁻¹ : Sˣ) : S))) ^ 6 := by
  obtain ⟨_, h3_15, h15_d5, hd5_d6⟩ := six_strand_min_lepton_trace_lt_three_and_norms q hq1
  rw [(wl6MinInvMatrix_trace_commRing q).1]
  have hqpos : 0 < (q : S) := by linarith
  have hq : (q : S) * (((q⁻¹ : Sˣ) : S)) = 1 := Units.mul_inv q
  have hq2 : (q : S) ^ 2 * (((q⁻¹ : Sˣ) : S)) ^ 4 = (((q⁻¹ : Sˣ) : S)) ^ 2 := by
    calc (q : S) ^ 2 * (((q⁻¹ : Sˣ) : S)) ^ 4
        = ((q : S) * (((q⁻¹ : Sˣ) : S))) ^ 2 * (((q⁻¹ : Sˣ) : S)) ^ 2 := by ring
      _ = (((q⁻¹ : Sˣ) : S)) ^ 2 := by rw [hq, one_pow, one_mul]
  have hqipos : 0 < (((q⁻¹ : Sˣ) : S)) := by
    by_contra hle; push_neg at hle
    have : (q : S) * (((q⁻¹ : Sˣ) : S)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hqi_lt1 : (((q⁻¹ : Sˣ) : S)) < 1 := by nlinarith
  have hqi2_lt1 : (((q⁻¹ : Sˣ) : S)) ^ 2 < 1 := by nlinarith
  have hdiff_pos : 0 < (q : S) - (((q⁻¹ : Sˣ) : S)) := by linarith
  have hpen_pos : 0 < 4 * (q : S) ^ 2 * ((q : S) - (((q⁻¹ : Sˣ) : S))) ^ 2 :=
    mul_pos (mul_pos (by norm_num) (sq_pos_of_pos hqpos)) (sq_pos_of_pos hdiff_pos)
  have hprod : (q : S) ^ 2 *
      (3 * (((q⁻¹ : Sˣ) : S)) ^ 4 - 4 * ((q : S) - (((q⁻¹ : Sˣ) : S))) ^ 2) =
      3 * (((q⁻¹ : Sˣ) : S)) ^ 2 - 4 * (q : S) ^ 2 * ((q : S) - (((q⁻¹ : Sˣ) : S))) ^ 2 := by
    linear_combination 3 * hq2
  have hq2_gt1 : (1 : S) < (q : S) ^ 2 := one_lt_pow₀ hq1 (by omega)
  exact ⟨by linarith, h3_15, by linarith, h15_d5, hd5_d6⟩

end ExactLeptonOperatorObstructions

/-! ## §4 `C9-Λ` Scale Comparison (`8G·m_e` vs `E₀`) and 1-Loop Schwinger Slot Discrimination -/

section VolumeScaleVsTowerAndSchwinger

/-- **Classical `q → 1` Isospin Restoration for `q`-Regular `Λ = V·m_e` vs `E₀` Pole Obstruction:**
Over any `[CommRing R]` (`[CommRing K]`):
1. For any `q`-regular KMS scale `Λ = V * me` (including `C9-Λ`: `V = Vol(𝓑₃) = 8G`), at `q = 1`
   both `2 * (V * me) * L 1 = 0` and the first-order jet `2 * (V * me) * (1 − 1) = 0` vanish,
   preserving `F_n(1) = F_p(1)` isospin degeneracy.
2. The brane-tower denominator clears identically as
   `q * (q − 1) * (1 − (1 − q⁻¹)²) = q⁻¹ * (q − 1) * (2q − 1)`.
3. By contrast, if `E0` satisfies the cleared order-zero scale equation `q * (q − 1) * E0 = me`
   (or `E0_tower` satisfies `(q − 1) * (2q − 1) * E0_tower = q * me`), then `(q − 1)` cancels
   against the first-order log jet `2 * E0 * (q − 1)` to give `q * (2 * E0 * (q − 1)) = 2 * me`
   (and `(2q − 1) * (2 * E0_tower * (q − 1)) = 2 * q * me`), evaluating at `q = 1` to the
   **non-vanishing classical residual `2 * me`**! -/
theorem c9_lambda_vs_e0_classical_limit_commRing {R K : Type*} [CommRing R] [CommRing K]
    (L : UnitLog R K) (V me : K) (q : Rˣ) (E0 E0_tower meR : R)
    (hE0 : (q : R) * ((q : R) - 1) * E0 = meR)
    (hEtow : ((q : R) - 1) * (2 * (q : R) - 1) * E0_tower = (q : R) * meR) :
    2 * (V * me) * L 1 = 0 ∧
    2 * (V * me) * ((1 : K) - 1) = 0 ∧
    (q : R) * ((q : R) - 1) * (1 - (1 - (((q⁻¹ : Rˣ) : R))) ^ 2) =
      (((q⁻¹ : Rˣ) : R)) * ((q : R) - 1) * (2 * (q : R) - 1) ∧
    (q : R) * (2 * E0 * ((q : R) - 1)) = 2 * meR ∧
    (2 * (q : R) - 1) * (2 * E0_tower * ((q : R) - 1)) = 2 * (q : R) * meR := by
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  refine ⟨by rw [L.map_one, mul_zero], by ring, ?_,
    by linear_combination 2 * hE0, by linear_combination 2 * hEtow⟩
  linear_combination ((((q⁻¹ : Rˣ) : R)) - (q : R) * (((q⁻¹ : Rˣ) : R))) * hq

/-- Three-pair (`k = 0, 1, 2`) rational lower bound on `Vol(𝓑₃) = 8G` from Leibniz's alternating
series `G = ∑_{k≥0} (−1)^k / (2k + 1)²`. -/
def borromeanLeibnizLo3 : ℚ :=
  8 * ((1 - 1 / 9) + (1 / 25 - 1 / 49) + (1 / 81 - 1 / 121))

/-- Three-pair (`k = 0, 1, 2`) rational upper bound `borromeanLeibnizLo3 + 8 / 13²` on `Vol(𝓑₃) = 8G`. -/
def borromeanLeibnizHi3 : ℚ :=
  borromeanLeibnizLo3 + 8 / 169

/-- **Certified Rational Hierarchy of Corpus Scales on the Proton-Pin Window (`ℚ`):**
For every `q ∈ [11099/10000, 11100/10000]` (bracketing `q₀^{(p)} ≈ 1.10997858...`):
`1 < borromeanLeibnizLo3 < borromeanLeibnizHi3 < 1 / (q (q − 1)) < q / ((q − 1)(2q − 1))`,
certifying `m_e < 8G·m_e < E₀^{(0)} < E₀^{tower}` with zero floating-point or transcendental API. -/
theorem c9_lambda_scale_hierarchy_rat (q : ℚ)
    (hq_lo : 11099 / 10000 ≤ q) (hq_hi : q ≤ 11100 / 10000) :
    (1 : ℚ) < borromeanLeibnizLo3 ∧
    borromeanLeibnizLo3 < borromeanLeibnizHi3 ∧
    borromeanLeibnizHi3 < 1 / (q * (q - 1)) ∧
    1 / (q * (q - 1)) < q / ((q - 1) * (2 * q - 1)) := by
  unfold borromeanLeibnizHi3 borromeanLeibnizLo3
  have hq_pos : (0 : ℚ) < q := by linarith
  have hqm1_pos : (0 : ℚ) < q - 1 := by linarith
  have h2qm1_pos : (0 : ℚ) < 2 * q - 1 := by linarith
  have hqqm1_pos : (0 : ℚ) < q * (q - 1) := mul_pos hq_pos hqm1_pos
  have hqqm1_le : q * (q - 1) ≤ (11100 / 10000) * (1100 / 10000) := by nlinarith
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · rw [lt_div_iff₀ hqqm1_pos]
    have hhi_val :
        (8 * ((1 - 1 / 9) + (1 / 25 - 1 / 49) + (1 / 81 - 1 / 121)) + 8 / 169 : ℚ) *
          ((11100 / 10000) * (1100 / 10000)) < 1 := by norm_num
    have hhi_pos :
        (0 : ℚ) < 8 * ((1 - 1 / 9) + (1 / 25 - 1 / 49) + (1 / 81 - 1 / 121)) + 8 / 169 := by
      norm_num
    nlinarith
  · have hden2_pos : (0 : ℚ) < (q - 1) * (2 * q - 1) := mul_pos hqm1_pos h2qm1_pos
    rw [div_lt_div_iff₀ hqqm1_pos hden2_pos]
    nlinarith

/-- **Algebraic Slot Discrimination for the 1-Loop Schwinger Anomaly `a = α/(2π)` (`[CommRing K]`):**
Given a bare KMS core release `ΔF` and `CAL-1` electron rest mass `me`:
1. Dressing the **KMS modular scale** `Λ ↦ Λ(1 + a)` shifts the release to `ΔF * (1 + a) = ΔF + a * ΔF`.
2. Dressing an **unrenormalized internal Hopf creation cost** vs asymptotic `me` gives `ΔF + a * me`,
   which differs from modular-scale dressing by `(ΔF * (1 + a)) − (ΔF + a * me) = a * (ΔF − me)`.
3. Dressing the **asymptotic electron mass** `me ↦ me * (1 + a)` inside `mn − mp − me * (1 + a)`
   while `mn − mp = me + ΔF` gives `ΔF − a * me` (**opposite sign** to modular-scale dressing). -/
theorem schwinger_slot_discrimination_commRing {K : Type*} [CommRing K]
    (mn mp me ΔF a : K) (hH : mn - mp = me + ΔF) :
    ΔF * (1 + a) - ΔF = a * ΔF ∧
    ΔF * (1 + a) - (ΔF + a * me) = a * (ΔF - me) ∧
    (mn - (mp + me * (1 + a))) - ΔF = -(a * me) := by
  refine ⟨by ring, by ring, ?_⟩
  linear_combination hH

/-- **Ordered Sign Corollary (`a > 0`, `0 < me < ΔF`):**
For `0 < a` and `0 < me < ΔF`, modular-scale dressing strictly increases `ΔF` (`> ΔF + a * me > ΔF`),
whereas asymptotic electron-mass dressing strictly decreases `Q_β` (`ΔF − a * me < ΔF`). -/
theorem schwinger_slot_ordering
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (me ΔF a : S) (ha : 0 < a) (hme : 0 < me) (hΔ : me < ΔF) :
    ΔF - a * me < ΔF ∧ ΔF < ΔF + a * me ∧ ΔF + a * me < ΔF * (1 + a) := by
  have hame : 0 < a * me := mul_pos ha hme
  have hdiff : 0 < a * (ΔF - me) := mul_pos ha (sub_pos.mpr hΔ)
  exact ⟨by linarith, by linarith, by linarith⟩

-- `schwinger_vs_hecke_sinh_sandwich_rat` (a q₀-window sandwich with a measured a_e) is retired to
-- the Recycle Bin: fsh-guts/deprecated/lean-q0-window-2026-12-07 (bin commit 771c48bcf); owner card 2026-12-07.

end VolumeScaleVsTowerAndSchwinger

/-! ## §5 `C9-Λ` Gaussian `ℚ(i)` Commensurability vs Eisenstein `ℚ(√−3)` Disjointness -/

section GaussianVsEisensteinRegulatorBridge

/-- Fundamental discriminant `−4` of the Gaussian quadratic field `ℚ(i) = ℚ[X]/(X² + 1)`,
governing both the square `ℤ[i]` cusps of `S³ \ 𝓑₃` and the square Hopf base torus `ℂ / ℤ[i]`. -/
def gaussianFieldDiscriminant : ℤ := -4

/-- Fundamental discriminant `−3` of the Eisenstein quadratic field `ℚ(√−3) = ℚ[X]/(X² + X + 1)`,
governing the hexagonal `ℤ[ω]` cusp of `S³ \ 4₁` and the regular ideal tetrahedron `V_tet`. -/
def eisensteinFieldDiscriminant : ℤ := -3

/-- Fundamental lattice basis `!![1, 0; 0, 1]` of the square Gaussian torus `ℂ / ℤ[i]` over `R`. -/
def gaussianSquareTorusBasis (R : Type*) [CommRing R] : Matrix (Fin 2) (Fin 2) R :=
  !![1, 0; 0, 1]

/-- Multiplication `(x₁ + i y₁)(x₂ + i y₂) = (x₁ x₂ − y₁ y₂) + i (x₁ y₂ + y₁ x₂)` in `R[i] ≅ R × R`. -/
def gaussianPairMul {R : Type*} [CommRing R] (u v : R × R) : R × R :=
  (u.1 * v.1 - u.2 * v.2, u.1 * v.2 + u.2 * v.1)

/-- **Gaussian `ℚ(i)` Commensurability of `S³ \ 𝓑₃` and the Square Hopf Base Torus (`[CommRing R]`):**
Over every `[CommRing R]`:
1. The square lattice basis of `ℂ / ℤ[i]` has unit covolume determinant `det !![1, 0; 0, 1] = 1`,
   matching the unit square meridian–longitude cusp torus of each component of `𝓑₃`.
2. Two ideal regular octahedra, each decomposed into `4` right-angled ideal tetrahedra of shape
   `i ∈ ℤ[i]`, contribute `2 * (4 * d2_i) = 8 * d2_i` (`8 D₂(i) = 8 L(2, χ₋₄) = 8G`).
3. In `R[i]` (`i = (0, 1)`), `i² = (−1, 0)` and `(1 − i)(1 + i) = (2, 0)`, clearing all three
   dihedral cross-ratio shapes `(i, (1 + i)/2, 1 + i)` of the octahedral tetrahedron inside `ℚ(i)`. -/
theorem gaussian_torus_and_octahedral_commensurability_commRing {R : Type*} [CommRing R]
    (d2_i : R) :
    (gaussianSquareTorusBasis R).det = 1 ∧
    2 * (4 * d2_i) = 8 * d2_i ∧
    gaussianPairMul ((0 : R), (1 : R)) ((0 : R), (1 : R)) = (-1, 0) ∧
    gaussianPairMul ((1 : R), (-1 : R)) ((1 : R), (1 : R)) = (2, 0) := by
  refine ⟨?_, by ring, ?_, ?_⟩
  · simp [gaussianSquareTorusBasis, Matrix.det_fin_two]
  · exact Prod.ext (by simp [gaussianPairMul]) (by simp [gaussianPairMul])
  · exact Prod.ext (by simp [gaussianPairMul]; ring) (by simp [gaussianPairMul])

private lemma nat_sq_ne_three_mul_sq : ∀ b a : ℕ, 0 < b → a ^ 2 ≠ 3 * b ^ 2 := by
  intro b
  induction b using Nat.strong_induction_on with
  | h b ih =>
    intro a hb hsq
    have ha : a = 3 * (a / 3) + a % 3 := (Nat.div_add_mod a 3).symm
    have hexp : (3 * (a / 3) + a % 3) ^ 2 =
        3 * (3 * (a / 3) ^ 2 + 2 * (a / 3) * (a % 3)) + (a % 3) ^ 2 := by ring
    have hmod0 : a % 3 = 0 := by
      rcases (by omega : a % 3 = 0 ∨ a % 3 = 1 ∨ a % 3 = 2) with hr | hr | hr
      · exact hr
      · rw [ha, hexp, hr] at hsq; omega
      · rw [ha, hexp, hr] at hsq; omega
    set k : ℕ := a / 3
    have hak : a = 3 * k := by omega
    rw [hak] at hsq
    have h9 : (3 * k) ^ 2 = 9 * k ^ 2 := by ring
    rw [h9] at hsq
    have hbsq : b ^ 2 = 3 * k ^ 2 := by omega
    by_cases hk0 : k = 0
    · rw [hk0] at hbsq; simp at hbsq; omega
    · have hkpos : 0 < k := Nat.pos_of_ne_zero hk0
      have hkb : k < b := by nlinarith
      exact ih k hkb b hkpos hbsq

/-- No rational number `q : ℚ` satisfies `q ^ 2 = 3` (`√3 ∉ ℚ`, proved in pure `ℕ`/`ℤ`/`ℚ`). -/
theorem rat_sq_ne_three (q : ℚ) : q ^ 2 ≠ 3 := by
  intro hq
  have hd_pos : 0 < q.den := q.pos
  have hd_ne : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hd_pos)
  have hnum_div : (q.num : ℚ) / (q.den : ℚ) = q := Rat.num_div_den q
  have hclear_q : (q.num : ℚ) ^ 2 = 3 * (q.den : ℚ) ^ 2 := by
    have h1 : ((q.num : ℚ) / (q.den : ℚ)) ^ 2 = 3 := by rw [hnum_div]; exact hq
    rw [div_pow, div_eq_iff (pow_ne_zero 2 hd_ne)] at h1
    exact h1
  have hclear_z : q.num ^ 2 = 3 * (q.den : ℤ) ^ 2 := by exact_mod_cast hclear_q
  have habs_z : (q.num.natAbs : ℤ) ^ 2 = q.num ^ 2 := Int.natAbs_sq q.num
  have hclear_n : q.num.natAbs ^ 2 = 3 * q.den ^ 2 := by
    have hz : (q.num.natAbs : ℤ) ^ 2 = 3 * (q.den : ℤ) ^ 2 := habs_z.trans hclear_z
    exact_mod_cast hz
  exact nat_sq_ne_three_mul_sq q.den q.num.natAbs hd_pos hclear_n

/-- **Quadratic Disjointness of Gaussian `ℚ(i)` and Eisenstein `ℚ(√−3)` Regulator Fields (`ℚ`):**
1. The fundamental discriminants `−3` (`ℚ(√−3)`) and `−4` (`ℚ(i)`) lie in distinct rational
   square classes: `∀ r : ℚ, −3 ≠ (−4) * r ^ 2`.
2. No element `x + i y ∈ ℚ(i)` (`(x, y) : ℚ × ℚ`) satisfies `(x + i y)² = −3`.
3. No element `x + i y ∈ ℚ(i)` satisfies the cyclotomic / regular-ideal-tetrahedron polynomial
   `z² + z + 1 = 0`, explaining algebraically why the Eisenstein Bloch–Wigner volume
   `V_tet = D₂(e^{iπ/3}) ∈ 𝓑(ℚ(√−3))` cannot arise from `ℚ(i)` cusp / Hopf data. -/
theorem gaussian_eisenstein_quadratic_disjoint_rat :
    (∀ r : ℚ, (eisensteinFieldDiscriminant : ℚ) ≠ (gaussianFieldDiscriminant : ℚ) * r ^ 2) ∧
    (∀ x y : ℚ, gaussianPairMul (x, y) (x, y) ≠ (-3, 0)) ∧
    (∀ x y : ℚ, ¬ ((x ^ 2 - y ^ 2) + x + 1 = 0 ∧ (2 * x * y) + y = 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r hr
    unfold eisensteinFieldDiscriminant gaussianFieldDiscriminant at hr
    push_cast at hr
    have h2r : (2 * r) ^ 2 = 3 := by linear_combination hr
    exact rat_sq_ne_three (2 * r) h2r
  · intro x y hmul
    have h1 : x ^ 2 - y ^ 2 = -3 := by
      have := congrArg Prod.fst hmul
      simp only [gaussianPairMul] at this
      linear_combination this
    have h2 : 2 * x * y = 0 := by
      have := congrArg Prod.snd hmul
      simp only [gaussianPairMul] at this
      linear_combination this
    have hxy : x = 0 ∨ y = 0 := by
      have hprod : x * y = 0 := by linarith
      exact mul_eq_zero.mp hprod
    rcases hxy with rfl | rfl
    · have hy2 : y ^ 2 = 3 := by linarith
      exact rat_sq_ne_three y hy2
    · nlinarith
  · intro x y ⟨hre, him⟩
    have hy_fac : y * (2 * x + 1) = 0 := by linear_combination him
    rcases mul_eq_zero.mp hy_fac with rfl | hx
    · have hpos : (2 * x + 1) ^ 2 + 3 = 4 * (x ^ 2 + x + 1) := by ring
      nlinarith
    · have hxval : x = -1 / 2 := by linarith
      rw [hxval] at hre
      have hy3 : (2 * y) ^ 2 = 3 := by linear_combination -4 * hre
      exact rat_sq_ne_three (2 * y) hy3

/-- Half-step Weyl difference `2 sinh(τ/2) = u − u⁻¹` on `u : Rˣ` (`u² = q`). -/
def weylSinhHalf {R : Type*} [CommRing R] (u : Rˣ) : R :=
  (u : R) - ((u⁻¹ : Rˣ) : R)

/-- Denominator `m · (u^m − u^{-m})` of the `m`-th Weyl-balanced `G_q^sinh` harmonic mode. -/
def weylModeDen {R : Type*} [CommRing R] (u : Rˣ) (m : ℕ) : R :=
  (m : R) * ((u : R) ^ m - (((u⁻¹ : Rˣ) : R)) ^ m)

/-- **Weyl-Balanced `q ↔ q⁻¹` Bar-Evenness of `G_q^sinh` vs Unshifted `PExp` Asymmetry (`[CommRing R]`):**
1. Under the bar involution `u ↦ u⁻¹` (`q ↦ q⁻¹`), both `weylSinhHalf u` and `weylModeDen u m`
   are strictly bar-odd (`weylSinhHalf u⁻¹ = −weylSinhHalf u` and `weylModeDen u⁻¹ m = −weylModeDen u m`),
   so their cleared ratio is **identically bar-even** for every `m : ℕ`:
   `weylSinhHalf u⁻¹ * weylModeDen u m = weylSinhHalf u * weylModeDen u⁻¹ m`
   (eliminating the `O(ln q)` linear drift without any circular `I_9` factor).
2. By contrast, for unshifted asymmetric `PExp` (`(q − 1) / (1 − q^{-m})`), at `m = 1` over any
   strict ordered commutative ring `S` with `1 < q`, the cross-multiplied bar-asymmetry defect
   `((q − 1) * (1 − q)) − ((q⁻¹ − 1) * (1 − q⁻¹))` is strictly negative (`−(q − q⁻¹)(q + q⁻¹ − 2) < 0`),
   forcing a non-zero `O(ln q)` error (`+7.34%` at `q₀`, refuted). -/
theorem weyl_balanced_gq_sinh_bar_even_commRing
    {R S : Type*} [CommRing R] [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (u : Rˣ) (m : ℕ) (q : Sˣ) (hq1 : 1 < (q : S)) :
    weylSinhHalf u⁻¹ = -weylSinhHalf u ∧
    weylModeDen u⁻¹ m = -weylModeDen u m ∧
    weylSinhHalf u⁻¹ * weylModeDen u m = weylSinhHalf u * weylModeDen u⁻¹ m ∧
    ((q : S) - 1) * (1 - (q : S)) ≠ (((q⁻¹ : Sˣ) : S) - 1) * (1 - (((q⁻¹ : Sˣ) : S))) := by
  have hsinh : weylSinhHalf u⁻¹ = -weylSinhHalf u := by
    simp [weylSinhHalf]
  have hden : weylModeDen u⁻¹ m = -weylModeDen u m := by
    simp [weylModeDen]; ring
  refine ⟨hsinh, hden, by rw [hsinh, hden]; ring, ?_⟩
  intro hEq
  have hqpos : (0 : S) < (q : S) := by linarith
  have hqinv : (q : S) * (((q⁻¹ : Sˣ) : S)) = 1 := Units.mul_inv q
  have hqipos : (0 : S) < (((q⁻¹ : Sˣ) : S)) := by
    by_contra hle; push_neg at hle
    have : (q : S) * (((q⁻¹ : Sˣ) : S)) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqpos.le hle
    linarith
  have hqi_lt1 : (((q⁻¹ : Sˣ) : S)) < 1 := by nlinarith
  have hsq1 : (0 : S) < ((q : S) - 1) ^ 2 := sq_pos_of_pos (by linarith)
  have hsq2 : (0 : S) < (1 - (((q⁻¹ : Sˣ) : S))) ^ 2 := sq_pos_of_pos (by linarith)
  have hdiff : ((q : S) - 1) ^ 2 * (1 - (((q⁻¹ : Sˣ) : S))) = 0 := by
    have h0 : ((q : S) - 1) ^ 2 = (1 - (((q⁻¹ : Sˣ) : S))) ^ 2 := by linear_combination -hEq
    have h1 : 1 - (((q⁻¹ : Sˣ) : S)) = (((q⁻¹ : Sˣ) : S)) * ((q : S) - 1) := by
      linear_combination -hqinv
    have h2 : (1 - (((q⁻¹ : Sˣ) : S))) ^ 2 = (((q⁻¹ : Sˣ) : S)) ^ 2 * ((q : S) - 1) ^ 2 := by
      rw [h1]; ring
    have h3 : ((q : S) - 1) ^ 2 * (1 - (((q⁻¹ : Sˣ) : S)) ^ 2) = 0 := by
      linear_combination h0 + h2
    have hpos_sum : (0 : S) < 1 + (((q⁻¹ : Sˣ) : S)) := by linarith
    have hfac : ((q : S) - 1) ^ 2 * (1 - (((q⁻¹ : Sˣ) : S))) * (1 + (((q⁻¹ : Sˣ) : S))) = 0 := by
      linear_combination h3
    rcases mul_eq_zero.mp hfac with hz | hsum0
    · exact hz
    · exfalso; linarith
  have hpos_prod : (0 : S) < ((q : S) - 1) ^ 2 * (1 - (((q⁻¹ : Sˣ) : S))) :=
    mul_pos hsq1 (by linarith)
  linarith

/-- **Self-assuming placeholder, not a conditional hypothesis.** Its only field is the scale
`Λ = 8 * G_q^sinh * me` itself, and `Gq_sinh` is a free variable with no Lean definition, so the class
constrains nothing and fails `§3b-cond` item 5 (red team, issue #11257; owner card 2026-12-04). No
theorem takes it as a hypothesis. The restated carrier, with the bar-invariance premise and the
monomial normaliser form as fields and the scale as a theorem, is
`QOU.Nuclear.WeylBalancedReleaseParity.WeylBalancedHermitianScale` (`scale_eq_of_hermitian`).
The scale `8G·m_e` itself was selected among corpus scales, so the scorecard row that uses it is
labelled Selected. Kept, not deleted, so existing references resolve. -/
class WeylBalancedFiniteQDilogScale {K : Type*} [CommRing K] (Λ Gq_sinh me : K) : Prop where
  scale_eq : Λ = 8 * Gq_sinh * me

end GaussianVsEisensteinRegulatorBridge

/-! ## §6 Fifteen-Strand `³H → ³He + e⁻ + ν̄ₑ` Mirror-Doublet Charge-Symmetry Cancellation -/

section FifteenStrandTritiumMirrorBridge

/-- Full ungrounded `3 × 3` Kirchhoff–Tellegen nodal conductance Laplacian on the `K₃` three-nucleon
triangle with pairwise edge conductances `(g01, g02, g12)`. -/
def k3FullLaplacian {R : Type*} [CommRing R] (g01 g02 g12 : R) : Matrix (Fin 3) (Fin 3) R :=
  !![g01 + g02, -g01, -g02;
     -g01, g01 + g12, -g12;
     -g02, -g12, g02 + g12]

/-- Reduced `2 × 2` Kirchhoff–Tellegen Laplacian cofactor on `K₃` (grounding vertex `2`), whose
determinant sums the three spanning trees of `K₃`. -/
def k3ReducedLaplacian {R : Type*} [CommRing R] (g01 g02 g12 : R) : Matrix (Fin 2) (Fin 2) R :=
  !![g01 + g02, -g01;
     -g01, g01 + g12]

/-- Strong + Tellegen reduced `K₃` Laplacian of tritium `³H(nnp)` (`1` `nn` bond + `2` `np` bonds). -/
def tritiumK3Laplacian {R : Type*} [CommRing R] (χnn χnp : R) : Matrix (Fin 2) (Fin 2) R :=
  k3ReducedLaplacian χnn χnp χnp

/-- Strong + Tellegen reduced `K₃` Laplacian of helium-3 `³He(ppn)` (`1` `pp` bond + `2` `np` bonds). -/
def helium3K3Laplacian {R : Type*} [CommRing R] (χpp χnp : R) : Matrix (Fin 2) (Fin 2) R :=
  k3ReducedLaplacian χpp χnp χnp

/-- Fifteen-strand rest mass `2 m_n + m_p − B(³H)` of tritium `³H(nnp)`. -/
def tritiumMass {K : Type*} [CommRing K] (mn mp B_H3 : K) : K :=
  2 * mn + mp - B_H3

/-- Fifteen-strand rest mass `m_n + 2 m_p − B(³He)` of helium-3 `³He(ppn)`. -/
def helium3Mass {K : Type*} [CommRing K] (mn mp B_He3 : K) : K :=
  mn + 2 * mp - B_He3

/-- Kinematic `β⁻` endpoint `Q_{β⁻}(³H) = M(³H) − M(³He) − m_e` of `³H → ³He + e⁻ + ν̄ₑ`. -/
def qValueTritium {K : Type*} [CommRing K] (mn mp me B_H3 B_He3 : K) : K :=
  tritiumMass mn mp B_H3 - (helium3Mass mn mp B_He3 + me)

/-- **Kirchhoff–Tellegen `K₃` Spanning-Tree Determinant and Zero-Mode Gauge Identity (`[CommRing R]`):**
On any triangle network `K₃`:
1. `(k3ReducedLaplacian g01 g02 g12).det = g01 * g02 + g01 * g12 + g02 * g12` (the elementary
   symmetric sum over all three spanning trees of `K₃`).
2. `(k3FullLaplacian g01 g02 g12).det = 0` (global potential-shift zero mode of Tellegen's theorem). -/
theorem k3ReducedLaplacian_det_and_full_det_zero {R : Type*} [CommRing R] (g01 g02 g12 : R) :
    (k3ReducedLaplacian g01 g02 g12).det = g01 * g02 + g01 * g12 + g02 * g12 ∧
    (k3FullLaplacian g01 g02 g12).det = 0 := by
  refine ⟨?_, ?_⟩
  · simp [k3ReducedLaplacian, Matrix.det_fin_two]
    ring
  · simp [k3FullLaplacian, Matrix.det_fin_three]
    ring

/-- **Mirror-Doublet `K₃` Strong + Tellegen Charge-Symmetry Cancellation (`[CommRing R]`):**
Under strong charge symmetry `χpp = χnn`:
1. The reduced `K₃` Kirchhoff–Tellegen matrices of `³H(nnp)` and `³He(ppn)` are identical;
2. Both spanning-tree determinants equal `χnp * (2 * χnn + χnp)`;
3. Every strong + Tellegen binding functional `F(L_red, g₀₁ g₀₂ g₁₂)` (including `UnitLog` of the
   Kirchhoff determinant plus any 3-body Tellegen triangle invariant) satisfies
   `ΔB_{strong+Tellegen}(³He − ³H) = 0` identically over `[CommRing R]`. -/
theorem mirror_doublet_k3_strong_tellegen_eq {R K : Type*} [CommRing R] [CommRing K]
    (χnn χpp χnp : R) (hcs : χpp = χnn)
    (F : Matrix (Fin 2) (Fin 2) R → R → K) :
    helium3K3Laplacian χpp χnp = tritiumK3Laplacian χnn χnp ∧
    (tritiumK3Laplacian χnn χnp).det = χnp * (2 * χnn + χnp) ∧
    (helium3K3Laplacian χpp χnp).det = (tritiumK3Laplacian χnn χnp).det ∧
    F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) -
      F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) = 0 := by
  subst hcs
  refine ⟨rfl, ?_, rfl, sub_self _⟩
  unfold tritiumK3Laplacian
  rw [(k3ReducedLaplacian_det_and_full_det_zero _ _ _).1]
  ring

/-- **Fifteen-Strand `³H → ³He + e⁻ + ν̄ₑ` Reduction to Nine-Strand `Q_{β⁻}(n) − ΔE_Coul` (`[CommRing K]`):**
Over any `[CommRing R]` and `[CommRing K]`:
1. Separating total binding into strong + Tellegen and Coulomb parts (`B = B_strong − E_Coul`),
   `Q_{β⁻}(³H) = Q_{β⁻}(n) + (B_strong(³He) − B_strong(³H)) − (E_Coul(³He) − E_Coul(³H))`.
2. When `B_strong` arises from any charge-symmetric `K₃` Kirchhoff–Tellegen functional (`χpp = χnn`),
   `ΔB_{strong+Tellegen} = 0` cancels identically, leaving
   `Q_{β⁻}(³H) = Q_{β⁻}(n) − (E_Coul(³He) − E_Coul(³H))`.
3. Combining with the nine-strand Stinespring + `C9-F` + `C9-H` release `Q_{β⁻}(n) = 2 Λ L(q)` gives
   `Q_{β⁻}(³H) = 2 * Λ * L q − (E_Coul_He3 − E_Coul_H3)`. -/
theorem fifteen_strand_tritium_qbeta_reduction {R K : Type*} [CommRing R] [CommRing K]
    (L : UnitLog R K) (mn mp me Λ E_Coul_H3 E_Coul_He3 : K) (q : Rˣ)
    (χnn χpp χnp : R) (hcs : χpp = χnn)
    (F : Matrix (Fin 2) (Fin 2) R → R → K)
    (hq9 : qValue mn mp me = 2 * Λ * L q) :
    let B_strong_H3 := F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp)
    let B_strong_He3 := F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp)
    let B_H3 := B_strong_H3 - E_Coul_H3
    let B_He3 := B_strong_He3 - E_Coul_He3
    qValueTritium mn mp me B_H3 B_He3 =
        qValue mn mp me - (E_Coul_He3 - E_Coul_H3) ∧
      qValueTritium mn mp me B_H3 B_He3 =
        2 * Λ * L q - (E_Coul_He3 - E_Coul_H3) := by
  dsimp only
  have hstrong :
      F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) -
        F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) = 0 :=
    (mirror_doublet_k3_strong_tellegen_eq χnn χpp χnp hcs F).2.2.2
  have hred :
      qValueTritium mn mp me
        (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
        (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
      qValue mn mp me - (E_Coul_He3 - E_Coul_H3) := by
    unfold qValueTritium tritiumMass helium3Mass qValue
    linear_combination hstrong
  exact ⟨hred, hred.trans (by rw [hq9])⟩

/-- **Interval arithmetic for the fifteen-strand tritium endpoint.** If the nine-strand release
lies in `[a, b]` and the mirror Coulomb displacement in `[c, d]`, then
`Q_{β⁻}(³H) = Q₉ − ΔE_Coul ∈ [a − d, b − c]`, and it is positive when `d < a`. The bounds are free:
no measured value enters the statement (the AME mirror split and the measured `Q_{β⁻}(³H)` are
comparison columns in the scorecard, not inputs here; red team, issue #11257). The earlier
statement with the AME literals and the `norm_num` bracket theorem on `0.78156 / 0.76375 / 0.01859`
are kept in the Recycle Bin: branch `cat/cat-harness/fsh-guts`, folder
`retired-decls/2026-12-04-np-qbeta-redteam/`. -/
theorem tritium_qbeta_classical_coulomb_rat (Q9 dE a b c d : ℚ)
    (hQ_lo : a ≤ Q9) (hQ_hi : Q9 ≤ b) (hC_lo : c ≤ dE) (hC_hi : dE ≤ d) :
    a - d ≤ Q9 - dE ∧ Q9 - dE ≤ b - c ∧ (d < a → (0 : ℚ) < Q9 - dE) := by
  exact ⟨by linarith, by linarith, fun h => by linarith⟩

/-- **Conjecture: strong charge symmetry on the `K₃` triangle** (`§3b-cond`, no instance). The
strong bond conductances of the three-nucleon triangle are charge symmetric, `χpp = χnn`.
Owner card 2026-12-04 (16:41Z), *"Restate as χpp = χnn, re-score"*: this replaces the class
`TritiumMirrorCoulombClosure` (`dE = E_C(³He) − E_C(³H)`), which held by naming `dE`
(`BetaDecayConjectureAudit`). With it, `fifteen_strand_tritium_qbeta_reduction` gives
`Q_β(³H) = Q_β(n) − ΔE_C`; the endpoint identity `Q_β(³H) = Q_β(n) − (B(³H) − B(³He))` is
kinematic (`BetaDecayConjectureAudit.qValueTritium_eq_kinematic`). The literature puts
charge-symmetry breaking at about 10 % of the ³He–³H binding difference (Okamoto–Nolen–Schiffer). -/
class StrongChargeSymmetryK3 {R : Type*} [CommRing R] (χnn χpp : R) : Prop where
  charge_symmetric : χpp = χnn

/-- **Under `StrongChargeSymmetryK3`, the tritium endpoint is the neutron release minus the Coulomb
difference.** -/
theorem tritium_qbeta_of_charge_symmetry {R K : Type*} [CommRing R] [CommRing K]
    (L : UnitLog R K) (mn mp me Λ E_Coul_H3 E_Coul_He3 : K) (q : Rˣ)
    (χnn χpp χnp : R) [hcs : StrongChargeSymmetryK3 χnn χpp]
    (F : Matrix (Fin 2) (Fin 2) R → R → K)
    (hq9 : qValue mn mp me = 2 * Λ * L q) :
    qValueTritium mn mp me (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
        (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
      2 * Λ * L q - (E_Coul_He3 - E_Coul_H3) :=
  (fifteen_strand_tritium_qbeta_reduction L mn mp me Λ E_Coul_H3 E_Coul_He3 q χnn χpp χnp
    hcs.charge_symmetric F hq9).2

/-- **Master Package (`nine_strand_conditional_discharge_package`, `[CommRing R]`):**
Combines in a single verified statement:
1. Neutral pair KMS charge cancellation (`kmsChargeWeight q (1 + (−1)) = 1` and `kWeight q 3 6 = 1`,
   reducing `C9-F` to the lepton grading choice),
2. Topological separation (`1₆` = `6` unlinked unknots vs `V₀²V₁` = `4` components with `2·lk = +2`)
   and TQFT boundary partial-trace invariance (`tr_B(K_A ⊗ U_B ρ₀ U_Bᵀ) = K_A`, instantiating
   `LeptonClosure 1 1` and restating the assumed `NineStrandHopfQuantum`),
The `Q_β` conclusion is conditional on the balance instance (`C9-H` with `E_Ω = 0`) and on the
grading in `hΔ` (`C9-F`); nothing here discharges either (2026-12-03).
3. `ℚ(i)` Gaussian commensurability (`det = 1`, `8 D₂(i) = 8G`) vs `ℚ(√−3)` quadratic disjointness
   and Weyl-balanced `q ↔ q⁻¹` bar-evenness of `G_q^sinh` (`0` circular `I_9`), and
4. Fifteen-strand `K₃` mirror-doublet charge-symmetry cancellation
   `Q_{β⁻}(³H) = 2 Λ L(q) − (E_Coul(³He) − E_Coul(³H))`. -/
theorem nine_strand_conditional_discharge_package
    {α β R K : Type*} [Fintype β] [DecidableEq β]
    [CommRing R] [Nontrivial R] [CommRing K]
    (L : UnitLog R K) (Λ mn mp me ΔF E_Coul_H3 E_Coul_He3 : K) (q u κ tc : Rˣ)
    [NineStrandEnergyBalance mn mp me (0 : K) ΔF]
    (hΔ : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * kWeight q 3 6 * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) * κ))
    (K_A : Matrix α α R) (ρ₀ U_B : Matrix β β R) (hρ₀ : ρ₀.trace = 1) (hUB : U_Bᵀ * U_B = 1)
    (χnn χpp χnp : R) (hcs : χpp = χnn) (F : Matrix (Fin 2) (Fin 2) R → R → K) :
    (kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) = 1 ∧ kWeight q 3 6 = 1 ∧
      NineStrandSaddleFactorises L Λ q ΔF) ∧
    (numComponents (wordPerm 6 vacuumWord6) = 6 ∧
      numComponents (wordPerm 6 leptonWordV0SqV1) = 4 ∧
      twiceSetLinking 6 leptonWordV0SqV1 hopfCompA hopfCompB = 2) ∧
    ((U_B * ρ₀ * U_Bᵀ).trace = 1 ∧
      partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A (U_B * ρ₀ * U_Bᵀ)) = K_A ∧
      LeptonClosure (1 : Rˣ) (1 : Rˣ) ∧
      NineStrandHopfQuantum mn mp me ΔF) ∧
    ((gaussianSquareTorusBasis R).det = 1 ∧
      weylSinhHalf u⁻¹ * weylModeDen u 1 = weylSinhHalf u * weylModeDen u⁻¹ 1 ∧
      ∀ r : ℚ, (eisensteinFieldDiscriminant : ℚ) ≠ (gaussianFieldDiscriminant : ℚ) * r ^ 2) ∧
    (qValue mn mp me = 2 * Λ * L q ∧
      qValueTritium mn mp me
        (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
        (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
      2 * Λ * L q - (E_Coul_He3 - E_Coul_H3)) := by
  obtain ⟨_, hpair, hk36, hFact, _⟩ := neutral_lepton_pair_kms_weight_eq_one L Λ ΔF q κ tc hΔ
  obtain ⟨_, _, hvac6, hhopf4, _, hlk2, _⟩ := vacuum6_vs_hopf_closure_distinct
  obtain ⟨htrL, _, hptL, hClos, hHopf, _⟩ :=
    bflp_torus_cut_partial_trace_commRing K_A ρ₀ U_B hρ₀ hUB mn mp me ΔF
  have hQ9 : qValue mn mp me = 2 * Λ * L q :=
    @qbeta_eq_release R K _ _ L Λ q mn mp me ΔF hFact hHopf
  have hTri :=
    (fifteen_strand_tritium_qbeta_reduction L mn mp me Λ E_Coul_H3 E_Coul_He3 q χnn χpp χnp hcs F hQ9).2
  have hDet : (gaussianSquareTorusBasis R).det = 1 :=
    (gaussian_torus_and_octahedral_commensurability_commRing (0 : R)).1
  have hBar : weylSinhHalf u⁻¹ * weylModeDen u 1 = weylSinhHalf u * weylModeDen u⁻¹ 1 := by
    simp [weylSinhHalf, weylModeDen]; ring
  exact ⟨⟨hpair, hk36, hFact⟩, ⟨hvac6, hhopf4, hlk2⟩, ⟨htrL, hptL, hClos, hHopf⟩,
    ⟨hDet, hBar, gaussian_eisenstein_quadratic_disjoint_rat.1⟩, ⟨hQ9, hTri⟩⟩

/-- **Full package for `prop:nine-strand-conditional-discharge`.** Extends
`nine_strand_conditional_discharge_package` with the remaining assertions proved in this module:
1. the `(2,1)` half-twist `Δ₃`, its square, the braid relation, `χ_{(2,1)}(Δ₃) = 0`, post-`τ`
   unweighted trace and non-tracial `K_q` (`partial_tau_boundary_weight_drop`); multiplicativity of
   `χ_q` and `ΔF = 2 Λ L(q)` (`neutral_lepton_pair_kms_weight_eq_one`);
2. zero linking of `1₆`, `1₆ ≠ V₀²V₁` (`vacuum6_vs_hopf_closure_distinct`); `tr_B(K_A ⊗ ρ₀) = K_A`
   and a non-identity isometry (`bflp_torus_cut_partial_trace_commRing`); the Stinespring
   whitening criterion and Born normalisation (`stinespring_seed_whitening_iff`,
   `densityBornNormalized_trace_eq`); closure-invariant rest energy and the conditional
   `Q_β = 2 Λ L(q)` (`ClosureInvariantRestEnergy.restEnergy_sixUnknots_eq_zero`,
   `stinespring_resolves_r1_vs_hopf`);
3. invertibility, traces, metric obstructions, the bar-Jimbo metric, the Hilbert–Schmidt Gram
   trace and the ordered trace chain (`wl6MinMatrix_mul_inv`, `wl6MinInvMatrix_trace_commRing`,
   `no_commRing_metric_isometry_wl6MinMatrix`, `no_ordered_metric_isometry_wl6MinMatrix`,
   `bar_jimbo_metric_identity_commRing`, `wl6_hilbert_schmidt_gram_trace_commRing`,
   `onesided_linear_fL_reverses_kms_order`);
4. the full Gaussian/Eisenstein and Weyl-balanced statements
   (`gaussian_torus_and_octahedral_commensurability_commRing`,
   `gaussian_eisenstein_quadratic_disjoint_rat`, `weyl_balanced_gq_sinh_bar_even_commRing`);
5. the symbolic classical-limit separation (`c9_lambda_vs_e0_classical_limit_commRing`);
6. the Schwinger slot identities and ordering (`schwinger_slot_discrimination_commRing`,
   `schwinger_slot_ordering`);
7. the `K₃` determinants, mirror-doublet cancellation and the first tritium reduction
   (`k3ReducedLaplacian_det_and_full_det_zero`, `mirror_doublet_k3_strong_tellegen_eq`,
   `fifteen_strand_tritium_qbeta_reduction`). -/
theorem nine_strand_conditional_discharge_full_package.{u}
    {α β R K : Type u} [Fintype β] [DecidableEq β]
    [CommRing R] [Nontrivial R] [CommRing K]
    (L : UnitLog R K) (Λ mn mp me ΔF E_Coul_H3 E_Coul_He3 : K) (q u κ tc : Rˣ)
    [NineStrandEnergyBalance mn mp me (0 : K) ΔF]
    (hΔ : ΔF = kmsEnergy L Λ ((kWeight q 1 3 * tc) * kWeight q 3 6 * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) * κ))
    (K_A : Matrix α α R) (ρ₀ U_B : Matrix β β R) (hρ₀ : ρ₀.trace = 1) (hUB : U_Bᵀ * U_B = 1)
    (χnn χpp χnp : R) (hcs : χpp = χnn) (F : Matrix (Fin 2) (Fin 2) R → R → K) :
    -- the existing package
    ((kmsChargeWeight q ((1 : ℤ) + (-1 : ℤ)) = 1 ∧ kWeight q 3 6 = 1 ∧
      NineStrandSaddleFactorises L Λ q ΔF) ∧
    (numComponents (wordPerm 6 vacuumWord6) = 6 ∧
      numComponents (wordPerm 6 leptonWordV0SqV1) = 4 ∧
      twiceSetLinking 6 leptonWordV0SqV1 hopfCompA hopfCompB = 2) ∧
    ((U_B * ρ₀ * U_Bᵀ).trace = 1 ∧
      partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A (U_B * ρ₀ * U_Bᵀ)) = K_A ∧
      LeptonClosure (1 : Rˣ) (1 : Rˣ) ∧
      NineStrandHopfQuantum mn mp me ΔF) ∧
    ((gaussianSquareTorusBasis R).det = 1 ∧
      weylSinhHalf u⁻¹ * weylModeDen u 1 = weylSinhHalf u * weylModeDen u⁻¹ 1 ∧
      ∀ r : ℚ, (eisensteinFieldDiscriminant : ℚ) ≠ (gaussianFieldDiscriminant : ℚ) * r ^ 2) ∧
    (qValue mn mp me = 2 * Λ * L q ∧
      qValueTritium mn mp me
        (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
        (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
      2 * Λ * L q - (E_Coul_He3 - E_Coul_H3))) ∧
    -- item 1
    ((∀ (f_lep : Matrix β β R →ₗ[R] R),
        (∀ A B : Matrix β β R, f_lep (A * B) = f_lep (B * A)) →
        ∀ b₀ : β, f_lep (Matrix.single b₀ b₀ 1) = 1 →
        (rho21S1 q * rho21S2 q * rho21S1 q = rho21S2 q * rho21S1 q * rho21S2 q ∧
          rho21Delta3 q = !![(0 : R), -1; -1, 0] ∧
          rho21Delta3 q * rho21Delta3 q = 1) ∧
        PartialTauBoundaryWeightDrop R β q f_lep) ∧
      (∀ a b : ℤ, kmsChargeWeight q (a + b) = kmsChargeWeight q a * kmsChargeWeight q b) ∧
      ΔF = 2 * Λ * L q) ∧
    -- item 2
    (twiceSetLinking 6 vacuumWord6 hopfCompA hopfCompB = 0 ∧
      wordPerm 6 vacuumWord6 ≠ wordPerm 6 leptonWordV0SqV1 ∧
      partialTraceBoundary (Matrix.kroneckerMap (· * ·) K_A ρ₀) = K_A ∧
      (∃ W : Matrix (Fin 2) (Fin 2) R, Wᵀ * W = 1 ∧ W ≠ 1) ∧
      (∀ {α' β' : Type u} [Fintype α'] [Fintype β'] [DecidableEq α'] [DecidableEq β']
          (WL : Matrix β' β' R) (S0 : Matrix (α' × β') α' R),
        (liftLepton (α := α') WL * S0)ᵀ * (liftLepton (α := α') WL * S0) = 1 ↔
          S0ᵀ * liftLepton (α := α') (WLᵀ * WL) * S0 = 1) ∧
      (∀ {α' β' : Type u} [Fintype α'] [Fintype β'] [DecidableEq α'] [DecidableEq β']
          (ρ : Matrix α' α' R) (WL P0 : Matrix β' β' R) (invN : R),
        invN * (WLᵀ * WL * P0).trace = 1 →
        (invN • (WL * P0 * WLᵀ)).trace = 1 ∧
          ρ.trace * (invN • (WL * P0 * WLᵀ)).trace = ρ.trace) ∧
      (∀ {Cl : Type u} (E : ClosureInvariantRestEnergy Cl K), E.restEnergy E.sixUnknots = 0) ∧
      (∀ {Cl : Type u} (E : ClosureInvariantRestEnergy Cl K) (L_cl : Cl) (ΔF' : K),
        E.restEnergy L_cl = me →
        NineStrandEnergyBalance mn mp me (E.restEnergy E.sixUnknots) ΔF' →
        ΔF' = kmsEnergy L Λ ((kWeight q 1 3 * tc) * (1 : Rˣ) * κ) -
          kmsEnergy L Λ ((kWeight q 2 3 * tc) * (1 : Rˣ) * κ) →
        (E.restEnergy E.sixUnknots = 0 ∧ (me ≠ 0 → E.sixUnknots ≠ L_cl)) ∧
        NineStrandHopfQuantum mn mp me ΔF' ∧
        NineStrandSaddleFactorises L Λ q ΔF' ∧
        ΔF' = 2 * Λ * L q ∧
        qValue mn mp me = 2 * Λ * L q)) ∧
    -- item 3
    (wl6MinMatrix q * wl6MinInvMatrix q = 1 ∧
      ((wl6MinMatrix q).trace =
          3 * (((q⁻¹ : Rˣ) : R)) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
        (wl6MinInvMatrix q).trace =
          3 * (q : R) ^ 4 - 4 * ((q : R) - (((q⁻¹ : Rˣ) : R))) ^ 2 ∧
        (wl6MinInvMatrix q).trace - (wl6MinMatrix q).trace =
          3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4)) ∧
      (3 * ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R)) ^ 4) ≠ 0 →
        ∀ G : (Matrix WL6Idx WL6Idx R)ˣ,
          (wl6MinMatrix q)ᵀ * (G : Matrix WL6Idx WL6Idx R) * wl6MinMatrix q ≠
            (G : Matrix WL6Idx WL6Idx R)) ∧
      (∀ {S : Type u} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
          (p : Sˣ), 1 < (p : S) → ∀ G : (Matrix WL6Idx WL6Idx S)ˣ,
          (wl6MinMatrix p)ᵀ * (G : Matrix WL6Idx WL6Idx S) * wl6MinMatrix p ≠
            (G : Matrix WL6Idx WL6Idx S)) ∧
      ((jimboBlock (-((q : R) - (((q⁻¹ : Rˣ) : R)))))ᵀ * barJimboMetric ((q : R) - (((q⁻¹ : Rˣ) : R))) * jimboBlock ((q : R) - (((q⁻¹ : Rˣ) : R))) =
          barJimboMetric ((q : R) - (((q⁻¹ : Rˣ) : R))) ∧
        (barJimboMetric (-((q : R) - (((q⁻¹ : Rˣ) : R)))))ᵀ = barJimboMetric ((q : R) - (((q⁻¹ : Rˣ) : R))) ∧
        (barJimboMetric ((q : R) - (((q⁻¹ : Rˣ) : R)))).det = ((q : R) + (((q⁻¹ : Rˣ) : R))) ^ 2) ∧
      (((wl6MinMatrix q)ᵀ * wl6MinMatrix q).trace =
          (((q⁻¹ : Rˣ) : R)) ^ 8 *
            (3 * (q : R) ^ 14 - 2 * (q : R) ^ 12 + 2 * (q : R) ^ 10 + 12 * (q : R) ^ 8 -
              7 * (q : R) ^ 6 + 10 * (q : R) ^ 4 - 6 * (q : R) ^ 2 + 3) ∧
        ((wl6MinMatrix (1 : Rˣ))ᵀ * wl6MinMatrix (1 : Rˣ)).trace = 15 ∧
        ((wl6MinMatrix q)ᵀ * wl6MinMatrix q) (Sum.inl (Sum.inr 3)) (Sum.inl (Sum.inr 3)) =
          (q : R) ^ 4 - (q : R) ^ 2 + 1) ∧
      (∀ {S : Type u} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
          (p : Sˣ), 1 < (p : S) →
          (p : S) ^ 2 * (wl6MinMatrix p).trace < 3 ∧
            (3 : S) < 15 ∧
            (15 : S) < 15 * (p : S) ^ 2 ∧
            (15 : S) < ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 5 ∧
            ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 5 < ((p : S) + (((p⁻¹ : Sˣ) : S))) ^ 6)) ∧
    -- item 4
    ((∀ d2_i : R,
        (gaussianSquareTorusBasis R).det = 1 ∧
        2 * (4 * d2_i) = 8 * d2_i ∧
        gaussianPairMul ((0 : R), (1 : R)) ((0 : R), (1 : R)) = (-1, 0) ∧
        gaussianPairMul ((1 : R), (-1 : R)) ((1 : R), (1 : R)) = (2, 0)) ∧
      ((∀ r : ℚ, (eisensteinFieldDiscriminant : ℚ) ≠ (gaussianFieldDiscriminant : ℚ) * r ^ 2) ∧
        (∀ x y : ℚ, gaussianPairMul (x, y) (x, y) ≠ (-3, 0)) ∧
        (∀ x y : ℚ, ¬ ((x ^ 2 - y ^ 2) + x + 1 = 0 ∧ (2 * x * y) + y = 0))) ∧
      (∀ {S : Type u} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
          (m : ℕ) (p : Sˣ), 1 < (p : S) →
          weylSinhHalf u⁻¹ = -weylSinhHalf u ∧
          weylModeDen u⁻¹ m = -weylModeDen u m ∧
          weylSinhHalf u⁻¹ * weylModeDen u m = weylSinhHalf u * weylModeDen u⁻¹ m ∧
          ((p : S) - 1) * (1 - (p : S)) ≠ (((p⁻¹ : Sˣ) : S) - 1) * (1 - (((p⁻¹ : Sˣ) : S))))) ∧
    -- item 5 (symbolic part)
    (∀ (V : K) (E0 E0_tower meR : R),
      (q : R) * ((q : R) - 1) * E0 = meR →
      ((q : R) - 1) * (2 * (q : R) - 1) * E0_tower = (q : R) * meR →
      2 * (V * me) * L 1 = 0 ∧
      2 * (V * me) * ((1 : K) - 1) = 0 ∧
      (q : R) * ((q : R) - 1) * (1 - (1 - (((q⁻¹ : Rˣ) : R))) ^ 2) =
        (((q⁻¹ : Rˣ) : R)) * ((q : R) - 1) * (2 * (q : R) - 1) ∧
      (q : R) * (2 * E0 * ((q : R) - 1)) = 2 * meR ∧
      (2 * (q : R) - 1) * (2 * E0_tower * ((q : R) - 1)) = 2 * (q : R) * meR) ∧
    -- item 6
    ((∀ a : K, mn - mp = me + ΔF →
        ΔF * (1 + a) - ΔF = a * ΔF ∧
        ΔF * (1 + a) - (ΔF + a * me) = a * (ΔF - me) ∧
        (mn - (mp + me * (1 + a))) - ΔF = -(a * me)) ∧
      (∀ {S : Type u} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
          (me' ΔF' a : S), 0 < a → 0 < me' → me' < ΔF' →
          ΔF' - a * me' < ΔF' ∧ ΔF' < ΔF' + a * me' ∧ ΔF' + a * me' < ΔF' * (1 + a))) ∧
    -- item 7
    ((∀ g01 g02 g12 : R,
        (k3ReducedLaplacian g01 g02 g12).det = g01 * g02 + g01 * g12 + g02 * g12 ∧
        (k3FullLaplacian g01 g02 g12).det = 0) ∧
      (helium3K3Laplacian χpp χnp = tritiumK3Laplacian χnn χnp ∧
        (tritiumK3Laplacian χnn χnp).det = χnp * (2 * χnn + χnp) ∧
        (helium3K3Laplacian χpp χnp).det = (tritiumK3Laplacian χnn χnp).det ∧
        F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) -
          F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) = 0) ∧
      qValueTritium mn mp me
          (F (tritiumK3Laplacian χnn χnp) (χnn * χnp * χnp) - E_Coul_H3)
          (F (helium3K3Laplacian χpp χnp) (χpp * χnp * χnp) - E_Coul_He3) =
        qValue mn mp me - (E_Coul_He3 - E_Coul_H3)) := by
  have hPkg := nine_strand_conditional_discharge_package L Λ mn mp me ΔF E_Coul_H3 E_Coul_He3
    q u κ tc hΔ K_A ρ₀ U_B hρ₀ hUB χnn χpp χnp hcs F
  obtain ⟨hmul, _, _, _, hΔF⟩ := neutral_lepton_pair_kms_weight_eq_one L Λ ΔF q κ tc hΔ
  obtain ⟨_, _, _, _, hlk0, _, hne⟩ := vacuum6_vs_hopf_closure_distinct
  obtain ⟨_, hpt0, _, _, _, hW⟩ :=
    bflp_torus_cut_partial_trace_commRing K_A ρ₀ U_B hρ₀ hUB mn mp me ΔF
  have hQ9 : qValue mn mp me = 2 * Λ * L q := hPkg.2.2.2.2.1
  refine ⟨hPkg,
    ⟨fun f_lep hf b₀ hb₀ => partial_tau_boundary_weight_drop q f_lep hf b₀ hb₀, hmul, hΔF⟩,
    ⟨hlk0, hne, hpt0, hW,
      fun WL S0 => stinespring_seed_whitening_iff WL S0,
      fun ρ WL P0 invN hN => densityBornNormalized_trace_eq ρ WL P0 invN hN,
      fun E => E.restEnergy_sixUnknots_eq_zero,
      fun E L_cl ΔF' hL hBal hΔ' =>
        @stinespring_resolves_r1_vs_hopf _ R K _ _ E L_cl L Λ mn mp me ΔF' q κ tc hL hBal hΔ'⟩,
    ⟨wl6MinMatrix_mul_inv q, wl6MinInvMatrix_trace_commRing q,
      fun hq4 G => no_commRing_metric_isometry_wl6MinMatrix q hq4 G,
      fun p hp G => no_ordered_metric_isometry_wl6MinMatrix p hp G,
      bar_jimbo_metric_identity_commRing q,
      wl6_hilbert_schmidt_gram_trace_commRing q,
      fun p hp => onesided_linear_fL_reverses_kms_order p hp⟩,
    ⟨fun d2_i => gaussian_torus_and_octahedral_commensurability_commRing d2_i,
      gaussian_eisenstein_quadratic_disjoint_rat,
      fun m p hp => weyl_balanced_gq_sinh_bar_even_commRing u m p hp⟩,
    fun V E0 E0_tower meR hE0 hEtow =>
      c9_lambda_vs_e0_classical_limit_commRing L V me q E0 E0_tower meR hE0 hEtow,
    ⟨fun a hH => schwinger_slot_discrimination_commRing mn mp me ΔF a hH,
      fun me' ΔF' a ha hme hlt => schwinger_slot_ordering me' ΔF' a ha hme hlt⟩,
    ⟨fun g01 g02 g12 => k3ReducedLaplacian_det_and_full_det_zero g01 g02 g12,
      mirror_doublet_k3_strong_tellegen_eq χnn χpp χnp hcs F,
      (fifteen_strand_tritium_qbeta_reduction L mn mp me Λ E_Coul_H3 E_Coul_He3 q χnn χpp χnp
        hcs F hQ9).1⟩⟩

end FifteenStrandTritiumMirrorBridge

end QOU.Nuclear.NineStrandConditionalDischarge
