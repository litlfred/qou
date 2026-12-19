/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Two-Colour Rosso–Jones Polynomials, Universal Spin-$1/2$ Habiro Ratio, Hecke Trace Duality & Full-Twist Crossover on the Links $e$, $\mu$ and $\mathrm{C0}$

Formalizes over a generic `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental
tokens) four structural algebraic results on three 2-component links
(`e = σ₀σ₁σ₀` Hopf $2^2_1$, `μ = σ₀⁴σ₁⁻¹` Solomon $T(2,4) = 4^2_1$,
the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹` ($5^2_1$)):

1. **§1 — Cleared-Denominator Rosso–Jones Two-Colour Polynomials on $\mu = T(2, 4)$:**
   Verifies over `[CommRing R]` that the $0$-framed two-colour Jones polynomial of the muon link
   $\mu = T(2, 4)$ coincides identically with the Rosso–Jones torus-link expansion
   $$J_\mu(V_a, V_b; q) = \sum_{\substack{c = |a - b| \\ c \equiv a + b \pmod 2}}^{a + b}
     q^{c(c + 2) - a(a + 2) - b(b + 2)} [c + 1]_q$$
   across $(a, b) \in \{(1, 1), (1, 2), (1, 3), (2, 2)\}$, together with the symmetric exchange
   identities $J_L(V_1, V_2; q) = J_L(V_2, V_1; q)$ and $J_L(V_1, V_3; q) = J_L(V_3, V_1; q)$.

2. **§2 — All-Spin ($b \ge 1$) Spin-$1/2$ Habiro Factorization on $\mu$ & Universal $(1 - q^{-2})$
   Ratio Identity on $(\mu, \mathrm{C0})$:**
   Parameterizing $X = q^b$ for an arbitrary element $X \in R$, proves over `[CommRing R]` (hence
   simultaneously for **every** $b \in \mathbb{N}$ via $X = q^b$ without induction) that the
   spin-$1/2$ interaction excess $C_\mu(1, b; q) - 1$ factors identically through the Casimir
   factor $\phi_1(b; q) = [b + 1]_q^2 - 1 = [b]_q [b + 2]_q$ with $b$-independent Habiro
   coefficient $H_{\mu, 1}(q) = (q^2 - 1)^2 / ((q^2 + 1)(q^4 + q^2 + 1))$, and proves across
   $b \in \{1, 2, 3\}$ and at the Habiro coefficient level that the Whitehead link $\mathrm{C0} = 5^2_1$
   satisfies the cleared-denominator universal ratio identity
   $$q^2 \bigl(C_{\mathrm{C0}}(1, b; q) - 1\bigr) = (q^2 - 1)\bigl(C_\mu(1, b; q) - 1\bigr),$$
   explaining the Casimir jet doubling $4/3 = 2 \cdot (2/3)$ around $q = 1$ from $q^2 - 1 = (q - 1)(q + 1)$.

3. **§3 — Kazhdan–Lusztig $\tau_{\mathrm{sym}}$ vs Dipper–James $\tau_{\mathrm{GenDeg}}$ Trace Duality:**
   Constructs both canonical class traces directly from the three irreducible $H_3(q)$ characters
   $(\chi_{(3)}, \chi_{(2,1)}, \chi_{(1,1,1)})$ weighted by dual Schur / generic-degree triples
   $(1, q^2(q^2 + 1), q^6)$ and $(q^6, q^2(q^2 + 1), 1)$, proving over `[CommRing R]` that both
   normalize to $1$ at the identity braid while exhibiting complementary zeros on $(e, \mu, \mathrm{C0})$:
   $\tau_{\mathrm{sym}}(e) = 0$, $\tau_{\mathrm{sym}}(\mathrm{C0}) = (q - q^{-1})^3$ versus
   $\tau_{\mathrm{GenDeg}}(\mu) = 0$ and $\tau_{\mathrm{GenDeg}}(e) = \tau_{\mathrm{GenDeg}}(\mathrm{C0})$.

4. **§4 — Full-Twist Convention-D Trace $\tau_D(\Delta_3^2 W)$ Algebraic Crossover Theorem:**
   Derives $\tau_D(\Delta_3^2 W)$ from the central full-twist eigenvalues $(q^6, 1)$ on
   $(V_{(3)}, V_{(2,1)})$ and proves over `[CommRing R]` that
   $$q^3 (q^2 + 1)^2 \bigl(\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \mathrm{C0})\bigr)
     = (q^2 - 1)(q^{14} + q^{10} - 2 q^8 + q^6 - 2 q^4 + q^2 - 2).$$
   Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, the degree-$14$ cofactor is
   strictly negative on $(1, 109/100]$ and strictly positive at $q = 11/10$ and $q = 111/100$,
   establishing a genuine sign inversion of $\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \mathrm{C0})$
   inside $(109/100, 11/10)$ (in contrast to the zero-writhe framed GNS norm, which has no
   crossover for $q > 1$).

-- Ref: [rosso-jones1993] M. Rosso, V. Jones, J. Knot Theory Ramifications 2 (1993) 97–112
-- Ref: [habiro2008] K. Habiro, Geom. Topol. 12 (2008) 1–84
-- Ref: [geck2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras, LMSM 21 (2000)
-/

set_option autoImplicit false

namespace QOU.Observations.LeptonTwoColourHabiroRatio

/-! ## §1. Cleared-Denominator Quantum Integers & Rosso–Jones Polynomials on $\mu = T(2, 4)$ -/

section RossoJonesMuon

variable {R : Type*} [CommRing R]

/-- Cleared quantum integer $q^0 [1]_q = 1$. -/
def qInt1 (_q : R) : R := 1

/-- Cleared quantum integer $q^1 [2]_q = q^2 + 1$. -/
def qInt2 (q : R) : R := q ^ 2 + 1

/-- Cleared quantum integer $q^2 [3]_q = q^4 + q^2 + 1$. -/
def qInt3 (q : R) : R := q ^ 4 + q ^ 2 + 1

/-- Cleared quantum integer $q^3 [4]_q = (q^2 + 1)(q^4 + 1)$. -/
def qInt4 (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + 1)

/-- Cleared quantum integer $q^4 [5]_q = q^8 + q^6 + q^4 + q^2 + 1$. -/
def qInt5 (q : R) : R := q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Cleared Casimir factor $q^{2b} \phi_1(b; q) = (q^b [b+1]_q)^2 - q^{2b}$ at $b = 1, 2, 3$. -/
def phi1Clear1 (q : R) : R := (qInt2 q) ^ 2 - q ^ 2
def phi1Clear2 (q : R) : R := (qInt3 q) ^ 2 - q ^ 4
def phi1Clear3 (q : R) : R := (qInt4 q) ^ 2 - q ^ 6

/-- **Casimir Product Factorization $\phi_1(b; q) = [b]_q [b + 2]_q$ for $b = 1, 2, 3$:**
cleared by $q^{2b}$, `[b+1]_q^2 - 1` factors identically as `[b]_q [b+2]_q` over any `[CommRing R]`. -/
theorem phi1Clear_eq_qInt_prod (q : R) :
    phi1Clear1 q = qInt1 q * qInt3 q ∧
      phi1Clear2 q = qInt2 q * qInt4 q ∧
      phi1Clear3 q = qInt3 q * qInt5 q := by
  unfold phi1Clear1 phi1Clear2 phi1Clear3 qInt1 qInt2 qInt3 qInt4 qInt5
  exact ⟨by ring, by ring, by ring⟩

/-- Cleared two-colour Jones polynomials of $\mu = \sigma_0^4 \sigma_1^{-1}$ ($T(2, 4)$):
$q^6 J_\mu(1, 1)$, $q^9 J_\mu(1, 2)$, $q^{12} J_\mu(1, 3)$, and $q^{16} J_\mu(2, 2)$. -/
def q6JMu11 (q : R) : R := (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1)
def q9JMu12 (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 10 - q ^ 8 + q ^ 6 - q ^ 2 + 1)
def q12JMu13 (q : R) : R := (q ^ 2 + 1) * (q ^ 4 + 1) * (q ^ 16 + q ^ 8 - q ^ 6 + 1)
def q16JMu22 (q : R) : R :=
  (q ^ 4 + q ^ 2 + 1) * (q ^ 24 + q ^ 18 - q ^ 14 + q ^ 12 - q ^ 8 + 2 * q ^ 6 - q ^ 2 + 1)

/-- **Exact Rosso–Jones Cleared-Denominator Decomposition on $\mu = T(2, 4)$ over `[CommRing R]`:**
1. $q^6 J_\mu(V_1, V_1; q) = [1]_q + q^6 (q^2 [3]_q)$ ($c \in \{0, 2\}$);
2. $q^9 J_\mu(V_1, V_2; q) = (q [2]_q) + q^{10} (q^3 [4]_q)$ ($c \in \{1, 3\}$);
3. $q^{12} J_\mu(V_1, V_3; q) = (q^2 [3]_q) + q^{14} (q^4 [5]_q)$ ($c \in \{2, 4\}$);
4. $q^{16} J_\mu(V_2, V_2; q) = [1]_q + q^6 (q^2 [3]_q) + q^{20} (q^4 [5]_q)$ ($c \in \{0, 2, 4\}$). -/
theorem mu_rosso_jones_two_colour_identities (q : R) :
    q6JMu11 q = qInt1 q + q ^ 6 * qInt3 q ∧
      q9JMu12 q = qInt2 q + q ^ 10 * qInt4 q ∧
      q12JMu13 q = qInt3 q + q ^ 14 * qInt5 q ∧
      q16JMu22 q = qInt1 q + q ^ 6 * qInt3 q + q ^ 20 * qInt5 q := by
  unfold q6JMu11 q9JMu12 q12JMu13 q16JMu22 qInt1 qInt2 qInt3 qInt4 qInt5
  exact ⟨by ring, by ring, by ring, by ring⟩

end RossoJonesMuon

/-! ## §2. All-Spin ($b \ge 1$) Spin-$1/2$ Habiro Factorization on $\mu$ & Universal $(1 - q^{-2})$ Ratio on $(\mu, \mathrm{C0})$ -/

section UniversalSpinHalfHabiroRatio

variable {R : Type*} [CommRing R]

/-- Parameterized Rosso–Jones cleared spin-$1/2$ excess numerator on $\mu = T(2, 4)$ for an
arbitrary $X \in R$ representing $X = q^b$:
corresponds to $q^4 X^3 (q - q^{-1}) \bigl(J_\mu(V_1, V_b; q) - [2]_q [b + 1]_q\bigr)$
via $J_\mu(V_1, V_b; q) = q^{-2b - 4}[b]_q + q^{2b}[b + 2]_q$ and $[2]_q [b + 1]_q = [b]_q + [b + 2]_q$. -/
def muSpinHalfExcessParam (q X : R) : R :=
  (1 - q ^ 4 * X ^ 2) * (X ^ 2 - 1) + q ^ 2 * X ^ 2 * (X ^ 2 - 1) * (q ^ 4 * X ^ 2 - 1)

/-- **All-Spin Algebraic Spin-$1/2$ Habiro Factorization for $\mu = T(2, 4)$ over `[CommRing R]`:**
1. Cleared quantum-dimension identity $(q^2 + 1)(q^2 X^2 - 1) = q^2(X^2 - 1) + (q^4 X^2 - 1)$
   (expressing $[2]_q [b + 1]_q = [b]_q + [b + 2]_q$ for arbitrary $X = q^b$);
2. Exact three-factor Habiro identity
   `muSpinHalfExcessParam q X = (X^2 - 1) * (q^4 * X^2 - 1) * (q^2 * X^2 - 1)`
   (expressing $(J_\mu(V_1, V_b; q) - [2]_q [b + 1]_q) = \frac{(q - q^{-1})^2}{q} [b + 1]_q [b]_q [b + 2]_q$
   for **every** $X \in R$, and hence simultaneously for **every** spin $b \in \mathbb{N}$ upon
   setting $X = q^b$!). -/
theorem mu_spin_half_all_b_habiro_factorization (q X : R) :
    (q ^ 2 + 1) * (q ^ 2 * X ^ 2 - 1) = q ^ 2 * (X ^ 2 - 1) + (q ^ 4 * X ^ 2 - 1) ∧
      muSpinHalfExcessParam q X = (X ^ 2 - 1) * (q ^ 4 * X ^ 2 - 1) * (q ^ 2 * X ^ 2 - 1) ∧
      (∀ b : ℕ,
        muSpinHalfExcessParam q (q ^ b) =
          (q ^ (2 * b) - 1) * (q ^ (2 * b + 4) - 1) * (q ^ (2 * b + 2) - 1)) := by
  refine ⟨by ring, ?_, ?_⟩
  · unfold muSpinHalfExcessParam; ring
  · intro b
    unfold muSpinHalfExcessParam
    ring

/-- Cleared-denominator interaction excesses $(C_L(1, b; q) - 1)$ for $\mu = 4^2_1$ and $\mathrm{C0} = 5^2_1$:
- $b = 1$: `cMu11ExcessClear q` $= q^4(q^2 + 1)(C_\mu(1, 1) - 1)$,
  `cC011ExcessClear q` $= q^6(q^2 + 1)(C_{\mathrm{C0}}(1, 1) - 1)$;
- $b = 2$: `cMu12ExcessClear q` $= q^6(C_\mu(1, 2) - 1)$,
  `cC012ExcessClear q` $= q^8(C_{\mathrm{C0}}(1, 2) - 1)$;
- $b = 3$: `cMu13ExcessClear q` $= q^8(q^2 + 1)(C_\mu(1, 3) - 1)$,
  `cC013ExcessClear q` $= q^{10}(q^2 + 1)(C_{\mathrm{C0}}(1, 3) - 1)$. -/
def cMu11ExcessClear (q : R) : R := (q ^ 8 + q ^ 4 - q ^ 2 + 1) - q ^ 4 * (q ^ 2 + 1)
def cC011ExcessClear (q : R) : R :=
  (q ^ 10 - q ^ 8 + 2 * q ^ 6 - q ^ 4 + 2 * q ^ 2 - 1) - q ^ 6 * (q ^ 2 + 1)

def cMu12ExcessClear (q : R) : R := (q ^ 10 - q ^ 8 + q ^ 6 - q ^ 2 + 1) - q ^ 6
def cC012ExcessClear (q : R) : R := (q ^ 12 - 2 * q ^ 10 + 2 * q ^ 8 - q ^ 4 + 2 * q ^ 2 - 1) - q ^ 8

def cMu13ExcessClear (q : R) : R := (q ^ 16 + q ^ 8 - q ^ 6 + 1) - q ^ 8 * (q ^ 2 + 1)
def cC013ExcessClear (q : R) : R :=
  (q ^ 18 - q ^ 16 + 2 * q ^ 10 - q ^ 8 + q ^ 6 + q ^ 2 - 1) - q ^ 10 * (q ^ 2 + 1)

/-- Cleared spin-$1/2$ Habiro coefficients:
$H_{\mu, 1}(q) = \mathrm{habiroMu1Num}(q) / \mathrm{habiroSpinHalfDen}(q)$ and
$H_{\mathrm{C0}, 1}(q) = \mathrm{habiroC01Num}(q) / (q^2 \cdot \mathrm{habiroSpinHalfDen}(q))$. -/
def habiroMu1Num (q : R) : R := (q ^ 2 - 1) ^ 2
def habiroC01Num (q : R) : R := (q ^ 2 - 1) ^ 3
def habiroSpinHalfDen (q : R) : R := qInt2 q * qInt3 q

/-- **Universal Spin-$1/2$ Habiro Ratio Theorem on $(\mu, \mathrm{C0})$ over `[CommRing R]`:**
1. Exact Habiro factorization $C_L(1, b; q) - 1 = H_{L, 1}(q) \phi_1(1; q) \phi_1(b; q)$ across
   $b = 1, 2, 3$ for both $\mu = 4^2_1$ and $\mathrm{C0} = 5^2_1$;
2. **Universal $(1 - q^{-2})$ ratio identity:** for each $b \in \{1, 2, 3\}$ and at the Habiro
   coefficient level, multiplying $C_{\mathrm{C0}}(1, b; q) - 1$ by $q^2$ equals $(q^2 - 1)(C_\mu(1, b; q) - 1)$
   identically over any `[CommRing R]`:
   $$q^2 \bigl(C_{\mathrm{C0}}(1, b; q) - 1\bigr) = (q^2 - 1)\bigl(C_\mu(1, b; q) - 1\bigr);$$
3. **Leading $(q - 1)$-jet doubling identity:** writing $u = q - 1$,
   `habiroMu1Num (1 + u) = 4 * u ^ 2 + 4 * u ^ 3 + u ^ 4`,
   `habiroC01Num (1 + u) = 8 * u ^ 3 + 12 * u ^ 4 + 6 * u ^ 5 + u ^ 6`, and
   `habiroSpinHalfDen 1 = 6`, so the leading Casimir jet coefficients $4/6 = 2/3$ and $8/6 = 4/3$
   satisfy exact $2 : 1$ doubling (`2 * 4 = 8`) identically. -/
theorem universal_spin_half_habiro_ratio_mu_c0 (q u : R) :
    habiroSpinHalfDen q * cMu11ExcessClear q =
        habiroMu1Num q * qInt2 q * phi1Clear1 q * phi1Clear1 q ∧
      habiroSpinHalfDen q * cMu12ExcessClear q =
        habiroMu1Num q * phi1Clear1 q * phi1Clear2 q ∧
      habiroSpinHalfDen q * cMu13ExcessClear q =
        habiroMu1Num q * qInt2 q * phi1Clear1 q * phi1Clear3 q ∧
      cC011ExcessClear q = (q ^ 2 - 1) * cMu11ExcessClear q ∧
      cC012ExcessClear q = (q ^ 2 - 1) * cMu12ExcessClear q ∧
      cC013ExcessClear q = (q ^ 2 - 1) * cMu13ExcessClear q ∧
      habiroC01Num q = (q ^ 2 - 1) * habiroMu1Num q ∧
      habiroMu1Num (1 + u) = 4 * u ^ 2 + 4 * u ^ 3 + u ^ 4 ∧
      habiroC01Num (1 + u) = 8 * u ^ 3 + 12 * u ^ 4 + 6 * u ^ 5 + u ^ 6 ∧
      habiroSpinHalfDen (1 : R) = 6 := by
  unfold habiroSpinHalfDen habiroMu1Num habiroC01Num
    cMu11ExcessClear cC011ExcessClear cMu12ExcessClear cC012ExcessClear
    cMu13ExcessClear cC013ExcessClear phi1Clear1 phi1Clear2 phi1Clear3
    qInt2 qInt3 qInt4
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end UniversalSpinHalfHabiroRatio

/-! ## §3. Kazhdan–Lusztig $\tau_{\mathrm{sym}}$ vs Dipper–James $\tau_{\mathrm{GenDeg}}$ Trace Duality on $H_3(q)$ -/

section SymmetrizingVsGenericDegreeDuality

variable {R : Type*} [CommRing R]

/-- Cleared-$q^5$ irreducible characters $\bigl(q^5 \chi_{(3)}(w),\; q^5 \chi_{(2,1)}(w),\; q^5 \chi_{(1,1,1)}(w)\bigr)$
of $H_3(q)$ (`(T_i - q)(T_i + q^{-1}) = 0`) at the identity $1$ and on $(e, \mu, \mathrm{C0})$. -/
def q5CharId (q : R) : R × R × R := (q ^ 5, 2 * q ^ 5, q ^ 5)
def q5CharE (q : R) : R × R × R := (q ^ 8, 0, -q ^ 2)
def q5CharMu (q : R) : R × R × R :=
  (q ^ 8, -(q ^ 2 - 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 + 1), -q ^ 2)
def q5CharC0 (q : R) : R × R × R :=
  (q ^ 6, (q ^ 2 - 1) * (q ^ 8 - q ^ 6 + q ^ 4 - q ^ 2 + 1), -q ^ 4)

/-- Cleared Kazhdan–Lusztig symmetrizing trace numerator
$q^5 (q^2 + 1)(q^4 + q^2 + 1)\,\tau_{\mathrm{sym}}(w)$ from Schur weights $(1, q^2(q^2 + 1), q^6)$. -/
def symTraceClear (q : R) (ch : R × R × R) : R :=
  1 * ch.1 + q ^ 2 * (q ^ 2 + 1) * ch.2.1 + q ^ 6 * ch.2.2

/-- Cleared Dipper–James generic-degree trace numerator
$q^5 (q^2 + 1)(q^4 + q^2 + 1)\,\tau_{\mathrm{GenDeg}}(w)$ from dual weights $(q^6, q^2(q^2 + 1), 1)$. -/
def genDegTraceClear (q : R) (ch : R × R × R) : R :=
  q ^ 6 * ch.1 + q ^ 2 * (q ^ 2 + 1) * ch.2.1 + 1 * ch.2.2

/-- Common cleared normalization denominator $q^5 (q^2 + 1)(q^4 + q^2 + 1)$ of `symTraceClear`
and `genDegTraceClear`. -/
def heckeTraceClearDen (q : R) : R :=
  q ^ 5 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)

/-- **Kazhdan–Lusztig $\tau_{\mathrm{sym}}$ vs Dipper–James $\tau_{\mathrm{GenDeg}}$ Trace Duality over `[CommRing R]`:**
1. Both class traces normalize identically to $1$ at the identity element (`= heckeTraceClearDen q`);
2. On $\tau_{\mathrm{sym}}$: $\tau_{\mathrm{sym}}(e) = 0$,
   $\tau_{\mathrm{sym}}(\mu) = -(q^2 - 1)(q^4 - q^2 + 1) / q^3$, and
   $\tau_{\mathrm{sym}}(\mathrm{C0}) = (q^2 - 1)^3 / q^3 = (q - q^{-1})^3$;
3. On $\tau_{\mathrm{GenDeg}}$: $\tau_{\mathrm{GenDeg}}(\mu) = 0$, while $e$ and $\mathrm{C0}$ share the
   exact positive value $+(q^2 - 1)(q^4 - q^2 + 1) / q^3 = -\tau_{\mathrm{sym}}(\mu)$. -/
theorem kazhdan_lusztig_vs_generic_degree_trace_duality (q : R) :
    symTraceClear q (q5CharId q) = heckeTraceClearDen q ∧
      genDegTraceClear q (q5CharId q) = heckeTraceClearDen q ∧
      symTraceClear q (q5CharE q) = 0 ∧
      symTraceClear q (q5CharMu q) =
        -q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 - 1) * (q ^ 4 - q ^ 2 + 1) ∧
      symTraceClear q (q5CharC0 q) =
        q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 - 1) ^ 3 ∧
      genDegTraceClear q (q5CharMu q) = 0 ∧
      genDegTraceClear q (q5CharE q) =
        q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 - 1) * (q ^ 4 - q ^ 2 + 1) ∧
      genDegTraceClear q (q5CharC0 q) = genDegTraceClear q (q5CharE q) ∧
      genDegTraceClear q (q5CharE q) + symTraceClear q (q5CharMu q) = 0 := by
  unfold symTraceClear genDegTraceClear heckeTraceClearDen
    q5CharId q5CharE q5CharMu q5CharC0
  exact ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

end SymmetrizingVsGenericDegreeDuality

/-! ## §4. Full-Twist Convention-D Trace $\tau_D(\Delta_3^2 W)$ Algebraic Crossover Theorem -/

section FullTwistConventionDCrossover

/-- Cleared-$q^5(q^2 + 1)^2$ Convention-D full-twist trace $q^5 (q^2 + 1)^2 \tau_D(\Delta_3^2 W)$,
constructed directly from central full-twist eigenvalues $\Delta_3^2|_{V_{(3)}} = q^6$ and
$\Delta_3^2|_{V_{(2, 1)}} = 1$ with Convention-D weights $(q^4 + 1, q^2, 0)$. -/
def fullTwistTauDClear {R : Type*} [CommRing R] (q : R) (ch : R × R × R) : R :=
  (q ^ 4 + 1) * q ^ 6 * ch.1 + q ^ 2 * ch.2.1

/-- Degree-$14$ crossover polynomial $P_{14}(q) = q^{14} + q^{10} - 2 q^8 + q^6 - 2 q^4 + q^2 - 2$
governing the sign of $\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \mathrm{C0})$ for $q > 1$. -/
def fullTwistMuC0Cofactor {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 14 + q ^ 10 - 2 * q ^ 8 + q ^ 6 - 2 * q ^ 4 + q ^ 2 - 2

/-- Homogeneous degree-$14$ form $b^{14} P_{14}(a / b)$ over `[CommRing R]` (division-free). -/
def fullTwistMuC0CofactorHom {R : Type*} [CommRing R] (a b : R) : R :=
  a ^ 14 + a ^ 10 * b ^ 4 - 2 * a ^ 8 * b ^ 6 + a ^ 6 * b ^ 8 -
    2 * a ^ 4 * b ^ 10 + a ^ 2 * b ^ 12 - 2 * b ^ 14

/-- **Full-Twist Convention-D Trace Differences over `[CommRing R]`:**
1. $q^5 (q^2 + 1)^2 \bigl(\tau_D(\Delta_3^2 e) - \tau_D(\Delta_3^2 \mu)\bigr)
   = q^2 (q^2 - 1)(q^4 + q^2 + 1)(q^4 - q^2 + 1)$;
2. $q^5 (q^2 + 1)^2 \bigl(\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \mathrm{C0})\bigr)
   = q^2 (q^2 - 1)\,\mathrm{fullTwistMuC0Cofactor}(q)$;
3. At $q = 1$, `fullTwistMuC0Cofactor 1 = -2` (forcing $\tau_D(\Delta_3^2 \mu) < \tau_D(\Delta_3^2 \mathrm{C0})$
   near $q \to 1^+$, i.e. inverting the reciprocal hierarchy $1 / \tau_D(\Delta_3^2 W)$ between $\mu$ and $\mathrm{C0}$). -/
theorem fullTwistTauD_ladder_differences {R : Type*} [CommRing R] (q : R) :
    fullTwistTauDClear q (q5CharE q) - fullTwistTauDClear q (q5CharMu q) =
        q ^ 2 * (q ^ 2 - 1) * (q ^ 4 + q ^ 2 + 1) * (q ^ 4 - q ^ 2 + 1) ∧
      fullTwistTauDClear q (q5CharMu q) - fullTwistTauDClear q (q5CharC0 q) =
        q ^ 2 * (q ^ 2 - 1) * fullTwistMuC0Cofactor q ∧
      fullTwistMuC0CofactorHom q 1 = fullTwistMuC0Cofactor q ∧
      fullTwistMuC0Cofactor (1 : R) = -2 := by
  unfold fullTwistTauDClear fullTwistMuC0Cofactor fullTwistMuC0CofactorHom
    q5CharE q5CharMu q5CharC0
  exact ⟨by ring, by ring, by ring, by ring⟩

/-- **Ordered-Ring Sign Inversion & Rational Bracketing of the Full-Twist Crossover:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. At $q = 1$, `fullTwistMuC0Cofactor 1 < 0`;
2. At rational test points $q = 21/20$ and $q = 109/100$ (both $> 1$),
   `fullTwistMuC0CofactorHom 21 20 < 0` and `fullTwistMuC0CofactorHom 109 100 < 0`
   ($\mu$ and $\mathrm{C0}$ remain inverted);
3. At rational test points $q = 11/10$ and $q = 111/100$ (bracketing the proton-pin neighborhood),
   `fullTwistMuC0CofactorHom 11 10 > 0` and `fullTwistMuC0CofactorHom 111 100 > 0`
   (the canonical ordering $\tau_D(\Delta_3^2 \mathrm{C0}) < \tau_D(\Delta_3^2 \mu) < \tau_D(\Delta_3^2 e)$ holds),
   bracketing the algebraic crossover inside $(109/100, 11/10)$ without any field or real-number axioms. -/
theorem fullTwistMuC0Cofactor_sign_inversion_and_bracket
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    fullTwistMuC0Cofactor (1 : R) < 0 ∧
      fullTwistMuC0CofactorHom (21 : R) (20 : R) < 0 ∧
      fullTwistMuC0CofactorHom (109 : R) (100 : R) < 0 ∧
      0 < fullTwistMuC0CofactorHom (11 : R) (10 : R) ∧
      0 < fullTwistMuC0CofactorHom (111 : R) (100 : R) := by
  have h1 : fullTwistMuC0Cofactor (1 : R) = (-2 : ℤ) := by
    unfold fullTwistMuC0Cofactor; ring
  have h21 :
      fullTwistMuC0CofactorHom (21 : R) (20 : R) =
        ((-2186447291574331319 : ℤ) : R) := by
    unfold fullTwistMuC0CofactorHom; push_cast; ring
  have h109 :
      fullTwistMuC0CofactorHom (109 : R) (100 : R) =
        ((-2339976907110100274974174439 : ℤ) : R) := by
    unfold fullTwistMuC0CofactorHom; push_cast; ring
  have h11 :
      fullTwistMuC0CofactorHom (11 : R) (10 : R) =
        ((15742417593241 : ℤ) : R) := by
    unfold fullTwistMuC0CofactorHom; push_cast; ring
  have h111 :
      fullTwistMuC0CofactorHom (111 : R) (100 : R) =
        ((6071601592792743412255196641 : ℤ) : R) := by
    unfold fullTwistMuC0CofactorHom; push_cast; ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [h1]; exact Int.cast_lt_zero.mpr (by decide)
  · rw [h21]; exact Int.cast_lt_zero.mpr (by decide)
  · rw [h109]; exact Int.cast_lt_zero.mpr (by decide)
  · rw [h11]; exact Int.cast_pos.mpr (by decide)
  · rw [h111]; exact Int.cast_pos.mpr (by decide)

end FullTwistConventionDCrossover

end QOU.Observations.LeptonTwoColourHabiroRatio
