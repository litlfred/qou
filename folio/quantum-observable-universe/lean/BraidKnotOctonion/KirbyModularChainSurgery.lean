import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate

/-!
# Kirby moves on framed-unknot chains and the Reshetikhin–Turaev surgery sum

Bean `rtkb` (RT-3), parent `qou-o9ge`.

The Reshetikhin–Turaev invariant of a closed 3-manifold `M = S³_L` is the Kirby-coloured
evaluation of a surgery link `L`, normalised by the Gauss sums `p₊^{b₊(L)} p₋^{b₋(L)}`; it is an
invariant of `M` because it does not change under the two Kirby moves (Kirby 1978), blow-up `K1`
and handle slide `K2` (Reshetikhin–Turaev 1991; Turaev 1994, ch. II).

The surgery links the corpus uses are **framed-unknot chains** and their disjoint unions: a linear
chain of unknots with framings `a₁, …, aₙ`, each linked once with its neighbours, presents the lens
space `L(p, q)` with `p/q = [a₁, …, aₙ]` (continued fraction), and plumbing trees present the
Seifert / Brieskorn spheres such as `Σ(2,3,5) = S³/2I` (Kirby 1978; Lickorish 1997, ch. 12;
Jeffrey 1992, §2). For a chain, the Kirby-coloured RT evaluation is a word in the modular
matrices: up to the vacuum normalisation it is the `(0,0)` entry of

  `S T^{a₁} S T^{a₂} S ⋯ S T^{aₙ} S`

(Jeffrey 1992, §2; Freed–Gompf 1991; Bakalov–Kirillov 2001, ch. 4).

## What this file proves (no `sorry`, no axiom, over any commutative ring)

A `ModularSurgeryDatum` carries `S`, the twists `θ` (so `T = diag θ`, `θ_vac = 1`), and the modular
relations **as named fields**, each cleared of denominators so that nothing is inverted:

* `modular_pos : κ₊ • (S T)³ = p₊ • S²`,
* `modular_neg : κ₋ • (S T⁻¹)³ = p₋ • S²`,
* `S_sq : κ₀ • S² = c • 1`,
* `S_cancel`: `S` is left-cancellable (for instance `det S` a non-zero-divisor).

From these, for the chain evaluation `chainEval l = (S T^{a₁} S ⋯ T^{aₙ} S)_{vac,vac}`:

* `twist_sandwich_pos/neg`: `κ₊ • T S T S T = p₊ • S` (and the `T⁻¹` version) — the local form of
  the blow-up move;
* `chainWord_blowUp_interior`, `chainEval_blowUp_end`, `chainEval_blowUp_start`,
  `chainEval_blowUp_isolated`: a `±1`-framed blow-up of a chain — inserting a `u = ±1`-framed
  unknot between two neighbours (framings `a, b ↦ a+u, u, b+u`), at either end
  (`a ↦ a+u, u`), or as a split unknot — multiplies the evaluation by exactly `p_u/κ_u`
  (Kirby 1978, move `K1` combined with two `K2` slides; the linking-matrix form of that
  decomposition is `KirbyLinkingMatrix.chainBlowUp_congr`);
* `chainWord_slamDunk_interior`, `chainEval_slamDunk_end`: a `0`-framed unknot between
  neighbours `a, b` merges them (`a, 0, b ↦ a+b`), and at the end of a chain it cancels its
  neighbour (`…, a, 0 ↦ …`), with factor `c/κ₀` (the slam-dunk; Lickorish 1997, ch. 12;
  linking-matrix form `KirbyLinkingMatrix.slamDunk_congr`);
* `killing_property`: `κ₀ • Σ_λ S_{vac,λ} S_{λ,μ} = c` if `μ = vac` and `0` otherwise — an
  `ω`-coloured 0-framed unknot encircling a strand kills every non-vacuum colour, the algebraic
  heart of handle-slide invariance (Bakalov–Kirillov 2001, ch. 3–4; Turaev 1994,
  ch. II, in its encircling form).

So the normalised chain evaluation `p₊^{-b₊} p₋^{-b₋}·(c/κ₀)^{…}·chainEval` is invariant under
these moves wherever `p_±, c` are invertible; the statements here keep every factor explicit and
divide by nothing.

`tlDatum` shows the SU(2)_k / Temperley–Lieb modular data of
`HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate` (`hkmt`) is a `ModularSurgeryDatum`, for
every level `k`, over every domain with a primitive `4(k+2)`-th root of unity, so none of the
hypotheses is vacuous; `tlDatum_zmod17` is a concrete instance over `𝔽₁₇`.

## What is NOT proved here (named, not assumed)

* Kirby's theorem — two framed links give homeomorphic 3-manifolds iff they are related by `K1`,
  `K2` (Kirby 1978; Fenn–Rourke 1979) — is cited topology, used nowhere as a hypothesis here.
* Invariance of the RT sum for **arbitrary** framed links under handle slides is the class
  `RTKirbyInvariance` at the end of this file: a named hypothesis, never an axiom.

-- Ref: [kirby1978] R. Kirby, Invent. Math. 45 (1978) 35–56, https://doi.org/10.1007/BF01406222
-- Ref: [fennrourke1979] R. Fenn, C. Rourke, Topology 18 (1979) 1–15, https://doi.org/10.1016/0040-9383(79)90010-7
-- Ref: [reshetikhinturaev1991] N. Reshetikhin, V. Turaev, Invent. Math. 103 (1991) 547–597, https://doi.org/10.1007/BF01239527
-- Ref: [turaev1994] V. Turaev, Quantum invariants of knots and 3-manifolds, de Gruyter 1994, ch. II
-- Ref: [kirbymelvin1991] R. Kirby, P. Melvin, Invent. Math. 105 (1991) 473–545, https://doi.org/10.1007/BF01232277
-- Ref: [bakalovkirillov2001] B. Bakalov, A. Kirillov Jr., Lectures on tensor categories and modular functors, AMS 2001, ch. 3–4
-- Ref: [lickorish1997] W. B. R. Lickorish, An introduction to knot theory, Springer GTM 175, 1997, ch. 12–13
-- Ref: [jeffrey1992] L. Jeffrey, Comm. Math. Phys. 147 (1992) 563–604, https://doi.org/10.1007/BF02097243
-- Ref: [freedgompf1991] D. Freed, R. Gompf, Comm. Math. Phys. 141 (1991) 79–117, https://doi.org/10.1007/BF02100006
-/

namespace QOU.BraidKnot.Kirby

open Matrix Finset

/-- **Modular surgery datum** over a commutative ring `R`: the data the RT surgery sum on
framed-unknot chains uses, with the modular relations as named fields, cleared of denominators.
`κ₊, p₊` (resp. `κ₋, p₋`) clear the projective factor `p₊/κ₊` of `(ST)³ = (p₊/κ₊) S²` (resp. of
the `T⁻¹` relation); `κ₀, c` clear `S² = (c/κ₀)·1` (trivial charge conjugation, as for `A₁`). -/
structure ModularSurgeryDatum (ι R : Type*) [Fintype ι] [DecidableEq ι] [CommRing R] where
  /-- The (unnormalised) modular `S`-matrix. -/
  S : Matrix ι ι R
  /-- The ribbon twists `θ_λ`; `T = diag θ`. -/
  θ : ι → Rˣ
  /-- The vacuum label. -/
  vac : ι
  /-- The vacuum is untwisted. -/
  θ_vac : θ vac = 1
  /-- Denominator of the positive Gauss-sum factor. -/
  κp : R
  /-- Numerator of the positive Gauss-sum factor `p₊`. -/
  pp : R
  /-- Denominator of the negative Gauss-sum factor. -/
  κm : R
  /-- Numerator of the negative Gauss-sum factor `p₋`. -/
  pm : R
  /-- Denominator of `S² = (c/κ₀)·1`. -/
  κ0 : R
  /-- Numerator of `S² = (c/κ₀)·1` (the cleared global dimension `D²`). -/
  c : R
  /-- `κ₊ (ST)³ = p₊ S²`. -/
  modular_pos : κp • (S * diagonal fun i => (θ i : R)) ^ 3 = pp • (S * S)
  /-- `κ₋ (ST⁻¹)³ = p₋ S²`. -/
  modular_neg : κm • (S * diagonal fun i => (((θ i)⁻¹ : Rˣ) : R)) ^ 3 = pm • (S * S)
  /-- `κ₀ S² = c·1`. -/
  S_sq : κ0 • (S * S) = c • (1 : Matrix ι ι R)
  /-- `S` is left-cancellable. -/
  S_cancel : ∀ X Y : Matrix ι ι R, S * X = S * Y → X = Y

namespace ModularSurgeryDatum

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R] (M : ModularSurgeryDatum ι R)

/-- `T^a = diag(θ^a)`, `a ∈ ℤ`. -/
def Tz (a : ℤ) : Matrix ι ι R := diagonal fun i => ((M.θ i ^ a : Rˣ) : R)

theorem Tz_add (a b : ℤ) : M.Tz (a + b) = M.Tz a * M.Tz b := by
  unfold Tz; rw [diagonal_mul_diagonal]; congr 1; funext i; rw [zpow_add, Units.val_mul]

theorem Tz_zero : M.Tz 0 = 1 := by
  unfold Tz; simp

theorem Tz_comm (a b : ℤ) : M.Tz a * M.Tz b = M.Tz b * M.Tz a := by
  rw [← Tz_add, ← Tz_add, add_comm]

theorem Tz_one : M.Tz 1 = diagonal fun i => (M.θ i : R) := by
  unfold Tz; simp

theorem Tz_neg_one : M.Tz (-1) = diagonal fun i => (((M.θ i)⁻¹ : Rˣ) : R) := by
  unfold Tz; simp

theorem Tz_mul_neg (u : ℤ) : M.Tz u * M.Tz (-u) = 1 := by
  rw [← Tz_add, add_neg_cancel, Tz_zero]

omit [DecidableEq ι] in
/-- Scalars pass through a matrix sandwich. -/
theorem smul_sandwich {A B C D : Matrix ι ι R} {κ p : R} (h : κ • B = p • D) :
    κ • (A * B * C) = p • (A * D * C) := by
  calc κ • (A * B * C) = A * (κ • B) * C := by rw [Matrix.mul_smul, Matrix.smul_mul]
    _ = A * (p • D) * C := by rw [h]
    _ = p • (A * D * C) := by rw [Matrix.mul_smul, Matrix.smul_mul]

/-- Right multiplication by a twist power fixes the vacuum entry. -/
theorem mul_Tz_vac (X : Matrix ι ι R) (a : ℤ) : (X * M.Tz a) M.vac M.vac = X M.vac M.vac := by
  unfold Tz; rw [mul_diagonal, M.θ_vac, one_zpow, Units.val_one, mul_one]

/-- Left multiplication by a twist power fixes the vacuum entry. -/
theorem Tz_mul_vac (X : Matrix ι ι R) (a : ℤ) : (M.Tz a * X) M.vac M.vac = X M.vac M.vac := by
  unfold Tz; rw [diagonal_mul, M.θ_vac, one_zpow, Units.val_one, one_mul]

/-- **Local blow-up relation, from `(ST^u)³`.** If `κ • (S T^u)³ = p • S²` then
`κ • T^u S T^u S T^u = p • S` (cancel `S` on the left). -/
theorem twist_sandwich_of {u : ℤ} {κ p : R} (h : κ • (M.S * M.Tz u) ^ 3 = p • (M.S * M.S)) :
    κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S := by
  apply M.S_cancel
  rw [Matrix.mul_smul, Matrix.mul_smul, ← h, pow_three]
  simp only [Matrix.mul_assoc]

/-- `κ₊ • T S T S T = p₊ • S`. -/
theorem twist_sandwich_pos :
    M.κp • (M.Tz 1 * M.S * M.Tz 1 * M.S * M.Tz 1) = M.pp • M.S :=
  M.twist_sandwich_of (by rw [Tz_one]; exact M.modular_pos)

/-- `κ₋ • T⁻¹ S T⁻¹ S T⁻¹ = p₋ • S`. -/
theorem twist_sandwich_neg :
    M.κm • (M.Tz (-1) * M.S * M.Tz (-1) * M.S * M.Tz (-1)) = M.pm • M.S :=
  M.twist_sandwich_of (by rw [Tz_neg_one]; exact M.modular_neg)

/-! ## The chain word and its evaluation -/

/-- The surgery word of the framed-unknot chain with framings `l = [a₁, …, aₙ]`:
`S T^{a₁} S T^{a₂} ⋯ S T^{aₙ} S`. -/
def chainWord (l : List ℤ) : Matrix ι ι R := (l.map fun a => M.S * M.Tz a).prod * M.S

/-- The (unnormalised) Kirby-coloured RT evaluation of the chain: the vacuum entry of its word. -/
def chainEval (l : List ℤ) : R := M.chainWord l M.vac M.vac

theorem chainWord_nil : M.chainWord [] = M.S := by simp [chainWord]

theorem chainWord_cons (a : ℤ) (l : List ℤ) :
    M.chainWord (a :: l) = M.S * M.Tz a * M.chainWord l := by
  simp [chainWord, Matrix.mul_assoc]

theorem chainWord_append (l₁ l₂ : List ℤ) :
    M.chainWord (l₁ ++ l₂) = (l₁.map fun a => M.S * M.Tz a).prod * M.chainWord l₂ := by
  simp [chainWord, List.map_append, List.prod_append, Matrix.mul_assoc]

/-- The word of a chain ending in `a`: `P · S T^a S`, with `P` the prefix product. -/
theorem chainWord_concat (l : List ℤ) (a : ℤ) :
    M.chainWord (l ++ [a]) = (l.map fun a => M.S * M.Tz a).prod * (M.S * M.Tz a * M.S) := by
  rw [chainWord_append, chainWord_cons, chainWord_nil]

/-! ## Blow-up (`K1` + two `K2` slides) -/

/-- The core of the interior blow-up: `κ • S T^{a+u} S T^u S T^{b+u} X = p • S T^a S T^b X`. -/
theorem blowUp_core {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (a b : ℤ) (X : Matrix ι ι R) :
    κ • (M.S * M.Tz (a + u) * (M.S * M.Tz u * (M.S * M.Tz (b + u) * X))) =
      p • (M.S * M.Tz a * (M.S * M.Tz b * X)) := by
  have e : M.S * M.Tz (a + u) * (M.S * M.Tz u * (M.S * M.Tz (b + u) * X)) =
      (M.S * M.Tz a) * (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) * (M.Tz b * X) := by
    rw [Tz_add, Tz_add, Tz_comm M b u]; simp only [Matrix.mul_assoc]
  rw [e, smul_sandwich h]
  simp only [Matrix.mul_assoc]

/-- **Interior blow-up of a chain.** Inserting a `u`-framed unknot between neighbours with
framings `a, b` (which become `a+u, b+u`) multiplies the word by `p/κ`. -/
theorem chainWord_blowUp_interior {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (l₁ l₂ : List ℤ) (a b : ℤ) :
    κ • M.chainWord (l₁ ++ (a + u) :: u :: (b + u) :: l₂) =
      p • M.chainWord (l₁ ++ a :: b :: l₂) := by
  rw [chainWord_append, chainWord_append, ← Matrix.mul_smul, ← Matrix.mul_smul]
  congr 1
  rw [chainWord_cons, chainWord_cons, chainWord_cons, chainWord_cons, chainWord_cons]
  exact M.blowUp_core h a b _

/-- **Blow-up at the end of a chain**: `…, a ↦ …, a+u, u` multiplies the evaluation by `p/κ`. -/
theorem chainEval_blowUp_end {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (l : List ℤ) (a : ℤ) :
    κ * M.chainEval (l ++ [a + u, u]) = p * M.chainEval (l ++ [a]) := by
  have hw : κ • M.chainWord (l ++ [a + u, u]) = p • (M.chainWord (l ++ [a]) * M.Tz (-u)) := by
    rw [chainWord_append, chainWord_concat, chainWord_cons, chainWord_cons, chainWord_nil]
    set P := (l.map fun a => M.S * M.Tz a).prod
    have e : P * (M.S * M.Tz (a + u) * (M.S * M.Tz u * M.S)) =
        (P * (M.S * M.Tz a)) * (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) * M.Tz (-u) := by
      rw [Tz_add]
      simp only [Matrix.mul_assoc]
      rw [Tz_mul_neg, Matrix.mul_one]
    rw [e, smul_sandwich h]
    simp only [Matrix.mul_assoc]
  have := congrFun (congrFun hw M.vac) M.vac
  simp only [Matrix.smul_apply, smul_eq_mul, mul_Tz_vac] at this
  exact this

/-- **Blow-up at the start of a chain**: `a, … ↦ u, a+u, …` multiplies the evaluation by `p/κ`. -/
theorem chainEval_blowUp_start {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) (l : List ℤ) (a : ℤ) :
    κ * M.chainEval (u :: (a + u) :: l) = p * M.chainEval (a :: l) := by
  have hw : κ • M.chainWord (u :: (a + u) :: l) = p • (M.Tz (-u) * M.chainWord (a :: l)) := by
    rw [chainWord_cons, chainWord_cons, chainWord_cons]
    have e : M.S * M.Tz u * (M.S * M.Tz (a + u) * M.chainWord l) =
        M.Tz (-u) * (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) * (M.Tz a * M.chainWord l) := by
      rw [Tz_add, Tz_comm M a u]
      simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc (M.Tz (-u)), Tz_comm M (-u) u, Tz_mul_neg, Matrix.one_mul]
    rw [e, smul_sandwich h]
    simp only [Matrix.mul_assoc]
  have := congrFun (congrFun hw M.vac) M.vac
  simp only [Matrix.smul_apply, smul_eq_mul, Tz_mul_vac] at this
  exact this

/-- **Split blow-up**: the single `u`-framed unknot has `κ · eval[u] = p · eval[]` — a `±1`-framed
unknot unlinked from everything multiplies the evaluation by `p/κ` (Kirby's `K1`). -/
theorem chainEval_blowUp_isolated {u : ℤ} {κ p : R}
    (h : κ • (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) = p • M.S) :
    κ * M.chainEval [u] = p * M.chainEval [] := by
  have hw : κ • M.chainWord [u] = p • (M.Tz (-u) * M.S * M.Tz (-u)) := by
    rw [chainWord_cons, chainWord_nil]
    have e : M.S * M.Tz u * M.S =
        M.Tz (-u) * (M.Tz u * M.S * M.Tz u * M.S * M.Tz u) * M.Tz (-u) := by
      simp only [Matrix.mul_assoc]
      rw [Tz_mul_neg, Matrix.mul_one, ← Matrix.mul_assoc (M.Tz (-u)), Tz_comm M (-u) u,
        Tz_mul_neg, Matrix.one_mul]
    rw [e, smul_sandwich h]
  have := congrFun (congrFun hw M.vac) M.vac
  simp only [Matrix.smul_apply, smul_eq_mul, mul_Tz_vac, Tz_mul_vac] at this
  rw [chainEval, this, chainEval, chainWord_nil]

/-! ### The four blow-ups with the modular data's own Gauss-sum factors -/

theorem chainWord_blowUp_interior_pos (l₁ l₂ : List ℤ) (a b : ℤ) :
    M.κp • M.chainWord (l₁ ++ (a + 1) :: 1 :: (b + 1) :: l₂) =
      M.pp • M.chainWord (l₁ ++ a :: b :: l₂) :=
  M.chainWord_blowUp_interior M.twist_sandwich_pos l₁ l₂ a b

theorem chainWord_blowUp_interior_neg (l₁ l₂ : List ℤ) (a b : ℤ) :
    M.κm • M.chainWord (l₁ ++ (a + -1) :: -1 :: (b + -1) :: l₂) =
      M.pm • M.chainWord (l₁ ++ a :: b :: l₂) :=
  M.chainWord_blowUp_interior M.twist_sandwich_neg l₁ l₂ a b

theorem chainEval_blowUp_end_pos (l : List ℤ) (a : ℤ) :
    M.κp * M.chainEval (l ++ [a + 1, 1]) = M.pp * M.chainEval (l ++ [a]) :=
  M.chainEval_blowUp_end M.twist_sandwich_pos l a

theorem chainEval_blowUp_end_neg (l : List ℤ) (a : ℤ) :
    M.κm * M.chainEval (l ++ [a + -1, -1]) = M.pm * M.chainEval (l ++ [a]) :=
  M.chainEval_blowUp_end M.twist_sandwich_neg l a

theorem chainEval_blowUp_isolated_pos : M.κp * M.chainEval [1] = M.pp * M.chainEval [] :=
  M.chainEval_blowUp_isolated M.twist_sandwich_pos

theorem chainEval_blowUp_isolated_neg : M.κm * M.chainEval [-1] = M.pm * M.chainEval [] :=
  M.chainEval_blowUp_isolated M.twist_sandwich_neg

/-! ## Slam-dunk and the killing property (`κ₀ S² = c·1`) -/

/-- **Interior slam-dunk**: a `0`-framed unknot between neighbours `a, b` merges them,
`a, 0, b ↦ a + b`, with factor `c/κ₀`. -/
theorem chainWord_slamDunk_interior (l₁ l₂ : List ℤ) (a b : ℤ) :
    M.κ0 • M.chainWord (l₁ ++ a :: 0 :: b :: l₂) = M.c • M.chainWord (l₁ ++ (a + b) :: l₂) := by
  rw [chainWord_append, chainWord_append, ← Matrix.mul_smul, ← Matrix.mul_smul]
  congr 1
  rw [chainWord_cons, chainWord_cons, chainWord_cons, chainWord_cons]
  have e : M.S * M.Tz a * (M.S * M.Tz 0 * (M.S * M.Tz b * M.chainWord l₂)) =
      (M.S * M.Tz a) * (M.S * M.S) * (M.Tz b * M.chainWord l₂) := by
    rw [Tz_zero]; simp only [Matrix.mul_assoc, Matrix.one_mul]
  rw [e, smul_sandwich M.S_sq, Tz_add]
  simp only [Matrix.mul_assoc, Matrix.one_mul]

/-- **Slam-dunk at the end**: a `0`-framed unknot at the end of a chain cancels its neighbour,
`…, a, 0 ↦ …`, with factor `c/κ₀`. -/
theorem chainEval_slamDunk_end (l : List ℤ) (a : ℤ) :
    M.κ0 * M.chainEval (l ++ [a, 0]) = M.c * M.chainEval l := by
  have hw : M.κ0 • M.chainWord (l ++ [a, 0]) = M.c • (M.chainWord l * M.Tz a) := by
    rw [chainWord_append, chainWord_cons, chainWord_cons, chainWord_nil, Tz_zero,
      Matrix.mul_one]
    set P := (l.map fun a => M.S * M.Tz a).prod
    have e : P * (M.S * M.Tz a * (M.S * M.S)) = (P * M.S * M.Tz a) * (M.S * M.S) * 1 := by
      simp only [Matrix.mul_assoc, Matrix.mul_one]
    rw [e, smul_sandwich M.S_sq]
    simp only [chainWord, P, Matrix.mul_assoc, Matrix.mul_one]
  have := congrFun (congrFun hw M.vac) M.vac
  simp only [Matrix.smul_apply, smul_eq_mul, mul_Tz_vac] at this
  exact this

/-- **The `0`-framed unknot** (`S² × S¹`): `κ₀ · eval[0] = c`. -/
theorem chainEval_zero : M.κ0 * M.chainEval [0] = M.c := by
  have := congrFun (congrFun M.S_sq M.vac) M.vac
  simp only [Matrix.smul_apply, smul_eq_mul, Matrix.one_apply_eq, mul_one] at this
  rw [chainEval, chainWord_cons, chainWord_nil, Tz_zero, Matrix.mul_one, this]

/-- **Killing property.** `κ₀ Σ_λ S_{vac,λ} S_{λ,μ} = c·δ_{μ,vac}`: an `ω`-coloured (Kirby-colour)
`0`-framed unknot encircling a strand coloured `μ` kills it unless `μ` is the vacuum — the
algebraic form of the handle-slide lemma (Bakalov–Kirillov 2001, §3.1; Turaev 1994, ch. II). -/
theorem killing_property (μ : ι) :
    M.κ0 * ∑ lam, M.S M.vac lam * M.S lam μ = if μ = M.vac then M.c else 0 := by
  have := congrFun (congrFun M.S_sq M.vac) μ
  simp only [Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Matrix.one_apply] at this
  rw [this]
  by_cases h : μ = M.vac
  · subst h; simp
  · simp [h, Ne.symm h]

end ModularSurgeryDatum

/-! ## Non-vacuity: the SU(2)_k / Temperley–Lieb modular data -/

section TL

open QOU.HeckeTemperleyLieb.TLRootOfUnity

variable {R : Type*} [CommRing R]

/-- `ζ⁻¹ − ζ = −(ζ − ζ⁻¹)`. -/
theorem qDelta_inv (ζ : Rˣ) : qDelta ζ⁻¹ = -qDelta ζ := by
  unfold qDelta; rw [inv_inv]; ring

/-- The balanced quantum integers are symmetric under `ζ ↦ ζ⁻¹`. -/
theorem qIntBal_inv {ζ : Rˣ} (hδ : qDelta ζ ∈ nonZeroDivisors R) (n : ℕ) : qIntBal ζ⁻¹ n = qIntBal ζ n := by
  have h1 := qDelta_mul_qInt ζ⁻¹ n
  have h2 := qDelta_mul_qInt ζ n
  rw [qDelta_inv, inv_zpow', inv_zpow', neg_neg] at h1
  apply cancel_regular hδ
  linear_combination -h1 - h2

/-- A matrix whose determinant is not a zero divisor is left-cancellable. -/
theorem mul_left_cancel_of_det_regular {n : Type*} [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (hA : A.det ∈ nonZeroDivisors R) (X Y : Matrix n n R) (h : A * X = A * Y) : X = Y := by
  have h2 : A.det • X = A.det • Y := by
    rw [← Matrix.one_mul X, ← Matrix.one_mul Y, ← Matrix.smul_mul, ← Matrix.smul_mul,
      ← Matrix.adjugate_mul, Matrix.mul_assoc, Matrix.mul_assoc, h]
  ext i j
  have := congrFun (congrFun h2 i) j
  simp only [Matrix.smul_apply, smul_eq_mul] at this
  exact cancel_regular hA this

/-- The normalised twist `θ_j = ω^{(j+1)² − 1}` (so `θ_vac = 1`; `T = ω⁻¹·tMatrix`). -/
def tlTheta (ω : Rˣ) {k : ℕ} (j : Fin (k + 1)) : Rˣ := ω ^ (((j.val : ℤ) + 1) ^ 2 - 1)

theorem tlTheta_diag (ω : Rˣ) (k : ℕ) :
    (diagonal fun j : Fin (k + 1) => ((tlTheta ω j : Rˣ) : R)) =
      ((ω⁻¹ : Rˣ) : R) • tMatrix ω k := by
  unfold tlTheta tMatrix thetaW
  rw [← diagonal_smul]; congr 1; funext j
  simp only [Pi.smul_apply, smul_eq_mul]
  rw [← Units.val_mul, ← zpow_neg_one, ← zpow_add]; congr 2

theorem tlTheta_inv_diag (ω : Rˣ) (k : ℕ) :
    (diagonal fun j : Fin (k + 1) => (((tlTheta ω j)⁻¹ : Rˣ) : R)) =
      (ω : R) • tMatrix ω⁻¹ k := by
  unfold tlTheta tMatrix thetaW
  rw [← diagonal_smul]; congr 1; funext j
  simp only [Pi.smul_apply, smul_eq_mul]
  rw [← zpow_neg, inv_zpow', ← Units.val_mul]
  conv_lhs => rw [show -(((j.val : ℤ) + 1) ^ 2 - 1) = 1 + -(((j.val : ℕ) : ℤ) + 1) ^ 2 by ring]
  rw [zpow_add, zpow_one]; push_cast; ring_nf

theorem smul_mul_pow_three {k : ℕ} (S T : Matrix (Fin (k + 1)) (Fin (k + 1)) R) (u : R) :
    (S * (u • T)) ^ 3 = u ^ 3 • (S * T) ^ 3 := by
  rw [Matrix.mul_smul, smul_pow]

/-- **The SU(2)_k / Temperley–Lieb modular data is a `ModularSurgeryDatum`**, for every level `k`,
over every commutative ring with a regular root of unity `ω` of order `4(k+2)` (`ζ = ω²`; in a domain,
a primitive one):
`S = sMatrix ζ k`, `θ_j = ω^{(j+1)²−1}`, `κ₊ = ζ − ζ⁻¹`, `p₊ = −G(ω)·ω⁻³`,
`κ₋ = ζ⁻¹ − ζ`, `p₋ = −G(ω⁻¹)·ω³`, `κ₀ = (ζ − ζ⁻¹)²`, `c = −2(k+2)`. All relations are
`hkmt`'s theorems; nothing is assumed. -/
noncomputable def tlDatum (ω : Rˣ) (k : ℕ) (hω : MathlibExt.RegularRoot ω (4 * (k + 2))) :
    ModularSurgeryDatum (Fin (k + 1)) R where
  S := sMatrix (ω ^ 2) k
  θ := tlTheta ω
  vac := 0
  θ_vac := by simp [tlTheta]
  κp := qDelta (ω ^ 2)
  pp := -gaussSum ω (2 * (k + 2)) * ((ω⁻¹ : Rˣ) : R) ^ 3
  κm := qDelta ((ω ^ 2)⁻¹)
  pm := -gaussSum ω⁻¹ (2 * (k + 2)) * (ω : R) ^ 3
  κ0 := qDelta (ω ^ 2) ^ 2
  c := -(2 * ((k : R) + 2))
  modular_pos := by
    rw [tlTheta_diag, smul_mul_pow_three, smul_comm, sMatrix_tMatrix_cube k hω, smul_smul,
      mul_comm]
  modular_neg := by
    have hω' : MathlibExt.RegularRoot ω⁻¹ (4 * (k + 2)) := hω.inv
    have hδ := qDelta_regular k (regularRoot_sq k hω)
    have hS : sMatrix (ω⁻¹ ^ 2) k = sMatrix (ω ^ 2) k := by
      ext i j; simp only [sMatrix]; rw [inv_pow, qIntBal_inv hδ]
    have h := sMatrix_tMatrix_cube k hω'
    rw [hS, inv_pow] at h
    rw [tlTheta_inv_diag, smul_mul_pow_three, smul_comm, h, smul_smul, mul_comm]
  S_sq := sMatrix_mul_self k (regularRoot_sq k hω)
  S_cancel := mul_left_cancel_of_det_regular (sMatrix_det_regular k (regularRoot_sq k hω))

/-- A concrete instance over `𝔽₁₇` (`ω = 2`, a primitive `8`-th root, level `k = 0`): the
hypotheses of `ModularSurgeryDatum` are jointly satisfiable. -/
noncomputable def tlDatum_zmod17 : ModularSurgeryDatum (Fin 1) (ZMod 17) :=
  tlDatum two17 0 (IsPrimitiveRoot.regularRoot (by
    rw [← IsPrimitiveRoot.coe_units_iff]; exact two_isPrimitiveRoot_eight_zmod17))

end TL

/-! ## General Kirby invariance: a named hypothesis -/

/-- **Named hypothesis (not an axiom): Kirby-move invariance of the RT sum for arbitrary framed
links.** `Link` is any type of framed-link surgery presentations, `KirbyStep L L'` says `L'` is
obtained from `L` by one Kirby move (`K1` blow-up/down or `K2` handle slide), `F` is the
Kirby-coloured RT evaluation, `bp`, `bm` are the numbers of positive and negative eigenvalues of the
linking matrix, and `pp`, `pm` are the Gauss-sum factors, taken invertible. The field `invariant`
says the normalised sum `F(L)·p₊^{−b₊}·p₋^{−b₋}` does not change under one move.

This is the theorem of Reshetikhin–Turaev 1991 (also Turaev 1994, ch. II). For
framed-unknot chains (lens spaces) the corresponding statements are *proved* above
(`chainWord_blowUp_interior`, `chainEval_blowUp_end`, `chainEval_blowUp_start`,
`chainEval_blowUp_isolated`, `chainWord_slamDunk_interior`, `chainEval_slamDunk_end`); for general
links the handle-slide step needs the RT functor on framed tangles (bean `rttg`) and the encircling
lemma in categorical form, which are not formalised, so it stays this class. That the moves relate
exactly the presentations of homeomorphic 3-manifolds is Kirby's theorem (Kirby 1978; Fenn–Rourke
1979), cited and not used here. -/
class RTKirbyInvariance (Link R : Type*) [CommRing R] where
  /-- One Kirby move. -/
  KirbyStep : Link → Link → Prop
  /-- The Kirby-coloured RT evaluation of the surgery link. -/
  F : Link → R
  /-- Number of positive eigenvalues of the linking matrix. -/
  bp : Link → ℕ
  /-- Number of negative eigenvalues of the linking matrix. -/
  bm : Link → ℕ
  /-- The positive Gauss-sum factor. -/
  pp : Rˣ
  /-- The negative Gauss-sum factor. -/
  pm : Rˣ
  /-- One Kirby move does not change the normalised sum (cleared of inverses). -/
  invariant : ∀ L L', KirbyStep L L' →
    F L' * ((pp ^ bp L : Rˣ) : R) * ((pm ^ bm L : Rˣ) : R) =
      F L * ((pp ^ bp L' : Rˣ) : R) * ((pm ^ bm L' : Rˣ) : R)

namespace RTKirbyInvariance

variable {Link R : Type*} [CommRing R] [H : RTKirbyInvariance Link R]

/-- The normalised RT invariant `τ(L) = F(L)·p₊^{−b₊}·p₋^{−b₋}`. -/
def tau (L : Link) : R :=
  H.F L * (((H.pp ^ H.bp L)⁻¹ : Rˣ) : R) * (((H.pm ^ H.bm L)⁻¹ : Rˣ) : R)

/-- One move preserves `τ`. -/
theorem tau_step {L L' : Link} (h : H.KirbyStep L L') : tau L' = tau (Link := Link) (R := R) L := by
  have e := H.invariant L L' h
  unfold tau
  set a := H.pp ^ H.bp L; set b := H.pm ^ H.bm L
  set a' := H.pp ^ H.bp L'; set b' := H.pm ^ H.bm L'
  have ha : ((a : R)) * ((a⁻¹ : Rˣ) : R) = 1 := Units.mul_inv a
  have hb : ((b : R)) * ((b⁻¹ : Rˣ) : R) = 1 := Units.mul_inv b
  have ha' : ((a' : R)) * ((a'⁻¹ : Rˣ) : R) = 1 := Units.mul_inv a'
  have hb' : ((b' : R)) * ((b'⁻¹ : Rˣ) : R) = 1 := Units.mul_inv b'
  linear_combination (((a⁻¹ : Rˣ) : R) * ((b⁻¹ : Rˣ) : R) * ((a'⁻¹ : Rˣ) : R) *
      ((b'⁻¹ : Rˣ) : R)) * e -
    (H.F L' * ((a'⁻¹ : Rˣ) : R) * ((b'⁻¹ : Rˣ) : R)) * ((b : R) * ((b⁻¹ : Rˣ) : R)) * ha -
    (H.F L' * ((a'⁻¹ : Rˣ) : R) * ((b'⁻¹ : Rˣ) : R)) * hb +
    (H.F L * ((a⁻¹ : Rˣ) : R) * ((b⁻¹ : Rˣ) : R)) * ((b' : R) * ((b'⁻¹ : Rˣ) : R)) * ha' +
    (H.F L * ((a⁻¹ : Rˣ) : R) * ((b⁻¹ : Rˣ) : R)) * hb'

/-- **`τ` is constant on Kirby-equivalence classes** (the equivalence relation generated by the
moves), conditional on the class. -/
theorem tau_eq_of_eqvGen {L L' : Link} (h : Relation.EqvGen H.KirbyStep L L') :
    tau (R := R) L = tau L' := by
  induction h with
  | rel _ _ hs => exact (tau_step hs).symm
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

end RTKirbyInvariance

end QOU.BraidKnot.Kirby
