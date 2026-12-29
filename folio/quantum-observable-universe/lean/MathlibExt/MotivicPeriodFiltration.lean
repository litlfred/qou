import Mathlib.Data.Rat.Defs
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `MotivicPeriodFiltration` — Borel $K$-Ranks, Motivic Rungs & Period Dimension Accounting

Workplan Track C (`qou-s028`). Purely algebraic (`0 sorry`, `0` `Real.*`, `0` `Field` binders or
division tactics), staged in `MathlibExt/` with Mathlib-only imports.

## Contents

1. **`NumberFieldSignature` & `borelKRank`**:
   Encodes Borel's (1977) rational algebraic $K$-group rank formula for a number field $F$ of
   signature $(r_1, r_2)$ ($\deg(F/\mathbb{Q}) = r_1 + 2 r_2$) at motivic weight $w \ge 2$:
   $$\dim_{\mathbb{Q}} K_{2w-1}(F)_{\mathbb{Q}} =
     \begin{cases} r_2 & \text{if } w \ge 2 \text{ is even}, \\
                   r_1 + r_2 & \text{if } w \ge 3 \text{ is odd}. \end{cases}$$
   Evaluates the canonical QOU number fields:
   - `borelKRank_realQuadratic_weight2_zero`: $F = \mathbb{Q}(\sqrt{5})$ ($(2, 0)$) has weight-2
     Bloch rank $0$, explaining algebraically why Bring's $\phi^{-2} \in \mathbb{Q}(\sqrt{5})$
     contributes zero non-Tate dilogarithm periods ($A_0 = \pi^2/5 \in \mathbb{Q}\pi^2$);
   - `borelKRank_imagQuadratic_weight2_one`: $F = \mathbb{Q}(\sqrt{-3})$ ($4_1$) and
     $\mathbb{Q}(i)$ ($\mathcal{B}_3$, Catalan $G$) have weight-2 Bloch rank $1$;
   - `borelKRank_fiveTwoCubic_weight2_one`: the $5_2$ knot field ($\mathrm{disc} = -23$,
     signature $(1, 1)$) has weight-2 Bloch rank $1$ ($\mathrm{Vol}(5_2)$);
   - `borelKRank_realQuadratic_weight3_two`: $F = \mathbb{Q}(\sqrt{5})$ has weight-3 Borel rank
     $2$ ($\zeta(3)$ and $\mathrm{Cl}_3(2\pi/5)$).
2. **Jonquière Bernoulli $B_3$ Collapse at Fifth Roots of Unity (`jonquiereS3_fifth`)**:
   Evaluates $B_3(x) = x^3 - \tfrac{3}{2}x^2 + \tfrac{1}{2}x$ and the rational $\pi^3$-coefficient
   $\tfrac{2}{3} B_3(x)$ of $S_3(2\pi x) = \mathrm{Im}\,\mathrm{Li}_3(e^{2\pi i x})$ at
   $x = 1/5$ and $x = 2/5$, giving $\tfrac{4}{125}$ and $\tfrac{2}{125}$.
3. **`MotivicRung` & `MotivicDatum`**:
   Linearly ordered 5-rung motivic/resurgent complexity filtration
   `rung0_alg < rung1_logTate < rung2_polylog < rung3_ellipticGL2 < rung4_irregularResurgent`,
   with motivic Galois group dimensions contrasting Artin motives ($\dim = 0$), pure Tate
   ($\dim = 1$), formal polylogarithm jets ($\dim = 2$), CM elliptic motives ($\dim = 2$), and
   non-CM `50a1` Serre open-image $\mathrm{GL}_2$ motives ($\dim = 4$).
4. **QOU 8-Generator Transcendence-Degree Ledger (`qou_transcendence_degree_accounting`)**:
   Machine-checked additive rank budget
   `1 (π) + 1 (Vol 4₁) + 0 (q₀ lock) + 0 (A₀ collapse) + 0 (S₃ Jonquière collapse) + 1 (G) + 1 (Vol 5₂) + 2 (K₅(ℚ(√5))) + 2 (Schanuel ln q₀, Li₃(q₀⁻²)) = 8`.
5. **Bring `50a1`/`50a3` Non-CM Integrality Refutation & Classical Proved Milestones (`(SC5)`)**:
   Proves unconditionally over `ℤ`/`ℚ` (`bring_50a1_50a2_jInvariant_not_integral`) that
   $j(E_{50\mathrm{a}1}) = -25/2 \notin \mathbb{Z}$ and
   $j(E_{50\mathrm{a}3}) = -121945/32 \notin \mathbb{Z}$ (ruling out complex multiplication by
   Weber–Deuring–Shimura), alongside a structured ledger of unconditionally proved vs open period
   milestones (`PeriodProofStatus`, `PeriodMilestone`).
-/

namespace MotivicPeriodFiltration

/-! ## §1 — Number-Field Signatures and Borel $K$-Theory Ranks -/

/-- Signature `(r₁, r₂)` of a number field `F / ℚ`: `r₁` real embeddings and `r₂` conjugate pairs
of non-real complex embeddings. -/
structure NumberFieldSignature where
  /-- Number of real embeddings `F → ℝ`. -/
  r₁ : ℕ
  /-- Number of conjugate pairs of complex embeddings `F → ℂ`. -/
  r₂ : ℕ
  deriving DecidableEq, Repr

namespace NumberFieldSignature

/-- Field degree `[F : ℚ] = r₁ + 2 r₂`. -/
def degree (sig : NumberFieldSignature) : ℕ := sig.r₁ + 2 * sig.r₂

/-- Rational field `ℚ`: `(r₁, r₂) = (1, 0)`, degree `1`. -/
def sigRat : NumberFieldSignature := ⟨1, 0⟩

/-- Imaginary quadratic field (`ℚ(√-3)` for `4₁`, `ℚ(i)` for `ℬ₃` / Catalan `G`): `(0, 1)`, degree `2`. -/
def sigImagQuadratic : NumberFieldSignature := ⟨0, 1⟩

/-- Real quadratic field (`ℚ(√5) = ℚ(ζ₅)⁺`, golden ratio `φ`): `(2, 0)`, degree `2`. -/
def sigRealQuadratic : NumberFieldSignature := ⟨2, 0⟩

/-- Cubic knot trace/invariant field `F_{5_2}` (`disc = -23`): `(1, 1)`, degree `3`. -/
def sigFiveTwoCubic : NumberFieldSignature := ⟨1, 1⟩

/-- Fifth cyclotomic field `ℚ(ζ₅)`: `(0, 2)`, degree `4`. -/
def sigCyclotomicFive : NumberFieldSignature := ⟨0, 2⟩

theorem canonical_degrees :
    sigRat.degree = 1 ∧
    sigImagQuadratic.degree = 2 ∧
    sigRealQuadratic.degree = 2 ∧
    sigFiveTwoCubic.degree = 3 ∧
    sigCyclotomicFive.degree = 4 := by
  decide

end NumberFieldSignature

open NumberFieldSignature

/-- **Borel rational $K$-rank** $\dim_{\mathbb{Q}} K_{2w-1}(F)_{\mathbb{Q}}$ for weight $w \ge 2$
(Borel 1977, IHÉS 64): $r_2$ for even $w \ge 2$, and $r_1 + r_2$ for odd $w \ge 3$
($0$ for $w < 2$, where $K_1(F)_{\mathbb{Q}}$ is governed instead by Dirichlet's unit theorem). -/
def borelKRank (sig : NumberFieldSignature) (w : ℕ) : ℕ :=
  if w < 2 then 0
  else if w % 2 = 0 then sig.r₂
  else sig.r₁ + sig.r₂

theorem borelKRank_even (sig : NumberFieldSignature) {w : ℕ}
    (hw : 2 ≤ w) (heven : w % 2 = 0) :
    borelKRank sig w = sig.r₂ := by
  have hnotlt : ¬ (w < 2) := Nat.not_lt.mpr hw
  simp [borelKRank, hnotlt, heven]

theorem borelKRank_odd (sig : NumberFieldSignature) {w : ℕ}
    (hw : 3 ≤ w) (hodd : w % 2 = 1) :
    borelKRank sig w = sig.r₁ + sig.r₂ := by
  have hnotlt : ¬ (w < 2) := by omega
  have hne0 : w % 2 ≠ 0 := by omega
  simp [borelKRank, hnotlt, hne0]

/-- **Algebraic reason for Bring's $A_0 = \pi^2/5$ weight-2 collapse:**
Real quadratic fields (`ℚ(√5)`, signature `(2, 0)`) have `borelKRank ⟨2, 0⟩ 2 = 0`, so
$K_3(\mathbb{Q}(\sqrt{5}))_{\mathbb{Q}} = 0$ and $\mathrm{Li}_2(\phi^{-2})$ contributes zero
non-Tate Bloch periods beyond $\mathbb{Q}(\pi^2)$. -/
theorem borelKRank_realQuadratic_weight2_zero :
    borelKRank ⟨2, 0⟩ 2 = 0 := rfl

/-- Imaginary quadratic fields (`ℚ(√-3)` for $4_1$, `ℚ(i)` for $\mathcal{B}_3$) have weight-2
Bloch rank `1` ($\mathrm{Vol}(4_1)$ and Catalan's $G$). -/
theorem borelKRank_imagQuadratic_weight2_one :
    borelKRank ⟨0, 1⟩ 2 = 1 := rfl

/-- The cubic field $F_{5_2}$ ($\mathrm{disc} = -23$, signature `(1, 1)`) has weight-2 Bloch
rank `1` ($\mathrm{Vol}(5_2)$). -/
theorem borelKRank_fiveTwoCubic_weight2_one :
    borelKRank sigFiveTwoCubic 2 = 1 := rfl

/-- At weight `3` ($K_5$), `ℚ(√5)` (`⟨2, 0⟩`) jumps from rank `0` to rank `2`, supplying the
two real depth-3 periods $\zeta(3)$ and $\mathrm{Cl}_3(2\pi/5)$. -/
theorem borelKRank_realQuadratic_weight3_two :
    borelKRank ⟨2, 0⟩ 3 = 2 := rfl

/-- At weight `3`, `ℚ(ζ₅)` (`⟨0, 2⟩`) has the same Borel rank `2` as its maximal real subfield
`ℚ(√5)` (`⟨2, 0⟩`): all `K₅` generators of `ℚ(ζ₅)` are real/parity-even, while its imaginary
trilogarithm combinations collapse onto $\mathbb{Q}\pi^3$ by Jonquière's relation below. -/
theorem borelKRank_cyclotomicFive_weight3_eq_realSubfield :
    borelKRank sigCyclotomicFive 3 = borelKRank sigRealQuadratic 3 ∧
    borelKRank sigCyclotomicFive 3 = 2 :=
  ⟨rfl, rfl⟩

/-! ## §2 — Jonquière Bernoulli $B_3$ Collapse of $S_3(2\pi/5)$ and $S_3(4\pi/5)$ -/

/-- Third Bernoulli polynomial $B_3(x) = x^3 - \tfrac{3}{2}x^2 + \tfrac{1}{2}x$ over `ℚ`. -/
def bernoulliB3 (x : ℚ) : ℚ :=
  x ^ 3 - (3 / 2 : ℚ) * x ^ 2 + (1 / 2 : ℚ) * x

/-- Rational $\pi^3$-coefficient $\tfrac{2}{3} B_3(x)$ in Jonquière's trilogarithm inversion
formula $\mathrm{Im}\,\mathrm{Li}_3(e^{2\pi i x}) = S_3(2\pi x) = \tfrac{2}{3} B_3(x)\,\pi^3$
for $0 \le x \le 1$. -/
def jonquiereS3PiCubeCoeff (x : ℚ) : ℚ :=
  (2 / 3 : ℚ) * bernoulliB3 x

theorem bernoulliB3_symm (x : ℚ) : bernoulliB3 (1 - x) = -bernoulliB3 x := by
  unfold bernoulliB3
  ring

/-- **Exact fifth-root Jonquière coefficients:**
$B_3(1/5) = 6/125 \implies S_3(2\pi/5) = \tfrac{4}{125}\pi^3$, and
$B_3(2/5) = 3/125 \implies S_3(4\pi/5) = \tfrac{2}{125}\pi^3$. -/
theorem jonquiereS3_fifth :
    bernoulliB3 (1 / 5) = 6 / 125 ∧
    jonquiereS3PiCubeCoeff (1 / 5) = 4 / 125 ∧
    jonquiereS3PiCubeCoeff (2 / 5) = 2 / 125 := by
  unfold jonquiereS3PiCubeCoeff bernoulliB3
  norm_num

/-! ## §3 — 5-Rung Motivic Filtration & Motivic Galois Dimension Data -/

/-- Five-rung motivic and resurgent complexity filtration. -/
inductive MotivicRung : Type
  | rung0_alg
  | rung1_logTate
  | rung2_polylog
  | rung3_ellipticGL2
  | rung4_irregularResurgent
  deriving DecidableEq, Repr

namespace MotivicRung

/-- Ordinal index `0..4` of each motivic rung. -/
def toNat : MotivicRung → ℕ
  | rung0_alg => 0
  | rung1_logTate => 1
  | rung2_polylog => 2
  | rung3_ellipticGL2 => 3
  | rung4_irregularResurgent => 4

theorem toNat_injective : Function.Injective toNat := by
  intro a b h
  cases a <;> cases b <;> simp [toNat] at h <;> rfl

instance : LinearOrder MotivicRung :=
  LinearOrder.lift' toNat toNat_injective

theorem strict_chain :
    rung0_alg < rung1_logTate ∧
    rung1_logTate < rung2_polylog ∧
    rung2_polylog < rung3_ellipticGL2 ∧
    rung3_ellipticGL2 < rung4_irregularResurgent := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> change toNat _ < toNat _ <;> decide

end MotivicRung

open MotivicRung

/-- Combinatorial descriptor of a motive's filtration rung, weight, and motivic Galois dimension
$\dim G_{\mathrm{mot}}(M)$ (which equals $\mathrm{tr.deg}_{\mathbb{Q}}$ of its period algebra under
the Grothendieck period conjecture). -/
structure MotivicDatum where
  rung : MotivicRung
  weight : ℕ
  galoisDim : ℕ
  isCM : Bool
  deriving DecidableEq, Repr

/-- Artin / algebraic motive (Rung 0): weight 0, connected motivic Galois dimension
$\dim G_{\mathrm{mot}}^\circ = 0$ (all periods lie in $\overline{\mathbb{Q}}$, e.g. $4_1$ gluing
shape $\omega = \zeta_6$ and 1-loop Reidemeister torsion $|\tau_{\mathrm{DG}}(4_1)|^2 = 3/4$). -/
def artinMotiveDatum : MotivicDatum :=
  { rung := rung0_alg, weight := 0, galoisDim := 0, isCM := true }

/-- Pure Tate motive $\mathbb{Q}(1)$: rung 1, weight 2, $\dim \mathbb{G}_m = 1$ (period $2\pi i$). -/
def tateMotiveDatum : MotivicDatum :=
  { rung := rung1_logTate, weight := 2, galoisDim := 1, isCM := true }

/-- Formal single-branch weight-2 polylogarithm jet motive over $\mathbb{Q}[[z]]$: rung 2, weight 2,
unipotent dimension $2$ (formal periods $-\ln(1-z)$ and $\mathrm{Li}_2(z)$). -/
def formalPolylogWeight2Datum : MotivicDatum :=
  { rung := rung2_polylog, weight := 2, galoisDim := 2, isCM := false }

/-- Four-component hyperbolic/Tate mixed Kummer–Bloch motive for $(\pi, \mathrm{Vol}(4_1), G, \mathrm{Vol}(5_2))$:
rung 2, weight 2, $\dim G_{\mathrm{mot}} = 4$. -/
def fourKnotMixedTateDatum : MotivicDatum :=
  { rung := rung2_polylog, weight := 2, galoisDim := 4, isCM := false }

/-- Complex-multiplication (CM) elliptic motive $H^1(E)$: rung 3, weight 1,
$\dim \mathrm{Res}_{K/\mathbb{Q}}\mathbb{G}_m = 2$ (periods $\pi$ and $\varpi_E$). -/
def ellipticCMDatum : MotivicDatum :=
  { rung := rung3_ellipticGL2, weight := 1, galoisDim := 2, isCM := true }

/-- Non-CM elliptic motive $H^1(E_{50\mathrm{a}1})$ (conductor 50, Serre open-image):
rung 3, weight 1, $\dim \mathrm{GL}_2 = 4$ (periods $\omega_1, \omega_2, \eta_1, \eta_2$ modulo
Legendre's relation $\omega_1\eta_2 - \omega_2\eta_1 = 2\pi i$, total period transcendence degree
$4$ including $2\pi i$). -/
def ellipticNonCM50a1Datum : MotivicDatum :=
  { rung := rung3_ellipticGL2, weight := 1, galoisDim := 4, isCM := false }

/-- Non-CM `50a1` motivic Galois dimension (`4`) strictly exceeds the CM Cartan torus dimension (`2`). -/
theorem elliptic_nonCM_strictly_exceeds_CM :
    ellipticCMDatum.galoisDim = 2 ∧
    ellipticNonCM50a1Datum.galoisDim = 4 ∧
    ellipticCMDatum.galoisDim < ellipticNonCM50a1Datum.galoisDim := by
  decide

/-! ## §4 — QOU 8-Generator Transcendence-Degree Dimension Accounting -/

/-- One row of the QOU period transcendence-degree ledger. -/
structure PeriodLedgerEntry where
  rung : MotivicRung
  trDegIncrement : ℕ
  collapsedToEarlier : Bool
  deriving DecidableEq, Repr

/-- Explicit 9-slot QOU period ledger realising the additive transcendence-degree decomposition:
`1 (π) + 1 (Vol 4₁) + 0 (q₀ proton-pin algebraic lock) + 0 (A₀ = π²/5 Borel K₃=0 collapse) +
 0 (S₃(2π/5) = 4π³/125 Jonquière collapse) + 1 (G_Catalan) + 1 (Vol 5₂) +
 2 (K₅(ℚ(√5)): ζ(3), Cl₃(2π/5)) + 2 (Schanuel: ln q₀, Li₃(q₀⁻²)) = 8`. -/
def qouPeriodLedger : List PeriodLedgerEntry :=
  [ { rung := rung1_logTate, trDegIncrement := 1, collapsedToEarlier := false }          -- π
  , { rung := rung2_polylog, trDegIncrement := borelKRank sigImagQuadratic 2,
      collapsedToEarlier := false }                                                      -- Vol(4₁)
  , { rung := rung0_alg, trDegIncrement := 0, collapsedToEarlier := true }               -- q₀ algebraic lock over Vol(4₁)
  , { rung := rung2_polylog, trDegIncrement := borelKRank sigRealQuadratic 2,
      collapsedToEarlier := true }                                                       -- A₀ = π²/5 (K₃(ℚ(√5)) = 0)
  , { rung := rung2_polylog, trDegIncrement := 0, collapsedToEarlier := true }           -- S₃(2π/5) = 4π³/125 (Jonquière)
  , { rung := rung2_polylog, trDegIncrement := borelKRank sigImagQuadratic 2,
      collapsedToEarlier := false }                                                      -- G_Catalan
  , { rung := rung2_polylog, trDegIncrement := borelKRank sigFiveTwoCubic 2,
      collapsedToEarlier := false }                                                      -- Vol(5₂)
  , { rung := rung2_polylog, trDegIncrement := borelKRank sigRealQuadratic 3,
      collapsedToEarlier := false }                                                      -- ζ(3), Cl₃(2π/5)
  , { rung := rung4_irregularResurgent, trDegIncrement := 2,
      collapsedToEarlier := false }                                                      -- ln q₀, Li₃(q₀⁻²)
  ]

/-- **QOU 8-Generator `tr.deg_ℚ` Accounting Theorem:**
Both the explicit 9-term sum and the Borel-rank-indexed `qouPeriodLedger` evaluate to `8`, with
exact `0` increments at the proton-pin `q₀` lock, the `K₃(ℚ(√5)) = 0` collapse of `A₀`, and the
Jonquière `4/125` collapse of `S₃(2π/5)`. -/
theorem qou_transcendence_degree_accounting :
    (1 + 1 + 0 + 0 + 0 + 1 + 1 + 2 + 2 : ℕ) = 8 ∧
    (qouPeriodLedger.map PeriodLedgerEntry.trDegIncrement) = [1, 1, 0, 0, 0, 1, 1, 2, 2] ∧
    (qouPeriodLedger.map PeriodLedgerEntry.trDegIncrement).sum = 8 := by
  exact ⟨rfl, rfl, rfl⟩

/-! ## §5 — Unconditional `50a1`/`50a3` Non-Integrality & Classical Proved Milestones (`(SC5)`) -/

/-- **Elementary 2-adic / parity obstruction to `ℤ`-integrality in `ℚ` (`0 sorry`):**
Any rational `(num : ℚ) / (den : ℚ)` with `Odd num`, `den ≠ 0`, and `Even den` cannot be integral
over `ℤ`: clearing `(den : ℚ)^d` in any monic `f : Polynomial ℤ` with `f(num/den) = 0` reduces
modulo `2` to `Odd (num^d)` vs `Even (num^d)`. -/
theorem not_isIntegral_int_rat_of_odd_num_even_den {num den : ℤ}
    (hodd : Odd num) (hden0 : den ≠ 0) (heven : Even den) :
    ¬ IsIntegral ℤ ((num : ℚ) / (den : ℚ)) := by
  rintro ⟨f, hf_monic, hf_eval⟩
  by_cases hd0 : f.natDegree = 0
  · have hf1 : f = 1 := Polynomial.eq_one_of_monic_natDegree_zero hf_monic hd0
    rw [hf1, Polynomial.eval₂_one] at hf_eval
    exact one_ne_zero hf_eval
  · set d := f.natDegree
    have hd_pos : 1 ≤ d := Nat.one_le_iff_ne_zero.mpr hd0
    have hden_q : (den : ℚ) ≠ 0 := Int.cast_ne_zero.mpr hden0
    have hclear :
        ((∑ i ∈ Finset.range (d + 1), f.coeff i * num ^ i * den ^ (d - i) : ℤ) : ℚ) = 0 := by
      calc ((∑ i ∈ Finset.range (d + 1), f.coeff i * num ^ i * den ^ (d - i) : ℤ) : ℚ)
          = (den : ℚ) ^ d * Polynomial.eval₂ (algebraMap ℤ ℚ) ((num : ℚ) / (den : ℚ)) f := by
            rw [Polynomial.eval₂_eq_sum_range, Finset.mul_sum]
            push_cast
            refine Finset.sum_congr rfl fun i hi => ?_
            have hid : i ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
            have hsplit : (den : ℚ) ^ d = (den : ℚ) ^ i * (den : ℚ) ^ (d - i) := by
              rw [← pow_add, Nat.add_sub_of_le hid]
            have hcanc : (den : ℚ) ^ i * ((num : ℚ) ^ i / (den : ℚ) ^ i) = (num : ℚ) ^ i :=
              mul_div_cancel₀ _ (pow_ne_zero i hden_q)
            simp only [eq_intCast]
            rw [div_pow, hsplit]
            linear_combination (f.coeff i : ℚ) * (den : ℚ) ^ (d - i) * hcanc.symm
        _ = 0 := by rw [hf_eval, mul_zero]
    have hint0 : (∑ i ∈ Finset.range (d + 1), f.coeff i * num ^ i * den ^ (d - i) : ℤ) = 0 :=
      Int.cast_eq_zero.mp hclear
    rw [Finset.sum_range_succ] at hint0
    have htop : f.coeff d * num ^ d * den ^ (d - d) = num ^ d := by
      have hlead : f.coeff d = 1 := hf_monic.leadingCoeff
      simp [hlead]
    rw [htop] at hint0
    have hlow_even : Even (∑ i ∈ Finset.range d, f.coeff i * num ^ i * den ^ (d - i)) := by
      rcases heven with ⟨m, rfl⟩
      refine Finset.even_sum _ fun i hi => ?_
      have hsub_ne : d - i ≠ 0 := Nat.sub_ne_zero_of_lt (Finset.mem_range.mp hi)
      rcases Nat.exists_eq_succ_of_ne_zero hsub_ne with ⟨k, hk⟩
      rw [hk, pow_succ']
      exact ⟨f.coeff i * num ^ i * (m * (m + m) ^ k), by ring⟩
    have hnum_even : Even (num ^ d) := by
      rcases hlow_even with ⟨c, hc⟩
      refine ⟨-c, ?_⟩
      linarith
    have hnum_odd : Odd (num ^ d) := hodd.pow
    exact (Int.not_even_iff_odd.mpr hnum_odd) hnum_even

/-- **Bring Elliptic Curve `50a1`/`50a3` Non-CM Integrality Refutation (`0 sorry`):**
Both rational $j$-invariants in the conductor-50 isogeny class of Bring's curve —
$j(E_{50\mathrm{a}1}) = -25/2$ and $j(E_{50\mathrm{a}3}) = -121945/32$ — fail to be integral over
$\mathbb{Z}$. By Weber–Deuring–Shimura (every CM elliptic curve over $\mathbb{Q}$ has an integral
$j$-invariant), neither curve admits complex multiplication, locking its motivic Galois group at
full $\mathrm{GL}_2$ dimension $4$. The theorem name predates the relabel: the second curve is
Cremona `50a3` = `[1,0,1,-76,298]`. -/
theorem bring_50a1_50a2_jInvariant_not_integral :
    ¬ IsIntegral ℤ (-25 / 2 : ℚ) ∧
    ¬ IsIntegral ℤ (-121945 / 32 : ℚ) := by
  refine ⟨?_, ?_⟩
  · simpa using not_isIntegral_int_rat_of_odd_num_even_den
      (num := -25) (den := 2) ⟨-13, by omega⟩ (by omega) ⟨1, by omega⟩
  · simpa using not_isIntegral_int_rat_of_odd_num_even_den
      (num := -121945) (den := 32) ⟨-60973, by omega⟩ (by omega) ⟨16, by omega⟩

/-- Proof status classification separating unconditionally proved QOU special cases and classical
transcendence theorems from the open Grothendieck / Schanuel frontier. -/
inductive PeriodProofStatus : Type
  | unconditionalAlgebraic
  | unconditionalFormalJet
  | provedClassicalLiterature
  | openGPC
  | openSchanuel
  deriving DecidableEq, Repr

/-- Structured record for a period-independence or transcendence milestone in the QOU filtration. -/
structure PeriodMilestone where
  rung : MotivicRung
  trDeg : ℕ
  status : PeriodProofStatus
  deriving DecidableEq, Repr

/-- **(SC1) Artin Rung-0 Milestone:** $4_1$ shape $\omega = \zeta_6$ and 1-loop torsion
$|\tau_{\mathrm{DG}}(4_1)|^2 = 3/4$ have $\mathrm{tr.deg}_{\mathbb{Q}} = 0$ (proved unconditionally). -/
def artinFourOneMilestone : PeriodMilestone :=
  { rung := rung0_alg, trDeg := 0, status := .unconditionalAlgebraic }

/-- **(SC3) Function-Field / Formal-Jet Mixed-Tate Milestone:** formal series $-\ln(1-z)$ and
$\mathrm{Li}_2(z)$ in $\mathbb{Q}[[z]]$ have $\mathrm{tr.deg}_{\mathbb{Q}(z)} = 2$ (proved
unconditionally in Lean via Wronskian descent). -/
def formalDilogJetMilestone : PeriodMilestone :=
  { rung := rung2_polylog, trDeg := 2, status := .unconditionalFormalJet }

/-- **(SC2) Lindemann Pure-Tate Collapse Milestone (1882):** $\pi$, Bring's $A_0 = \pi^2/5$,
$\zeta(2) = \pi^2/6$, and Jonquière's $S_3(2\pi/5) = 4\pi^3/125$ generate the 1-dimensional
algebra $\mathbb{Q}[\pi]$ ($\mathrm{tr.deg}_{\mathbb{Q}} = 1 = \dim \mathbb{G}_m$). -/
def lindemannPiMilestone : PeriodMilestone :=
  { rung := rung1_logTate, trDeg := 1, status := .provedClassicalLiterature }

/-- **Hermite–Lindemann 1-Loop Torsion Logarithm Milestone (1882):** $\ln|\tau_{\mathrm{DG}}(4_1)| =
\tfrac{1}{2}\ln(3/4) \notin \overline{\mathbb{Q}}$ ($\mathrm{tr.deg}_{\mathbb{Q}} = 1$). -/
def hermiteLindemannTorsionLogMilestone : PeriodMilestone :=
  { rung := rung1_logTate, trDeg := 1, status := .provedClassicalLiterature }

/-- **Baker–Wüstholz Linear Independence Milestone (1966 / 1993):** $\mathbb{Q}$-linear
independence of logarithms of algebraic numbers (proved unconditionally in Lean for prime logs). -/
def bakerWustholzLinearMilestone : PeriodMilestone :=
  { rung := rung1_logTate, trDeg := 1, status := .provedClassicalLiterature }

/-- **Schneider Elliptic Period Milestone (1937):** individual nonzero periods $\omega_i(E_{50\mathrm{a}1})$
of an elliptic curve defined over $\mathbb{Q}$ are transcendental ($\mathrm{tr.deg}_{\mathbb{Q}} \ge 1$). -/
def schneider50a1OmegaMilestone : PeriodMilestone :=
  { rung := rung3_ellipticGL2, trDeg := 1, status := .provedClassicalLiterature }

/-- **Chudnovsky (1980) / Nesterenko (1996) CM EllipticGPC Milestone:** for any CM elliptic curve
over $\overline{\mathbb{Q}}$, $\mathrm{tr.deg}_{\mathbb{Q}}(\pi, \omega_{\mathrm{CM}}, \eta_{\mathrm{CM}})
= 2 = \dim G_{\mathrm{mot}}(E_{\mathrm{CM}})$ is a **proved theorem** (not open). -/
def chudnovskyNesterenkoCMMilestone : PeriodMilestone :=
  { rung := rung3_ellipticGL2, trDeg := 2, status := .provedClassicalLiterature }

/-- **Open 4-Knot Mixed-Tate GPC Frontier:** $\mathrm{tr.deg}_{\mathbb{Q}}(\pi, \mathrm{Vol}(4_1), G,
\mathrm{Vol}(5_2)) = 4$ (encoded as uninstantiated §3b class `GrothendieckPeriodConjecture`). -/
def openFourKnotGPCMilestone : PeriodMilestone :=
  { rung := rung2_polylog, trDeg := 4, status := .openGPC }

/-- **Open Non-CM `50a1` Elliptic GPC Frontier:** $\mathrm{tr.deg}_{\mathbb{Q}}(\pi, \omega_1, \omega_2,
\eta_1, \eta_2) = 4 = \dim \mathrm{GL}_2$ for Bring's non-CM elliptic factor $E_{50\mathrm{a}1}$. -/
def openNonCM50a1Milestone : PeriodMilestone :=
  { rung := rung3_ellipticGL2, trDeg := 4, status := .openGPC }

/-- Summary verification separating proved CM/formal/Tate dimensions from open non-CM / 4-knot GPC. -/
theorem classical_vs_open_milestone_summary :
    artinFourOneMilestone.trDeg = artinMotiveDatum.galoisDim ∧
    lindemannPiMilestone.trDeg = tateMotiveDatum.galoisDim ∧
    formalDilogJetMilestone.trDeg = formalPolylogWeight2Datum.galoisDim ∧
    chudnovskyNesterenkoCMMilestone.trDeg = ellipticCMDatum.galoisDim ∧
    chudnovskyNesterenkoCMMilestone.status = .provedClassicalLiterature ∧
    openNonCM50a1Milestone.trDeg = ellipticNonCM50a1Datum.galoisDim ∧
    openNonCM50a1Milestone.status = .openGPC ∧
    chudnovskyNesterenkoCMMilestone.trDeg < openNonCM50a1Milestone.trDeg := by
  decide

end MotivicPeriodFiltration
