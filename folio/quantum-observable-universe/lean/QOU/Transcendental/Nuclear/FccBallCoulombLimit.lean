import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Tactic

/-!
# The bulk limit of the FCC site-sum Coulomb energy is the cell reading `c_fcc`

Dossier item A (structural gaps, 2026-12-14). The algebraic cell reading is
`QOU.Nuclear.OneDensityOneLength.cell_reading`: a ball whose volume is `A` FCC cells has
`32·π·√2·R³ = 81·A·ℓ³`. This file shows that the **site sum** of point charges on the first `A`
FCC sites reads the same coefficient in the limit `A → ∞`, once the site sum is within `O(A)` of the
uniform-ball energy.

Lattice units: the FCC lattice `Λ = {x ∈ ℤ³ : x₁ + x₂ + x₃ even}`, nearest-neighbour distance `√2`,
cell volume `2`. For `A` sites, `T_A = Σ_{i ≠ j} 1/|x_i − x_j|` (ordered pairs, so `T = 2S`) and
`ρ_A` is the radius of the ball of volume `2A`, `2π·ρ_A³ = 3A`. With spacing `d = (3/2)ℓ` the
effective Coulomb coefficient of `sitesum.py` is `c_E(A) = 9A(A−1) / (5·√2·A^{1/3}·T_A)`.

* `fccSiteSumBall_tendsto` (proved): if `|5ρ_A·T_A − 6A²| ≤ K·A·ρ_A` (the site sum is the uniform-ball
  energy `(3/5)A²/ρ_A` up to `O(A)`), then `c_E(A) → c` for every `c > 0` with `32·π·√2·c³ = 81`.
* `fccSiteSumBall_rate` (proved): under the same bound, `|c_E(A) − c|·A^{2/3}` is eventually bounded.
* `FccBallSiteSumBound` (class, **no instance**): the `O(A)` bound for every ball filling of `Λ`.
  Its proof (cell smearing with the cubic symmetry of the rhombic dodecahedron, then Newton's shell
  theorem) is the narrative proof of the block; Mathlib has no shell theorem, so it is a premise here.
* `FccBallSiteSumBound.tendsto` (proved under the class): the corollary for the FCC site sums.

No measured value appears. `π` enters only through the ball volume, as in `cell_reading`.
-/

namespace QOU.Nuclear.FccBallCoulombLimit

open Filter Topology Real

/-- The effective Coulomb coefficient of `A` sites with ordered-pair site sum `T` and `t = A^{1/3}`,
at spacing `d = (3/2)ℓ` (lattice unit `d/√2`). -/
noncomputable def cE (A t T : ℝ) : ℝ := 9 * A * (A - 1) / (5 * √2 * t * T)

/-- `t³ = n` with `t > 0` forces `t → ∞`. -/
lemma tendsto_cbrt_atTop (t : ℕ → ℝ) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n) : Tendsto t atTop atTop := by
  rw [tendsto_atTop]
  intro M
  obtain ⟨N, hN⟩ := exists_nat_ge (max M 1 ^ 3)
  filter_upwards [eventually_ge_atTop (max N 1)] with n hn
  have hn1 : 1 ≤ n := le_trans (le_max_right _ _) hn
  have hnN : (N : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hn
  have h3 : max M 1 ^ 3 ≤ t n ^ 3 := by rw [ht n hn1]; linarith
  have := (pow_le_pow_iff_left₀ (by positivity) (ht0 n hn1).le (by norm_num : (3 : ℕ) ≠ 0)).mp h3
  exact le_trans (le_max_left _ _) this

/-- The ratio `ρ/t` is the fixed cube root `r` with `2π·r³ = 3`: `ρ_n = ρ_1·t_n`. -/
lemma rho_eq (ρ t : ℕ → ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n) (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n)
    (ht0 : ∀ n, 1 ≤ n → 0 < t n) (ht : ∀ n, 1 ≤ n → t n ^ 3 = n) (n : ℕ) (hn : 1 ≤ n) :
    ρ n = ρ 1 * t n := by
  have h1 := hρ 1 le_rfl
  have hn' := hρ n hn
  have htn := ht n hn
  have key : (ρ n) ^ 3 = (ρ 1 * t n) ^ 3 := by
    have hπ : (2 * π) ≠ 0 := by positivity
    apply mul_left_cancel₀ hπ
    rw [mul_pow, htn, hn']
    push_cast at h1
    linear_combination (-(n : ℝ)) * h1
  exact (pow_left_inj₀ (hρ0 n hn).le (mul_pos (hρ0 1 le_rfl) (ht0 n hn)).le
    (by norm_num : (3 : ℕ) ≠ 0)).mp key

/-- `c = 3·ρ₁/(2√2)` is the cell coefficient: any `c > 0` with `32π√2·c³ = 81` equals it. -/
lemma c_eq (r c : ℝ) (hr0 : 0 < r) (hr : 2 * π * r ^ 3 = 3) (hc0 : 0 < c)
    (hc : 32 * π * √2 * c ^ 3 = 81) : 2 * √2 * c = 3 * r := by
  have hs : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 < √2 := by positivity
  have key : (2 * √2 * c) ^ 3 = (3 * r) ^ 3 := by
    have hπ : (π * √2) ≠ 0 := by positivity
    apply mul_left_cancel₀ hπ
    have e1 : (2 * √2 * c) ^ 3 = 8 * √2 ^ 2 * √2 * c ^ 3 := by ring
    rw [e1, hs]
    nlinarith [hr, hc]
  exact (pow_left_inj₀ (by positivity) (by positivity) (by norm_num : (3 : ℕ) ≠ 0)).mp key

/-- The normalised site sum `u = 5ρT/(6A²)` tends to `1` under the `O(A)` bound. -/
lemma u_tendsto (ρ t T : ℕ → ℝ) (K : ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n)
    (hT : ∀ n, 1 ≤ n → |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| ≤ K * n * ρ n) :
    Tendsto (fun n : ℕ => 5 * ρ n * T n / (6 * (n : ℝ) ^ 2)) atTop (𝓝 1) := by
  have htt := tendsto_cbrt_atTop t ht0 ht
  have hlim : Tendsto (fun n : ℕ => K * ρ 1 / 6 * (t n ^ 2)⁻¹) atTop (𝓝 0) := by
    have : Tendsto (fun n : ℕ => (t n ^ 2)⁻¹) atTop (𝓝 0) :=
      tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0)).comp htt)
    simpa using this.const_mul (K * ρ 1 / 6)
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hlim
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hρn := rho_eq ρ t hρ0 hρ ht0 ht n hn
  have htn := ht n hn
  have ht0n := ht0 n hn
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.norm_eq_abs]
  have e : 5 * ρ n * T n / (6 * (n : ℝ) ^ 2) - 1 =
      (5 * ρ n * T n - 6 * (n : ℝ) ^ 2) / (6 * (n : ℝ) ^ 2) := by field_simp
  rw [e, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 6 * (n : ℝ) ^ 2), div_le_iff₀ (by positivity)]
  calc |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| ≤ K * n * ρ n := hT n hn
    _ = K * ρ 1 / 6 * (t n ^ 2)⁻¹ * (6 * (n : ℝ) ^ 2) := by
      rw [hρn, ← htn]; field_simp

/-- `c_E(A) = c·(1 − 1/A)/u_A` with `u_A = 5ρ_A T_A/(6A²)`. -/
lemma cE_eq (ρ t T : ℕ → ℝ) (c : ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n) (hc0 : 0 < c) (hc : 32 * π * √2 * c ^ 3 = 81)
    (n : ℕ) (hn : 1 ≤ n) :
    cE n (t n) (T n) = c * (1 - 1 / (n : ℝ)) / (5 * ρ n * T n / (6 * (n : ℝ) ^ 2)) := by
  have hρn := rho_eq ρ t hρ0 hρ ht0 ht n hn
  have hr := hρ 1 le_rfl
  push_cast at hr
  have hcr := c_eq (ρ 1) c (hρ0 1 le_rfl) (by linarith) hc0 hc
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have ht0n := ht0 n hn
  have hs0 : 0 < √2 := by positivity
  unfold cE
  rcases eq_or_ne (T n) 0 with h0 | h0
  · simp [h0]
  rw [hρn]
  have hρ1 := hρ0 1 le_rfl
  have hc' : c = 3 * ρ 1 / (2 * √2) := by
    field_simp; linarith
  rw [hc']
  field_simp
  ring

/-- **The bulk limit is `c_fcc`.** If the ordered-pair site sum `T_A` of `A` sites is the
uniform-ball energy up to `O(A)` (`|5ρ_A T_A − 6A²| ≤ K·A·ρ_A`, ball volume `2π ρ_A³ = 3A`), then
`c_E(A) → c` for the cell coefficient `c` (`32π√2·c³ = 81`). -/
theorem fccSiteSumBall_tendsto (ρ t T : ℕ → ℝ) (K c : ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n)
    (hT : ∀ n, 1 ≤ n → |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| ≤ K * n * ρ n)
    (hc0 : 0 < c) (hc : 32 * π * √2 * c ^ 3 = 81) :
    Tendsto (fun n : ℕ => cE n (t n) (T n)) atTop (𝓝 c) := by
  have hu := u_tendsto ρ t T K hρ0 hρ ht0 ht hT
  have h1n : Tendsto (fun n : ℕ => c * (1 - 1 / (n : ℝ))) atTop (𝓝 (c * (1 - 0))) :=
    (tendsto_const_nhds.sub tendsto_one_div_atTop_nhds_zero_nat).const_mul c
  have hq := h1n.div hu one_ne_zero
  simp only [sub_zero, mul_one, div_one] at hq
  refine hq.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  exact (cE_eq ρ t T c hρ0 hρ ht0 ht hc0 hc n hn).symm

/-- **Rate `A^{−2/3}`.** Under the same bound, `|c_E(A) − c|·A^{2/3}` (`A^{2/3} = t²`) is eventually
at most `2c·(1 + K·ρ₁/6)`. -/
theorem fccSiteSumBall_rate (ρ t T : ℕ → ℝ) (K c : ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n)
    (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n) (ht0 : ∀ n, 1 ≤ n → 0 < t n)
    (ht : ∀ n, 1 ≤ n → t n ^ 3 = n)
    (hT : ∀ n, 1 ≤ n → |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| ≤ K * n * ρ n)
    (hc0 : 0 < c) (hc : 32 * π * √2 * c ^ 3 = 81) :
    ∀ᶠ n : ℕ in atTop, |cE n (t n) (T n) - c| * t n ^ 2 ≤ 2 * c * (1 + K * ρ 1 / 6) := by
  have hu := u_tendsto ρ t T K hρ0 hρ ht0 ht hT
  have hhalf : ∀ᶠ n : ℕ in atTop, |5 * ρ n * T n / (6 * (n : ℝ) ^ 2) - 1| < 1 / 2 := by
    have := (Metric.tendsto_nhds.mp hu) (1 / 2) (by norm_num)
    simpa [Real.dist_eq] using this
  filter_upwards [hhalf, eventually_ge_atTop 1] with n hh hn
  set u := 5 * ρ n * T n / (6 * (n : ℝ) ^ 2) with hu_def
  have hρn := rho_eq ρ t hρ0 hρ ht0 ht n hn
  have htn := ht n hn
  have ht0n := ht0 n hn
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have hρ1 := hρ0 1 le_rfl
  have hupos : 1 / 2 < u := by have := (abs_lt.mp hh).1; linarith
  -- |u − 1|·t² ≤ K ρ₁/6
  have hu1 : |u - 1| * t n ^ 2 ≤ K * ρ 1 / 6 := by
    have e : u - 1 = (5 * ρ n * T n - 6 * (n : ℝ) ^ 2) / (6 * (n : ℝ) ^ 2) := by
      rw [hu_def]; field_simp
    rw [e, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 6 * (n : ℝ) ^ 2)]
    have hb := hT n hn
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    calc |5 * ρ n * T n - 6 * (n : ℝ) ^ 2| * t n ^ 2 ≤ K * n * ρ n * t n ^ 2 :=
          mul_le_mul_of_nonneg_right hb (by positivity)
      _ = K * ρ 1 / 6 * (6 * (n : ℝ) ^ 2) := by rw [hρn, ← htn]; ring
  -- (1/n)·t² ≤ 1, since t ≥ 1
  have ht1 : 1 ≤ t n := by
    by_contra h
    push_neg at h
    have : t n ^ 3 < 1 := pow_lt_one₀ ht0n.le h (by norm_num)
    rw [htn] at this
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hinv : 1 / (n : ℝ) * t n ^ 2 ≤ 1 := by
    rw [← htn, div_mul_eq_mul_div, one_mul, div_le_one (by positivity)]
    nlinarith
  rw [cE_eq ρ t T c hρ0 hρ ht0 ht hc0 hc n hn]
  have e2 : c * (1 - 1 / (n : ℝ)) / u - c = c * ((1 - u) - 1 / (n : ℝ)) / u := by
    field_simp
    ring
  rw [e2, abs_div, abs_of_pos (by linarith : (0 : ℝ) < u), abs_mul, abs_of_pos hc0,
    div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
  have htri : |(1 - u) - 1 / (n : ℝ)| ≤ |u - 1| + 1 / (n : ℝ) := by
    calc |(1 - u) - 1 / (n : ℝ)| ≤ |1 - u| + |1 / (n : ℝ)| := abs_sub _ _
      _ = |u - 1| + 1 / (n : ℝ) := by
        rw [abs_sub_comm, abs_of_pos (by positivity : (0 : ℝ) < 1 / (n : ℝ))]
  have ht2 : 0 ≤ t n ^ 2 := by positivity
  have hK : 0 ≤ K * ρ 1 / 6 := le_trans (by positivity) hu1
  calc c * |(1 - u) - 1 / (n : ℝ)| * t n ^ 2
      ≤ c * ((|u - 1| + 1 / (n : ℝ)) * t n ^ 2) := by
        rw [mul_assoc]; exact mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right htri ht2) hc0.le
    _ = c * (|u - 1| * t n ^ 2 + 1 / (n : ℝ) * t n ^ 2) := by ring
    _ ≤ c * (K * ρ 1 / 6 + 1) := by gcongr
    _ ≤ 2 * c * (1 + K * ρ 1 / 6) * u := by
        have hp : 0 < c * (1 + K * ρ 1 / 6) := mul_pos hc0 (by linarith)
        nlinarith [mul_nonneg hp.le (by linarith : (0 : ℝ) ≤ 2 * u - 1)]

/-! ## The site sums of the FCC ball (premise) -/

/-- A site of `ℤ³`. -/
abbrev Site := ℤ × ℤ × ℤ

/-- The FCC lattice: coordinate sum even (nearest-neighbour distance `√2`, cell volume `2`). -/
def IsFcc (x : Site) : Prop := Even (x.1 + x.2.1 + x.2.2)

/-- Squared length. -/
def normSq (x : Site) : ℤ := x.1 ^ 2 + x.2.1 ^ 2 + x.2.2 ^ 2

/-- `P` is a **ball filling** of the FCC lattice: FCC sites, all within some squared radius `N`, and
containing every FCC site strictly inside it. The first `A` sites in order of `|x|` are one, whatever
the order inside the last shell. -/
def IsBallFilling (P : Finset Site) : Prop :=
  (∀ x ∈ P, IsFcc x) ∧ ∃ N : ℤ, (∀ x ∈ P, normSq x ≤ N) ∧ ∀ x, IsFcc x → normSq x < N → x ∈ P

/-- The ordered-pair point Coulomb sum `Σ_{x ≠ y} 1/|x − y|` (lattice units). -/
noncomputable def pairSum (P : Finset Site) : ℝ :=
  ∑ p ∈ P.offDiag, 1 / √((normSq (p.1 - p.2) : ℤ) : ℝ)

/-- **Premise (no instance): the FCC site sum is the uniform-ball energy up to `O(A)`.** For every ball
filling `P` with `A` sites and the radius `ρ` of the ball of volume `2A`,
`|5ρ·pairSum P − 6A²| ≤ K·A·ρ`, i.e. `|S_A − (3/5)A²/ρ| ≤ (K/10)·A`. Proved in the narrative (cells of
cubic symmetry, then Newton's shell theorem for the ball); a Lean proof needs the shell theorem, which
Mathlib does not have. -/
class FccBallSiteSumBound : Prop where
  bound : ∃ K : ℝ, ∀ P : Finset Site, IsBallFilling P → ∀ ρ : ℝ, 0 < ρ →
    2 * π * ρ ^ 3 = 3 * P.card → |5 * ρ * pairSum P - 6 * (P.card : ℝ) ^ 2| ≤ K * P.card * ρ

/-- **Under the premise, the FCC site sums read `c_fcc`.** For any sequence of ball fillings `P n`
with `n` sites, `c_E(n) → c` with `32π√2·c³ = 81`. -/
theorem FccBallSiteSumBound.tendsto [h : FccBallSiteSumBound] (P : ℕ → Finset Site)
    (hP : ∀ n, IsBallFilling (P n)) (hcard : ∀ n, (P n).card = n)
    (ρ t : ℕ → ℝ) (hρ0 : ∀ n, 1 ≤ n → 0 < ρ n) (hρ : ∀ n, 1 ≤ n → 2 * π * ρ n ^ 3 = 3 * n)
    (ht0 : ∀ n, 1 ≤ n → 0 < t n) (ht : ∀ n, 1 ≤ n → t n ^ 3 = n)
    (c : ℝ) (hc0 : 0 < c) (hc : 32 * π * √2 * c ^ 3 = 81) :
    Tendsto (fun n : ℕ => cE n (t n) (pairSum (P n))) atTop (𝓝 c) := by
  obtain ⟨K, hK⟩ := h.bound
  refine fccSiteSumBall_tendsto ρ t (fun n => pairSum (P n)) K c hρ0 hρ ht0 ht ?_ hc0 hc
  intro n hn
  have := hK (P n) (hP n) (ρ n) (hρ0 n hn) (by rw [hcard n]; exact hρ n hn)
  simpa [hcard n] using this

end QOU.Nuclear.FccBallCoulombLimit
