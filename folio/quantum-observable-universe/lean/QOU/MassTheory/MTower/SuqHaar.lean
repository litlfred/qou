import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# M_tower front F10: the SU_q(2) Haar state, the symmetric Jackson integral, and the pentagon

This is probe-side Lean for `computations/probes/mtower/f10_suq2_haar_probe.py` (epic `qou-mfx2`,
PR #10489); it is not a content block. Throughout, `q > 1`, `h = q − q⁻¹`, and
`p = q⁻²` is Woronowicz's `μ²` with `μ = q⁻¹`.

* `jackson_moment_hasSum`: `Σₖ (1 − p) pᵏ (pᵏ)ⁿ = (1 − p)/(1 − pⁿ⁺¹)` for `0 ≤ p < 1`. This is
  real analysis, with no hypothesis.
* `IsWoronowiczHaarSpectral` is a **named hypothesis**, not an axiom: Woronowicz's theorem (1987)
  that the Haar state on functions of `ζ = γ*γ` is the Jackson `p`-integral. `haar_moment` gives
  the moments under it. The algebraic Haar moments are already proved in
  `CompactQuantumMetrics/OqSU2HaarState.lean` (`haarMoment`), and little q-Jacobi orthogonality
  in `OqSU2LittleQJacobiBasis.lean` (`haarState_jacobiPoly_orthogonal`).
* `inv_n_qint_eq_haar_moment`: `(q − q⁻¹)/(qⁿ − q⁻ⁿ) = q · q⁻ⁿ · (1 − q⁻²)/(1 − q⁻²ⁿ)`, i.e.
  `1/[n]_q = q^{1−n} · H(ζ^{n−1})`. So the code's coefficients `1/(n[n]_q)` are Haar moments
  shifted by one order and rescaled by `q^{1−n}`.
* `towerSum_symm_qdiff`: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)})` (the code's `−Li₂^q(−x)`) solves the
  symmetric q-difference equation `F(qx) − F(x/q) = h ln(1 + x)` for `x ≥ 0`. So `F` is the
  symmetric Jackson integral of `ln(1+t)/t`. `symm_coeff_forced` shows the power-series
  coefficients of any solution are forced: `aₙ = cₙ/[n]_q` (with `cₙ = (−1)ⁿ⁺¹/n`, `aₙ = (−1)ⁿ⁺¹/(n[n]_q)`).
* `midpoint_weight`: the node `q^{−(2m+1)}` is the geometric midpoint of the Jackson cell
  `[q^{−2m−2}, q^{−2m}]`, and (cell width)/(node) `= q − q⁻¹ = h`. This is where the offset
  `q⁻¹` and the prefactor `h` come from.
* `zD_eq_q_sub_inv_qint2`: `q³/(q² + 1) = q − 1/[2]`. `kappa4_eq`: F2b's
  `(z − q)(qz + 1)/q = −[3]/[2]²` at `z = z_D`.
* `no_qWeyl_of_character`: if an algebra has a character `χ` with `χ(X₀) = χ(X₁) = c ≠ 0`, then
  `X₁X₀ = r X₀X₁` forces `r = 1`. The Hecke algebra has the trivial character `sᵢ ↦ q` (and
  `P₊ ↦ 1`), so adjacent letters `sᵢ` or `P₊ᵢ` are never a q-Weyl pair with `r = q⁻² ≠ 1`. The
  premise of the quantum pentagon fails for them.
* Lead's synthesis: `verma_qdim_hasSum` (`Σₘ q^{−(2m+1)} = 1/h`, so `h = 1/Tr_{M(−1)} K` and
  `f = Tr ln(1 + xK)/Tr K`); `dot_action_fixed_iff` (`−λ − 2 = λ ↔ λ = −1 = −ρ`);
  `haar_vs_dilation_summand` (the Haar measure `dζ` vs the dilation-invariant `dζ/ζ`, summandwise).

Verified with lean-direct (Lean v4.24.0, restored cache): every theorem depends only on
`propext`, `Classical.choice` and `Quot.sound`. No `sorry`, no new axiom.
-/

namespace QOU.MTowerF10

open Finset

/-! ## Jackson moments and the named Woronowicz hypothesis -/

theorem jackson_moment_hasSum {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => (1 - p) * p ^ k * (p ^ k) ^ n) ((1 - p) / (1 - p ^ (n + 1))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hg := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (1 - p)
  convert hg using 1
  funext k
  ring

/-- Woronowicz's theorem (1987; Klimyk–Schmüdgen §4.3), as a **named hypothesis**: the Haar state
evaluated on `g(γ*γ)` is the Jackson `p`-integral `Σₖ (1 − p) pᵏ g(pᵏ)` whenever that sum
converges. -/
def IsWoronowiczHaarSpectral (p : ℝ) (haar : (ℝ → ℝ) → ℝ) : Prop :=
  ∀ g : ℝ → ℝ, Summable (fun k : ℕ => (1 - p) * p ^ k * g (p ^ k)) →
    haar g = ∑' k : ℕ, (1 - p) * p ^ k * g (p ^ k)

theorem haar_moment {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) {haar : (ℝ → ℝ) → ℝ}
    (hW : IsWoronowiczHaarSpectral p haar) (n : ℕ) :
    haar (fun t => t ^ n) = (1 - p) / (1 - p ^ (n + 1)) := by
  have hs := jackson_moment_hasSum hp0 hp1 n
  rw [hW (fun t => t ^ n) hs.summable, hs.tsum_eq]

/-! ## Code coefficients are shifted Haar moments -/

theorem inv_n_qint_eq_haar_moment {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    (q - q⁻¹) / (q ^ n - q⁻¹ ^ n) = q * q⁻¹ ^ n * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ n)) := by
  have hq0 : q ≠ 0 := by positivity
  have hqn : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have hden : q ^ n - q⁻¹ ^ n ≠ 0 := by
    have : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    linarith
  have hden2 : 1 - (q⁻¹ ^ 2) ^ n ≠ 0 := by
    have : (q⁻¹ ^ 2) ^ n < 1 :=
      pow_lt_one₀ (by positivity) (by
        have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
        nlinarith [inv_pos.mpr (lt_trans zero_lt_one hq)]) (by omega)
    linarith
  set u := q⁻¹ with hu
  have hqu : q * u = 1 := mul_inv_cancel₀ hq0
  have hqnun : q ^ n * u ^ n = 1 := by rw [← mul_pow, hqu, one_pow]
  have key : q ^ n - u ^ n = q ^ n * (1 - (u ^ 2) ^ n) := by
    linear_combination (u ^ n) * hqnun
  rw [div_eq_iff hden, key,
    show q * u ^ n * ((1 - u ^ 2) / (1 - (u ^ 2) ^ n)) * (q ^ n * (1 - (u ^ 2) ^ n))
      = q * (q ^ n * u ^ n) * (1 - u ^ 2) by field_simp, hqnun]
  linear_combination u * hqu

/-- The power-series coefficients of a solution of `F(qx) − F(x/q) = h ln(1+x)`, `F(0) = 0`, are
forced: `aₙ (qⁿ − q⁻ⁿ) = h cₙ` gives `aₙ = cₙ/[n]_q`; with `cₙ = (−1)ⁿ⁺¹/n` (the coefficients of
`ln(1+x)`) this is `(−1)ⁿ⁺¹/(n[n]_q)`. -/
theorem symm_coeff_forced {q a c : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n)
    (ha : a * (q ^ n - q⁻¹ ^ n) = (q - q⁻¹) * c) :
    a = c / ((q ^ n - q⁻¹ ^ n) / (q - q⁻¹)) := by
  have hqn : q⁻¹ ^ n < q ^ n := by
    have h1 : q⁻¹ ^ n < 1 := pow_lt_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hq) (by omega)
    have h2 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
    linarith
  have hd : q ^ n - q⁻¹ ^ n ≠ 0 := by linarith
  have hh : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  rw [div_div_eq_mul_div, eq_div_iff hd]
  linarith

/-- The geometric midpoint node and the weight `h`. -/
theorem midpoint_weight {q : ℝ} (hq : q ≠ 0) (m : ℕ) :
    (q⁻¹ ^ (2 * m) - q⁻¹ ^ (2 * m + 2)) / q⁻¹ ^ (2 * m + 1) = q - q⁻¹ ∧
      (q⁻¹ ^ (2 * m + 1)) ^ 2 = q⁻¹ ^ (2 * m) * q⁻¹ ^ (2 * m + 2) := by
  constructor
  · have : q⁻¹ ^ (2 * m + 1) ≠ 0 := by positivity
    rw [div_eq_iff this]
    have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    linear_combination (-(q⁻¹ ^ (2 * m))) * hqu
  · ring

/-! ## The symmetric q-difference equation for the code's tower sum -/

/-- The code's tower term: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def towerSum (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))

theorem summable_log_geom {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (j : ℕ) :
    Summable (fun m : ℕ => Real.log (1 + x * q⁻¹ ^ (2 * m + j))) := by
  have hu0 : 0 ≤ q⁻¹ := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg (by
      have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
      linarith)) (fun m => ?_) hg
  have hpos : 0 < 1 + x * q⁻¹ ^ (2 * m + j) := by
    have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
    linarith
  calc Real.log (1 + x * q⁻¹ ^ (2 * m + j)) ≤ 1 + x * q⁻¹ ^ (2 * m + j) - 1 :=
        Real.log_le_sub_one_of_pos hpos
    _ = x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m := by ring

/-- Cited result: arxiv-math-0311245v7#equation:51 (Fock–Goncharov 2009, eqs. (51)–(52)).
With `s = q⁻¹`, `∏ₘ(1 + x q^{−(2m+1)}) = Ψ_s(x)⁻¹`, and FG (52) `Ψ_s(s²x) = (1 + s x) Ψ_s(x)` is
this equation (checked numerically to 1e-71 in the probe). Also `f = −h · L₂(−x; q)` with
`L₂(x; q) = Σ xⁿ/(n(qⁿ − q⁻ⁿ))`. FG p. 34 prints `log Ψ = L₂(x; q)`; the correct form is
`−L₂(−x; q)` (erratum, see `folio/references/fock-goncharov2009.json` errata[]). FG normalise by `log q²` (the classical limit); the code uses `h`,
and `h/ln q₀² = 1.0018`. The proof here is independent of FG and uses no hypothesis. -/
theorem towerSum_symm_qdiff {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x) := by
  have hq0 : q ≠ 0 := by positivity
  set b : ℕ → ℝ := fun m => Real.log (1 + x * q⁻¹ ^ (2 * m)) with hb
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hA : ∀ m : ℕ, Real.log (1 + q * x * q⁻¹ ^ (2 * m + 1)) = b m := by
    intro m
    simp only [hb]
    congr 2
    linear_combination (x * q⁻¹ ^ (2 * m)) * hqu
  have hB : ∀ m : ℕ, Real.log (1 + x / q * q⁻¹ ^ (2 * m + 1)) = b (m + 1) := by
    intro m
    simp only [hb]
    congr 2
    rw [div_eq_mul_inv]
    ring
  have hbs : Summable b := by
    have := summable_log_geom hq hx 0
    simpa only [add_zero] using this
  unfold towerSum
  simp_rw [hA, hB]
  rw [hbs.tsum_eq_zero_add]
  simp [hb]
  ring

/-! ## Lead's synthesis: `h = 1/qdim M(−ρ)`, and `−ρ` as the dot-action fixed point -/

/-- `Σₘ q^{−(2m+1)} = 1/(q − q⁻¹)`: the trace of `K` on the Verma module `M(−1)`, with weights
`q^{−1−2m}`, is `1/h`. So `f = Tr_{M(−1)} ln(1 + xK) / Tr_{M(−1)} K`. -/
theorem verma_qdim_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) := by
  have hu0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hu1 : q⁻¹ ^ 2 < 1 := by
    have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0 : 0 < q⁻¹ := by positivity
    nlinarith
  have hg := (hasSum_geometric_of_lt_one hu0 hu1).mul_left q⁻¹
  have hq0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  have hd2 : 1 - q⁻¹ ^ 2 ≠ 0 := by linarith
  convert hg using 1
  · funext m; rw [pow_add, pow_mul]; ring
  · have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    rw [eq_comm, ← div_eq_mul_inv, div_eq_div_iff hd2 hd]
    linear_combination hqu

/-- The shifted (dot) Weyl action of `sl₂`, `w·λ = −λ − 2`, has the unique fixed point `λ = −1 = −ρ`. -/
theorem dot_action_fixed_iff (l : ℤ) : -l - 2 = l ↔ l = -1 := by omega

/-! ## Item (3): Woronowicz's Haar measure `dζ` vs the code's dilation-invariant `dζ/ζ`

The unweighted log-trace `U(x) = Σₖ ln(1 + x pᵏ)` and the Haar-weighted
`W(x) = (1 − p) Σₖ pᵏ ln(1 + x pᵏ)` are Jackson `p`-antiderivatives of `ln(1+t)` against `dt/t`
and `dt` respectively: `(1 − p) U(x) = ∫₀ˣ ln(1+t) d_p t / t` and `x W(x) = ∫₀ˣ ln(1+t) d_p t`.
Termwise this is `(1 − p)·x pᵏ·g(x pᵏ) = (1 − p) pᵏ x g(x pᵏ)`, an identity of summands. -/
theorem haar_vs_dilation_summand {p x : ℝ} (k : ℕ) (hx : x ≠ 0) (hp : p ≠ 0) :
    x * ((1 - p) * p ^ k * Real.log (1 + x * p ^ k)) =
      (1 - p) * (x * p ^ k) * Real.log (1 + x * p ^ k) ∧
    (1 - p) * Real.log (1 + x * p ^ k) =
      (1 - p) * (x * p ^ k) * (Real.log (1 + x * p ^ k) / (x * p ^ k)) := by
  refine ⟨by ring, ?_⟩
  have : x * p ^ k ≠ 0 := mul_ne_zero hx (pow_ne_zero _ hp)
  field_simp

/-! ## Markov weights (convention D) -/

theorem zD_eq_q_sub_inv_qint2 {q : ℝ} (hq : 0 < q) :
    q ^ 3 / (q ^ 2 + 1) = q - 1 / (q + q⁻¹) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  field_simp
  ring

/-- F2b's leading connected moment at convention D: `(z − q)(qz + 1)/q = −[3]/[2]² = −τ(P₊)`. -/
theorem kappa4_eq {q : ℝ} (hq : 0 < q) :
    let z := q ^ 3 / (q ^ 2 + 1)
    (z - q) * (q * z + 1) / q = -((q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2) := by
  intro z
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h0 : q ≠ 0 := hq.ne'
  simp only [z]
  field_simp
  ring

/-- `τ(P₊) = [3]/[2]²` in polynomial form, `[2] = (q² + 1)/q`, `[3] = (q⁴ + q² + 1)/q²`. -/
theorem qint3_div_qint2_sq {q : ℝ} (hq : 0 < q) :
    ((q ^ 4 + q ^ 2 + 1) / q ^ 2) / ((q ^ 2 + 1) / q) ^ 2 =
      (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  have h0 : q ≠ 0 := hq.ne'
  have h3 : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp

/-! ## The pentagon premise fails for adjacent Hecke letters -/

/-- The pentagon itself is Cited result: arxiv-1102.4148v4#theorem:1.2 (Keller 2011, after
Faddeev–Kashaev 1994): `y₁y₂ = q y₂y₁ ⇒ E(y₁)E(y₂) = E(y₂)E(q^{−1/2}y₁y₂)E(y₁)`. It is not used
as a hypothesis here. This theorem shows the premise `y₁y₂ = r y₂y₁`, `r ≠ 1`, fails for adjacent
Hecke letters. -/
theorem no_qWeyl_of_character {A : Type*} [Ring A] [Algebra ℝ A] (χ : A →ₐ[ℝ] ℝ)
    (X₀ X₁ : A) {c r : ℝ} (hc : c ≠ 0) (h0 : χ X₀ = c) (h1 : χ X₁ = c)
    (hW : X₁ * X₀ = algebraMap ℝ A r * (X₀ * X₁)) : r = 1 := by
  have := congrArg χ hW
  simp only [map_mul, AlgHom.commutes, h0, h1, Algebra.algebraMap_self, RingHom.id_apply]
    at this
  have hcc : c * c ≠ 0 := mul_ne_zero hc hc
  have h2 : (r - 1) * (c * c) = 0 := by linear_combination -this
  rcases mul_eq_zero.mp h2 with h | h
  · linarith
  · exact absurd h hcc

/-- The trivial character `s ↦ q` respects the Hecke relation `s² = h s + 1`. -/
theorem trivial_character_hecke (q : ℝ) (hq : q ≠ 0) : q * q = (q - q⁻¹) * q + 1 := by
  field_simp
  ring

end QOU.MTowerF10

namespace QOU.MTowerF10

/-! ## F10b: the q-difference step is not a Kron rung of a connected ladder

For a ladder (Jacobi matrix) with spectral weights `wₖ ≥ 0`, `Σ wₖ = 1`, at the input node and
eigenvalues `pₖ`, Cramer's rule gives `det(1+xJ)/det(1+xJ_{≥1}) = 1/Z(x)`,
`Z(x) = Σₖ wₖ/(1 + x pₖ)`. The q-difference step needs that ratio to be `1 + x` (the factor of the
top eigenvalue `p₀ = 1`). The finite statement below shows this forces `wₖ = 0` for every `k` with
`pₖ < 1`: the input node is an eigenvector, so the ladder is disconnected there. -/

theorem kron_rung_forces_point_mass {ι : Type*} (s : Finset ι) (w pk : ι → ℝ) {x : ℝ}
    (hx : 0 < x) (hw : ∀ k ∈ s, 0 ≤ w k) (hp0 : ∀ k ∈ s, 0 ≤ pk k) (hp1 : ∀ k ∈ s, pk k ≤ 1)
    (hsum : ∑ k ∈ s, w k = 1)
    (hZ : ∑ k ∈ s, w k / (1 + x * pk k) = 1 / (1 + x)) :
    ∀ k ∈ s, pk k < 1 → w k = 0 := by
  have hx1 : 0 < 1 + x := by linarith
  -- multiply by (1 + x): Σ wₖ ((1+x)/(1+x pₖ) − 1) = 0, every term ≥ 0
  have hterm : ∀ k ∈ s, 0 ≤ w k * ((1 + x) / (1 + x * pk k) - 1) := by
    intro k hk
    have hd : 0 < 1 + x * pk k := by nlinarith [hp0 k hk]
    apply mul_nonneg (hw k hk)
    rw [sub_nonneg, le_div_iff₀ hd]
    nlinarith [hp1 k hk]
  have htot : ∑ k ∈ s, w k * ((1 + x) / (1 + x * pk k) - 1) = 0 := by
    have : ∑ k ∈ s, w k * ((1 + x) / (1 + x * pk k) - 1)
        = (1 + x) * ∑ k ∈ s, w k / (1 + x * pk k) - ∑ k ∈ s, w k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      ring
    rw [this, hZ, hsum]
    field_simp
    ring
  intro k hk hpk
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg hterm).mp htot k hk
  have hd : 0 < 1 + x * pk k := by nlinarith [hp0 k hk]
  have hpos : 0 < (1 + x) / (1 + x * pk k) - 1 := by
    rw [sub_pos, lt_div_iff₀ hd]
    nlinarith
  rcases mul_eq_zero.mp h0 with h | h
  · exact h
  · linarith

/-- The half-line exclusion gas (#10498 R3): the q-difference is the one-site shift,
`∏_{y<N+1} (1 + qx·q^{−(2y+1)}) = (1 + x) · ∏_{y<N} (1 + (x/q)·q^{−(2y+1)})`. -/
theorem gas_site_shift {q x : ℝ} (hq : q ≠ 0) (N : ℕ) :
    ∏ y ∈ Finset.range (N + 1), (1 + q * x * q⁻¹ ^ (2 * y + 1)) =
      (1 + x) * ∏ y ∈ Finset.range N, (1 + x / q * q⁻¹ ^ (2 * y + 1)) := by
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have h0 : 1 + q * x * q⁻¹ ^ (2 * 0 + 1) = 1 + x := by
    linear_combination x * hqu
  have hs : ∀ y : ℕ, 1 + q * x * q⁻¹ ^ (2 * (y + 1) + 1) = 1 + x / q * q⁻¹ ^ (2 * y + 1) := by
    intro y
    rw [div_eq_mul_inv]
    linear_combination (x * q⁻¹ ^ (2 * y + 2)) * hqu
  rw [Finset.prod_range_succ', Finset.prod_congr rfl (fun y _ => hs y), h0, mul_comm]

end QOU.MTowerF10

namespace QOU.MTowerF10

/-! ## F10c: why `M(−ρ)` — bar covariance selects the weight and the symmetric q-integer

`(c)`: on the Verma family `M(λ)` (K-weights `q^{λ−2m}`) the K-normalised log-determinant has
coefficients `Tr K^n / (n Tr K) = q^{(n−1)(λ+1)}/(n[n]_q)` (`verma_coeff`, with `t = q^λ`). They are
bar-invariant (`q ↦ q⁻¹`) iff `λ = −1` (`bar_selects_rho`). `(d)`: Markov stabilisation at
`z_D` forces the def's framing prefactor `q^{−n−2w}` (`stabilisation_forces_framing`), and the
per-strand exponent `−1` is exactly bar covariance of `(1+q²)ⁿ q^{an}` (`bar_prefactor_iff`).
`bar_zD`: `bar z_D = z_D − h`, the generator step of `τ_D(bar x) = bar τ_D(x)`. -/

theorem rpow_inj_of_one_lt {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

theorem verma_coeff {q t : ℝ} (hq : 1 < q) (ht : 0 < t) (k : ℕ) :
    t ^ (k + 1) / (1 - (q⁻¹ ^ 2) ^ (k + 1)) / (t / (1 - q⁻¹ ^ 2)) =
      (t * q) ^ k * ((q - q⁻¹) / (q ^ (k + 1) - q⁻¹ ^ (k + 1))) := by
  have hq0 : q ≠ 0 := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hu0 : 0 < q⁻¹ := by positivity
  have hA : 1 - (q⁻¹ ^ 2) ^ (k + 1) ≠ 0 := by
    have : (q⁻¹ ^ 2) ^ (k + 1) < 1 := pow_lt_one₀ (by positivity) (by nlinarith) (by omega)
    linarith
  have hB : 1 - q⁻¹ ^ 2 ≠ 0 := by nlinarith
  have hqnun : q ^ (k + 1) * q⁻¹ ^ (k + 1) = 1 := by rw [← mul_pow, mul_inv_cancel₀ hq0, one_pow]
  rw [inv_n_qint_eq_haar_moment hq (by omega : 1 ≤ k + 1)]
  rw [show (t * q) ^ k * (q * q⁻¹ ^ (k + 1) * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ (k + 1))))
      = t ^ k * (q ^ (k + 1) * q⁻¹ ^ (k + 1)) * ((1 - q⁻¹ ^ 2) / (1 - (q⁻¹ ^ 2) ^ (k + 1))) by ring,
    hqnun]
  field_simp
  ring

/-- Bar invariance of the `n = 2` coefficient `q^{λ+1}/[2]` (`[2]` is bar-invariant) selects `λ = −1`. -/
theorem bar_selects_rho {q l : ℝ} (hq : 1 < q) :
    q ^ (-(l + 1)) = q ^ (l + 1) ↔ l = -1 := by
  constructor
  · intro h
    have := rpow_inj_of_one_lt hq h
    linarith
  · rintro rfl
    norm_num

/-- Duplicates the corpus theorem
`HeckeTemperleyLieb/MarkovZFullBarCondition.lean` `zD_full_bar_covariant` (the cited source;
convention C fails it, `zC_fails_fullBar`). Kept here only so this probe file is self-contained. -/
theorem bar_zD {q : ℝ} (hq : 0 < q) :
    q⁻¹ ^ 3 / (q⁻¹ ^ 2 + 1) = q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  rw [inv_pow, inv_pow]
  field_simp
  ring

/-- Stabilisation data at `z_D`: `(1 + q²) z_D = q³` and `(1 + q²)(z_D − h) = q⁻¹`. -/
theorem stabilisation_data {q : ℝ} (hq : 0 < q) :
    (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1)) = q ^ 3 ∧
      (1 + q ^ 2) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) = q⁻¹ := by
  have h0 : q ≠ 0 := hq.ne'
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  constructor <;> field_simp <;> ring

/-- Invariance of `(1+q²)ⁿ q^{an+bw} τ` under positive (`q^{a+b}·q³ = 1`) and negative
(`q^{a−b}·q⁻¹ = 1`) stabilisation forces `a = −1`, `b = −2`: the def's `q^{−n−2w}`. -/
theorem stabilisation_forces_framing {q a b : ℝ} (hq : 1 < q)
    (hpos : q ^ (a + b) = q ^ (-3 : ℝ)) (hneg : q ^ (a - b) = q ^ (1 : ℝ)) :
    a = -1 ∧ b = -2 := by
  have h1 := rpow_inj_of_one_lt hq hpos
  have h2 := rpow_inj_of_one_lt hq hneg
  constructor <;> linarith

/-- Bar covariance of the per-strand prefactor: `bar((1+q²) q^a) = (1+q²) q^a` iff `a = −1`, and
then the prefactor is `[2] = q + q⁻¹`. -/
theorem bar_prefactor_iff {q a : ℝ} (hq : 1 < q) :
    (1 + q⁻¹ ^ 2) * q ^ (-a) = (1 + q ^ 2) * q ^ a ↔ a = -1 := by
  have hq0 : 0 < q := by linarith
  have hk : 1 + q⁻¹ ^ 2 = q ^ (-2 : ℝ) * (1 + q ^ 2) := by
    rw [Real.rpow_neg hq0.le, show ((2 : ℝ)) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    field_simp
    ring
  have hpos : 0 < 1 + q ^ 2 := by positivity
  rw [hk]
  constructor
  · intro h
    have h' : q ^ (-2 - a) = q ^ a := by
      rw [show (-2 - a) = (-2 : ℝ) + -a by ring, Real.rpow_add hq0]
      have := h
      field_simp at this ⊢
      nlinarith [this]
    have := rpow_inj_of_one_lt hq h'
    linarith
  · rintro rfl
    have h2 : q ^ (-2 : ℝ) = (q ^ 2)⁻¹ := by
      rw [Real.rpow_neg hq0.le, show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    rw [neg_neg, Real.rpow_one, Real.rpow_neg_one, h2]
    field_simp

theorem per_strand_qdim {q : ℝ} (hq : q ≠ 0) : (1 + q ^ 2) * q⁻¹ = q + q⁻¹ := by
  field_simp
  ring

end QOU.MTowerF10


namespace QOU.MTowerF10

/-! ## F10d: orientation of the colour tower (`r̃` vs `1/r̃`)

`inversion_commutes_bar`: any field automorphism `β` (the bar involution among them) commutes with
inversion, so if `f ∘ β = β ∘ f` then also `(f ∘ inv) ∘ β = β ∘ (f ∘ inv)`. Premise P (bar covariance)
therefore cannot select the orientation. `gas_particle_hole`: on `L` sites, inverting the fugacity is
particle–hole duality together with inverting the site energies:
`∏ (1 + x aᵧ) = x^L (∏ aᵧ) ∏ (1 + x⁻¹ aᵧ⁻¹)`. `E_first_zero`: the factor `m = 0` of `E` vanishes at
`x = −q`, the branch point of `f` and the radius of its defining series. -/

theorem inversion_commutes_bar {K : Type*} [Field K] (β : K ≃+* K) (f : K → K)
    (hf : ∀ x, f (β x) = β (f x)) : ∀ x, f (β x)⁻¹ = β (f x⁻¹) := by
  intro x
  rw [← map_inv₀, hf]

theorem gas_particle_hole {ι : Type*} (s : Finset ι) (a : ι → ℝ) {x : ℝ} (hx : x ≠ 0)
    (ha : ∀ y ∈ s, a y ≠ 0) :
    ∏ y ∈ s, (1 + x * a y) = x ^ s.card * (∏ y ∈ s, a y) * ∏ y ∈ s, (1 + x⁻¹ * (a y)⁻¹) := by
  rw [mul_assoc, ← Finset.prod_const, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun y hy => ?_)
  have := ha y hy
  field_simp
  ring

theorem E_first_zero {q : ℝ} (hq : q ≠ 0) : 1 + (-q) * q⁻¹ = 0 := by
  field_simp
  ring

end QOU.MTowerF10

namespace QOU.MTowerF10

/-! ## F10f: the particle–hole anomaly is the theta quasi-periodicity factor

With `L = ln q` and `u = ln x`, the Gaussian `G(u) = u²/(4L)` solves the log form of the theta
quasi-periodicity `θ(q²x) = q x θ(x)` (`θ(x) = Σₙ q^{−n²}xⁿ = E(x)E(1/x)(q⁻²;q⁻²)_∞`, Jacobi triple product,
checked to 1e-66 in `f10f_theta_connection_probe`): `G(u + 2L) − G(u) = u + L = ln(qx)`. It is even in
`u`, so the vacuum `x = 1` (the fixed point of `x ↦ 1/x`) selects no sector. -/

theorem gaussian_quasi_period {L u : ℝ} (hL : L ≠ 0) :
    (u + 2 * L) ^ 2 / (4 * L) - u ^ 2 / (4 * L) = u + L := by
  field_simp
  ring

theorem gaussian_even (L u : ℝ) : (-u) ^ 2 / (4 * L) = u ^ 2 / (4 * L) := by
  ring

end QOU.MTowerF10

namespace QOU.MTowerF10

/-! ## F10g: the colour weight `τ(P_k) = [k+1]/[2]^k` sums to `[2]²`

`[k+1] = (q^{k+1} − q^{−(k+1)})/(q − q⁻¹)`, so with `t = 1/[2]` the series is two geometric series with
ratios `q t = q²/(q²+1) < 1` and `t/q < 1`. -/

theorem colour_weight_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => (q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹) / (q + q⁻¹) ^ k)
      ((q + q⁻¹) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hs : 0 < q + q⁻¹ := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  set a := q / (q + q⁻¹) with ha
  set b := q⁻¹ / (q + q⁻¹) with hb
  have ha0 : 0 ≤ a := by positivity
  have hb0 : 0 ≤ b := by positivity
  have ha1 : a < 1 := by rw [ha, div_lt_one hs]; linarith
  have hb1 : b < 1 := by rw [hb, div_lt_one hs]; linarith
  have hA := (hasSum_geometric_of_lt_one ha0 ha1).mul_left (q / (q - q⁻¹))
  have hB := (hasSum_geometric_of_lt_one hb0 hb1).mul_left (q⁻¹ / (q - q⁻¹))
  have hAB := hA.sub hB
  have hqq0 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hq2 : -1 + q ^ 2 ≠ 0 := by nlinarith
  convert hAB using 1
  · funext k
    rw [ha, hb, div_pow, div_pow]
    have hsk : (q + q⁻¹) ^ k ≠ 0 := pow_ne_zero _ hs.ne'
    field_simp
    ring_nf
    linear_combination (-(q⁻¹ ^ k * (-1 + q ^ 2)⁻¹)) * hqq0
  · have h1 : 1 - a ≠ 0 := by linarith
    have h2 : 1 - b ≠ 0 := by linarith
    have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
    have e1 : 1 - a = q⁻¹ / (q + q⁻¹) := by
      rw [ha]; field_simp; ring
    have e2 : 1 - b = q / (q + q⁻¹) := by
      rw [hb]; field_simp; ring
    rw [e1, e2]
    field_simp
    ring_nf
    field_simp
    ring

end QOU.MTowerF10
