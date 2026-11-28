/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.q_oper_hecke
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Module.Prod
import Mathlib.Algebra.Module.Submodule.Lattice
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `[CommRing R]` Rank-2 `q`-Opers, `q`-Riccati Subbundle Obstruction, Hecke Spectral Companion, and Categorical Skyscraper Reduction (`cj7c`)

This module advances [`conj:q-oper-hecke`](../../../quantum-observable-universe/q-geometric-langlands/q-oper-hecke.md)
and formalizes both proof routes of `q-oper-hecke-proof.md` (`0 sorry`, `0` custom axioms,
zero `[Field]` / `field_simp` binders, zero `QOU/Transcendental/` or analytic imports) while
strictly preserving `AGENTS.md` §3b-tax (`0` global instances on `q_oper_hecke`):

1. **§1 `[CommRing R]` Rank-2 `q`-Connections, `q`-Opers, Borel Transversality, and `q`-Riccati Criterion:**
   - Lifts `QOU.Mathlib.QOper` (`MathlibExt/QOper.lean`, previously restricted to `[Field K]`)
     to an arbitrary commutative ring `[CommRing R]` with unit shift parameter `q : Rˣ`.
   - Proves **`borel_line_invariant_iff_a21_zero`** and **`not_borel_invariant_of_isUnit_a21`**:
     the standard Borel line $L_{\mathrm{Borel}} = R \cdot e_1$ is preserved by $A(x)$ if and only
     if $a_{21}(x) = 0$; any unit entry $a_{21}(x) \in R^\times$ (in particular oper gauge $a_{21} = 1$)
     strictly breaks Borel invariance.
   - Proves **`oper_gauge_cyclic_decomp`** and **`oper_invariant_submodule_eq_top`**: in oper gauge
     $A(x) = \begin{pmatrix} t(x) & -\Delta(x) \\ 1 & 0 \end{pmatrix}$, $\{e_1, A(x) e_1\}$ spans $R^2$
     over **every** commutative ring $R$, so no proper $R$-submodule containing $e_1$ is $A(x)$-stable.
   - Proves **`oper_system_iff_satisfiesEq`** and **`oper_rank1_subbundle_iff_qRiccati`**
     (**Proof 2** of `q-oper-hecke-proof.md`): a normalized rank-1 section $v(x) = (\mu(x), 1)$
     generates a $q$-connection-invariant line $A(x) v(x) = \lambda(x) v(q x)$ if and only if
     $\lambda(x) = \mu(x)$ and $\mu$ satisfies the **quantum Riccati $q$-difference equation**
     $$\mu(q x)\,\mu(x) - t(x)\,\mu(x) + \Delta(x) = 0.$$

2. **§2 Canonical Hecke Spectral `q`-Oper Companion & `q`-Langlands Bar Duality (`q : Rˣ`):**
   - Constructs `heckeSpectralOper q` with constant trace $t = q - q^{-1}$ and quantum Wronskian
     $\Delta = -1$, whose companion matrix $\begin{pmatrix} q - q^{-1} & 1 \\ 1 & 0 \end{pmatrix}$ has
     characteristic polynomial $(\mu - q)(\mu + q^{-1})$, exact symmetric/antisymmetric Hecke
     eigensections $(q, 1)$ and $(-q^{-1}, 1)$, and `q`-Langlands bar duality
     $t(q^{-1}) = -t(q)$, $\Delta(q^{-1}) = \Delta(q)$.

3. **§3 Categorical Skyscraper-Simplicity Reduction (`Proof 1` of `q-oper-hecke-proof.md`):**
   - Packages the skyscraper-simplicity + $f^*$-Hecke-intertwining hypotheses of categorical $q$-GL
     into `QGLSkyscraperDatum` and derives (`def`, **never** global `instance`) both
     `QOU.QGeometricLanglands.q_oper_hecke` and
     `QOU.QGeometricLanglands.QOperEigensheafEigenvalueCorrespondence`, together with an explicit
     non-vacuity witness separating distinct integer oper traces.

-- Ref: [frenkel2020] Frenkel, Koroteev, Sage & Zeitlin, Adv. Math. 404 (2022) 108464, arXiv:2002.07344
-- Ref: [koroteev-zeitlin2022] Koroteev & Zeitlin, Sel. Math. 29 (2023) 38, arXiv:2108.04184
-- Ref: [aganagic-frenkel-okounkov2018] Aganagic, Frenkel & Okounkov, Trans. Moscow Math. Soc. 79 (2018) 1-83
-/

set_option autoImplicit false

namespace QOU.QGeometricLanglands.QOperCommRing

/-! ## §1 `[CommRing R]` Rank-2 `q`-Connections, `q`-Opers, and `q`-Riccati Criterion -/

section CommRingQOper

variable {R : Type*} [CommRing R]

/-- Multiplicative `q`-shift operator `(σ_q f)(x) = f(q · x)` over any commutative ring `R`. -/
def qShiftRing (q : R) (f : R → R) : R → R := fun x => f (q * x)

@[simp]
theorem qShiftRing_apply (q : R) (f : R → R) (x : R) :
    qShiftRing q f x = f (q * x) := rfl

theorem qShiftRing_add (q : R) (f g : R → R) :
    qShiftRing q (fun x => f x + g x) = fun x => qShiftRing q f x + qShiftRing q g x := by
  ext x; rfl

theorem qShiftRing_mul (q : R) (f g : R → R) :
    qShiftRing q (fun x => f x * g x) = fun x => qShiftRing q f x * qShiftRing q g x := by
  ext x; rfl

theorem qShiftRing_const (q c : R) :
    qShiftRing q (fun _ => c) = fun _ => c := by
  ext x; rfl

theorem qShiftRing_compose (q₁ q₂ : R) (f : R → R) :
    qShiftRing q₁ (qShiftRing q₂ f) = qShiftRing (q₁ * q₂) f := by
  ext x
  unfold qShiftRing
  congr 1
  ring

@[simp]
theorem qShiftRing_one (f : R → R) : qShiftRing (1 : R) f = f := by
  ext x
  simp [qShiftRing]

/-- Invertibility of `qShiftRing` when `q : Rˣ` is a unit in `R` (`0 [Field]`). -/
theorem qShiftRing_unit_left_inv (q : Rˣ) (f : R → R) :
    qShiftRing (↑q⁻¹ : R) (qShiftRing (q : R) f) = f := by
  rw [qShiftRing_compose, Units.inv_mul, qShiftRing_one]

theorem qShiftRing_unit_right_inv (q : Rˣ) (f : R → R) :
    qShiftRing (q : R) (qShiftRing (↑q⁻¹ : R) f) = f := by
  rw [qShiftRing_compose, Units.mul_inv, qShiftRing_one]

/-- A rank-2 `q`-connection matrix family $A(x) = \begin{pmatrix} a_{11}(x) & a_{12}(x) \\ a_{21}(x) & a_{22}(x) \end{pmatrix}$
over an arbitrary commutative ring `R`. -/
structure QConnection2Ring (R : Type*) [CommRing R] where
  a₁₁ : R → R
  a₁₂ : R → R
  a₂₁ : R → R
  a₂₂ : R → R

namespace QConnection2Ring

/-- Action of $A(x)$ on a column vector $(v_1, v_2) \in R \times R$. -/
def applyVec (A : QConnection2Ring R) (x : R) (v : R × R) : R × R :=
  (A.a₁₁ x * v.1 + A.a₁₂ x * v.2, A.a₂₁ x * v.1 + A.a₂₂ x * v.2)

/-- Determinant $\det A(x) = a_{11}(x) a_{22}(x) - a_{12}(x) a_{21}(x)$. -/
def det (A : QConnection2Ring R) (x : R) : R :=
  A.a₁₁ x * A.a₂₂ x - A.a₁₂ x * A.a₂₁ x

/-- Trace $\mathrm{tr}\,A(x) = a_{11}(x) + a_{22}(x)$. -/
def trace (A : QConnection2Ring R) (x : R) : R :=
  A.a₁₁ x + A.a₂₂ x

/-- `GL₂(R)` invertibility of $A(x)$ over `[CommRing R]`: determinant is a unit `IsUnit (A.det x)`. -/
def IsInvertibleAt (A : QConnection2Ring R) (x : R) : Prop :=
  IsUnit (A.det x)

/-- Membership in the standard Borel flag line $L_{\mathrm{Borel}} = R \cdot (1, 0) \subseteq R^2$. -/
def InBorelLine (v : R × R) : Prop := v.2 = 0

/-- **Borel-Line Invariance Criterion (`[CommRing R]`):**
$A(x)$ maps every vector $(r, 0)$ of the standard Borel line $L_{\mathrm{Borel}}$ back into
$L_{\mathrm{Borel}}$ if and only if the lower-left entry vanishes: $a_{21}(x) = 0$. -/
theorem borel_line_invariant_iff_a21_zero (A : QConnection2Ring R) (x : R) :
    (∀ r : R, InBorelLine (A.applyVec x (r, 0))) ↔ A.a₂₁ x = 0 := by
  constructor
  · intro h
    have h1 := h 1
    unfold InBorelLine applyVec at h1
    simpa using h1
  · intro ha r
    unfold InBorelLine applyVec
    simp [ha]

/-- **Strict Borel Transversality from Unit `a₂₁`:**
Over any nontrivial commutative ring `R`, if `IsUnit (A.a₂₁ x)` (the $q$-oper transversality
condition $\nabla_q(\mathcal{L}_1) \not\subseteq \mathcal{L}_1$), then $e_1 = (1, 0)$ is mapped
strictly outside $L_{\mathrm{Borel}}$. -/
theorem not_borel_invariant_of_isUnit_a21 [Nontrivial R] (A : QConnection2Ring R) (x : R)
    (hu : IsUnit (A.a₂₁ x)) :
    ¬ InBorelLine (A.applyVec x (1, 0)) := by
  intro hb
  unfold InBorelLine applyVec at hb
  simp only [mul_one, mul_zero, add_zero] at hb
  exact hu.ne_zero hb

end QConnection2Ring

/-- A rank-2 **`q`-oper** in canonical oper gauge over `[CommRing R]`, parameterized by its
trace $t(x)$ and quantum Wronskian $\Delta(x)$:
$$A(x) = \begin{pmatrix} t(x) & -\Delta(x) \\ 1 & 0 \end{pmatrix}.$$ -/
structure QOper2Ring (R : Type*) [CommRing R] where
  /-- Oper trace $t(x)$. -/
  t : R → R
  /-- Quantum Wronskian $\Delta(x) = \det A(x)$. -/
  Δ : R → R

namespace QOper2Ring

/-- Underlying rank-2 `q`-connection in oper gauge. -/
def toConnection (op : QOper2Ring R) : QConnection2Ring R where
  a₁₁ := op.t
  a₁₂ := fun x => -op.Δ x
  a₂₁ := fun _ => 1
  a₂₂ := fun _ => 0

@[simp]
theorem toConnection_det (op : QOper2Ring R) (x : R) :
    op.toConnection.det x = op.Δ x := by
  unfold toConnection QConnection2Ring.det
  ring

@[simp]
theorem toConnection_trace (op : QOper2Ring R) (x : R) :
    op.toConnection.trace x = op.t x := by
  unfold toConnection QConnection2Ring.trace
  ring

/-- `GL₂(R)` invertibility of an oper-gauge `q`-connection is equivalent to `IsUnit (op.Δ x)`. -/
theorem isInvertibleAt_iff_isUnit_wronskian (op : QOper2Ring R) (x : R) :
    op.toConnection.IsInvertibleAt x ↔ IsUnit (op.Δ x) := by
  unfold QConnection2Ring.IsInvertibleAt
  rw [toConnection_det]

/-- Every rank-2 `q`-oper over a nontrivial ring strictly violates Borel invariance at every `x`. -/
theorem not_borel_invariant [Nontrivial R] (op : QOper2Ring R) (x : R) :
    ¬ QConnection2Ring.InBorelLine (op.toConnection.applyVec x (1, 0)) :=
  QConnection2Ring.not_borel_invariant_of_isUnit_a21 op.toConnection x isUnit_one

/-- **Oper-Gauge Cyclic Basis Decomposition (`[CommRing R]`):**
For every point `x : R` and every vector `v = (u, w) ∈ R × R`,
$$v = (u - w \cdot t(x)) \cdot e_1 + w \cdot (A(x) e_1),$$
so $e_1 = (1, 0)$ is a cyclic generator of $R^2$ under one application of $A(x)$. -/
theorem oper_gauge_cyclic_decomp (op : QOper2Ring R) (x : R) (v : R × R) :
    v = (v.1 - v.2 * op.t x) • ((1 : R), (0 : R)) +
        v.2 • op.toConnection.applyVec x (1, 0) := by
  ext <;> simp [QConnection2Ring.applyVec, toConnection]

/-- **No Proper `A(x)`-Stable Submodule Contains the Borel Line (`[CommRing R]`):**
Any $R$-submodule $M \subseteq R \times R$ containing $e_1 = (1, 0)$ and stable under $A(x)$
equals the entire rank-2 module $\top = R \times R$. -/
theorem oper_invariant_submodule_eq_top (op : QOper2Ring R) (x : R)
    (M : Submodule R (R × R))
    (he1 : ((1 : R), (0 : R)) ∈ M)
    (hinv : ∀ v ∈ M, op.toConnection.applyVec x v ∈ M) :
    M = ⊤ := by
  rw [eq_top_iff]
  intro v _
  rw [oper_gauge_cyclic_decomp op x v]
  exact M.add_mem (M.smul_mem _ he1) (M.smul_mem _ (hinv _ he1))

/-- Scalar second-order `q`-oper difference equation over `[CommRing R]`:
$$y(q^2 x) - t(x) y(q x) + \Delta(x) y(x) = 0.$$ -/
def satisfiesEq (op : QOper2Ring R) (q : R) (y : R → R) : Prop :=
  ∀ x : R, y (q * (q * x)) - op.t x * y (q * x) + op.Δ x * y x = 0

/-- **First-Order Oper System ↔ Second-Order Scalar `q`-Difference Equation (`[CommRing R]`):**
$(y_1(q x), y_2(q x)) = A(x)(y_1(x), y_2(x))$ holds for all $x$ if and only if
$y_1(x) = y_2(q x)$ and $y_2$ solves `op.satisfiesEq q y₂`. -/
theorem oper_system_iff_satisfiesEq (op : QOper2Ring R) (q : R) (y₁ y₂ : R → R) :
    (∀ x : R, (y₁ (q * x), y₂ (q * x)) = op.toConnection.applyVec x (y₁ x, y₂ x)) ↔
      (∀ x : R, y₂ (q * x) = y₁ x) ∧ op.satisfiesEq q y₂ := by
  constructor
  · intro hsys
    have hy1 : ∀ x : R, y₂ (q * x) = y₁ x := by
      intro x
      have h2 := congrArg Prod.snd (hsys x)
      simpa [QConnection2Ring.applyVec, toConnection] using h2
    refine ⟨hy1, fun x => ?_⟩
    have h1 := congrArg Prod.fst (hsys x)
    simp only [QConnection2Ring.applyVec, toConnection] at h1
    rw [← hy1 (q * x), ← hy1 x] at h1
    linear_combination h1
  · rintro ⟨hy1, heq⟩ x
    ext
    · simp only [QConnection2Ring.applyVec, toConnection]
      have hx := heq x
      rw [← hy1 (q * x), ← hy1 x]
      linear_combination hx
    · simp only [QConnection2Ring.applyVec, toConnection, one_mul, zero_mul, add_zero]
      exact hy1 x

/-- The **quantum Riccati `q`-difference equation** associated to a rank-2 `q`-oper `op`:
$$\mu(q x)\,\mu(x) - t(x)\,\mu(x) + \Delta(x) = 0.$$ -/
def satisfiesQRiccati (op : QOper2Ring R) (q : R) (μ : R → R) : Prop :=
  ∀ x : R, μ (q * x) * μ x - op.t x * μ x + op.Δ x = 0

/-- **Rank-1 `q`-Subbundle ↔ Quantum Riccati Equation (`Proof 2` of `q-oper-hecke-proof.md`):**
Over any commutative ring `R`, a normalized rank-1 section $v(x) = (\mu(x), 1)$ spans a
`q`-connection-invariant line $A(x) v(x) = \lambda(x) v(q x)$ if and only if the line multiplier
is $\lambda(x) = \mu(x)$ and $\mu$ satisfies the quantum Riccati equation `op.satisfiesQRiccati q μ`. -/
theorem oper_rank1_subbundle_iff_qRiccati (op : QOper2Ring R) (q : R) (μ lam : R → R) :
    (∀ x : R, op.toConnection.applyVec x (μ x, 1) = (lam x * μ (q * x), lam x * 1)) ↔
      (∀ x : R, lam x = μ x) ∧ op.satisfiesQRiccati q μ := by
  constructor
  · intro hinv
    have hlam : ∀ x : R, lam x = μ x := by
      intro x
      have h2 := congrArg Prod.snd (hinv x)
      simp only [QConnection2Ring.applyVec, toConnection, one_mul, mul_one, add_zero] at h2
      exact h2.symm
    refine ⟨hlam, fun x => ?_⟩
    have h1 := congrArg Prod.fst (hinv x)
    simp only [QConnection2Ring.applyVec, toConnection, mul_one] at h1
    rw [hlam x] at h1
    linear_combination -h1
  · rintro ⟨hlam, hric⟩ x
    ext
    · simp only [QConnection2Ring.applyVec, toConnection, mul_one]
      rw [hlam x]
      linear_combination -(hric x)
    · simp only [QConnection2Ring.applyVec, toConnection, one_mul, mul_one, add_zero]
      rw [hlam x]

/-- **Generic Rank-2 Irreducibility Obstruction (`Proof 2` Corollary):**
Whenever `op` admits no global solution to `op.satisfiesQRiccati q`, no normalized rank-1
section $x \mapsto (\mu(x), 1)$ is preserved up to scale by the `q`-oper connection. -/
theorem no_rank1_oper_subbundle_of_no_qRiccati (op : QOper2Ring R) (q : R)
    (hno : ∀ μ : R → R, ¬ op.satisfiesQRiccati q μ) (μ lam : R → R) :
    ¬ (∀ x : R, op.toConnection.applyVec x (μ x, 1) = (lam x * μ (q * x), lam x * 1)) := by
  intro hinv
  exact hno μ ((oper_rank1_subbundle_iff_qRiccati op q μ lam).mp hinv).2

end QOper2Ring

end CommRingQOper

/-! ## §2 Canonical Hecke Spectral `q`-Oper Companion & `q`-Langlands Bar Duality -/

section HeckeSpectralOper

variable {R : Type*} [CommRing R]

/-- The **canonical Hecke spectral `q`-oper** over `[CommRing R]` for a unit `q : Rˣ`:
constant trace $t = q - q^{-1}$ and constant quantum Wronskian $\Delta = -1$, representing
the Hecke quadratic relation $(T - q)(T + q^{-1}) = T^2 - (q - q^{-1}) T - 1 = 0$ in oper gauge. -/
def heckeSpectralOper (q : Rˣ) : QOper2Ring R where
  t := fun _ => (q : R) - ↑q⁻¹
  Δ := fun _ => -1

/-- Quantum Wronskian of `heckeSpectralOper q` is `-1`, hence a unit in `R` (`GL₂(R)` connection). -/
theorem heckeSpectralOper_isInvertibleAt (q : Rˣ) (x : R) :
    (heckeSpectralOper q).toConnection.IsInvertibleAt x := by
  rw [QOper2Ring.isInvertibleAt_iff_isUnit_wronskian]
  exact isUnit_one.neg

/-- **Characteristic Polynomial Factorization (`[CommRing R]`):**
$\mu^2 - (q - q^{-1})\mu - 1 = (\mu - q)(\mu + q^{-1})$, matching the symmetric ($+q$) and
antisymmetric ($-q^{-1}$) eigenvalues of the Iwahori–Hecke generator. -/
theorem heckeSpectralOper_charPoly_factor (q : Rˣ) (μ : R) :
    μ ^ 2 - ((q : R) - ↑q⁻¹) * μ - 1 = (μ - (q : R)) * (μ + ↑q⁻¹) := by
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination hq

/-- Symmetric Hecke eigenline $v_+(x) = (q, 1)$ satisfies `satisfiesQRiccati` with eigenvalue `q`. -/
theorem heckeSpectralOper_sym_qRiccati (q : Rˣ) (qShiftParam : R) :
    (heckeSpectralOper q).satisfiesQRiccati qShiftParam (fun _ => (q : R)) := by
  intro _
  simp only [heckeSpectralOper]
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination hq

/-- Antisymmetric Hecke eigenline $v_-(x) = (-q^{-1}, 1)$ satisfies `satisfiesQRiccati` with eigenvalue `-q⁻¹`. -/
theorem heckeSpectralOper_anti_qRiccati (q : Rˣ) (qShiftParam : R) :
    (heckeSpectralOper q).satisfiesQRiccati qShiftParam (fun _ => -(↑q⁻¹ : R)) := by
  intro _
  simp only [heckeSpectralOper]
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination hq

/-- **`q`-Langlands Bar Duality on `heckeSpectralOper`:**
Inverting the quantum parameter $q \mapsto q^{-1}$ negates the oper trace $t(q^{-1}) = -t(q)$
and preserves the quantum Wronskian $\Delta(q^{-1}) = \Delta(q) = -1$. -/
theorem heckeSpectralOper_bar_duality (q : Rˣ) (x : R) :
    (heckeSpectralOper q⁻¹).t x = -(heckeSpectralOper q).t x ∧
      (heckeSpectralOper q⁻¹).Δ x = (heckeSpectralOper q).Δ x := by
  unfold heckeSpectralOper
  refine ⟨?_, rfl⟩
  simp only [inv_inv]
  ring

end HeckeSpectralOper

/-! ## §3 Categorical Skyscraper-Simplicity Reduction (`Proof 1` of `q-oper-hecke-proof.md`) -/

section CategoricalSkyscraperReduction

/-- Categorical datum packaging **Proof 1** of `q-oper-hecke-proof.md`:
1. $q$-opers embed as points of $\mathrm{LocSys}_{\check G_q}(X)$ (`operEmbed`);
2. Point-supported skyscraper sheaves $\delta_\sigma$ on $\mathrm{LocSys}_{\check G_q}(X)$ are
   simple objects (`skyscraper_simple`);
3. The inverse categorical $q$-Geometric Langlands functor $\mathbb{L}_q^{-1}$ preserves simple
   objects (`langlandsInv_preserves_simple`) and intertwines $f^*$-multiplication at $\sigma$
   with the $q$-Hecke eigenvalue at every place $p$ (`langlandsInv_intertwines_hecke`).

Kept as an explicit parameter structure (`0` global instances) in accordance with `AGENTS.md` §3b-tax. -/
structure QGLSkyscraperDatum where
  QOper : Type
  LocSys : Type
  SpectralSheaf : Type
  Eigensheaf : Type
  operEmbed : QOper → LocSys
  skyscraper : LocSys → SpectralSheaf
  IsSimpleSpectral : SpectralSheaf → Prop
  skyscraper_simple : ∀ σ : LocSys, IsSimpleSpectral (skyscraper σ)
  langlandsInv : SpectralSheaf → Eigensheaf
  IsIrreducible : Eigensheaf → Prop
  langlandsInv_preserves_simple :
    ∀ F : SpectralSheaf, IsSimpleSpectral F → IsIrreducible (langlandsInv F)
  operEigenvalue : QOper → ℕ → ℤ
  spectralEigenvalue : SpectralSheaf → ℕ → ℤ
  sheafEigenvalue : Eigensheaf → ℕ → ℤ
  skyscraper_eigenvalue :
    ∀ (op : QOper) (p : ℕ), spectralEigenvalue (skyscraper (operEmbed op)) p = operEigenvalue op p
  langlandsInv_intertwines_hecke :
    ∀ (F : SpectralSheaf) (p : ℕ), sheafEigenvalue (langlandsInv F) p = spectralEigenvalue F p

namespace QGLSkyscraperDatum

/-- The composite assignment $\nabla_q \mapsto \mathcal{M}_{\nabla_q} = \mathbb{L}_q^{-1}(\delta_{\nabla_q})$. -/
def toEigensheaf (D : QGLSkyscraperDatum) (op : D.QOper) : D.Eigensheaf :=
  D.langlandsInv (D.skyscraper (D.operEmbed op))

/-- **Proof 1 Discharge of `q_oper_hecke` from Categorical `q`-GL (`def`, never `instance`):**
Simplicity of the skyscraper sheaf $\delta_{\nabla_q}$ together with simplicity preservation under
$\mathbb{L}_q^{-1}$ implies irreducibility of $\mathcal{M}_{\nabla_q}$ for every $q$-oper. -/
def toQOperHecke (D : QGLSkyscraperDatum) : QOU.QGeometricLanglands.q_oper_hecke where
  QOper := D.QOper
  Eigensheaf := D.Eigensheaf
  toEigensheaf := D.toEigensheaf
  IsIrreducible := D.IsIrreducible
  oper_irreducible op :=
    D.langlandsInv_preserves_simple _ (D.skyscraper_simple (D.operEmbed op))

/-- **Proof 1 Discharge of `QOperEigensheafEigenvalueCorrespondence` (`def`, never `instance`):**
Combines irreducibility of $\mathcal{M}_{\nabla_q}$ with place-by-place Hecke eigenvalue matching. -/
theorem toEigenvalueCorrespondence (D : QGLSkyscraperDatum) :
    QOU.QGeometricLanglands.QOperEigensheafEigenvalueCorrespondence
      D.QOper D.Eigensheaf D.toEigensheaf D.IsIrreducible
      D.operEigenvalue D.sheafEigenvalue where
  oper_irreducible op :=
    D.langlandsInv_preserves_simple _ (D.skyscraper_simple (D.operEmbed op))
  eigenvalue_match op p := by
    unfold toEigensheaf
    rw [D.langlandsInv_intertwines_hecke, D.skyscraper_eigenvalue]

end QGLSkyscraperDatum

/-- Concrete, non-trivial rank-2 integer-trace model of `QGLSkyscraperDatum` (`List ℤ` support model:
singletons `[c]` are simple/irreducible, empty and multi-point lists are reducible!).
Certifies that `QGLSkyscraperDatum`, `q_oper_hecke`, and `QOperEigensheafEigenvalueCorrespondence`
have genuine non-vacuous witnesses with both reducible and irreducible objects present (`0` global instances). -/
def concreteIntTraceSkyscraperDatum : QGLSkyscraperDatum where
  QOper := ℤ
  LocSys := ℤ
  SpectralSheaf := List ℤ
  Eigensheaf := List ℤ
  operEmbed := id
  skyscraper σ := [σ]
  IsSimpleSpectral L := L.length = 1
  skyscraper_simple _ := rfl
  langlandsInv := id
  IsIrreducible L := L.length = 1
  langlandsInv_preserves_simple _ h := h
  operEigenvalue c p := c * (p : ℤ)
  spectralEigenvalue L p := L.headD 0 * (p : ℤ)
  sheafEigenvalue L p := L.headD 0 * (p : ℤ)
  skyscraper_eigenvalue _ _ := rfl
  langlandsInv_intertwines_hecke _ _ := rfl

/-- Non-degeneracy check: `concreteIntTraceSkyscraperDatum.IsIrreducible` is NOT identically `True`
(reducible two-point direct sums `[c₁, c₂]` fail irreducibility). -/
theorem concreteIntTrace_reducible_not_irreducible (c₁ c₂ : ℤ) :
    ¬ concreteIntTraceSkyscraperDatum.IsIrreducible [c₁, c₂] := by
  intro h
  change (2 : ℕ) = 1 at h
  omega

/-- Distinct integer oper traces produce distinct irreducible eigensheaves via
`QOperEigensheafEigenvalueCorrespondence.toEigensheaf_ne_of_operEigenvalue_ne`. -/
theorem concreteIntTrace_separates_distinct_opers {c₁ c₂ : ℤ} (hne : c₁ ≠ c₂) :
    concreteIntTraceSkyscraperDatum.toEigensheaf c₁ ≠
      concreteIntTraceSkyscraperDatum.toEigensheaf c₂ := by
  letI := concreteIntTraceSkyscraperDatum.toEigenvalueCorrespondence
  apply QOU.QGeometricLanglands.QOperEigensheafEigenvalueCorrespondence.toEigensheaf_ne_of_operEigenvalue_ne
    (h := this) (p := 1)
  change c₁ * (1 : ℤ) ≠ c₂ * (1 : ℤ)
  omega

end CategoricalSkyscraperReduction

end QOU.QGeometricLanglands.QOperCommRing
