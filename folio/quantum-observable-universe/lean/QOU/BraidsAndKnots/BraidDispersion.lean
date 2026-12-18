import Mathlib.Tactic

/-!
# QOU.BraidsAndKnots.BraidDispersion

Exact identities behind the table "dispersion per braid operation"
(`braids-and-knots/braid-operation-dispersion-table-data`).

1. **Fusion edge.** The sequence `d` defined by the Chebyshev-`U` recurrence at
   `2x = q + q⁻¹` is the symmetric quantum integer: `(q - q⁻¹) · d n = q^(n+1) - q⁻¹^(n+1)`.
   So the Perron vector of the fusion graph of `V₁` (quantum dimensions `[n+1]_q`)
   is `U_n((q+q⁻¹)/2)`, the Rogers / continuous `q`-ultraspherical member at `β = q`.
2. **Large-colour edge.** The little `q`-Jacobi eigenvalue `[n]_{q⁻²} · [n+1]_{q²}`
   (asymmetric `q`-numbers) is `q · [n]_q · [n+1]_q` (symmetric), a rescaled `U_q(sl₂)`
   Casimir. Stated cleared of denominators.
3. **TL / XXZ chain, one magnon.** On a periodic chain a translation eigenvector with
   eigenvalue `ω` is an eigenvector of the one-magnon Hamiltonian with energy
   `D·(N - 4) + 2·(ω + ω⁻¹)`: the classical cosine, with `q` entering only through `D`.
4. **Archimedean, `q > 1`.** The `q`-Casimir eigenvalue is unbounded: for every `ε > 0`
   some mode has `ε · q · [n]_q · [n+1]_q > 1`. So a bound that needs
   `ħ_q² λ_n < 1` cannot hold uniformly in `n` if `λ_n` is this eigenvalue.

5. **Vertex-operator modes.** The vacuum mode trace `E(s^m)` is a two-atom sum on `q` and
   `-q⁻¹` with weights fixed by the Markov value `z` alone (`voTrace_two_atom`); the even modes
   are Chebyshev at `2t = q² + q⁻²` (`voTrace_even_chebyshev`); at the Jones–Ocneanu value both
   weights are positive (`voWeights_jonesOcneanu`); on a two-row block the branching weights sum
   to one (`twoRow_weights_sum`) and the addable contents differ by one Casimir step
   (`twoRow_content_gap`).

Items 1–3 and 5 are over a commutative ring (AGENTS.md §7c). Item 4 needs the order on `ℝ`.
-/

namespace QOU.BraidsAndKnots.BraidDispersion

section Generic

variable {R : Type*} [CommRing R]

/-- Chebyshev-`U` recurrence at `2x = q + Ring.inverse q`: `d 0 = 1`, `d 1 = q + Ring.inverse q`,
`d (n+2) = (q + Ring.inverse q) d (n+1) - d n`. -/
noncomputable def fusionPerron (q : R) : ℕ → R
  | 0 => 1
  | 1 => q + Ring.inverse q
  | n + 2 => (q + Ring.inverse q) * fusionPerron q (n + 1) - fusionPerron q n

/-- **Fusion edge.** The Chebyshev-`U` sequence at `2x = q + Ring.inverse q` is the symmetric quantum
integer `[n+1]_q`, stated cleared of the denominator `q - Ring.inverse q`. -/
theorem fusionPerron_eq_qint (q : R) (hq : IsUnit q) (n : ℕ) :
    (q - Ring.inverse q) * fusionPerron q n = q ^ (n + 1) - Ring.inverse q ^ (n + 1) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [fusionPerron]
    | 1, _ =>
      simp only [fusionPerron]
      ring
    | n + 2, ih =>
      have h1 := ih (n + 1) (by omega)
      have h0 := ih n (by omega)
      simp only [fusionPerron]
      have : (q - Ring.inverse q) *
            ((q + Ring.inverse q) * fusionPerron q (n + 1) - fusionPerron q n)
          = (q + Ring.inverse q) * ((q - Ring.inverse q) * fusionPerron q (n + 1))
            - (q - Ring.inverse q) * fusionPerron q n := by
        ring
      rw [this, h1, h0]
      have hqp : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
      linear_combination (q ^ (n + 1) - Ring.inverse q ^ (n + 1)) * hqp

/-- **Large-colour edge.** Little `q`-Jacobi eigenvalue versus the symmetric `q`-Casimir,
cleared of denominators: with `[n]_{q⁻²} = (1 - q⁻²ⁿ)/(1 - q⁻²)`,
`[n+1]_{q²} = (q^{2n+2} - 1)/(q² - 1)` and `[n]_q = (qⁿ - q⁻ⁿ)/(q - Ring.inverse q)`,
`[n]_{q⁻²} [n+1]_{q²} = q [n]_q [n+1]_q`. -/
theorem littleQJacobi_eigenvalue_eq_qCasimir (q : R) (hq : IsUnit q) (n : ℕ) :
    (1 - Ring.inverse q ^ (2 * n)) * (q ^ (2 * n + 2) - 1) * (q - Ring.inverse q) ^ 2
      = q * ((q ^ n - Ring.inverse q ^ n) * (q ^ (n + 1) - Ring.inverse q ^ (n + 1)))
          * ((1 - Ring.inverse q ^ 2) * (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel _ hq
  have hab : q ^ n * Ring.inverse q ^ n = 1 := by rw [← mul_pow, e, one_pow]
  have h1 : Ring.inverse q ^ (2 * n) = (Ring.inverse q ^ n) ^ 2 := by rw [← pow_mul, mul_comm]
  have h2 : q ^ (2 * n + 2) = (q ^ n) ^ 2 * q ^ 2 := by rw [← pow_mul, ← pow_add, mul_comm]
  rw [h1, h2, pow_succ q n, pow_succ (Ring.inverse q) n]
  generalize q ^ n = a at hab ⊢
  generalize Ring.inverse q ^ n = b at hab ⊢
  generalize Ring.inverse q = i at e ⊢
  linear_combination (-q * (b * a * q ^ 3 - 2 * b * a * q ^ 2 * i + b * a * q * i ^ 2
      + q ^ 3 * i ^ 2
      + q ^ 2 * i ^ 3 - 3 * q ^ 2 * i + q - i ^ 3 + i)) * hab
    + (b ^ 2 * q ^ 2 * i ^ 2 - b ^ 2 * q ^ 2 + b ^ 2 * q * i - b ^ 2 * i ^ 2 + a ^ 2 * q ^ 3 * i
      - a ^ 2 * q ^ 2 - q ^ 3 * i - q ^ 2 * i ^ 2 + 2 * q ^ 2 - q * i + i ^ 2) * e

/-- **One magnon of the TL / XXZ chain.** If `f` is a translation eigenvector,
`f (s+1) = ω f s` with `ω ≠ 0`, then the one-magnon Hamiltonian
`(H f) s = 2 f (s+1) + 2 f (s-1) + D (N-4) f s` acts on it by the scalar
`D (N-4) + 2 (ω + Ring.inverse ω)`. The dispersion is the Laurent polynomial `ω + Ring.inverse ω`
(the cosine at `ω = e^{ik}`); the anisotropy `D` enters only additively. -/
theorem oneMagnon_dispersion {N : ℕ} (D ω : R) (hω : IsUnit ω) (f : ZMod N → R)
    (hf : ∀ s, f (s + 1) = ω * f s) (s : ZMod N) :
    2 * f (s + 1) + 2 * f (s - 1) + D * ((N : R) - 4) * f s
      = (D * ((N : R) - 4) + 2 * (ω + Ring.inverse ω)) * f s := by
  have h1 : f s = ω * f (s - 1) := by
    have := hf (s - 1)
    simpa using this
  have h2 : f (s - 1) = Ring.inverse ω * f s := by
    rw [h1, ← mul_assoc, Ring.inverse_mul_cancel _ hω, one_mul]
  rw [hf s, h2]
  ring

end Generic

section Archimedean

/-- **Archimedean, `q > 1`.** The `q`-Casimir eigenvalue `q [n]_q [n+1]_q` is unbounded:
for every `ε > 0` there is a mode `n` with `ε · q [n]_q [n+1]_q > 1`.
Stated with `[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`. -/
theorem qCasimir_unbounded (q ε : ℝ) (hq : 1 < q) (hε : 0 < ε) :
    ∃ n : ℕ, 1 < ε * (q * ((q ^ n - q⁻¹ ^ n) * (q ^ (n + 1) - q⁻¹ ^ (n + 1)))
      / (q - q⁻¹) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hd : 0 < q - q⁻¹ := by linarith
  set M : ℝ := (q - q⁻¹) ^ 2 / (ε * q) + 1 with hM
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (M + 1) hq
  refine ⟨n, ?_⟩
  have hpos2 : 0 < (q - q⁻¹) ^ 2 := by positivity
  have hMpos : 1 ≤ M := by
    have : 0 ≤ (q - q⁻¹) ^ 2 / (ε * q) := by positivity
    linarith
  have hinvn : q⁻¹ ^ n ≤ 1 := pow_le_one₀ hqi0.le hqi.le
  have hinvn1 : q⁻¹ ^ (n + 1) ≤ 1 := pow_le_one₀ hqi0.le hqi.le
  have hqn1 : q ^ n ≤ q ^ (n + 1) := pow_le_pow_right₀ hq.le (Nat.le_succ n)
  set x := q ^ n - 1 with hx
  have hxM : M < x := by linarith
  have hA : x ≤ q ^ n - q⁻¹ ^ n := by linarith
  have hB : x ≤ q ^ (n + 1) - q⁻¹ ^ (n + 1) := by linarith
  have hx0 : 0 < x := by linarith
  have hprod : x * x ≤ (q ^ n - q⁻¹ ^ n) * (q ^ (n + 1) - q⁻¹ ^ (n + 1)) :=
    mul_le_mul hA hB hx0.le (by linarith)
  have hxx : M < x * x := by nlinarith
  rw [mul_div_assoc', lt_div_iff₀ hpos2, one_mul]
  have key : (q - q⁻¹) ^ 2 < ε * q * M := by
    rw [hM]
    have hεq : 0 < ε * q := by positivity
    have hc : ε * q * ((q - q⁻¹) ^ 2 / (ε * q)) = (q - q⁻¹) ^ 2 :=
      mul_div_cancel₀ _ hεq.ne'
    rw [mul_add, hc]
    nlinarith
  calc (q - q⁻¹) ^ 2 < ε * q * M := key
    _ ≤ ε * q * (x * x) := by
        have : 0 < ε * q := by positivity
        nlinarith
    _ ≤ ε * (q * ((q ^ n - q⁻¹ ^ n) * (q ^ (n + 1) - q⁻¹ ^ (n + 1)))) := by
        have : 0 < ε * q := by positivity
        nlinarith

end Archimedean

section EdgeWeight

/-- **Pure-braid letter.** If a braid letter `s` satisfies the Hecke relation
`(s - q)(s + q⁻¹) = 0`, then its square satisfies `(s² - q²)(s² - q⁻²) = 0`:
the pure-braid generator `σ²` has the eigenvalues `q²` and `q⁻²`.  Stated in a
commutative ring because everything here is a polynomial in the one letter `s`;
`qi` plays `q⁻¹`, and no relation between `q` and `qi` is needed. -/
theorem sq_letter_eigenvalues {A : Type*} [CommRing A] (s q qi : A)
    (hHecke : (s - q) * (s + qi) = 0) :
    (s ^ 2 - q ^ 2) * (s ^ 2 - qi ^ 2) = 0 := by
  linear_combination (s + q) * (s - qi) * hHecke

/-- **Uniform edge weight.** Multiplying every edge of a graph operator `L` by a
nonzero weight `κ` divides its Green function `L⁻¹` by `κ`.  So a uniform
letter weight `κ = q₀²` gives exactly the factor `q₀⁻²` on the lattice Green
function; nothing here says which letter sits on the edge. -/
theorem greenFunction_uniform_weight {R : Type*} [CommRing R] {n : Type*} [Fintype n]
    [DecidableEq n] (κ : R) (hκ : IsUnit κ) (L : Matrix n n R) (hL : IsUnit L.det) :
    (κ • L)⁻¹ = Ring.inverse κ • L⁻¹ := by
  have := Matrix.inv_smul' (A := L) hκ.unit hL
  rw [← hκ.unit_spec, Ring.inverse_unit]
  simpa [Units.smul_def] using this

end EdgeWeight

section VertexOperatorModes

variable {R : Type*} [CommRing R]

/-- The vacuum trace of the vertex-operator modes, `e m = E (s ^ m)`: `e 0 = 1`, `e 1 = z`
(the Markov value), and `e (m+2) = (q - qi) e (m+1) + e m` from the Hecke quadratic
`s² = (q - qi) s + 1`.  Here `qi` plays `q⁻¹`. -/
def voTrace (q qi z : R) : ℕ → R
  | 0 => 1
  | 1 => z
  | m + 2 => (q - qi) * voTrace q qi z (m + 1) + voTrace q qi z m

/-- **Vertex-operator mode row.** The mode trace is a two-atom sum on the Hecke eigenvalues
`q` and `-qi`, with weights fixed by the Markov value `z` alone, cleared of `[2] = q + qi`:
`[2] · E(s^m) = (z + qi) q^m + (q - z) (-qi)^m`. -/
theorem voTrace_two_atom (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    (q + qi) * voTrace q qi z m = (z + qi) * q ^ m + (q - z) * (-qi) ^ m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    match m, ih with
    | 0, _ => simp [voTrace]; ring
    | 1, _ => simp [voTrace]; ring
    | m + 2, ih =>
      have h1 := ih (m + 1) (by omega)
      have h0 := ih m (by omega)
      simp only [voTrace]
      linear_combination (q - qi) * h1 + h0
        - ((z + qi) * q ^ m + (q - z) * (-qi) ^ m) * hq

/-- **Even modes are Chebyshev.** The even mode traces satisfy the Chebyshev recurrence at
`2t = q² + qi²`: `E(s^(m+4)) = (q² + qi²) E(s^(m+2)) - E(s^m)`.  This is the pure-braid letter
`s²` (eigenvalues `q²`, `qi²`, `sq_letter_eigenvalues`) in the growth branch of the
Jacobi–Anger recurrence. -/
theorem voTrace_even_chebyshev (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    voTrace q qi z (m + 4)
      = (q ^ 2 + qi ^ 2) * voTrace q qi z (m + 2) - voTrace q qi z m := by
  have r2 : voTrace q qi z (m + 2) = (q - qi) * voTrace q qi z (m + 1) + voTrace q qi z m := rfl
  have r3 : voTrace q qi z (m + 3)
      = (q - qi) * voTrace q qi z (m + 2) + voTrace q qi z (m + 1) := rfl
  have r4 : voTrace q qi z (m + 4)
      = (q - qi) * voTrace q qi z (m + 3) + voTrace q qi z (m + 2) := rfl
  linear_combination r4 + (q - qi) * r3 - r2 - (2 : R) * voTrace q qi z (m + 2) * hq

/-- **Weights at the Jones–Ocneanu value.** If `z (q² + 1) = q³`, the weight numerators
`z + qi` and `q - z` (of `[2] w₊` and `[2] w₋`) satisfy `(q - z)(q² + 1) = q` and
`(z + qi)(q² + 1) q = q⁴ + q² + 1`; with `q > 0` both weights are positive. -/
theorem voWeights_jonesOcneanu (q qi z : R) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q - z) * (q ^ 2 + 1) = q ∧ (z + qi) * (q ^ 2 + 1) * q = q ^ 4 + q ^ 2 + 1 := by
  constructor
  · linear_combination (-1 : R) * hz
  · linear_combination q * hz + (q ^ 2 + 1) * hq

/-- **Two-row branching weights sum to one.** On a two-row block of spin `m` the two
branching weights `[m+2]/([2][m+1])` and `[m]/([2][m+1])` sum to `1`; cleared of
denominators, `[m+2] + [m] = [2][m+1]` with `[n] = (q^n - qi^n)/(q - qi)`. -/
theorem twoRow_weights_sum (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    (q ^ (m + 2) - qi ^ (m + 2)) + (q ^ m - qi ^ m)
      = (q + qi) * (q ^ (m + 1) - qi ^ (m + 1)) := by
  linear_combination (qi ^ m - q ^ m) * hq

/-- **Content gap on a two-row block.** For the block `(n - k, k)` with `k ≤ n - k`, the addable
box in row one has content `n - k` and the one in row two has content `k - 1`; their
Jucys–Murphy eigenvalues `q^(2c)` differ by the factor `q^(2(m+1))`, `m = n - 2k`, one step
of the Casimir. -/
theorem twoRow_content_gap (q : R) (n k : ℕ) (hk : 1 ≤ k) (hkn : 2 * k ≤ n) :
    q ^ (2 * (n - k)) = q ^ (2 * (n - 2 * k + 1)) * q ^ (2 * (k - 1)) := by
  rw [← pow_add]
  congr 1
  omega

end VertexOperatorModes

end QOU.BraidsAndKnots.BraidDispersion
