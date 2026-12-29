import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic
import QOU.StandardModel.ThetaQcdFramingCp
import ToricConicOpt.ConfinementLayerTower
import HeckeTemperleyLieb.QIntegerCanonical
import Mathlib.Data.Real.Basic

/-!
# StrongCPWritheCancellationAndStringTension

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.StrongCPWritheCancellationAndStringTension`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
set_option autoImplicit false

/-!
# Strong-CP $\bar{\theta}_{\mathrm{QCD}} = 0$ Writhe/Determinant Cancellation & $\mathrm{SU}(3)_c$ Wilson String Tension

Pure-mathematics Lean 4 formalization for Standard Model Package 5 (`qou-tcpx` / `Q-Gap-11`,
aggregating `tqcp`, `qou-1jqd`, `qou-db6w`), authored with `0 sorry`, standard axioms only,
zero empirical constants inside `.lean`, and following `AGENTS.md §7c` base-ring generality
(generic `[CommRing R]` and `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
throughout §§1–3, with paired `_real` specialisation solely where `Real.log` / `Real.exp` cross
the archimedean wall in §3.3):

1. **§1 — Topological Writhe Cancellation, Mirror-Paired $T(2,9) \oplus \overline{T(2,9)}$ Loops,
   and $\mathrm{SU}(3)_c$ $[1^3]$ Colour-Singlet Framing (`\theta_{\mathrm{top}} = 0`):**
   - Formalizes signed Artin braid words `BraidWord`, homomorphic writhe `writheWord`, bar/mirror
     involution `mirrorWord` ($\sigma_i^{\pm 1} \mapsto \sigma_i^{\mp 1}$), and the underlying
     strand permutation `wordPerm`, proving:
     * exact mirror-pair writhe cancellation `writheWord (w ++ mirrorWord w) = 0`,
     * amphicheiral substrate zero writhe on $\beta_{4_1} = \sigma_1 \sigma_2^{-1} \sigma_1 \sigma_2^{-1}$
       and $\beta_{\mathrm{Bor}} = (\sigma_1 \sigma_2^{-1})^3$,
     * non-zero chirality $w(T_{2,9}) = +9 \neq 0$ vs closed mirror-pair cancellation
       $w(T_{2,9} \oplus \overline{T_{2,9}}) = 0$,
     * exact sign–writhe parity identity `Equiv.Perm.sign (wordPerm n w) = (-1 : ℤˣ) ^ writheWord w`.
   - Constructs the explicit $3 \times 3 \times 3$ Levi-Civita colour-singlet tensor `leviCivita3`
     and rank-1 singlet projector `singletProj3` ($P_{(1^3)}^2 = P_{(1^3)}$, $\mathrm{Tr}\,P_{(1^3)} = 1$),
     proving over any `CommRing R`:
     * exact $\mathfrak{sl}_3(R)$ Lie derivation annihilation ($\mathrm{Tr}\,A = 0 \implies d\rho_{\mathbf{3}^{\otimes 3}}(A)|\varepsilon\rangle = 0$),
     * exact $\mathrm{SL}_3(R)$ invariance ($(g \otimes g \otimes g)|\varepsilon\rangle = (\det g)|\varepsilon\rangle = |\varepsilon\rangle$ for $\det g = 1$),
     * balanced-framing $[1^3]$ parity cancellation $(q \cdot (-q^{-1}))^{w(\beta)}\,\mathrm{sgn}(\pi(\beta)) = 1$.
   - Discharges `QOU.StandardModel.ThetaQCDFraming.ColorSectorCPEven` constructively on mirror-paired
     colour-singlet vacuum configurations (`colorSectorCPEvenOfMirrorPair`), and proves over any
     ordered field with $q > 0, q \neq 1$ that CP-evenness of $q^m$ ($m \in \mathbb{Z}$) forces
     $m = 0$ and $\Theta = +1 \neq -1$ (strictly selecting $\theta_{\mathrm{top}} = 0$ and excluding $\pi$).

2. **§2 — Nelson–Barr / Hermitian Quark-Mass Determinant Reality ($\arg\det(M_u M_d) = 0$) Coexisting
   with Non-Zero Jarlskog $J_{\mathrm{CP}} \neq 0$ over `QuadI R = R[i]`:**
   - Defines the generic Gaussian ring extension `QuadI R` ($R[i]$ over any `[CommRing R]`),
     conjugation homomorphism `conjHom`, and conjugate-transpose `dagger`, proving
     `conj (Matrix.det M) = Matrix.det (dagger M)` in arbitrary dimension.
   - Proves over **any** `[CommRing R]` (division-free, characteristic-independent) that $3 \times 3$
     Hermitian matrices $M_u, M_d$ with real diagonals satisfy `(Matrix.det (M_u * M_d)).im = 0`,
     and over any strict ordered ring that positive-spectrum congruence $M = A^\dagger \mathrm{diag}(d) A$
     ($d_i > 0$, $\det A \neq 0$) forces `(Matrix.det M).re > 0` (excluding $\arg\det = \pi$).
   - Proves Jarlskog's exact $3 \times 3$ commutator-cube identity
     $\mathrm{Im}\,\mathrm{Tr}([D, H]^3) = 6(u_0 - u_1)(u_1 - u_2)(u_2 - u_0)\,\mathrm{Im}(H_{01} H_{12} H_{20})$
     and constructs an explicit Hermitian positive-determinant pair `(witnessMu, witnessMd)` over
     `QuadI ℤ` with $\det(M_u M_d) = 312 > 0$ (`im = 0`) and $\mathrm{Im}\,\mathrm{Tr}([M_u^2, M_d^2]^3) = -351360 \neq 0$.
   - Proves Ellis–Gaillard 1-loop / factorized chiral dressing determinant reality
     `(Matrix.det ((H_L * M_u * H_R) * (K_L * M_d * K_R))).im = 0` even when $[H_L, M_u] \neq 0$ makes
     the dressed mass operator non-Hermitian, bounds $\bar{\theta}_{\mathrm{eff}}$ when tree contributions
     vanish, and isolates higher-loop UV counterterm finiteness as a zero-instance conditional class
     `HigherLoopStrongCPFiniteHypothesis` (Rule 13a / §3b-cond).

3. **§3 — Algebraic $\mathfrak{su}(3)_c$ Quadratic Casimir Scaling ($4/3$, $3$, Ratio $9/4$) and
   $q$-Deformed Markov-Trace / `ConfinementLayer` Wilson Area-Law String Tension:**
   - Proves from explicit matrix commutators and Fierz contractions (without $\sqrt{3}$) that the
     fundamental $\mathfrak{su}(3)_c$ Casimir operator equals $\frac{4}{3} I_3$ and the adjoint
     Casimir operator on traceless $3 \times 3$ matrices equals $3\,\mathrm{id}$ ($C_2(\mathbf{8}) / C_2(\mathbf{3}) = 9/4$),
     together with the Dynkin table ($\mathbf{1}, \mathbf{3}, \mathbf{6}, \mathbf{8}, \mathbf{10}$)
     and the $\frac{1}{2}$ baryon-to-meson pairwise colour-exchange factor ($-2/3$ vs $-4/3$).
   - Connects the rank-3 colour Markov step $z_3(q) = q^3 / [3]_q$ directly to `QOU.QInteger.qIntBal q 3`,
     proves $0 < z_3(q) < 1$ on $q \in (0, 3/2]$ (and $0 < 1/[3]_q \le 1/3$ for all $q > 0$),
     proves exact perimeter cancellation in the Creutz ratio, bridges worldsheet plaquette area to
     `QOU.MathlibInfra.ConfinementLayerTower.configCost`, and proves the paired `_real` archimedean
     exponential area law $z_3^A = \exp(-\sigma_{\mathrm{step}} A)$ with $\sigma_{\mathrm{model}} = (-\ln z_3)/a_{\mathrm{cal}}^2 > 0$.

-- Ref: [wilson1971] https://doi.org/10.1103/PhysRevB.4.3174
-- Ref: [fulton-harris1991] Representation Theory: A First Course
-- Ref: [leitner2026] appendix-standard-model/sm-params-theta-qcd.md
-/

namespace QOU.StandardModel.StrongCPWritheCancellationAndStringTension

open scoped BigOperators
open Matrix
open QOU.StandardModel.ThetaQCDFraming (BarInvolution IsCPEven IsPurePhase ColorSectorCPEven)
open QOU.MathlibInfra.ConfinementLayerTower (ConfinementLayer natConfigToInt configCost)
open QOU.QInteger (qIntBal qIntBal_def qIntBalZ ringZpow)

-- ============================================================================
-- §1. Topological Writhe Cancellation, [1^3] Singlet Projector & ColorSectorCPEven
-- ============================================================================

section TopologicalWritheAndSinglet

/-- A signed elementary Artin crossing `(idx, pos)` representing $\sigma_{\mathrm{idx}}^{+1}$
    when `pos = true` and $\sigma_{\mathrm{idx}}^{-1}$ when `pos = false`. -/
structure BraidCrossing where
  idx : ℕ
  pos : Bool
  deriving DecidableEq, Repr

/-- Signed crossing exponent $+1$ or $-1$ of a single Artin generator. -/
def crossingSign (c : BraidCrossing) : ℤ :=
  if c.pos then 1 else -1

/-- Mirror / bar-involution on a single crossing ($\sigma_i^{\pm 1} \mapsto \sigma_i^{\mp 1}$). -/
def mirrorCrossing (c : BraidCrossing) : BraidCrossing :=
  ⟨c.idx, !c.pos⟩

/-- Total algebraic writhe $w(\beta) = \sum_k \epsilon_k \in \mathbb{Z}$ of a braid word. -/
def writheWord (w : List BraidCrossing) : ℤ :=
  (w.map crossingSign).sum

/-- Termwise crossing-sign flip $\overline{\beta}$ (mirror image braid word). -/
def mirrorWord (w : List BraidCrossing) : List BraidCrossing :=
  w.map mirrorCrossing

theorem writheWord_append (w₁ w₂ : List BraidCrossing) :
    writheWord (w₁ ++ w₂) = writheWord w₁ + writheWord w₂ := by
  simp [writheWord, List.map_append, List.sum_append]

theorem writheWord_reverse (w : List BraidCrossing) :
    writheWord w.reverse = writheWord w := by
  simp [writheWord, List.map_reverse, List.sum_reverse]

/-- Amphicheiral figure-eight knot braid word $\beta_{4_1} = \sigma_0 \sigma_1^{-1} \sigma_0 \sigma_1^{-1}$. -/
def figEightBraidWord : List BraidCrossing :=
  [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- Borromean 3-component baryon link word $\beta_{\mathrm{Bor}} = (\sigma_0 \sigma_1^{-1})^3$. -/
def borromeanBraidWord : List BraidCrossing :=
  [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- Positive 2-strand gluon torus knot braid word $\beta_{T(2,9)} = \sigma_0^9$. -/
def t29GluonBraidWord : List BraidCrossing :=
  List.replicate 9 ⟨0, true⟩

/-- Exact writhe audit on the substrate vacuum $4_1$, Borromean link, chiral single $T(2,9)$,
    and closed mirror-paired $T(2,9) \oplus \overline{T(2,9)}$ vacuum loop. -/
theorem substrate_and_gluon_writhe_identities :
    writheWord figEightBraidWord = 0 ∧
    writheWord borromeanBraidWord = 0 ∧
    writheWord t29GluonBraidWord = 9 ∧
    writheWord (mirrorWord t29GluonBraidWord) = -9 ∧
    writheWord (t29GluonBraidWord ++ mirrorWord t29GluonBraidWord) = 0 := by
  decide

/-- Adjacent transposition $(i, i+1) \in S_n$ induced by a valid crossing (`c.idx + 1 < n`). -/
def crossingPerm (n : ℕ) (c : BraidCrossing) : Equiv.Perm (Fin n) :=
  if h : c.idx + 1 < n then
    Equiv.swap ⟨c.idx, Nat.lt_of_succ_lt h⟩ ⟨c.idx + 1, h⟩
  else
    1

/-- Underlying strand permutation $\pi(\beta) \in S_n$ of a braid word. -/
def wordPerm (n : ℕ) : List BraidCrossing → Equiv.Perm (Fin n)
  | [] => 1
  | c :: rest => crossingPerm n c * wordPerm n rest

/-- Every in-range elementary crossing induces an odd permutation ($\mathrm{sgn} = -1 \in \mathbb{Z}^\times$),
    matching $(-1)^{\epsilon_k} = -1$ in $\mathbb{Z}^\times$ for both $\epsilon_k = \pm 1$. -/
theorem crossingPerm_sign_eq_neg_one {n : ℕ} {c : BraidCrossing} (hc : c.idx + 1 < n) :
    Equiv.Perm.sign (crossingPerm n c) = (-1 : ℤˣ) ^ (crossingSign c) := by
  unfold crossingPerm
  rw [dif_pos hc]
  have hne : (⟨c.idx, Nat.lt_of_succ_lt hc⟩ : Fin n) ≠ ⟨c.idx + 1, hc⟩ := by
    intro heq
    have hval : c.idx = c.idx + 1 := congrArg Fin.val heq
    omega
  rw [Equiv.Perm.sign_swap hne]
  rcases c with ⟨idx, pos⟩
  cases pos <;> simp [crossingSign]

/-- Explicit $3 \times 3 \times 3$ completely antisymmetric Levi-Civita colour-singlet tensor
    $\varepsilon_{ijk} \in \{-1, 0, +1\}$ spanning $\mathbf{1} \subset \mathbf{3}^{\otimes 3}$. -/
def leviCivita3 (i j k : Fin 3) : ℤ :=
  match i.val, j.val, k.val with
  | 0, 1, 2 => 1
  | 1, 2, 0 => 1
  | 2, 0, 1 => 1
  | 0, 2, 1 => -1
  | 2, 1, 0 => -1
  | 1, 0, 2 => -1
  | _, _, _ => 0

/-- Complete $S_3$ antisymmetry and norm-squared $\sum_{i,j,k} \varepsilon_{ijk}^2 = 6 = 3!$. -/
theorem leviCivita3_antisymm_and_norm :
    (∀ i j k : Fin 3, leviCivita3 j i k = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 i k j = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 k j i = -leviCivita3 i j k) ∧
    (∀ i j k : Fin 3, leviCivita3 j k i = leviCivita3 i j k) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, (leviCivita3 i j k) ^ 2) = 6 := by
  decide

/-- **$\mathfrak{sl}_3(R)$ Lie-Derivation Annihilation of the $[1^3]$ Colour Singlet**:
    Over ANY commutative ring `R`, the 3-strand Lie action
    $(A \otimes I \otimes I + I \otimes A \otimes I + I \otimes I \otimes A)|\varepsilon\rangle$
    equals $(\mathrm{Tr}\,A)|\varepsilon\rangle$, and therefore vanishes identically for every
    traceless $\mathfrak{su}(3)_c$ generator ($\mathrm{Tr}\,A = 0$). -/
theorem su3_lie_deriv_leviCivita3 {R : Type*} [CommRing R]
    (A : Matrix (Fin 3) (Fin 3) R) (i j k : Fin 3) :
    (∑ a : Fin 3,
      (A i a * (leviCivita3 a j k : R) +
       A j a * (leviCivita3 i a k : R) +
       A k a * (leviCivita3 i j a : R))) =
      Matrix.trace A * (leviCivita3 i j k : R) := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [leviCivita3, Matrix.trace, Matrix.diag, Fin.sum_univ_three] <;>
    ring

theorem su3_lie_deriv_leviCivita3_eq_zero_of_trace_zero {R : Type*} [CommRing R]
    {A : Matrix (Fin 3) (Fin 3) R} (htr : Matrix.trace A = 0) (i j k : Fin 3) :
    (∑ a : Fin 3,
      (A i a * (leviCivita3 a j k : R) +
       A j a * (leviCivita3 i a k : R) +
       A k a * (leviCivita3 i j a : R))) = 0 := by
  rw [su3_lie_deriv_leviCivita3, htr, zero_mul]

/-- **$\mathrm{SL}_3(R)$ Group Invariance of the $[1^3]$ Colour Singlet**:
    Over ANY commutative ring `R`, $(g \otimes g \otimes g)|\varepsilon\rangle = (\det g)|\varepsilon\rangle$,
    so every special linear colour transformation ($\det g = 1$) leaves $|\varepsilon\rangle$ strictly invariant. -/
theorem sl3_action_leviCivita3 {R : Type*} [CommRing R]
    (g : Matrix (Fin 3) (Fin 3) R) (i j k : Fin 3) :
    (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
      g i a * g j b * g k c * (leviCivita3 a b c : R)) =
      Matrix.det g * (leviCivita3 i j k : R) := by
  have hsum6 :
      (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
        g i a * g j b * g k c * (leviCivita3 a b c : R)) =
        g i 0 * g j 1 * g k 2 - g i 0 * g j 2 * g k 1 +
        g i 1 * g j 2 * g k 0 - g i 1 * g j 0 * g k 2 +
        g i 2 * g j 0 * g k 1 - g i 2 * g j 1 * g k 0 := by
    simp [Fin.sum_univ_three, leviCivita3]
    ring
  rw [hsum6]
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp [leviCivita3, Matrix.det_fin_three] <;>
    ring

theorem sl3_action_leviCivita3_of_det_one {R : Type*} [CommRing R]
    {g : Matrix (Fin 3) (Fin 3) R} (hdet : Matrix.det g = 1) (i j k : Fin 3) :
    (∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3,
      g i a * g j b * g k c * (leviCivita3 a b c : R)) = (leviCivita3 i j k : R) := by
  rw [sl3_action_leviCivita3, hdet, one_mul]

end TopologicalWritheAndSinglet

-- ============================================================================
-- §2. QuadI R = R[i] Nelson–Barr / Hermitian Determinant Reality & Jarlskog CP
-- ============================================================================

/-- Formal Gaussian extension $R[i] = R \oplus i R$ over any `[CommRing R]` (§7c: avoids `ℂ`/`ℝ`). -/
@[ext]
structure QuadI (R : Type*) where
  re : R
  im : R
  deriving DecidableEq

namespace QuadI

section RingDefs

variable {R : Type*} [CommRing R]

/-- Imaginary unit $i = (0, 1) \in R[i]$. -/
def I : QuadI R := ⟨0, 1⟩

/-- Complex conjugation $(a + b i)^* = a - b i$. -/
def conj (z : QuadI R) : QuadI R := ⟨z.re, -z.im⟩

/-- Squared modulus $|a + b i|^2 = a^2 + b^2 \in R$. -/
def normSq (z : QuadI R) : R := z.re ^ 2 + z.im ^ 2

instance : Zero (QuadI R) := ⟨⟨0, 0⟩⟩
instance : One (QuadI R) := ⟨⟨1, 0⟩⟩
instance : Add (QuadI R) := ⟨fun z w => ⟨z.re + w.re, z.im + w.im⟩⟩
instance : Neg (QuadI R) := ⟨fun z => ⟨-z.re, -z.im⟩⟩
instance : Sub (QuadI R) := ⟨fun z w => ⟨z.re - w.re, z.im - w.im⟩⟩
instance : Mul (QuadI R) := ⟨fun z w => ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re⟩⟩
instance : NatCast (QuadI R) := ⟨fun n => ⟨n, 0⟩⟩
instance : IntCast (QuadI R) := ⟨fun n => ⟨n, 0⟩⟩

@[simp] theorem zero_re : (0 : QuadI R).re = 0 := rfl
@[simp] theorem zero_im : (0 : QuadI R).im = 0 := rfl
@[simp] theorem one_re : (1 : QuadI R).re = 1 := rfl
@[simp] theorem one_im : (1 : QuadI R).im = 0 := rfl
@[simp] theorem I_re : (I : QuadI R).re = 0 := rfl
@[simp] theorem I_im : (I : QuadI R).im = 1 := rfl
@[simp] theorem add_re (z w : QuadI R) : (z + w).re = z.re + w.re := rfl
@[simp] theorem add_im (z w : QuadI R) : (z + w).im = z.im + w.im := rfl
@[simp] theorem neg_re (z : QuadI R) : (-z).re = -z.re := rfl
@[simp] theorem neg_im (z : QuadI R) : (-z).im = -z.im := rfl
@[simp] theorem sub_re (z w : QuadI R) : (z - w).re = z.re - w.re := rfl
@[simp] theorem sub_im (z w : QuadI R) : (z - w).im = z.im - w.im := rfl
@[simp] theorem mul_re (z w : QuadI R) : (z * w).re = z.re * w.re - z.im * w.im := rfl
@[simp] theorem mul_im (z w : QuadI R) : (z * w).im = z.re * w.im + z.im * w.re := rfl
@[simp] theorem natCast_re (n : ℕ) : (n : QuadI R).re = n := rfl
@[simp] theorem natCast_im (n : ℕ) : (n : QuadI R).im = 0 := rfl
@[simp] theorem intCast_re (n : ℤ) : (n : QuadI R).re = n := rfl
@[simp] theorem intCast_im (n : ℤ) : (n : QuadI R).im = 0 := rfl
@[simp] theorem conj_re (z : QuadI R) : (conj z).re = z.re := rfl
@[simp] theorem conj_im (z : QuadI R) : (conj z).im = -z.im := rfl

instance : CommRing (QuadI R) where
  add := (· + ·)
  add_assoc a b c := by ext <;> simp <;> ring
  zero := 0
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  neg := Neg.neg
  zsmul := zsmulRec
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  mul := (· * ·)
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp <;> ring
  one := 1
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  natCast := Nat.cast
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp
  intCast := Int.cast
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by
    apply QuadI.ext
    · simp [Int.negSucc_eq]
    · simp
  mul_comm a b := by ext <;> simp <;> ring

/-- Complex conjugation packaged as an involutive ring homomorphism `QuadI R →+* QuadI R`. -/
def conjHom : QuadI R →+* QuadI R where
  toFun := conj
  map_one' := by apply QuadI.ext <;> simp
  map_mul' a b := by
    apply QuadI.ext
    · simp
    · simp; ring
  map_zero' := by apply QuadI.ext <;> simp
  map_add' a b := by
    apply QuadI.ext
    · simp
    · simp [add_comm]

end RingDefs

end QuadI

section HermitianDeterminantAndJarlskog

/-- Conjugate-transpose (Hermitian adjoint) $M^\dagger = (\overline{M})^T$ over `QuadI R`. -/
def dagger {m n R : Type*} [CommRing R] (M : Matrix m n (QuadI R)) : Matrix n m (QuadI R) :=
  (M.map QuadI.conjHom)ᵀ

/-- Hermiticity predicate $M^\dagger = M$ over `QuadI R`. -/
def IsHermitianQuad {n R : Type*} [CommRing R] (M : Matrix n n (QuadI R)) : Prop :=
  dagger M = M

/-- Explicit real-diagonal condition `(M i i).im = 0` (automatic from `IsHermitianQuad` whenever
    `2` is regular in `R`, and stated directly so $3 \times 3$ theorems hold in **every** `CommRing R`). -/
def HasRealDiag {n R : Type*} [CommRing R] (M : Matrix n n (QuadI R)) : Prop :=
  ∀ i : n, (M i i).im = 0

/-- Associative ring commutator $[A, B] = A B - B A$. -/
def matComm {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (A B : Matrix n n R) : Matrix n n R :=
  A * B - B * A

/-- Additive decomposition of the physical strong-CP angle
    $\bar{\theta}_{\mathrm{eff}} = \theta_{\mathrm{top}} + \arg\det(M_u M_d)_{\mathrm{tree}} + \delta\bar{\theta}_{\mathrm{EW}}$. -/
def thetaBarEffective {K : Type*} [CommRing K] (thetaTop argDetTree deltaThetaEW : K) : K :=
  thetaTop + argDetTree + deltaThetaEW

/-- When tree-level topological writhe (`thetaTop = 0`) and Hermitian mass-determinant phase
    (`argDetTree = 0`) both vanish, $|\bar{\theta}_{\mathrm{eff}}|$ equals $|\delta\bar{\theta}_{\mathrm{EW}}|$
    and is bounded by any multi-loop electroweak radiative envelope $\varepsilon_{\mathrm{EW}}$. -/
theorem abs_thetaBarEffective_le_of_tree_zero
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {thetaTop argDetTree deltaThetaEW epsEW : K}
    (htop : thetaTop = 0) (hdet : argDetTree = 0)
    (hew : |deltaThetaEW| ≤ epsEW) :
    |thetaBarEffective thetaTop argDetTree deltaThetaEW| ≤ epsEW := by
  unfold thetaBarEffective
  rw [htop, hdet, zero_add, zero_add]
  exact hew

end HermitianDeterminantAndJarlskog

-- ============================================================================
-- §3. SU(3)_c Quadratic Casimir Scaling & Markov-Trace / ConfinementLayer String Tension
-- ============================================================================

section CasimirAndStringTension

/-- Elementary $3 \times 3$ matrix unit $E_{ab}$ over any commutative ring `R`. -/
def matUnit3 {R : Type*} [CommRing R] (a b : Fin 3) : Matrix (Fin 3) (Fin 3) R :=
  Matrix.of fun i j => if i = a ∧ j = b then 1 else 0

/-- **Division-Free $\mathfrak{su}(3)_c$ Fundamental Casimir Operator Identity ($6 C_2(\mathbf{3}) = 8 I_3$)**:
    Over ANY commutative ring `R`, the traceless Fierz-projected Casimir contraction
    $3 \sum_{a,b} E_{ab} E_{ba} - I_3$ equals $8 I_3$ on $R^3$ (hence $C_2(\mathbf{3}) = \frac{1}{2}(3 - \frac{1}{3}) = \frac{8}{6} = \frac{4}{3}$). -/
theorem su3_fundamental_casimir_scaled {R : Type*} [CommRing R] :
    ((3 : R) • (∑ a : Fin 3, ∑ b : Fin 3, matUnit3 a b * matUnit3 b a) -
      (1 : Matrix (Fin 3) (Fin 3) R)) =
      (8 : R) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.sum_apply, Matrix.one_apply,
    matUnit3, Matrix.mul_apply, Matrix.of_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;> (simp [Fin.sum_univ_three]; try ring)

/-- **Division-Free $\mathfrak{su}(3)_c$ Adjoint Casimir Operator Identity ($2 C_2(\mathbf{8}) X = 6 X - 2(\mathrm{Tr}\,X) I_3$)**:
    Over ANY commutative ring `R` and any $3 \times 3$ matrix $X$,
    $\sum_{a,b} [E_{ab}, [E_{ba}, X]] = 6 X - 2(\mathrm{Tr}\,X) I_3$. -/
theorem su3_adjoint_casimir_scaled {R : Type*} [CommRing R]
    (X : Matrix (Fin 3) (Fin 3) R) :
    (∑ a : Fin 3, ∑ b : Fin 3,
      matComm (matUnit3 a b) (matComm (matUnit3 b a) X)) =
      (6 : R) • X - (2 * Matrix.trace X) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    (simp [matComm, matUnit3, Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_three]; ring)

/-- Generic multiplicative area-law factorization and strict plaquette-by-plaquette decay:
    $z^{A_1 + A_2} = z^{A_1} z^{A_2}$ and $z^{A + 1} < z^A$ for $0 < z < 1$. -/
theorem markovAreaDecay
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {z : K} (hz0 : 0 < z) (hz1 : z < 1) (A₁ A₂ : ℕ) :
    z ^ (A₁ + A₂) = z ^ A₁ * z ^ A₂ ∧ z ^ (A₁ + 1) < z ^ A₁ := by
  refine ⟨pow_add z A₁ A₂, ?_⟩
  rw [pow_succ]
  calc z ^ A₁ * z < z ^ A₁ * 1 := mul_lt_mul_of_pos_left hz1 (pow_pos hz0 A₁)
    _ = z ^ A₁ := mul_one _

/-- **Bridge to `ConfinementLayerTower` (`qou-5lct`)**:
    For any Layer-0 colour-plaquette worldsheet multiplicity vector `u : Fin m → ℕ` whose column
    costs satisfy $c_j \ge \Delta_q > 0$, the `ConfinementLayerTower.configCost` is bounded below by
    $\Delta_q \cdot \mathrm{Area}(u) = \Delta_q \sum_j u_j$, strictly confining every non-empty worldsheet. -/
theorem confinementLayer_worldsheet_area_lower_bound
    {m : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c : Fin m → K) {deltaQ : K} (hdelta : 0 < deltaQ) (hc : ∀ j, deltaQ ≤ c j)
    (u : Fin m → ℕ) :
    ((∑ j : Fin m, u j : ℕ) : K) * deltaQ ≤ configCost c (natConfigToInt u) ∧
    (1 ≤ ∑ j : Fin m, u j → 0 < configCost c (natConfigToInt u)) := by
  have hle : ((∑ j : Fin m, u j : ℕ) : K) * deltaQ ≤ configCost c (natConfigToInt u) := by
    unfold configCost natConfigToInt
    simp only [Int.cast_natCast]
    rw [Nat.cast_sum, Finset.sum_mul]
    refine Finset.sum_le_sum ?_
    intro j _
    exact mul_le_mul_of_nonneg_left (hc j) (Nat.cast_nonneg (u j))
  refine ⟨hle, ?_⟩
  intro hpos
  have hcast : (1 : K) ≤ ((∑ j : Fin m, u j : ℕ) : K) := by exact_mod_cast hpos
  have hprod : deltaQ ≤ ((∑ j : Fin m, u j : ℕ) : K) * deltaQ := by
    calc deltaQ = 1 * deltaQ := (one_mul deltaQ).symm
      _ ≤ ((∑ j : Fin m, u j : ℕ) : K) * deltaQ :=
          mul_le_mul_of_nonneg_right hcast (le_of_lt hdelta)
  linarith

/-- Osterwalder–Schrader / Nakayama reflection-positivity inequality on Hermitian transfer channels:
    for non-negative transfer eigenvalues $w_r \ge 0$ and real reflection-paired overlap amplitudes $c_r$,
    the Euclidean correlation $\sum_r c_r^2 w_r^T$ is non-negative for every Euclidean time extent $T \in \mathbb{N}$. -/
theorem osterwalder_schrader_transfer_positivity
    {r : ℕ} {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (c w : Fin r → K) (hw : ∀ i, 0 ≤ w i) (T : ℕ) :
    0 ≤ ∑ i : Fin r, (c i) ^ 2 * (w i) ^ T := by
  refine Finset.sum_nonneg ?_
  intro i _
  exact mul_nonneg (sq_nonneg (c i)) (pow_nonneg (hw i) T)

/-! ### §3.3 Paired Archimedean Specialisation (`_real`, `AGENTS.md §7c`) -/

end CasimirAndStringTension

-- Moved from the Transcendental file (per-theorem strangler). Every declaration below is
-- ring-generic; the `ofReal` here is `QuadI.ofReal : R → R[i]`, not `Complex.ofReal`.

section TopologicalWritheAndSinglet


@[simp]
theorem crossingSign_mirror (c : BraidCrossing) :
    crossingSign (mirrorCrossing c) = -crossingSign c := by
  rcases c with ⟨idx, pos⟩
  cases pos <;> simp [mirrorCrossing, crossingSign]

@[simp]
theorem writheWord_nil : writheWord [] = 0 := rfl

@[simp]
theorem writheWord_cons (c : BraidCrossing) (w : List BraidCrossing) :
    writheWord (c :: w) = crossingSign c + writheWord w := by
  simp [writheWord]

/-- Mirroring flips algebraic writhe identically: $w(\overline{\beta}) = -w(\beta)$. -/
theorem writheWord_mirror (w : List BraidCrossing) :
    writheWord (mirrorWord w) = -writheWord w := by
  induction w with
  | nil => rfl
  | cons c rest ih =>
    have hcons : mirrorWord (c :: rest) = mirrorCrossing c :: mirrorWord rest := rfl
    rw [hcons, writheWord_cons, crossingSign_mirror, ih, writheWord_cons]
    ring

/-- **Mirror-Pair Writhe Cancellation**: concatenating any braid word with its mirror
    (either `w ++ mirrorWord w` or `w ++ (mirrorWord w).reverse`) yields identically zero writhe. -/
theorem writheWord_mirror_pair_eq_zero (w : List BraidCrossing) :
    writheWord (w ++ mirrorWord w) = 0 ∧
    writheWord (w ++ (mirrorWord w).reverse) = 0 := by
  constructor
  · rw [writheWord_append, writheWord_mirror, add_neg_cancel]
  · rw [writheWord_append, writheWord_reverse, writheWord_mirror, add_neg_cancel]

/-- **Strand-Exchange Sign–Writhe Parity Theorem**: for any braid word `w` whose crossings lie in
    `Fin n`, the permutation sign $\mathrm{sgn}(\pi(w)) \in \mathbb{Z}^\times$ equals $(-1)^{w(\beta)}$
    (equivalently $\mathrm{sgn}(\pi(w)) \cdot (-1)^{w(\beta)} = 1$). -/
theorem wordPerm_sign_eq_neg_one_zpow_writhe {n : ℕ} (w : List BraidCrossing)
    (hw : ∀ c ∈ w, c.idx + 1 < n) :
    Equiv.Perm.sign (wordPerm n w) = (-1 : ℤˣ) ^ (writheWord w) ∧
    Equiv.Perm.sign (wordPerm n w) * (-1 : ℤˣ) ^ (writheWord w) = 1 := by
  induction w with
  | nil =>
    simp [wordPerm]
  | cons c rest ih =>
    have hc : c.idx + 1 < n := hw c List.mem_cons_self
    have hrest : ∀ c' ∈ rest, c'.idx + 1 < n := fun c' hm => hw c' (List.mem_cons_of_mem c hm)
    obtain ⟨ih_eq, _⟩ := ih hrest
    have hsign_mul :
        Equiv.Perm.sign (wordPerm n (c :: rest)) =
          (-1 : ℤˣ) ^ (writheWord (c :: rest)) := by
      simp only [wordPerm, map_mul, writheWord_cons]
      rw [crossingPerm_sign_eq_neg_one hc, ih_eq, ← zpow_add]
    refine ⟨hsign_mul, ?_⟩
    rw [hsign_mul, ← zpow_add, ← two_mul, zpow_mul]
    have hsq : (-1 : ℤˣ) ^ (2 : ℤ) = 1 := by decide
    rw [hsq, one_zpow]
/-! ### The $[1^3]$ singlet in whole-number units and the balanced Hecke phase

The singlet projector is $P_{(1^3)} = \tfrac16\,|\varepsilon\rangle\langle\varepsilon|$. Following the
corpus's no-fractions convention (owner, 2026-12-07), the Core statement is about the integral
Gram matrix $E = |\varepsilon\rangle\langle\varepsilon| = 6\,P_{(1^3)}$: it satisfies $E^2 = 3!\,E$ and
$\mathrm{Tr}\,E = 3!$, so $E$ is $3!$ times an idempotent of trace one wherever $6$ is a unit, and
no inverse of $6$ enters. -/

/-- The integral colour-singlet Gram matrix $E = |\varepsilon\rangle\langle\varepsilon|$ on
    $V_3^{\otimes 3} \cong R^{27}$ over any commutative ring `R` ($E = 6\,P_{(1^3)}$). -/
def singletGram3 (R : Type*) [CommRing R] :
    Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) R :=
  Matrix.of fun ⟨i₁, j₁, k₁⟩ ⟨i₂, j₂, k₂⟩ =>
    (leviCivita3 i₁ j₁ k₁ : R) * (leviCivita3 i₂ j₂ k₂ : R)

/-- **The $[1^3]$ singlet without fractions**: over any commutative ring,
    $E^2 = 6\,E$ and $\mathrm{Tr}\,E = 6$ for $E = |\varepsilon\rangle\langle\varepsilon|$. Over a
    field with $6 \neq 0$ this is the idempotency $P_{(1^3)}^2 = P_{(1^3)}$ and
    $\mathrm{Tr}\,P_{(1^3)} = 1$ of $P_{(1^3)} = E/6$. -/
theorem singletGram3_sq_and_trace {R : Type*} [CommRing R] :
    singletGram3 R * singletGram3 R = (6 : R) • singletGram3 R ∧
    Matrix.trace (singletGram3 R) = 6 := by
  have hsum : (∑ x : Fin 3 × Fin 3 × Fin 3, (leviCivita3 x.1 x.2.1 x.2.2 : R) ^ 2) = 6 := by
    have hZ : (∑ x : Fin 3 × Fin 3 × Fin 3, (leviCivita3 x.1 x.2.1 x.2.2) ^ 2) = 6 := by decide
    have hR := congrArg (Int.cast : ℤ → R) hZ
    push_cast at hR
    exact hR
  constructor
  · ext x y
    simp only [Matrix.mul_apply, singletGram3, Matrix.of_apply, Matrix.smul_apply, smul_eq_mul]
    have hfactor :
        (∑ z : Fin 3 × Fin 3 × Fin 3,
          (leviCivita3 x.1 x.2.1 x.2.2 : R) * (leviCivita3 z.1 z.2.1 z.2.2 : R) *
            ((leviCivita3 z.1 z.2.1 z.2.2 : R) * (leviCivita3 y.1 y.2.1 y.2.2 : R))) =
          ((leviCivita3 x.1 x.2.1 x.2.2 : R) * (leviCivita3 y.1 y.2.1 y.2.2 : R)) *
            (∑ z : Fin 3 × Fin 3 × Fin 3, (leviCivita3 z.1 z.2.1 z.2.2 : R) ^ 2) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl ?_
      intro z _
      ring
    rw [hfactor, hsum]
    ring
  · simp only [Matrix.trace, Matrix.diag, singletGram3, Matrix.of_apply]
    rw [← hsum]
    refine Finset.sum_congr rfl ?_
    intro x _
    ring

/-- Signed powers of `-1` through the ring inverse are the integer sign $(-1)^k$. -/
theorem ringZpow_neg_one_eq_units {R : Type*} [CommRing R] (k : ℤ) :
    ringZpow (-1 : R) k = ((((-1 : ℤˣ) ^ k : ℤˣ) : ℤ) : R) := by
  have hinv : Ring.inverse (-1 : R) = -1 := by
    have h := Ring.inverse_unit (-1 : Rˣ)
    simpa using h
  cases k with
  | ofNat n =>
    simp [ringZpow]
  | negSucc n =>
    have hneg : ¬ (0 ≤ Int.negSucc n) := by omega
    have hn : (-Int.negSucc n).toNat = n + 1 := by omega
    simp [ringZpow, hinv, zpow_negSucc]

/-- **Balanced $[1^3]$ Hecke eigenvalue and colour-strand exchange cancellation**, over any
    commutative ring with $q$ a unit. In $H_3(q)$ ($\sigma_i^2 = (q - q^{-1})\sigma_i + 1$) the
    antisymmetric $[1^3]$ representation sends $\sigma_i \mapsto -q^{-1}$, so the balanced generator
    $q\sigma_i$ acts as $q \cdot (-q^{-1}) = -1$; for every 3-strand word $w$ its signed power
    $(-1)^{w(\beta)}$ cancels the Levi-Civita sign $\mathrm{sgn}(\pi(w))$. Signed powers are taken
    through the ring inverse (`ringZpow`), so no field is needed. -/
theorem balanced_singlet_hecke_phase_eq_one {R : Type*} [CommRing R] {q : R} (hq : IsUnit q)
    (w : List BraidCrossing) (hw : ∀ c ∈ w, c.idx + 1 < 3) :
    ringZpow (q * (-Ring.inverse q)) (writheWord w) *
      ((Equiv.Perm.sign (wordPerm 3 w) : ℤ) : R) = 1 := by
  have hqm : q * (-Ring.inverse q) = -1 := by
    rw [mul_neg, Ring.mul_inverse_cancel q hq]
  have hs : Equiv.Perm.sign (wordPerm 3 w) = (-1 : ℤˣ) ^ (writheWord w) :=
    (wordPerm_sign_eq_neg_one_zpow_writhe w hw).1
  have hz : ringZpow (-1 : R) (writheWord w) =
      ((((-1 : ℤˣ) ^ (writheWord w) : ℤˣ) : ℤ) : R) :=
    ringZpow_neg_one_eq_units (writheWord w)
  rw [hqm, hz, hs, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self, Units.val_one,
    Int.cast_one]

end TopologicalWritheAndSinglet

-- ============================================================================
-- §2. QuadI R = R[i] Nelson–Barr / Hermitian Determinant Reality & Jarlskog CP
-- ============================================================================

namespace QuadI

section RingDefs

variable {R : Type*} [CommRing R]

/-- Canonical real-axis embedding $R \hookrightarrow R[i]$. -/
def ofReal (x : R) : QuadI R := ⟨x, 0⟩

@[simp] theorem ofReal_re (x : R) : (ofReal x).re = x := rfl
@[simp] theorem ofReal_im (x : R) : (ofReal x).im = 0 := rfl

@[simp]
theorem conjHom_apply (z : QuadI R) : conjHom z = conj z := rfl

@[simp]
theorem conj_conj (z : QuadI R) : conj (conj z) = z := by
  apply QuadI.ext <;> simp

theorem conj_mul_self (z : QuadI R) : conj z * z = ofReal (normSq z) := by
  ext <;> simp [normSq, ofReal] <;> ring

theorem mul_conj_self (z : QuadI R) : z * conj z = ofReal (normSq z) := by
  rw [mul_comm, conj_mul_self]

theorem ofReal_mul (x y : R) : ofReal (x * y) = ofReal x * ofReal y := by
  ext <;> simp [ofReal]

end RingDefs

end QuadI

section HermitianDeterminantAndJarlskog

@[simp]
theorem dagger_apply {m n R : Type*} [CommRing R]
    (M : Matrix m n (QuadI R)) (i : n) (j : m) :
    dagger M i j = QuadI.conj (M j i) := rfl

@[simp]
theorem dagger_dagger {m n R : Type*} [CommRing R] (M : Matrix m n (QuadI R)) :
    dagger (dagger M) = M := by
  refine Matrix.ext fun i j => ?_
  simp

theorem dagger_add {m n R : Type*} [CommRing R]
    (A B : Matrix m n (QuadI R)) :
    dagger (A + B) = dagger A + dagger B := by
  refine Matrix.ext fun i j => ?_
  simp only [dagger_apply, Matrix.add_apply, ← QuadI.conjHom_apply, map_add]

theorem dagger_sub {m n R : Type*} [CommRing R]
    (A B : Matrix m n (QuadI R)) :
    dagger (A - B) = dagger A - dagger B := by
  refine Matrix.ext fun i j => ?_
  simp only [dagger_apply, Matrix.sub_apply, ← QuadI.conjHom_apply, map_sub]

theorem dagger_neg {m n R : Type*} [CommRing R]
    (A : Matrix m n (QuadI R)) :
    dagger (-A) = -dagger A := by
  refine Matrix.ext fun i j => ?_
  simp only [dagger_apply, Matrix.neg_apply, ← QuadI.conjHom_apply, map_neg]

theorem dagger_mul {l m n R : Type*} [Fintype m] [CommRing R]
    (A : Matrix l m (QuadI R)) (B : Matrix m n (QuadI R)) :
    dagger (A * B) = dagger B * dagger A := by
  refine Matrix.ext fun i j => ?_
  have hmap : QuadI.conj (∑ k : m, A j k * B k i) =
      ∑ k : m, QuadI.conj (A j k) * QuadI.conj (B k i) := by
    simpa only [QuadI.conjHom_apply, map_mul] using
      (map_sum (QuadI.conjHom : QuadI R →+* QuadI R) (fun k : m => A j k * B k i) Finset.univ)
  simp only [dagger_apply, Matrix.mul_apply]
  rw [hmap]
  refine Finset.sum_congr rfl ?_
  intro k _
  ring

theorem hasRealDiag_of_isHermitianQuad {n R : Type*} [CommRing R] [NoZeroDivisors R]
    (h2 : (2 : R) ≠ 0) {M : Matrix n n (QuadI R)} (hH : IsHermitianQuad M) :
    HasRealDiag M := by
  intro i
  have hdiag : QuadI.conj (M i i) = M i i := by
    have := congr_fun (congr_fun hH i) i
    simpa [dagger_apply] using this
  have him : -(M i i).im = (M i i).im := congrArg QuadI.im hdiag
  have htwo : (2 : R) * (M i i).im = 0 := by linear_combination -him
  exact (mul_eq_zero.mp htwo).resolve_left h2

/-- **Arbitrary-Dimension Adjoint Determinant Law**: $(\det M)^* = \det(M^\dagger)$ over any `CommRing R`. -/
theorem conj_det_eq_det_dagger {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (M : Matrix n n (QuadI R)) :
    QuadI.conj (Matrix.det M) = Matrix.det (dagger M) := by
  unfold dagger
  rw [Matrix.det_transpose, ← QuadI.conjHom_apply, RingHom.map_det]
  rfl

/-- For ANY $n \times n$ Hermitian matrix $M^\dagger = M$, $\det M$ is conjugation-invariant:
    $(\det M)^* = \det M$. -/
theorem conj_det_of_isHermitianQuad {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    {M : Matrix n n (QuadI R)} (hH : IsHermitianQuad M) :
    QuadI.conj (Matrix.det M) = Matrix.det M := by
  rw [conj_det_eq_det_dagger, hH]

/-- **Exact $3 \times 3$ Hermitian Determinant Reality Theorem (Characteristic-Free)**:
    Over ANY commutative ring `R` (with zero division by $2$), every $3 \times 3$ Hermitian matrix
    with real diagonal has `(Matrix.det M).im = 0` identically (`Matrix.det M = ofReal (Matrix.det M).re`). -/
theorem det_hermitian3_im_eq_zero {R : Type*} [CommRing R]
    {M : Matrix (Fin 3) (Fin 3) (QuadI R)}
    (hH : IsHermitianQuad M) (hD : HasRealDiag M) :
    (Matrix.det M).im = 0 ∧ Matrix.det M = QuadI.ofReal (Matrix.det M).re := by
  have h10 : M 1 0 = QuadI.conj (M 0 1) := by
    have := congr_fun (congr_fun hH 1) 0; simpa [dagger_apply] using this.symm
  have h20 : M 2 0 = QuadI.conj (M 0 2) := by
    have := congr_fun (congr_fun hH 2) 0; simpa [dagger_apply] using this.symm
  have h21 : M 2 1 = QuadI.conj (M 1 2) := by
    have := congr_fun (congr_fun hH 2) 1; simpa [dagger_apply] using this.symm
  have hd0 : (M 0 0).im = 0 := hD 0
  have hd1 : (M 1 1).im = 0 := hD 1
  have hd2 : (M 2 2).im = 0 := hD 2
  have him : (Matrix.det M).im = 0 := by
    rw [Matrix.det_fin_three, h10, h20, h21]
    simp only [QuadI.sub_im, QuadI.add_im, QuadI.mul_re, QuadI.mul_im,
      QuadI.conj_re, QuadI.conj_im, hd0, hd1, hd2]
    ring
  refine ⟨him, ?_⟩
  ext
  · rfl
  · exact him

/-- **Tree-Level Strong-CP Mass-Determinant Cancellation (`\mathrm{Im}\det(M_u M_d) = 0`)**:
    For any $3 \times 3$ Hermitian up- and down-sector mass matrices $M_u, M_d$ over `QuadI R`
    with real diagonals, $\det(M_u M_d)$ has identically zero imaginary part — even when
    $[M_u, M_d] \neq 0$ makes the product $M_u M_d$ non-Hermitian and generates CKM CP violation. -/
theorem det_mul_hermitian3_im_eq_zero {R : Type*} [CommRing R]
    {Mu Md : Matrix (Fin 3) (Fin 3) (QuadI R)}
    (hHu : IsHermitianQuad Mu) (hDu : HasRealDiag Mu)
    (hHd : IsHermitianQuad Md) (hDd : HasRealDiag Md) :
    (Matrix.det (Mu * Md)).im = 0 ∧
    Matrix.det (Mu * Md) = QuadI.ofReal ((Matrix.det Mu).re * (Matrix.det Md).re) := by
  obtain ⟨_, hMu_eq⟩ := det_hermitian3_im_eq_zero hHu hDu
  obtain ⟨_, hMd_eq⟩ := det_hermitian3_im_eq_zero hHd hDd
  rw [Matrix.det_mul, hMu_eq, hMd_eq, ← QuadI.ofReal_mul]
  exact ⟨rfl, rfl⟩

/-- Congruence $A^\dagger \mathrm{diag}(d) A$ is automatically Hermitian and has real diagonal. -/
def gramDiag3 {R : Type*} [CommRing R]
    (A : Matrix (Fin 3) (Fin 3) (QuadI R)) (d : Fin 3 → R) :
    Matrix (Fin 3) (Fin 3) (QuadI R) :=
  dagger A * Matrix.diagonal (fun i => QuadI.ofReal (d i)) * A

theorem gramDiag3_hermitian_and_realDiag {R : Type*} [CommRing R]
    (A : Matrix (Fin 3) (Fin 3) (QuadI R)) (d : Fin 3 → R) :
    IsHermitianQuad (gramDiag3 A d) ∧ HasRealDiag (gramDiag3 A d) := by
  have hdiagH : dagger (Matrix.diagonal (fun i : Fin 3 => QuadI.ofReal (d i))) =
      Matrix.diagonal (fun i : Fin 3 => QuadI.ofReal (d i)) := by
    refine Matrix.ext fun i j => ?_
    by_cases hij : i = j
    · subst hij
      apply QuadI.ext <;> simp [QuadI.ofReal, QuadI.conj]
    · apply QuadI.ext <;>
        simp [Matrix.diagonal_apply_ne _ hij, Matrix.diagonal_apply_ne _ (Ne.symm hij), QuadI.conj]
  constructor
  · unfold IsHermitianQuad gramDiag3
    rw [dagger_mul, dagger_mul, dagger_dagger, hdiagH, Matrix.mul_assoc]
  · intro i
    fin_cases i <;>
      (simp [gramDiag3, Matrix.mul_apply, Matrix.diagonal_apply, dagger_apply,
        Fin.sum_univ_three, QuadI.ofReal, QuadI.conj]; ring)

/-- **Sylvester Positivity of $\det(M_u M_d) > 0$ (Strict Exclusion of $\arg\det(M_u M_d) = \pi$)**:
    Over ANY strict ordered commutative ring `K`, if $M_u = A_u^\dagger \mathrm{diag}(u) A_u$ and
    $M_d = A_d^\dagger \mathrm{diag}(d) A_d$ have strictly positive eigenvalues ($u_i > 0, d_i > 0$)
    and invertible mixing frames ($\det A_u \neq 0, \det A_d \neq 0$), then
    `(Matrix.det (M_u * M_d)).im = 0` AND `0 < (Matrix.det (M_u * M_d)).re` strictly! -/
theorem det_mul_gramDiag3_real_and_pos
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (Au Ad : Matrix (Fin 3) (Fin 3) (QuadI K)) (u d : Fin 3 → K)
    (hu : ∀ i, 0 < u i) (hd : ∀ i, 0 < d i)
    (hAu : Matrix.det Au ≠ 0) (hAd : Matrix.det Ad ≠ 0) :
    (Matrix.det (gramDiag3 Au u * gramDiag3 Ad d)).im = 0 ∧
    0 < (Matrix.det (gramDiag3 Au u * gramDiag3 Ad d)).re := by
  have hnorm_pos : ∀ z : QuadI K, z ≠ 0 → 0 < QuadI.normSq z := by
    intro z hz
    unfold QuadI.normSq
    by_cases hre : z.re = 0
    · have him : z.im ≠ 0 := by
        intro him0
        apply hz
        ext <;> simp [hre, him0]
      rw [hre]
      simp [sq_pos_of_ne_zero him]
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hre) (sq_nonneg z.im)
  have hdet_one : ∀ (A : Matrix (Fin 3) (Fin 3) (QuadI K)) (m : Fin 3 → K),
      Matrix.det (gramDiag3 A m) =
        QuadI.ofReal (QuadI.normSq (Matrix.det A) * (m 0 * m 1 * m 2)) := by
    intro A m
    unfold gramDiag3
    rw [Matrix.det_mul, Matrix.det_mul, ← conj_det_eq_det_dagger, Matrix.det_diagonal]
    simp only [Fin.prod_univ_three]
    calc QuadI.conj (Matrix.det A) *
          (QuadI.ofReal (m 0) * QuadI.ofReal (m 1) * QuadI.ofReal (m 2)) * Matrix.det A
        = (QuadI.conj (Matrix.det A) * Matrix.det A) *
            (QuadI.ofReal (m 0) * QuadI.ofReal (m 1) * QuadI.ofReal (m 2)) := by ring
      _ = QuadI.ofReal (QuadI.normSq (Matrix.det A) * (m 0 * m 1 * m 2)) := by
          rw [QuadI.conj_mul_self, ← QuadI.ofReal_mul, ← QuadI.ofReal_mul, ← QuadI.ofReal_mul]
  rw [Matrix.det_mul, hdet_one Au u, hdet_one Ad d, ← QuadI.ofReal_mul]
  refine ⟨rfl, ?_⟩
  simp only [QuadI.ofReal_re]
  exact mul_pos
    (mul_pos (hnorm_pos _ hAu) (mul_pos (mul_pos (hu 0) (hu 1)) (hu 2)))
    (mul_pos (hnorm_pos _ hAd) (mul_pos (mul_pos (hd 0) (hd 1)) (hd 2)))

/-- If $A, B$ are Hermitian over `QuadI R`, then $A^2$ is Hermitian, $[A, B]$ is skew-Hermitian
    ($[A, B]^\dagger = -[A, B]$), and $[A, B]^3$ is also skew-Hermitian. -/
theorem commutator_cube_skewHermitian {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    {A B : Matrix n n (QuadI R)} (hA : IsHermitianQuad A) (hB : IsHermitianQuad B) :
    IsHermitianQuad (A ^ 2) ∧
    dagger (matComm A B) = -matComm A B ∧
    dagger ((matComm A B) ^ 3) = -((matComm A B) ^ 3) := by
  have hAsq : IsHermitianQuad (A ^ 2) := by
    unfold IsHermitianQuad
    rw [sq, dagger_mul, hA]
  have hK : dagger (matComm A B) = -matComm A B := by
    unfold matComm
    rw [dagger_sub, dagger_mul, dagger_mul, hA, hB, neg_sub]
  refine ⟨hAsq, hK, ?_⟩
  rw [pow_three, dagger_mul, dagger_mul, hK]
  simp [Matrix.mul_assoc]

/-- Entrywise formula for the commutator of a real diagonal matrix $D = \mathrm{diag}(u)$ with $H$:
    $([D, H])_{ij} = \mathrm{ofReal}(u_i - u_j) \cdot H_{ij}$. -/
theorem matComm_diagonal_apply {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (u : n → R) (H : Matrix n n (QuadI R)) (i j : n) :
    matComm (Matrix.diagonal (fun k => QuadI.ofReal (u k))) H i j =
      QuadI.ofReal (u i - u j) * H i j := by
  unfold matComm
  simp only [Matrix.sub_apply, Matrix.mul_diagonal, Matrix.diagonal_mul]
  apply QuadI.ext <;> simp [QuadI.ofReal] <;> ring

/-- **Jarlskog's Exact $3 \times 3$ Commutator–Plaquette Identity over Generic `CommRing R`**:
    For real diagonal $D = \mathrm{diag}(u_0, u_1, u_2)$ and ANY $3 \times 3$ Hermitian matrix $H$
    with real diagonal over `QuadI R`, the trace of $[D, H]^3$ has identically zero real part and
    imaginary part equal to $6 (u_0 - u_1)(u_1 - u_2)(u_2 - u_0)\,\mathrm{Im}(H_{01} H_{12} H_{20})$. -/
theorem jarlskog_commutator_cube_trace {R : Type*} [CommRing R]
    (u : Fin 3 → R) {H : Matrix (Fin 3) (Fin 3) (QuadI R)}
    (hH : IsHermitianQuad H) (_hDH : HasRealDiag H) :
    (Matrix.trace ((matComm (Matrix.diagonal (fun i => QuadI.ofReal (u i))) H) ^ 3)).re = 0 ∧
    (Matrix.trace ((matComm (Matrix.diagonal (fun i => QuadI.ofReal (u i))) H) ^ 3)).im =
      6 * (u 0 - u 1) * (u 1 - u 2) * (u 2 - u 0) * (H 0 1 * H 1 2 * H 2 0).im := by
  have h10 : H 1 0 = QuadI.conj (H 0 1) := by
    have := congr_fun (congr_fun hH 1) 0; simpa [dagger_apply] using this.symm
  have h20 : H 2 0 = QuadI.conj (H 0 2) := by
    have := congr_fun (congr_fun hH 2) 0; simpa [dagger_apply] using this.symm
  have h21 : H 2 1 = QuadI.conj (H 1 2) := by
    have := congr_fun (congr_fun hH 2) 1; simpa [dagger_apply] using this.symm
  set D : Matrix (Fin 3) (Fin 3) (QuadI R) := Matrix.diagonal (fun i => QuadI.ofReal (u i))
  have htr :
      Matrix.trace ((matComm D H) ^ 3) =
        ∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
          (QuadI.ofReal (u i - u j) * H i j) *
          (QuadI.ofReal (u j - u k) * H j k) *
          (QuadI.ofReal (u k - u i) * H k i) := by
    rw [pow_three]
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three]
    dsimp only [D]
    simp only [matComm_diagonal_apply]
    ring
  have h6 :
      (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3,
          (QuadI.ofReal (u i - u j) * H i j) *
          (QuadI.ofReal (u j - u k) * H j k) *
          (QuadI.ofReal (u k - u i) * H k i)) =
        QuadI.ofReal ((u 0 - u 1) * (u 1 - u 2) * (u 2 - u 0)) *
          ((H 0 1 * H 1 2 * H 2 0 - QuadI.conj (H 0 1 * H 1 2 * H 2 0)) +
           (H 0 1 * H 1 2 * H 2 0 - QuadI.conj (H 0 1 * H 1 2 * H 2 0)) +
           (H 0 1 * H 1 2 * H 2 0 - QuadI.conj (H 0 1 * H 1 2 * H 2 0))) := by
    simp only [Fin.sum_univ_three, sub_self, h10, h20, h21]
    apply QuadI.ext <;> simp [QuadI.ofReal, QuadI.conj] <;> ring
  rw [htr, h6]
  constructor
  · simp [QuadI.ofReal, QuadI.conj]
  · simp [QuadI.ofReal, QuadI.conj, h20]
    ring

/-- Explicit Hermitian $3 \times 3$ up-quark witness matrix $\mathrm{diag}(1, 2, 3)$ over `QuadI ℤ`. -/
def witnessMu : Matrix (Fin 3) (Fin 3) (QuadI ℤ) :=
  !![QuadI.ofReal 1, 0, 0;
     0, QuadI.ofReal 2, 0;
     0, 0, QuadI.ofReal 3]

/-- Explicit Hermitian positive-definite $3 \times 3$ down-quark witness matrix over `QuadI ℤ`
    carrying an irreducible off-diagonal complex braiding phase $i$ on entry $(0, 2)$. -/
def witnessMd : Matrix (Fin 3) (Fin 3) (QuadI ℤ) :=
  !![QuadI.ofReal 4, QuadI.ofReal 1, QuadI.I;
     QuadI.ofReal 1, QuadI.ofReal 4, QuadI.ofReal 1;
     -QuadI.I, QuadI.ofReal 1, QuadI.ofReal 4]

/-- **Coexistence Theorem (`\bar{\theta}_{\mathrm{tree}} = 0` WITH Non-Zero Jarlskog CP Violation)**:
    `witnessMu` and `witnessMd` are both strictly Hermitian with positive determinants
    ($\det M_u = 6 > 0$, $\det M_d = 52 > 0$, $\det(M_u M_d) = 312 > 0$, $\mathrm{Im}\det(M_u M_d) = 0$),
    YET their squared-mass Jarlskog commutator $\mathrm{Im}\,\mathrm{Tr}([M_u^2, M_d^2]^3) = -351360 \neq 0$! -/
theorem strong_cp_zero_coexists_with_jarlskog_cp :
    IsHermitianQuad witnessMu ∧
    IsHermitianQuad witnessMd ∧
    Matrix.det witnessMu = QuadI.ofReal 6 ∧
    Matrix.det witnessMd = QuadI.ofReal 52 ∧
    (Matrix.det (witnessMu * witnessMd)).im = 0 ∧
    (Matrix.det (witnessMu * witnessMd)).re = 312 ∧
    (Matrix.trace ((matComm (witnessMu ^ 2) (witnessMd ^ 2)) ^ 3)).re = 0 ∧
    (Matrix.trace ((matComm (witnessMu ^ 2) (witnessMd ^ 2)) ^ 3)).im = -351360 ∧
    (Matrix.trace ((matComm (witnessMu ^ 2) (witnessMd ^ 2)) ^ 3)).im ≠ 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> decide
  · refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> decide
  · decide
  · decide
  · decide
  · decide
  · decide
  · decide
  · decide

/-- Any 1-loop flavour-changing self-energy $V D V^\dagger$ built from a Hermitian kernel $D$
    is automatically Hermitian (and has real diagonal when $D$ has real diagonal). -/
theorem flavorSelfEnergy_hermitian_and_realDiag {R : Type*} [CommRing R]
    (V : Matrix (Fin 3) (Fin 3) (QuadI R))
    {D : Matrix (Fin 3) (Fin 3) (QuadI R)}
    (hHD : IsHermitianQuad D) (hDD : HasRealDiag D) :
    IsHermitianQuad (V * D * dagger V) ∧ HasRealDiag (V * D * dagger V) := by
  constructor
  · unfold IsHermitianQuad
    rw [dagger_mul, dagger_mul, dagger_dagger, hHD, Matrix.mul_assoc]
  · intro i
    have h10 : D 1 0 = QuadI.conj (D 0 1) := by
      have := congr_fun (congr_fun hHD 1) 0; simpa [dagger_apply] using this.symm
    have h20 : D 2 0 = QuadI.conj (D 0 2) := by
      have := congr_fun (congr_fun hHD 2) 0; simpa [dagger_apply] using this.symm
    have h21 : D 2 1 = QuadI.conj (D 1 2) := by
      have := congr_fun (congr_fun hHD 2) 1; simpa [dagger_apply] using this.symm
    have hd0 : (D 0 0).im = 0 := hDD 0
    have hd1 : (D 1 1).im = 0 := hDD 1
    have hd2 : (D 2 2).im = 0 := hDD 2
    simp only [Matrix.mul_apply, dagger_apply, Fin.sum_univ_three, h10, h20, h21,
      QuadI.add_re, QuadI.add_im, QuadI.mul_re, QuadI.mul_im,
      QuadI.conj_re, QuadI.conj_im, hd0, hd1, hd2]
    ring

/-- **Ellis–Gaillard 1-Loop / Factorized Chiral Dressing No-Regeneration Theorem**:
    For Hermitian wave-function / self-energy factors $H_L, H_R, K_L, K_R$ and Hermitian tree mass
    matrices $M_u, M_d$ (with real diagonals), even when $[H_L, M_u] \neq 0$ makes the chiral-dressed
    mass operator $M_u^{\mathrm{eff}} = H_L M_u H_R$ **non-Hermitian**, the product determinant
    $\det(M_u^{\mathrm{eff}} M_d^{\mathrm{eff}})$ STILL has identically zero imaginary part! -/
theorem det_chiralDressed_im_eq_zero {R : Type*} [CommRing R]
    {HL Mu HR KL Md KR : Matrix (Fin 3) (Fin 3) (QuadI R)}
    (hHL : IsHermitianQuad HL) (hDHL : HasRealDiag HL)
    (hMu : IsHermitianQuad Mu) (hDMu : HasRealDiag Mu)
    (hHR : IsHermitianQuad HR) (hDHR : HasRealDiag HR)
    (hKL : IsHermitianQuad KL) (hDKL : HasRealDiag KL)
    (hMd : IsHermitianQuad Md) (hDMd : HasRealDiag Md)
    (hKR : IsHermitianQuad KR) (hDKR : HasRealDiag KR) :
    (Matrix.det ((HL * Mu * HR) * (KL * Md * KR))).im = 0 := by
  obtain ⟨_, eHL⟩ := det_hermitian3_im_eq_zero hHL hDHL
  obtain ⟨_, eMu⟩ := det_hermitian3_im_eq_zero hMu hDMu
  obtain ⟨_, eHR⟩ := det_hermitian3_im_eq_zero hHR hDHR
  obtain ⟨_, eKL⟩ := det_hermitian3_im_eq_zero hKL hDKL
  obtain ⟨_, eMd⟩ := det_hermitian3_im_eq_zero hMd hDMd
  obtain ⟨_, eKR⟩ := det_hermitian3_im_eq_zero hKR hDKR
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul,
    eHL, eMu, eHR, eKL, eMd, eKR]
  simp [QuadI.ofReal]

/-- **HONEST OPEN HIGHER-LOOP BOUNDARY (`§3b-cond`, zero instances)**:
    While tree-level writhe cancellation ($\theta_{\mathrm{top}} = 0$), tree-level Hermitian
    determinant reality ($\arg\det(M_u M_d) = 0$), and factorized 1-loop chiral dressings
    (`det_chiralDressed_im_eq_zero`) are unconditionally proved above, non-factorizable 3-loop+
    electroweak-QCD vertex corrections and UV counterterm finiteness remain open in QOU and are
    isolated here as an explicit hypothesis class with **no global instance**. -/
class HigherLoopStrongCPFiniteHypothesis (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- Non-factorizable multi-loop electroweak radiative shift $\delta\bar{\theta}_{\mathrm{EW}}$. -/
  deltaThetaEW : K
  /-- Theoretical multi-loop radiative envelope $\varepsilon_{\mathrm{EW}} \ge 0$. -/
  epsEW : K
  epsEW_nonneg : 0 ≤ epsEW
  /-- Open UV-finiteness / Ellis–Gaillard counterterm hypothesis $|\delta\bar{\theta}_{\mathrm{EW}}| \le \varepsilon_{\mathrm{EW}}$. -/
  radiative_shift_bounded : |deltaThetaEW| ≤ epsEW

theorem thetaBarEffective_bounded_of_higherLoopHypothesis
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [h : HigherLoopStrongCPFiniteHypothesis K] :
    |thetaBarEffective (0 : K) 0 h.deltaThetaEW| ≤ h.epsEW ∧ 0 ≤ h.epsEW :=
  ⟨abs_thetaBarEffective_le_of_tree_zero rfl rfl h.radiative_shift_bounded, h.epsEW_nonneg⟩

end HermitianDeterminantAndJarlskog


-- ============================================================================
-- §3b. Casimir table, Markov z₃, Creutz ratio and string tension over a commutative ring
-- ============================================================================

/-! Restated from the former `[Field K]` statements without fractions (owner, 2026-12-07:
"No fractions. Lots doing divided powers. Follow corpus"). Casimir values are given in units of
$C_2/3$, so every entry is an integer; the Markov step and the string tension invert a non-numeral
unit through `Ring.inverse`, like `QOU.Core.MarkovBondRule.markovZ`; the Creutz ratio is stated
cross-multiplied. Over a field each form is the old quotient statement. -/

section CasimirAndStringTensionRing

/-- Three times the $\mathfrak{su}(3)$ quadratic Casimir of the irreducible representation with
    Dynkin labels $(p, q)$: $3\,C_2(p,q) = p^2 + pq + q^2 + 3p + 3q$, an integer. -/
def su3CasimirDynkinScaled (p q : ℕ) : ℤ :=
  (p : ℤ) ^ 2 + p * q + q ^ 2 + 3 * p + 3 * q

/-- **The $\mathfrak{su}(3)_c$ Casimir table in whole-number units** ($D = 3C_2$):
    $D(\mathbf 1, \mathbf 3, \bar{\mathbf 3}, \mathbf 6, \mathbf 8, \mathbf{10}) = 0, 4, 4, 10, 9, 18$;
    Casimir scaling $4\,D(\mathbf 8) = 9\,D(\mathbf 3)$ (the ratio $9/4$); the meson singlet exchange
    $D(\mathbf 1) - D(\mathbf 3) - D(\bar{\mathbf 3}) = -8$ (that is $6 \cdot (-\tfrac43)$); the octet
    exchange $D(\mathbf 8) - D(\mathbf 3) - D(\bar{\mathbf 3}) = 1$ (that is $6 \cdot \tfrac16$); and the
    baryon Y-junction half law $2\,(D(\mathbf 1) - 3 D(\mathbf 3)) = 3\,(D(\mathbf 1) - D(\mathbf 3) - D(\bar{\mathbf 3}))$. -/
theorem su3_casimir_scaling_and_baryon_half_law_scaled :
    su3CasimirDynkinScaled 0 0 = 0 ∧
    su3CasimirDynkinScaled 1 0 = 4 ∧
    su3CasimirDynkinScaled 0 1 = 4 ∧
    su3CasimirDynkinScaled 2 0 = 10 ∧
    su3CasimirDynkinScaled 1 1 = 9 ∧
    su3CasimirDynkinScaled 3 0 = 18 ∧
    4 * su3CasimirDynkinScaled 1 1 = 9 * su3CasimirDynkinScaled 1 0 ∧
    su3CasimirDynkinScaled 0 0 - su3CasimirDynkinScaled 1 0 - su3CasimirDynkinScaled 0 1 = -8 ∧
    su3CasimirDynkinScaled 1 1 - su3CasimirDynkinScaled 1 0 - su3CasimirDynkinScaled 0 1 = 1 ∧
    2 * (su3CasimirDynkinScaled 0 0 - 3 * su3CasimirDynkinScaled 1 0) =
      3 * (su3CasimirDynkinScaled 0 0 - su3CasimirDynkinScaled 1 0 -
        su3CasimirDynkinScaled 0 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

variable {R : Type*} [CommRing R]

/-- The rank-3 Markov denominator $q^2 + 1 + q^{-2}$, with $q^{-1}$ the ring inverse. -/
noncomputable def markovZ3Den (q : R) : R :=
  q ^ 2 + 1 + Ring.inverse q ^ 2

/-- Rank-3 positive-crossing Markov trace step $z_3(q) = q^3 / (q^2 + 1 + q^{-2})$, through
    `Ring.inverse` (total; the Markov step exactly when the denominator is a unit). -/
noncomputable def markovZ3 (q : R) : R :=
  q ^ 3 * Ring.inverse (markovZ3Den q)

/-- Bar-symmetric rank-3 quantum-dimension reciprocal $z_3^{\mathrm{sym}}(q) = 1/(q^2 + 1 + q^{-2})$. -/
noncomputable def markovZ3Sym (q : R) : R :=
  Ring.inverse (markovZ3Den q)

/-- Negative-crossing rank-3 Markov step $z_3^{(-)}(q) = q^{-3}/(q^2 + 1 + q^{-2})$. -/
noncomputable def markovZ3Neg (q : R) : R :=
  Ring.inverse q ^ 3 * Ring.inverse (markovZ3Den q)

/-- The defining relation of the Markov step: $z_3(q)\,(q^2 + 1 + q^{-2}) = q^3$ when the
    denominator is a unit. -/
theorem markovZ3_mul_den {q : R} (h : IsUnit (markovZ3Den q)) :
    markovZ3 q * markovZ3Den q = q ^ 3 := by
  rw [markovZ3, mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

/-- **Bridge to the balanced quantum integer and bar duality**, over a commutative ring with $q$
    and $q - q^{-1}$ units: $[3]_q = q^2 + 1 + q^{-2}$ (`qIntBalZ`), $z_3(q) = q^3/[3]_q$,
    $z_3(q^{-1}) = z_3^{(-)}(q)$ and $z_3(q)\,z_3^{(-)}(q) = z_3^{\mathrm{sym}}(q)^2$. -/
theorem markovZ3_eq_div_qIntBal_and_bar_duality {q : R} (hq : IsUnit q)
    (hsub : IsUnit (q - Ring.inverse q)) :
    qIntBalZ q 3 = markovZ3Den q ∧
    markovZ3 q = q ^ 3 * Ring.inverse (qIntBalZ q 3) ∧
    markovZ3 (Ring.inverse q) = markovZ3Neg q ∧
    markovZ3 q * markovZ3Neg q = (markovZ3Sym q) ^ 2 := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hinvinv : Ring.inverse (Ring.inverse q) = q := by
    obtain ⟨u, rfl⟩ := hq
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have h3 : qIntBalZ q 3 = markovZ3Den q := by
    have hnum : ringZpow q 3 - ringZpow q (-3) =
        (q - Ring.inverse q) * markovZ3Den q := by
      have e1 : ringZpow q 3 = q ^ 3 := QOU.QInteger.ringZpow_natCast q 3
      have e2 : ringZpow q (-3) = Ring.inverse q ^ 3 := by
        simp [ringZpow]
      rw [e1, e2, markovZ3Den]
      linear_combination (q - Ring.inverse q) * hqi
    rw [QOU.QInteger.qIntBalZ, hnum, mul_comm, ← mul_assoc, Ring.inverse_mul_cancel _ hsub, one_mul]
  refine ⟨h3, by rw [h3, markovZ3], ?_, ?_⟩
  · have hden : markovZ3Den (Ring.inverse q) = markovZ3Den q := by
      rw [markovZ3Den, markovZ3Den, hinvinv]; ring
    rw [markovZ3, markovZ3Neg, hden]
  · have hcube : q ^ 3 * Ring.inverse q ^ 3 = 1 := by rw [← mul_pow, hqi, one_pow]
    rw [markovZ3, markovZ3Neg, markovZ3Sym]
    linear_combination (Ring.inverse (markovZ3Den q)) ^ 2 * hcube

/-- **Creutz ratio perimeter cancellation, cross-multiplied**: for a Wilson loop
    $W(R, T) = c_0\,p^{2(R+T)}\,z^{RT}$ over any commutative ring,
    $W(R{+}1, T{+}1)\,W(R, T) = z \cdot W(R{+}1, T)\,W(R, T{+}1)$. Wherever the denominators are
    units this is the Creutz ratio $= z$; no non-vanishing hypothesis is needed for the identity. -/
theorem creutz_ratio_cancels_perimeter (c₀ pPerim zArea : R) (r t : ℕ) :
    let W := fun r t : ℕ => c₀ * pPerim ^ (2 * (r + t)) * zArea ^ (r * t)
    W (r + 1) (t + 1) * W r t = zArea * (W (r + 1) t * W r (t + 1)) := by
  intro W
  dsimp only [W]
  have hp : pPerim ^ (2 * (r + 1 + (t + 1))) * pPerim ^ (2 * (r + t)) =
      pPerim ^ (2 * (r + 1 + t)) * pPerim ^ (2 * (r + (t + 1))) := by
    rw [← pow_add, ← pow_add]; congr 1; omega
  have hz : zArea ^ ((r + 1) * (t + 1)) * zArea ^ (r * t) =
      zArea * (zArea ^ ((r + 1) * t) * zArea ^ (r * (t + 1))) := by
    rw [← pow_add, ← pow_add, ← pow_succ']; congr 1; ring
  linear_combination (c₀ * c₀) * (zArea ^ ((r + 1) * (t + 1)) * zArea ^ (r * t)) * hp +
    (c₀ * c₀) * (pPerim ^ (2 * (r + 1 + t)) * pPerim ^ (2 * (r + (t + 1)))) * hz

/-- Generic algebraic string-tension scaling $\sigma(\hat\sigma, a) = \hat\sigma / a^2$, with
    $a^{-2}$ the ring inverse (total; the quotient wherever $a$ is a unit). -/
noncomputable def wilsonStringTension (sigmaHat aCal : R) : R :=
  sigmaHat * Ring.inverse (aCal ^ 2)

/-- The defining relation $\sigma \cdot a^2 = \hat\sigma$ when $a$ is a unit. -/
theorem wilsonStringTension_mul_sq {sigmaHat aCal : R} (ha : IsUnit aCal) :
    wilsonStringTension sigmaHat aCal * aCal ^ 2 = sigmaHat := by
  rw [wilsonStringTension, mul_assoc, Ring.inverse_mul_cancel _ (ha.pow 2), mul_one]

end CasimirAndStringTensionRing


section CasimirAndStringTensionOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- In an ordered commutative ring the ring inverse of a positive unit is positive. -/
theorem inverse_pos_of_pos {u : K} (hu0 : 0 < u) (hu : IsUnit u) : 0 < Ring.inverse u := by
  have h1 : u * Ring.inverse u = 1 := Ring.mul_inverse_cancel u hu
  by_contra hneg
  push_neg at hneg
  have : u * Ring.inverse u ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu0.le hneg
  rw [h1] at this
  exact absurd this (not_le.mpr one_pos)

/-- **Confinement window, in whole-number units**: over an ordered commutative ring, for a positive
    unit $q$ with $q^2 + 1 + q^{-2}$ a unit, $z_3^{\mathrm{sym}}(q) > 0$ and $3\,z_3^{\mathrm{sym}}(q) \le 1$,
    and if moreover $2q \le 3$ then $0 < z_3(q) < 1$. (The former field statement read
    $z_3^{\mathrm{sym}} \le 1/3$ and $q \le 3/2$.) -/
theorem markovZ3_confinement_bounds {q : K} (hq : 0 < q) (hu : IsUnit q)
    (hd : IsUnit (markovZ3Den q)) :
    0 < markovZ3Sym q ∧
    3 * markovZ3Sym q ≤ 1 ∧
    (2 * q ≤ 3 → 0 < markovZ3 q ∧ markovZ3 q < 1) := by
  set i := Ring.inverse q with hi_def
  have hqi : q * i = 1 := Ring.mul_inverse_cancel q hu
  have hden_sub : markovZ3Den q - 3 = (q - i) ^ 2 := by
    rw [markovZ3Den]; linear_combination 2 * hqi
  have hden3 : 3 ≤ markovZ3Den q := by nlinarith [sq_nonneg (q - i)]
  have hden_pos : 0 < markovZ3Den q := by linarith
  have hS : markovZ3Den q * markovZ3Sym q = 1 := by
    rw [markovZ3Sym]; exact Ring.mul_inverse_cancel _ hd
  have hS_pos : 0 < markovZ3Sym q := inverse_pos_of_pos hden_pos hd
  refine ⟨hS_pos, by nlinarith, ?_⟩
  intro hq32
  have hz : markovZ3 q * markovZ3Den q = q ^ 3 := markovZ3_mul_den hd
  have hz_eq : markovZ3 q = q ^ 3 * markovZ3Sym q := rfl
  have hq3 : 0 < q ^ 3 := pow_pos hq 3
  refine ⟨by rw [hz_eq]; exact mul_pos hq3 hS_pos, ?_⟩
  -- q⁵ < q⁴ + q² + 1, then divide by q² (q² · q⁻² = 1)
  have hpoly : q ^ 5 < q ^ 4 + q ^ 2 + 1 := by
    rcases le_or_gt q 1 with h1 | h1
    · have h54 : q ^ 5 ≤ q ^ 4 := by
        have : q ^ 5 = q ^ 4 * q := by ring
        rw [this]
        exact mul_le_of_le_one_right (pow_nonneg hq.le 4) h1
      nlinarith [sq_nonneg q]
    · have hq2 : 4 * q ^ 2 ≤ 9 := by nlinarith
      have hprod : 8 * (q ^ 2 * (q - 1)) ≤ 9 := by nlinarith
      nlinarith [sq_nonneg q, mul_pos hq hq]
  have hq2den : q ^ 2 * markovZ3Den q = q ^ 4 + q ^ 2 + 1 := by
    rw [markovZ3Den]; linear_combination (q * i + 1) * hqi
  have hlt : q ^ 3 < markovZ3Den q := by
    have hq2pos : 0 < q ^ 2 := pow_pos hq 2
    have : q ^ 2 * q ^ 3 < q ^ 2 * markovZ3Den q := by
      rw [hq2den]; nlinarith
    exact lt_of_mul_lt_mul_left this hq2pos.le
  have : markovZ3 q * markovZ3Den q < 1 * markovZ3Den q := by rw [hz, one_mul]; exact hlt
  exact lt_of_mul_lt_mul_right this hden_pos.le

end CasimirAndStringTensionOrdered


-- ============================================================================
-- §1c. Signed writhe framing phases and ColorSectorCPEven over a commutative ring
-- ============================================================================

/-! Signed framing phases $q^m$ ($m \in \mathbb{Z}$) are taken through the ring inverse
(`ringZpow`), and the substrate action of bar is the division-free `bar q · q = 1`
(`ThetaQcdFramingCp.IsPurePhase`). Over a field these are the former `zpow` / `bar q = q⁻¹`
statements. -/

section CPEvenRing

variable {R : Type*} [CommRing R] [BarInvolution R]

omit [BarInvolution R] in
/-- `ringZpow` at an even exponent is a square. -/
theorem ringZpow_two_mul (q : R) (m : ℤ) : ringZpow q (2 * m) = ringZpow q m * ringZpow q m := by
  unfold ringZpow
  by_cases hm : 0 ≤ m
  · have h2 : 0 ≤ 2 * m := by omega
    have ht : (2 * m).toNat = m.toNat + m.toNat := by omega
    rw [if_pos h2, if_pos hm, ht, pow_add]
  · have h2 : ¬ 0 ≤ 2 * m := by omega
    have ht : (-(2 * m)).toNat = (-m).toNat + (-m).toNat := by omega
    rw [if_neg h2, if_neg hm, ht, pow_add]

/-- With `bar q · q = 1`, bar acts on `q` as the ring inverse and sends `q⁻¹` back to `q`. -/
theorem bar_eq_inverse_and_bar_inverse {q : R} (hbarq : BarInvolution.bar q * q = 1) :
    BarInvolution.bar q = Ring.inverse q ∧ BarInvolution.bar (Ring.inverse q) = q := by
  have hu : IsUnit q := IsUnit.of_mul_eq_one (a := q) _ (by rw [mul_comm]; exact hbarq)
  have h1 : BarInvolution.bar q = Ring.inverse q := by
    calc BarInvolution.bar q = BarInvolution.bar q * (q * Ring.inverse q) := by
          rw [Ring.mul_inverse_cancel q hu, mul_one]
      _ = Ring.inverse q := by rw [← mul_assoc, hbarq, one_mul]
  refine ⟨h1, ?_⟩
  rw [← h1]
  exact BarInvolution.bar_involutive q

/-- Integer-exponent framing phase $q^m$ ($m \in \mathbb{Z}$, through the ring inverse) is a pure
    phase whenever `bar q · q = 1`. -/
theorem purePhase_zpow {q : R} (hbarq : BarInvolution.bar q * q = 1) (m : ℤ) :
    IsPurePhase (ringZpow q m) := by
  have hinv : BarInvolution.bar (Ring.inverse q) * Ring.inverse q = 1 := by
    rw [(bar_eq_inverse_and_bar_inverse hbarq).2, ← (bar_eq_inverse_and_bar_inverse hbarq).1,
      mul_comm]
    exact hbarq
  unfold ringZpow
  split_ifs
  · exact QOU.StandardModel.ThetaQCDFraming.purePhase_qpow hbarq _
  · exact QOU.StandardModel.ThetaQCDFraming.purePhase_qpow hinv _

/-- CP-evenness criterion for signed writhe framing phases:
    `IsCPEven (q ^ m) ↔ q ^ (2 * m) = 1`, over any commutative ring with `bar q · q = 1`. -/
theorem cpEven_zpow_iff {q : R} (hbarq : BarInvolution.bar q * q = 1) (m : ℤ) :
    IsCPEven (ringZpow q m) ↔ ringZpow q (2 * m) = 1 := by
  have hpure : BarInvolution.bar (ringZpow q m) * ringZpow q m = 1 := purePhase_zpow hbarq m
  unfold IsCPEven
  rw [ringZpow_two_mul]
  constructor
  · intro h
    rw [h] at hpure
    exact hpure
  · intro h
    calc BarInvolution.bar (ringZpow q m)
        = BarInvolution.bar (ringZpow q m) * (ringZpow q m * ringZpow q m) := by rw [h, mul_one]
      _ = ringZpow q m := by rw [← mul_assoc, hpure, one_mul]

/-- **Constructive discharge of `ColorSectorCPEven` on mirror-paired vacuum configurations**, over
    any nontrivial commutative ring: for any braid word `w` (in particular `t29GluonBraidWord`,
    realising $T(2,9) \oplus \overline{T(2,9)}$) the closed mirror-paired framing phase
    $q^{w(\beta \oplus \overline{\beta})} = q^0 = 1$ satisfies the axioms of `ColorSectorCPEven`. -/
noncomputable def colorSectorCPEvenOfMirrorPair (R : Type*) [CommRing R] [Nontrivial R] [BarInvolution R]
    (q : R) (hbarq : BarInvolution.bar q * q = 1)
    (w : List BraidCrossing) : ColorSectorCPEven R where
  framingPhase := ringZpow q (writheWord (w ++ mirrorWord w))
  framing_nonzero := by
    rw [(writheWord_mirror_pair_eq_zero w).1, QOU.QInteger.ringZpow_zero]
    exact one_ne_zero
  framing_pure := purePhase_zpow hbarq _
  framing_cp_even := by
    show BarInvolution.bar _ = _
    rw [(writheWord_mirror_pair_eq_zero w).1, QOU.QInteger.ringZpow_zero]
    exact BarInvolution.bar_one

theorem colorSectorCPEvenOfMirrorPair_eq_one (R : Type*) [CommRing R] [Nontrivial R]
    [BarInvolution R] (q : R) (hbarq : BarInvolution.bar q * q = 1)
    (w : List BraidCrossing) :
    (colorSectorCPEvenOfMirrorPair R q hbarq w).framingPhase = 1 := by
  change ringZpow q (writheWord (w ++ mirrorWord w)) = 1
  rw [(writheWord_mirror_pair_eq_zero w).1, QOU.QInteger.ringZpow_zero]

end CPEvenRing

/-- **Strict exclusion of $\theta_{\mathrm{top}} = \pi$ at an ordered substrate $q > 0$, $q \ne 1$**,
    over an ordered commutative ring with `bar q · q = 1`: `IsCPEven (q ^ m)` holds iff $m = 0$,
    which forces $q^m = +1$ and rules out $q^m = -1$; a single unpaired $T(2,9)$ tube ($m = 9$) is
    not CP-even. Signed powers through the ring inverse. -/
theorem cpEven_zpow_iff_zero_and_ne_neg_one
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [BarInvolution K]
    {q : K} (hq_pos : 0 < q) (hq_ne_one : q ≠ 1) (hbarq : BarInvolution.bar q * q = 1) (m : ℤ) :
    (IsCPEven (ringZpow q m) ↔ m = 0) ∧
    (IsCPEven (ringZpow q m) → ringZpow q m = 1 ∧ ringZpow q m ≠ -1) ∧
    ¬ IsCPEven (ringZpow q (writheWord t29GluonBraidWord)) := by
  have hu : IsUnit q := IsUnit.of_mul_eq_one (a := q) _ (by rw [mul_comm]; exact hbarq)
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hu
  have hi_pos : 0 < Ring.inverse q := inverse_pos_of_pos hq_pos hu
  have hi_ne_one : Ring.inverse q ≠ 1 := by
    intro h; apply hq_ne_one; rw [h, mul_one] at hqi; exact hqi
  have hpow_ne : ∀ {x : K}, 0 < x → x ≠ 1 → ∀ {n : ℕ}, n ≠ 0 → x ^ n ≠ 1 := by
    intro x hx0 hx1 n hn h
    rcases lt_or_gt_of_ne hx1 with hlt | hgt
    · exact absurd h (ne_of_lt (pow_lt_one₀ hx0.le hlt hn))
    · exact absurd h (ne_of_gt (one_lt_pow₀ hgt hn))
  have hzpow_eq_one_iff : ∀ k : ℤ, ringZpow q k = 1 ↔ k = 0 := by
    intro k
    constructor
    · intro hk
      unfold ringZpow at hk
      split_ifs at hk with h0
      · by_contra hne
        exact hpow_ne hq_pos hq_ne_one (n := k.toNat) (by omega) hk
      · exact absurd hk (hpow_ne hi_pos hi_ne_one (n := (-k).toNat) (by omega))
    · rintro rfl
      exact QOU.QInteger.ringZpow_zero q
  have hiff : IsCPEven (ringZpow q m) ↔ m = 0 := by
    rw [cpEven_zpow_iff hbarq m, hzpow_eq_one_iff (2 * m)]
    omega
  refine ⟨hiff, ?_, ?_⟩
  · intro hcp
    have hm0 : m = 0 := hiff.mp hcp
    subst hm0
    rw [QOU.QInteger.ringZpow_zero]
    refine ⟨rfl, ?_⟩
    intro h
    have : (0 : K) < 1 := one_pos
    linarith
  · rw [substrate_and_gluon_writhe_identities.2.2.1, cpEven_zpow_iff hbarq 9,
      hzpow_eq_one_iff (2 * 9)]
    omega

/-- **The Markov step at $q = 2$, without fractions**: $21\,z_3(2) = 32$ over any commutative ring
    in which $2$ and $21$ are units (the former field statement read $z_3(2) = 32/21$). -/
theorem markovZ3_two {R : Type*} [CommRing R] (h2 : IsUnit (2 : R)) (h21 : IsUnit (21 : R)) :
    21 * markovZ3 (2 : R) = 32 := by
  have hi2 : 2 * Ring.inverse (2 : R) = 1 := Ring.mul_inverse_cancel _ h2
  have hden4 : markovZ3Den (2 : R) * 4 = 21 := by
    rw [markovZ3Den]; linear_combination (2 * Ring.inverse (2 : R) + 1) * hi2
  have hdu : IsUnit (markovZ3Den (2 : R)) := by
    rw [← hden4] at h21; exact isUnit_of_mul_isUnit_left h21
  have hz := markovZ3_mul_den hdu
  calc 21 * markovZ3 (2 : R) = markovZ3 (2 : R) * markovZ3Den 2 * 4 := by
        rw [← hden4]; ring
    _ = 32 := by rw [hz]; norm_num

end QOU.StandardModel.StrongCPWritheCancellationAndStringTension
