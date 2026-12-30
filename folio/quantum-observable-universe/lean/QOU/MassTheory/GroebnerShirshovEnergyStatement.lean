import Mathlib.Data.Real.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import QOU.GrobnerShirshov.NuclearGroebnerReductionStatement

/-!
# QOU.MassTheory.Archimedean.groebner_shirshov_energy — Word-Length Rewriting Norm & Hecke Skein Trace Invariance

Formalizes the normal-form rewriting properties of `thm:groebner-shirshov-energy`:
1. Only the Hecke quadratic relation `σ_i² = (q - q⁻¹) σ_i + 1` changes the word-length
   rewriting functional `E_GS(ξ) = ∑_w |c_w| · ℓ(w)`; Yang–Baxter and far commutativity
   preserve word lengths and coefficients (`yangBaxter_energy_zero`, `farComm_energy_zero`).
2. Along any reduction path `ξ₀ → ξ₁ → … → ξₘ`, step changes telescope to `E_GS(ξₘ) - E_GS(ξ₀)`
   (`energyPath_telescopes`). Under the completed Hecke rules, for real `q > 0`, `q ≠ 1` and any
   number of generators, every complete path ends at the same normal form, so its total change
   depends only on `ξ₀` (`energyPathChange_completePath`). An isolated Hecke step `c · u σ_i² v ↦ c h · u σ_i v + c · u v`
   changes `E_GS` by `(|c| * |h| * (ℓ - 1) + |c| * (ℓ - 2)) - |c| * ℓ = |c| * (|h| * (ℓ - 1) - 2)`
   (`heckeStep_wordLength_formula`, `heckeStep_energy_change`), which can lower `E_GS` (`heckeStep_can_lower_energy`).
3. Over any commutative ring `R`, any `R`-linear trace functional `τ` respecting the Hecke skein
   relation `w_sq = h • w_lin + w_id` satisfies `τ w_sq = h * τ w_lin + τ w_id`
   (`trace_hecke_skein_invariance`), evaluating to `h * z + 1` on a single generator (`τ 1 = 1`,
   `τ σ_i = z`) and to `z * (1 + h * z)` on both `σ₁² σ₂` and `σ₁ σ₂ σ₁` (`hecke_markov_braid_word_invariance`),
   proving why the Markov trace `tr_M` is invariant along Gröbner–Shirshov reduction whereas
   `E_GS` and the flat `z → 1` coefficient sum `net` are not.

LaTeX label: `thm:groebner-shirshov-energy`

## References
- [leitner2026] Ch. 12, `thm:groebner-shirshov-energy`
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.MassTheory.Archimedean

/-- A single division step in the Gröbner–Shirshov reduction. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
inductive DivisionStepType
  | hecke       -- σ_i² → (q-q⁻¹)σ_i + 1 (energy-changing)
  | yangBaxter  -- σ_iσ_{i+1}σ_i → σ_{i+1}σ_iσ_{i+1} (energy-preserving)
  | farComm     -- σ_iσ_j → σ_jσ_i, |i-j|≥2 (energy-preserving)

/-- Magnitude of the Hecke crossing-asymmetry step scale: `|coeff| * (q - 1/q)`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
noncomputable def heckeEnergyChange (q : ℝ) (coeff : ℝ) : ℝ :=
  |coeff| * (q - 1 / q)

/-- `heckeEnergyChange q c` is strictly positive for `1 < q` and `c ≠ 0`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
theorem heckeEnergyChange_pos (q : ℝ) (hq : 1 < q) (c : ℝ) (hc : c ≠ 0) :
    0 < heckeEnergyChange q c := by
  unfold heckeEnergyChange
  apply mul_pos
  · exact abs_pos.mpr hc
  · rw [sub_pos, div_lt_iff₀ (by linarith : (0 : ℝ) < q)]
    nlinarith

/-- Per-step division indicator weighting `.hecke` by `heckeEnergyChange q coeff` and
`.yangBaxter` / `.farComm` by `0`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
noncomputable def stepEnergyChange (q coeff : ℝ) : DivisionStepType → ℝ
  | .hecke => heckeEnergyChange q coeff
  | .yangBaxter => 0
  | .farComm => 0

/-- Yang–Baxter steps have zero step change. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
theorem yangBaxter_energy_zero (q coeff : ℝ) (step : DivisionStepType)
    (h : step = .yangBaxter) : stepEnergyChange q coeff step = 0 := by
  subst h; rfl

/-- Far-commutativity steps have zero step change. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
theorem farComm_energy_zero (q coeff : ℝ) (step : DivisionStepType)
    (h : step = .farComm) : stepEnergyChange q coeff step = 0 := by
  subst h; rfl

/-- The `.hecke` constructor genuinely moves `stepEnergyChange` for `1 < q` and `coeff ≠ 0`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
theorem stepEnergyChange_hecke_ne_zero (q coeff : ℝ) (hq : 1 < q) (hc : coeff ≠ 0) :
    stepEnergyChange q coeff .hecke ≠ 0 := by
  simpa [stepEnergyChange] using ne_of_gt (heckeEnergyChange_pos q hq coeff hc)

/-- Cumulative Hecke step weight sum over a list of Hecke step coefficients. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
noncomputable def totalEnergyChange (q : ℝ) (hecke_coeffs : List ℝ) : ℝ :=
  (hecke_coeffs.map (heckeEnergyChange q)).sum

/-- Each `heckeEnergyChange q c` is non-negative for `1 < q`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
private theorem heckeEnergyChange_nonneg (q : ℝ) (hq : 1 < q) (c : ℝ) :
    0 ≤ heckeEnergyChange q c := by
  unfold heckeEnergyChange
  apply mul_nonneg (abs_nonneg _)
  have hq_pos : (0 : ℝ) < q := by linarith
  rw [sub_nonneg, div_le_iff₀ hq_pos]
  nlinarith

/-- `totalEnergyChange q coeffs` is non-negative for `1 < q`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
theorem totalEnergyChange_nonneg (q : ℝ) (hq : 1 < q)
    (coeffs : List ℝ) :
    0 ≤ totalEnergyChange q coeffs := by
  unfold totalEnergyChange
  induction coeffs with
  | nil => simp
  | cons c cs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact add_nonneg (heckeEnergyChange_nonneg q hq c) ih

/-- **Refutation of unhypothesised path independence:** arbitrary step lists not constrained to be
reduction paths of a common element need not have equal `totalEnergyChange` (witnessed at `q = 2`). -/
theorem not_energy_path_independent :
    ¬ ∀ (q : ℝ) (_hq : 1 < q) (_initial : List (List ℕ × ℝ))
      (path1 path2 : List DivisionStepType),
      totalEnergyChange q (path1.filterMap fun s =>
          match s with | .hecke => some 1 | _ => none) =
        totalEnergyChange q (path2.filterMap fun s =>
          match s with | .hecke => some 1 | _ => none) := by
  intro h
  have := h 2 (by norm_num) [] [.hecke] []
  simp [totalEnergyChange, heckeEnergyChange] at this
  norm_num at this

/-! ## β-decay sign in the short typed-crossing model (`H₃(q)`) -/

/-- Bruhat length on `S₃`, basis order `e, s₁, s₂, s₁s₂, s₂s₁, s₁s₂s₁`. -/
def s3Len : Fin 6 → ℕ := ![0, 1, 1, 2, 2, 3]

/-- `E_GS(ξ) = Σ_w |c_w| ℓ(w)` on an `H₃(q)` normal form given by its coefficient
    vector in the basis `T_w`, `w ∈ S₃`. -/
noncomputable def s3Energy (v : Fin 6 → ℝ) : ℝ := ∑ k, |v k| * (s3Len k : ℝ)

/-- Short-model proton normal form `σ₁σ₂ − (h/2)σ₁`. -/
noncomputable def shortProton (h : ℝ) : Fin 6 → ℝ := ![0, -h / 2, 0, 1, 0, 0]

/-- Short-model neutron normal form `σ₁σ₂ − hσ₁ − (h/2)σ₂ + h²/2`. -/
noncomputable def shortNeutron (h : ℝ) : Fin 6 → ℝ := ![h ^ 2 / 2, -h, -h / 2, 1, 0, 0]

/-- **β-decay `E_GS` difference, short typed-crossing model, nucleon only:**
    `E_GS(p) − E_GS(n) = −|h|`, for every real `h`. -/
theorem beta_decay_energy_sub_shortModel (h : ℝ) :
    s3Energy (shortProton h) - s3Energy (shortNeutron h) = -|h| := by
  simp only [s3Energy, Fin.sum_univ_six, s3Len, shortProton, shortNeutron]
  simp [abs_neg, abs_div]

/-- **In the short typed-crossing model the daughter proton has lower `E_GS`
    than the parent neutron**, for every `q > 1` with `h = q − q⁻¹`. -/
theorem beta_decay_energy_negative_shortModel (q : ℝ) (hq : 1 < q) :
    s3Energy (shortProton (q - q⁻¹)) < s3Energy (shortNeutron (q - q⁻¹)) := by
  have hpos : 0 < q - q⁻¹ := by
    have h0 : (0 : ℝ) < q := by linarith
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have := beta_decay_energy_sub_shortModel (q - q⁻¹)
  rw [abs_of_pos hpos] at this
  linarith

/-- At `h = 0` (`q = 1`) the short-model proton and neutron word-length norms coincide. -/
theorem beta_decay_energy_eq_shortModel_at_h_zero :
    s3Energy (shortProton 0) = s3Energy (shortNeutron 0) := by
  have := beta_decay_energy_sub_shortModel 0
  simp at this
  linarith

/-- Top-level alias matching the manifest declaration `lean.ref`. -/
-- Ref: [leitner2026] §6/groebner-shirshov-energy
noncomputable def groebner_shirshov_energy (q : ℝ) (coeffs : List ℝ) : ℝ :=
  totalEnergyChange q coeffs

/-! ## Word-Length Functional `E_GS(ξ) = Σ_w |c_w| · ℓ(w)` & Single-Step Formula -/

/-- Archimedean `ℓ¹` word-length norm of a linear combination of braid words: `Σ_w |c_w| · ℓ(w)`. -/
noncomputable def wordEnergy {α : Type*} (x : List α →₀ ℝ) : ℝ :=
  x.sum fun w c => |c| * w.length

/-- **Path independence (telescoping):** along any sequence of states `x :: path`, the sum of
    step differences equals the `wordEnergy` of the final state minus `wordEnergy x`. -/
theorem energyPath_telescopes {α : Type*} (x : List α →₀ ℝ) :
    ∀ (path : List (List α →₀ ℝ)),
      (((x :: path).zip path).map fun p => wordEnergy p.2 - wordEnergy p.1).sum
        = wordEnergy ((x :: path).getLast (List.cons_ne_nil _ _)) - wordEnergy x := by
  intro path
  induction path generalizing x with
  | nil => simp
  | cons y ys ih =>
    simp only [List.zip_cons_cons, List.map_cons, List.sum_cons]
    rw [ih y, List.getLast_cons (List.cons_ne_nil _ _)]
    ring

/-- Evaluation of `wordEnergy` on a single monomial `c · w`. -/
theorem wordEnergy_single (w : List ℕ) (c : ℝ) :
    wordEnergy (Finsupp.single w c) = |c| * w.length := by
  simp [wordEnergy, Finsupp.sum_single_index]

/-- **Algebraic single-step word-length change identity** matching Part 3 of `.md`:
    replacing a monomial `c · w` of length `ℓ` by `c h · w₁` (length `ℓ - 1`) plus `c · w₀`
    (length `ℓ - 2`) changes the `ℓ¹` word-length norm by `|c| * (|h| * (ℓ - 1) - 2)`. -/
theorem heckeStep_wordLength_formula (c h ℓ : ℝ) :
    (|c| * |h| * (ℓ - 1) + |c| * (ℓ - 2)) - |c| * ℓ = |c| * (|h| * (ℓ - 1) - 2) := by
  ring

/-- **Energy change of one Hecke step** on an isolated monomial
    `c · u σᵢσᵢ v ↦ c h · u σᵢ v + c · u v`. -/
theorem heckeStep_energy_change (u v : List ℕ) (i : ℕ) (c h : ℝ) :
    wordEnergy (Finsupp.single (u ++ [i] ++ v) (c * h) + Finsupp.single (u ++ v) c)
      - wordEnergy (Finsupp.single (u ++ [i, i] ++ v) c)
      = |c| * (|h| * ((u ++ [i, i] ++ v).length - 1) - 2) := by
  have hne : u ++ [i] ++ v ≠ u ++ v := by
    intro he; have := congrArg List.length he; simp at this
  have hdisj : Disjoint (Finsupp.single (u ++ [i] ++ v) (c * h)).support
      (Finsupp.single (u ++ v) c).support := by
    rw [Finset.disjoint_left]
    intro a ha hb
    have h1 := Finsupp.support_single_subset ha
    have h2 := Finsupp.support_single_subset hb
    simp only [Finset.mem_singleton] at h1 h2
    exact hne (h1.symm.trans h2)
  rw [wordEnergy, Finsupp.sum_add_index_of_disjoint hdisj, ← wordEnergy,
    ← wordEnergy, wordEnergy_single, wordEnergy_single, wordEnergy_single, abs_mul]
  simp only [List.length_append, List.length_cons, List.length_nil]
  push_cast
  ring

/-- **A Hecke step can strictly lower `wordEnergy`:** on `σ₁σ₁` (`ℓ = 2`) with `h = 1/5`,
    `wordEnergy` drops from `2` to `1/5`. -/
theorem heckeStep_can_lower_energy :
    wordEnergy (Finsupp.single [1] (1 * (1 / 5 : ℝ)) + Finsupp.single [] 1)
      < wordEnergy (Finsupp.single [1, 1] 1) := by
  have := heckeStep_energy_change [] [] 1 1 (1 / 5)
  simp only [List.nil_append, List.append_nil] at this
  norm_num at this
  linarith

/-! ## Generic `[CommRing R]` Hecke Skein Trace Invariance (`tr_M` Well-Definedness on `H_n(R, q)`) -/

/-- **Hecke Skein Trace Invariance (`[CommRing R]`):**
For any `R`-algebra `H`, `R`-linear functional `τ : H →+ R` (`∀ r x, τ (r • x) = r * τ x`), and elements
`w_sq w_lin w_id : H` related by the Hecke quadratic skein relation `w_sq = h • w_lin + w_id`,
`τ` takes identical values on the unreduced and reduced sides: `τ w_sq = h * τ w_lin + τ w_id`. -/
theorem trace_hecke_skein_invariance {R H : Type*} [CommRing R] [Ring H] [Algebra R H]
    (τ : H →+ R) (hlin : ∀ (r : R) (x : H), τ (r • x) = r * τ x)
    (h : R) (w_sq w_lin w_id : H)
    (hskein : w_sq = h • w_lin + w_id) :
    τ w_sq = h * τ w_lin + τ w_id := by
  rw [hskein, map_add, hlin]

/-- **Single-Generator & Braid-Word Markov Trace Identities (`[CommRing R]`):**
Over any `R`-algebra `H`, for any `R`-linear trace `τ : H →+ R` satisfying `τ(xy) = τ(yx)`,
`τ(1) = 1`, `τ(σ₁) = z`, `τ(σ₂) = z`, and `τ(σ₁ σ₂) = z²`, whenever `σ₁² = h • σ₁ + 1`:
1. Two-sided skein invariance: for every `u v s : H` with `s² = h • s + 1`,
   `τ(u s² v) = h * τ(u s v) + τ(u v)`;
2. A single square evaluates to `τ(σ₁²) = h * z + 1`;
3. Both `σ₁² σ₂` and the cyclically conjugate reduced word `σ₁ σ₂ σ₁` evaluate to
   `z * (1 + h * z)` (with `τ(σ₁ σ₂ σ₁) = τ(σ₁² σ₂)` derived from trace cyclicity
   `τ(σ₁ (σ₂ σ₁)) = τ((σ₂ σ₁) σ₁)`), whereas the normal-form coefficient sums `1 + h` and `1`
   differ by `h`. -/
theorem hecke_markov_braid_word_invariance {R H : Type*} [CommRing R] [Ring H] [Algebra R H]
    (τ : H →+ R) (hlin : ∀ (r : R) (x : H), τ (r • x) = r * τ x)
    (hcyc : ∀ x y : H, τ (x * y) = τ (y * x))
    (h z : R) (s₁ s₂ : H)
    (he : τ 1 = 1) (hs₁ : τ s₁ = z) (hs₂ : τ s₂ = z) (hs₁₂ : τ (s₁ * s₂) = z ^ 2)
    (hsq₁ : s₁ * s₁ = h • s₁ + 1) :
    (∀ u v s : H, s * s = h • s + 1 →
      τ (u * (s * s) * v) = h * τ (u * s * v) + τ (u * v)) ∧
    τ (s₁ * s₁) = h * z + 1 ∧
      τ ((s₁ * s₁) * s₂) = z * (1 + h * z) ∧
      τ (s₁ * s₂ * s₁) = z * (1 + h * z) ∧
      (1 + h : R) - 1 = h := by
  have htwo : ∀ u v s : H, s * s = h • s + 1 →
      τ (u * (s * s) * v) = h * τ (u * s * v) + τ (u * v) := by
    intro u v s hs
    have hmul : u * (s * s) * v = h • (u * s * v) + u * v := by
      rw [hs, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc]
    exact trace_hecke_skein_invariance τ hlin h _ _ _ hmul
  have h1 : τ (s₁ * s₁) = h * z + 1 := by
    rw [trace_hecke_skein_invariance τ hlin h (s₁ * s₁) s₁ 1 hsq₁, hs₁, he]
  have h2 : τ ((s₁ * s₁) * s₂) = z * (1 + h * z) := by
    have hmul₂ : (s₁ * s₁) * s₂ = h • (s₁ * s₂) + s₂ := by
      rw [hsq₁, add_mul, one_mul, smul_mul_assoc]
    rw [trace_hecke_skein_invariance τ hlin h ((s₁ * s₁) * s₂) (s₁ * s₂) s₂ hmul₂, hs₁₂, hs₂]
    ring
  have h3 : τ (s₁ * s₂ * s₁) = z * (1 + h * z) := by
    calc τ (s₁ * s₂ * s₁)
        = τ (s₁ * (s₂ * s₁)) := by rw [mul_assoc]
      _ = τ ((s₂ * s₁) * s₁) := hcyc s₁ (s₂ * s₁)
      _ = τ (s₂ * (s₁ * s₁)) := by rw [mul_assoc]
      _ = τ ((s₁ * s₁) * s₂) := hcyc s₂ (s₁ * s₁)
      _ = z * (1 + h * z) := h2
  exact ⟨htwo, h1, h2, h3, by ring⟩

/-! ## Part 1 (isolated terms), Part 2 (path independence), headline -/

/-- `wordEnergy` is additive on finitely supported sums with disjoint supports. -/
theorem wordEnergy_add_of_disjoint (x y : List ℕ →₀ ℝ) (h : Disjoint x.support y.support) :
    wordEnergy (x + y) = wordEnergy x + wordEnergy y := by
  rw [wordEnergy, Finsupp.sum_add_index_of_disjoint h, ← wordEnergy, ← wordEnergy]

/-- **Part 1, isolated term.** A length-preserving, coefficient-preserving rewrite
    `c · w ↦ c · w'` (Yang–Baxter, far commutativity, any Bokut–Shiao rule) of a term
    whose old and new words occur nowhere else in `ξ = r + c · w` leaves `E` unchanged. -/
theorem lengthPreserving_step_energy_eq (r : List ℕ →₀ ℝ) (w w' : List ℕ) (c : ℝ)
    (hw : w ∉ r.support) (hw' : w' ∉ r.support) (hl : w'.length = w.length) :
    wordEnergy (r + Finsupp.single w' c) = wordEnergy (r + Finsupp.single w c) := by
  have hd : ∀ v : List ℕ, v ∉ r.support →
      Disjoint r.support (Finsupp.single v c).support := by
    intro v hv
    rw [Finset.disjoint_right]
    intro a ha
    have := Finsupp.support_single_subset ha
    rw [Finset.mem_singleton] at this
    subst this
    exact hv
  rw [wordEnergy_add_of_disjoint _ _ (hd w' hw'), wordEnergy_add_of_disjoint _ _ (hd w hw),
    wordEnergy_single, wordEnergy_single, hl]

/-- **Part 3 inside a longer element.** The Hecke step on `c · u σᵢσᵢ v` in `r + c · u σᵢσᵢ v`
    changes `E` by the same amount as on the monomial alone, when none of the three words
    occurs in `r`. -/
theorem heckeStep_energy_change_of_isolated (r : List ℕ →₀ ℝ) (u v : List ℕ) (i : ℕ) (c h : ℝ)
    (h₂ : u ++ [i, i] ++ v ∉ r.support) (h₁ : u ++ [i] ++ v ∉ r.support)
    (h₀ : u ++ v ∉ r.support) :
    wordEnergy (r + (Finsupp.single (u ++ [i] ++ v) (c * h) + Finsupp.single (u ++ v) c))
      - wordEnergy (r + Finsupp.single (u ++ [i, i] ++ v) c)
      = |c| * (|h| * ((u ++ [i, i] ++ v).length - 1) - 2) := by
  have hd₂ : Disjoint r.support (Finsupp.single (u ++ [i, i] ++ v) c).support :=
    Finset.disjoint_of_subset_right Finsupp.support_single_subset
      (Finset.disjoint_singleton_right.mpr h₂)
  have hd₁ : Disjoint r.support
      (Finsupp.single (u ++ [i] ++ v) (c * h) + Finsupp.single (u ++ v) c).support := by
    refine Finset.disjoint_of_subset_right Finsupp.support_add (Finset.disjoint_union_right.mpr
      ⟨?_, ?_⟩)
    · exact Finset.disjoint_of_subset_right Finsupp.support_single_subset
        (Finset.disjoint_singleton_right.mpr h₁)
    · exact Finset.disjoint_of_subset_right Finsupp.support_single_subset
        (Finset.disjoint_singleton_right.mpr h₀)
  rw [wordEnergy_add_of_disjoint _ _ hd₁, wordEnergy_add_of_disjoint _ _ hd₂,
    ← heckeStep_energy_change u v i c h]
  ring

/-- **Why Part 1 needs isolation.** When the rewritten word merges with another term,
    a length-preserving rewrite can change `E`: rewriting `σ₂σ₁σ₂ ↦ σ₁σ₂σ₁` in
    `σ₁σ₂σ₁ − σ₂σ₁σ₂` (`E = 6`) gives `0` (`E = 0`). -/
theorem lengthPreserving_step_can_change_energy_on_merge :
    wordEnergy (Finsupp.single [1, 2, 1] (1 : ℝ) + Finsupp.single [1, 2, 1] (-1)) = 0 ∧
      wordEnergy (Finsupp.single [1, 2, 1] (1 : ℝ) + Finsupp.single [2, 1, 2] (-1)) = 6 := by
  constructor
  · rw [← Finsupp.single_add]; simp [wordEnergy]
  · have hd : Disjoint (Finsupp.single [1, 2, 1] (1 : ℝ)).support
        (Finsupp.single [2, 1, 2] (-1 : ℝ)).support := by
      rw [Finset.disjoint_left]
      intro a ha hb
      have h1 := Finsupp.support_single_subset ha
      have h2 := Finsupp.support_single_subset hb
      rw [Finset.mem_singleton] at h1 h2
      exact absurd (h1.symm.trans h2) (by decide)
    rw [wordEnergy_add_of_disjoint _ _ hd, wordEnergy_single, wordEnergy_single]
    norm_num

/-- Total step change along a path, `Σₖ (E(ξₖ₊₁) − E(ξₖ))`. -/
noncomputable def energyPathChange {α : Type*} (x : List α →₀ ℝ)
    (path : List (List α →₀ ℝ)) : ℝ :=
  (((x :: path).zip path).map fun p => wordEnergy p.2 - wordEnergy p.1).sum

/-- Along a path from `x` that ends at `y` the total change of `E` is `E(y) − E(x)`. -/
theorem energyPathChange_eq_sub {α : Type*} (x y : List α →₀ ℝ) (p : List (List α →₀ ℝ))
    (h : (x :: p).getLast (List.cons_ne_nil _ _) = y) :
    energyPathChange x p = wordEnergy y - wordEnergy x := by
  rw [energyPathChange, energyPath_telescopes, h]

section PathIndependence

open UGB.GrobnerShirshov QOU.GrobnerShirshov.Hecke

/-- The coefficient function of an element of the free algebra, as a finitely supported
    function on words. -/
noncomputable def wordCoeffs {G : Type*} (f : AlgElement G ℝ) : List G →₀ ℝ :=
  Finsupp.onFinset f.support f.coeff fun m hm => by
    by_contra h; exact hm (f.support_spec m h)

/-- Elements with equal coefficients have the same coefficient function. -/
theorem wordCoeffs_congr {G : Type*} {f g : AlgElement G ℝ} (h : AlgElement.CoeffEq f g) :
    wordCoeffs f = wordCoeffs g :=
  Finsupp.ext h

/-- A list of single reduction steps from `f` is a reduction of `f` to its last entry. -/
theorem multiStep_getLast {G : Type*} [DecidableEq G] {ord : AdmissibleOrder G}
    {sys : RewritingSystem G ℝ} (f : AlgElement G ℝ) (p : List (AlgElement G ℝ))
    (hp : (f :: p).IsChain (SingleStepReduction ord sys)) :
    MultiStepReduction ord sys f ((f :: p).getLast (List.cons_ne_nil _ _)) := by
  induction p generalizing f with
  | nil => exact MultiStepReduction.refl f
  | cons g p ih =>
    rw [List.isChain_cons_cons] at hp
    rw [List.getLast_cons (List.cons_ne_nil _ _)]
    exact MultiStepReduction.head hp.1 (ih g hp.2)

/-- `p` is a complete reduction path of `f` for the completed Hecke rules (Hecke relation,
    far commutativity, Bokut–Shiao family): each entry is one reduction step from the entry
    before it, and the last entry is a normal form. -/
def IsCompletePath {n : ℕ} (hn : 0 < n) (hq : HeckeParams)
    (f : AlgElement (HeckeGen n) ℝ) (p : List (AlgElement (HeckeGen n) ℝ)) : Prop :=
  (f :: p).IsChain
      (SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hq)) ∧
    isNormalForm (heckeOrder n) (heckeCompletedRewritingSystem n hn hq)
      ((f :: p).getLast (List.cons_ne_nil _ _))

/-- **Part 2.** The total change of `E` along a complete reduction path of `f` is
    `E(nf) − E(f)` for every normal form `nf` of `f`, whatever path is taken. The uniqueness of
    `nf` is `heckeCompleted_normalForm_unique`. -/
theorem energyPathChange_completePath {n : ℕ} (hn : 0 < n) (hq : HeckeParams)
    (f nf : AlgElement (HeckeGen n) ℝ) (p : List (AlgElement (HeckeGen n) ℝ))
    (hp : IsCompletePath hn hq f p)
    (hnf : ReducesToNF (heckeOrder n) (heckeCompletedRewritingSystem n hn hq) f nf) :
    energyPathChange (wordCoeffs f) (p.map wordCoeffs)
      = wordEnergy (wordCoeffs nf) - wordEnergy (wordCoeffs f) := by
  refine energyPathChange_eq_sub _ _ _ ?_
  rw [← wordCoeffs_congr (heckeCompleted_normalForm_unique hn hq f _ nf
    ⟨multiStep_getLast f p hp.1, hp.2⟩ hnf)]
  simp only [← List.map_cons, List.getLast_map]

/-- Every element of the free algebra has a complete reduction path. -/
theorem exists_completePath {n : ℕ} (hn : 0 < n) (hq : HeckeParams)
    (f : AlgElement (HeckeGen n) ℝ) : ∃ p, IsCompletePath hn hq f p := by
  obtain ⟨nf, hred, hnf⟩ := normal_form_exists (heckeOrder n)
    (heckeCompletedRewritingSystem n hn hq) (heckeCompleted_rules_lc_isUnit hn hq) f
  suffices h : ∃ p : List (AlgElement (HeckeGen n) ℝ), (f :: p).IsChain
      (SingleStepReduction (heckeOrder n) (heckeCompletedRewritingSystem n hn hq)) ∧
      (f :: p).getLast (List.cons_ne_nil _ _) = nf by
    obtain ⟨p, hp, hl⟩ := h
    exact ⟨p, hp, hl ▸ hnf⟩
  clear hnf
  induction hred with
  | refl => exact ⟨[], List.isChain_singleton _, rfl⟩
  | @step g h _ hlast ih =>
    obtain ⟨p, hp, hl⟩ := ih
    refine ⟨p ++ [h], ?_, by simp⟩
    rw [← List.cons_append]
    refine List.isChain_append.mpr ⟨hp, List.isChain_singleton _, ?_⟩
    intro x hx y hy
    rw [List.getLast?_eq_getLast_of_ne_nil (List.cons_ne_nil _ _), hl] at hx
    simp only [Option.mem_def, Option.some.injEq, List.head?_cons] at hx hy
    subst hx; subst hy; exact hlast

end PathIndependence

/-- **Headline for `thm:groebner-shirshov-energy`.** Part 1 for isolated terms,
    Part 2: telescoping along any path, and one common normal form for
    all complete reduction paths under the completed Hecke rules, at every number `n ≥ 1` of
    generators and every real `q > 0`, `q ≠ 1`; Part 3 (single Hecke step on an
    isolated term), Part 4 (Hecke skein and Markov-trace evaluations over any
    commutative ring), and the short-model β-decay difference `E(p) − E(n) = −|h|`. -/
-- Ref: [leitner2026] meqou-standard-model/nuclear-interactions/groebner-shirshov-energy.md
theorem groebner_shirshov_energy_statement :
    (∀ (r : List ℕ →₀ ℝ) (w w' : List ℕ) (c : ℝ), w ∉ r.support → w' ∉ r.support →
      w'.length = w.length →
      wordEnergy (r + Finsupp.single w' c) = wordEnergy (r + Finsupp.single w c)) ∧
    (∀ (x : List ℕ →₀ ℝ) (p : List (List ℕ →₀ ℝ)), energyPathChange x p
      = wordEnergy ((x :: p).getLast (List.cons_ne_nil _ _)) - wordEnergy x) ∧
    (∀ (n : ℕ) (hn : 0 < n) (hq : QOU.GrobnerShirshov.Hecke.HeckeParams)
      (f : UGB.GrobnerShirshov.AlgElement (QOU.GrobnerShirshov.Hecke.HeckeGen n) ℝ),
      (∃ p, IsCompletePath hn hq f p) ∧
      ∃ nf, UGB.GrobnerShirshov.ReducesToNF (QOU.GrobnerShirshov.Hecke.heckeOrder n)
          (QOU.GrobnerShirshov.Hecke.heckeCompletedRewritingSystem n hn hq) f nf ∧
        ∀ p, IsCompletePath hn hq f p →
          UGB.GrobnerShirshov.AlgElement.CoeffEq
            ((f :: p).getLast (List.cons_ne_nil _ _)) nf ∧
          energyPathChange (wordCoeffs f) (p.map wordCoeffs)
            = wordEnergy (wordCoeffs nf) - wordEnergy (wordCoeffs f)) ∧
    (∀ (r : List ℕ →₀ ℝ) (u v : List ℕ) (i : ℕ) (c h : ℝ),
      u ++ [i, i] ++ v ∉ r.support → u ++ [i] ++ v ∉ r.support → u ++ v ∉ r.support →
      wordEnergy (r + (Finsupp.single (u ++ [i] ++ v) (c * h) + Finsupp.single (u ++ v) c))
        - wordEnergy (r + Finsupp.single (u ++ [i, i] ++ v) c)
        = |c| * (|h| * ((u ++ [i, i] ++ v).length - 1) - 2)) ∧
    (∀ {R H : Type} [CommRing R] [Ring H] [Algebra R H]
      (τ : H →+ R), (∀ (r : R) (x : H), τ (r • x) = r * τ x) →
      (∀ x y : H, τ (x * y) = τ (y * x)) →
      ∀ (h z : R) (s₁ s₂ : H),
      τ 1 = 1 → τ s₁ = z → τ s₂ = z → τ (s₁ * s₂) = z ^ 2 →
      s₁ * s₁ = h • s₁ + 1 →
      (∀ u v s : H, s * s = h • s + 1 →
        τ (u * (s * s) * v) = h * τ (u * s * v) + τ (u * v)) ∧
      τ (s₁ * s₁) = h * z + 1 ∧
      τ ((s₁ * s₁) * s₂) = z * (1 + h * z) ∧
      τ (s₁ * s₂ * s₁) = z * (1 + h * z) ∧
      (1 + h : R) - 1 = h) ∧
    (∀ h : ℝ, s3Energy (shortProton h) - s3Energy (shortNeutron h) = -|h|) := by
  refine ⟨fun r w w' c hw hw' hl => lengthPreserving_step_energy_eq r w w' c hw hw' hl,
    energyPath_telescopes, fun n hn hq f => ?_, heckeStep_energy_change_of_isolated, ?_,
    beta_decay_energy_sub_shortModel⟩
  · obtain ⟨nf, hnf⟩ := UGB.GrobnerShirshov.normal_form_exists _ _
      (QOU.GrobnerShirshov.Hecke.heckeCompleted_rules_lc_isUnit hn hq) f
    exact ⟨exists_completePath hn hq f, nf, hnf,
      fun p hp => ⟨QOU.GrobnerShirshov.Hecke.heckeCompleted_normalForm_unique hn hq f _ nf
        ⟨multiStep_getLast f p hp.1, hp.2⟩ hnf,
        energyPathChange_completePath hn hq f nf p hp hnf⟩⟩
  · intro R H _ _ _ τ hlin hcyc h z s₁ s₂ he hs₁ hs₂ hs₁₂ hsq
    exact hecke_markov_braid_word_invariance τ hlin hcyc h z s₁ s₂ he hs₁ hs₂ hs₁₂ hsq

end QOU.MassTheory.Archimedean
