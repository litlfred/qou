/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge`

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `Matrix`,
zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`, zero custom axioms) algebraic
bridge attacking all three open structural clauses of named choices `N5` and `N26` with zero
fitted parameters (`selected = "none"`):

1. **Section 1 (`N5` Koide $S_3 / C_3$ Singlet–Doublet Equipartition, $SO(2)$ Phase Blindness
   & Sharp Two-Rule Obstruction):**
   - For any zero-sum doublet `(d₁, d₂, d₃)` (`d₁ + d₂ + d₃ = 0`) and singlet `a` with
     `x_k = a + d_k`, proves the exact cleared Pythagorean split and Koide equipartition
     identity:
     `3 (x₁² + x₂² + x₃²) - 2 (x₁ + x₂ + x₃)² = 3 ((d₁² + d₂² + d₃²) - 3 a²)`,
     yielding `Q = 2/3 ↔ ‖doublet‖² = ‖singlet‖²`.
   - Proves the $C_3$-Fourier / circulant moment lock (`ω² + ω + 1 = 0 ⟹ Q = 2/3 ↔ 2 b₁ b₂ = a²`)
     and the exact real 2D doublet parameterization (`4(3∑x² - 2(∑x)²) = 18(c² + s² - 2a²)`),
     proving **`SO(2)` rotational invariance** of `Q = 2/3`: singlet–doublet equipartition
     uniquely fixes the radial amplitude `c² + s² = 2 a²` (`r = √2`) yet is identically blind
     to the Koide phase angle `θ_K` (explaining algebraically why `θ_K` stays open!).
   - Proves the exact cleared quadratic root law `(s_τ - 2(s_e + s_μ))² = 3(s_e² + s_μ² + 4 s_e s_μ)`,
     Vieta root identities, discriminant positivity, and the sharp two-rule separation bound
     `1369 m_μ < 100 m_τ` (`m_τ > 13.69 m_μ`, separating Koide from any single volume-rule
     `m_τ ≤ 2 m_μ` by more than `6.845×`).

2. **Section 2 (`N26` + `N18`/`N24` Passivity Sign Lock & Multi-Nucleon Mass-Direction Map):**
   - Proves over every `[LinearOrder R] [IsStrictOrderedRing R]` that the palindromic Borromean
     core `t(q, q⁻¹) = 3 - h⁴(q² + 1 + q⁻²)` is strictly positive and the Galois weight-sector
     difference `Δ_np(q, q⁻¹) = (q - q⁻¹) t(q, q⁻¹)` is strictly positive on `1 < q ≤ 6/5`
     and strictly negative on `5/6 ≤ q < 1`, matching the sign of the traced-volume fidelity
     split `N_uud(q) - N_udd(q) = (q² - 1)((q⁴ + q² + 1)² + q⁴)` across the entire patch.
   - Composes `N25` (`x = 1 / R`, proving `x_n < x_p ↔ R_p < R_n`) with `N18`/`N24` Verma
     passivity (`0 < x_n < x_p ≤ 1 ⟹ E(x_p) < E(x_n)`), proving that under the single
     monotone complexity-map premise `c · (R_n - R_p) = Δ_np(q, q⁻¹)` (`c > 0`), `m_n^strong > m_p^strong`
     holds iff `1 < q` on `5/6 ≤ q ≤ 6/5` (`q ≠ 1`).
   - Proves two **honest obstructions** (zero fake retirements): (i) an explicit anti-monotone
     reading countermodel (`c · (x_n - x_p) = Δ_np`) reverses the mass sign under the exact same
     `Δ_np > 0` and `N18` passivity; and (ii) electromagnetic Cottingham opposition `ΔE_EM < 0`
     makes the physical β-decay threshold `m_n > m_p + m_e` strictly stronger than `Δm_strong > 0`.

3. **Section 3 (`N5` + `N32` + `N37` Klein Four-Group `V_4 = ℤ₂^{N32} × ℤ₂^{N37}` & Neutrino
   Helicity Sign Bit):**
   - Formalizes the commuting Klein four-group action of `N32` (writhe mirror `(Q, w) ↦ (Q, -w)`)
     and `N37` (charge complementation `(Q, w) ↦ (-Q, w)`), with `CP = N32 ∘ N37 = N37 ∘ N32`.
   - Proves exact orbit separation: charged leptons `(±1, ±1)` have a free `V_4`-orbit of size `4`,
     whereas neutral leptons `(0, ±1)` (`σ₀^{±1}`) are fixed by `N37` (`actN37 ν = ν`), collapsing
     their orbit to size `2` with `actCP ν = actN32 ν = ν̄`.
   - Proves the exact helicity sign-dictionary reduction (`hel ε w = ε * w`, `ε² = 1`): flipping
     `ε ↦ -ε` is algebraically degenerate with `N32`, so once `N32` is fixed to `q > 1`,
     identifying `σ₀` (`w = +1`) with negative-helicity `ν_L` reduces to ONE single sign bit
     `ε = -1` (compared post-hoc to Goldhaber–Grodzins–Sunyar 1958).

-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252–254
-- Ref: [goldhaber1958] M. Goldhaber, L. Grodzins, A. W. Sunyar, Phys. Rev. 109 (1958) 1015–1017
-- Ref: [cottingham1963] W. N. Cottingham, Ann. Physics 25 (1963) 424–432
-/

set_option autoImplicit false

namespace QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge

/-! ## Constructive Ordered-Ring Helpers -/

private lemma pos_of_pos_mul_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb
  · exact hb
  · exfalso
    have hle : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb (le_of_lt ha)
    rw [mul_zero] at hle
    exact not_lt_of_ge hle hab

private lemma lt_of_sq_lt_sq_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (hsq : a ^ 2 < b ^ 2) : a < b := by
  rcases lt_or_ge a b with hlt | hge
  · exact hlt
  · exfalso
    have h1 : b * b ≤ a * b := mul_le_mul_of_nonneg_right hge hb
    have h2 : a * b ≤ a * a := mul_le_mul_of_nonneg_left hge ha
    have h3 : b ^ 2 ≤ a ^ 2 := by
      have : b * b ≤ a * a := le_trans h1 h2
      simpa [sq] using this
    exact not_lt_of_ge h3 hsq

private lemma sq_lt_sq_of_lt_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have hb : 0 < b := lt_of_le_of_lt ha hab
  have h1 : a * a ≤ a * b := mul_le_mul_of_nonneg_left (le_of_lt hab) ha
  have h2 : a * b < b * b := mul_lt_mul_of_pos_right hab hb
  have h3 : a * a < b * b := lt_of_le_of_lt h1 h2
  simpa [sq] using h3

private lemma pow_le_pow_of_le_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) : ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le_nonneg ha hab n
    have hb : 0 ≤ b := le_trans ha hab
    have h1 : a ^ n * a ≤ b ^ n * a := mul_le_mul_of_nonneg_right ih ha
    have h2 : b ^ n * a ≤ b ^ n * b := mul_le_mul_of_nonneg_left hab (pow_nonneg hb n)
    simpa [pow_succ] using le_trans h1 h2

/-! ## Section 1: `N5` Exact $S_3 / C_3$ Singlet–Doublet Equipartition, $SO(2)$ Phase Invariance & Two-Rule $m_\tau$ Law -/

/-- Cleared Koide defect `3(x₁² + x₂² + x₃²) - 2(x₁ + x₂ + x₃)²` over any `[CommRing R]`.
Vanishes identically when `Q = (x₁² + x₂² + x₃²) / (x₁ + x₂ + x₃)² = 2/3`. -/
def koideDefect3 {R : Type*} [CommRing R] (x₁ x₂ x₃ : R) : R :=
  3 * (x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2) - 2 * (x₁ + x₂ + x₃) ^ 2

/-- Squared norm of a triple `(v₁, v₂, v₃)` over `[CommRing R]`. -/
def tripleNormSq {R : Type*} [CommRing R] (v₁ v₂ v₃ : R) : R :=
  v₁ ^ 2 + v₂ ^ 2 + v₃ ^ 2

/-- **Pythagorean Singlet–Doublet Split (`S₃ / C₃`):**
For any singlet `a` and zero-sum doublet `(d₁, d₂, d₃)` (`d₁ + d₂ + d₃ = 0`), the shifted
triple `x_k = a + d_k` satisfies `x₁ + x₂ + x₃ = 3 a`, exact orthogonality
`a d₁ + a d₂ + a d₃ = 0`, and `‖x‖² = ‖a·1‖² + ‖d‖² = 3 a² + (d₁² + d₂² + d₃²)`. -/
theorem koide_singlet_doublet_pythagorean
    {R : Type*} [CommRing R] {a d₁ d₂ d₃ : R} (hd : d₁ + d₂ + d₃ = 0) :
    (a + d₁) + (a + d₂) + (a + d₃) = 3 * a ∧
    a * d₁ + a * d₂ + a * d₃ = 0 ∧
    tripleNormSq (a + d₁) (a + d₂) (a + d₃) =
      tripleNormSq a a a + tripleNormSq d₁ d₂ d₃ := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hd
  · linear_combination a * hd
  · unfold tripleNormSq
    linear_combination (2 * a) * hd

/-- **Exact Division-Free Koide Singlet–Doublet Equipartition Identity:**
Over every `[CommRing R]`, whenever `d₁ + d₂ + d₃ = 0`,
`3(x₁² + x₂² + x₃²) - 2(x₁ + x₂ + x₃)² = 3(‖d‖² - ‖a·1‖²) = 3((d₁² + d₂² + d₃²) - 3 a²)`. -/
theorem koide_defect_eq_three_doublet_sub_singlet
    {R : Type*} [CommRing R] {a d₁ d₂ d₃ : R} (hd : d₁ + d₂ + d₃ = 0) :
    koideDefect3 (a + d₁) (a + d₂) (a + d₃) =
      3 * (tripleNormSq d₁ d₂ d₃ - tripleNormSq a a a) := by
  unfold koideDefect3 tripleNormSq
  linear_combination (-6 * a - 2 * (d₁ + d₂ + d₃)) * hd

/-- **Ordered-Ring `Q = 2/3 ↔ ‖doublet‖² = ‖singlet‖²` Equivalence:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`, `Q = 2/3` holds iff the `S₃` doublet
squared norm equals the singlet squared norm `3 a²`. -/
theorem koide_iff_singlet_doublet_equipartition
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a d₁ d₂ d₃ : R} (hd : d₁ + d₂ + d₃ = 0) :
    koideDefect3 (a + d₁) (a + d₂) (a + d₃) = 0 ↔
      tripleNormSq d₁ d₂ d₃ = tripleNormSq a a a := by
  rw [koide_defect_eq_three_doublet_sub_singlet hd]
  constructor
  · intro h
    linarith
  · intro h
    rw [h, sub_self, mul_zero]

/-- **Exact `C₃`-Fourier / Circulant Equipartition Identity (`ω² + ω + 1 = 0`):**
For `x_k = a + b₁ ω^k + b₂ ω^{2k}` (`k = 0, 1, 2`) with `ω² + ω + 1 = 0`, the Fourier
doublet has zero sum, squared norm `6 b₁ b₂`, and Koide defect `9 (2 b₁ b₂ - a²)`. -/
theorem c3_fourier_circulant_koide_equipartition
    {R : Type*} [CommRing R] {a b₁ b₂ ω : R} (hω : ω ^ 2 + ω + 1 = 0) :
    let d₀ := b₁ + b₂
    let d₁ := b₁ * ω + b₂ * ω ^ 2
    let d₂ := b₁ * ω ^ 2 + b₂ * ω
    d₀ + d₁ + d₂ = 0 ∧
    tripleNormSq d₀ d₁ d₂ = 6 * b₁ * b₂ ∧
    koideDefect3 (a + d₀) (a + d₁) (a + d₂) = 9 * (2 * b₁ * b₂ - a ^ 2) := by
  dsimp only
  have hsum : (b₁ + b₂) + (b₁ * ω + b₂ * ω ^ 2) + (b₁ * ω ^ 2 + b₂ * ω) = 0 := by
    linear_combination (b₁ + b₂) * hω
  have hnorm :
      tripleNormSq (b₁ + b₂) (b₁ * ω + b₂ * ω ^ 2) (b₁ * ω ^ 2 + b₂ * ω) = 6 * b₁ * b₂ := by
    unfold tripleNormSq
    linear_combination
      ((b₁ ^ 2 + b₂ ^ 2) * (ω ^ 2 - ω + 1) + 4 * b₁ * b₂ * (ω - 1)) * hω
  refine ⟨hsum, hnorm, ?_⟩
  rw [koide_defect_eq_three_doublet_sub_singlet hsum, hnorm]
  unfold tripleNormSq
  ring

/-- **Real 2D Doublet Basis & Exact `SO(2)` Phase-Invariance of Koide `Q = 2/3`:**
Parameterizing any zero-sum doublet by `(c, s)` via `2 d₁ = 2 c`, `2 d₂ = -c + u`,
`2 d₃ = -c - u` with `u² = 3 s²` (encoding `√3 sin θ` purely in `[CommRing R]`):
1. `4 · koideDefect3 (a + d₁) (a + d₂) (a + d₃) = 18 (c² + s² - 2 a²)`;
2. Every `SO(2)` rotation `(c', s') = (c cos - s sin, c sin + s cos)` (`cos² + sin² = 1`)
   preserves `c'² + s'² = c² + s²` identically.
Hence `S₃` singlet–doublet equipartition pins the radial amplitude (`r² = 2`) yet is
structurally blind to the Koide phase angle `θ_K`. -/
theorem koide_real_doublet_and_so2_phase_invariance
    {R : Type*} [CommRing R] {a d₁ d₂ d₃ c s u cs sn : R}
    (hd₁ : 2 * d₁ = 2 * c) (hd₂ : 2 * d₂ = -c + u) (hd₃ : 2 * d₃ = -c - u)
    (hu : u ^ 2 = 3 * s ^ 2) (hrot : cs ^ 2 + sn ^ 2 = 1) :
    2 * (d₁ + d₂ + d₃) = 0 ∧
    4 * tripleNormSq d₁ d₂ d₃ = 6 * (c ^ 2 + s ^ 2) ∧
    4 * koideDefect3 (a + d₁) (a + d₂) (a + d₃) = 18 * (c ^ 2 + s ^ 2 - 2 * a ^ 2) ∧
    (c * cs - s * sn) ^ 2 + (c * sn + s * cs) ^ 2 = c ^ 2 + s ^ 2 := by
  have hsum2 : 2 * (d₁ + d₂ + d₃) = 0 := by
    linear_combination hd₁ + hd₂ + hd₃
  have hnorm4 : 4 * tripleNormSq d₁ d₂ d₃ = 6 * (c ^ 2 + s ^ 2) := by
    unfold tripleNormSq
    linear_combination
      (2 * d₁ + 2 * c) * hd₁ + (2 * d₂ - c + u) * hd₂ + (2 * d₃ - c - u) * hd₃ + 2 * hu
  have hdef4 :
      4 * koideDefect3 (a + d₁) (a + d₂) (a + d₃) = 18 * (c ^ 2 + s ^ 2 - 2 * a ^ 2) := by
    unfold koideDefect3
    have hnorm4' : 4 * (d₁ ^ 2 + d₂ ^ 2 + d₃ ^ 2) = 6 * (c ^ 2 + s ^ 2) := by
      simpa [tripleNormSq] using hnorm4
    have hsq : (2 * (d₁ + d₂ + d₃)) ^ 2 = 0 := by rw [hsum2]; ring
    linear_combination
      3 * hnorm4' + (-12 * a) * hsum2 - 2 * hsq
  have hso2 : (c * cs - s * sn) ^ 2 + (c * sn + s * cs) ^ 2 = c ^ 2 + s ^ 2 := by
    linear_combination (c ^ 2 + s ^ 2) * hrot
  exact ⟨hsum2, hnorm4, hdef4, hso2⟩

/-- **Exact Cleared Quadratic Root Law for `√m_τ` from `(√m_e, √m_μ)`:**
Over every `[CommRing R]`,
`koideDefect3 s_e s_μ s_τ = (s_τ - 2(s_e + s_μ))² - 3(s_e² + s_μ² + 4 s_e s_μ)`,
and Vieta's root pair (`st₁ + st₂ = 4(s_e + s_μ)`, `st₁ st₂ = s_e² + s_μ² - 4 s_e s_μ`)
solves `koideDefect3 = 0` identically. -/
theorem koide_quadratic_tau_root_and_vieta
    {R : Type*} [CommRing R] (se sm st : R) :
    koideDefect3 se sm st =
      (st - 2 * (se + sm)) ^ 2 - 3 * (se ^ 2 + sm ^ 2 + 4 * se * sm) ∧
    koideDefect3 se sm st =
      st ^ 2 - 4 * (se + sm) * st + (se ^ 2 + sm ^ 2 - 4 * se * sm) := by
  unfold koideDefect3
  exact ⟨by ring, by ring⟩

/-- **Strict Discriminant Positivity & Sharp Two-Rule Obstruction (`m_τ > 13.69 m_μ`):**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`, any strictly ordered positive Koide
triplet `0 < s_e < s_μ < s_τ` (`koideDefect3 s_e s_μ s_τ = 0`) satisfies:
1. `0 < 3(s_e² + s_μ² + 4 s_e s_μ)` (strictly positive discriminant);
2. `2(s_e + s_μ) < s_τ` (upper quadratic branch is forced by `s_μ < s_τ`);
3. `49 s_μ² < 4 s_τ²` (`m_τ > 12.25 m_μ`) and sharp `1369 s_μ² < 100 s_τ²` (`m_τ > 13.69 m_μ`),
   separating Koide from any single volume-rule `m_τ ≤ 2 m_μ` by more than `6.845×`. -/
theorem koide_two_rule_sharp_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {se sm st : R} (hse : 0 < se) (hsem : se < sm) (hmt : sm < st)
    (hk : koideDefect3 se sm st = 0) :
    0 < 3 * (se ^ 2 + sm ^ 2 + 4 * se * sm) ∧
    2 * (se + sm) < st ∧
    49 * sm ^ 2 < 4 * st ^ 2 ∧
    1369 * sm ^ 2 < 100 * st ^ 2 := by
  have hsm : 0 < sm := lt_trans hse hsem
  have hse_sq : 0 < se ^ 2 := pow_pos hse 2
  have hsm_sq : 0 < sm ^ 2 := pow_pos hsm 2
  have hsem_prod : 0 < se * sm := mul_pos hse hsm
  have hdisc : 0 < 3 * (se ^ 2 + sm ^ 2 + 4 * se * sm) := by linarith
  have hq : (st - 2 * (se + sm)) ^ 2 = 3 * (se ^ 2 + sm ^ 2 + 4 * se * sm) := by
    have hid := (koide_quadratic_tau_root_and_vieta se sm st).1
    linear_combination hk - hid
  -- Prove upper branch `2*(se + sm) < st`: otherwise `st ≤ 2*(se + sm)`, so
  -- `0 ≤ 2*(se + sm) - st < 2*se + sm` (since `sm < st`), giving
  -- `(2*(se+sm) - st)^2 < (2*se + sm)^2 < 3*(se^2 + sm^2 + 4*se*sm)`, contradiction!
  have hupper : 2 * (se + sm) < st := by
    rcases lt_or_ge (2 * (se + sm)) st with hlt | hge
    · exact hlt
    · exfalso
      have hd_nonneg : 0 ≤ 2 * (se + sm) - st := by linarith
      have hd_lt : 2 * (se + sm) - st < 2 * se + sm := by linarith
      have hsq1 : (2 * (se + sm) - st) ^ 2 < (2 * se + sm) ^ 2 :=
        sq_lt_sq_of_lt_nonneg hd_nonneg hd_lt
      have hsq_eq : (2 * (se + sm) - st) ^ 2 = (st - 2 * (se + sm)) ^ 2 := by ring
      have hse_lt_sm_sq : se ^ 2 < sm ^ 2 := sq_lt_sq_of_lt_nonneg (le_of_lt hse) hsem
      have hsq2 : (2 * se + sm) ^ 2 < 3 * (se ^ 2 + sm ^ 2 + 4 * se * sm) := by
        have : (3 * (se ^ 2 + sm ^ 2 + 4 * se * sm)) - (2 * se + sm) ^ 2 =
            2 * sm ^ 2 - se ^ 2 + 8 * se * sm := by ring
        linarith
      linarith
  have hdiff_pos : 0 < st - 2 * (se + sm) := by linarith
  -- Sharp bound: `(17 * sm)^2 = 289 * sm^2 < 300 * sm^2 < 100 * 3 * (se^2 + sm^2 + 4*se*sm)`
  have h17_sq : (17 * sm) ^ 2 < (10 * (st - 2 * (se + sm))) ^ 2 := by
    have h1 : (10 * (st - 2 * (se + sm))) ^ 2 = 100 * (3 * (se ^ 2 + sm ^ 2 + 4 * se * sm)) := by
      calc (10 * (st - 2 * (se + sm))) ^ 2 = 100 * (st - 2 * (se + sm)) ^ 2 := by ring
        _ = 100 * (3 * (se ^ 2 + sm ^ 2 + 4 * se * sm)) := by rw [hq]
    have h2 : (17 * sm) ^ 2 = 289 * sm ^ 2 := by ring
    linarith
  have h17 : 17 * sm < 10 * (st - 2 * (se + sm)) :=
    lt_of_sq_lt_sq_nonneg (by linarith) (by linarith) h17_sq
  have h37 : 37 * sm < 10 * st := by linarith
  have h7 : 7 * sm < 2 * st := by linarith
  have h49 : 49 * sm ^ 2 < 4 * st ^ 2 := by
    have hs := sq_lt_sq_of_lt_nonneg (by linarith : (0 : R) ≤ 7 * sm) h7
    calc 49 * sm ^ 2 = (7 * sm) ^ 2 := by ring
      _ < (2 * st) ^ 2 := hs
      _ = 4 * st ^ 2 := by ring
  have h1369 : 1369 * sm ^ 2 < 100 * st ^ 2 := by
    have hs := sq_lt_sq_of_lt_nonneg (by linarith : (0 : R) ≤ 37 * sm) h37
    calc 1369 * sm ^ 2 = (37 * sm) ^ 2 := by ring
      _ < (10 * st) ^ 2 := hs
      _ = 100 * st ^ 2 := by ring
  exact ⟨hdisc, hupper, h49, h1369⟩

/-! ## Section 2: `N26` + `N18`/`N24` Passivity Sign Lock & Multi-Nucleon Mass-Direction Map -/

/-- Palindromic Borromean core `t(q, q⁻¹) = 3 - (q - q⁻¹)⁴ (q² + 1 + q⁻²)` over `[CommRing R]`. -/
def borromeanCore {R : Type*} [CommRing R] (q qi : R) : R :=
  3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2)

/-- Borromean Galois weight-sector trace difference `Δ_np(q, q⁻¹) = (q - q⁻¹) · t(q, q⁻¹)`. -/
def borromeanDeltaNP {R : Type*} [CommRing R] (q qi : R) : R :=
  (q - qi) * borromeanCore q qi

/-- Cleared traced-volume quark-ordering fidelity difference `N_uud(q) - N_udd(q)` from
`def:neutron-proton-mass-splitting`. -/
def tracedVolDiff {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 - 1) * ((q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4)

/-- **Exact `[CommRing R]` Borromean Core & Galois Anti-Symmetry Identities:**
For `q * qᵢ = 1`, `h = q - qᵢ`:
1. `borromeanCore q qᵢ = 3 - h⁴ (h² + 3)`;
2. `q⁶ · borromeanCore q qᵢ = 3 q⁶ - (q² - 1)⁴ (q⁴ + q² + 1)`;
3. `borromeanCore qᵢ q = borromeanCore q qᵢ` (bar-even);
4. `borromeanDeltaNP qᵢ q = -borromeanDeltaNP q qᵢ` (bar-odd). -/
theorem borromean_core_and_delta_identities
    {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    borromeanCore q qi = 3 - (q - qi) ^ 4 * ((q - qi) ^ 2 + 3) ∧
    q ^ 6 * borromeanCore q qi = 3 * q ^ 6 - (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) ∧
    borromeanCore qi q = borromeanCore q qi ∧
    borromeanDeltaNP qi q = -borromeanDeltaNP q qi := by
  have h1 : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by
    linear_combination 2 * hq
  have h2 : q * (q - qi) = q ^ 2 - 1 := by
    linear_combination -hq
  have h3 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    calc q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + (q * qi) ^ 2 := by ring
      _ = q ^ 4 + q ^ 2 + 1 := by rw [hq]; ring
  have hcore_even : borromeanCore qi q = borromeanCore q qi := by
    unfold borromeanCore
    ring
  refine ⟨?_, ?_, hcore_even, ?_⟩
  · unfold borromeanCore
    rw [h1]
  · unfold borromeanCore
    calc q ^ 6 * (3 - (q - qi) ^ 4 * (q ^ 2 + 1 + qi ^ 2))
        = 3 * q ^ 6 - (q * (q - qi)) ^ 4 * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) := by ring
      _ = 3 * q ^ 6 - (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by rw [h2, h3]
  · unfold borromeanDeltaNP
    rw [hcore_even]
    ring

/-- **Strict Positivity of Borromean `t(q, q⁻¹)` and `Δ_np(q, q⁻¹)` on `1 < q ≤ 6/5`:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]` with `q * qᵢ = 1`, `1 < q`, `5 q ≤ 6`:
`0 < borromeanCore q qᵢ`, `0 < borromeanDeltaNP q qᵢ`, and `0 < tracedVolDiff q`. -/
theorem borromean_delta_np_pos_on_patch
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h1 : 1 < q) (h65 : 5 * q ≤ 6) :
    0 < borromeanCore q qi ∧
    0 < borromeanDeltaNP q qi ∧
    0 < tracedVolDiff q := by
  have hq0 : 0 < q := lt_trans zero_lt_one h1
  have hqi0 : 0 < qi := pos_of_pos_mul_pos hq0 (by rw [hq]; exact zero_lt_one)
  -- `25 * (q^2 - 1) = (5q - 5)(5q + 5) ≤ 1 * 11 = 11`
  have h5q_sub_nonneg : (0 : R) ≤ 5 * q - 5 := by linarith
  have h5q_sub_le : 5 * q - 5 ≤ 1 := by linarith
  have h5q_add_nonneg : (0 : R) ≤ 5 * q + 5 := by linarith
  have h5q_add_le : 5 * q + 5 ≤ 11 := by linarith
  have h25q2_sub : 25 * (q ^ 2 - 1) ≤ 11 := by
    have hprod : (5 * q - 5) * (5 * q + 5) ≤ 1 * 11 :=
      le_trans (mul_le_mul_of_nonneg_right h5q_sub_le h5q_add_nonneg)
        (mul_le_mul_of_nonneg_left h5q_add_le (by norm_num : (0 : R) ≤ 1))
    linarith
  have hq2_sub_nonneg : (0 : R) ≤ q ^ 2 - 1 := by
    have : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
    linarith
  have h25_4 : (25 * (q ^ 2 - 1)) ^ 4 ≤ (11 : R) ^ 4 :=
    pow_le_pow_of_le_nonneg (by linarith) h25q2_sub 4
  -- `625 * (q^4 + q^2 + 1) = (5q)^4 + 25*(5q)^2 + 625 ≤ 6^4 + 25*6^2 + 625 = 2821`
  have h5q_nonneg : (0 : R) ≤ 5 * q := by linarith
  have h5q2 : (5 * q) ^ 2 ≤ (6 : R) ^ 2 := pow_le_pow_of_le_nonneg h5q_nonneg h65 2
  have h5q4 : (5 * q) ^ 4 ≤ (6 : R) ^ 4 := pow_le_pow_of_le_nonneg h5q_nonneg h65 4
  have h625_poly : 625 * (q ^ 4 + q ^ 2 + 1) ≤ 2821 := by
    have : 625 * (q ^ 4 + q ^ 2 + 1) = (5 * q) ^ 4 + 25 * (5 * q) ^ 2 + 625 := by ring
    linarith
  have hpoly_nonneg : (0 : R) ≤ 625 * (q ^ 4 + q ^ 2 + 1) := by
    have hq2_nn : (0 : R) ≤ q ^ 2 := sq_nonneg q
    have hq4_nn : (0 : R) ≤ q ^ 4 := pow_nonneg (le_of_lt hq0) 4
    linarith
  have hprod_bound :
      (25 * (q ^ 2 - 1)) ^ 4 * (625 * (q ^ 4 + q ^ 2 + 1)) ≤ (11 : R) ^ 4 * 2821 :=
    le_trans (mul_le_mul_of_nonneg_right h25_4 hpoly_nonneg)
      (mul_le_mul_of_nonneg_left h625_poly (by norm_num : (0 : R) ≤ (11 : R) ^ 4))
  -- Clear `25^4 * 625 = 244140625`; `11^4 * 2821 = 41302261 < 732421875 = 3 * 244140625 < 3 * 244140625 * q^6`
  have hq6_ge1 : (1 : R) ≤ q ^ 6 := by
    simpa using pow_le_pow_of_le_nonneg (by norm_num : (0 : R) ≤ 1) (le_of_lt h1) 6
  have hcleared_pos : 0 < 3 * q ^ 6 - (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) := by
    have hbig :
        (0 : R) < 244140625 * (3 * q ^ 6 - (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1)) := by
      have hrew :
          244140625 * ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1)) =
            (25 * (q ^ 2 - 1)) ^ 4 * (625 * (q ^ 4 + q ^ 2 + 1)) := by ring
      have hnum : (11 : R) ^ 4 * 2821 = 41302261 := by norm_num
      linarith
    exact pos_of_pos_mul_pos (by norm_num : (0 : R) < 244140625) hbig
  have hq6_pos : 0 < q ^ 6 := pow_pos hq0 6
  have hid := (borromean_core_and_delta_identities hq).2.1
  have hcore_pos : 0 < borromeanCore q qi :=
    pos_of_pos_mul_pos hq6_pos (by rw [hid]; exact hcleared_pos)
  have hh_pos : 0 < q - qi := by
    have hmul : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq
    have hq2_gt1 : 0 < q ^ 2 - 1 := by
      have : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
      linarith
    exact pos_of_pos_mul_pos hq0 (by rw [hmul]; exact hq2_gt1)
  have hdelta_pos : 0 < borromeanDeltaNP q qi := mul_pos hh_pos hcore_pos
  have htv_pos : 0 < tracedVolDiff q := by
    unfold tracedVolDiff
    have hq2_gt1 : 0 < q ^ 2 - 1 := by
      have : (1 : R) ^ 2 < q ^ 2 := sq_lt_sq_of_lt_nonneg (by norm_num) h1
      linarith
    have hsos : 0 < (q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4 := by
      have h1_nn : (0 : R) ≤ (q ^ 4 + q ^ 2 + 1) ^ 2 := sq_nonneg _
      have hq4_p : 0 < q ^ 4 := pow_pos hq0 4
      linarith
    exact mul_pos hq2_gt1 hsos
  exact ⟨hcore_pos, hdelta_pos, htv_pos⟩

/-- **Strict Negativity on the Mirror Patch `5/6 ≤ q < 1`:**
Under Galois swap `q ↔ q⁻¹`, `borromeanDeltaNP q qᵢ < 0` and `tracedVolDiff q < 0` on
`5/6 ≤ q < 1`. -/
theorem borromean_delta_np_neg_on_mirror_patch
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (h56 : 5 ≤ 6 * q) (hlt1 : q < 1) :
    0 < borromeanCore q qi ∧
    borromeanDeltaNP q qi < 0 ∧
    tracedVolDiff q < 0 := by
  have hq0 : 0 < q := by linarith
  have hqi_sym : qi * q = 1 := by rw [mul_comm]; exact hq
  have hqi_gt1 : 1 < qi := by
    have hmul : q * (qi - 1) = 1 - q := by linear_combination hq
    have : 0 < qi - 1 := pos_of_pos_mul_pos hq0 (by rw [hmul]; linarith)
    linarith
  have h5qi_le6 : 5 * qi ≤ 6 := by
    have hmul : q * (6 - 5 * qi) = 6 * q - 5 := by linear_combination -5 * hq
    rcases lt_or_ge (6 - 5 * qi) 0 with hneg | hnn
    · exfalso
      have : q * (6 - 5 * qi) < 0 := mul_neg_of_pos_of_neg hq0 hneg
      linarith
    · linarith
  obtain ⟨hcore_qi, hdelta_qi, _⟩ := borromean_delta_np_pos_on_patch hqi_sym hqi_gt1 h5qi_le6
  obtain ⟨_, _, heven, hodd⟩ := borromean_core_and_delta_identities hq
  have htv_neg : tracedVolDiff q < 0 := by
    unfold tracedVolDiff
    have hq2_lt1 : q ^ 2 - 1 < 0 := by
      have : q ^ 2 < (1 : R) ^ 2 := sq_lt_sq_of_lt_nonneg (le_of_lt hq0) hlt1
      linarith
    have hsos : 0 < (q ^ 4 + q ^ 2 + 1) ^ 2 + q ^ 4 := by
      have h1_nn : (0 : R) ≤ (q ^ 4 + q ^ 2 + 1) ^ 2 := sq_nonneg _
      have hq4_p : 0 < q ^ 4 := pow_pos hq0 4
      linarith
    exact mul_neg_of_neg_of_pos hq2_lt1 hsos
  exact ⟨by rw [← heven]; exact hcore_qi, by linarith [hodd], htv_neg⟩

/-- **`N25` Fidelity Inversion Equivalence (`x = 1 / R`):**
For positive trace complexities `R_n, R_p > 0` with inverse fidelities `R_n x_n = 1` and
`R_p x_p = 1`, we have `R_n R_p (x_p - x_n) = R_n - R_p`, hence `x_n < x_p ↔ R_p < R_n`. -/
theorem n25_fidelity_inversion_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Rn Rp xn xp : R} (hRn : 0 < Rn) (hRp : 0 < Rp)
    (hxn : Rn * xn = 1) (hxp : Rp * xp = 1) :
    Rn * Rp * (xp - xn) = Rn - Rp ∧ (xn < xp ↔ Rp < Rn) := by
  have hid : Rn * Rp * (xp - xn) = Rn - Rp := by
    linear_combination Rn * hxp - Rp * hxn
  have hprod : 0 < Rn * Rp := mul_pos hRn hRp
  refine ⟨hid, ?_⟩
  constructor
  · intro hlt
    have : 0 < Rn * Rp * (xp - xn) := mul_pos hprod (by linarith)
    linarith
  · intro hlt
    have : 0 < xp - xn := pos_of_pos_mul_pos hprod (by rw [hid]; linarith)
    linarith

/-- **`N18` + `N24` Vacuum-Passive Excitation Functional:**
Zero on the unknot vacuum (`x = 1`), strictly decreasing in slot fidelity `x ∈ (0, 1]`. -/
structure N18PassiveExcitation (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  energy : R → R
  vacuum_zero : energy 1 = 0
  strict_antitone : ∀ {x y : R}, 0 < x → x < y → y ≤ 1 → energy y < energy x

/-- **Single-Premise Multi-Nucleon Mass-Direction Structure (Zero-Instance!):**
Isolates the irreducible monotone trace-to-complexity premise linking `Δ_np(q, q⁻¹)` to
`R_n - R_p` (NEVER instantiated as a global `instance`). -/
structure N26MassDirectionPremise (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  qi : R
  hq : q * qi = 1
  Rn : R
  Rp : R
  xn : R
  xp : R
  c : R
  hc_pos : 0 < c
  hRn_ge1 : 1 ≤ Rn
  hRp_ge1 : 1 ≤ Rp
  hxn : Rn * xn = 1
  hxp : Rp * xp = 1
  monotone_complexity_map : c * (Rn - Rp) = borromeanDeltaNP q qi

/-- **`N26` + `N25` + `N18`/`N24` Passivity Mass-Direction Sign Lock:**
On the ambient/mirror patch `5/6 ≤ q ≤ 6/5` (`q ≠ 1`), combining `N26MassDirectionPremise`
with `N25` (`x = 1 / R`) and ANY `N18PassiveExcitation` functional uniquely locks:
- `1 < q ⟹ E(x_p) < E(x_n)` (`m_p^strong < m_n^strong`, neutron heavier);
- `q < 1 ⟹ E(x_n) < E(x_p)` (`m_n^strong < m_p^strong`, proton heavier). -/
theorem n26_n18_passivity_mass_direction_sign_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : N26MassDirectionPremise R) (E : N18PassiveExcitation R)
    (h56 : 5 ≤ 6 * P.q) (h65 : 5 * P.q ≤ 6) (hne : P.q ≠ 1) :
    (1 < P.q → 0 ≤ E.energy P.xp ∧ E.energy P.xp < E.energy P.xn) ∧
    (P.q < 1 → 0 ≤ E.energy P.xn ∧ E.energy P.xn < E.energy P.xp) ∧
    (E.energy P.xp < E.energy P.xn ↔ 1 < P.q) := by
  have hRn0 : 0 < P.Rn := lt_of_lt_of_le zero_lt_one P.hRn_ge1
  have hRp0 : 0 < P.Rp := lt_of_lt_of_le zero_lt_one P.hRp_ge1
  have hxn0 : 0 < P.xn := pos_of_pos_mul_pos hRn0 (by rw [P.hxn]; exact zero_lt_one)
  have hxp0 : 0 < P.xp := pos_of_pos_mul_pos hRp0 (by rw [P.hxp]; exact zero_lt_one)
  have hxn_le1 : P.xn ≤ 1 := by
    have hmul : P.Rn * (1 - P.xn) = P.Rn - 1 := by linear_combination -P.hxn
    rcases lt_or_ge (1 - P.xn) 0 with hneg | hnn
    · exfalso; have := mul_neg_of_pos_of_neg hRn0 hneg; linarith [P.hRn_ge1]
    · linarith
  have hxp_le1 : P.xp ≤ 1 := by
    have hmul : P.Rp * (1 - P.xp) = P.Rp - 1 := by linear_combination -P.hxp
    rcases lt_or_ge (1 - P.xp) 0 with hneg | hnn
    · exfalso; have := mul_neg_of_pos_of_neg hRp0 hneg; linarith [P.hRp_ge1]
    · linarith
  have hE_xp_nn : 0 ≤ E.energy P.xp := by
    rcases eq_or_lt_of_le hxp_le1 with heq | hlt
    · rw [heq, E.vacuum_zero]
    · have := E.strict_antitone hxp0 hlt le_rfl; rw [E.vacuum_zero] at this; exact le_of_lt this
  have hE_xn_nn : 0 ≤ E.energy P.xn := by
    rcases eq_or_lt_of_le hxn_le1 with heq | hlt
    · rw [heq, E.vacuum_zero]
    · have := E.strict_antitone hxn0 hlt le_rfl; rw [E.vacuum_zero] at this; exact le_of_lt this
  have hgt : 1 < P.q → 0 ≤ E.energy P.xp ∧ E.energy P.xp < E.energy P.xn := by
    intro h1
    have hdel : 0 < borromeanDeltaNP P.q P.qi :=
      (borromean_delta_np_pos_on_patch P.hq h1 h65).2.1
    have hdiff : 0 < P.Rn - P.Rp :=
      pos_of_pos_mul_pos P.hc_pos (by rw [P.monotone_complexity_map]; exact hdel)
    have hlt_x : P.xn < P.xp :=
      (n25_fidelity_inversion_iff hRn0 hRp0 P.hxn P.hxp).2.mpr (by linarith)
    exact ⟨hE_xp_nn, E.strict_antitone hxn0 hlt_x hxp_le1⟩
  have hlt : P.q < 1 → 0 ≤ E.energy P.xn ∧ E.energy P.xn < E.energy P.xp := by
    intro h1
    have hdel : borromeanDeltaNP P.q P.qi < 0 :=
      (borromean_delta_np_neg_on_mirror_patch P.hq h56 h1).2.1
    have hdiff : 0 < P.Rp - P.Rn :=
      pos_of_pos_mul_pos P.hc_pos (by
        have : P.c * (P.Rp - P.Rn) = -borromeanDeltaNP P.q P.qi := by
          linear_combination -P.monotone_complexity_map
        linarith)
    have hlt_x : P.xp < P.xn :=
      (n25_fidelity_inversion_iff hRp0 hRn0 P.hxp P.hxn).2.mpr (by linarith)
    exact ⟨hE_xn_nn, E.strict_antitone hxp0 hlt_x hxn_le1⟩
  refine ⟨hgt, hlt, ?_⟩
  constructor
  · intro hE
    rcases lt_or_gt_of_ne hne with hq_lt | hq_gt
    · exfalso; exact not_lt_of_gt hE (hlt hq_lt).2
    · exact hq_gt
  · intro h1; exact (hgt h1).2

/-- **Honest Obstruction 1 (Anti-Monotone Trace Reading Countermodel):**
Without the monotone complexity-map premise `c · (R_n - R_p) = Δ_np`, reading `Δ_np > 0`
directly as a higher neutron fidelity (`c · (x_n - x_p) = Δ_np > 0`) reverses the mass
direction to `E(x_n) < E(x_p)` (`m_n < m_p`) under the EXACT same `Δ_np > 0` and `N18`
passivity! -/
theorem n26_anti_monotone_countermodel_obstruction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E : N18PassiveExcitation R) {q qi xn xp c : R}
    (hq : q * qi = 1) (h1 : 1 < q) (h65 : 5 * q ≤ 6)
    (hc : 0 < c) (hxp0 : 0 < xp) (hxn_le1 : xn ≤ 1)
    (hanti : c * (xn - xp) = borromeanDeltaNP q qi) :
    0 < borromeanDeltaNP q qi ∧ E.energy xn < E.energy xp := by
  have hdel := (borromean_delta_np_pos_on_patch hq h1 h65).2.1
  have hdx : 0 < xn - xp := pos_of_pos_mul_pos hc (by rw [hanti]; exact hdel)
  exact ⟨hdel, E.strict_antitone hxp0 (by linarith) hxn_le1⟩

/-- **Honest Obstruction 2 (Electromagnetic Cottingham Margin Necessity for `β⁻` Decay):**
Because intra-nucleon electromagnetic energy opposes neutron heaviness (`ΔE_EM < 0`),
free-neutron `β⁻` decay (`m_n > m_p + m_e`) strictly requires `Δm_strong > m_e - ΔE_EM > m_e > 0`,
which is strictly stronger than sign positivity `Δm_strong > 0`. -/
theorem n26_beta_threshold_margin_necessity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dm_strong dE_em me : R} (hem : dE_em < 0) (hme : 0 < me) :
    (dm_strong + dE_em > me ↔ dm_strong > me - dE_em) ∧
    (dm_strong + dE_em > me → me < dm_strong ∧ 0 < dm_strong) := by
  constructor
  · constructor <;> intro h <;> linarith
  · intro h; exact ⟨by linarith, by linarith⟩

/-! ## Section 3: `N5` + `N32` + `N37` Klein Four-Group `V₄ = ℤ₂^{N32} × ℤ₂^{N37}` & Neutrino Helicity Sign Bit -/

/-- Minimal lepton-multiplet state recording electric charge `qCharge` and braid/unknot
framing writhe `writhe` over `[CommRing R]`. -/
structure LeptonState (R : Type*) where
  qCharge : R
  writhe : R
  deriving DecidableEq

/-- `N32` mirror / deck involution (`σ ↦ σ⁻¹`, `q ↦ q⁻¹`): flips writhe while preserving charge. -/
def actN32 {R : Type*} [CommRing R] (s : LeptonState R) : LeptonState R :=
  ⟨s.qCharge, -s.writhe⟩

/-- `N37` complementation (`S ↦ Sᶜ` on `Λ(5)`): flips electric charge while preserving writhe. -/
def actN37 {R : Type*} [CommRing R] (s : LeptonState R) : LeptonState R :=
  ⟨-s.qCharge, s.writhe⟩

/-- Combined antiparticle `CP` map `N32 ∘ N37`: negates both electric charge and writhe. -/
def actCP {R : Type*} [CommRing R] (s : LeptonState R) : LeptonState R :=
  ⟨-s.qCharge, -s.writhe⟩

/-- **Exact Klein Four-Group `V₄ = ℤ₂^{N32} × ℤ₂^{N37}` Laws & Quadratic Invariants:**
Over every `[CommRing R]`:
1. `actN32`, `actN37`, `actCP` are involutions;
2. `actN32 ∘ actN37 = actN37 ∘ actN32 = actCP`;
3. `qCharge²` and `writhe²` are invariant under all four elements of `V₄`;
4. `qCharge * writhe` is `CP`-invariant and odd under both `N32` and `N37`. -/
theorem v4_klein_four_group_laws_and_invariants
    {R : Type*} [CommRing R] (s : LeptonState R) :
    actN32 (actN32 s) = s ∧
    actN37 (actN37 s) = s ∧
    actCP (actCP s) = s ∧
    actN32 (actN37 s) = actCP s ∧
    actN37 (actN32 s) = actCP s ∧
    (actN32 s).qCharge ^ 2 = s.qCharge ^ 2 ∧
    (actN37 s).qCharge ^ 2 = s.qCharge ^ 2 ∧
    (actN32 s).writhe ^ 2 = s.writhe ^ 2 ∧
    (actN37 s).writhe ^ 2 = s.writhe ^ 2 ∧
    (actCP s).qCharge * (actCP s).writhe = s.qCharge * s.writhe ∧
    (actN32 s).qCharge * (actN32 s).writhe = -(s.qCharge * s.writhe) ∧
    (actN37 s).qCharge * (actN37 s).writhe = -(s.qCharge * s.writhe) := by
  cases s with
  | mk q w =>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [actN32]
    · simp [actN37]
    · simp [actCP]
    · simp [actN32, actN37, actCP]
    · simp [actN32, actN37, actCP]
    · simp [actN32]
    · simp [actN37]
    · simp [actN32]
    · simp [actN37]
    · simp [actCP]
    · simp [actN32]
    · simp [actN37]

/-- Canonical `(e⁻, e⁺, ν, ν̄)` multiplet over `[CommRing R]`. -/
def stateElectron {R : Type*} [CommRing R] : LeptonState R := ⟨-1, 1⟩
def statePositron {R : Type*} [CommRing R] : LeptonState R := ⟨1, -1⟩
def stateNeutrino {R : Type*} [CommRing R] : LeptonState R := ⟨0, 1⟩
def stateAntineutrino {R : Type*} [CommRing R] : LeptonState R := ⟨0, -1⟩

/-- **Exact Charged-vs-Neutral Orbit Dichotomy (`4` vs `2`):**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`:
1. `actCP e⁻ = e⁺`, and the four `V₄`-images `{e⁻, N32(e⁻), N37(e⁻), CP(e⁻)}` are pairwise
   distinct (free orbit of size `4`);
2. On the unknot neutrino `ν = (0, +1)`, **`N37` acts trivially** (`actN37 ν = ν`), so
   `actCP ν = actN32 ν = ν̄` with `ν ≠ ν̄` (orbit collapses to size `2`).
Thus electric-charge convention `N37` cannot distinguish `ν` (`σ₀`) from `ν̄` (`σ₀⁻¹`). -/
theorem charged_vs_neutral_v4_orbit_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    actCP (stateElectron (R := R)) = statePositron ∧
    stateElectron (R := R) ≠ actN32 stateElectron ∧
    stateElectron (R := R) ≠ actN37 stateElectron ∧
    stateElectron (R := R) ≠ actCP stateElectron ∧
    actN32 (stateElectron (R := R)) ≠ actN37 stateElectron ∧
    actN32 (stateElectron (R := R)) ≠ actCP stateElectron ∧
    actN37 (stateElectron (R := R)) ≠ actCP stateElectron ∧
    actN37 (stateNeutrino (R := R)) = stateNeutrino ∧
    actCP (stateNeutrino (R := R)) = stateAntineutrino ∧
    actN32 (stateNeutrino (R := R)) = stateAntineutrino ∧
    stateNeutrino (R := R) ≠ stateAntineutrino := by
  have hne_neg1_1 : (-1 : R) ≠ 1 := by intro h; linarith
  have hne_1_neg1 : (1 : R) ≠ -1 := by intro h; linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [actCP, stateElectron, statePositron]
  · intro h; simp [actN32, stateElectron] at h; exact hne_1_neg1 h
  · intro h; simp [actN37, stateElectron] at h; exact hne_neg1_1 h
  · intro h; simp [actCP, stateElectron] at h; exact hne_neg1_1 h.1
  · intro h; simp [actN32, actN37, stateElectron] at h; exact hne_neg1_1 h
  · intro h; simp [actN32, actCP, stateElectron] at h; exact hne_neg1_1 h
  · intro h; simp [actN37, actCP, stateElectron] at h; exact hne_1_neg1 h
  · simp [actN37, stateNeutrino]
  · simp [actCP, stateNeutrino, stateAntineutrino]
  · simp [actN32, stateNeutrino, stateAntineutrino]
  · intro h; simp [stateNeutrino, stateAntineutrino] at h; exact hne_1_neg1 h

/-- Linear writhe-to-helicity sign dictionary `hel ε w = ε * w`. -/
def helicityOfWrithe {R : Type*} [CommRing R] (ε w : R) : R := ε * w

/-- **Exact Single-Sign-Bit Reduction for the Neutrino Helicity Dictionary:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`, for any sign bit `ε` with `ε² = 1`:
1. `ε = 1 ∨ ε = -1`;
2. `N32` always flips helicity (`hel ε (N32 s).writhe = -hel ε s.writhe`);
3. Flipping the sign dictionary `ε ↦ -ε` is identically degenerate with applying `N32`
   (`hel (-ε) (N32 s).writhe = hel ε s.writhe`);
4. Fixing `hel ε (+1) = -1` (reading `σ₀` framing `+1` as negative-helicity `ν_L`) uniquely
   forces `ε = -1` and `hel (-1) (-1) = +1` (`ν̄_R`). -/
theorem neutrino_helicity_single_sign_bit_reduction
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ε : R} (hε : ε ^ 2 = 1) (s : LeptonState R) :
    (ε = 1 ∨ ε = -1) ∧
    helicityOfWrithe ε (actN32 s).writhe = -helicityOfWrithe ε s.writhe ∧
    helicityOfWrithe (-ε) (actN32 s).writhe = helicityOfWrithe ε s.writhe ∧
    (helicityOfWrithe ε (stateNeutrino (R := R)).writhe = -1 ↔ ε = -1) ∧
    helicityOfWrithe (-1 : R) (stateAntineutrino (R := R)).writhe = 1 := by
  have hfac : (ε - 1) * (ε + 1) = 0 := by linear_combination hε
  have hbit : ε = 1 ∨ ε = -1 := by
    rcases lt_trichotomy ε 1 with hlt | heq | hgt
    · rcases lt_trichotomy ε (-1) with hlt' | heq' | hgt'
      · exfalso
        have hpos : 0 < (1 - ε) * (-1 - ε) := mul_pos (by linarith) (by linarith)
        have : (1 - ε) * (-1 - ε) = (ε - 1) * (ε + 1) := by ring
        linarith
      · exact Or.inr heq'
      · exfalso
        have hneg : (ε - 1) * (ε + 1) < 0 := mul_neg_of_neg_of_pos (by linarith) (by linarith)
        linarith
    · exact Or.inl heq
    · exfalso
      have hpos : 0 < (ε - 1) * (ε + 1) := mul_pos (by linarith) (by linarith)
      linarith
  refine ⟨hbit, ?_, ?_, ?_, ?_⟩
  · unfold helicityOfWrithe actN32; ring
  · unfold helicityOfWrithe actN32; ring
  · unfold helicityOfWrithe stateNeutrino
    constructor <;> intro h <;> linarith
  · unfold helicityOfWrithe stateAntineutrino; ring

end QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge
