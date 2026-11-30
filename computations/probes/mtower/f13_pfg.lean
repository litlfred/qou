import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic

/-!
# M_tower front F13 — polylog, pexp and formal group in one statement

Probe-side Lean for `computations/probes/mtower/f13_pfg_probe.py` (milestone `qou-mfx1`,
epic `qou-mfx2`). Not a content block. With `h = q − q⁻¹`, `q > 1`:

* `f(x) = h ∑ₘ log (1 + x q^{−(2m+1)})` (the tower polylog, `towerSum` of
  `QOU/MassTheory/MTower/SuqHaar.lean`);
* `E_N(x) = ∏_{m<N} (1 + x q^{−(2m+1)})` (the radial pexp: the ordered product of the scalar
  one-strand framing transports, `qPochProd q⁻¹ x N` of
  `QCalculus/MathlibExt/QuantumDilogarithm.lean`);
* `log (1 + t)`, the logarithm of the multiplicative formal group `x + y + xy`
  (`QOU/LiftingDescent/MultiplicativeFormalGroup.lean`).

Results.
* `gm_log_hom`: `log (1 + t)` turns the `Ĝ_m` law into addition.
* `towerSum_eq_symJackson`: `f` is the symmetric Jackson integral of `log (1 + t) / t`.
* `jackson_primitive_unique`: a function continuous at `0`, vanishing there, with
  `F (q x) − F (x / q) = h log (1 + x)` on `x > 0` equals `f` on `x > 0`. With
  `SuqHaar.towerSum_symm_qdiff` (which shows `f` satisfies that equation) this says: `f` is THE
  symmetric Jackson primitive of the `Ĝ_m` logarithm.
* `pexp_concat` (the `hol` concatenation law, mirror of corpus `qPochProd_add`) and
  `towerSum_tendsto_log_pexp`: `h log E_N(x) → f(x)`.
* `rothe`: `∏_{k<N} (1 + Q^k z) = ∑_{n≤N} Q^{C(n,2)} [N n]_Q zⁿ` with the corpus Gaussian
  binomial (`qBinom`, mirrored verbatim from `MathlibExt/HasseSchmidtAndQDividedPowerRMatrix.lean`,
  whose module has no built olean in the shared cache). At `Q = q⁻²`, `z = x/q` and `N → ∞` the
  coefficient becomes `1/(hⁿ qFact (q²) n)` (exact in the probe), so `E = ∑ (x/h)ⁿ / qFact (q²) n`:
  the corpus divided-power exponential at parameter `q²`.

No `sorry`, no new axiom.
-/

namespace QOU.MTower.F13

open Real Filter Topology Finset

/-! ## H1: the `Ĝ_m` logarithm and the Jackson primitive -/

/-- `log (1 + t)` is a homomorphism from the multiplicative formal group law
`F(x, y) = x + y + xy` to addition (analytic form, `x, y > −1`). -/
theorem gm_log_hom {x y : ℝ} (hx : -1 < x) (hy : -1 < y) :
    Real.log (1 + (x + y + x * y)) = Real.log (1 + x) + Real.log (1 + y) := by
  have e : 1 + (x + y + x * y) = (1 + x) * (1 + y) := by ring
  rw [e, Real.log_mul (by linarith) (by linarith)]

/-- The tower polylog (same definition as `SuqHaar.towerSum`). -/
noncomputable def towerSum (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))

/-- Symmetric Jackson integral `∫₀ˣ g(t) d_q t = h ∑ₘ tₘ g(tₘ)`, nodes `tₘ = x q^{−(2m+1)}`. -/
noncomputable def symJackson (q : ℝ) (g : ℝ → ℝ) (x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, (x * q⁻¹ ^ (2 * m + 1)) * g (x * q⁻¹ ^ (2 * m + 1))

theorem towerSum_eq_symJackson {q x : ℝ} (hq : 1 < q) (hx : 0 < x) :
    towerSum q x = symJackson q (fun t => Real.log (1 + t) / t) x := by
  unfold towerSum symJackson
  congr 1
  refine tsum_congr fun m => ?_
  have hq0 : 0 < q := by linarith
  have ht : x * q⁻¹ ^ (2 * m + 1) ≠ 0 := by positivity
  rw [mul_div_cancel₀ _ ht]

theorem summable_log_geom {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    Summable (fun m : ℕ => Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) := by
  have hu0 : 0 ≤ q⁻¹ := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => x * q⁻¹ * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg (by
      have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
      linarith)) (fun m => ?_) hg
  have hpos : 0 < 1 + x * q⁻¹ ^ (2 * m + 1) := by
    have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
    linarith
  calc Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) ≤ 1 + x * q⁻¹ ^ (2 * m + 1) - 1 :=
        Real.log_le_sub_one_of_pos hpos
    _ = x * q⁻¹ * (q⁻¹ ^ 2) ^ m := by rw [← pow_mul, pow_succ]; ring

/-- Telescoping the symmetric q-difference equation `N` steps down the framing levels. -/
theorem qdiff_telescope {q : ℝ} (hq : 1 < q) (F : ℝ → ℝ)
    (hF : ∀ x > 0, F (q * x) - F (x / q) = (q - q⁻¹) * Real.log (1 + x)) (x : ℝ) (hx : 0 < x) :
    ∀ N : ℕ, F x = (q - q⁻¹) * ∑ m ∈ range N, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))
      + F (x * q⁻¹ ^ (2 * N)) := by
  have hq0 : 0 < q := by linarith
  have step : ∀ y > 0, F y = (q - q⁻¹) * Real.log (1 + y * q⁻¹) + F (y * q⁻¹ ^ 2) := by
    intro y hy
    have h1 := hF (y / q) (div_pos hy hq0)
    have e1 : q * (y / q) = y := by field_simp
    have e2 : y / q / q = y * q⁻¹ ^ 2 := by field_simp
    rw [e1, e2, div_eq_mul_inv] at h1
    linarith
  intro N
  induction N with
  | zero => simp
  | succ N ih =>
    have hy : 0 < x * q⁻¹ ^ (2 * N) := by positivity
    rw [ih, step _ hy, sum_range_succ]
    have e3 : x * q⁻¹ ^ (2 * N) * q⁻¹ = x * q⁻¹ ^ (2 * N + 1) := by ring
    have e4 : x * q⁻¹ ^ (2 * N) * q⁻¹ ^ 2 = x * q⁻¹ ^ (2 * (N + 1)) := by ring
    rw [e3, e4]
    ring

/-- H1 closed: `f` is the unique symmetric Jackson primitive of the `Ĝ_m` logarithm among
functions continuous at `0` and vanishing there. -/
theorem jackson_primitive_unique {q : ℝ} (hq : 1 < q) (F : ℝ → ℝ)
    (hcont : ContinuousAt F 0) (h0 : F 0 = 0)
    (hF : ∀ x > 0, F (q * x) - F (x / q) = (q - q⁻¹) * Real.log (1 + x)) :
    ∀ x > 0, F x = towerSum q x := by
  intro x hx
  have hq0 : 0 < q := by linarith
  have hT := qdiff_telescope hq F hF x hx
  have hS : Tendsto (fun N => ∑ m ∈ range N, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))) atTop
      (𝓝 (∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1)))) :=
    (summable_log_geom hq hx.le).hasSum.tendsto_sum_nat
  have hg : Tendsto (fun N : ℕ => x * q⁻¹ ^ (2 * N)) atTop (𝓝 0) := by
    have hu : Tendsto (fun N : ℕ => (q⁻¹ ^ 2) ^ N) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) (by
        have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
        nlinarith [inv_pos.mpr hq0])
    have := hu.const_mul x
    simp only [mul_zero] at this
    refine this.congr fun N => ?_
    rw [pow_mul]
  have hFg : Tendsto (fun N : ℕ => F (x * q⁻¹ ^ (2 * N))) atTop (𝓝 0) := by
    have := hcont.tendsto.comp hg
    rwa [h0] at this
  have hlim : Tendsto (fun N : ℕ => (q - q⁻¹) * ∑ m ∈ range N,
      Real.log (1 + x * q⁻¹ ^ (2 * m + 1)) + F (x * q⁻¹ ^ (2 * N))) atTop
      (𝓝 (towerSum q x + 0)) := (hS.const_mul _).add hFg
  rw [add_zero] at hlim
  have hconst : Tendsto (fun _ : ℕ => F x) atTop (𝓝 (F x)) := tendsto_const_nhds
  refine tendsto_nhds_unique hconst (hlim.congr fun N => ?_)
  exact (hT N).symm

/-! ## H2: the pexp, its concatenation law and its logarithm -/

/-- Radial pexp `E_N(x) = ∏_{m<N} (1 + x q^{−(2m+1)})`: the ordered product of the scalar
transports `g_m = 1 + x · q^{−1−2m}`, with `q^{−1−2m}` the one-strand framing factor at writhe `m`. -/
noncomputable def pexp (q x : ℝ) (N : ℕ) : ℝ :=
  ∏ m ∈ range N, (1 + x * q⁻¹ ^ (2 * m + 1))

/-- `hol (w₁ ++ w₂) = hol w₁ * hol w₂`, the second word read at `q^{−2|w₁|} x`
(mirror of corpus `qPochProd_add` at `q ↦ q⁻¹`). -/
theorem pexp_concat (q x : ℝ) (M N : ℕ) :
    pexp q x (M + N) = pexp q x M * pexp q (x * q⁻¹ ^ (2 * M)) N := by
  unfold pexp
  rw [prod_range_add]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  rw [show 2 * (M + i) + 1 = 2 * M + (2 * i + 1) by ring, pow_add]
  ring

theorem towerSum_tendsto_log_pexp {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    Tendsto (fun N => (q - q⁻¹) * Real.log (pexp q x N)) atTop (𝓝 (towerSum q x)) := by
  have hq0 : 0 < q := by linarith
  have hS := ((summable_log_geom hq hx).hasSum.tendsto_sum_nat).const_mul (q - q⁻¹)
  refine hS.congr fun N => ?_
  unfold pexp
  rw [Real.log_prod]
  intro m _
  have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
  linarith


/-! ## H3′ resolved: the formal group of `f` is `Ĝ_m` transported along the pexp

`F_f(x, y) = f⁻¹(f x + f y)`. Since `f = h log E`, `f z = f x + f y` iff `E z = E x · E y`, iff
`φ z = φ x + φ y + φ x φ y` with `φ = E − 1`. So `F_f` is the multiplicative formal group read in
the coordinate `φ = E − 1 = x/h + …`; `F_f ≠ Ĝ_m` only because `φ` is not the identity coordinate. -/

/-- The full pexp `E∞(x) = exp (f x / h)`, the limit of `pexp q x N`. -/
noncomputable def pexpInf (q x : ℝ) : ℝ := Real.exp (towerSum q x / (q - q⁻¹))

theorem h_pos {q : ℝ} (hq : 1 < q) : 0 < q - q⁻¹ := by
  have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

theorem pexp_tendsto_pexpInf {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    Tendsto (fun N => pexp q x N) atTop (𝓝 (pexpInf q x)) := by
  have hq0 : 0 < q := by linarith
  have hh := h_pos hq
  have hL : Tendsto (fun N => Real.log (pexp q x N)) atTop (𝓝 (towerSum q x / (q - q⁻¹))) := by
    have := (towerSum_tendsto_log_pexp hq hx).div_const (q - q⁻¹)
    refine this.congr fun N => ?_
    rw [mul_div_assoc, mul_div_cancel₀ _ hh.ne']
  refine ((Real.continuous_exp.tendsto _).comp hL).congr fun N => ?_
  have hpos : 0 < pexp q x N := by
    unfold pexp
    refine prod_pos fun m _ => ?_
    have : 0 ≤ x * q⁻¹ ^ (2 * m + 1) := by positivity
    linarith
  simp [Function.comp, Real.exp_log hpos]

/-- The group law of `f` is multiplication of pexps. -/
theorem fgl_iff_pexp_mul {q : ℝ} (hq : 1 < q) (x y z : ℝ) :
    towerSum q z = towerSum q x + towerSum q y ↔ pexpInf q z = pexpInf q x * pexpInf q y := by
  have hh := (h_pos hq).ne'
  unfold pexpInf
  rw [← Real.exp_add, Real.exp_eq_exp, ← add_div]
  constructor
  · intro h; rw [h]
  · intro h; exact (div_left_inj' hh).mp h

/-- ... which is the `Ĝ_m` law in the coordinate `φ = E∞ − 1`. -/
theorem pexp_mul_iff_gm (a b c : ℝ) :
    c = a * b ↔ c - 1 = (a - 1) + (b - 1) + (a - 1) * (b - 1) := by
  constructor <;> intro h <;> linarith

/-- `f` is strictly increasing on `[0, ∞)`, so `F_f(x, y)` is unique when it exists. -/
theorem towerSum_strictMonoOn {q : ℝ} (hq : 1 < q) : StrictMonoOn (towerSum q) (Set.Ici 0) := by
  intro a ha b hb hab
  have ha0 : (0 : ℝ) ≤ a := ha
  have hb0 : (0 : ℝ) ≤ b := hb
  have hq0 : 0 < q := by linarith
  unfold towerSum
  refine mul_lt_mul_of_pos_left ?_ (h_pos hq)
  refine (summable_log_geom hq ha0).tsum_lt_tsum (i := 0) (fun m => ?_) ?_
    (summable_log_geom hq hb0)
  · have hu : 0 < q⁻¹ ^ (2 * m + 1) := by positivity
    have h1 : 0 < 1 + a * q⁻¹ ^ (2 * m + 1) := by nlinarith
    exact Real.log_le_log h1 (by nlinarith)
  · have hu : 0 < q⁻¹ ^ (2 * 0 + 1) := by positivity
    have h1 : 0 < 1 + a * q⁻¹ ^ (2 * 0 + 1) := by nlinarith
    exact Real.log_lt_log h1 (by nlinarith)

/-! ## H3: the pexp is the corpus divided-power exponential (finite Rothe) -/

section Rothe

variable {R : Type*} [CommRing R]

/-- Mirror of corpus `qBinom` (`MathlibExt/HasseSchmidtAndQDividedPowerRMatrix.lean`). -/
def qBinom (q : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom q n k + q ^ (k + 1) * qBinom q n (k + 1)

theorem qBinom_of_lt (q : R) {n k : ℕ} (h : n < k) : qBinom q n k = 0 := by
  induction n generalizing k with
  | zero =>
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rfl
  | succ n ih =>
    obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [qBinom]
    rw [ih (by omega), ih (by omega)]
    ring

/-- Finite Rothe (Cauchy) q-binomial theorem with the corpus Gaussian binomial. -/
theorem rothe (Q : R) (N : ℕ) : ∀ z : R,
    ∏ k ∈ range N, (1 + Q ^ k * z) =
      ∑ n ∈ range (N + 1), Q ^ (n.choose 2) * qBinom Q N n * z ^ n := by
  induction N with
  | zero => intro z; simp [qBinom]
  | succ N ih =>
    intro z
    -- peel the first factor: ∏_{k<N+1} (1 + Q^k z) = (1 + z) ∏_{k<N} (1 + Q^k (Q z))
    have hp : ∏ k ∈ range (N + 1), (1 + Q ^ k * z) =
        (1 + z) * ∏ k ∈ range N, (1 + Q ^ k * (Q * z)) := by
      rw [prod_range_succ', mul_comm]
      congr 1
      · simp
      · refine prod_congr rfl fun k _ => ?_
        ring
    rw [hp, ih (Q * z)]
    set a : ℕ → R := fun n => Q ^ (n.choose 2) * qBinom Q N n * (Q * z) ^ n with ha
    have hc : ∀ k : ℕ, (k + 1).choose 2 = k.choose 2 + k := by
      intro k
      rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
    have hlast : a (N + 1) = 0 := by simp [ha, qBinom_of_lt Q (show N < N + 1 by omega)]
    have hq0 : qBinom Q N 0 = 1 := by cases N <;> rfl
    have ha0 : a 0 = 1 := by simp [ha, hq0]
    have hA : ∑ n ∈ range (N + 1), a n = ∑ k ∈ range (N + 1), a (k + 1) + a 0 := by
      rw [← sum_range_succ' a (N + 1), sum_range_succ a (N + 1), hlast, add_zero]
    have hR : ∀ k ∈ range (N + 1),
        Q ^ ((k + 1).choose 2) * qBinom Q (N + 1) (k + 1) * z ^ (k + 1) = a (k + 1) + z * a k := by
      intro k _
      simp only [ha, qBinom, hc k, mul_pow, pow_add]
      ring
    rw [sum_range_succ' (fun n => Q ^ (n.choose 2) * qBinom Q (N + 1) n * z ^ n),
      sum_congr rfl hR, sum_add_distrib, add_mul, one_mul, hA, ← mul_sum, hA, ha0]
    simp only [Nat.choose_zero_succ, pow_zero, qBinom, mul_one]
    ring

end Rothe

end QOU.MTower.F13
