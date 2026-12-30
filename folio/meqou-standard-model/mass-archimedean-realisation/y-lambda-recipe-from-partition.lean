/-
  Recipe: λ ↦ y_λ(q) — explicit q-rational construction over ℚ(q).

  **MIGRATED TO CONVENTION D (2026-08-24).**  The 2026-08-15 owner
  ruling makes convention D (`z = q³/(q²+1)`) canonical and excises
  convention C (`z = √q/(q+1)`).  This file was convention C, and the
  tell was the formal square root: the old universal substitution
  `X = v³/(1 + q − q² − q³ + v³)` inverts, through the Wenzl lattice
  relation `X = z_W/(1 − Q + z_W)` at `Q = q²`, to exactly
  `z_W = q·z_C = q^{3/2}/(q+1)` — the Wenzl-normalised convention-C
  parameter.  Measured, not inferred.

  Under D the same inversion gives `z_W = q·z_D = q⁴/(q²+1)` and hence

      X = q⁴ = Q²,

  an **integer Wenzl level r = 2**, on the nose.  Three consequences,
  all of them simplifications:

  * `v` disappears.  Nothing here needs a square root; the whole recipe
    lives over ℚ(q), not ℚ(√q).  Every signature loses a parameter.
  * Step 4's normaliser is closed-form: `Z_n = [2]_Q^n = (1 + q²)^n`,
    proved at every integer level as
    `QOU.SchurWeyl.sum_dim_schurPrincipal`, so the sum over all `p(n)`
    partitions is no longer needed to evaluate it.
  * `y_λ = 0` for every λ with more than two rows
    (`QOU.SchurWeyl.wenzlWeight_eq_zero_iff`), which the C-frame form
    does not make visible.

  This was NOT a `z`-swap into a C-frame result — the kind of move
  bean `qou-cds1` forbids.  `X` is a *parameter* of the recipe, fixed
  by `z` through the lattice relation, so re-deriving it under D is
  substituting into the derivation, not into its conclusion.

  Statement: given a partition λ ⊢ n, the Jones-Markov central
  coefficient y_λ(q) is determined by the following algorithm:

  Step 1: Compute partition data (contents c, hooks h, n(λ)).
  Step 2: Take the universal X = Q^r with Q = q² and r = 2, i.e.
          X = q⁴.  Equivalently X = z_W/(1 - Q + z_W) for the
          Wenzl-normalised convention-D parameter z_W = q·z_D
          (`universalX_eq_lattice` below proves the equality).
  Step 3: Compute s_{λ,r}(Q) = Q^{n(λ)} · ∏ (1 - X·Q^c)/(1 - Q^h).
  Step 4: Normalise: y_λ(q) = s_λ / Σ_µ d_µ s_µ, and that denominator
          is (1 + q²)^n in closed form.
  Step 5: Factor over ℚ(q) to get cyclotomic denominator + numerator.

  This formalises the algorithmic content of
  prop:y-lambda-closed-form-wenzl-bridge: given any partition, the
  recipe produces y_λ in closed q-rational form in O(p(n) · max_hooks)
  time.

  **Pre-Archimedean stub.** Polymorphic in the ground field `R`.
  An early version used `q : ℝ`, `open Real` and `Real.sqrt`; those
  were Archimedean shortcuts, since y_λ is `q`-rational by [wenzl1988].
  A later version carried an abstract `(q, v)` with `v² = q`.  Under
  convention D the square root is not needed at all, so `v` is gone and
  every declaration takes `q` alone.

  **Base ring (§7c): the `Field` is essential here, not scaffolding.**
  Adjudicated against `wall-base-ring-minimal`.  The recipe is a
  q-**rational** object — the header calls it that in its first line —
  and *every* step of it is a genuine quotient by an element that
  vanishes somewhere, so none of them is a unit and none is a Laurent
  polynomial:

  * `markovZ = v/(q+1)` — denominator zero at `q = −1`;
  * `universalX = qv/(1 + q − q² − q³ + qv)` — denominator a non-unit
    polynomial;
  * `schurPrincipal` — one factor `1/(1 − Q^{h(i,j)})` per cell, each
    zero at a root of unity;
  * `yLambdaRecipe = s_λ / Z_n` — divided by the partition function.

  The worked example `y_lambda_recipe_n2_partition_2` makes this
  explicit rather than hypothetical: it must carry `hq2 : q² ≠ 1`,
  `hq4 : q⁴ ≠ 1`, `hp1 : q + 1 ≠ 0`, `hp2 : q² + 1 ≠ 0`, `hX`, `hX1`
  as hypotheses precisely because those denominators do vanish.  A
  division-free restatement over `ℤ[q, q⁻¹]` is therefore not available:
  the object being defined is not in that ring.  `Field` is the weakest
  class in the §7c table that admits the construction.  Nothing here is
  archimedean — no ordering, no `Real.*` — so the file is already on the
  substrate side of the wall; the `Field` is an algebraic inverse, not a
  post-τ one.

  Refs: prop:y-lambda-recipe-from-partition (this block),
        prop:y-lambda-closed-form-wenzl-bridge,
        prop:y-lambda-cyclotomic-factorization,
        [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors"
        [macdonald1995] Macdonald, "Symmetric Functions and Hall Polynomials"
-/

import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.List.Sort
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import BraidKnotOctonion.IdentityIContentDecomposition
import HeckeTemperleyLieb.YoungDiagramCells
import BraidKnotOctonion.PartitionsOfBridge
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Algebra.Polynomial.Degree.Defs
import BraidKnotOctonion.YLambdaRecipeNormaliser
import BraidKnotOctonion.WenzlSchurElementBridge
import BraidKnotOctonion.HookLengthFormula
import BraidKnotOctonion.SYTEnumerationBridge
import HeckeTemperleyLieb.SchurElementQFactorialProduct
import HeckeTemperleyLieb.OcneanuWeightWenzl
import BraidKnotOctonion.JonesMarkovCommRing
import BraidKnotOctonion.SpinSectorMeasure
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).

namespace QOU.BraidsAndKnots

universe u

/-! ## Step 1: Partition data -/

/-- Content c(i, j) := j - i for the cell at row i, column j (1-indexed). -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def cellContent (i j : ℕ) : ℤ := (j : ℤ) - (i : ℤ)

/-- Canonical `cdup` bridge onto `QOU.MathlibExt.YoungDiagramCells.content`. -/
theorem cellContent_eq_youngDiagramCells (i j : ℕ) :
    cellContent i j = QOU.MathlibExt.YoungDiagramCells.content (i, j) := rfl

/-- Hook length h(i, j) for the cell at row i, column j of partition λ
    (rows and columns 0-indexed):
    arm + leg + 1 where
      arm(i, j) := λ_i - (j + 1)  (cells strictly right of (i, j) in row i)
      leg(i, j) := |{r > i : λ_r > j}|  (cells below in column j) -/
def cellHook (lam : List ℕ) (i j : ℕ) : ℕ :=
  let arm := if h : i < lam.length then lam.get ⟨i, h⟩ - (j + 1) else 0
  let leg := (List.range (lam.length - i - 1)).countP
    (fun r =>
      let r' := i + 1 + r
      if h : r' < lam.length then lam.get ⟨r', h⟩ > j else false)
  arm + leg + 1

/-- n(λ) := Σ (i-1) λ_i  -- the standard partition statistic. -/
def nPartition (lam : List ℕ) : ℕ :=
  (lam.zip (List.range lam.length)).foldr
    (fun (p : ℕ × ℕ) acc => acc + p.2 * p.1) 0

/-- Hook-length dimension formula: f^λ = n! / ∏ h(i, j). -/
def hookDim (lam : List ℕ) : ℕ :=
  let n := lam.foldr (· + ·) 0
  let prod_hooks := (lam.zip (List.range lam.length)).foldr
    (fun (p : ℕ × ℕ) acc =>
      acc * (List.range p.1).foldr
        (fun j inner => inner * cellHook lam p.2 j) 1) 1
  Nat.factorial n / prod_hooks

/-! ## Step 2: Universal X substitution

    Polymorphic in the ground field `R`.  `q ∈ R` is the substrate
    parameter; `v ∈ R` is its formal square root with `v² = q`.
    No `Real.sqrt`. -/

/-- **Convention-D Markov parameter** `z_D = q³/(q² + 1)`. -/
noncomputable def markovZ {R : Type u} [Field R] (q : R) : R :=
  q ^ 3 / (q ^ 2 + 1)

/-- The **Wenzl-normalised** parameter `z_W = q · z_D`.  The factor `q` is
    the Hecke-normalisation shift between `g² = (Q−1)g + Q` and
    `σ² = (q − q⁻¹)σ + 1`, under which `σ = g/q` and `Q = q²`. -/
noncomputable def markovZW {R : Type u} [Field R] (q : R) : R :=
  q * markovZ q

/-- **Universal X**, convention D: `X = Q^r` at `Q = q²`, `r = 2`. -/
noncomputable def universalX {R : Type u} [CommRing R] (q : R) : R :=
  q ^ 4

/-- **`X` is on the Wenzl lattice at level 2.**  `X = z_W/(1 − Q + z_W)`
    with `Q = q²` — the relation that pins the level — evaluates to `q⁴`,
    i.e. `Q²`, so the convention-D recipe sits at the integer level `r = 2`.

    This is the lemma the old convention-C form could not state: there the
    same inversion gives `z_W = q^{3/2}/(q+1)` and an effective level of
    about `2.5995` at the substrate anchor, which is not an integer and so
    not on the lattice at all. -/
theorem universalX_eq_lattice {R : Type u} [Field R] (q : R) (hq2 : q ^ 2 + 1 ≠ 0) :
    markovZW q / (1 - q ^ 2 + markovZW q) = universalX q := by
  have hzw : markovZW q = q ^ 4 / (q ^ 2 + 1) := by
    rw [markovZW, markovZ]; ring
  -- `(1 − q²)(q² + 1) + q⁴ = 1`, so the whole denominator collapses.
  have hden : (1 : R) - q ^ 2 + markovZW q = 1 / (q ^ 2 + 1) := by
    rw [hzw]; field_simp; ring
  rw [universalX, hden, hzw]
  field_simp

/-! ## Step 3: Schur principal-specialisation -/

/-- The Schur principal-specialisation factor for partition λ at
    level r, with `Q = q²` and `X = Q^r`:

      s_{λ, r}(Q) = Q^{n(λ)} · ∏_{(i,j) ∈ λ} (1 - X·Q^{c(i,j)}) / (1 - Q^{h(i,j)})

    Concrete cell-product: outer fold over rows `(row-length, row-index)`
    (the `hookDim` iteration pattern), inner fold over columns `j`.  The
    content `c(i,j) : ℤ` gives an integer power `Q ^ (c : ℤ)` (zpow); the
    hook `h(i,j) : ℕ` gives a natural power. -/
noncomputable def schurPrincipal {R : Type u} [Field R] (lam : List ℕ) (q : R) : R :=
  let Q := q ^ 2
  let X := universalX q
  Q ^ (nPartition lam) *
    (lam.zip (List.range lam.length)).foldr
      (fun (p : ℕ × ℕ) acc =>
        acc * (List.range p.1).foldr
          (fun j inner =>
            inner * ((1 - X * Q ^ (cellContent p.2 j)) / (1 - Q ^ (cellHook lam p.2 j))))
          1)
      1

/-! ## Step 4: Normalisation -/

-- Reuse the existing, already-bridged partition enumerator
-- `QOU.BraidKnot.IdentityI.partitionsOf` (soundness / nodup / completeness
-- proven in `QOU.Mathlib.PartitionsOfBridge`) rather than duplicating one.
open QOU.BraidKnot.IdentityI (partitionsOf)

/-- Partition-function denominator `Z_n = Σ_µ d_µ · s_µ` — a **concrete**
    sum over the shared `partitionsOf n` with `d_µ = hookDim µ`,
    `s_µ = schurPrincipal µ` (de-axiomatised; computable). -/
noncomputable def partitionFunctionZ {R : Type u} [Field R] (n : ℕ) (q : R) : R :=
  (partitionsOf n).foldr
    (fun mu acc => acc + (hookDim mu : R) * schurPrincipal mu q) 0

/-- The recipe: `y_λ(q) = s_{λ, r}(Q) / Z_n`. -/
noncomputable def yLambdaRecipe {R : Type u} [Field R]
    (lam : List ℕ) (q : R) : R :=
  schurPrincipal lam q /
    partitionFunctionZ (lam.foldr (· + ·) 0) q

/-! ## Markov-trace convention discriminator

    Two distinct formulas for `tr_M = Σ_λ y_λ · χ_λ` circulate in
    the codebase (per the audit at
    `docs/audits/categorical-vs-fitted-q-decay-ba.md` §"CRITICAL"):

    - **Plancherel**: `y_λ = dim_q(λ)² / [n]_q!` weighted by
      `1 / dim_λ_classical`.
    - **Wenzl–Schur** (canonical per this proposition):
      `y_λ = s_{λ, r}(q²) / Σ_µ d_µ s_{µ, r}(q²)`.

    The two give numerically *different* values for `tr_M(D)` and
    are not interchangeable. This `inductive` and the wrapper
    `MarkovTraceCoefficient` below provide vocabulary to tag a
    coefficient value with the convention it implements, so that
    downstream consumers can pattern-match on `c.convention` or
    require an explicit equation hypothesis like
    `(c : MarkovTraceCoefficient).convention = .wenzlSchur`. -/
inductive MarkovTraceConvention : Type
  | plancherel : MarkovTraceConvention
  | wenzlSchur : MarkovTraceConvention
  deriving DecidableEq, Repr

/-- A Markov-trace y_λ value paired with the convention it
    implements. Wrapping a raw `value` in this structure lets
    downstream theorems pattern-match on the `convention` field
    rather than relying on prose annotations or external audit
    docs. -/
structure MarkovTraceCoefficient (R : Type u) where
  /-- The y_λ value at the substrate parameter (in the ground ring). -/
  value : R
  /-- The Markov-trace convention this value follows. -/
  convention : MarkovTraceConvention

/-! ## Main theorems -/

/-- The Markov-trace convention this recipe implements. -/
def yLambdaRecipeConvention : MarkovTraceConvention :=
  MarkovTraceConvention.wenzlSchur

/-- The recipe value `y_λ(q)`, tagged with its convention. -/
noncomputable def jonesMarkovTagged {R : Type u} [Field R]
    (q : R) (lam : List ℕ) : MarkovTraceCoefficient R :=
  { value := yLambdaRecipe lam q,
    convention := yLambdaRecipeConvention }

@[simp] theorem jonesMarkovTagged_convention {R : Type u} [Field R]
    (q : R) (lam : List ℕ) :
    (jonesMarkovTagged q lam).convention =
      MarkovTraceConvention.wenzlSchur :=
  rfl

/-- `Z_n` is the sum `Σ_{µ ⊢ n} d_µ · s_µ` written as a list sum. -/
theorem partitionFunctionZ_eq_sum {R : Type u} [Field R] (n : ℕ) (q : R) :
    partitionFunctionZ n q =
      ((partitionsOf n).map (fun mu => (hookDim mu : R) * schurPrincipal mu q)).sum := by
  unfold partitionFunctionZ
  induction partitionsOf n with
  | nil => simp
  | cons mu t ih => simp [List.foldr_cons, ih, add_comm]

/-- **Plancherel completeness of the recipe**: `Σ_{λ ⊢ n} d_λ · y_λ(q) = 1`, summed over
    the genuine partitions of `n` (`partitionsOf n`: weakly decreasing positive lists
    summing to `n`), wherever `Z_n(q) ≠ 0`.

    Proved from the definitions: `y_λ = s_λ / Z_n` and `Z_n = Σ_µ d_µ s_µ`, so the sum is
    `Z_n / Z_n`. Until 2026-12-07 this was `plancherel_via_recipe_axiom`, whose
    hypothesis asked a finite duplicate-free list to contain every list summing to `n`,
    including the infinitely many with trailing zeros, so it could never be met (owner
    card 2026-12-07, "Restate on real definitions"; bean qou-zfhp). Under the recipe
    the identity is the normalisation itself; that `y_λ` is the Jones–Markov
    coefficient is `y_lambda_recipe_correct` at the end of this file. -/
-- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors," Invent. Math. 92 (1988). Verified-clean — see folio/bib-qa-verifications.json
theorem plancherel_via_recipe {R : Type u} [Field R]
    (q : R) (n : ℕ) (hZ : partitionFunctionZ n q ≠ 0) :
    ((partitionsOf n).map
      (fun lam => (hookDim lam : R) * yLambdaRecipe lam q)).sum = (1 : R) := by
  have hrw : ∀ lam ∈ partitionsOf n,
      (hookDim lam : R) * yLambdaRecipe lam q =
        (hookDim lam : R) * schurPrincipal lam q * (partitionFunctionZ n q)⁻¹ := by
    intro lam hlam
    have hsum : lam.foldr (· + ·) 0 = n := by
      rw [← List.sum_eq_foldr]
      exact (QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam).2.2
    rw [yLambdaRecipe, hsum, div_eq_mul_inv, mul_assoc]
  rw [List.map_congr_left hrw, List.sum_map_mul_right, ← partitionFunctionZ_eq_sum,
    mul_inv_cancel₀ hZ]

/-- The **cyclotomic denominator** of `y_λ`:
    `D_λ(q) = (1 + q²)^n · ∏_{(i,j) ∈ λ} (1 − q^{2 h(i,j)})`, with `n = |λ|`.
    Every factor is, up to sign, a product of cyclotomic polynomials `Φ_d(q)`:
    `1 + q² = Φ₄(q)` and `1 − q^{2h} = −∏_{d ∣ 2h} Φ_d(q)`. -/
noncomputable def yLambdaCyclotomicDenominator {R : Type u} [Field R]
    (lam : List ℕ) (q : R) : R :=
  (1 + q ^ 2) ^ (lam.foldr (· + ·) 0) *
    (lam.zip (List.range lam.length)).foldr
      (fun (p : ℕ × ℕ) acc =>
        acc * (List.range p.1).foldr
          (fun j inner => inner * (1 - q ^ (2 * cellHook lam p.2 j))) 1) 1

/-! ## Proof of the cyclotomic factorisation

The route: (1) each `s_µ(q)` is `N_µ(q)/H_µ(q)`, a ratio of integer polynomials in `q`,
cell by cell (`Q^i(1 − X Q^{c}) = Q^i − Q^{2+j}`); (2) on the Young-diagram carrier the
library proves `Z_n = [2]_Q^n = (1 + q²)^n` at generic `Q`
(`QOU.SchurWeyl.sum_dim_schurPrincipal`), and the bridges below move the list recipe onto
it (`schurPrincipal_eq_wenzl`, `hookDim_eq_numSYT`); (3) taking `q = X` in the fraction
field of `ℤ[X]` and clearing the denominators `H_µ` gives an identity in `ℤ[X]`, which then
holds in every field; (4) under the hypotheses each `H_µ(q)` is nonzero, so
`Z_n(q) = (1 + q²)^n` and `y_λ · D_λ = N_λ(q)`. -/

private theorem foldr_mul_eq_prod {α M : Type*} [CommMonoid M] (l : List α) (g : α → M) :
    l.foldr (fun a acc => acc * g a) 1 = (l.map g).prod := by
  induction l with
  | nil => simp
  | cons a t ih => simp [ih, mul_comm]

private theorem zip_range'_foldr {M : Type*} [CommMonoid M] (F : ℕ → ℕ → M) (l : List ℕ) (k : ℕ) :
    (l.zip (List.range' k l.length)).foldr (fun (p : ℕ × ℕ) acc => acc * F p.2 p.1) 1
      = ∏ i ∈ Finset.range l.length, F (k + i) ((l[i]?).getD 0) := by
  induction l generalizing k with
  | nil => simp
  | cons a t ih =>
    rw [List.length_cons, List.range'_succ, List.zip_cons_cons, List.foldr_cons, ih,
      Finset.prod_range_succ']
    simp only [List.getElem?_cons_succ, List.getElem?_cons_zero, Option.getD_some,
      add_zero]
    congr 1
    apply Finset.prod_congr rfl
    intro i _
    rw [show k + 1 + i = k + (i + 1) by omega]

private theorem dfold {M : Type*} [CommMonoid M] (lam : List ℕ) (f : ℕ → ℕ → M) :
    (lam.zip (List.range lam.length)).foldr
      (fun (p : ℕ × ℕ) acc => acc * (List.range p.1).foldr (fun j inner => inner * f p.2 j) 1) 1
      = ∏ i ∈ Finset.range lam.length, ∏ j ∈ Finset.range ((lam[i]?).getD 0), f i j := by
  rw [List.range_eq_range']
  have := zip_range'_foldr (fun i r => (List.range r).foldr (fun j inner => inner * f i j) 1) lam 0
  simp only [zero_add] at this
  rw [this]
  apply Finset.prod_congr rfl
  intro i _
  rw [foldr_mul_eq_prod, QOU.MathlibExt.WenzlSchurElementBridge.list_range_map_prod]

private theorem zip_range'_foldr_add (l : List ℕ) (k : ℕ) :
    (l.zip (List.range' k l.length)).foldr (fun (p : ℕ × ℕ) acc => acc + p.2 * p.1) 0
      = ∑ i ∈ Finset.range l.length, (k + i) * ((l[i]?).getD 0) := by
  induction l generalizing k with
  | nil => simp
  | cons a t ih =>
    rw [List.length_cons, List.range'_succ, List.zip_cons_cons, List.foldr_cons, ih,
      Finset.sum_range_succ']
    simp only [List.getElem?_cons_succ, List.getElem?_cons_zero, Option.getD_some,
      add_zero]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    rw [show k + 1 + i = k + (i + 1) by omega]

private theorem nPartition_eq (lam : List ℕ) :
    nPartition lam = ∑ i ∈ Finset.range lam.length, i * ((lam[i]?).getD 0) := by
  unfold nPartition
  rw [List.range_eq_range', zip_range'_foldr_add]
  simp


private theorem countP_range_getD (l : List ℕ) (p : ℕ → Bool) :
    (List.range l.length).countP (fun r => p (l.getD r 0)) = l.countP p := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.length_cons, List.range_succ_eq_map, List.countP_cons, List.countP_map, List.countP_cons]
    simp only [Function.comp_def, List.getD_cons_zero, List.getD_cons_succ]
    rw [ih]

private theorem cellHook_eq_hookLength (lam : List ℕ) (i j : ℕ) (hj : j < (lam[i]?).getD 0) :
    cellHook lam i j = QOU.MathlibExt.QPartitionCombinatorics.Partition.hookLength lam i j := by
  have hi : i < lam.length := by
    by_contra h
    push_neg at h
    rw [List.getElem?_eq_none h, Option.getD_none] at hj
    omega
  have hget : (lam[i]?).getD 0 = lam[i] := by
    rw [List.getElem?_eq_getElem hi, Option.getD_some]
  rw [hget] at hj
  have hleg : (List.range (lam.length - i - 1)).countP
      (fun r => if h : i + 1 + r < lam.length then decide (lam.get ⟨i + 1 + r, h⟩ > j) else false)
      = ((lam.drop (i + 1)).filter (· > j)).length := by
    conv_rhs => rw [← List.countP_eq_length_filter, ← countP_range_getD, List.length_drop]
    rw [show lam.length - (i + 1) = lam.length - i - 1 by omega]
    apply List.countP_congr
    intro r hr
    rw [List.mem_range] at hr
    have hr' : i + 1 + r < lam.length := by omega
    simp only [dif_pos hr', List.getD_eq_getElem?_getD, List.getElem?_drop,
      List.getElem?_eq_getElem hr', Option.getD_some, List.get_eq_getElem]
  unfold cellHook QOU.MathlibExt.QPartitionCombinatorics.Partition.hookLength
  simp only [dif_pos hi, List.getElem?_eq_getElem hi, if_pos hj]
  rw [hleg]
  simp only [List.get_eq_getElem]
  omega


open QOU.MathlibExt.WenzlSchurElementBridge in
private theorem cellHook_eq_hook (lam : List ℕ) (hl : lam.Pairwise (· ≥ ·)) (hpos : ∀ x ∈ lam, 0 < x)
    (i j : ℕ) (hj : j < (lam[i]?).getD 0) :
    cellHook lam i j = QOU.QBeta.WenzlWeight.hook (YoungDiagram.ofRowLens lam hl.sortedGE) (i, j) := by
  rw [hook_ofRowLens_eq_hookLength lam hl hpos i j hj, cellHook_eq_hookLength lam i j hj]

/-- Cell numerator `Q^i − Q^{2+j}`, `Q = q²`, of the cell in row `i`, column `j`. -/
def yLambdaCellNum {R : Type*} [CommRing R] (q : R) (i j : ℕ) : R := (q ^ 2) ^ i - (q ^ 2) ^ (2 + j)

/-- `N_λ(q) = ∏_{(i,j) ∈ λ} (q^{2i} − q^{4+2j})`, the numerator `P_λ`. -/
def yLambdaNum {R : Type*} [CommRing R] (lam : List ℕ) (q : R) : R :=
  ∏ i ∈ Finset.range lam.length, ∏ j ∈ Finset.range ((lam[i]?).getD 0), yLambdaCellNum q i j

/-- `H_λ(q) = ∏_{(i,j) ∈ λ} (1 − q^{2h(i,j)})`. -/
def yLambdaHookDen {R : Type*} [CommRing R] (lam : List ℕ) (q : R) : R :=
  ∏ i ∈ Finset.range lam.length, ∏ j ∈ Finset.range ((lam[i]?).getD 0),
    (1 - (q ^ 2) ^ cellHook lam i j)

private theorem cell_factor {R : Type*} [Field R] (q : R) (i j : ℕ) :
    (q ^ 2) ^ i * (1 - universalX q * (q ^ 2) ^ cellContent i j) = yLambdaCellNum q i j := by
  unfold yLambdaCellNum universalX cellContent
  by_cases hq : q = 0
  · subst hq
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · simp
    · simp [zero_pow (by omega : i ≠ 0)]
  · have hQ : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
    have h4 : q ^ 4 = (q ^ 2) ^ (2 : ℤ) := by rw [zpow_ofNat]; ring
    rw [h4, mul_sub, mul_one, ← zpow_natCast (q ^ 2) i, ← zpow_natCast (q ^ 2) (2 + j),
      ← zpow_add₀ hQ, ← zpow_add₀ hQ]
    congr 2
    push_cast
    ring

private theorem schurPrincipal_eq_Nf_div_Hf {R : Type u} [Field R] (lam : List ℕ) (q : R) :
    schurPrincipal lam q = yLambdaNum lam q / yLambdaHookDen lam q := by
  unfold schurPrincipal
  simp only []
  rw [dfold lam (fun i j => (1 - universalX q * (q ^ 2) ^ cellContent i j) /
    (1 - (q ^ 2) ^ cellHook lam i j))]
  have hpre : (q ^ 2) ^ nPartition lam = ∏ i ∈ Finset.range lam.length,
      ∏ _j ∈ Finset.range ((lam[i]?).getD 0), (q ^ 2) ^ i := by
    rw [nPartition_eq, ← Finset.prod_pow_eq_pow_sum]
    apply Finset.prod_congr rfl
    intro i _
    rw [Finset.prod_const, Finset.card_range, ← pow_mul, ← pow_mul, ← pow_mul]
  rw [hpre, ← Finset.prod_mul_distrib, yLambdaNum, yLambdaHookDen, ← Finset.prod_div_distrib]
  apply Finset.prod_congr rfl
  intro i _
  rw [← Finset.prod_mul_distrib, ← Finset.prod_div_distrib]
  apply Finset.prod_congr rfl
  intro j _
  rw [← mul_div_assoc, cell_factor]


private theorem nPartition_eq_nLambda (lam : List ℕ) :
    nPartition lam = QOU.MathlibExt.QPartitionCombinatorics.nLambda lam := by
  rw [nPartition_eq, QOU.MathlibExt.QPartitionCombinatorics.nLambda,
    QOU.MathlibExt.WenzlSchurElementBridge.list_range_foldl_add]
  rfl

open QOU.MathlibExt.WenzlSchurElementBridge in
/-- The list recipe's `s_λ` is the Young-diagram `schurPrincipal` at level `r = 2`,
    `Q = q²` (`q ≠ 0`). -/
theorem schurPrincipal_eq_wenzl {R : Type u} [Field R] (q : R) (hq : q ≠ 0)
    (lam : List ℕ) (hl : lam.Pairwise (· ≥ ·)) (hpos : ∀ x ∈ lam, 0 < x) :
    schurPrincipal lam q
      = QOU.QBeta.WenzlWeight.schurPrincipal 2 (q ^ 2) (YoungDiagram.ofRowLens lam hl.sortedGE) := by
  have hQ : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  rw [QOU.QBeta.WenzlWeight.schurPrincipal_def, prod_cells_ofRowLens lam hl,
    nPart_ofRowLens_eq_nLambda lam hl, ← nPartition_eq_nLambda]
  unfold schurPrincipal
  simp only []
  rw [dfold lam (fun i j => (1 - universalX q * (q ^ 2) ^ cellContent i j) /
    (1 - (q ^ 2) ^ cellHook lam i j))]
  congr 1
  apply Finset.prod_congr rfl
  intro i _
  apply Finset.prod_congr rfl
  intro j hj
  rw [Finset.mem_range] at hj
  rw [← cellHook_eq_hook lam hl hpos i j hj, universalX]
  congr 2
  have h4 : q ^ 4 = (q ^ 2) ^ (2 : ℤ) := by rw [zpow_ofNat]; ring
  rw [h4, ← zpow_add₀ hQ]
  rfl

open QOU.MathlibExt.WenzlSchurElementBridge in
/-- The list `hookDim` is the number of standard Young tableaux of the diagram. -/
theorem hookDim_eq_numSYT (lam : List ℕ) (hl : lam.Pairwise (· ≥ ·)) (hpos : ∀ x ∈ lam, 0 < x) :
    hookDim lam = QOU.Mathlib.numStandardYoungTableaux (YoungDiagram.ofRowLens lam hl.sortedGE) := by
  set D := YoungDiagram.ofRowLens lam hl.sortedGE
  have hprod : (lam.zip (List.range lam.length)).foldr
      (fun (p : ℕ × ℕ) acc =>
        acc * (List.range p.1).foldr (fun j inner => inner * cellHook lam p.2 j) 1) 1
      = D.hookLengthProduct := by
    rw [dfold lam (fun i j => cellHook lam i j), YoungDiagram.hookLengthProduct,
      prod_cells_ofRowLens lam hl]
    apply Finset.prod_congr rfl
    intro i _
    apply Finset.prod_congr rfl
    intro j hj
    rw [Finset.mem_range] at hj
    have hmem : (i, j) ∈ D := by
      rw [YoungDiagram.mem_iff_lt_rowLen, rowLen_ofRowLens_getD lam hl]; exact hj
    rw [cellHook_eq_hook lam hl hpos i j hj, D.hookLength_eq_of_mem hmem]
    rfl
  have hn : lam.foldr (· + ·) 0 = D.cells.card := by
    rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens, List.sum_eq_foldr]
  unfold hookDim
  simp only []
  rw [hprod, hn, ← QOU.Mathlib.numStandardYoungTableaux_mul_hookLengthProduct,
    Nat.mul_div_cancel _ D.hookLengthProduct_pos]


open QOU.Mathlib.PartitionsOfBridge in
private theorem partitionFunctionZ_eq_wenzl {R : Type u} [Field R] (q : R) (hq : q ≠ 0) (n : ℕ) :
    partitionFunctionZ n q =
      ∑ ν : {ν : YoungDiagram // ν.cells.card = n},
        (QOU.Mathlib.numStandardYoungTableaux ν.1 : R)
          * QOU.QBeta.WenzlWeight.schurPrincipal 2 (q ^ 2) ν.1 := by
  rw [partitionFunctionZ_eq_sum, ← List.sum_toFinset _ (partitionsOf_nodup n)]
  refine Finset.sum_bij'
    (fun μ h => ⟨YoungDiagram.ofRowLens μ (mem_partitionsOf.mp (List.mem_toFinset.mp h)).1.sortedGE, by
      rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens,
        (mem_partitionsOf.mp (List.mem_toFinset.mp h)).2.2]⟩)
    (fun ν _ => ν.1.rowLens) (fun _ _ => Finset.mem_univ _) ?_ ?_ ?_ ?_
  · intro ν _
    rw [List.mem_toFinset, mem_partitionsOf]
    refine ⟨ν.1.rowLens_sorted.pairwise, fun a ha => ν.1.pos_of_mem_rowLens a ha, ?_⟩
    rw [← QOU.Mathlib.SYTEnum.card_cells_ofRowLens ν.1.rowLens ν.1.rowLens_sorted,
      YoungDiagram.ofRowLens_to_rowLens_eq_self, ν.2]
  · intro μ h
    exact YoungDiagram.rowLens_ofRowLens_eq_self
      (hw := (mem_partitionsOf.mp (List.mem_toFinset.mp h)).1.sortedGE)
      (mem_partitionsOf.mp (List.mem_toFinset.mp h)).2.1
  · intro ν _
    exact Subtype.ext YoungDiagram.ofRowLens_to_rowLens_eq_self
  · intro μ h
    obtain ⟨hs, hpos, _⟩ := mem_partitionsOf.mp (List.mem_toFinset.mp h)
    rw [hookDim_eq_numSYT μ hs hpos, schurPrincipal_eq_wenzl q hq μ hs hpos]

private theorem X_pow_ne_one (m : ℕ) (hm : m ≠ 0) : (Polynomial.X : Polynomial ℤ) ^ m ≠ 1 := by
  intro h
  have := congrArg Polynomial.natDegree h
  rw [Polynomial.natDegree_X_pow, Polynomial.natDegree_one] at this
  exact hm this

/-- The field where `q` is generic: fractions of `ℤ[X]`. -/
abbrev YLambdaGenericField := FractionRing (Polynomial ℤ)

/-- The generic point `q = X`. -/
noncomputable def yLambdaGenericQ : YLambdaGenericField := algebraMap (Polynomial ℤ) YLambdaGenericField Polynomial.X

private theorem q0_pow_ne_one (m : ℕ) (hm : m ≠ 0) : yLambdaGenericQ ^ m ≠ 1 := by
  rw [yLambdaGenericQ, ← map_pow, ← map_one (algebraMap (Polynomial ℤ) YLambdaGenericField)]
  intro h
  exact X_pow_ne_one m hm (IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField h)

private theorem q0_ne_zero : yLambdaGenericQ ≠ 0 := by
  intro h
  have := q0_pow_ne_one 1 one_ne_zero
  rw [pow_one, h] at this
  exact this (by
    exfalso
    have h1 : (Polynomial.X : Polynomial ℤ) = 0 :=
      IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField (by rw [map_zero]; exact h)
    exact Polynomial.X_ne_zero h1)

private theorem partitionFunctionZ_closed {R : Type u} [Field R] (q : R) (hq : q ≠ 0)
    (hgen : ∀ k : ℤ, k ≠ 0 → (q ^ 2) ^ k ≠ 1) (h1 : 1 + q ^ 2 ≠ 0) (n : ℕ) :
    partitionFunctionZ n q = (1 + q ^ 2) ^ n := by
  have hQ0 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hlb : QOU.SchurWeyl.levelBracket 2 (q ^ 2) = 1 + q ^ 2 := by
    simp [QOU.SchurWeyl.levelBracket, Finset.sum_range_succ]
  have hbr : QOU.SchurWeyl.levelBracket 2 (q ^ 2) ≠ 0 := by rw [hlb]; exact h1
  have hQ1 : q ^ 2 ≠ 1 := by
    have := hgen 1 one_ne_zero
    rwa [zpow_one] at this
  have h := QOU.SchurWeyl.sum_dim_schurPrincipal (q ^ 2) hQ0 hgen hbr hQ1 n
  rw [partitionFunctionZ_eq_wenzl q hq n, ← hlb, ← h]

private theorem partitionFunctionZ_generic (n : ℕ) :
    partitionFunctionZ n yLambdaGenericQ = (1 + yLambdaGenericQ ^ 2) ^ n := by
  have hgen : ∀ k : ℤ, k ≠ 0 → (yLambdaGenericQ ^ 2) ^ k ≠ 1 := by
    intro k hk
    rcases k with m | m
    · have hm : m ≠ 0 := by intro h; apply hk; simp [h]
      rw [Int.ofNat_eq_coe, zpow_natCast, ← pow_mul]
      exact q0_pow_ne_one _ (by omega)
    · rw [zpow_negSucc, inv_ne_one, ← pow_mul]
      exact q0_pow_ne_one _ (by omega)
  have h1 : 1 + yLambdaGenericQ ^ 2 ≠ 0 := by
    intro h
    have h1 : (1 + Polynomial.X ^ 2 : Polynomial ℤ) = 0 :=
      IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField (by simp [yLambdaGenericQ] at h ⊢; exact h)
    have := congrArg (Polynomial.eval 0) h1
    simp at this
  exact partitionFunctionZ_closed yLambdaGenericQ q0_ne_zero hgen h1 n

private theorem map_Nf {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (lam : List ℕ) (q : A) :
    φ (yLambdaNum lam q) = yLambdaNum lam (φ q) := by
  simp [yLambdaNum, yLambdaCellNum, map_prod, map_sub, map_pow]

private theorem map_Hf {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (lam : List ℕ) (q : A) :
    φ (yLambdaHookDen lam q) = yLambdaHookDen lam (φ q) := by
  simp [yLambdaHookDen, map_prod, map_sub, map_pow]

/-- The product of all hook denominators over `µ ⊢ n`. -/
def yLambdaHookDenAll {A : Type*} [CommRing A] (n : ℕ) (q : A) : A :=
  ((partitionsOf n).map (fun μ => yLambdaHookDen μ q)).prod

/-- The same product with `µ`'s own factor left out. -/
def yLambdaHookDenOmit {A : Type*} [CommRing A] (n : ℕ) (μ : List ℕ) (q : A) : A :=
  ((@List.erase _ instBEqOfDecidableEq (partitionsOf n) μ).map (fun ν => yLambdaHookDen ν q)).prod

private theorem map_Lp {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (n : ℕ) (q : A) :
    φ (yLambdaHookDenAll n q) = yLambdaHookDenAll n (φ q) := by
  simp [yLambdaHookDenAll, map_list_prod, List.map_map, Function.comp_def, map_Hf]

private theorem map_Cp {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (n : ℕ) (μ : List ℕ)
    (q : A) : φ (yLambdaHookDenOmit n μ q) = yLambdaHookDenOmit n μ (φ q) := by
  simp [yLambdaHookDenOmit, map_list_prod, List.map_map, Function.comp_def, map_Hf]

private theorem Z_mul_Lp {R : Type u} [Field R] (q : R) (n : ℕ)
    (hH : ∀ μ ∈ partitionsOf n, yLambdaHookDen μ q ≠ 0) :
    partitionFunctionZ n q * yLambdaHookDenAll n q =
      ((partitionsOf n).map (fun μ => (hookDim μ : R) * yLambdaNum μ q * yLambdaHookDenOmit n μ q)).sum := by
  rw [partitionFunctionZ_eq_sum, ← List.sum_map_mul_right]
  congr 1
  apply List.map_congr_left
  intro μ hμ
  simp only [yLambdaHookDenOmit, yLambdaHookDenAll]
  rw [schurPrincipal_eq_Nf_div_Hf, ← List.prod_map_erase _ hμ]
  field_simp [hH μ hμ]

private theorem one_le_cellHook (lam : List ℕ) (i j : ℕ) : 1 ≤ cellHook lam i j := by
  unfold cellHook; exact Nat.le_add_left 1 _

private theorem Hf_q0_ne_zero (μ : List ℕ) : yLambdaHookDen μ yLambdaGenericQ ≠ 0 := by
  unfold yLambdaHookDen
  rw [Finset.prod_ne_zero_iff]
  intro i _
  rw [Finset.prod_ne_zero_iff]
  intro j _
  rw [sub_ne_zero, ← pow_mul]
  exact (q0_pow_ne_one _ (by have := one_le_cellHook μ i j; omega)).symm

/-- The integer-polynomial identity `Σ_µ d_µ N_µ C_µ = (1 + X²)^n · L_n`. -/
private theorem poly_identity (n : ℕ) :
    ((partitionsOf n).map (fun μ => (hookDim μ : Polynomial ℤ) * yLambdaNum μ Polynomial.X
        * yLambdaHookDenOmit n μ Polynomial.X)).sum
      = (1 + Polynomial.X ^ 2) ^ n * yLambdaHookDenAll n Polynomial.X := by
  apply IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField
  have hψ : algebraMap (Polynomial ℤ) YLambdaGenericField Polynomial.X = yLambdaGenericQ := rfl
  simp only [map_list_sum, List.map_map, Function.comp_def, map_mul, map_natCast, map_Nf,
    map_Cp, map_pow, map_add, map_one, map_Lp, hψ]
  rw [← Z_mul_Lp yLambdaGenericQ n (fun μ _ => Hf_q0_ne_zero μ), partitionFunctionZ_generic]

private theorem cellHook_le (n : ℕ) (μ : List ℕ) (hμ : μ ∈ partitionsOf n) (i j : ℕ)
    (hj : j < (μ[i]?).getD 0) : cellHook μ i j ≤ n := by
  obtain ⟨hs, hpos, hsum⟩ := QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hμ
  have hmem : (i, j) ∈ (YoungDiagram.ofRowLens μ hs.sortedGE).cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
      QOU.MathlibExt.WenzlSchurElementBridge.rowLen_ofRowLens_getD μ hs]
    exact hj
  have hb := (QOU.Hecke.SchurElementQFactorialProduct.hook_bounds_of_mem_cells hmem).2
  rw [QOU.Mathlib.SYTEnum.card_cells_ofRowLens, hsum] at hb
  rw [cellHook_eq_hook μ hs hpos i j hj]
  exact hb

/-- **Closed form of the normaliser in any field.** If `q^{2k} ≠ 1` for `1 ≤ k ≤ n`, then
    every hook denominator of every `µ ⊢ n` is nonzero and `Z_n(q) = (1 + q²)^n`. -/
theorem partitionFunctionZ_closed_form {R : Type u} [Field R] (q : R) (n : ℕ)
    (hk : ∀ k : ℕ, 1 ≤ k → k ≤ n → q ^ (2 * k) ≠ 1) :
    (∀ μ ∈ partitionsOf n, yLambdaHookDen μ q ≠ 0) ∧ partitionFunctionZ n q = (1 + q ^ 2) ^ n := by
  have hH : ∀ μ ∈ partitionsOf n, yLambdaHookDen μ q ≠ 0 := by
    intro μ hμ
    unfold yLambdaHookDen
    rw [Finset.prod_ne_zero_iff]
    intro i _
    rw [Finset.prod_ne_zero_iff]
    intro j hj
    rw [Finset.mem_range] at hj
    rw [sub_ne_zero, ← pow_mul]
    exact (hk _ (one_le_cellHook μ i j) (cellHook_le n μ hμ i j hj)).symm
  refine ⟨hH, ?_⟩
  have hL : yLambdaHookDenAll n q ≠ 0 := by
    unfold yLambdaHookDenAll
    intro h
    obtain ⟨μ, hμ, h0⟩ := List.mem_map.mp (List.prod_eq_zero_iff.mp h)
    exact hH μ hμ h0
  have hpoly := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) q) (poly_identity n)
  have hφX : (Polynomial.eval₂RingHom (Int.castRingHom R) q) Polynomial.X = q :=
    Polynomial.eval₂_X _ _
  simp only [map_list_sum, List.map_map, Function.comp_def, map_mul, map_natCast, map_Nf,
    map_Cp, map_pow, map_add, map_one, map_Lp, hφX] at hpoly
  rw [← Z_mul_Lp q n hH] at hpoly
  exact mul_right_cancel₀ hL hpoly

/-- **Cyclotomic factorisation of the recipe.** For every genuine partition `λ ⊢ n` the
    integer polynomial `P_λ = N_λ = ∏_{(i,j) ∈ λ} (q^{2i} − q^{4+2j})` satisfies
    `y_λ(q) · D_λ(q) = P_λ(q)` in every field, wherever `1 + q² ≠ 0` and `q^{2k} ≠ 1` for
    `1 ≤ k ≤ n`. So the reduced denominator of `y_λ` divides `D_λ`, a product of cyclotomic
    polynomials.

    History (bean qou-zfhp). Until 2026-12-07 the conclusion was an opaque `Prop` asserted by
    `y_lambda_cyclotomic_via_recipe_axiom`. Under the owner card of 2026-12-07 ("Restate on
    real definitions") it became the named class `YLambdaRecipeCyclotomicFactor`. Its first
    statement assumed only `Z_n(q) ≠ 0` and `D_λ(q) ≠ 0`, and that version is **false**: over
    `ZMod 11`, at `λ = (3,2)` and any `q ≠ 0, ±1`, `q^{10} = 1` kills the hook-5 denominators
    of `(5)` and `(1⁵)`, Lean's `x / 0 = 0` changes `Z_5(q)`, and `D_{(3,2)}` stays nonzero.
    The hypothesis was corrected to the present one and the class is now this theorem. -/
-- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors," Invent. Math. 92 (1988). Verified-clean — see folio/bib-qa-verifications.json
theorem y_lambda_cyclotomic_via_recipe (n : ℕ) (lam : List ℕ) (hlam : lam ∈ partitionsOf n) :
    ∃ P : Polynomial ℤ,
      ∀ {R : Type u} [Field R] (q : R), 1 + q ^ 2 ≠ 0 →
        (∀ k : ℕ, 1 ≤ k → k ≤ n → q ^ (2 * k) ≠ 1) →
        yLambdaRecipe lam q * yLambdaCyclotomicDenominator lam q =
          Polynomial.eval₂ (Int.castRingHom R) q P := by
  refine ⟨yLambdaNum lam Polynomial.X, ?_⟩
  intro R _ q h1 hk
  obtain ⟨hH, hZ⟩ := partitionFunctionZ_closed_form q n hk
  have hsum : lam.foldr (· + ·) 0 = n := by
    rw [← List.sum_eq_foldr]
    exact (QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam).2.2
  have hD : (lam.zip (List.range lam.length)).foldr
      (fun (p : ℕ × ℕ) acc =>
        acc * (List.range p.1).foldr (fun j inner => inner * (1 - q ^ (2 * cellHook lam p.2 j))) 1) 1
      = yLambdaHookDen lam q := by
    rw [dfold lam (fun i j => 1 - q ^ (2 * cellHook lam i j)), yLambdaHookDen]
    simp only [pow_mul]
  have hev : Polynomial.eval₂ (Int.castRingHom R) q (yLambdaNum lam Polynomial.X) = yLambdaNum lam q := by
    have := map_Nf (Polynomial.eval₂RingHom (Int.castRingHom R) q) lam Polynomial.X
    simpa only [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X] using this
  have hHl := hH lam hlam
  have hpow : (1 + q ^ 2) ^ n ≠ 0 := pow_ne_zero n h1
  unfold yLambdaRecipe yLambdaCyclotomicDenominator
  rw [hsum, hZ, hD, schurPrincipal_eq_Nf_div_Hf, hev]
  field_simp

/-! ## Worked example: n = 2 -/

/-- **Worked example, `λ = (2)` at `n = 2`**, convention D.

With `X = q⁴` the recipe reduces through the two `n = 2` partitions
`{(2), (1,1)}` (both of dimension 1) to

    y_{(2)} = (q² − q + 1)(q² + q + 1) / (q² + 1)²,

whose numerator is `Φ₆(q)·Φ₃(q) = q⁴ + q² + 1` — the cyclotomic factorisation
of step 5, now visible over ℚ(q) rather than ℚ(√q).

The convention-C statement of this example was
`(q·v + q + 1)/((q + 1)(q² + 1))` with `v = √q`, and it needed five
hypotheses (`hq4`, `hp1`, `hX`, `hX1` and the derived `hXm`) purely to keep
the `X` denominator and the `1 − X` cancellation alive.  Under D, `X = q⁴` is
a polynomial, so those all disappear: only the two genuine hook denominators
`1 − q²` and `1 − q⁴` remain, and `q + 1 ≠ 0` is no longer needed at all.

`Z_2 = (1 + q²)²` here is the `n = 2` case of the closed form
`QOU.SchurWeyl.sum_dim_schurPrincipal` proves at every integer level. -/
theorem y_lambda_recipe_n2_partition_2 {R : Type u} [Field R]
    (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (hq4 : q ^ 4 ≠ 1) (hp2 : q ^ 2 + 1 ≠ 0) :
    yLambdaRecipe [2] q
      = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / (q ^ 2 + 1) ^ 2 := by
  have hs2 : schurPrincipal [2] q
      = (q ^ 2) ^ (0 : ℕ) *
        (1 * ((1 * ((1 - universalX q * (q ^ 2) ^ (1 : ℤ)) / (1 - (q ^ 2) ^ (1 : ℕ)))) *
              ((1 - universalX q * (q ^ 2) ^ (0 : ℤ)) / (1 - (q ^ 2) ^ (2 : ℕ))))) := by
    rfl
  have hs11 : schurPrincipal [1, 1] q
      = (q ^ 2) ^ (1 : ℕ) *
        ((1 * (1 * ((1 - universalX q * (q ^ 2) ^ (-1 : ℤ)) / (1 - (q ^ 2) ^ (1 : ℕ))))) *
         (1 * ((1 - universalX q * (q ^ 2) ^ (0 : ℤ)) / (1 - (q ^ 2) ^ (2 : ℕ))))) := by
    rfl
  have hp : partitionsOf 2 = [[2], [1, 1]] := by decide
  have hd2 : hookDim [2] = 1 := by decide
  have hd11 : hookDim [1, 1] = 1 := by decide
  have hrec : ([2] : List ℕ).foldr (· + ·) 0 = 2 := rfl
  have hq2ne : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hd1 : (1 : R) - q ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hq2)
  have hd4' : (1 : R) - q ^ 4 ≠ 0 := sub_ne_zero.mpr (Ne.symm hq4)
  -- `Z_2 = (1 + q²)²`, the closed form, so in particular `Z_2 ≠ 0`.
  have hZval : schurPrincipal [1, 1] q + schurPrincipal [2] q = (1 + q ^ 2) ^ 2 := by
    rw [hs2, hs11, universalX]
    simp only [zpow_zero, zpow_one, zpow_neg_one, pow_zero, pow_one, mul_one, one_mul]
    field_simp
    ring
  have hZne : schurPrincipal [1, 1] q + schurPrincipal [2] q ≠ 0 := by
    rw [hZval]
    exact pow_ne_zero 2 (by rw [add_comm]; exact hp2)
  unfold yLambdaRecipe partitionFunctionZ
  rw [hrec, hp]
  simp only [List.foldr_cons, List.foldr_nil, hd2, hd11, Nat.cast_one, one_mul, zero_add]
  rw [div_eq_div_iff hZne (pow_ne_zero 2 hp2), hs2, hs11, universalX]
  field_simp
  ring

/-- **The recipe computes the Markov-trace weight.** For a partition `λ ⊢ n`, with `q ≠ 0`,
    `q² + 1 ≠ 0` and `q^{2k} ≠ 1` for `1 ≤ k ≤ n`, the recipe value `y_λ(q) = s_{λ,2}(q²)/Z_n`
    equals the Ocneanu weight of `λ` at `z_D = q³/(q² + 1)`. That weight is the coefficient of the
    Markov trace: by `QOU.SchurWeyl.SeminormalRep.eq_wtrace_of_markov`, every Markov trace on the
    Hecke tower with parameter `z_D` is `x ↦ ∑_ν W_ν · tr(ρ_ν x)` with `W_ν` this weight.
    The chain: `Z_n = (1 + q²)^n` (`partitionFunctionZ_closed_form`), the list `s_λ` is the
    Young-diagram `schurPrincipal 2 (q²)` (`schurPrincipal_eq_wenzl`), and
    `ocneanuWeight q z_D μ = schurPrincipal 2 (q²) μ / (q² + 1)^{|μ|}`
    (`ocneanuWeight_conventionD_eq_schurPrincipal`). -/
theorem yLambdaRecipe_eq_ocneanuWeight {R : Type u} [Field R] (q : R) (hq : q ≠ 0)
    (hq21 : q ^ 2 + 1 ≠ 0) (n : ℕ) (lam : List ℕ) (hlam : lam ∈ partitionsOf n)
    (hs : lam.Pairwise (· ≥ ·)) (hk : ∀ k : ℕ, 1 ≤ k → k ≤ n → q ^ (2 * k) ≠ 1) :
    yLambdaRecipe lam q
      = QOU.SchurWeyl.ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (YoungDiagram.ofRowLens lam hs.sortedGE) := by
  obtain ⟨_, hpos, hsum⟩ := QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam
  have hn : lam.foldr (· + ·) 0 = n := by rw [← hsum]; rfl
  unfold yLambdaRecipe
  rw [hn, (partitionFunctionZ_closed_form q n hk).2, schurPrincipal_eq_wenzl q hq lam hs hpos,
    QOU.SchurWeyl.ocneanuWeight_conventionD_eq_schurPrincipal q hq hq21,
    QOU.Mathlib.SYTEnum.card_cells_ofRowLens, hsum, add_comm (1 : R)]

/-! ## The recipe as one statement -/

/-- The numerator polynomial of the two-row weight, `P_{(m,k)}(X) = X^{2k}(1 + X² + ⋯ + X^{2(m−k)})`,
    which is the Schur polynomial `s_{(m,k)}(1, X²)`. -/
noncomputable def yLambdaTwoRowNum (m k : ℕ) : Polynomial ℤ :=
  Polynomial.X ^ (2 * k) * ∑ i ∈ Finset.range (m - k + 1), Polynomial.X ^ (2 * i)

/-- A partition into positive parts with at most two parts, as a pair `k ≤ m`. -/
private theorem two_rows (lam : List ℕ) (hs : lam.Pairwise (· ≥ ·)) (hl : lam.length ≤ 2) :
    ∃ (m k : ℕ) (h : k ≤ m),
      YoungDiagram.ofRowLens lam hs.sortedGE = QOU.SchurWeyl.twoRow m k h ∧ lam.sum = m + k ∧
        (∀ a, lam = [a] → m = a ∧ k = 0) ∧ (∀ a b, lam = [a, b] → m = a ∧ k = b) := by
  match lam, hs, hl with
  | [], hs, _ => exact ⟨0, 0, le_rfl, by
      ext ⟨i, j⟩
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_ofRowLens,
        QOU.SchurWeyl.mem_twoRow]; simp, rfl, by simp, by simp⟩
  | [m], hs, _ => exact ⟨m, 0, Nat.zero_le _, by
      ext ⟨i, j⟩
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_ofRowLens,
        QOU.SchurWeyl.mem_twoRow]
      constructor
      · rintro ⟨h1, h2⟩
        obtain rfl : i = 0 := by simpa using h1
        exact Or.inl ⟨rfl, by simpa using h2⟩
      · rintro (⟨rfl, h⟩ | ⟨_, h⟩)
        · exact ⟨by simp, by simpa using h⟩
        · omega, by simp, by simp, by simp⟩
  | [m, k], hs, _ => exact ⟨m, k, by simpa [List.Pairwise] using hs, rfl, by simp, by simp, by simp⟩
  | _ :: _ :: _ :: _, _, hl => exact absurd hl (by simp)

/-- `[m,k]`: numerator over hook denominator, as an identity in `ℤ[X]`. -/
private theorem num_eq_twoRow (lam : List ℕ) (hs : lam.Pairwise (· ≥ ·)) (hpos : ∀ x ∈ lam, 0 < x)
    {m k : ℕ} (h : k ≤ m) (hsh : YoungDiagram.ofRowLens lam hs.sortedGE = QOU.SchurWeyl.twoRow m k h)
    (hsum : lam.sum = m + k) :
    yLambdaNum lam Polynomial.X
      = yLambdaTwoRowNum m k * yLambdaHookDen lam (Polynomial.X : Polynomial ℤ) := by
  apply IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField
  have hψ : algebraMap (Polynomial ℤ) YLambdaGenericField Polynomial.X = yLambdaGenericQ := rfl
  rw [map_mul, map_Nf, map_Hf, hψ, ← div_eq_iff (Hf_q0_ne_zero lam), ← schurPrincipal_eq_Nf_div_Hf]
  have hq := q0_ne_zero
  have h21 : yLambdaGenericQ ^ 2 + 1 ≠ 0 := by
    intro h
    have h1 : (Polynomial.X ^ 2 + 1 : Polynomial ℤ) = 0 :=
      IsFractionRing.injective (Polynomial ℤ) YLambdaGenericField
        (by simp [yLambdaGenericQ] at h ⊢; exact h)
    have := congrArg (Polynomial.eval 0) h1
    simp at this
  have hW := QOU.SchurWeyl.SpinSector.ocneanuWeight_twoRow_conventionD yLambdaGenericQ hq h21
    (fun i hi => by rw [← pow_mul]; exact q0_pow_ne_one _ (by omega)) h
  rw [← hsh, QOU.SchurWeyl.ocneanuWeight_conventionD_eq_schurPrincipal _ hq h21,
    ← schurPrincipal_eq_wenzl _ hq lam hs hpos, QOU.Mathlib.SYTEnum.card_cells_ofRowLens, hsum] at hW
  have hq2 : yLambdaGenericQ ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr (q0_pow_ne_one 2 two_ne_zero)
  have hgeom : (∑ i ∈ Finset.range (m - k + 1), yLambdaGenericQ ^ (2 * i))
      * (yLambdaGenericQ ^ 2 - 1) = yLambdaGenericQ ^ (2 * (m - k + 1)) - 1 := by
    simp only [pow_mul]; exact geom_sum_mul _ _
  simp only [yLambdaTwoRowNum, map_mul, map_pow, map_sum, hψ]
  generalize yLambdaGenericQ = t at *
  generalize schurPrincipal lam t = S at *
  refine mul_right_cancel₀ hq2 ?_
  rw [mul_assoc, hgeom]
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [show k + d - k + 1 = d + 1 by omega] at *
  have e : (t + t⁻¹) = (t ^ 2 + 1) * t⁻¹ := by field_simp
  have hp : (t ^ 2 + 1) ^ (k + d + k) ≠ 0 := pow_ne_zero _ h21
  have h3 : t⁻¹ ^ (k + d + k) * t ^ (k + d + k) = 1 := by rw [← mul_pow, inv_mul_cancel₀ hq, one_pow]
  have h4 : t⁻¹ ^ (d + 1) * t ^ (d + 1) = 1 := by rw [← mul_pow, inv_mul_cancel₀ hq, one_pow]
  have h5 : S / (t ^ 2 + 1) ^ (k + d + k) * (t ^ 2 + 1) ^ (k + d + k) = S := div_mul_cancel₀ _ hp
  have h6 : (t - t⁻¹) * t = t ^ 2 - 1 := by rw [sub_mul, inv_mul_cancel₀ hq, sq]
  rw [e, mul_pow] at hW
  calc S * (t ^ 2 - 1)
      = (S / (t ^ 2 + 1) ^ (k + d + k) * ((t - t⁻¹)
          * ((t ^ 2 + 1) ^ (k + d + k) * t⁻¹ ^ (k + d + k)))) * (t ^ (k + d + k) * t) := by
        rw [← h6]
        linear_combination (-(S * (t - t⁻¹) * t)) * h3
          - ((t - t⁻¹) * t⁻¹ ^ (k + d + k) * t ^ (k + d + k) * t) * h5
    _ = (t ^ (d + 1) - t⁻¹ ^ (d + 1)) * (t ^ (k + d + k) * t) := by rw [← hW]; ring
    _ = t ^ (2 * k) * (t ^ (2 * (d + 1)) - 1) := by
        have : t ^ (k + d + k) * t = t ^ (2 * k) * t ^ (d + 1) := by ring
        rw [this]; linear_combination (-(t ^ (2 * k))) * h4

/-- **`prop:y-lambda-recipe-from-partition`.** Let `λ ⊢ n`, `q ≠ 0`, `q² + 1 ≠ 0` and
    `q^{2k} ≠ 1` for `1 ≤ k ≤ n`. Then:

    * step 2: `z_W/(1 − Q + z_W) = q⁴`;
    * step 4: `Z_n = (1 + q²)^n`;
    * `y_λ = 0` when `λ` has more than two rows, and for `λ = (m, k)`
      `y_λ = q^{2k}(1 + q² + ⋯ + q^{2(m−k)})/(1 + q²)^n`;
    * step 5: `y_λ = P_λ(q)/Φ₄(q)^n` for one polynomial `P_λ ∈ ℤ[X]` depending on `λ` only. -/
theorem yLambdaRecipe_steps (n : ℕ) (lam : List ℕ) (hlam : lam ∈ partitionsOf n) :
    ∃ P : Polynomial ℤ,
      (2 < lam.length → P = 0) ∧
      (∀ m, lam = [m] → P = yLambdaTwoRowNum m 0) ∧
      (∀ m k, lam = [m, k] → P = yLambdaTwoRowNum m k) ∧
      ∀ {R : Type u} [Field R] (q : R), q ^ 2 + 1 ≠ 0 →
        (∀ k : ℕ, 1 ≤ k → k ≤ n → q ^ (2 * k) ≠ 1) →
        markovZW q / (1 - q ^ 2 + markovZW q) = (q ^ 2) ^ 2 ∧
        partitionFunctionZ n q = (1 + q ^ 2) ^ n ∧
        yLambdaRecipe lam q = Polynomial.eval₂ (Int.castRingHom R) q P
          / Polynomial.eval₂ (Int.castRingHom R) q (Polynomial.cyclotomic 4 ℤ) ^ n := by
  obtain ⟨hs, hpos, hsum⟩ := QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam
  have hn : lam.foldr (· + ·) 0 = n := by rw [← List.sum_eq_foldr]; exact hsum
  have main : ∀ P : Polynomial ℤ,
      yLambdaNum lam Polynomial.X = P * yLambdaHookDen lam (Polynomial.X : Polynomial ℤ) →
      ∀ {R : Type u} [Field R] (q : R), q ^ 2 + 1 ≠ 0 →
        (∀ k : ℕ, 1 ≤ k → k ≤ n → q ^ (2 * k) ≠ 1) →
        markovZW q / (1 - q ^ 2 + markovZW q) = (q ^ 2) ^ 2 ∧
        partitionFunctionZ n q = (1 + q ^ 2) ^ n ∧
        yLambdaRecipe lam q = Polynomial.eval₂ (Int.castRingHom R) q P
          / Polynomial.eval₂ (Int.castRingHom R) q (Polynomial.cyclotomic 4 ℤ) ^ n := by
    intro P hP R _ q h1 hk
    obtain ⟨hH, hZ⟩ := partitionFunctionZ_closed_form q n hk
    have h2 := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) q) hP
    rw [map_mul, map_Nf, map_Hf, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X] at h2
    have h3 : Polynomial.eval₂ (Int.castRingHom R) q (Polynomial.cyclotomic 4 ℤ) = 1 + q ^ 2 := by
      rw [show (4 : ℕ) = 2 ^ (1 + 1) by norm_num, Polynomial.cyclotomic_prime_pow_eq_geom_sum
        Nat.prime_two]
      simp [Finset.sum_range_succ]
    refine ⟨by rw [universalX_eq_lattice q h1, universalX]; ring, hZ, ?_⟩
    rw [yLambdaRecipe, hn, hZ, h3, schurPrincipal_eq_Nf_div_Hf, h2, mul_div_cancel_right₀ _ (hH lam hlam)]
  by_cases hl : lam.length ≤ 2
  · obtain ⟨m, k, h, hsh, hsm, ha, hb⟩ := two_rows lam hs hl
    refine ⟨yLambdaTwoRowNum m k, fun h => absurd hl (by omega),
      fun a e => by obtain ⟨rfl, rfl⟩ := ha a e; rfl, fun a b e => by obtain ⟨rfl, rfl⟩ := hb a b e; rfl,
      main _ (num_eq_twoRow lam hs hpos h hsh hsm)⟩
  · refine ⟨0, fun _ => rfl, fun m h => absurd (by simp [h]) hl,
      fun m k h => absurd (by simp [h]) hl, main 0 ?_⟩
    rw [zero_mul, yLambdaNum]
    refine Finset.prod_eq_zero (i := 2) (by rw [Finset.mem_range]; omega)
      (Finset.prod_eq_zero (i := 0) ?_ (by simp [yLambdaCellNum]))
    have : 2 < lam.length := by omega
    rw [Finset.mem_range, List.getElem?_eq_getElem this]
    exact hpos _ (List.getElem_mem this)

/-- The recipe value is the block weight `s_λ(q, q⁻¹)/(q + q⁻¹)^n` of the Markov trace,
    for a partition `λ` of `n ≥ 1`, when `q² + 1 ≠ 0` and `q^{2k} ≠ 1` for `1 ≤ k ≤ n`. -/
theorem yLambdaRecipe_eq_schurTwo {R : Type u} [Field R] (q : Rˣ) (h21 : (q : R) ^ 2 + 1 ≠ 0) (n : ℕ)
    (lam : List ℕ) (hne : lam ≠ []) (hlam : lam ∈ partitionsOf n) (hs : lam.Pairwise (· ≥ ·))
    (hk : ∀ k : ℕ, 1 ≤ k → k ≤ n → (q : R) ^ (2 * k) ≠ 1) :
    yLambdaRecipe lam (q : R)
      = QOU.SchurWeyl.MarkovWeights.schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs))
        * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ n) := by
  obtain ⟨P, h3, h1r, h2r, hP⟩ := yLambdaRecipe_steps.{u} n lam hlam
  have hsum : lam.sum = n := (QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam).2.2
  have hpos := (QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mp hlam).2.1
  have hrow := fun i => QOU.MathlibExt.WenzlSchurElementBridge.rowLen_ofRowLens_getD lam hs i
  have hΦ : Polynomial.eval₂ (Int.castRingHom R) (q : R) (Polynomial.cyclotomic 4 ℤ)
      = 1 + (q : R) ^ 2 := by
    rw [show (4 : ℕ) = 2 ^ (1 + 1) by norm_num, Polynomial.cyclotomic_prime_pow_eq_geom_sum
      Nat.prime_two]
    simp [Finset.sum_range_succ]
  have hq : (q : R) ≠ 0 := q.ne_zero
  have h12 : 1 + (q : R) ^ 2 ≠ 0 := by rwa [add_comm]
  rw [(hP (q : R) h21 hk).2.2, hΦ]
  have two : ∀ m k : ℕ, k ≤ m → m + k = n → (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs)).rowLen 0 = m →
      (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs)).rowLen 1 = k → (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs)).rowLen 2 = 0 →
      P = yLambdaTwoRowNum m k → Polynomial.eval₂ (Int.castRingHom R) (q : R) P / (1 + (q : R) ^ 2) ^ n
        = QOU.SchurWeyl.MarkovWeights.schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs))
          * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ n) := by
    intro m k hkm hn e0 e1 e2 hPe
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkm
    rw [QOU.SchurWeyl.JonesMarkovCommRing.schurTwo_two_rows _ e2, e0, e1, Nat.add_sub_cancel_left, hPe,
      Ring.inverse_eq_inv', ← div_eq_mul_inv, Units.val_inv_eq_inv_val]
    have e : (q : R) + (q : R)⁻¹ = (1 + (q : R) ^ 2) / q := by field_simp; ring
    have hN : Polynomial.eval₂ (Int.castRingHom R) (q : R) (yLambdaTwoRowNum (k + d) k)
        = (q : R) ^ (2 * k) * ∑ i ∈ Finset.range (d + 1), ((q : R) ^ 2) ^ i := by
      rw [yLambdaTwoRowNum, Nat.add_sub_cancel_left, Polynomial.eval₂_mul, Polynomial.eval₂_finset_sum]
      simp [← pow_mul]
    rw [hN, e, div_pow, ← hn]
    have hp : (1 + (q : R) ^ 2) ^ (k + d + k) ≠ 0 := pow_ne_zero _ h12
    generalize ∑ i ∈ Finset.range (d + 1), ((q : R) ^ 2) ^ i = S
    rw [div_div_eq_mul_div, div_left_inj' hp, inv_pow]
    field_simp
    ring
  rcases Nat.lt_or_ge 2 lam.length with hl | hl
  · have h2 : 0 < (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.2 hs)).rowLen 2 := by
      rw [hrow, List.getElem?_eq_getElem hl]
      exact hpos _ (List.getElem_mem hl)
    rw [h3 hl, QOU.SchurWeyl.MarkovWeights.schurTwo_eq_zero_of_three_rows _ _ _ h2, zero_mul]
    simp
  · match lam, hl with
    | [], _ => exact absurd rfl hne
    | [m], _ =>
      exact two m 0 (Nat.zero_le _) (by simpa using hsum) (by rw [hrow]; rfl)
        (by rw [hrow]; rfl) (by rw [hrow]; rfl) (h1r m rfl)
    | [m, k], _ =>
      exact two m k (by simpa [List.Pairwise] using hs) (by simpa using hsum)
        (by rw [hrow]; rfl) (by rw [hrow]; rfl) (by rw [hrow]; rfl) (h2r m k rfl)

/-- **The recipe computes the Markov trace.** Let `R` be a field, `q ≠ 0`, `q² + 1 ≠ 0`, and
    `q^{2k} ≠ 1` for `1 ≤ k ≤ n + 1`; then `1 + q² + ⋯ + q^{2(k-1)} ≠ 0` for these `k`, which is `h`. Every Markov trace on the Hecke tower with parameter
    `z = q³/(q² + 1)` is, on `H_{n+1}(q)`,

      `tr x = Σ_{λ ⊢ n + 1} y_λ(q) · tr(x | V_λ)`,

    with `V_λ` the seminormal representations and `y_λ(q)` the value of the recipe. Over a commutative
    ring in which `1 - q^m` is a unit for every `m ≠ 0`, the same statement is
    `QOU.SchurWeyl.MarkovWeights.y_lambda_recipe`. With the weight written as
    `s_λ(q, q⁻¹)/(q + q⁻¹)^{n+1}`, which has no division by hook factors, it is
    `QOU.SchurWeyl.MarkovBlockWeights.markov_trace_blocks`, and there only `[1], …, [n+1]` and
    `q + q⁻¹` have to be units. -/
-- Ref: [wenzl1988] Wenzl, "Hecke algebras of type A_n and subfactors," Invent. Math. 92 (1988), Thm 3.6
theorem y_lambda_recipe_correct {R : Type u} [Field R] (q : Rˣ) (h21 : (q : R) ^ 2 + 1 ≠ 0) (n : ℕ)
    (h : QOU.SchurWeyl.UniformSplitting.QIntUnits q (n + 1))
    (hk : ∀ k : ℕ, 1 ≤ k → k ≤ n + 1 → (q : R) ^ (2 * k) ≠ 1)
    (T : QOU.SchurWeyl.HeckeCoset.MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R)
      ((q : R) ^ 3 / ((q : R) ^ 2 + 1)))
    (x : QOU.SchurWeyl.Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    T.tr n x = ∑ lam : Nat.Partition (n + 1), yLambdaRecipe (lam.parts.sort (· ≥ ·)) (q : R)
      * LinearMap.trace R _ (QOU.SchurWeyl.UniformSplitting.rep h
          (QOU.Mathlib.partitionShape lam) x) := by
  have hz : (q : R) ^ 3 / ((q : R) ^ 2 + 1) * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 := by
    have hq : (q : R) ≠ 0 := q.ne_zero
    rw [Units.val_inv_eq_inv_val]
    field_simp
  rw [QOU.SchurWeyl.MarkovBlockWeights.markov_trace_blocks h hz T x]
  refine Finset.sum_congr rfl fun lam _ => ?_
  have hsum : (lam.parts.sort (· ≥ ·)).sum = n + 1 := by
    have e := congrArg Multiset.sum (Multiset.sort_eq (s := lam.parts) (r := (· ≥ ·)))
    rw [Multiset.sum_coe] at e
    exact e.trans lam.parts_sum
  have hs := Multiset.pairwise_sort (s := lam.parts) (r := (· ≥ ·))
  have hmem : lam.parts.sort (· ≥ ·) ∈ partitionsOf (n + 1) :=
    QOU.Mathlib.PartitionsOfBridge.mem_partitionsOf.mpr
      ⟨hs, fun a ha => lam.parts_pos ((Multiset.mem_sort _).mp ha), hsum⟩
  rw [yLambdaRecipe_eq_schurTwo q h21 (n + 1) _ (fun h0 => by simp [h0] at hsum) hmem hs hk]
  rfl

/-- **Worked example, `λ = (1,1)` at `n = 2`**: `y_{(1,1)} = q²/(1 + q²)²`. -/
theorem y_lambda_recipe_n2_partition_11 {R : Type u} [Field R] (q : R) (h1 : q ^ 2 + 1 ≠ 0)
    (hq2 : q ^ 2 ≠ 1) (hq4 : q ^ 4 ≠ 1) :
    yLambdaRecipe [1, 1] q = q ^ 2 / (1 + q ^ 2) ^ 2 := by
  obtain ⟨P, _, _, hP, h⟩ := yLambdaRecipe_steps.{u} 2 [1, 1] (by decide)
  rw [(h q h1 fun k hk hk2 => by interval_cases k <;> assumption).2.2, hP 1 1 rfl,
    show (4 : ℕ) = 2 ^ (1 + 1) by norm_num, Polynomial.cyclotomic_prime_pow_eq_geom_sum
      Nat.prime_two]
  simp [yLambdaTwoRowNum, Finset.sum_range_succ]

end QOU.BraidsAndKnots
