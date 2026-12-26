import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Statement
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobNeg

/-!
# Growth of the 6j-symbols: definitions

The quantum factorials at a root of unity without the factor that vanishes, the terms of the
`6j`-symbol built from them, and the phase function whose maximum gives the growth of the symbols.
The main results are `tendsto_growth` (in `SixJ/TendstoGrowth.lean`) and `sixJVolume_iff` (in
`SixJ/SixJVolumeIff.lean`), with one theorem in each module of `SixJ/`.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 to Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset BlochWignerLobachevsky

/-- The absolute value of `{1} ⋯ {k}` at `exp(2πi/n)`, without the factor `{n}`. -/
noncomputable def regFact (n k : ℕ) : ℝ :=
  ∏ j ∈ Finset.range k, if j + 1 = n then 1 else 2 * |Real.sin (Real.pi * (j + 1) / n)|

/-- `{1} ⋯ {k}` with `{j} = r^j - r⁻ʲ`, without the factor `{n}`. -/
noncomputable def cFact (n : ℕ) (r : ℂ) (k : ℕ) : ℂ :=
  dropFactor (fun j => r ^ j - (r ^ j)⁻¹) n k

/-- The term of the sum in the `6j`-symbol, without the vanishing factor. -/
noncomputable def racahTerm (n : ℕ) (r : ℂ) (c : Fin 6 → ℕ) (z : ℕ) : ℂ :=
  (-1) ^ z * cFact n r (z + 1) / ((∏ i, cFact n r (z - halfSum (c ∘ triple i))) *
    ∏ i, cFact n r (quadSum c i - z))

/-- The root `exp(πi/n)`. -/
noncomputable def root (n : ℕ) : ℂ := Complex.exp (Real.pi * Complex.I / n)

/-- The absolute value of the term of the sum in the `6j`-symbol. -/
noncomputable def absTerm (n : ℕ) (c : Fin 6 → ℕ) (z : ℕ) : ℝ :=
  regFact n (z + 1) / ((∏ i, regFact n (z - halfSum (c ∘ triple i))) *
    ∏ i, regFact n (quadSum c i - z))

/-- The absolute value of the evaluation of the square of the `6j`-symbol. -/
noncomputable def absSixJ (n : ℕ) (c : Fin 6 → ℕ) : ℝ :=
  (2 * Real.sin (Real.pi / n)) ^ 2 * (∏ i, (∏ j, regFact n (excess (c ∘ triple i) j)) /
    regFact n (halfSum (c ∘ triple i) + 1)) * (∑ z ∈ racahRange c, absTerm n c z) ^ 2 / (n : ℝ) ^ 2

/-- The sum of a triple of entries. -/
def triSum (θ : Fin 6 → ℝ) (i : Fin 4) : ℝ := ∑ j, θ (triple i j)

/-- The sum of a quadruple of entries. -/
def sqSum (θ : Fin 6 → ℝ) (i : Fin 3) : ℝ := ∑ j, θ (square i j)

/-- **The phase function**: the exponential growth rate of the term `z ≈ nx`. -/
noncomputable def phase (θ : Fin 6 → ℝ) (x : ℝ) : ℝ :=
  -Lob (Real.pi * x) + ∑ i, Lob (Real.pi * (x - triSum θ i)) +
    ∑ i, Lob (Real.pi * (sqSum θ i - x))

/-- The interval over which the sum runs. -/
def racahInterval (θ : Fin 6 → ℝ) : Set ℝ :=
  {x | (∀ i, triSum θ i ≤ x) ∧ (∀ i, x ≤ sqSum θ i) ∧ x ≤ 2}

/-- **The growth rate of the `6j`-symbols**: the contribution of the four triangle coefficients and
twice the phase function at the point `x`, which is where that function is largest. -/
noncomputable def sixJRate (θ : Fin 6 → ℝ) (x : ℝ) : ℝ :=
  ∑ i, (Lob (Real.pi * triSum θ i) -
    ∑ j, Lob (Real.pi * (triSum θ i - 2 * θ (triple i j)))) +
    2 * phase θ x

end QOU.HyperbolicVolume.TruncatedTetrahedron
