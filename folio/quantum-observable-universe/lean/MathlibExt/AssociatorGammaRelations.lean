import Mathlib.NumberTheory.Bernoulli
import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# The two standard `Γ`-relations from braid data: hexagon and level change

For a Drinfeld associator `Φ ∈ ℚ⟨⟨A, B⟩⟩` with hexagon parameter `μ`, write
`z n = −(coefficient of A^{n−1}B in Φ)` for its *depth-one* data (for `Φ_KZ` with `μ = 2πi`
these are the values `ζ(n)`). They are packaged into the formal series
`Γ_Φ(u) = exp (Σ_{n ≥ 2} z n · uⁿ / n)`. For `Φ_KZ` Drinfeld (1991, formula (2.15), checked
against the OCR text in `library/drinfeld1991-quasitriangular/`) computes the whole metabelian
image of `log Φ_KZ` as `Γ(1 − u)Γ(1 − v)/Γ(1 − u − v)`; the Γ-function of a general associator
is studied by Enriquez (2006, arXiv math/0502084; cited, not consulted from the sandbox). Two facts about these series are the braid-side
origin of the two standard relations among values of `Γ`:

* **Hexagon ⇒ reflection.** For associators (2-cycle, hexagon and pentagon) the even depth-one
  values are `z (2k) = −B_{2k} μ^{2k} / (2 (2k)!)` for `k ≥ 1` (Enriquez 2006, Cor. 0.4); that the
  2-cycle and hexagon alone force them and leave the odd ones free is conjectural. This is the
  hypothesis `IsDepthOneHexagon μ z` below, stated in the factorial-multiplied (divided-power)
  form `2 · (2k)! · z (2k) = −B_{2k} μ^{2k}`, which is the same condition because `(2k)!` is a
  unit in any `ℚ`-algebra. For associators over `ℚ` with `μ = 1` it is derived from the
  hexagon, with the pentagon on commuting arguments, in `QOU.BraidsAndKnots.HAdicDrinfeld.DepthOneHexagon` (Drinfeld 1991; Enriquez 2006),
  for every `k`. The probe
  `computations/probes/associator_depth_one_hexagon_probe.py` solves the 2-cycle and hexagon
  equations (no pentagon) for a general group-like `Φ` in exact arithmetic and finds the
  forced values `μ²/24`, `−μ⁴/1440` and `μ⁶/60480` for the words `AB`, `A³B` and `A⁵B` (degrees
  2, 4, 6; computed through degree 7), as the formula says, with the odd ones left free.

  `reflection_iff` proves, for `μ` a unit, that this condition is *equivalent* to the formal
  reflection identity `Γ_Φ(u) Γ_Φ(−u) = (μu/2) / sinh(μu/2)`, in the logarithmic-derivative
  form that needs no `log` or `sinh`:
  `θ · (e^{μu} − 1) = (e^{μu} − 1) − (μu/2)(e^{μu} + 1)`, where
  `θ = u · d/du log (Γ_Φ(u) Γ_Φ(−u))` (`thetaEven`, see `coeff_thetaEven_eq`). For `Φ_KZ`
  with `u = 2πi t` this is Euler's reflection `Γ(1 − t) Γ(1 + t) = πt / sin(πt)`.

* **Level change ⇒ multiplication.** At level `N` (cyclotomic associators, Enriquez 2007), the
  depth-one data of the `N` strands obey a distribution relation. In Hurwitz form, `h j n`
  standing for `ζ(n, x + j/N)` and `g n` for `ζ(n, N x)`, it reads
  `Σ_{j < N} h j n = Nⁿ g n` (`IsDistribution`). `multiplication_iff` proves this is
  equivalent to the formal Gauss multiplication formula
  `Σ_j log Γ_j(u) = log Γ_*(N u)` for the log-Taylor series beyond the linear term
  (`logGammaSeries`), i.e. `∏_j Γ(x + j/N + u) ∝ Γ(N x + N u)` up to the factor
  `e^{(linear)}·const`.

That these two relations generate *all* relations among `Γ(a)`, `a ∈ ℚ`, is the
Rohrlich–Lang conjecture; it is a named hypothesis in a sibling file
(`RohrlichLangConjecture`, `GammaRationalRelations.lean`), never used here.

Everything is algebraic over a commutative `ℚ`-algebra `K` (no field, no division by a
factorial: the even-Bernoulli series is read off Mathlib's `bernoulliPowerSeries`). Over a field
of characteristic `0` these are the same statements, with "unit" meaning "nonzero".
Sorry-free, axiom-free.
-/

namespace AssociatorGamma

open PowerSeries Nat Finset

variable {K : Type*} [CommRing K] [Algebra ℚ K]

/-- Every nonzero natural number is a unit in a `ℚ`-algebra. -/
theorem isUnit_natCast {n : ℕ} (hn : n ≠ 0) : IsUnit (n : K) := by
  have h : IsUnit (n : ℚ) := (Nat.cast_ne_zero.mpr hn).isUnit
  simpa using h.map (algebraMap ℚ K)

/-! ### Depth one and the hexagon -/

/-- **Depth-one hexagon condition** (Drinfeld 1991; Enriquez 2006; proved for associators over `ℚ`
in `DepthOneHexagon.isDepthOneHexagon`): the even depth-one values of an associator with hexagon parameter `μ` are Drinfeld's
`z (2k) = −B_{2k} μ^{2k} / (2 (2k)!)`, written without division as
`2 · (2k)! · z (2k) = −B_{2k} μ^{2k}`. For `μ = 2πi` this is Euler's `ζ(2k)`. The odd values
are free. -/
def IsDepthOneHexagon (μ : K) (z : ℕ → K) : Prop :=
  ∀ k : ℕ, 1 ≤ k → 2 * ((2 * k)! : K) * z (2 * k) = -algebraMap ℚ K (bernoulli (2 * k)) * μ ^ (2 * k)

/-- `log Γ_Φ(u) = Σ_{n ≥ 2} z n · uⁿ / n`, with `1/n` the inverse of the unit `n`. -/
noncomputable def logGamma (z : ℕ → K) : K⟦X⟧ :=
  mk fun n => if 2 ≤ n then Ring.inverse (n : K) * z n else 0

/-- `θ(u) = Σ_{k ≥ 1} 2 z(2k) u^{2k}`, which is `u · d/du` of `log Γ_Φ(u) + log Γ_Φ(−u)`
(`coeff_thetaEven_eq`). -/
noncomputable def thetaEven (z : ℕ → K) : K⟦X⟧ :=
  mk fun n => if Even n ∧ 2 ≤ n then 2 * z n else 0

/-- `θ` is the Euler derivative `u · d/du` of the even part `log Γ_Φ(u) + log Γ_Φ(−u)`:
its `n`-th coefficient is `n` times the `n`-th coefficient of the even part. -/
theorem coeff_thetaEven_eq (z : ℕ → K) (n : ℕ) :
    coeff n (thetaEven z) = n * coeff n (logGamma z + rescale (-1 : K) (logGamma z)) := by
  simp only [thetaEven, logGamma, coeff_mk, map_add, coeff_rescale]
  by_cases h2 : 2 ≤ n
  · have hn : (n : K) * Ring.inverse (n : K) = 1 :=
      Ring.mul_inverse_cancel _ (isUnit_natCast (by omega))
    rcases Nat.even_or_odd n with he | ho
    · simp only [he, h2, and_self, if_true, he.neg_one_pow, one_mul]
      linear_combination (-2 * z n) * hn
    · have hne : ¬ Even n := Nat.not_even_iff_odd.mpr ho
      simp only [hne, false_and, if_false, h2, if_true, ho.neg_one_pow]
      ring
  · simp [h2]

/-- The formal reflection identity in logarithmic-derivative form:
`θ · (e^{μu} − 1) = (e^{μu} − 1) − (μu/2)(e^{μu} + 1)`, i.e.
`u · d/du log (Γ_Φ(u) Γ_Φ(−u)) = 1 − (μu/2) coth(μu/2)`, the logarithmic derivative of
`Γ_Φ(u) Γ_Φ(−u) = (μu/2) / sinh(μu/2)`. Here `μ/2` is `algebraMap ℚ K (1/2) · μ`. -/
def ReflectionIdentity (μ : K) (z : ℕ → K) : Prop :=
  thetaEven z * rescale μ (exp K - 1) =
    rescale μ (exp K - 1) - C (algebraMap ℚ K (1 / 2) * μ) * X * rescale μ (exp K + 1)

/-- The even-Bernoulli series `S(t) = −Σ_{k ≥ 1} B_{2k} t^{2k} / (2k)!`, read off the
coefficients of Mathlib's `bernoulliPowerSeries`. -/
noncomputable def evenBernoulli : K⟦X⟧ :=
  mk fun n => if Even n ∧ 2 ≤ n then -coeff n (bernoulliPowerSeries K) else 0

/-- The `n`-th coefficient of `bernoulliPowerSeries`, multiplied out: `n! · cₙ = Bₙ`. -/
theorem factorial_mul_coeff_bernoulliPowerSeries (n : ℕ) :
    (n ! : K) * coeff n (bernoulliPowerSeries K) = algebraMap ℚ K (bernoulli n) := by
  have hf : ((n ! : ℕ) : ℚ) ≠ 0 := by exact_mod_cast factorial_ne_zero n
  have h : ((n ! : ℕ) : ℚ) * (bernoulli n * ((n ! : ℕ) : ℚ)⁻¹) = bernoulli n := by
    rw [mul_comm, mul_assoc, inv_mul_cancel₀ hf, mul_one]
  have := congrArg (algebraMap ℚ K) h
  simpa [bernoulliPowerSeries, coeff_mk, div_eq_mul_inv] using this

theorem coeff_bernoulliPowerSeries_odd {n : ℕ} (ho : Odd n) (h1 : n ≠ 1) :
    coeff n (bernoulliPowerSeries K) = 0 := by
  have hb : bernoulli n = 0 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one h1]
    exact bernoulli'_eq_zero_of_odd ho (by obtain ⟨m, rfl⟩ := ho; omega)
  simp [bernoulliPowerSeries, coeff_mk, hb]

theorem coeff_bernoulliPowerSeries_zero : coeff 0 (bernoulliPowerSeries K) = 1 := by
  simp [bernoulliPowerSeries, coeff_mk]

theorem coeff_bernoulliPowerSeries_one :
    coeff 1 (bernoulliPowerSeries K) = -algebraMap ℚ K (1 / 2) := by
  simp [bernoulliPowerSeries, coeff_mk, bernoulli_one]
  norm_num

/-- `S = 1 − t/2 − t/(e^t − 1)` as series: `S = 1 − X/2 − bernoulliPowerSeries`. -/
theorem evenBernoulli_eq :
    (evenBernoulli : K⟦X⟧) = 1 - C (algebraMap ℚ K (1 / 2)) * X - bernoulliPowerSeries K := by
  ext n
  simp only [evenBernoulli, coeff_mk, map_sub, coeff_one, coeff_C_mul, coeff_X]
  rcases n with _ | _ | n
  · simp [coeff_bernoulliPowerSeries_zero]
  · simp [coeff_bernoulliPowerSeries_one]
  · have h2 : 2 ≤ n + 2 := by omega
    simp only [h2, and_true, show n + 2 ≠ 0 by omega, show n + 2 ≠ 1 by omega, if_false,
      sub_zero, zero_sub, mul_zero]
    rcases Nat.even_or_odd (n + 2) with he | ho
    · simp [he]
    · have hne : ¬ Even (n + 2) := Nat.not_even_iff_odd.mpr ho
      simp [hne, coeff_bernoulliPowerSeries_odd ho (by omega)]

/-- The key identity `S · (e^t − 1) = (e^t − 1) − (t/2)(e^t + 1)`. -/
theorem evenBernoulli_mul :
    (evenBernoulli : K⟦X⟧) * (exp K - 1) =
      (exp K - 1) - C (algebraMap ℚ K (1 / 2)) * X * (exp K + 1) := by
  rw [evenBernoulli_eq, sub_mul, sub_mul, bernoulliPowerSeries_mul_exp_sub_one, one_mul]
  have h2 : (C (algebraMap ℚ K (1 / 2))) * 2 = 1 := by
    rw [← map_ofNat (C (R := K)) 2, ← map_mul, ← map_ofNat (algebraMap ℚ K) 2, ← map_mul]
    norm_num
  linear_combination X * h2

omit [Algebra ℚ K] in
theorem rescale_C' (a c : K) : rescale a (C c) = C c := by
  ext n
  rcases n with _ | n <;> simp [coeff_rescale, coeff_C]

theorem rescale_target (μ : K) :
    rescale μ ((exp K - 1) - C (algebraMap ℚ K (1 / 2)) * X * (exp K + 1)) =
      rescale μ (exp K - 1) - C (algebraMap ℚ K (1 / 2) * μ) * X * rescale μ (exp K + 1) := by
  simp only [map_sub, map_add, map_mul, map_one, rescale_X, rescale_C']
  ring

/-- Under the depth-one hexagon condition, `θ = S(μu)`. -/
theorem thetaEven_eq_of_hexagon {μ : K} {z : ℕ → K} (h : IsDepthOneHexagon μ z) :
    thetaEven z = rescale μ evenBernoulli := by
  ext n
  simp only [thetaEven, evenBernoulli, coeff_mk, coeff_rescale]
  by_cases hc : Even n ∧ 2 ≤ n
  · obtain ⟨⟨k, rfl⟩, h2⟩ := hc
    have hk : 1 ≤ k := by omega
    have e : k + k = 2 * k := by ring
    rw [e] at h2 ⊢
    simp only [even_two_mul, h2, and_self, if_true]
    have hu : IsUnit ((2 * k)! : K) := isUnit_natCast (factorial_ne_zero _)
    have hz := h k hk
    have hb := factorial_mul_coeff_bernoulliPowerSeries (K := K) (2 * k)
    apply hu.mul_left_cancel
    linear_combination hz + μ ^ (2 * k) * hb
  · simp [hc]

/-- **Hexagon ⇒ reflection.** The depth-one hexagon condition implies the formal reflection
identity `Γ_Φ(u) Γ_Φ(−u) = (μu/2)/sinh(μu/2)` (logarithmic-derivative form). -/
theorem reflection_of_hexagon {μ : K} {z : ℕ → K} (h : IsDepthOneHexagon μ z) :
    ReflectionIdentity μ z := by
  unfold ReflectionIdentity
  rw [thetaEven_eq_of_hexagon h, ← map_mul, evenBernoulli_mul, rescale_target]

/-- For a unit `μ`, `e^{μu} − 1 = u · (unit)` cancels on the right in `K⟦X⟧`. -/
theorem rescale_exp_sub_one_cancel {μ : K} (hμ : IsUnit μ) {f g : K⟦X⟧}
    (h : f * rescale μ (exp K - 1) = g * rescale μ (exp K - 1)) : f = g := by
  have hdecomp : rescale μ (exp K - 1) = X * mk fun n => coeff (n + 1) (rescale μ (exp K - 1)) := by
    ext n
    rcases n with _ | n
    · simp only [map_sub, coeff_rescale, coeff_exp, coeff_one, coeff_zero_X_mul]
      simp
    · rw [coeff_succ_X_mul, coeff_mk]
  have hunit : IsUnit (mk fun n => coeff (n + 1) (rescale μ (exp K - 1)) : K⟦X⟧) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]
    simpa [coeff_rescale, coeff_exp] using hμ
  rw [hdecomp, ← mul_assoc, ← mul_assoc] at h
  have h' := hunit.mul_right_cancel h
  rw [mul_comm f X, mul_comm g X] at h'
  exact PowerSeries.X_mul_cancel h'

/-- **Reflection ⇔ hexagon (depth one).** For a unit `μ` the formal reflection identity holds
exactly when the even depth-one values are Drinfeld's `−B_{2k} μ^{2k}/(2(2k)!)`. -/
theorem reflection_iff {μ : K} (hμ : IsUnit μ) (z : ℕ → K) :
    IsDepthOneHexagon μ z ↔ ReflectionIdentity μ z := by
  refine ⟨reflection_of_hexagon, fun hR => ?_⟩
  have hS : rescale μ (evenBernoulli : K⟦X⟧) * rescale μ (exp K - 1) =
      rescale μ (exp K - 1) - C (algebraMap ℚ K (1 / 2) * μ) * X * rescale μ (exp K + 1) := by
    rw [← map_mul, evenBernoulli_mul, rescale_target]
  have hθ : thetaEven z = rescale μ evenBernoulli :=
    rescale_exp_sub_one_cancel hμ (hR.trans hS.symm)
  intro k hk
  have := congrArg (coeff (2 * k)) hθ
  simp only [thetaEven, evenBernoulli, coeff_mk, coeff_rescale] at this
  have hc : Even (2 * k) ∧ 2 ≤ 2 * k := ⟨even_two_mul k, by omega⟩
  simp only [hc, and_self, if_true] at this
  have hb := factorial_mul_coeff_bernoulliPowerSeries (K := K) (2 * k)
  linear_combination ((2 * k)! : K) * this - μ ^ (2 * k) * hb

/-- The hexagon leaves the odd depth-one values free: changing `z` at odd arguments keeps the
condition. -/
theorem isDepthOneHexagon_of_eq_even {μ : K} {z z' : ℕ → K} (h : IsDepthOneHexagon μ z)
    (he : ∀ n, Even n → z' n = z n) : IsDepthOneHexagon μ z' :=
  fun k hk => (he _ (even_two_mul k)).symm ▸ h k hk

/-- Degree two: `24 · z 2 = −μ²` under the hexagon condition; for `μ = 2πi` this is
`ζ(2) = π²/6`. -/
theorem hexagon_degree_two {μ : K} {z : ℕ → K} (h : IsDepthOneHexagon μ z) :
    24 * z 2 = -μ ^ 2 := by
  have hb : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  have h1 := h 1 le_rfl
  have hb' : algebraMap ℚ K (bernoulli 2) * 6 = 1 := by
    rw [hb, ← map_ofNat (algebraMap ℚ K) 6, ← map_mul]; norm_num
  norm_num [factorial] at h1
  rw [hb] at hb'
  linear_combination 6 * h1 - μ ^ 2 * hb'

/-! ### Level `N`: distribution and multiplication -/

/-- The log-Taylor series of `Γ(x + u)` beyond its linear term, from Hurwitz-type data
`h n = ζ(n, x)`: `Σ_{n ≥ 2} (−1)ⁿ h n uⁿ / n`. -/
noncomputable def logGammaSeries (h : ℕ → K) : K⟦X⟧ :=
  mk fun n => if 2 ≤ n then (-1) ^ n * h n * Ring.inverse (n : K) else 0

/-- The distribution relation at level `N`: `Σ_{j < N} h j n = Nⁿ g n` for `n ≥ 2`
(`h j n = ζ(n, x + j/N)`, `g n = ζ(n, N x)`). -/
def IsDistribution (N : ℕ) (h : Fin N → ℕ → K) (g : ℕ → K) : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∑ j, h j n = (N : K) ^ n * g n

/-- **Level change ⇔ multiplication.** The distribution relation is equivalent to the formal
Gauss multiplication formula `Σ_j log Γ(x + j/N + u) = log Γ(N x + N u)` (beyond the linear
terms). -/
theorem multiplication_iff (N : ℕ) (h : Fin N → ℕ → K) (g : ℕ → K) :
    IsDistribution N h g ↔ ∑ j, logGammaSeries (h j) = rescale (N : K) (logGammaSeries g) := by
  constructor
  · intro hd
    ext n
    simp only [map_sum, logGammaSeries, coeff_mk, coeff_rescale]
    by_cases h2 : 2 ≤ n
    · simp only [h2, if_true]
      rw [← Finset.sum_mul, ← Finset.mul_sum, hd n h2]
      ring
    · simp [h2]
  · intro hs n h2
    have := congrArg (coeff n) hs
    simp only [map_sum, logGammaSeries, coeff_mk, coeff_rescale, h2, if_true] at this
    rw [← Finset.sum_mul, ← Finset.mul_sum] at this
    have hn : (n : K) * Ring.inverse (n : K) = 1 :=
      Ring.mul_inverse_cancel _ (isUnit_natCast (by omega))
    have hs1 : (-1 : K) ^ n * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
    linear_combination ((-1) ^ n * (n : K)) * this - ((∑ j, h j n) - (N : K) ^ n * g n) * hs1
      - ((∑ j, h j n) - (N : K) ^ n * g n) * (-1) ^ n * (-1) ^ n * hn

end AssociatorGamma
