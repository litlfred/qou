import HeckeTemperleyLieb.QPlancherel

/-!
# QOU.BraidKnot.jet_filtered_knot_factor — `[CommRing]` jet-factor algebra & §3b carrier

Formalisation for content block
[`conj:jet-filtered-knot-factor`](../../../quantum-observable-universe/mass-archimedean-realisation/jet-filtered-knot-factor.md):
*Jet-filtered knot factor: per-level character convergence and nuclear quotient braid.*

## Architecture & Base ring (§7c — zero `Real.*`)

1. **`CommRingJetAlgebra` (`[CommRing R]`, `0 sorry`, `0 Real.*`)**:
   - **Cleared-denominator $q$-Plancherel character moments**: over any `[CommRing R]`
     and finite block index set `s : Finset Λ`, `jetCharacterNumerator s χ =
     ∑_{λ ∈ s} d_q(λ)² · χ(λ)` is $R$-linear in $\chi$, recovers the constructed
     partition function `qPartitionFunctionOn s` at $\chi = 1$, and satisfies the
     cleared-denominator proportionality identity `jetCharacterNumerator s χ =
     c * jetCharacterNumerator s d` whenever $\chi(\lambda) = c \cdot d(\lambda)$
     on `s` (no field division or ordering needed).
   - **Generic `[CommRing R]` $H_2(R, q)$ quotient-braid recursion**: for any
     $h, z \in R$, the reduced-word coefficients of $\sigma_1^k = a_k \sigma_1 + b_k$
     in $H_2(R, q)$ (`σ₁² = h · σ₁ + 1`) determine the $(2, k)$-torus-link Markov
     trace `torusLink2Markov h z k`, proving the closed forms at $k = 1, 2, 3$
     (unknot $z$, Hopf $hz + 1$, trefoil $(h^2 + 1)z + h$), the two-term Hecke skein
     recurrence `torusLink2Markov_skein_rec`, and the cleared-denominator
     Convention-D Hopf identity $(q^2 + 1)\,\mathrm{tr}_M(\sigma_1^2) = q^4 + 1$
     over any `[CommRing R]` with $q \in R^\times$ and $(q^2 + 1)z = q^3$.
   - **$A \ge 3$ pair-multiset ordering obstruction (`jet-filtered-knot-factor.md`)**:
     the inter-nucleon crossing count $A(A - 1)/2$ equals $1$ iff $A = 2$
     (`interNucleonPairs_eq_one_iff`), whereas $A \ge 3$ has $\ge 3$ crossings
     (`three_le_interNucleonPairs`); whenever two pair orderings $\omega_1, \omega_2$
     yield distinct invariants (`eval ω₁ ≠ eval ω₂`), no single value in `R` agrees
     across all orderings (`no_ordering_independent_value`), so a well-posed quotient
     factor requires a canonical word-selection rule.
2. **`OrderedFieldJetWeights` (`[Field R] [LinearOrder R] [IsStrictOrderedRing R]`)**:
   - Normalized `QPlancherel.measure` wrappers (`jetWedderburnWeight`,
     `jetWedderburnWeight_nonneg`, `jetWeight_eq_zero_of_dq_zero`,
     `jetWeight_mul_partitionFunction`).
3. **§3b-cond carrier `jet_filtered_knot_factor` (no global instance, rule 13a)**:
   - Carries `factor_is_jones : ∀ Z N, knotFactor Z N = jonesQuotient Z N` over any
     type `R`, together with `[CommRing R]` / `[AddGroup R]` conditional consequences
     and falsifiability witnesses (`not_of_mismatch`, `not_ordering_uniform_instance`).
-/

namespace QOU.BraidKnot

open QOU.MathlibExt.QPlancherel

/-! ## §1  Generic `[CommRing R]` $q$-Plancherel moments, $H_2(R,q)$ torus links & pair-ordering obstruction -/

section CommRingJetAlgebra

variable {Λ : Type*} {R : Type*} [CommRing R]

/-- Unnormalised per-level $q$-Plancherel character moment
    $N_q(s, \chi) = \sum_{\lambda \in s} d_q(\lambda)^2 \cdot \chi(\lambda)$
    over any `[CommRing R]`. -/
def jetCharacterNumerator [QDimension Λ R] (s : Finset Λ) (χ : Λ → R) : R :=
  ∑ lam ∈ s, (QDimension.dq lam : R) ^ 2 * χ lam

/-- At the constant unit character $\chi \equiv 1$, the moment equals the
    constructed $q$-Plancherel partition sum $Z_q(s) = \sum_{\lambda \in s} d_q(\lambda)^2$. -/
theorem jetCharacterNumerator_one [QDimension Λ R] (s : Finset Λ) :
    jetCharacterNumerator s (fun _ => (1 : R)) =
      qPartitionFunctionOn (Λ' := Λ) (R' := R) s := by
  unfold jetCharacterNumerator qPartitionFunctionOn
  refine Finset.sum_congr rfl ?_
  intro lam _
  exact mul_one _

/-- At the zero character $\chi \equiv 0$, the moment vanishes. -/
theorem jetCharacterNumerator_zero [QDimension Λ R] (s : Finset Λ) :
    jetCharacterNumerator s (fun _ => (0 : R)) = 0 := by
  unfold jetCharacterNumerator
  simp

/-- Additivity of the $q$-Plancherel character moment over `[CommRing R]`. -/
theorem jetCharacterNumerator_add [QDimension Λ R] (s : Finset Λ) (χ₁ χ₂ : Λ → R) :
    jetCharacterNumerator s (fun lam => χ₁ lam + χ₂ lam) =
      jetCharacterNumerator s χ₁ + jetCharacterNumerator s χ₂ := by
  unfold jetCharacterNumerator
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro lam _
  ring

/-- Scalar homogeneity of the $q$-Plancherel character moment over `[CommRing R]`. -/
theorem jetCharacterNumerator_smul [QDimension Λ R] (s : Finset Λ) (c : R) (χ : Λ → R) :
    jetCharacterNumerator s (fun lam => c * χ lam) = c * jetCharacterNumerator s χ := by
  unfold jetCharacterNumerator
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro lam _
  ring

/-- **Cleared-denominator proportionality over `[CommRing R]`**: if $\chi(\lambda) = c \cdot d(\lambda)$
    for every $\lambda \in s$, then $N_q(s, \chi) = c \cdot N_q(s, d)$ without any division. -/
theorem jetCharacterNumerator_eq_mul_of_prop [QDimension Λ R]
    (s : Finset Λ) (χ d : Λ → R) (c : R)
    (hprop : ∀ lam ∈ s, χ lam = c * d lam) :
    jetCharacterNumerator s χ = c * jetCharacterNumerator s d := by
  have hcongr : jetCharacterNumerator s χ = jetCharacterNumerator s (fun lam => c * d lam) := by
    unfold jetCharacterNumerator
    refine Finset.sum_congr rfl ?_
    intro lam hlam
    rw [hprop lam hlam]
  rw [hcongr, jetCharacterNumerator_smul]

/-- Coefficients $(a_k, b_k) \in R \times R$ of $\sigma_1^k = a_k \sigma_1 + b_k \cdot 1$
    in the 2-strand Hecke algebra $H_2(R, q)$ under $\sigma_1^2 = h \sigma_1 + 1$. -/
def heckePowerCoeffs (h : R) : ℕ → R × R
  | 0 => (0, 1)
  | k + 1 =>
      let p := heckePowerCoeffs h k
      (h * p.1 + p.2, p.1)

/-- Generic `[CommRing R]` Markov trace of the $(2, k)$ torus-link word $\sigma_1^k$,
    given Hecke parameter $h$ and single-crossing trace $z = \mathrm{tr}_M(\sigma_1)$. -/
def torusLink2Markov (h z : R) (k : ℕ) : R :=
  (heckePowerCoeffs h k).1 * z + (heckePowerCoeffs h k).2

@[simp]
theorem torusLink2Markov_zero (h z : R) : torusLink2Markov h z 0 = 1 := by
  simp [torusLink2Markov, heckePowerCoeffs]

/-- $(2, 1)$ torus link (unknot closure, double-magic / $A = 2$ single crossing): $\mathrm{tr}_M(\sigma_1) = z$. -/
@[simp]
theorem torusLink2Markov_one (h z : R) : torusLink2Markov h z 1 = z := by
  simp [torusLink2Markov, heckePowerCoeffs]

/-- $(2, 2)$ torus link (Hopf link closure, even-$Z$ shell): $\mathrm{tr}_M(\sigma_1^2) = h z + 1$. -/
@[simp]
theorem torusLink2Markov_two (h z : R) : torusLink2Markov h z 2 = h * z + 1 := by
  simp [torusLink2Markov, heckePowerCoeffs]

/-- $(2, 3)$ torus link (trefoil closure, odd-$Z$ shell): $\mathrm{tr}_M(\sigma_1^3) = (h^2 + 1) z + h$. -/
@[simp]
theorem torusLink2Markov_three (h z : R) :
    torusLink2Markov h z 3 = (h ^ 2 + 1) * z + h := by
  simp [torusLink2Markov, heckePowerCoeffs]
  ring

/-- **Two-term Hecke skein recurrence on $(2, k)$ torus links over `[CommRing R]`**:
    $\mathrm{tr}_M(\sigma_1^{k+2}) = h\,\mathrm{tr}_M(\sigma_1^{k+1}) + \mathrm{tr}_M(\sigma_1^k)$. -/
theorem torusLink2Markov_skein_rec (h z : R) (k : ℕ) :
    torusLink2Markov h z (k + 2) =
      h * torusLink2Markov h z (k + 1) + torusLink2Markov h z k := by
  unfold torusLink2Markov
  simp only [heckePowerCoeffs]
  ring

/-- **Cleared-denominator Convention-D Hopf identity over `[CommRing R]`**:
    for any unit $q \in R^\times$ and $z \in R$ satisfying $(q^2 + 1) z = q^3$,
    $(q^2 + 1)\,\mathrm{tr}_M(\sigma_1^2) = q^4 + 1$ with $h = q - q^{-1}$. -/
theorem torusLink2Markov_two_convD_cleared (q : Rˣ) (z : R)
    (hz : ((q : R) ^ 2 + 1) * z = (q : R) ^ 3) :
    ((q : R) ^ 2 + 1) * torusLink2Markov ((q : R) - ↑q⁻¹) z 2 = (q : R) ^ 4 + 1 := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  calc ((q : R) ^ 2 + 1) * torusLink2Markov ((q : R) - ↑q⁻¹) z 2
      = ((q : R) ^ 2 + 1) * (((q : R) - ↑q⁻¹) * z + 1) := by rw [torusLink2Markov_two]
    _ = ((q : R) - ↑q⁻¹) * (((q : R) ^ 2 + 1) * z) + ((q : R) ^ 2 + 1) := by ring
    _ = ((q : R) - ↑q⁻¹) * (q : R) ^ 3 + ((q : R) ^ 2 + 1) := by rw [hz]
    _ = (q : R) ^ 4 - ((q : R) * ↑q⁻¹) * (q : R) ^ 2 + (q : R) ^ 2 + 1 := by ring
    _ = (q : R) ^ 4 - 1 * (q : R) ^ 2 + (q : R) ^ 2 + 1 := by rw [hqi]
    _ = (q : R) ^ 4 + 1 := by ring

/-- Number of unordered nucleon pairs $A(A - 1)/2$ in the nuclear quotient specification. -/
def interNucleonPairs (A : ℕ) : ℕ := A * (A - 1) / 2

/-- At $A = 2$ (deuteron), there is a unique inter-nucleon pair crossing ($A(A-1)/2 = 1$). -/
@[simp]
theorem interNucleonPairs_two : interNucleonPairs 2 = 1 := rfl

/-- For every $A \ge 3$, there are at least $3$ inter-nucleon pair crossings,
    giving multiple non-commuting pair orderings. -/
theorem three_le_interNucleonPairs {A : ℕ} (hA : 3 ≤ A) :
    3 ≤ interNucleonPairs A := by
  unfold interNucleonPairs
  have h6 : 6 ≤ A * (A - 1) := by
    have hA1 : 2 ≤ A - 1 := by omega
    exact Nat.mul_le_mul hA hA1
  omega

/-- The pair multiset has size $1$ (no ordering choice) **iff $A = 2$**. -/
theorem interNucleonPairs_eq_one_iff {A : ℕ} :
    interNucleonPairs A = 1 ↔ A = 2 := by
  constructor
  · intro h
    by_cases hlt : A < 3
    · have hcases : A = 0 ∨ A = 1 ∨ A = 2 := by omega
      rcases hcases with rfl | rfl | rfl
      · simp [interNucleonPairs] at h
      · simp [interNucleonPairs] at h
      · rfl
    · have h3 : 3 ≤ interNucleonPairs A := three_le_interNucleonPairs (by omega)
      omega
  · rintro rfl
    rfl

omit [CommRing R] in
/-- **Ordering-split obstruction (`jet-filtered-knot-factor.md` $A \ge 3$ finding)**:
    when two pair orderings $\omega_1, \omega_2$ produce distinct values
    `eval ω₁ ≠ eval ω₂`, no single scalar $j \in R$ represents all orderings. -/
theorem no_ordering_independent_value {Ord : Type*} (eval : Ord → R)
    (ω₁ ω₂ : Ord) (hne : eval ω₁ ≠ eval ω₂) :
    ¬ ∃ j : R, ∀ ω : Ord, eval ω = j := by
  rintro ⟨j, hj⟩
  exact hne ((hj ω₁).trans (hj ω₂).symm)

end CommRingJetAlgebra

/-! ## §2  Ordered-field normalized $q$-Plancherel wrappers (`QPlancherel.measure`) -/

section OrderedFieldJetWeights

variable (R : Type*) [Field R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The per-jet-level **Wedderburn weight** $w_\lambda = d_q(\lambda)^2 /
    Z_q(k)$ feeding the established per-level invariant $a_k$ (manuscript
    Part 1), realised as the canonical $q$-Plancherel measure over any
    ordered field `R`. -/
noncomputable def jetWedderburnWeight (Λ : Type) [QDimension Λ R]
    [HasPartitionFunction Λ R] (lam : Λ) (k : ℕ) : R :=
  measure (R := R) (Λ := Λ) lam k

/-- The jet Wedderburn weights are non-negative — an unconditional
    consequence of $q$-Plancherel positivity. -/
theorem jetWedderburnWeight_nonneg (Λ : Type) [QDimension Λ R]
    [HasPartitionFunction Λ R] (lam : Λ) (k : ℕ) :
    0 ≤ jetWedderburnWeight R Λ lam k :=
  measure_nonneg (R := R) (Λ := Λ) lam k

/-- Vanishing of the per-level jet weight on any partition with zero
    $q$-dimension $d_q(\lambda) = 0$. -/
theorem jetWeight_eq_zero_of_dq_zero (Λ : Type) [QDimension Λ R]
    [HasPartitionFunction Λ R] (lam : Λ) (k : ℕ)
    (hdq : (QDimension.dq lam : R) = 0) :
    jetWedderburnWeight R Λ lam k = 0 :=
  measure_eq_zero_of_dq_zero (R := R) (Λ := Λ) lam k hdq

/-- Rescaling the per-level jet weight by the partition function $Z_q(k)$
    recovers the squared $q$-dimension $d_q(\lambda)^2$. -/
theorem jetWeight_mul_partitionFunction (Λ : Type) [QDimension Λ R]
    [HasPartitionFunction Λ R] (lam : Λ) (k : ℕ) :
    HasPartitionFunction.Z (Λ := Λ) k * jetWedderburnWeight R Λ lam k =
      (QDimension.dq lam : R) ^ 2 :=
  measure_mul_partitionFunction (R := R) (Λ := Λ) lam k

end OrderedFieldJetWeights

/-! ## §3  §3b-cond Conjecture Carrier `jet_filtered_knot_factor` (no global instance) -/

/-- **Jet-filtered knot factor** $a(Z, N) = J_{\bar\beta}(q)$
    ([`conj:jet-filtered-knot-factor`](../../../quantum-observable-universe/mass-archimedean-realisation/jet-filtered-knot-factor.md)).

    Content-bearing §3b-cond carrier with no global instance (AGENTS.md §3b-tax,
    rule 13a): at $A = Z + N \ge 3$, `jonesQuotient` implicitly presupposes a
    canonical word-selection rule resolving the pair-multiset ordering ambiguity. -/
class jet_filtered_knot_factor (R : Type*) where
  /-- The Bethe–Weizsäcker knot factor $a(Z, N)$ multiplying the bulk binding. -/
  knotFactor : ℕ → ℕ → R
  /-- The Jones invariant $J_{\bar\beta}(q)$ of a canonically chosen nuclear quotient braid. -/
  jonesQuotient : ℕ → ℕ → R
  /-- **The conjecture** (Part 4): the BW knot factor equals the quotient-braid
      Jones invariant at every $(Z, N)$. -/
  factor_is_jones : ∀ Z N : ℕ, knotFactor Z N = jonesQuotient Z N

-- Per AGENTS.md §3b-tax & rule 13a we provide NO global instance.
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/jet-filtered-knot-factor.ts

namespace jet_filtered_knot_factor

/-- Conditional on `jet_filtered_knot_factor`, the difference between the
    per-nucleus factor and the quotient braid invariant vanishes at every $(Z, N)$. -/
theorem factor_sub_eq_zero {R : Type*} [AddGroup R]
    [h : jet_filtered_knot_factor R] (Z N : ℕ) :
    h.knotFactor Z N - h.jonesQuotient Z N = 0 :=
  sub_eq_zero.mpr (h.factor_is_jones Z N)

/-- Conditional on `jet_filtered_knot_factor`, any scalar multiple of the
    per-nucleus factor agrees with the corresponding multiple of the quotient invariant. -/
theorem weighted_factor_eq {R : Type*} [Mul R]
    [h : jet_filtered_knot_factor R] (w : R) (Z N : ℕ) :
    w * h.knotFactor Z N = w * h.jonesQuotient Z N := by
  rw [h.factor_is_jones Z N]

/-- Conditional on `jet_filtered_knot_factor`, differences of the per-nucleus
    factor across two $(Z, N)$ pairs match differences of the quotient invariant. -/
theorem factor_diff_eq {R : Type*} [AddGroup R]
    [h : jet_filtered_knot_factor R] (Z₁ N₁ Z₂ N₂ : ℕ) :
    h.knotFactor Z₁ N₁ - h.knotFactor Z₂ N₂ =
      h.jonesQuotient Z₁ N₁ - h.jonesQuotient Z₂ N₂ := by
  rw [h.factor_is_jones Z₁ N₁, h.factor_is_jones Z₂ N₂]

/-- Falsifiability witness: if two candidate tables disagree at some $(Z, N)$,
    no `jet_filtered_knot_factor` instance can simultaneously realise both. -/
theorem not_of_mismatch {R : Type*} (f g : ℕ → ℕ → R) (Z N : ℕ)
    (hne : f Z N ≠ g Z N) :
    ¬ ∃ h : jet_filtered_knot_factor R, h.knotFactor = f ∧ h.jonesQuotient = g := by
  rintro ⟨h, rfl, rfl⟩
  exact hne (h.factor_is_jones Z N)

/-- **Word-selection necessity (`A ≥ 3` ordering split)**: when two pair orderings
    $\omega_1, \omega_2$ at $(Z, N)$ evaluate to distinct invariants `eval ω₁ ≠ eval ω₂`,
    no `jet_filtered_knot_factor R` instance can equate `knotFactor Z N` with `eval ω`
    uniformly across all orderings $\omega$ — a canonical word rule is forced. -/
theorem not_ordering_uniform_instance {R Ord : Type*} (eval : Ord → R)
    (Z N : ℕ) (ω₁ ω₂ : Ord) (hne : eval ω₁ ≠ eval ω₂) :
    ¬ ∃ h : jet_filtered_knot_factor R, ∀ ω : Ord, h.jonesQuotient Z N = eval ω := by
  rintro ⟨h, h_all⟩
  exact hne ((h_all ω₁).symm.trans (h_all ω₂))

end jet_filtered_knot_factor

end QOU.BraidKnot
