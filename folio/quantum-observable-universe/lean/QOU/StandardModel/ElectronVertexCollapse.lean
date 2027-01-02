import QOU.StandardModel.PhotonCurvatureGram

/-!
# Electron Word Spin-3/2 Projection and Exact Photon-Vertex Collapse in `H₃(q)`

Formalizes Lead B1 of `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md`
(`docs/audits/scripts/fsc_lead_b_electron_hopf_exchange.py` §1) over any commutative ring `R`,
directly on the concrete regular model `QOU.HeckeH3Model` and its 2-dimensional reflection
block `QOU.HeckeH3Model.Block`.

## Main results

1. **Zero trace on the 2-dimensional `(2,1)` reflection block:**
   In `QOU.HeckeH3Model.Block`, the electron word `e⁻ = σ₀ σ₁ σ₀` acts on `R × R` as the pure
   anti-diagonal swap `(x, y) ↦ (-y, -x)` (`electron_block_apply`), so its diagonal trace
   `blockTrace f := (f (1, 0)).1 + (f (0, 1)).2` vanishes identically over every commutative ring `R`:
   * `electron_block_trace_zero`: `blockTrace (electronBlock q qi) = 0`,
   * `electron_mul_vertex_block_trace_zero`: `blockTrace (electronBlock q qi * vertexBlock q qi) = 0`.
2. **Trivial `(3,)` spin-3/2 block action:**
   On the 1-dimensional spin-3/2 character `σ₀, σ₁ ↦ q`, `e⁻ ↦ q³` and `V = σ₀ σ₁⁻¹ ↦ q · qi = 1`,
   so `e⁻ · V ↦ q³` (`spin_three_halves_electron_vertex`).
3. **Exact Markov trace collapse (`tr_M(e⁻ · V) = tr_M(e⁻)` for EVERY `(h, z)`):**
   * `markov_trace_electron_mul_vertex_eq`: in the left-regular model `HeckeH3Model`,
     `markovTrace h z (electronModel h * modelV h) = markovTrace h z (electronModel h)`
     identically for every `h, z ∈ R` (zero division!).
   * `abstract_electron_mul_vertex_trace_eq`: in ANY `R`-algebra satisfying `HeckeH3Rel h a b`
     equipped with any cyclic `R`-linear functional `t`, `t (a * b * a * vertex h a b) = t (a * b * a)`
     whenever `t (a * b * a) = h * t (a * b) + t a`.
   * `convD_electron_trace_cleared`: at Convention D (`(q² + 1) z = q³`),
     `(q² + 1)² · tr_M(e⁻ · V) = (q² + 1)² · tr_M(e⁻) = q³ (q⁴ + 1)`.

## Base ring (§7c) & Pre-Transcription Stage (`T2`)

Generic `[CommRing R]` throughout (Stage `T2`); zero `Matrix`, zero `LinearMap`/`Module`,
zero `Field`, zero `sorry`, zero empirical values.

-- Ref: [iwahori1964] https://doi.org/10.15083/00039809; `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md` §2.1
-/

namespace QOU.StandardModel.ElectronVertexCollapse

open QOU.HeckeH3Model
open QOU.StandardModel.PhotonCurvatureGram (markovTrace)
open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel vertex)

section ReflectionBlock

variable {R : Type*} [CommRing R]

/-- Pure ring-level 2-dimensional block endomorphism carrier `(R × R) → (R × R)`
matching `QOU.HeckeH3Model.Block.s0` and `Block.s1` (Stage `T2`, matrix-free). -/
abbrev BlockEnd (R : Type*) [CommRing R] :=
  @Subtype ((R × R) → (R × R)) (fun _ => True)

/-- The 2-dimensional `(2,1)` reflection generator `σ₀` as a map `R × R → R × R`
(agreeing pointwise with `HeckeH3Model.Block.s0 q qi`). -/
def blockS0 (q qi : R) (v : R × R) : R × R :=
  (q * v.1 + v.2, -qi * v.2)

/-- The 2-dimensional `(2,1)` reflection generator `σ₁` as a map `R × R → R × R`
(agreeing pointwise with `HeckeH3Model.Block.s1 q qi`). -/
def blockS1 (q qi : R) (v : R × R) : R × R :=
  (-qi * v.1, v.1 + q * v.2)

/-- Pointwise agreement with `HeckeH3Model.Block.s0` and `Block.s1`. -/
theorem blockS0_eq_model (q qi : R) (v : R × R) :
    blockS0 q qi v = Block.s0 q qi v := by
  ext <;> simp [blockS0, Block.s0]

theorem blockS1_eq_model (q qi : R) (v : R × R) :
    blockS1 q qi v = Block.s1 q qi v := by
  ext <;> simp [blockS1, Block.s1]

/-- The electron word `e⁻ = σ₀ σ₁ σ₀` in the `(2,1)` reflection block. -/
def electronBlock (q qi : R) (v : R × R) : R × R :=
  blockS0 q qi (blockS1 q qi (blockS0 q qi v))

/-- The photon vertex `V = σ₀ σ₁⁻¹ = σ₀ (σ₁ - (q - qi))` in the `(2,1)` block. -/
def vertexBlock (q qi : R) (v : R × R) : R × R :=
  blockS0 q qi (blockS1 q qi v - ((q - qi) * v.1, (q - qi) * v.2))

/-- Standard basis trace on `R × R`: `tr(f) = (f (1, 0)).1 + (f (0, 1)).2`. -/
def blockTrace (f : (R × R) → (R × R)) : R :=
  (f (1, 0)).1 + (f (0, 1)).2

/-- `blockS0` and `blockS1` satisfy the `H₃(q)` quadratic and braid relations pointwise. -/
theorem block_hecke_braid {q qi : R} (hqi : q * qi = 1) (v : R × R) :
    blockS0 q qi (blockS0 q qi v) =
        ((q - qi) * (blockS0 q qi v).1 + v.1, (q - qi) * (blockS0 q qi v).2 + v.2) ∧
    blockS1 q qi (blockS1 q qi v) =
        ((q - qi) * (blockS1 q qi v).1 + v.1, (q - qi) * (blockS1 q qi v).2 + v.2) ∧
    blockS0 q qi (blockS1 q qi (blockS0 q qi v)) =
        blockS1 q qi (blockS0 q qi (blockS1 q qi v)) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [blockS0]
    · linear_combination v.1 * hqi
    · linear_combination v.2 * hqi
  · ext <;> simp [blockS1]
    · linear_combination v.1 * hqi
    · linear_combination v.2 * hqi
  · ext <;> simp [blockS0, blockS1]
    · linear_combination (-q * v.1 - v.2 - qi * v.1) * hqi
    · linear_combination (v.1 + q * v.2 + qi * v.2) * hqi

/-- Explicit action of `e⁻ = σ₀ σ₁ σ₀` on the `(2,1)` block: `(x, y) ↦ (-y, -x)` whenever
`q · qi = 1`. -/
theorem electron_block_apply {q qi : R} (hqi : q * qi = 1) (v : R × R) :
    electronBlock q qi v = (-v.2, -v.1) := by
  ext <;> simp [electronBlock, blockS0, blockS1]
  · linear_combination (-q * v.1 - 2 * v.2) * hqi
  · linear_combination (v.1 - qi * v.2) * hqi

/-- **Lead B1 (Block Vanishing 1):** On the 2-dimensional reflection block `(2,1)` of `H₃(q)`,
the electron word `e⁻ = σ₀ σ₁ σ₀` has identically zero trace over every commutative ring `R`. -/
theorem electron_block_trace_zero {q qi : R} (hqi : q * qi = 1) :
    blockTrace (electronBlock q qi) = 0 := by
  simp [blockTrace, electron_block_apply hqi]

/-- **Lead B1 (Block Vanishing 2):** On the 2-dimensional reflection block `(2,1)` of `H₃(q)`,
the electron-photon product `e⁻ · V` also has identically zero trace over every commutative ring `R`. -/
theorem electron_mul_vertex_block_trace_zero {q qi : R} (hqi : q * qi = 1) :
    blockTrace (fun v => electronBlock q qi (vertexBlock q qi v)) = 0 := by
  simp [blockTrace, electron_block_apply hqi, vertexBlock, blockS0, blockS1]

end ReflectionBlock

section SpinThreeHalvesAndMarkov

variable {R : Type*} [CommRing R]

/-- The electron word `e⁻ = σ₀ σ₁ σ₀` in the left-regular model `HeckeH3Model`. -/
abbrev electronModel (h : R) : M6 R :=
  heckeL0 h * heckeL1 h * heckeL0 h

/-- On the 1-dimensional `(3,)` spin-3/2 character (`σ₀, σ₁ ↦ q`), `V = σ₀ σ₁⁻¹` acts as `1`,
so `e⁻ · V` and `e⁻` have identical image `q³`. -/
theorem spin_three_halves_electron_vertex {q qi : R} (hqi : q * qi = 1) :
    q * (q - (q - qi)) = 1 ∧ (q * q * q) * (q * (q - (q - qi))) = q ^ 3 := by
  constructor
  · linear_combination hqi
  · linear_combination q ^ 3 * hqi

/-- **Lead B1 Headline Identity (Regular Model, arbitrary `(h, z)`):**
In `H₃(q)` over ANY commutative ring `R` and ANY Markov parameter `z`,
`tr_M(e⁻ · V) = tr_M(e⁻) = h z² + z` identically. -/
theorem markov_trace_electron_mul_vertex_eq (h z : R) :
    markovTrace h z (electronModel h * modelV h) = markovTrace h z (electronModel h) := by
  simp [markovTrace, electronModel, modelV, coord, te, vertex]
  ring

/-- Explicit value `tr_M(e⁻) = h z² + z` in the regular model. -/
theorem markov_trace_electron_eq (h z : R) :
    markovTrace h z (electronModel h) = h * z ^ 2 + z := by
  simp [markovTrace, electronModel, coord, te]

/-- **Lead B1 Abstract Algebraic Collapse:**
In ANY `R`-algebra with `HeckeH3Rel h a b` and ANY cyclic `R`-linear functional `t` satisfying
the Markov reduction `t (a * b * a) = h * t (a * b) + t a`, we have `t (e⁻ · V) = t (e⁻)`. -/
theorem abstract_electron_mul_vertex_trace_eq {A : Type*} [Ring A] [Algebra R A]
    {h : R} {a b : A} (H : HeckeH3Rel h a b)
    (t : A → R) (hadd : ∀ x y : A, t (x + y) = t x + t y)
    (hsmul : ∀ (c : R) (x : A), t (c • x) = c * t x)
    (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmk : t (a * b * a) = h * t (a * b) + t a) :
    t (a * b * a * vertex h a b) = t (a * b * a) := by
  have hbb_l : (b - h • (1 : A)) * b = 1 := by
    rw [sub_mul, H.quad_b, smul_mul_assoc, one_mul]; abel
  have hbb_r : b * (b - h • (1 : A)) = 1 := by
    rw [mul_sub, H.quad_b, mul_smul_comm, mul_one]; abel
  have hprod : a * b * a * vertex h a b = h • (a * b * a * (b - h • 1)) + a := by
    rw [vertex, ← mul_assoc, mul_assoc (a * b) a a, H.quad_a, mul_add, mul_smul_comm, mul_one,
      add_mul, smul_mul_assoc, mul_assoc a b (b - h • 1), hbb_r, mul_one]
  have hstep : t (a * b * a * (b - h • 1)) = t (a * b) := by
    rw [hcyc (a * b * a) (b - h • 1), H.braid, ← mul_assoc, ← mul_assoc, hbb_l, one_mul]
  rw [hprod, hadd, hsmul, hstep, hmk]

/-- **Convention D closed form (cleared denominator):**
When `(q² + 1) z = q³` and `q · qi = 1`, both `tr_M(e⁻)` and `tr_M(e⁻ · V)` satisfy
`(q² + 1)² · tr_M(e⁻ · V) = (q² + 1)² · tr_M(e⁻) = q³ (q⁴ + 1)`. -/
theorem convD_electron_trace_cleared {q qi z : R} (hqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * markovTrace (q - qi) z (electronModel (q - qi) * modelV (q - qi)) =
        q ^ 3 * (q ^ 4 + 1) ∧
    (q ^ 2 + 1) ^ 2 * markovTrace (q - qi) z (electronModel (q - qi)) =
        q ^ 3 * (q ^ 4 + 1) := by
  rw [markov_trace_electron_mul_vertex_eq, markov_trace_electron_eq]
  have hval : (q ^ 2 + 1) ^ 2 * ((q - qi) * z ^ 2 + z) = q ^ 3 * (q ^ 4 + 1) := by
    linear_combination ((q - qi) * ((q ^ 2 + 1) * z + q ^ 3) + (q ^ 2 + 1)) * hz - q ^ 5 * hqi
  exact ⟨hval, hval⟩

end SpinThreeHalvesAndMarkov

end QOU.StandardModel.ElectronVertexCollapse
