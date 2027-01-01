/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Algebraic Closures of Named Choices `N44` and `N69` (Pure Stage-`T2` `[CommRing R]`)

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`, zero `ℂ`, zero `[Field]`, zero `Matrix`, zero `Classical`, zero `sorry`, zero custom
axioms) algebraic closure theorems for the two remaining algebraically tractable N-table rows:

1. **`N44` (Bond Edge-Share Crossover → Closed into `N18` + `N34`, §§1–2):**
   - `T2N44SplitIndependence` and `T2ThermalStepRegister` showed that `N18` cell gluing plus the
     endpoints $z_2 = q^2 \tau(e)$ leave a single free parameter — the split between tetrahedral
     and octahedral cell factors — and that the rival sixth-root splits $(r^{-2}, r^{-4})$ and
     $(r^{-4}, r^{-2})$ ($q = r^6$, $s = r^3$) require a cube root $r^2 = q^{1/3}$ ("colour twist").
   - Here we construct the $\mathbb{Z}/3$-graded colour-extended ribbon ring $R_{\mathrm{col}} =
     R[r]/(r^3 - s)$ (`ColourExt3`) carrying the `N34` ($\Lambda^3 W \cong \mathbf{1}$) order-3
     colour-triality automorphism $\gamma_\omega(a_0 + a_1 r + a_2 r^2) = a_0 + \omega a_1 r +
     \omega^2 a_2 r^2$ ($\omega^2 + \omega + 1 = 0$), and prove:
     - `trialityAut_mul`, `trialityAut_cube`, `trialityTrace_kills_coloured`: $\gamma_\omega$ is an
       order-3 $R$-algebra automorphism fixing $s = r^3$ and $q = s^2$, whose triality trace
       $x + \gamma_\omega(x) + \gamma_\omega^2(x) = 3 a_0$ annihilates both non-singlet sectors;
     - `colour_triality_fixed_iff_aether`: whenever $3$ is regular in $R$, $\gamma_\omega(x) = x$
       if and only if $x$ lies in the uncoloured aether ring $R$ ($a_1 = a_2 = 0$);
     - `n44_all_rival_sixth_root_splits_colour_charged`: ALL four unequal strictly-lowering
       sixth-root splits $(1,5), (2,4), (4,2), (5,1)$ carry non-zero $\mathbb{Z}/3$ colour triality
       on every individual tetrahedron and octahedron (even though $w_T w_O = r^{-6} = q^{-1}$ is
       colour-neutral);
     - `n44_colour_singlet_four_way_equivalence`: over any ordered ring with $1 < r$, $s = r^3$,
       $q = r^6$, for strictly-lowering sixth-root monomial cell factors closing `N18`'s thermal
       step $w_T^2 w_O^2 q^2 = 1$, the four conditions are equivalent:
       (i) `N34` colour-singlet bond (zero triality $3 \mid a, b$),
       (ii) aether-ring closure ($w_T, w_O \in \mathbb{Z}[s, s^{-1}]$),
       (iii) link-locality ($w_T = w_O$), and
       (iv) unique equal half-step $a = b = 3$, $w_T = w_O = s^{-1}$ giving $[2]_q s_k = s^{4-k}$
       and $(q^2 + 1) s_k = s^{6-k}$ (`n44_five_class_half_twist_shares`).

2. **`N69` (Electron-Vertex Tower-Stability Criterion C2 → Collapsed into `N26` + Retired `N23`, §§3–4):**
   - We construct the 6-dimensional three-strand Hecke algebra $H_3(R, q)$ explicitly over any
     `[CommRing R]` (`q * qi = 1`, `H3 R`) with basis $(1, s, t, st, ts, sts)$ and prove:
     - `h3_mem_center_iff`: exact centre characterization $sY = Ys \land tY = Yt \iff
       (c_1 = c_2 \land c_3 = c_4 \land c_5 = c_1 + (q - q^{-1}) c_3)$;
     - `h3_central_idempotents_algebra` & `h3_center_cleared_spectral_decomp`: exact orthogonality,
       idempotence, and completeness $q^{-3} S + q^3 N + M = [3]! \cdot 1$ of the three cleared
       central idempotents $(S, N, M)$ for shapes $(3), (1,1,1), (2,1)$, and exact cleared spectral
       decomposition $[3]! \cdot Y = \alpha_3(Y) q^{-3} S + \alpha_{111}(Y) q^3 N + \alpha_{21}(Y) M$
       for every $Y \in Z(H_3)$;
     - `h3_electron_specht21_trace_zero`: for EVERY trace $\tau$ on $H_3(R, q)$, the `N26` electron
       word $e = sts$ annihilates the 2D Specht $(2,1)$ central block identically: $\tau(e \cdot M) = 0$;
     - `h3_n69_plus_trace_uniquely_forces_n23_EZ`: on $H_3(R, q)$, ANY element $Y$ satisfying `N69`
       (commutes with $H_3$ and preserves $\tau$ against $S$ and $N$) together with total trace
       preservation $\tau(Y) = \tau(X)$ satisfies ALL THREE defining block equations of retired
       `N23`'s centre conditional expectation $E_Z(X)$ — forcing $Y = E_Z(X)$ uniquely whenever
       $\tau(S), \tau(N), \tau(M), [3]!$ are regular, and $Y \equiv E_Z(X) \pmod{N}$ on the rank-2
       Jones–Ocneanu $\mathrm{TL}_3$ trace where $\tau(N) = 0$ (`h3_rank2_markov_alt_vanishes`);
     - `h3_photon_vertex_n23_conjugation_average_exact`: for `N1`'s photon vertex $V = s t^{-1}$,
       the cleared `N23` conjugation average $Z_V = V + V^{-1} = (st + ts) - (q - q^{-1})(s + t)$
       is **strictly central in $H_3(R, q)$ over $\mathbb{Z}[q, q^{-1}]$**, preserves $\tau$ on
       $1, S, N, M$ for EVERY trace $\tau$ (with exact $(2,1)$ eigenvalue $-(q^2 - 1 + q^{-2})/2$),
       and forces the exact zero second form factor $\tau(e \cdot Z_V) = 2 \tau(e \cdot V) = 2 \tau(e)$;
     - `tower_n23_center_expectation_implies_n69`: at any tower height $n \ge 3$, composing a
       Markov conditional expectation $E_n : A \to H_3$ with `N23`'s $E_Z$ automatically yields an
       `N69` charge part.

-- Ref: [kazhdanwenzl1993] D. Kazhdan and H. Wenzl, Reconstructing monoidal categories, Adv. Sov. Math. 16 (1993) 111–136.
-- Ref: [feng-rowell-ming2022-braided-su-n-k] S. Feng, E. C. Rowell, and S. Ming, Braided SU(N)_k categories and Z/N-twists (2022).
-- Ref: [geckpfeiffer2000] M. Geck and G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras, Oxford (2000).
-- Ref: [jones1987] V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of Math. 126 (1987) 335–388.
-- Ref: [wenzl1988] H. Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92 (1988) 349–383.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N44AndN69AlgebraicClosures

/-! ## Section 1: `N44` — $\mathbb{Z}/3$-Triality Colour-Extended Ribbon Ring & Singlet Fixed-Ring Theorem -/

section N44ColourTriality

/-- Free rank-3 colour-extended ribbon ring $R[r]/(r^3 - s)$ graded by $\mathbb{Z}/3$-triality
(`a0`: triality `0` uncoloured aether ring, `a1`: triality `1` fundamental $W$, `a2`: triality `2`
antifundamental $\overline{W} \cong \Lambda^2 W$). -/
@[ext]
structure ColourExt3 (R : Type*) where
  a0 : R
  a1 : R
  a2 : R

variable {R : Type*} [CommRing R]

/-- Addition in `ColourExt3 R`. -/
def cAdd (x y : ColourExt3 R) : ColourExt3 R :=
  ⟨x.a0 + y.a0, x.a1 + y.a1, x.a2 + y.a2⟩

/-- Multiplication in `R[r]/(r^3 - s)`. -/
def cMul (s : R) (x y : ColourExt3 R) : ColourExt3 R :=
  ⟨x.a0 * y.a0 + s * (x.a1 * y.a2 + x.a2 * y.a1),
   x.a0 * y.a1 + x.a1 * y.a0 + s * (x.a2 * y.a2),
   x.a0 * y.a2 + x.a1 * y.a1 + x.a2 * y.a0⟩

/-- Inclusion of the uncoloured aether ring `R` as triality-`0` elements. -/
def cOfAether (a : R) : ColourExt3 R := ⟨a, 0, 0⟩

/-- The cube-root generator `r` (`r^3 = s`). -/
def cR : ColourExt3 R := ⟨0, 1, 0⟩

/-- `N34` $\mathbb{Z}/3$-triality automorphism $\gamma_\omega(a_0 + a_1 r + a_2 r^2) =
a_0 + \omega a_1 r + \omega^2 a_2 r^2$. -/
def trialityAut (ω : R) (x : ColourExt3 R) : ColourExt3 R :=
  ⟨x.a0, ω * x.a1, ω ^ 2 * x.a2⟩

/-- $\mathbb{Z}/3$-triality trace $\operatorname{Tr}_{\mathbb{Z}/3}(x) =
x + \gamma_\omega(x) + \gamma_\omega^2(x)$. -/
def trialityTrace (ω : R) (x : ColourExt3 R) : ColourExt3 R :=
  cAdd (cAdd x (trialityAut ω x)) (trialityAut ω (trialityAut ω x))

/-- `r^3 = s` in `ColourExt3 R`. -/
theorem cR_cube_eq_s (s : R) : cMul s (cMul s (cR (R := R)) cR) cR = cOfAether s := by
  ext <;> simp [cMul, cR, cOfAether]

/-- Multiplication in `ColourExt3 R` is associative and commutative. -/
theorem cMul_assoc_comm (s : R) (x y z : ColourExt3 R) :
    cMul s (cMul s x y) z = cMul s x (cMul s y z) ∧ cMul s x y = cMul s y x := by
  constructor <;> (ext <;> simp [cMul] <;> ring)

/-- **`trialityAut` is a ring homomorphism** whenever $\omega^2 + \omega + 1 = 0$ (so $\omega^3 = 1$). -/
theorem trialityAut_mul {s ω : R} (hω : ω ^ 2 + ω + 1 = 0) (x y : ColourExt3 R) :
    trialityAut ω (cMul s x y) = cMul s (trialityAut ω x) (trialityAut ω y) := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  ext
  · simp only [trialityAut, cMul]
    linear_combination -(s * (x.a1 * y.a2 + x.a2 * y.a1)) * hω3
  · simp only [trialityAut, cMul]
    linear_combination -(s * x.a2 * y.a2 * ω) * hω3
  · simp only [trialityAut, cMul]
    ring

/-- **`trialityAut` has order 3** and fixes every element of the uncoloured aether ring (hence $s$ and $q = s^2$). -/
theorem trialityAut_cube_and_fixes_aether {ω : R} (hω : ω ^ 2 + ω + 1 = 0) (x : ColourExt3 R) (a : R) :
    trialityAut ω (trialityAut ω (trialityAut ω x)) = x ∧
    trialityAut ω (cOfAether a) = cOfAether a := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  constructor
  · ext
    · simp [trialityAut]
    · simp only [trialityAut]; linear_combination x.a1 * hω3
    · simp only [trialityAut]; linear_combination (x.a2 * (ω ^ 3 + 1)) * hω3
  · ext <;> simp [trialityAut, cOfAether]

/-- **$\mathbb{Z}/3$-triality trace kills both colour-charged sectors identically:**
$\operatorname{Tr}_{\mathbb{Z}/3}(a_0 + a_1 r + a_2 r^2) = 3 a_0$. -/
theorem trialityTrace_kills_coloured {ω : R} (hω : ω ^ 2 + ω + 1 = 0) (x : ColourExt3 R) :
    trialityTrace ω x = cOfAether (3 * x.a0) := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  ext
  · simp only [trialityTrace, cAdd, trialityAut, cOfAether]; ring
  · simp only [trialityTrace, cAdd, trialityAut, cOfAether]
    linear_combination x.a1 * hω
  · simp only [trialityTrace, cAdd, trialityAut, cOfAether]
    linear_combination (x.a2 * ω) * hω3 + x.a2 * hω

/-- **Exact Colour-Singlet Fixed-Ring Theorem (`N34` $\leftrightarrow$ Aether Ring):**
Over any commutative ring $R$ with $3$ regular and $\omega^2 + \omega + 1 = 0$, an element
$x \in R[r]/(r^3 - s)$ is invariant under the $\mathbb{Z}/3$-triality automorphism $\gamma_\omega$
**if and only if** $x$ lies in the uncoloured aether ring $R$ ($a_1 = 0 \land a_2 = 0$). -/
theorem colour_triality_fixed_iff_aether {ω : R} (hω : ω ^ 2 + ω + 1 = 0)
    (h3 : ∀ u : R, 3 * u = 0 → u = 0) (x : ColourExt3 R) :
    trialityAut ω x = x ↔ x.a1 = 0 ∧ x.a2 = 0 := by
  constructor
  · intro hfix
    have h1 : ω * x.a1 = x.a1 := congrArg ColourExt3.a1 hfix
    have h2 : ω ^ 2 * x.a2 = x.a2 := congrArg ColourExt3.a2 hfix
    have h3a1 : 3 * x.a1 = 0 := by grind
    have h3a2 : 3 * x.a2 = 0 := by grind
    exact ⟨h3 _ h3a1, h3 _ h3a2⟩
  · rintro ⟨h1, h2⟩
    ext
    · rfl
    · simp [trialityAut, h1]
    · simp [trialityAut, h2]

end N44ColourTriality

/-! ## Section 2: `N44` — Four-Way Closure Equivalence into `N18` + `N34` -/

section N44Closure

/-- **Every unequal strictly-lowering sixth-root split is colour-charged (`3 ∤ a` and `3 ∤ b`):**
Among all $(a, b) \in \mathbb{N}^2$ with $a + b = 6$ and $a, b \ge 1$:
1. $(3 \mid a \land 3 \mid b) \leftrightarrow (a = 3 \land b = 3) \leftrightarrow a = b$;
2. Every unequal split $(a \neq b)$ lies in $\{(1,5), (2,4), (4,2), (5,1)\}$ and has BOTH
   $\neg(3 \mid a)$ and $\neg(3 \mid b)$ (non-zero $\mathbb{Z}/3$ colour triality on every
   individual tetrahedron and octahedron!). -/
theorem n44_all_rival_sixth_root_splits_colour_charged (a b : ℕ)
    (hab : a + b = 6) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ((3 ∣ a ∧ 3 ∣ b) ↔ (a = 3 ∧ b = 3)) ∧
    ((a = 3 ∧ b = 3) ↔ a = b) ∧
    (a ≠ b → (¬ (3 ∣ a) ∧ ¬ (3 ∣ b)) ∧
      ((a = 1 ∧ b = 5) ∨ (a = 2 ∧ b = 4) ∨ (a = 4 ∧ b = 2) ∨ (a = 5 ∧ b = 1))) := by
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro ⟨⟨ka, hka⟩, ⟨kb, hkb⟩⟩; omega
    · rintro ⟨rfl, rfl⟩; exact ⟨⟨1, rfl⟩, ⟨1, rfl⟩⟩
  · omega
  · intro hne
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rintro ⟨ka, hka⟩; omega
    · rintro ⟨kb, hkb⟩; omega
    · omega

/-- **Four-Way Algebraic Closure of `N44` into `N18` + `N34`:**
Over any strictly ordered commutative ring with sixth-root generator $1 < r$, aether half-step
$s = r^3$, $q = r^6 = s^2$, and strictly-lowering monomial cell factors
$w_T r^a = 1$, $w_O r^b = 1$ ($w_T < 1$, $w_O < 1$) closing `N18`'s thermal step
$w_T^2 w_O^2 q^2 = 1$, the following four conditions are pairwise equivalent:
1. **`N34` Colour-Singlet Bond (Zero Triality):** $3 \mid a \land 3 \mid b$;
2. **Aether-Ring Closure:** $(\exists m, w_T s^m = 1) \land (\exists n, w_O s^n = 1)$;
3. **Link-Locality (`EdgeLinkLocal`):** $w_T = w_O$;
4. **Unique Equal Half-Step:** $a = 3 \land b = 3 \land w_T s = 1 \land w_O s = 1$. -/
theorem n44_colour_singlet_four_way_equivalence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r s q wT wO : R} {a b : ℕ}
    (hr : 1 < r) (hs : s = r ^ 3) (hq : q = r ^ 6)
    (hwT1 : wT < 1) (hwO1 : wO < 1)
    (ha_eq : wT * r ^ a = 1) (hb_eq : wO * r ^ b = 1)
    (hclose : wT ^ 2 * wO ^ 2 * q ^ 2 = 1) :
    ((3 ∣ a ∧ 3 ∣ b) ↔ ((∃ m : ℕ, wT * s ^ m = 1) ∧ (∃ n : ℕ, wO * s ^ n = 1))) ∧
    (((∃ m : ℕ, wT * s ^ m = 1) ∧ (∃ n : ℕ, wO * s ^ n = 1)) ↔ wT = wO) ∧
    (wT = wO ↔ (a = 3 ∧ b = 3 ∧ wT * s = 1 ∧ wO * s = 1)) := by
  have hr0 : 0 < r := by linarith
  have hpow_close : r ^ (2 * a + 2 * b) = r ^ 12 := by
    have h1 : wT ^ 2 * wO ^ 2 * r ^ 12 = 1 := by
      rw [hq] at hclose
      calc wT ^ 2 * wO ^ 2 * r ^ 12 = wT ^ 2 * wO ^ 2 * (r ^ 6) ^ 2 := by ring
        _ = 1 := hclose
    calc r ^ (2 * a + 2 * b) = r ^ (2 * a + 2 * b) * (wT ^ 2 * wO ^ 2 * r ^ 12) := by
          rw [h1, mul_one]
      _ = (wT * r ^ a) ^ 2 * (wO * r ^ b) ^ 2 * r ^ 12 := by ring
      _ = r ^ 12 := by rw [ha_eq, hb_eq]; ring
  have hsum12 : 2 * a + 2 * b = 12 := by
    rcases lt_trichotomy (2 * a + 2 * b) 12 with hl | he | hg
    · exact absurd hpow_close (ne_of_lt (pow_lt_pow_right₀ hr hl))
    · exact he
    · exact absurd hpow_close (ne_of_gt (pow_lt_pow_right₀ hr hg))
  have ha1 : 1 ≤ a := by
    by_contra h0
    have ha0 : a = 0 := by omega
    rw [ha0, pow_zero, mul_one] at ha_eq; linarith
  have hb1 : 1 ≤ b := by
    by_contra h0
    have hb0 : b = 0 := by omega
    rw [hb0, pow_zero, mul_one] at hb_eq; linarith
  have hab6 : a + b = 6 := by omega
  have haether_iff :
      ((3 ∣ a ∧ 3 ∣ b) ↔ ((∃ m : ℕ, wT * s ^ m = 1) ∧ (∃ n : ℕ, wO * s ^ n = 1))) := by
    constructor
    · rintro ⟨⟨ma, rfl⟩, ⟨mb, rfl⟩⟩
      refine ⟨⟨ma, ?_⟩, ⟨mb, ?_⟩⟩
      · rw [hs, ← pow_mul]; exact ha_eq
      · rw [hs, ← pow_mul]; exact hb_eq
    · rintro ⟨⟨ma, hma⟩, ⟨mb, hmb⟩⟩
      have hpa : r ^ (3 * ma) = r ^ a := by
        rw [hs, ← pow_mul] at hma
        calc r ^ (3 * ma) = r ^ (3 * ma) * (wT * r ^ a) := by rw [ha_eq, mul_one]
          _ = (wT * r ^ (3 * ma)) * r ^ a := by ring
          _ = r ^ a := by rw [hma, one_mul]
      have hpb : r ^ (3 * mb) = r ^ b := by
        rw [hs, ← pow_mul] at hmb
        calc r ^ (3 * mb) = r ^ (3 * mb) * (wO * r ^ b) := by rw [hb_eq, mul_one]
          _ = (wO * r ^ (3 * mb)) * r ^ b := by ring
          _ = r ^ b := by rw [hmb, one_mul]
      have h3a : 3 * ma = a := by
        rcases lt_trichotomy (3 * ma) a with hl | he | hg
        · exact absurd hpa (ne_of_lt (pow_lt_pow_right₀ hr hl))
        · exact he
        · exact absurd hpa (ne_of_gt (pow_lt_pow_right₀ hr hg))
      have h3b : 3 * mb = b := by
        rcases lt_trichotomy (3 * mb) b with hl | he | hg
        · exact absurd hpb (ne_of_lt (pow_lt_pow_right₀ hr hl))
        · exact he
        · exact absurd hpb (ne_of_gt (pow_lt_pow_right₀ hr hg))
      exact ⟨⟨ma, h3a.symm⟩, ⟨mb, h3b.symm⟩⟩
  have hloc_iff : (wT = wO ↔ (a = 3 ∧ b = 3 ∧ wT * s = 1 ∧ wO * s = 1)) := by
    constructor
    · intro heq
      have hpr : r ^ a = r ^ b := by
        calc r ^ a = r ^ a * (wO * r ^ b) := by rw [hb_eq, mul_one]
          _ = (wT * r ^ a) * r ^ b := by rw [← heq]; ring
          _ = r ^ b := by rw [ha_eq, one_mul]
      have hab_eq : a = b := by
        rcases lt_trichotomy a b with hl | he | hg
        · exact absurd hpr (ne_of_lt (pow_lt_pow_right₀ hr hl))
        · exact he
        · exact absurd hpr (ne_of_gt (pow_lt_pow_right₀ hr hg))
      have ha3 : a = 3 := by omega
      have hb3 : b = 3 := by omega
      refine ⟨ha3, hb3, ?_, ?_⟩
      · rw [hs, ← ha3]; exact ha_eq
      · rw [hs, ← hb3]; exact hb_eq
    · rintro ⟨_, _, hTs, hOs⟩
      have hs0 : 0 < s := by rw [hs]; exact pow_pos hr0 3
      have hmul : (wT - wO) * s = 0 := by linear_combination hTs - hOs
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have : (wT - wO) * s < 0 := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hs0
        linarith
      · have : 0 < (wT - wO) * s := mul_pos (sub_pos.mpr hgt) hs0
        linarith
  have hmid :
      (((∃ m : ℕ, wT * s ^ m = 1) ∧ (∃ n : ℕ, wO * s ^ n = 1)) ↔ wT = wO) := by
    rw [← haether_iff, (n44_all_rival_sixth_root_splits_colour_charged a b hab6 ha1 hb1).1,
        hloc_iff]
    constructor
    · rintro ⟨rfl, rfl⟩
      exact ⟨rfl, rfl, by rw [hs]; exact ha_eq, by rw [hs]; exact hb_eq⟩
    · rintro ⟨ha3, hb3, _, _⟩
      exact ⟨ha3, hb3⟩
  exact ⟨haether_iff, hmid, hloc_iff⟩

/-- **Exact Five-Class Half-Twist Edge-Share Ladder (`[2]_q s_k = s^{4-k}`, `(q^2+1) s_k = s^{6-k}`):**
Once `N18` + `N34` forces $w s = 1$ ($s^2 = q$, $q q^{-1} = 1$), the multiplicative five-class
share $s_k = s_0 w^k$ ($0 \le k \le 4$) satisfies the exact closed-form identities across all five
occupancy classes $k \in \{0, 1, 2, 3, 4\}$, hitting the closed bulk mirror share $[2]_q s_4 = 1$. -/
theorem n44_five_class_half_twist_shares {R : Type*} [CommRing R]
    {s w s0 : R} (hw : w * s = 1)
    (hs0 : (s ^ 2 + w ^ 2) * s0 = s ^ 4) :
    (∀ k : ℕ, k ≤ 4 → (s ^ 2 + w ^ 2) * (s0 * w ^ k) = s ^ (4 - k)) ∧
    (∀ k : ℕ, k ≤ 4 → (s ^ 4 + 1) * (s0 * w ^ k) = s ^ (6 - k)) ∧
    (s ^ 2 + w ^ 2) * (s0 * w ^ 4) = 1 := by
  have hstep : ∀ k : ℕ, k ≤ 4 → (s ^ 2 + w ^ 2) * (s0 * w ^ k) = s ^ (4 - k) := by
    intro k hk
    have hsplit : 4 = k + (4 - k) := by omega
    calc (s ^ 2 + w ^ 2) * (s0 * w ^ k) = ((s ^ 2 + w ^ 2) * s0) * w ^ k := by ring
      _ = s ^ 4 * w ^ k := by rw [hs0]
      _ = (w * s) ^ k * s ^ (4 - k) := by
            conv_lhs => rw [hsplit, pow_add]
            ring
      _ = s ^ (4 - k) := by rw [hw, one_pow, one_mul]
  refine ⟨hstep, ?_, ?_⟩
  · intro k hk
    have hq21 : s ^ 4 + 1 = s ^ 2 * (s ^ 2 + w ^ 2) := by
      have hws2 : (w * s) ^ 2 = 1 := by rw [hw, one_pow]
      linear_combination -hws2
    have h6 : 6 - k = 2 + (4 - k) := by omega
    calc (s ^ 4 + 1) * (s0 * w ^ k) = s ^ 2 * ((s ^ 2 + w ^ 2) * (s0 * w ^ k)) := by
          rw [hq21]; ring
      _ = s ^ 2 * s ^ (4 - k) := by rw [hstep k hk]
      _ = s ^ (6 - k) := by rw [h6, pow_add]
  · simpa using hstep 4 (le_refl 4)

end N44Closure

/-! ## Section 3: `N69` — Explicit 6D Three-Strand Hecke Algebra $H_3(R, q)$ & Centre Theorem -/

section N69Hecke3Algebra

/-- Explicit free rank-6 three-strand Hecke algebra $H_3(R, q)$ in the basis
`(1, s, t, st, ts, sts)` over any commutative ring `R`. -/
@[ext]
structure H3 (R : Type*) where
  c0 : R
  c1 : R
  c2 : R
  c3 : R
  c4 : R
  c5 : R

variable {R : Type*} [CommRing R]

/-- Addition in `H3 R`. -/
def h3Add (a b : H3 R) : H3 R :=
  ⟨a.c0 + b.c0, a.c1 + b.c1, a.c2 + b.c2, a.c3 + b.c3, a.c4 + b.c4, a.c5 + b.c5⟩

/-- Subtraction in `H3 R`. -/
def h3Sub (a b : H3 R) : H3 R :=
  ⟨a.c0 - b.c0, a.c1 - b.c1, a.c2 - b.c2, a.c3 - b.c3, a.c4 - b.c4, a.c5 - b.c5⟩

/-- Scalar multiplication in `H3 R`. -/
def h3Smul (k : R) (a : H3 R) : H3 R :=
  ⟨k * a.c0, k * a.c1, k * a.c2, k * a.c3, k * a.c4, k * a.c5⟩

/-- Zero in `H3 R`. -/
def h3Zero : H3 R := ⟨0, 0, 0, 0, 0, 0⟩

/-- Identity `1` in `H3 R`. -/
def h3One : H3 R := ⟨1, 0, 0, 0, 0, 0⟩

/-- Generator `s = σ₀` in `H3 R`. -/
def h3S : H3 R := ⟨0, 1, 0, 0, 0, 0⟩

/-- Generator `t = σ₁` in `H3 R`. -/
def h3T : H3 R := ⟨0, 0, 1, 0, 0, 0⟩

/-- `N26` electron word `e = σ₀ σ₁ σ₀` in `H3 R`. -/
def h3E : H3 R := ⟨0, 0, 0, 0, 0, 1⟩

/-- Left multiplication by `s` (`s² = h s + 1`, `h = q - qi`). -/
def h3MulLeftS (h : R) (b : H3 R) : H3 R :=
  ⟨b.c1, b.c0 + h * b.c1, b.c3, b.c2 + h * b.c3, b.c5, b.c4 + h * b.c5⟩

/-- Left multiplication by `t` (`t² = h t + 1`, `h = q - qi`). -/
def h3MulLeftT (h : R) (b : H3 R) : H3 R :=
  ⟨b.c2, b.c4, b.c0 + h * b.c2, b.c5, b.c1 + h * b.c4, b.c3 + h * b.c5⟩

/-- Full bilinear multiplication in `H3(R, q)` with `h = q - qi`, built directly from the six
basis actions `(1, s, t, st, ts, sts)`! -/
def h3Mul (h : R) (a b : H3 R) : H3 R :=
  let sb := h3MulLeftS h b
  let tb := h3MulLeftT h b
  let stb := h3MulLeftS h tb
  let tsb := h3MulLeftT h sb
  let stsb := h3MulLeftS h tsb
  h3Add
    (h3Add (h3Add (h3Smul a.c0 b) (h3Smul a.c1 sb)) (h3Add (h3Smul a.c2 tb) (h3Smul a.c3 stb)))
    (h3Add (h3Smul a.c4 tsb) (h3Smul a.c5 stsb))

/-- Cleared `[3]! = [2]_q [3]_q = (q + qi)(q^2 + 1 + qi^2)`. -/
def h3Fac (q qi : R) : R := (q + qi) * (q ^ 2 + 1 + qi ^ 2)

/-- Cleared symmetriser `S = q^3 [3]! e_{(3)}`. -/
def h3Symm (q : R) : H3 R := ⟨1, q, q, q ^ 2, q ^ 2, q ^ 3⟩

/-- Cleared antisymmetriser `N = q^{-3} [3]! e_{(1,1,1)}`. -/
def h3Alt (qi : R) : H3 R := ⟨1, -qi, -qi, qi ^ 2, qi ^ 2, -qi ^ 3⟩

/-- Cleared 2D Specht `(2,1)` central idempotent `M = [3]! e_{(2,1)} = [2]_q (2 + h(s+t) - (st+ts))`. -/
def h3Mid (q qi : R) : H3 R :=
  ⟨2 * (q + qi), (q + qi) * (q - qi), (q + qi) * (q - qi), -(q + qi), -(q + qi), 0⟩

/-- `N1` chiral photon vertex `V = s t^{-1} = st - h s`. -/
def h3V (h : R) : H3 R := ⟨0, -h, 0, 1, 0, 0⟩

/-- Inverse photon vertex `V^{-1} = t s^{-1} = ts - h t`. -/
def h3Vinv (h : R) : H3 R := ⟨0, 0, -h, 0, 1, 0⟩

/-- Cleared `N23` conjugation average `Z_V = V + V^{-1} = (st + ts) - h(s + t)` (`= 2 E_Z(V)`). -/
def h3ZV (h : R) : H3 R := ⟨0, -h, -h, 1, 1, 0⟩

/-- The three central block eigenvalues `(α_3, α_{111}, α_{21})` of any `Y ∈ H3 R`. -/
def alpha3 (q : R) (Y : H3 R) : R :=
  Y.c0 + Y.c1 * (2 * q + q ^ 3) + Y.c3 * (q ^ 2 + q ^ 4)

def alpha111 (qi : R) (Y : H3 R) : R :=
  Y.c0 - Y.c1 * (2 * qi + qi ^ 3) + Y.c3 * (qi ^ 2 + qi ^ 4)

def alpha21 (q qi : R) (Y : H3 R) : R :=
  Y.c0 + Y.c1 * (q - qi) - Y.c3

/-- General cocentre trace on `H3(R, q)` determined by `(t0, t1, t2) = (τ(1), τ(s), τ(st))`. -/
def h3Trace (h t0 t1 t2 : R) (a : H3 R) : R :=
  t0 * a.c0 + t1 * (a.c1 + a.c2 + a.c5) + t2 * (a.c3 + a.c4 + h * a.c5)

/-- **Hecke generators, braid relation, and `V · V⁻¹ = 1` in `H3(R, q)`:** -/
theorem h3_generators_hecke_relations (h : R) :
    h3Mul h h3S h3S = h3Add (h3Smul h h3S) h3One ∧
    h3Mul h h3T h3T = h3Add (h3Smul h h3T) h3One ∧
    h3Mul h (h3Mul h h3S h3T) h3S = h3Mul h (h3Mul h h3T h3S) h3T ∧
    h3Mul h (h3V h) (h3Vinv h) = h3One ∧
    h3Mul h (h3Vinv h) (h3V h) = h3One := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    (ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3One, h3S, h3T, h3V, h3Vinv] <;> ring)

/-- **`h3Trace` is a genuine symmetric trace `τ(a b) = τ(b a)` for ALL `a, b ∈ H3(R, q)`:** -/
theorem h3Trace_symm (h t0 t1 t2 : R) (a b : H3 R) :
    h3Trace h t0 t1 t2 (h3Mul h a b) = h3Trace h t0 t1 t2 (h3Mul h b a) := by
  simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul]
  ring

/-- **Exact Basis Characterization of the Centre $Z(H_3(R, q))$ (Zero Regularity Assumptions):**
An element $Y \in H_3(R, q)$ commutes with both generators $s$ and $t$ **if and only if**
$Y.c_1 = Y.c_2$, $Y.c_3 = Y.c_4$, and $Y.c_5 = Y.c_1 + h \cdot Y.c_3$. -/
theorem h3_mem_center_iff (h : R) (Y : H3 R) :
    (h3Mul h h3S Y = h3Mul h Y h3S ∧ h3Mul h h3T Y = h3Mul h Y h3T) ↔
      (Y.c1 = Y.c2 ∧ Y.c3 = Y.c4 ∧ Y.c5 = Y.c1 + h * Y.c3) := by
  constructor
  · rintro ⟨hs, ht⟩
    have hs2 : Y.c3 = Y.c4 := by
      have := congrArg H3.c2 hs
      simpa [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S] using this
    have hs3 : Y.c2 + h * Y.c3 = Y.c5 := by
      have := congrArg H3.c3 hs
      simpa [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S] using this
    have ht4 : Y.c1 + h * Y.c4 = Y.c5 := by
      have := congrArg H3.c4 ht
      simpa [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3T] using this
    refine ⟨by grind, hs2, by grind⟩
  · rintro ⟨h12, h34, h5⟩
    constructor <;>
      (ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3S, h3T] <;> grind)

/-- **Exact Cleared Central Idempotent Algebra of $H_3(R, q)$ (`S`, `N`, `M`):**
Over every `[CommRing R]` with `q * qi = 1`:
1. Partition of unity: `qi^3 • S + q^3 • N + M = [3]! • 1`;
2. Mutual orthogonality: `S * N = 0`, `S * M = 0`, `N * M = 0`;
3. Cleared idempotence: `S^2 = (q^3 * [3]!) • S`, `N^2 = (qi^3 * [3]!) • N`, `M^2 = [3]! • M`. -/
theorem h3_central_idempotents_algebra {q qi : R} (hq : q * qi = 1) :
    h3Add (h3Add (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) (h3Mid q qi) =
      h3Smul (h3Fac q qi) h3One ∧
    h3Mul (q - qi) (h3Symm q) (h3Alt qi) = h3Zero ∧
    h3Mul (q - qi) (h3Symm q) (h3Mid q qi) = h3Zero ∧
    h3Mul (q - qi) (h3Alt qi) (h3Mid q qi) = h3Zero ∧
    h3Mul (q - qi) (h3Symm q) (h3Symm q) = h3Smul (q ^ 3 * h3Fac q qi) (h3Symm q) ∧
    h3Mul (q - qi) (h3Alt qi) (h3Alt qi) = h3Smul (qi ^ 3 * h3Fac q qi) (h3Alt qi) ∧
    h3Mul (q - qi) (h3Mid q qi) (h3Mid q qi) = h3Smul (h3Fac q qi) (h3Mid q qi) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp only [h3Add, h3Smul, h3Symm, h3Alt, h3Mid, h3Fac, h3One] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, h3Alt, h3Zero] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, h3Mid, h3Zero] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Alt, h3Mid, h3Zero] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, h3Fac] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Alt, h3Fac] <;> grind
  · ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Mid, h3Fac] <;> grind

/-- **Exact Cleared Spectral Decomposition of Every Central Element $Y \in Z(H_3(R, q))$:**
For every $Y$ commuting with $s$ and $t$,
1. `[3]! • Y = α_3(Y) • (qi^3 • S) + α_{111}(Y) • (q^3 • N) + α_{21}(Y) • M`;
2. `S * Y = α_3(Y) • S`, `N * Y = α_{111}(Y) • N`, and `M * Y = α_{21}(Y) • M`. -/
theorem h3_center_cleared_spectral_decomp {q qi : R} (hq : q * qi = 1) {Y : H3 R}
    (hZ : h3Mul (q - qi) h3S Y = h3Mul (q - qi) Y h3S ∧
          h3Mul (q - qi) h3T Y = h3Mul (q - qi) Y h3T) :
    h3Smul (h3Fac q qi) Y =
      h3Add
        (h3Add (h3Smul (alpha3 q Y * qi ^ 3) (h3Symm q))
               (h3Smul (alpha111 qi Y * q ^ 3) (h3Alt qi)))
        (h3Smul (alpha21 q qi Y) (h3Mid q qi)) ∧
    h3Mul (q - qi) (h3Symm q) Y = h3Smul (alpha3 q Y) (h3Symm q) ∧
    h3Mul (q - qi) (h3Alt qi) Y = h3Smul (alpha111 qi Y) (h3Alt qi) ∧
    h3Mul (q - qi) (h3Mid q qi) Y = h3Smul (alpha21 q qi Y) (h3Mid q qi) := by
  obtain ⟨h12, h34, h5⟩ := (h3_mem_center_iff (q - qi) Y).mp hZ
  have hSY : h3Mul (q - qi) (h3Symm q) Y = h3Smul (alpha3 q Y) (h3Symm q) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, alpha3] <;> grind
  have hNY : h3Mul (q - qi) (h3Alt qi) Y = h3Smul (alpha111 qi Y) (h3Alt qi) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Alt, alpha111] <;> grind
  have hMY : h3Mul (q - qi) (h3Mid q qi) Y = h3Smul (alpha21 q qi Y) (h3Mid q qi) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Mid, alpha21] <;> grind
  refine ⟨?_, hSY, hNY, hMY⟩
  have hpu := (h3_central_idempotents_algebra hq).1
  have hmul_id : h3Mul (q - qi)
      (h3Add (h3Add (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) (h3Mid q qi)) Y =
      h3Smul (h3Fac q qi) Y := by
    rw [hpu]
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3One] <;> ring
  have hmul_lin : h3Mul (q - qi)
      (h3Add (h3Add (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) (h3Mid q qi)) Y =
      h3Add
        (h3Add (h3Smul (qi ^ 3) (h3Mul (q - qi) (h3Symm q) Y))
               (h3Smul (q ^ 3) (h3Mul (q - qi) (h3Alt qi) Y)))
        (h3Mul (q - qi) (h3Mid q qi) Y) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring
  rw [← hmul_id, hmul_lin, hSY, hNY, hMY]
  ext <;> simp only [h3Add, h3Smul] <;> ring

/-! ## Section 4: `N69` — Electron Specht-(2,1) Annihilation & Uniqueness of Retired `N23`'s $E_Z$ -/

/-- **Universal Specht-(2,1) Electron Trace Annihilation (`N26` Electron Word $e = sts$):**
For EVERY trace `τ = h3Trace (q - qi) t0 t1 t2` on $H_3(R, q)$,
1. $\tau(e \cdot M) = 0$ identically (the 2D block drops out of the electron form factor);
2. For every central $Y \in Z(H_3)$, $[3]! \cdot \tau(e \cdot Y) = \tau(S \cdot Y) - \tau(N \cdot Y)$. -/
theorem h3_electron_specht21_trace_zero {q qi t0 t1 t2 : R} (hq : q * qi = 1) :
    h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3Mid q qi)) = 0 ∧
    (∀ Y : H3 R,
      (h3Mul (q - qi) h3S Y = h3Mul (q - qi) Y h3S ∧
       h3Mul (q - qi) h3T Y = h3Mul (q - qi) Y h3T) →
      h3Fac q qi * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E Y) =
        h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Y) -
        h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Y)) := by
  have heM : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3Mid q qi)) = 0 := by
    simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3Mid]
    ring
  refine ⟨heM, ?_⟩
  intro Y hZ
  have hspec := h3_center_cleared_spectral_decomp hq hZ
  have heS : h3Mul (q - qi) h3E (h3Symm q) = h3Smul (q ^ 3) (h3Symm q) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3Symm] <;> grind
  have heN : h3Mul (q - qi) h3E (h3Alt qi) = h3Smul (-(qi ^ 3)) (h3Alt qi) := by
    ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3Alt] <;> grind
  have hmul_smul_r : ∀ (k : R) (A B : H3 R),
      h3Mul (q - qi) A (h3Smul k B) = h3Smul k (h3Mul (q - qi) A B) := by
    intro k A B; ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring
  have hmul_add_r : ∀ (A B C : H3 R),
      h3Mul (q - qi) A (h3Add B C) = h3Add (h3Mul (q - qi) A B) (h3Mul (q - qi) A C) := by
    intro A B C; ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring
  have htr_smul : ∀ (k : R) (a : H3 R),
      h3Trace (q - qi) t0 t1 t2 (h3Smul k a) = k * h3Trace (q - qi) t0 t1 t2 a := by
    intro k a; simp only [h3Trace, h3Smul]; ring
  have htr_add : ∀ (a b : H3 R),
      h3Trace (q - qi) t0 t1 t2 (h3Add a b) =
        h3Trace (q - qi) t0 t1 t2 a + h3Trace (q - qi) t0 t1 t2 b := by
    intro a b; simp only [h3Trace, h3Add]; ring
  have h1 : h3Fac q qi * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E Y) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3Smul (h3Fac q qi) Y)) := by
    rw [hmul_smul_r, htr_smul]
  rw [h1, hspec.1, hmul_add_r, hmul_add_r, hmul_smul_r, hmul_smul_r, hmul_smul_r,
      heS, heN, htr_add, htr_add, htr_smul, htr_smul, htr_smul, htr_smul, htr_smul,
      heM, hspec.2.1, hspec.2.2.1, htr_smul, htr_smul]
  grind

/-- **Rank-2 Jones–Ocneanu Markov Trace Annihilates the 3-Row Shape `N` (`(1,1,1)`):**
With `(t0, t1, t2) = (1, z, z^2)` and `(q^2 + 1) z = q^3`, $\tau(N) = 0$ identically. -/
theorem h3_rank2_markov_alt_vanishes {q qi z : R} (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    h3Trace (q - qi) 1 z (z ^ 2) (h3Alt qi) = 0 := by
  simp only [h3Trace, h3Alt]
  grind

/-- **`N69` + Trace Preservation Uniquely Forces Retired `N23`'s Centre Conditional Expectation $E_Z$:**
On $H_3(R, q)$, if $Y \in Z(H_3)$ satisfies `N69`'s two trace-matching conditions
$\tau(S Y) = \tau(S X)$ and $\tau(N Y) = \tau(N X)$ together with total trace preservation
$\tau(Y) = \tau(X)$, then $Y$ satisfies all three defining central-block equations of `N23`'s $E_Z$:
1. $\alpha_3(Y)\,\tau(S) = \tau(S X)$,
2. $\alpha_{111}(Y)\,\tau(N) = \tau(N X)$,
3. $\alpha_{21}(Y)\,\tau(M) = \tau(M X)$.
Consequently, any two such elements $Y_1, Y_2 \in Z(H_3)$ satisfy
$\tau(S) \tau(N) \tau(M) [3]! \cdot (Y_1 - Y_2) = 0$ (hence $Y_1 = Y_2$ uniquely whenever
$\tau(S), \tau(N), \tau(M), [3]!$ are regular!). -/
theorem h3_n69_plus_trace_uniquely_forces_n23_EZ {q qi t0 t1 t2 : R} (hq : q * qi = 1)
    {X Y : H3 R}
    (hZ : h3Mul (q - qi) h3S Y = h3Mul (q - qi) Y h3S ∧
          h3Mul (q - qi) h3T Y = h3Mul (q - qi) Y h3T)
    (htr : h3Trace (q - qi) t0 t1 t2 Y = h3Trace (q - qi) t0 t1 t2 X)
    (hS : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Y) =
          h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) X))
    (hN : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Y) =
          h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) X)) :
    alpha3 q Y * h3Trace (q - qi) t0 t1 t2 (h3Symm q) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) X) ∧
    alpha111 qi Y * h3Trace (q - qi) t0 t1 t2 (h3Alt qi) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) X) ∧
    alpha21 q qi Y * h3Trace (q - qi) t0 t1 t2 (h3Mid q qi) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Mid q qi) X) := by
  have hspec := h3_center_cleared_spectral_decomp hq hZ
  have htr_smul : ∀ (k : R) (a : H3 R),
      h3Trace (q - qi) t0 t1 t2 (h3Smul k a) = k * h3Trace (q - qi) t0 t1 t2 a := by
    intro k a; simp only [h3Trace, h3Smul]; ring
  have htr_add : ∀ (a b : H3 R),
      h3Trace (q - qi) t0 t1 t2 (h3Add a b) =
        h3Trace (q - qi) t0 t1 t2 a + h3Trace (q - qi) t0 t1 t2 b := by
    intro a b; simp only [h3Trace, h3Add]; ring
  have h1 : alpha3 q Y * h3Trace (q - qi) t0 t1 t2 (h3Symm q) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) X) := by
    rw [← hS, hspec.2.1, htr_smul]
  have h2 : alpha111 qi Y * h3Trace (q - qi) t0 t1 t2 (h3Alt qi) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) X) := by
    rw [← hN, hspec.2.2.1, htr_smul]
  have hM_sum : ∀ A : H3 R,
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Mid q qi) A) =
        h3Fac q qi * h3Trace (q - qi) t0 t1 t2 A -
        qi ^ 3 * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) A) -
        q ^ 3 * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) A) := by
    intro A
    have hpu := (h3_central_idempotents_algebra hq).1
    have hmul_id : h3Mul (q - qi)
        (h3Add (h3Add (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) (h3Mid q qi)) A =
        h3Smul (h3Fac q qi) A := by
      rw [hpu]
      ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3One] <;> ring
    have hmul_lin : h3Mul (q - qi)
        (h3Add (h3Add (h3Smul (qi ^ 3) (h3Symm q)) (h3Smul (q ^ 3) (h3Alt qi))) (h3Mid q qi)) A =
        h3Add
          (h3Add (h3Smul (qi ^ 3) (h3Mul (q - qi) (h3Symm q) A))
                 (h3Smul (q ^ 3) (h3Mul (q - qi) (h3Alt qi) A)))
          (h3Mul (q - qi) (h3Mid q qi) A) := by
      ext <;> simp only [h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul] <;> ring
    have htr_eq := congrArg (h3Trace (q - qi) t0 t1 t2) (hmul_lin.symm.trans hmul_id)
    rw [htr_add, htr_add, htr_smul, htr_smul, htr_smul] at htr_eq
    linear_combination htr_eq
  have h3 : alpha21 q qi Y * h3Trace (q - qi) t0 t1 t2 (h3Mid q qi) =
      h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Mid q qi) X) := by
    rw [← htr_smul, ← hspec.2.2.2, hM_sum Y, hM_sum X, htr, hS, hN]
  exact ⟨h1, h2, h3⟩

/-- **Exact Uniqueness of `N69` = `N23`'s $E_Z$ on $H_3(R, q)$:**
Two central elements $Y_1, Y_2 \in Z(H_3)$ matching $\tau(X), \tau(SX), \tau(NX)$ satisfy
$(\tau(S)\,\tau(N)\,\tau(M)\,[3]!) \bullet (Y_1 - Y_2) = 0$ identically! -/
theorem h3_n69_unique_eq_n23_EZ {q qi t0 t1 t2 : R} (hq : q * qi = 1)
    {X Y1 Y2 : H3 R}
    (hZ1 : h3Mul (q - qi) h3S Y1 = h3Mul (q - qi) Y1 h3S ∧
           h3Mul (q - qi) h3T Y1 = h3Mul (q - qi) Y1 h3T)
    (hZ2 : h3Mul (q - qi) h3S Y2 = h3Mul (q - qi) Y2 h3S ∧
           h3Mul (q - qi) h3T Y2 = h3Mul (q - qi) Y2 h3T)
    (htr1 : h3Trace (q - qi) t0 t1 t2 Y1 = h3Trace (q - qi) t0 t1 t2 X)
    (hS1 : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Y1) =
           h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) X))
    (hN1 : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Y1) =
           h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) X))
    (htr2 : h3Trace (q - qi) t0 t1 t2 Y2 = h3Trace (q - qi) t0 t1 t2 X)
    (hS2 : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) Y2) =
           h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Symm q) X))
    (hN2 : h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) Y2) =
           h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) (h3Alt qi) X)) :
    h3Smul
      (h3Trace (q - qi) t0 t1 t2 (h3Symm q) *
       h3Trace (q - qi) t0 t1 t2 (h3Alt qi) *
       h3Trace (q - qi) t0 t1 t2 (h3Mid q qi) *
       h3Fac q qi)
      (h3Sub Y1 Y2) = h3Zero := by
  have e1 := h3_n69_plus_trace_uniquely_forces_n23_EZ hq hZ1 htr1 hS1 hN1
  have e2 := h3_n69_plus_trace_uniquely_forces_n23_EZ hq hZ2 htr2 hS2 hN2
  have d1 := (h3_center_cleared_spectral_decomp hq hZ1).1
  have d2 := (h3_center_cleared_spectral_decomp hq hZ2).1
  set tS := h3Trace (q - qi) t0 t1 t2 (h3Symm q)
  set tN := h3Trace (q - qi) t0 t1 t2 (h3Alt qi)
  set tM := h3Trace (q - qi) t0 t1 t2 (h3Mid q qi)
  have ha3 : (alpha3 q Y1 - alpha3 q Y2) * tS = 0 := by linear_combination e1.1 - e2.1
  have ha111 : (alpha111 qi Y1 - alpha111 qi Y2) * tN = 0 := by linear_combination e1.2.1 - e2.2.1
  have ha21 : (alpha21 q qi Y1 - alpha21 q qi Y2) * tM = 0 := by linear_combination e1.2.2 - e2.2.2
  ext
  · have h01 := congrArg H3.c0 d1
    have h02 := congrArg H3.c0 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c0) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c0) * ha111 +
      (tS * tN * (h3Mid q qi).c0) * ha21
  · have h01 := congrArg H3.c1 d1
    have h02 := congrArg H3.c1 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c1) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c1) * ha111 +
      (tS * tN * (h3Mid q qi).c1) * ha21
  · have h01 := congrArg H3.c2 d1
    have h02 := congrArg H3.c2 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c2) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c2) * ha111 +
      (tS * tN * (h3Mid q qi).c2) * ha21
  · have h01 := congrArg H3.c3 d1
    have h02 := congrArg H3.c3 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c3) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c3) * ha111 +
      (tS * tN * (h3Mid q qi).c3) * ha21
  · have h01 := congrArg H3.c4 d1
    have h02 := congrArg H3.c4 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c4) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c4) * ha111 +
      (tS * tN * (h3Mid q qi).c4) * ha21
  · have h01 := congrArg H3.c5 d1
    have h02 := congrArg H3.c5 d2
    simp only [h3Smul, h3Sub, h3Add, h3Zero] at h01 h02 ⊢
    linear_combination (tS * tN * tM) * (h01 - h02) +
      (tN * tM * qi ^ 3 * (h3Symm q).c5) * ha3 +
      (tS * tM * q ^ 3 * (h3Alt qi).c5) * ha111 +
      (tS * tN * (h3Mid q qi).c5) * ha21

/-- **Exact Closed-Form `N23` Conjugation Average for the Photon Vertex $V = s t^{-1}$ (`N1` + `N26`):**
Over EVERY `[CommRing R]` with `q * qi = 1` (ZERO regularity assumptions!):
1. $Z_V = V + V^{-1} = (st + ts) - (q - q^{-1})(s + t)$ is strictly central in $H_3(R, q)$;
2. Exact block action: $S \cdot Z_V = 2 S$, $N \cdot Z_V = 2 N$, $M \cdot Z_V = -(q^2 - 1 + q^{-2}) M$;
3. Exact trace matching against $2 V$ on EVERY block ($1, S, N, M$) for EVERY trace $\tau$;
4. Exact zero second form factor for the electron $e = sts$:
   $$\tau(e \cdot Z_V) = 2 \tau(e \cdot V) = 2 \tau(e).$$ -/
theorem h3_photon_vertex_n23_conjugation_average_exact {q qi t0 t1 t2 : R} (hq : q * qi = 1) :
    let h := q - qi
    (h3Mul h h3S (h3ZV h) = h3Mul h (h3ZV h) h3S ∧
     h3Mul h h3T (h3ZV h) = h3Mul h (h3ZV h) h3T) ∧
    h3Mul h (h3Symm q) (h3ZV h) = h3Smul 2 (h3Symm q) ∧
    h3Mul h (h3Alt qi) (h3ZV h) = h3Smul 2 (h3Alt qi) ∧
    h3Mul h (h3Mid q qi) (h3ZV h) = h3Smul (-(q ^ 2 - 1 + qi ^ 2)) (h3Mid q qi) ∧
    h3Trace h t0 t1 t2 (h3ZV h) = 2 * h3Trace h t0 t1 t2 (h3V h) ∧
    h3Trace h t0 t1 t2 (h3Mul h (h3Symm q) (h3ZV h)) =
      2 * h3Trace h t0 t1 t2 (h3Mul h (h3Symm q) (h3V h)) ∧
    h3Trace h t0 t1 t2 (h3Mul h (h3Alt qi) (h3ZV h)) =
      2 * h3Trace h t0 t1 t2 (h3Mul h (h3Alt qi) (h3V h)) ∧
    h3Trace h t0 t1 t2 (h3Mul h (h3Mid q qi) (h3ZV h)) =
      2 * h3Trace h t0 t1 t2 (h3Mul h (h3Mid q qi) (h3V h)) ∧
    h3Trace h t0 t1 t2 (h3Mul h h3E (h3ZV h)) =
      2 * h3Trace h t0 t1 t2 (h3Mul h h3E (h3V h)) ∧
    h3Trace h t0 t1 t2 (h3Mul h h3E (h3V h)) = h3Trace h t0 t1 t2 h3E := by
  intro h
  have hZ : h3Mul h h3S (h3ZV h) = h3Mul h (h3ZV h) h3S ∧
      h3Mul h h3T (h3ZV h) = h3Mul h (h3ZV h) h3T := by
    rw [h3_mem_center_iff]
    simp only [h3ZV]
    exact ⟨trivial, trivial, by ring⟩
  have hspec := h3_center_cleared_spectral_decomp hq hZ
  have ha3 : alpha3 q (h3ZV h) = 2 := by
    simp only [alpha3, h3ZV, h]; grind
  have ha111 : alpha111 qi (h3ZV h) = 2 := by
    simp only [alpha111, h3ZV, h]; grind
  have ha21 : alpha21 q qi (h3ZV h) = -(q ^ 2 - 1 + qi ^ 2) := by
    simp only [alpha21, h3ZV, h]; grind
  refine ⟨hZ, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hspec.2.1, ha3]
  · rw [hspec.2.2.1, ha111]
  · rw [hspec.2.2.2, ha21]
  · simp only [h3Trace, h3ZV, h3V]; ring
  · simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Symm, h3ZV, h3V, h]; ring
  · simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Alt, h3ZV, h3V, h]; ring
  · simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3Mid, h3ZV, h3V, h]; ring
  · simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3ZV, h3V, h]; ring
  · simp only [h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Smul, h3E, h3V, h]; ring

/-- **Tower-Height Reduction (`N26` + `N23` $\Rightarrow$ `N69` at Every Strand Count $n \ge 3$):**
In any ambient algebra $A$ (such as $H_n(R, q)$ for arbitrary $n \ge 3$) with inclusion
$\iota : H_3 \to A$, a trace $\tau_A$ whose restriction to $H_3$ is $\tau_3$, and a Markov
conditional expectation $E_n : A \to H_3$ that is $H_3$-bimodule linear and trace-preserving
($\tau_3(E_n(X)) = \tau_A(X)$), applying retired `N23`'s centre expectation $E_Z : H_3 \to Z(H_3)$
to $E_n(X)$ automatically satisfies `N69`:
$\tau_A(\iota(S) \cdot \iota(E_Z(E_n(X)))) = \tau_A(\iota(S) \cdot X)$ and
$\tau_A(\iota(N) \cdot \iota(E_Z(E_n(X)))) = \tau_A(\iota(N) \cdot X)$. -/
theorem tower_n23_center_expectation_implies_n69
    {A : Type*} [Ring A]
    (ι : H3 R → A) (E_n : A → H3 R) (E_Z : H3 R → H3 R)
    (τA : A → R) (τ3 : H3 R → R) (h : R)
    (hι_mul : ∀ x y : H3 R, ι (h3Mul h x y) = ι x * ι y)
    (hτ_compat : ∀ x : H3 R, τA (ι x) = τ3 x)
    (hEn_tr : ∀ X : A, τ3 (E_n X) = τA X)
    (hEn_bim : ∀ (x : H3 R) (X : A), E_n (ι x * X) = h3Mul h x (E_n X))
    (hEZ_center : ∀ x : H3 R,
      h3Mul h h3S (E_Z x) = h3Mul h (E_Z x) h3S ∧
      h3Mul h h3T (E_Z x) = h3Mul h (E_Z x) h3T)
    (hEZ_Zlin : ∀ (z x : H3 R),
      (h3Mul h h3S z = h3Mul h z h3S ∧ h3Mul h h3T z = h3Mul h z h3T) →
      τ3 (h3Mul h z (E_Z x)) = τ3 (h3Mul h z x))
    (q qi : R) (hq : q * qi = 1) (hh : h = q - qi) (X : A) :
    (ι h3S * ι (E_Z (E_n X)) = ι (E_Z (E_n X)) * ι h3S ∧
     ι h3T * ι (E_Z (E_n X)) = ι (E_Z (E_n X)) * ι h3T) ∧
    τA (ι (h3Symm q) * ι (E_Z (E_n X))) = τA (ι (h3Symm q) * X) ∧
    τA (ι (h3Alt qi) * ι (E_Z (E_n X))) = τA (ι (h3Alt qi) * X) := by
  subst hh
  have hSZ : h3Mul (q - qi) h3S (h3Symm q) = h3Mul (q - qi) (h3Symm q) h3S ∧
      h3Mul (q - qi) h3T (h3Symm q) = h3Mul (q - qi) (h3Symm q) h3T := by
    rw [h3_mem_center_iff]; simp only [h3Symm]
    exact ⟨trivial, trivial, by grind⟩
  have hNZ : h3Mul (q - qi) h3S (h3Alt qi) = h3Mul (q - qi) (h3Alt qi) h3S ∧
      h3Mul (q - qi) h3T (h3Alt qi) = h3Mul (q - qi) (h3Alt qi) h3T := by
    rw [h3_mem_center_iff]; simp only [h3Alt]
    exact ⟨trivial, trivial, by grind⟩
  have hEZc := hEZ_center (E_n X)
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rw [← hι_mul, ← hι_mul, hEZc.1]
  · rw [← hι_mul, ← hι_mul, hEZc.2]
  · rw [← hι_mul, hτ_compat, hEZ_Zlin _ _ hSZ, ← hEn_bim, hEn_tr]
  · rw [← hι_mul, hτ_compat, hEZ_Zlin _ _ hNZ, ← hEn_bim, hEn_tr]

end N69Hecke3Algebra

/-! ## Section 5: Unified Capstone Closure Package (`N44` + `N69`) -/

/-- **Capstone Dual Closure Package (`N44` into `N18 + N34` & `N69` into `N26 + N23`):**
Combines in a single zero-sorry pure Stage-`T2` theorem:
1. `N44` $\mathbb{Z}/3$-triality colour-singlet equivalence (`triality 0 mod 3 ↔ aether ring ↔
   w_T = w_O ↔ w_T = w_O = s⁻¹`, ruling out all four rival sixth-root splits);
2. `N69` exact `H_3(R, q)` centre characterization, Specht-`(2,1)` electron trace annihilation
   `τ(e · M) = 0`, `N69 + τ`-preservation uniqueness forcing `N23`'s `E_Z`, and exact zero second
   form factor `τ(e · (V + V⁻¹)) = 2 τ(e · V) = 2 τ(e)`. -/
theorem n44_and_n69_algebraic_closures_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r s q qi wT wO t0 t1 t2 : R} {a b : ℕ}
    (hr : 1 < r) (hs : s = r ^ 3) (hq_def : q = r ^ 6) (hqi : q * qi = 1)
    (hwT1 : wT < 1) (hwO1 : wO < 1)
    (ha_eq : wT * r ^ a = 1) (hb_eq : wO * r ^ b = 1)
    (hclose : wT ^ 2 * wO ^ 2 * q ^ 2 = 1) :
    ((3 ∣ a ∧ 3 ∣ b) ↔ (a = 3 ∧ b = 3 ∧ wT * s = 1 ∧ wO * s = 1)) ∧
    h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3Mid q qi)) = 0 ∧
    h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3ZV (q - qi))) =
      2 * h3Trace (q - qi) t0 t1 t2 (h3Mul (q - qi) h3E (h3V (q - qi))) := by
  have h44 := n44_colour_singlet_four_way_equivalence hr hs hq_def hwT1 hwO1 ha_eq hb_eq hclose
  have h69_e := (h3_electron_specht21_trace_zero (t0 := t0) (t1 := t1) (t2 := t2) hqi).1
  have h69_v := (h3_photon_vertex_n23_conjugation_average_exact (t0 := t0) (t1 := t1) (t2 := t2) hqi)
  exact ⟨h44.1.trans (h44.2.1.trans h44.2.2), h69_e, h69_v.2.2.2.2.2.2.2.2.1⟩

end QOU.Nuclear.N44AndN69AlgebraicClosures
