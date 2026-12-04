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

* **Hexagon ⇒ reflection.** The 2-cycle and hexagon relations force the even depth-one values,
  `z (2k) = −B_{2k} μ^{2k} / (2 (2k)!)` for `k ≥ 1`, and leave the odd ones free. This is the
  hypothesis `IsDepthOneHexagon μ z` below. It is cited (Enriquez 2006): here it is *not*
  derived in Lean from the hexagon equation in `ℚ⟨⟨A, B⟩⟩`. The probe
  `computations/probes/associator_depth_one_hexagon_probe.py` solves the 2-cycle and hexagon
  equations (no pentagon) for a general group-like `Φ` in exact arithmetic and finds the
  forced values `μ²/24`, `−μ⁴/1440` and `μ⁶/60480` for the words `AB`, `A³B` and `A⁵B` (degrees
  2, 4, 6; computed through degree 7), as the formula says, with the odd ones left free.

  `reflection_iff` proves, for `μ ≠ 0`, that this condition is *equivalent* to the formal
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

Everything is algebraic over a field of characteristic `0`. Sorry-free, axiom-free.
-/

namespace QOU.MathlibExt.AssociatorGamma

open PowerSeries Nat Finset

variable {K : Type*} [Field K] [CharZero K]

/-! ### Depth one and the hexagon -/

/-- Drinfeld's even depth-one value: `−B_{2k} μ^{2k} / (2 (2k)!)`. For `μ = 2πi` this is
Euler's `ζ(2k)`. -/
noncomputable def zetaBernoulli (μ : K) (k : ℕ) : K :=
  -(bernoulli (2 * k) : K) * μ ^ (2 * k) / (2 * ((2 * k)! : K))

/-- **Depth-one hexagon condition** (cited: Enriquez 2006; checked through degree 6 by the probe): the even depth-one values of an
associator with hexagon parameter `μ` are `zetaBernoulli μ k`. The odd values are free. -/
def IsDepthOneHexagon (μ : K) (z : ℕ → K) : Prop :=
  ∀ k : ℕ, 1 ≤ k → z (2 * k) = zetaBernoulli μ k

/-- `log Γ_Φ(u) = Σ_{n ≥ 2} z n · uⁿ / n`. -/
noncomputable def logGamma (z : ℕ → K) : K⟦X⟧ :=
  mk fun n => if 2 ≤ n then z n / n else 0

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
  · have hn : (n : K) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
    rcases Nat.even_or_odd n with he | ho
    · simp only [he, h2, and_self, if_true, he.neg_one_pow, one_mul]
      field_simp
      ring
    · have hne : ¬ Even n := Nat.not_even_iff_odd.mpr ho
      simp only [hne, false_and, if_false, h2, if_true, ho.neg_one_pow]
      ring
  · simp [h2]

/-- The formal reflection identity in logarithmic-derivative form:
`θ · (e^{μu} − 1) = (e^{μu} − 1) − (μu/2)(e^{μu} + 1)`, i.e.
`u · d/du log (Γ_Φ(u) Γ_Φ(−u)) = 1 − (μu/2) coth(μu/2)`, the logarithmic derivative of
`Γ_Φ(u) Γ_Φ(−u) = (μu/2) / sinh(μu/2)`. -/
def ReflectionIdentity (μ : K) (z : ℕ → K) : Prop :=
  thetaEven z * rescale μ (exp K - 1) =
    rescale μ (exp K - 1) - C (μ / 2) * X * rescale μ (exp K + 1)

/-- The even-Bernoulli series `S(t) = −Σ_{k ≥ 1} B_{2k} t^{2k} / (2k)!`. -/
noncomputable def evenBernoulli : K⟦X⟧ :=
  mk fun n => if Even n ∧ 2 ≤ n then -(bernoulli n : K) / (n ! : K) else 0

/-- `S = 1 − t/2 − t/(e^t − 1)` as series: `S = 1 − X/2 − bernoulliPowerSeries`. -/
theorem evenBernoulli_eq :
    (evenBernoulli : K⟦X⟧) = 1 - C (1 / 2 : K) * X - bernoulliPowerSeries K := by
  ext n
  simp only [evenBernoulli, bernoulliPowerSeries, coeff_mk, map_sub, coeff_one, coeff_C_mul,
    coeff_X]
  rcases n with _ | _ | n
  · simp
  · simp [bernoulli_one]
    norm_num
  · have h2 : 2 ≤ n + 2 := by omega
    simp only [h2, and_true, show n + 2 ≠ 0 by omega, show n + 2 ≠ 1 by omega, if_false,
      sub_zero, zero_sub, mul_zero]
    rcases Nat.even_or_odd (n + 2) with he | ho
    · simp [he, neg_div]
    · have hne : ¬ Even (n + 2) := Nat.not_even_iff_odd.mpr ho
      have hb : bernoulli (n + 2) = 0 := by
        rw [bernoulli_eq_bernoulli'_of_ne_one (by omega)]
        exact bernoulli'_odd_eq_zero ho (by omega)
      simp [hne, hb]

/-- The key identity `S · (e^t − 1) = (e^t − 1) − (t/2)(e^t + 1)`. -/
theorem evenBernoulli_mul :
    (evenBernoulli : K⟦X⟧) * (exp K - 1) =
      (exp K - 1) - C (1 / 2 : K) * X * (exp K + 1) := by
  rw [evenBernoulli_eq, sub_mul, sub_mul, bernoulliPowerSeries_mul_exp_sub_one, one_mul]
  have h2 : (C (1 / 2 : K)) * 2 = 1 := by
    rw [← map_ofNat (C (R := K)) 2, ← map_mul]; norm_num
  linear_combination X * h2

omit [CharZero K] in
theorem rescale_C' (a c : K) : rescale a (C c) = C c := by
  ext n
  rcases n with _ | n <;> simp [coeff_rescale, coeff_C]

theorem rescale_target (μ : K) :
    rescale μ ((exp K - 1) - C (1 / 2 : K) * X * (exp K + 1)) =
      rescale μ (exp K - 1) - C (μ / 2) * X * rescale μ (exp K + 1) := by
  simp only [map_sub, map_add, map_mul, map_one, rescale_X, rescale_C']
  rw [show C (μ / 2) = C (1 / 2 : K) * C μ by rw [← map_mul]; ring_nf]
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
    rw [h k hk, zetaBernoulli]
    have hf : ((2 * k)! : K) ≠ 0 := by exact_mod_cast factorial_ne_zero _
    field_simp
  · simp [hc]

/-- **Hexagon ⇒ reflection.** The depth-one hexagon condition implies the formal reflection
identity `Γ_Φ(u) Γ_Φ(−u) = (μu/2)/sinh(μu/2)` (logarithmic-derivative form). -/
theorem reflection_of_hexagon {μ : K} {z : ℕ → K} (h : IsDepthOneHexagon μ z) :
    ReflectionIdentity μ z := by
  unfold ReflectionIdentity
  rw [thetaEven_eq_of_hexagon h, ← map_mul, evenBernoulli_mul, rescale_target]

theorem rescale_exp_sub_one_ne_zero {μ : K} (hμ : μ ≠ 0) :
    rescale μ (exp K - 1) ≠ 0 := by
  intro h0
  have := congrArg (coeff 1) h0
  simp [coeff_rescale, coeff_exp] at this
  exact hμ this

/-- **Reflection ⇔ hexagon (depth one).** For `μ ≠ 0` the formal reflection identity holds
exactly when the even depth-one values are Drinfeld's `−B_{2k} μ^{2k}/(2(2k)!)`. -/
theorem reflection_iff {μ : K} (hμ : μ ≠ 0) (z : ℕ → K) :
    IsDepthOneHexagon μ z ↔ ReflectionIdentity μ z := by
  refine ⟨reflection_of_hexagon, fun hR => ?_⟩
  have hS : rescale μ (evenBernoulli : K⟦X⟧) * rescale μ (exp K - 1) =
      rescale μ (exp K - 1) - C (μ / 2) * X * rescale μ (exp K + 1) := by
    rw [← map_mul, evenBernoulli_mul, rescale_target]
  have hθ : thetaEven z = rescale μ evenBernoulli :=
    mul_right_cancel₀ (rescale_exp_sub_one_ne_zero hμ) (hR.trans hS.symm)
  intro k hk
  have := congrArg (coeff (2 * k)) hθ
  simp only [thetaEven, evenBernoulli, coeff_mk, coeff_rescale] at this
  have hc : Even (2 * k) ∧ 2 ≤ 2 * k := ⟨even_two_mul k, by omega⟩
  simp only [hc, and_self, if_true] at this
  have hz : z (2 * k) = μ ^ (2 * k) * (-(bernoulli (2 * k) : K) / ((2 * k)! : K)) / 2 := by
    linear_combination this / 2
  rw [hz, zetaBernoulli]
  have hf : ((2 * k)! : K) ≠ 0 := by exact_mod_cast factorial_ne_zero _
  field_simp

omit [CharZero K] in
/-- The hexagon leaves the odd depth-one values free: changing `z` at odd arguments keeps the
condition. -/
theorem isDepthOneHexagon_of_eq_even {μ : K} {z z' : ℕ → K} (h : IsDepthOneHexagon μ z)
    (he : ∀ n, Even n → z' n = z n) : IsDepthOneHexagon μ z' :=
  fun k hk => (he _ (even_two_mul k)).trans (h k hk)

/-- Degree two: `z 2 = −μ²/24`; for `μ = 2πi` this is `ζ(2) = π²/6`. -/
theorem zetaBernoulli_one (μ : K) : zetaBernoulli μ 1 = -μ ^ 2 / 24 := by
  have hb : bernoulli 2 = 1 / 6 := by
    rw [bernoulli_eq_bernoulli'_of_ne_one (by norm_num), bernoulli'_two]
  simp [zetaBernoulli, hb]
  ring

/-! ### Level `N`: distribution and multiplication -/

/-- The log-Taylor series of `Γ(x + u)` beyond its linear term, from Hurwitz-type data
`h n = ζ(n, x)`: `Σ_{n ≥ 2} (−1)ⁿ h n uⁿ / n`. -/
noncomputable def logGammaSeries (h : ℕ → K) : K⟦X⟧ :=
  mk fun n => if 2 ≤ n then (-1) ^ n * h n / n else 0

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
      rw [← Finset.sum_div, ← Finset.mul_sum, hd n h2]
      ring
    · simp [h2]
  · intro hs n h2
    have := congrArg (coeff n) hs
    simp only [map_sum, logGammaSeries, coeff_mk, coeff_rescale, h2, if_true] at this
    rw [← Finset.sum_div, ← Finset.mul_sum] at this
    have hn : (n : K) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
    have hs1 : ((-1 : K) ^ n) ≠ 0 := pow_ne_zero _ (by norm_num)
    field_simp at this
    exact this

end QOU.MathlibExt.AssociatorGamma
