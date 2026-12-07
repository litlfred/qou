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

Items 1–3 are over a generic field (AGENTS.md §7c). Item 4 needs the order on `ℝ`.
-/

namespace QOU.BraidsAndKnots.BraidDispersion

section Generic

variable {R : Type*} [Field R]

/-- Chebyshev-`U` recurrence at `2x = q + q⁻¹`: `d 0 = 1`, `d 1 = q + q⁻¹`,
`d (n+2) = (q + q⁻¹) d (n+1) - d n`. -/
def fusionPerron (q : R) : ℕ → R
  | 0 => 1
  | 1 => q + q⁻¹
  | n + 2 => (q + q⁻¹) * fusionPerron q (n + 1) - fusionPerron q n

/-- **Fusion edge.** The Chebyshev-`U` sequence at `2x = q + q⁻¹` is the symmetric quantum
integer `[n+1]_q`, stated cleared of the denominator `q - q⁻¹`. -/
theorem fusionPerron_eq_qint (q : R) (hq : q ≠ 0) (n : ℕ) :
    (q - q⁻¹) * fusionPerron q n = q ^ (n + 1) - q⁻¹ ^ (n + 1) := by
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
      have : (q - q⁻¹) * ((q + q⁻¹) * fusionPerron q (n + 1) - fusionPerron q n)
          = (q + q⁻¹) * ((q - q⁻¹) * fusionPerron q (n + 1)) - (q - q⁻¹) * fusionPerron q n := by
        ring
      rw [this, h1, h0]
      have hqp : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
      linear_combination (q ^ (n + 1) - q⁻¹ ^ (n + 1)) * hqp

/-- **Large-colour edge.** Little `q`-Jacobi eigenvalue versus the symmetric `q`-Casimir,
cleared of denominators: with `[n]_{q⁻²} = (1 - q⁻²ⁿ)/(1 - q⁻²)`,
`[n+1]_{q²} = (q^{2n+2} - 1)/(q² - 1)` and `[n]_q = (qⁿ - q⁻ⁿ)/(q - q⁻¹)`,
`[n]_{q⁻²} [n+1]_{q²} = q [n]_q [n+1]_q`. -/
theorem littleQJacobi_eigenvalue_eq_qCasimir (q : R) (hq : q ≠ 0) (n : ℕ) :
    (1 - q⁻¹ ^ (2 * n)) * (q ^ (2 * n + 2) - 1) * (q - q⁻¹) ^ 2
      = q * ((q ^ n - q⁻¹ ^ n) * (q ^ (n + 1) - q⁻¹ ^ (n + 1)))
          * ((1 - q⁻¹ ^ 2) * (q ^ 2 - 1)) := by
  simp only [inv_pow]
  field_simp
  ring

/-- **One magnon of the TL / XXZ chain.** If `f` is a translation eigenvector,
`f (s+1) = ω f s` with `ω ≠ 0`, then the one-magnon Hamiltonian
`(H f) s = 2 f (s+1) + 2 f (s-1) + D (N-4) f s` acts on it by the scalar
`D (N-4) + 2 (ω + ω⁻¹)`. The dispersion is the Laurent polynomial `ω + ω⁻¹`
(the cosine at `ω = e^{ik}`); the anisotropy `D` enters only additively. -/
theorem oneMagnon_dispersion {N : ℕ} (D ω : R) (hω : ω ≠ 0) (f : ZMod N → R)
    (hf : ∀ s, f (s + 1) = ω * f s) (s : ZMod N) :
    2 * f (s + 1) + 2 * f (s - 1) + D * ((N : R) - 4) * f s
      = (D * ((N : R) - 4) + 2 * (ω + ω⁻¹)) * f s := by
  have h1 : f s = ω * f (s - 1) := by
    have := hf (s - 1)
    simpa using this
  have h2 : f (s - 1) = ω⁻¹ * f s := by
    rw [h1]; field_simp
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
    have hc : ε * q * ((q - q⁻¹) ^ 2 / (ε * q)) = (q - q⁻¹) ^ 2 := by
      field_simp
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
theorem greenFunction_uniform_weight {R : Type*} [Field R] {n : Type*} [Fintype n]
    [DecidableEq n] (κ : R) (hκ : κ ≠ 0) (L : Matrix n n R) (hL : IsUnit L.det) :
    (κ • L)⁻¹ = κ⁻¹ • L⁻¹ := by
  have := Matrix.inv_smul' (A := L) (Units.mk0 κ hκ) hL
  simpa [Units.smul_def] using this

end EdgeWeight

end QOU.BraidsAndKnots.BraidDispersion
