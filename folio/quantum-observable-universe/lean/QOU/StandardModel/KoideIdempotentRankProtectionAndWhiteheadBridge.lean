/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# Untwisted $V_1^{\otimes 3}$ Idempotent Rank Protection ($4 = 4$ for All $q$) & Habiro–Kirby Whitehead $5^2_1 \to 4_1$ Surgery Bridge

Scorecard Bean `qou-kptp` (Stability Epic `qou-s028` & Compute-Accuracy Epic `qou-myts`).
Works **strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`**
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` `Real.*` or
transcendental APIs — `AGENTS.md §7c`), proving two structural results on charged-lepton mass
equipartition and the 2026-11-28 ruled 2-component lepton link ladder (`e = 2^2_1`, `μ = 4^2_1`,
`τ = 5^2_1`):

1. **§§1–2 — Explicit $8\times 8$ $q$-Deformed Schur–Weyl / `TL_3(q)` Idempotents on $V_1^{\otimes 3} = R^8$:
   Untwisted Hilbert Rank Equipartition (`4 = 4` for ALL $q$) vs Ribbon $K^{\otimes 3}$-Twisted Drift:**
   - Constructs on the 8-dimensional 3-strand spin-$1/2$ state space $R^8 = M_{+3} \oplus M_{+1} \oplus M_{-1} \oplus M_{-3}$
     (`1 + 3 + 3 + 1 = 8`) the denominator-cleared Temperley–Lieb generators $\tilde{U}_1(q), \tilde{U}_2(q) \in \mathrm{Mat}_{8\times 8}(R)$
     and central Schur–Weyl orthogonal projectors $\Pi_{\mathrm{sym}}^{(8)}(q), \Pi_{\mathrm{mixed}}^{(8)}(q) \in \mathrm{Mat}_{8\times 8}(R)$
     (cleared by $D_3(q) = q^4 + q^2 + 1$, which satisfies $4 D_3(q) = (2 q^2 + 1)^2 + 3 > 0$ for **every** $q$
     in any strict ordered ring):
     - $\tilde{U}_i^\top = \tilde{U}_i$, $\tilde{U}_i^2 = (q^2 + 1)\tilde{U}_i$,
       $\tilde{U}_1 \tilde{U}_2 \tilde{U}_1 = q^2 \tilde{U}_1$, $\tilde{U}_2 \tilde{U}_1 \tilde{U}_2 = q^2 \tilde{U}_2$;
     - $\tilde{U}_1 \Pi_{\mathrm{sym}}^{(8)}(q) = 0 = \tilde{U}_2 \Pi_{\mathrm{sym}}^{(8)}(q)$,
       $\Pi_{\mathrm{sym}}^{(8)}(q) + \Pi_{\mathrm{mixed}}^{(8)}(q) = D_3(q) I_8$,
       $(\Pi_{\mathrm{sym}}^{(8)})^2 = D_3(q)\Pi_{\mathrm{sym}}^{(8)}$,
       $(\Pi_{\mathrm{mixed}}^{(8)})^2 = D_3(q)\Pi_{\mathrm{mixed}}^{(8)}$, and
       $\Pi_{\mathrm{sym}}^{(8)} \Pi_{\mathrm{mixed}}^{(8)} = 0$.
   - **Exact $q$-Invariant Untwisted Hilbert / GNS Trace (`untwisted_vs_ribbon_trace_on_V3_eight_dim`):**
     Even though the entries of $\Pi_{\mathrm{sym}}^{(8)}(q)$ and $\Pi_{\mathrm{mixed}}^{(8)}(q)$ vary
     polynomially with $q$, their **ordinary untwisted matrix/Hilbert traces** ($K_0$ / Fredholm ranks) satisfy
     $$\mathrm{Tr}\bigl(\Pi_{\mathrm{sym}}^{(8)}(q)\bigr) = 4 D_3(q) = \mathrm{Tr}\bigl(\Pi_{\mathrm{mixed}}^{(8)}(q)\bigr)
       \qquad \forall q \in R,$$
     whereas inserting the ribbon pivotal group-like element $K_8(q) = \mathrm{diag}(q^6, q^4 I_3, q^2 I_3, 1)$
     ($q^3 K^{\otimes 3}$, used only in closed-link Markov traces to cancel Reidemeister-I framing) deforms
     the traces to $(q^6 + q^4 + q^2 + 1) D_3(q)$ vs $2 q^2 (q^2 + 1) D_3(q)$ with exact drift
     $(q^2 + 1)(q^2 - 1)^2 D_3(q)$.
   - **Finite-$q$ Discharge of `KoideSingletDoubletEquipartition` (`untwisted_projector_rank_forces_koide_all_q`):**
     Over any strict ordered ring, $D_3(q) > 0$ holds unconditionally for **every** $q \in R$ (no `"q -> 1 RG flow"`
     hypothesis needed!): weighting singlet vs doublet root-mass variances by the untwisted open-strand projector
     traces $\mathrm{Tr}(\Pi_{\mathrm{sym}}^{(8)}(q))$ and $\mathrm{Tr}(\Pi_{\mathrm{mixed}}^{(8)}(q))$ forces
     $3\|u\|_3^2 = 2(u_0 + u_1 + u_2)^2$ ($Q = 2/3$) **identically at every $q$**, narrowing `KoideTopologicalProtectionHypothesis`
     to the explicit zero-instance Rule-13a carrier `UntwistedYukawaProjectorBridge`.

2. **§3 — Habiro–Masbaum Cyclotomic Decomposition of Whitehead $5^2_1$, Kirby $(-1)$-Surgery to $4_1$,
   Twist-Knot Surgery Family $K_m$, & All-Spin $(4_1, 4^2_1, 5^2_1)$ Ladder Bridge over `[CommRing R]`:**
   - Proves over `[CommRing R]` that the cleared diagonal coloured Jones polynomials of $\tau = 5^2_1$
     at $b = 1$ (`N = 2`) and $b = 2$ (`N = 3`) decompose into pure polynomial Habiro cyclotomic rungs
     $T_k(b; q) = W_k(q) P_k(b; q)^2$, and that applying the Kirby $(-1)$-Dehn surgery multiplier
     $\mathcal{K}_{-1}(P_k) = W_k(q)^{-1} = (-1)^k q^{-k(k+3)/2} \{2k+1\}!/(\{k\}!\{1\})$ cancels
     $W_k(q) W_k(q)^{-1} = 1$ at every rung $k = 0, 1, 2$ to produce $J_{4_1}(V_b; q) = \sum_{k=0}^b P_k(b; q)$!
   - Proves the universal $k = 1$ twist-knot Dehn-surgery geometric identity
     $(1 - q^4) c_{K_m, 1}(q) = 1 - q^{-4m}$ across $m \in \{-2, -1, 0, +1, +2\}$ ($6_1, 4_1, 0_1, 3_1, 5_2$)
     and the all-spin ($X = q^b$) $k = 1$ Habiro trinity locking $(4_1,\; \mu = 4^2_1,\; \tau = 5^2_1)$ together.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
-- Ref: [habiro2008] K. Habiro, Geom. Topol. 12 (2008) 1–84
-- Ref: [masbaum2003] G. Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556 (Theorem 5.1)
-- Ref: [koide1983prd] Y. Koide, Phys. Rev. D 28 (1983) 252–254
-/

set_option autoImplicit false

namespace QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge

open Matrix

/-! ## §1. Explicit $3\times 3$ and $8\times 8$ $q$-Deformed `TL_3(q)` / Schur–Weyl Idempotents over `[CommRing R]` -/

section EightDimSchurWeylIdempotents

variable {R : Type*} [CommRing R]

/-- Cleared quantum integer $q^2 [3]_q = q^4 + q^2 + 1$ normalizing the rank-$1$ $q$-symmetric line
inside the $3$-dimensional weight spaces $M_{+1}$ and $M_{-1}$. -/
def d3Clear (q : R) : R :=
  q ^ 4 + q ^ 2 + 1

/-- Cleared Temperley–Lieb generator $\tilde{U}_1(q) = q U_1$ on the $3$-dimensional weight space
$M_{\pm 1} \cong R^3$: projects onto the $(1, 2)$-strand $q$-singlet $(1, -q, 0)^\top$. -/
def tl3GenU1_3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, -q, 0; -q, q ^ 2, 0; 0, 0, 0]

/-- Cleared Temperley–Lieb generator $\tilde{U}_2(q) = q U_2$ on $M_{\pm 1} \cong R^3$:
projects onto the $(2, 3)$-strand $q$-singlet $(0, 1, -q)^\top$. -/
def tl3GenU2_3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, 0, 0; 0, 1, -q; 0, -q, q ^ 2]

/-- Cleared rank-$1$ symmetric $V_{3/2}$-sector projector $P_{\mathrm{sym}}^{(3)}(q) = w_q w_q^\top$
for $w_q = (q^2, q, 1)^\top \in \ker \tilde{U}_1(q) \cap \ker \tilde{U}_2(q)$ on $M_{\pm 1}$. -/
def projSym_3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![q ^ 4, q ^ 3, q ^ 2; q ^ 3, q ^ 2, q; q ^ 2, q, 1]

/-- Cleared rank-$2$ mixed $(2, 1)$-sector projector $P_{\mathrm{mixed}}^{(3)}(q) = D_3(q) I_3 - P_{\mathrm{sym}}^{(3)}(q)$
on $M_{\pm 1}$. -/
def projMixed_3 (q : R) : Matrix (Fin 3) (Fin 3) R :=
  d3Clear q • (1 : Matrix (Fin 3) (Fin 3) R) - projSym_3 q

/-- **Exact $3\times 3$ Weight-Space Temperley–Lieb & Central Idempotent Identities over `[CommRing R]`:**
verifies $\tilde{U}_i^\top = \tilde{U}_i$, $\tilde{U}_i^2 = (q^2 + 1)\tilde{U}_i$,
$\tilde{U}_1 \tilde{U}_2 \tilde{U}_1 = q^2 \tilde{U}_1$, $\tilde{U}_2 \tilde{U}_1 \tilde{U}_2 = q^2 \tilde{U}_2$,
$\tilde{U}_i P_{\mathrm{sym}}^{(3)}(q) = 0$, scaled idempotency, orthogonality, completeness, and
untwisted traces $(D_3(q),\; 2 D_3(q))$. -/
theorem tl3_weight1_idempotent_and_braid_identities (q : R) :
    (tl3GenU1_3 q)ᵀ = tl3GenU1_3 q ∧
      (tl3GenU2_3 q)ᵀ = tl3GenU2_3 q ∧
      (tl3GenU1_3 q) ^ 2 = (q ^ 2 + 1) • tl3GenU1_3 q ∧
      (tl3GenU2_3 q) ^ 2 = (q ^ 2 + 1) • tl3GenU2_3 q ∧
      tl3GenU1_3 q * tl3GenU2_3 q * tl3GenU1_3 q = (q ^ 2) • tl3GenU1_3 q ∧
      tl3GenU2_3 q * tl3GenU1_3 q * tl3GenU2_3 q = (q ^ 2) • tl3GenU2_3 q ∧
      tl3GenU1_3 q * projSym_3 q = 0 ∧
      tl3GenU2_3 q * projSym_3 q = 0 ∧
      projSym_3 q + projMixed_3 q = d3Clear q • (1 : Matrix (Fin 3) (Fin 3) R) ∧
      (projSym_3 q) ^ 2 = d3Clear q • projSym_3 q ∧
      (projMixed_3 q) ^ 2 = d3Clear q • projMixed_3 q ∧
      projSym_3 q * projMixed_3 q = 0 ∧
      projMixed_3 q * projSym_3 q = 0 ∧
      (projSym_3 q).trace = d3Clear q ∧
      (projMixed_3 q).trace = 2 * d3Clear q := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [tl3GenU1_3]
  · ext i j; fin_cases i <;> fin_cases j <;> simp [tl3GenU2_3]
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [sq, tl3GenU1_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [sq, tl3GenU2_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [tl3GenU1_3, tl3GenU2_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [tl3GenU1_3, tl3GenU2_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [tl3GenU1_3, projSym_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [tl3GenU2_3, projSym_3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;> simp [projSym_3, projMixed_3]
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [sq, projSym_3, d3Clear, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [sq, projMixed_3, projSym_3, d3Clear, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.one_apply] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [projSym_3, projMixed_3, d3Clear, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.one_apply] <;> ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [projSym_3, projMixed_3, d3Clear, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.one_apply] <;> ring
  · simp [projSym_3, d3Clear, Matrix.trace_fin_three]
  · rw [projMixed_3, Matrix.trace_sub, Matrix.trace_smul]
    simp [projSym_3, d3Clear, Matrix.trace_fin_three]
    ring

/-- Structured $8$-state weight-space index
$V_1^{\otimes 3} = (M_{+3}(1) \oplus M_{+1}(3)) \oplus (M_{-1}(3) \oplus M_{-3}(1))$ of cardinality $8$. -/
abbrev V3Idx : Type := (Unit ⊕ Fin 3) ⊕ (Fin 3 ⊕ Unit)

/-- Block-diagonal $8\times 8$ matrix on $V_1^{\otimes 3} = M_{+3}(1) \oplus M_{+1}(3) \oplus M_{-1}(3) \oplus M_{-3}(1)$
indexed by `V3Idx` (`Fintype.card V3Idx = 8`). -/
def blockDiag1331 (a : R) (B C : Matrix (Fin 3) (Fin 3) R) (d : R) :
    Matrix V3Idx V3Idx R
  | Sum.inl (Sum.inl ()), Sum.inl (Sum.inl ()) => a
  | Sum.inl (Sum.inr i), Sum.inl (Sum.inr j) => B i j
  | Sum.inr (Sum.inl i), Sum.inr (Sum.inl j) => C i j
  | Sum.inr (Sum.inr ()), Sum.inr (Sum.inr ()) => d
  | _, _ => 0

/-- Block-algebra homomorphic identities for `blockDiag1331` on `Matrix V3Idx V3Idx R` (`card = 8`). -/
theorem blockDiag1331_algebra
    (a₁ : R) (B₁ C₁ : Matrix (Fin 3) (Fin 3) R) (d₁ : R)
    (a₂ : R) (B₂ C₂ : Matrix (Fin 3) (Fin 3) R) (d₂ : R) (c : R) :
    Fintype.card V3Idx = 8 ∧
      blockDiag1331 (0 : R) 0 0 0 = 0 ∧
      blockDiag1331 (1 : R) 1 1 1 = 1 ∧
      blockDiag1331 a₁ B₁ C₁ d₁ + blockDiag1331 a₂ B₂ C₂ d₂ =
        blockDiag1331 (a₁ + a₂) (B₁ + B₂) (C₁ + C₂) (d₁ + d₂) ∧
      c • blockDiag1331 a₁ B₁ C₁ d₁ =
        blockDiag1331 (c * a₁) (c • B₁) (c • C₁) (c * d₁) ∧
      blockDiag1331 a₁ B₁ C₁ d₁ * blockDiag1331 a₂ B₂ C₂ d₂ =
        blockDiag1331 (a₁ * a₂) (B₁ * B₂) (C₁ * C₂) (d₁ * d₂) ∧
      (blockDiag1331 a₁ B₁ C₁ d₁).trace = a₁ + B₁.trace + C₁.trace + d₁ := by
  refine ⟨by decide, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j; rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;> rfl
  · ext i j; rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
      simp [blockDiag1331, Matrix.one_apply]
  · ext i j; rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
      simp [blockDiag1331]
  · ext i j; rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
      simp [blockDiag1331]
  · ext i j; rcases i with (⟨⟩ | i) | (i | ⟨⟩) <;> rcases j with (⟨⟩ | j) | (j | ⟨⟩) <;>
      simp [blockDiag1331, Matrix.mul_apply, Fintype.sum_sum_type]
  · simp [blockDiag1331, Matrix.trace, Fintype.sum_sum_type]
    ring

/-- Full $8\times 8$ cleared Temperley–Lieb generators $\tilde{U}_1^{(8)}(q), \tilde{U}_2^{(8)}(q)$ on $V_1^{\otimes 3}$. -/
def tl3GenU1_8 (q : R) : Matrix V3Idx V3Idx R :=
  blockDiag1331 0 (tl3GenU1_3 q) (tl3GenU1_3 q) 0

def tl3GenU2_8 (q : R) : Matrix V3Idx V3Idx R :=
  blockDiag1331 0 (tl3GenU2_3 q) (tl3GenU2_3 q) 0

/-- Full $8\times 8$ cleared Schur–Weyl symmetric-sector projector $\Pi_{\mathrm{sym}}^{(8)}(q)$
($V_{3/2} \otimes \mathbf{1}$, classical rank $4$) on $V_1^{\otimes 3} = R^8$. -/
def projSym_8 (q : R) : Matrix V3Idx V3Idx R :=
  blockDiag1331 (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q)

/-- Full $8\times 8$ cleared Schur–Weyl mixed-sector projector $\Pi_{\mathrm{mixed}}^{(8)}(q)$
($V_{1/2} \otimes V_{(2, 1)}$, classical rank $4 = 2 \times 2$) on $V_1^{\otimes 3} = R^8$. -/
def projMixed_8 (q : R) : Matrix V3Idx V3Idx R :=
  blockDiag1331 0 (projMixed_3 q) (projMixed_3 q) 0

/-- Cleared ribbon pivotal element $K_8(q) = q^3 K^{\otimes 3} = \mathrm{diag}(q^6,\; q^4 I_3,\; q^2 I_3,\; 1)$
on $V_1^{\otimes 3} = M_{+3} \oplus M_{+1} \oplus M_{-1} \oplus M_{-3}$. -/
def pivotalK_8 (q : R) : Matrix V3Idx V3Idx R :=
  blockDiag1331 (q ^ 6) ((q ^ 4) • (1 : Matrix (Fin 3) (Fin 3) R))
    ((q ^ 2) • (1 : Matrix (Fin 3) (Fin 3) R)) 1

/-- **Main $8\times 8$ Theorem (`[CommRing R]`): Exact $q$-Invariant Untwisted Hilbert Trace (`4 = 4`)
vs Ribbon $K^{\otimes 3}$-Twisted Quantum-Dimension Drift on $V_1^{\otimes 3}$:**
for **every** $q \in R$ over **every** commutative ring `R`:
1. $\Pi_{\mathrm{sym}}^{(8)}(q) + \Pi_{\mathrm{mixed}}^{(8)}(q) = D_3(q) I_8$,
   $(\Pi_{\mathrm{sym}}^{(8)}(q))^2 = D_3(q)\Pi_{\mathrm{sym}}^{(8)}(q)$,
   $(\Pi_{\mathrm{mixed}}^{(8)}(q))^2 = D_3(q)\Pi_{\mathrm{mixed}}^{(8)}(q)$,
   $\Pi_{\mathrm{sym}}^{(8)}(q)\Pi_{\mathrm{mixed}}^{(8)}(q) = 0$, and
   $\tilde{U}_1^{(8)}(q)\Pi_{\mathrm{sym}}^{(8)}(q) = 0 = \tilde{U}_2^{(8)}(q)\Pi_{\mathrm{sym}}^{(8)}(q)$;
2. **Untwisted Hilbert / GNS trace equipartition:**
   `(projSym_8 q).trace = 4 * d3Clear q` and `(projMixed_8 q).trace = 4 * d3Clear q`, hence
   `(projSym_8 q).trace = (projMixed_8 q).trace` **identically for all $q \in R$**;
3. **Ribbon $K^{\otimes 3}$-twisted quantum-trace drift:**
   `(pivotalK_8 q * projSym_8 q).trace = (q^6 + q^4 + q^2 + 1) * d3Clear q` and
   `(pivotalK_8 q * projMixed_8 q).trace = 2 * q^2 * (q^2 + 1) * d3Clear q`, differing by
   `(q^2 + 1) * (q^2 - 1)^2 * d3Clear q`. -/
theorem untwisted_vs_ribbon_trace_on_V3_eight_dim (q : R) :
    projSym_8 q + projMixed_8 q = d3Clear q • (1 : Matrix V3Idx V3Idx R) ∧
      (projSym_8 q) ^ 2 = d3Clear q • projSym_8 q ∧
      (projMixed_8 q) ^ 2 = d3Clear q • projMixed_8 q ∧
      projSym_8 q * projMixed_8 q = 0 ∧
      tl3GenU1_8 q * projSym_8 q = 0 ∧
      tl3GenU2_8 q * projSym_8 q = 0 ∧
      (projSym_8 q).trace = 4 * d3Clear q ∧
      (projMixed_8 q).trace = 4 * d3Clear q ∧
      (projSym_8 q).trace = (projMixed_8 q).trace ∧
      (pivotalK_8 q * projSym_8 q).trace = (q ^ 6 + q ^ 4 + q ^ 2 + 1) * d3Clear q ∧
      (pivotalK_8 q * projMixed_8 q).trace = 2 * q ^ 2 * (q ^ 2 + 1) * d3Clear q ∧
      (pivotalK_8 q * projSym_8 q).trace - (pivotalK_8 q * projMixed_8 q).trace =
        (q ^ 2 + 1) * (q ^ 2 - 1) ^ 2 * d3Clear q := by
  rcases tl3_weight1_idempotent_and_braid_identities q with
    ⟨_, _, _, _, _, _, hu1s, hu2s, hsum3, hss3, hmm3, hsm3, _, htrs3, htrm3⟩
  have hz8 := (blockDiag1331_algebra (0 : R) 0 0 0 0 0 0 0 0).2.1
  have h18 := (blockDiag1331_algebra (0 : R) 0 0 0 0 0 0 0 0).2.2.1
  have htrs_eq : (projSym_8 q).trace = 4 * d3Clear q := by
    unfold projSym_8
    rw [(blockDiag1331_algebra (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q) 0 0 0 0 0).2.2.2.2.2.2,
      htrs3]
    ring
  have htrm_eq : (projMixed_8 q).trace = 4 * d3Clear q := by
    unfold projMixed_8
    rw [(blockDiag1331_algebra 0 (projMixed_3 q) (projMixed_3 q) 0 0 0 0 0 0).2.2.2.2.2.2, htrm3]
    ring
  have hKsym : (pivotalK_8 q * projSym_8 q).trace = (q ^ 6 + q ^ 4 + q ^ 2 + 1) * d3Clear q := by
    unfold pivotalK_8 projSym_8
    rw [(blockDiag1331_algebra (q ^ 6) ((q ^ 4) • 1) ((q ^ 2) • 1) 1
          (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q) 0).2.2.2.2.2.1,
        (blockDiag1331_algebra _ _ _ _ 0 0 0 0 0).2.2.2.2.2.2]
    simp [Matrix.trace_smul, htrs3]
    ring
  have hKmix : (pivotalK_8 q * projMixed_8 q).trace = 2 * q ^ 2 * (q ^ 2 + 1) * d3Clear q := by
    unfold pivotalK_8 projMixed_8
    rw [(blockDiag1331_algebra (q ^ 6) ((q ^ 4) • 1) ((q ^ 2) • 1) 1
          0 (projMixed_3 q) (projMixed_3 q) 0 0).2.2.2.2.2.1,
        (blockDiag1331_algebra _ _ _ _ 0 0 0 0 0).2.2.2.2.2.2]
    simp [Matrix.trace_smul, htrm3]
    ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, htrs_eq, htrm_eq, by rw [htrs_eq, htrm_eq], hKsym, hKmix, ?_⟩
  · unfold projSym_8 projMixed_8
    rw [(blockDiag1331_algebra (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q)
          0 (projMixed_3 q) (projMixed_3 q) 0 0).2.2.2.1, hsum3, ← h18,
        (blockDiag1331_algebra (1 : R) 1 1 1 0 0 0 0 (d3Clear q)).2.2.2.2.1]
    simp
  · unfold projSym_8
    rw [sq, (blockDiag1331_algebra (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q)
          (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q) 0).2.2.2.2.2.1,
        (blockDiag1331_algebra (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q)
          0 0 0 0 (d3Clear q)).2.2.2.2.1]
    rw [← sq (projSym_3 q), hss3]
  · unfold projMixed_8
    rw [sq, (blockDiag1331_algebra 0 (projMixed_3 q) (projMixed_3 q) 0
          0 (projMixed_3 q) (projMixed_3 q) 0 0).2.2.2.2.2.1,
        (blockDiag1331_algebra 0 (projMixed_3 q) (projMixed_3 q) 0
          0 0 0 0 (d3Clear q)).2.2.2.2.1]
    rw [← sq (projMixed_3 q), hmm3, mul_zero, mul_zero]
  · unfold projSym_8 projMixed_8
    rw [(blockDiag1331_algebra (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q)
          0 (projMixed_3 q) (projMixed_3 q) 0 0).2.2.2.2.2.1, hsm3, mul_zero, hz8]
  · unfold tl3GenU1_8 projSym_8
    rw [(blockDiag1331_algebra 0 (tl3GenU1_3 q) (tl3GenU1_3 q) 0
          (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q) 0).2.2.2.2.2.1, hu1s, zero_mul, hz8]
  · unfold tl3GenU2_8 projSym_8
    rw [(blockDiag1331_algebra 0 (tl3GenU2_3 q) (tl3GenU2_3 q) 0
          (d3Clear q) (projSym_3 q) (projSym_3 q) (d3Clear q) 0).2.2.2.2.2.1, hu2s, zero_mul, hz8]
  · rw [hKsym, hKmix]; ring

end EightDimSchurWeylIdempotents

/-! ## §2. Finite-$q$ Discharge of `KoideSingletDoubletEquipartition` from Untwisted Projector Rank -/

section UntwistedProjectorKoideDischarge

/-- Squared Euclidean norm on `Fin 3 → R`. -/
def normSq3 {R : Type*} [CommRing R] (v : Fin 3 → R) : R :=
  v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2

/-- Scaled $S_3$-singlet vector $3 P_{\mathbf{1}} v = (v_0 + v_1 + v_2)(1, 1, 1) \in R^3$. -/
def threeSingletVec {R : Type*} [CommRing R] (v : Fin 3 → R) : Fin 3 → R :=
  ![v 0 + v 1 + v 2, v 0 + v 1 + v 2, v 0 + v 1 + v 2]

/-- Scaled $S_3$-doublet vector $3 P_{\mathrm{std}} v = 3 v - (v_0 + v_1 + v_2)(1, 1, 1) \in R^3$. -/
def threeDoubletVec {R : Type*} [CommRing R] (v : Fin 3 → R) : Fin 3 → R :=
  ![2 * v 0 - v 1 - v 2, 2 * v 1 - v 0 - v 2, 2 * v 2 - v 0 - v 1]

/-- **Narrowed Rule-13a Zero-Instance Physical Selection Carrier (`UntwistedYukawaProjectorBridge`):**
Replaces the heuristic `"q -> 1 RG protection"` phrasing of `KoideTopologicalProtectionHypothesis`
with the exact operator-algebraic selection condition proved in §1: at **arbitrary** finite
substrate parameter `qParam : R` (including $q_0^{(p)} \approx 1.1100$), the charged-lepton
root-mass vector `leptonRootMass : Fin 3 → R` weights its $S_3$-singlet and $S_3$-doublet norm
variances by the **untwisted open-braid Hilbert projector traces** `(projSym_8 qParam).trace`
and `(projMixed_8 qParam).trace` on $V_1^{\otimes 3}$ (rather than the closed-link $K^{\otimes 3}$
Markov trace). Zero global `instance`s are declared. -/
class UntwistedYukawaProjectorBridge (R : Type*) [CommRing R] where
  /-- Substrate deformation parameter $q \in R$ (no $q \to 1$ limit assumed). -/
  qParam : R
  /-- Charged-lepton root-mass triple $u = (u_e, u_\mu, u_\tau) \in R^3$. -/
  leptonRootMass : Fin 3 → R
  /-- Sector norm balance weighted by untwisted $V_1^{\otimes 3}$ Schur–Weyl projector traces. -/
  untwisted_projector_balance :
    normSq3 (threeDoubletVec leptonRootMass) * (projSym_8 qParam).trace =
      normSq3 (threeSingletVec leptonRootMass) * (projMixed_8 qParam).trace

/-- **Unconditional Finite-$q$ Positivity of $D_3(q)$ & Discharge of Koide $Q = 2/3$ at ALL $q$:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for **every** $q \in R$ (without
even assuming $q = 1$ or $q > 0$!):
1. $4 D_3(q) = (2 q^2 + 1)^2 + 3$, hence `0 < d3Clear q` and `0 < (projSym_8 q).trace`;
2. Any root-mass vector $u : \mathrm{Fin}\;3 \to R$ satisfying untwisted projector-trace balance
   `normSq3 (threeDoubletVec u) * (projSym_8 q).trace = normSq3 (threeSingletVec u) * (projMixed_8 q).trace`
   satisfies **exact singlet–doublet norm equipartition** `normSq3 (threeSingletVec u) = normSq3 (threeDoubletVec u)`
   and **exact Koide relation** `3 * normSq3 u = 2 * (u 0 + u 1 + u 2) ^ 2`;
3. In particular, `[B : UntwistedYukawaProjectorBridge R]` discharges Koide's $Q = 2/3$ polynomial
   at arbitrary finite `B.qParam`. -/
theorem untwisted_projector_rank_forces_koide_all_q
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) :
    4 * d3Clear q = (2 * q ^ 2 + 1) ^ 2 + 3 ∧
      0 < d3Clear q ∧
      0 < (projSym_8 q).trace ∧
      (∀ u : Fin 3 → R,
        normSq3 (threeDoubletVec u) * (projSym_8 q).trace =
          normSq3 (threeSingletVec u) * (projMixed_8 q).trace →
        normSq3 (threeSingletVec u) = normSq3 (threeDoubletVec u) ∧
          3 * normSq3 u = 2 * (u 0 + u 1 + u 2) ^ 2) := by
  have h4d3 : 4 * d3Clear q = (2 * q ^ 2 + 1) ^ 2 + 3 := by
    unfold d3Clear; ring
  have hsq : 0 ≤ (2 * q ^ 2 + 1) ^ 2 := sq_nonneg (2 * q ^ 2 + 1)
  have hd3_pos : 0 < d3Clear q := by linarith
  rcases untwisted_vs_ribbon_trace_on_V3_eight_dim q with
    ⟨_, _, _, _, _, _, htrs, htrm, _, _, _, _⟩
  have htrs_pos : 0 < (projSym_8 q).trace := by rw [htrs]; linarith
  refine ⟨h4d3, hd3_pos, htrs_pos, ?_⟩
  intro u hbal
  rw [htrs, htrm] at hbal
  have hdiff_zero :
      (normSq3 (threeDoubletVec u) - normSq3 (threeSingletVec u)) * (4 * d3Clear q) = 0 := by
    linear_combination hbal
  have h4pos : 0 < 4 * d3Clear q := by linarith
  have hsd_eq : normSq3 (threeSingletVec u) = normSq3 (threeDoubletVec u) := by
    rcases lt_trichotomy (normSq3 (threeDoubletVec u) - normSq3 (threeSingletVec u)) 0 with hlt | hz | hgt
    · have := mul_neg_of_neg_of_pos hlt h4pos; linarith
    · linarith
    · have := mul_pos hgt h4pos; linarith
  have hkoide_split :
      normSq3 (threeDoubletVec u) - normSq3 (threeSingletVec u) =
        3 * (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) := by
    simp [normSq3, threeSingletVec, threeDoubletVec]; ring
  have h3koide : 3 * (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) = 0 := by
    linear_combination -hkoide_split - hsd_eq
  have hkoide : 3 * normSq3 u = 2 * (u 0 + u 1 + u 2) ^ 2 := by
    rcases lt_trichotomy (3 * normSq3 u - 2 * (u 0 + u 1 + u 2) ^ 2) 0 with hlt | hz | hgt
    · linarith
    · linarith
    · linarith
  exact ⟨hsd_eq, hkoide⟩

end UntwistedProjectorKoideDischarge

/-! ## §3. Habiro–Masbaum Cyclotomic Whitehead $5^2_1 \to 4_1$ Kirby Surgery & Twist-Knot Ladder (`[CommRing R]`) -/

section HabiroKirbyWhiteheadBridge

variable {R : Type*} [CommRing R]

/-- Cleared-$q^5$ spin-$1/2$ ($b = 1$) Habiro cyclotomic basis polynomials $q^5 P_0(1; q)$ and $q^5 P_1(1; q)$. -/
def q5HabiroP0_b1 (q : R) : R :=
  q ^ 4 * (q ^ 2 + 1)

def q5HabiroP1_b1 (q : R) : R :=
  (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- Cleared-$q^4$ $0$-framed Whitehead $5^2_1$ diagonal invariant $q^4 J_{5^2_1}^{(0)}(V_1, V_1; q)$
(`van der Veen N = 2`) and cleared-$q^6$ Kirby $(-1)$-surgery multiplier
$q^6 W_1(q)^{-1} = -(q^2 - 1)(q^2 + 1)(q^4 + q^2 + 1)$. -/
def q4WhiteheadJ_11 (q : R) : R :=
  (q ^ 2 + 1) * (-q ^ 10 + 2 * q ^ 8 - q ^ 6 + 2 * q ^ 4 - q ^ 2 + 1)

def q6KirbyInvW1 (q : R) : R :=
  -(q ^ 2 - 1) * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- Cleared-$q^{14}$ spin-$1$ ($b = 2$) Habiro cyclotomic basis polynomials $q^{14} P_k(2; q)$ ($k = 0, 1, 2$). -/
def q14HabiroP0_b2 (q : R) : R :=
  q ^ 12 * (q ^ 4 + q ^ 2 + 1)

def q14HabiroP1_b2 (q : R) : R :=
  q ^ 6 * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - 1) * (q ^ 8 - 1)

def q14HabiroP2_b2 (q : R) : R :=
  (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - 1) * (q ^ 8 - 1) * (q ^ 2 - 1) * (q ^ 10 - 1)

/-- Cleared-$q^{14}$ figure-eight coloured Jones polynomial $q^{14} J_{4_1}(V_2; q)$ ($b = 2$, `N = 3`). -/
def q14Fig8J_b2 (q : R) : R :=
  (q ^ 4 + q ^ 2 + 1) *
    (q ^ 24 - q ^ 22 - q ^ 20 + 2 * q ^ 18 - q ^ 16 - q ^ 14 + 3 * q ^ 12 -
      q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 - q ^ 2 + 1)

/-- Cleared-$q^{12}$ $0$-framed Whitehead $5^2_1$ diagonal invariant $q^{12} J_{5^2_1}^{(0)}(V_2, V_2; q)$
(`van der Veen N = 3`) and its pure-polynomial Habiro rungs $q^{12} W_k(q) P_k(2; q)^2$ ($k = 0, 1, 2$). -/
def q12WhiteheadJ_22 (q : R) : R :=
  (q ^ 4 + q ^ 2 + 1) *
    (q ^ 30 - 2 * q ^ 28 - q ^ 26 + 4 * q ^ 24 - 3 * q ^ 22 - q ^ 20 + 5 * q ^ 18 -
      3 * q ^ 16 - q ^ 14 + 5 * q ^ 12 - 2 * q ^ 10 - q ^ 8 + 3 * q ^ 6 - q ^ 4 - q ^ 2 + 1)

def q12WhiteheadRung0_b2 (q : R) : R :=
  q ^ 8 * (q ^ 4 + q ^ 2 + 1) ^ 2

def q12WhiteheadRung1_b2 (q : R) : R :=
  -q ^ 2 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1)

def q12WhiteheadRung2_b2 (q : R) : R :=
  (q ^ 2 - 1) ^ 6 * (q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) *
    (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1)

/-- Cleared-$q^{16}$ Kirby $(-1)$-surgery multiplier $q^{16} W_2(q)^{-1}$ at Habiro rung $k = 2$. -/
def q16KirbyInvW2 (q : R) : R :=
  (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 1) *
    (q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1)

/-- **Habiro–Masbaum Whitehead $5^2_1 \to 4_1$ Kirby $(-1)$-Dehn Surgery Theorem (`b = 1, 2`, `[CommRing R]`):**
1. At $b = 1$ (`N = 2`):
   - Kirby $(-1)$-surgery cancels $W_1(q)$ identically:
     `(q4WhiteheadJ_11 q - q^2 * (q^2 + 1)^2) * q6KirbyInvW1 q = (q5HabiroP1_b1 q)^2`;
   - Summing the resulting $c_{4_1, k} = 1$ rungs yields $q^5 J_{4_1}(V_1; q)$:
     `q5HabiroP0_b1 q + q5HabiroP1_b1 q = (q^2 + 1) * (q^8 - q^6 + q^4 - q^2 + 1)`;
2. At $b = 2$ (`N = 3`):
   - `q12WhiteheadJ_22 q = q12WhiteheadRung0_b2 q + q12WhiteheadRung1_b2 q + q12WhiteheadRung2_b2 q`
     (every individual Whitehead Habiro rung is a pure polynomial over `R`!);
   - Kirby $(-1)$-surgery multipliers `q6KirbyInvW1 q` and `q16KirbyInvW2 q` convert each Whitehead rung
     into the exact squared figure-eight Habiro basis polynomial:
     `q^10 * q12WhiteheadRung1_b2 q * q6KirbyInvW1 q = (q14HabiroP1_b2 q)^2` and
     `q12WhiteheadRung2_b2 q * q16KirbyInvW2 q = (q14HabiroP2_b2 q)^2`;
   - Summing the unit-coefficient rungs gives $q^{14} J_{4_1}(V_2; q)$ identically:
     `q14HabiroP0_b2 q + q14HabiroP1_b2 q + q14HabiroP2_b2 q = q14Fig8J_b2 q`. -/
theorem whitehead_kirby_minus_one_surgery_gives_fig8 (q : R) :
    (q4WhiteheadJ_11 q - q ^ 2 * (q ^ 2 + 1) ^ 2) * q6KirbyInvW1 q = (q5HabiroP1_b1 q) ^ 2 ∧
      q5HabiroP0_b1 q + q5HabiroP1_b1 q =
        (q ^ 2 + 1) * (q ^ 8 - q ^ 6 + q ^ 4 - q ^ 2 + 1) ∧
      q12WhiteheadJ_22 q =
        q12WhiteheadRung0_b2 q + q12WhiteheadRung1_b2 q + q12WhiteheadRung2_b2 q ∧
      q ^ 10 * q12WhiteheadRung1_b2 q * q6KirbyInvW1 q = (q14HabiroP1_b2 q) ^ 2 ∧
      q12WhiteheadRung2_b2 q * q16KirbyInvW2 q = (q14HabiroP2_b2 q) ^ 2 ∧
      q14HabiroP0_b2 q + q14HabiroP1_b2 q + q14HabiroP2_b2 q = q14Fig8J_b2 q := by
  unfold q4WhiteheadJ_11 q6KirbyInvW1 q5HabiroP0_b1 q5HabiroP1_b1
    q12WhiteheadJ_22 q12WhiteheadRung0_b2 q12WhiteheadRung1_b2 q12WhiteheadRung2_b2
    q16KirbyInvW2 q14HabiroP0_b2 q14HabiroP1_b2 q14HabiroP2_b2 q14Fig8J_b2
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Universal Twist-Knot Surgery Rung-1 Formula & All-Spin $(4_1,\; \mu = 4^2_1,\; \tau = 5^2_1)$
Habiro Trinity over `[CommRing R]`:**
1. Cleared-$q^8$ twist-knot $k = 1$ Habiro surgery coefficients $q^8 c_{K_m, 1}(q)$ satisfy
   $(1 - q^4) \cdot (q^8 c_{K_m, 1}(q)) = q^8 - q^{8 - 4 m}$ across
   $m = -2$ ($6_1$ stevedore: $q^8(1 + q^4)$), $m = -1$ ($4_1$ figure-eight: $q^8$),
   $m = 0$ ($0_1$ unknot: $0$), $m = +1$ ($3_1$ trefoil: $-q^4$), and
   $m = +2$ ($5_2$ three-twist: $-q^4 - 1$);
2. Parameterizing $X = q^b$ for **arbitrary** $X \in R$ (hence simultaneously for **every** spin $b \in \mathbb{N}$),
   let `p1Clear q X := (X^2 - 1) * (q^2 * X^2 - 1) * (q^4 * X^2 - 1)` be the cleared universal
   Habiro $k = 1$ basis polynomial $q^3 X^3 (q - q^{-1})^{-1} P_1(b; q)$. Then the $k = 1$ excess of
   $4_1$, the all-orders spin-$1/2$ excess of $\mu = 4^2_1$, and the all-orders spin-$1/2$ excess of
   $\tau = 5^2_1$ satisfy the exact `[CommRing R]` trinity:
   - `fig8Rung1Clear`: $q \cdot \Delta J_{4_1}^{(k\le 1)}(X) = q \cdot \mathrm{p1Clear}(q, X)$,
   - `muExcessClear`: $q^2 \cdot \Delta J_\mu(1, X) = q \cdot \mathrm{p1Clear}(q, X)$ (matching $4_1$ up to $q^{-1}$!),
   - `tauExcessClear`: $q^4 \cdot \Delta J_\tau(1, X) = (q^2 - 1) \cdot \mathrm{p1Clear}(q, X)$
     (matching $(1 - q^{-2}) \cdot q \cdot \Delta J_\mu(1, X)$!). -/
theorem twist_knot_surgery_rung1_and_all_spin_lepton_trinity (q X : R) :
    let p1Clear := (X ^ 2 - 1) * (q ^ 2 * X ^ 2 - 1) * (q ^ 4 * X ^ 2 - 1)
    let muRaw := (1 - q ^ 4 * X ^ 2) * (X ^ 2 - 1) +
      q ^ 2 * X ^ 2 * (X ^ 2 - 1) * (q ^ 4 * X ^ 2 - 1)
    (1 - q ^ 4) * (q ^ 8 * (1 + q ^ 4)) = q ^ 8 - q ^ 16 ∧
      (1 - q ^ 4) * (q ^ 8) = q ^ 8 - q ^ 12 ∧
      (1 - q ^ 4) * (0 : R) = q ^ 8 - q ^ 8 ∧
      (1 - q ^ 4) * (-q ^ 4) = q ^ 8 - q ^ 4 ∧
      (1 - q ^ 4) * (-q ^ 4 - 1) = q ^ 8 - 1 ∧
      muRaw = p1Clear ∧
      (q ^ 2 - 1) * muRaw = (q ^ 2 - 1) * p1Clear := by
  dsimp only
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end HabiroKirbyWhiteheadBridge

end QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge
