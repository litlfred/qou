import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# QOU.MassTheory.InvariantsBeyondMassTrace

The mass identity is a Markov trace. This file proves three exact facts about the
invariants one might add to it. Each has a plain-language statement.

* **L1 (determinants read only the writhe).** If two group elements `a, b` satisfy the
  braid relation `a b a = b a b`, then every homomorphism to a commutative group takes the
  same value on `a` and on `b`. So the determinant of any matrix representation of the
  three-strand braid group, evaluated on a braid word, depends only on the writhe
  (the signed letter count): `det ρ(w) = (det ρ(σ₁))^{writhe w}`.
* **L2 (electron = stabilised meson in every representation).** The electron word
  `σ₁σ₂σ₁` is conjugate to `σ₁²σ₂`, the Markov stabilisation of the meson word `σ₁²`
  (already in the free group: `σ₁σ₂σ₁ = σ₁⁻¹ (σ₁σ₁σ₂) σ₁`). So every class function,
  in particular every character `tr ρ(·)` of every matrix representation, agrees on them.
  No invariant of three-strand braids up to conjugation separates the electron from the
  stabilised meson; a separating invariant must read the strand count, the framing, or a
  colour label.
* **L3 (fixed points of Bring's symmetries).** Bring's curve is the `S₅`-cover of the
  sphere with branching data `(2,4,5)`, generating vector `x = (0 1)`, `y`, `z = (0 1 2 3 4)`
  with `x y z = 1`. Macbeath's formula counts the fixed points of `g ≠ 1` as
  `|C(g)| · Σᵢ #{k : 0 < k < mᵢ, cᵢ^k ∼ g} / mᵢ`. For every non-identity class this equals
  `2 − 2χ(g)`, where `χ(g) = sign(g)·(#fix_{Fin 5}(g) − 1)` is the character of
  `std ⊗ sgn` (the representation on holomorphic differentials). Counts by class:
  `(01)`: 6, `(01)(23)`: 2, `(012)`: 0, `(012)(34)`: 0, `(0123)`: 2, `(01234)`: 4.
  The check is a finite computation (`decide`) over the 120 permutations.

* **L4 (the annular class separates them).** In the HOMFLY skein of the annulus
  (Turaev: the polynomial ring on the core curves `A_m`, `A_m` winding `m` times), the skein
  relation `σ² = hσ + 1` sends the meson `σ₁²` (two strands) to `A₁² + h A₂` and the electron
  `σ₁σ₂σ₁ ∼ σ₁²σ₂ = σ₂ + h σ₁σ₂` (three strands) to `A₁A₂ + h A₃`. The two classes are
  different polynomials (L4 below: they differ already at `h = 0`, where they are the power
  sums `p₁²` and `p₁p₂` of the cycle types). The planar evaluation (the Markov trace) sends both to
  the same value up to the factor of one positive kink (`δz` in Ocneanu normalisation:
  electron `δ²z(1 + hz)`, meson `δ(1 + hz)`). The skein reduction is cited (Turaev, solid torus;
  Aiston–Morton 1997), not formalised; L4 proves only that the two classes differ.

* **N31 (named choice, Carl's tap 2026-12-04).** `AnnularParticleLabel` is the conjecture class
  (no instance) for reading a particle's label beside its mass as this annular class; given it,
  the meson and the electron carry different labels. The mass is unchanged.

Scope: L1 and L2 are group theory valid for any representation over any commutative ring.
L3 checks the numerical agreement of the two counts; the Lefschetz and Macbeath theorems
that give them their geometric meaning are cited, not formalised. No real numbers and no
measured values occur.

Write-up: `docs/audits/2026-12-04-invariants-beyond-mass-trace.md`; bean qou-wp3y.
**Ground ring**: any `CommRing` (L1, L2); `ℤ` (L3).
-/

namespace QOU.MassTheory.InvariantsBeyondMassTrace

/-! ## L1: homomorphisms to commutative groups read only the writhe -/

section L1

variable {G A : Type*} [Group G] [CommGroup A]

/-- If `a b a = b a b` then any homomorphism to a commutative group identifies `a` and `b`. -/
theorem hom_eq_of_braid (φ : G →* A) {a b : G} (h : a * b * a = b * a * b) :
    φ a = φ b := by
  have h' := congrArg φ h
  simp only [map_mul] at h'
  -- in a commutative group: φa² φb = φb² φa
  have : φ a * (φ a * φ b) = φ b * (φ a * φ b) := by
    calc φ a * (φ a * φ b) = φ a * φ b * φ a := by rw [mul_comm (φ a) (φ a * φ b)]
      _ = φ b * φ a * φ b := h'
      _ = φ b * (φ a * φ b) := by rw [mul_assoc, mul_comm (φ a) (φ b)]
  exact mul_right_cancel this

/-- A three-strand braid word: letters `(i, s)` with `i = false` for `σ₁`, `true` for `σ₂`,
and `s = true` for a positive crossing. -/
abbrev Word := List (Bool × Bool)

/-- Evaluate a word given images of the two generators. -/
def eval (a b : G) : Word → G
  | [] => 1
  | (i, s) :: w => (if i then (if s then b else b⁻¹) else (if s then a else a⁻¹)) * eval a b w

/-- Writhe: the number of positive letters minus the number of negative letters. -/
def writhe : Word → ℤ
  | [] => 0
  | (_, s) :: w => (if s then 1 else -1) + writhe w

/-- **L1.** A homomorphism to a commutative group, on a braid word, is `φ(σ₁)^writhe`. -/
theorem hom_eval_eq_zpow_writhe (φ : G →* A) {a b : G} (h : a * b * a = b * a * b)
    (w : Word) : φ (eval a b w) = φ a ^ writhe w := by
  have hab := hom_eq_of_braid φ h
  induction w with
  | nil => simp [eval, writhe]
  | cons x w ih =>
    obtain ⟨i, s⟩ := x
    cases i <;> cases s <;>
      simp [eval, writhe, map_mul, ih, hab, zpow_add, zpow_neg, zpow_one]

/-- **L1 for determinants.** For any representation of the braid relation by invertible
matrices over a commutative ring, `det ρ(w) = (det ρ(σ₁))^{writhe w}`. -/
theorem det_eval_eq_zpow_writhe {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    {a b : (Matrix n n R)ˣ} (h : a * b * a = b * a * b) (w : Word) :
    Units.map (Matrix.detMonoidHom : Matrix n n R →* R) (eval a b w)
      = Units.map (Matrix.detMonoidHom : Matrix n n R →* R) a ^ writhe w :=
  hom_eval_eq_zpow_writhe (Units.map (Matrix.detMonoidHom : Matrix n n R →* R)) h w

end L1

/-! ## L2: the electron and the stabilised meson are conjugate -/

section L2

variable {G : Type*} [Group G]

/-- `σ₁σ₂σ₁ = σ₁⁻¹ (σ₁σ₁σ₂) σ₁`, already in the free group. -/
theorem electron_conj_stabMeson (a b : G) : a * b * a = a⁻¹ * (a * a * b) * a := by
  group

/-- **L2.** Every class function agrees on the electron word and the stabilised meson. -/
theorem classFun_electron_eq_stabMeson {X : Type*} (f : G → X)
    (hf : ∀ g x, f (g⁻¹ * x * g) = f x) (a b : G) : f (a * b * a) = f (a * a * b) := by
  rw [electron_conj_stabMeson, hf]

/-- **L2 for characters.** For every representation by invertible matrices over a
commutative ring, the traces of the electron word and the stabilised meson word agree. -/
theorem trace_electron_eq_stabMeson {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]
    (a b : (Matrix n n R)ˣ) :
    Matrix.trace ((a * b * a : (Matrix n n R)ˣ) : Matrix n n R)
      = Matrix.trace ((a * a * b : (Matrix n n R)ˣ) : Matrix n n R) := by
  refine classFun_electron_eq_stabMeson
    (fun u : (Matrix n n R)ˣ => Matrix.trace (u : Matrix n n R)) ?_ a b
  intro g x
  simp only [Units.val_mul]
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, Units.mul_inv, Matrix.one_mul]

end L2

/-! ## L3: fixed points of `S₅` on Bring's curve -/

section L3

open Equiv

/-- The order-2 generator `x = (0 1)`. -/
def gx : Perm (Fin 5) := swap 0 1

/-- The order-5 generator `z = (0 1 2 3 4)`, `i ↦ i + 1`. -/
def gz : Perm (Fin 5) := finRotate 5

/-- The order-4 generator `y = x⁻¹ z⁻¹`, so that `x y z = 1`. -/
def gy : Perm (Fin 5) := gx⁻¹ * gz⁻¹

theorem gen_product : gx * gy * gz = 1 := by decide +kernel

theorem gx_order : gx ^ 2 = 1 ∧ gx ≠ 1 := by decide +kernel
theorem gy_order : gy ^ 4 = 1 ∧ gy ^ 2 ≠ 1 := by decide +kernel
theorem gz_order : gz ^ 5 = 1 ∧ gz ≠ 1 := by decide +kernel

/-- Conjugacy in `S₅`, decided by search. -/
def conj (g h : Perm (Fin 5)) : Bool := decide (∃ k : Perm (Fin 5), k * g * k⁻¹ = h)

/-- Size of the centraliser. -/
def centSize (g : Perm (Fin 5)) : ℕ :=
  (Finset.univ.filter (fun k : Perm (Fin 5) => k * g = g * k)).card

/-- `#{k : 0 < k < m, c^k ∼ g}`. -/
def powConjCount (c : Perm (Fin 5)) (m : ℕ) (g : Perm (Fin 5)) : ℕ :=
  ((Finset.range m).filter (fun k => 0 < k ∧ conj (c ^ k) g)).card

/-- Macbeath's fixed-point count for the cover with generating vector `(gx, gy, gz)`,
branch orders `(2, 4, 5)`, written with a common denominator `20 = lcm(2,4,5)`:
`fix(g) = |C(g)| (10·n₂ + 5·n₄ + 4·n₅) / 20`. -/
def macbeathFix (g : Perm (Fin 5)) : ℤ :=
  (centSize g * (10 * powConjCount gx 2 g + 5 * powConjCount gy 4 g
    + 4 * powConjCount gz 5 g) / 20 : ℕ)

/-- Character of `std ⊗ sgn`: `sign(g) · (#fixed points on Fin 5 − 1)`. -/
def chiStdSgn (g : Perm (Fin 5)) : ℤ :=
  (Perm.sign g : ℤ) * ((Finset.univ.filter (fun i => g i = i)).card - 1 : ℤ)

/-- Class representatives of the six non-identity classes of `S₅`. -/
def reps : List (Perm (Fin 5)) :=
  [swap 0 1, swap 0 1 * swap 2 3, swap 0 1 * swap 1 2,
   swap 0 1 * swap 1 2 * swap 3 4, swap 0 1 * swap 1 2 * swap 2 3, finRotate 5]

/-- The division by `20` in `macbeathFix` is exact on every non-identity class. -/
theorem macbeath_numerator_dvd : ∀ g ∈ reps,
    (centSize g * (10 * powConjCount gx 2 g + 5 * powConjCount gy 4 g
      + 4 * powConjCount gz 5 g)) % 20 = 0 := by
  decide +kernel

/-- **L3.** For every non-identity class, Macbeath's count equals `2 − 2χ_{std⊗sgn}`. -/
theorem macbeathFix_eq_lefschetz : ∀ g ∈ reps, macbeathFix g = 2 - 2 * chiStdSgn g := by
  decide +kernel

/-- The fixed-point counts by class: 6, 2, 0, 0, 2, 4. -/
theorem fixed_point_table : reps.map macbeathFix = [6, 2, 0, 0, 2, 4] := by decide +kernel

/-- The identity: `χ(1) = 4 = genus`, and `2 − 2·4 = −6` is Bring's Euler characteristic. -/
theorem chiStdSgn_one : chiStdSgn 1 = 4 ∧ 2 - 2 * chiStdSgn 1 = -6 := by decide +kernel

end L3

/-! ## L4: the annular classes of the meson and the electron differ -/

section L4

open MvPolynomial

/-- Variables: `h`, then the core curves `A₁, A₂, A₃` of the annulus. -/
inductive AnnVar | h | A1 | A2 | A3
  deriving DecidableEq

/-- Annular class of the meson `σ₁²`: `A₁² + h A₂`. -/
noncomputable def mesonAnnular : MvPolynomial AnnVar ℤ :=
  X .A1 ^ 2 + X .h * X .A2

/-- Annular class of the electron `σ₁σ₂σ₁`: `A₁A₂ + h A₃`. -/
noncomputable def electronAnnular : MvPolynomial AnnVar ℤ :=
  X .A1 * X .A2 + X .h * X .A3

/-- **L4.** The two annular classes are different. Proof: evaluate at `h = 0`,
`A₁ = 2`, `A₂ = 3`, `A₃ = 5` (giving `4` and `6`). -/
theorem mesonAnnular_ne_electronAnnular : mesonAnnular ≠ electronAnnular := by
  intro hEq
  have := congrArg (MvPolynomial.eval (fun v : AnnVar => match v with
    | .h => (0 : ℤ) | .A1 => 2 | .A2 => 3 | .A3 => 5)) hEq
  simp [mesonAnnular, electronAnnular] at this

/-- **Planar shadow.** The planar evaluation (the Markov trace with the Ocneanu
normalisation `E_n(x) = δⁿ tr(x)`, `tr(σ₁⋯σ_{m−1}) = z^{m−1}`) sends the core curve `A_m` to
`δ^m z^{m−1}` and `h` to `h`. -/
noncomputable def planarEval {K : Type*} [CommRing K] (h δ z : K) :
    MvPolynomial AnnVar ℤ →+* K :=
  MvPolynomial.eval₂Hom (Int.castRingHom K) (fun v => match v with
    | .h => h | .A1 => δ | .A2 => δ ^ 2 * z | .A3 => δ ^ 3 * z ^ 2)

/-- **The mass is the planar shadow.** The planar evaluations of the electron and the meson
differ by exactly one positive-kink factor `δz`, which the framing correction of
`def:mass-identity` removes; the annular classes themselves differ (L4). -/
theorem planarEval_electron_eq_kink_mul_meson {K : Type*} [CommRing K] (h δ z : K) :
    planarEval h δ z electronAnnular = δ * z * planarEval h δ z mesonAnnular := by
  simp [planarEval, electronAnnular, mesonAnnular]
  ring

end L4

/-! ## N31: the annular particle label (named choice, conjecture class) -/

section N31

/-- **Named choice N31, the annular particle label** (conjecture class, no instance).
Beside its mass, a word on `n` strands carries the class `label n w` of its closure in the solid
torus around the braid axis, in the HOMFLY skein of the annulus (Turaev's polynomial ring on the
core curves `A_m`). The fields record the two values that the skein relation `σ² = hσ + 1` gives
(cited reduction: Aiston–Morton 1997, closure map H_n → skein of the annulus; Turaev, Conway module of the solid torus): the meson `σ₁²` on two strands has class `A₁² + h A₂`, the electron
`σ₁σ₂σ₁` on three strands has class `A₁A₂ + h A₃`. -/
class AnnularParticleLabel (label : ℕ → Word → MvPolynomial AnnVar ℤ) : Prop where
  meson_class : label 2 [(false, true), (false, true)] = mesonAnnular
  electron_class : label 3 [(false, true), (true, true), (false, true)] = electronAnnular

/-- **Given N31, the meson and the electron carry different labels**, although their masses agree
(their closures are the same Hopf link). -/
theorem meson_label_ne_electron_label (label : ℕ → Word → MvPolynomial AnnVar ℤ)
    [AnnularParticleLabel label] :
    label 2 [(false, true), (false, true)]
      ≠ label 3 [(false, true), (true, true), (false, true)] := by
  rw [AnnularParticleLabel.meson_class (label := label),
    AnnularParticleLabel.electron_class (label := label)]
  exact mesonAnnular_ne_electronAnnular

end N31

/-! ## L5: the label is determined by the block characters, away from three roots of unity -/

section L5

/-- The character table of `H₃(q)` on the cocenter basis `1, σ₁, σ₁σ₂` (closures `A₁³, A₁A₂, A₃`).
Rows: the irreducibles `(3)`, `(1,1,1)`, `(2,1)`, with `σ` acting by `q` and `−q⁻¹`. -/
def heckeTable3 {K : Type*} [Field K] (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![1, q, q ^ 2; 1, -q⁻¹, q⁻¹ ^ 2; 2, q - q⁻¹, -1]

/-- **L5.** `det = (q² + 1)(q⁴ + q² + 1)/q³`. -/
theorem det_heckeTable3 {K : Type*} [Field K] (q : K) (hq : q ≠ 0) :
    (heckeTable3 q).det = (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) / q ^ 3 := by
  rw [heckeTable3, Matrix.det_fin_three]
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons,
    Matrix.head_fin_const, Matrix.tail_cons] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^5*q⁻¹^2 - q^4*q⁻¹ - 2*q^3*q⁻¹^2 - q^3 - 2*q^2*q⁻¹ - 2*q*q⁻¹^2 - q - q⁻¹) * (mul_inv_cancel₀ hq))

/-- **L5 (consequence).** If `q² ≠ −1` and `q⁴ + q² + 1 ≠ 0` (that is, `q` is not a primitive
4th, 3rd or 6th root of unity), the table is invertible, so the annular label of a three-strand
word is determined by its block characters, and conversely. -/
theorem heckeTable3_det_ne_zero {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
    (h1 : q ^ 2 + 1 ≠ 0) (h2 : q ^ 4 + q ^ 2 + 1 ≠ 0) : (heckeTable3 q).det ≠ 0 := by
  rw [det_heckeTable3 q hq]
  exact div_ne_zero (mul_ne_zero h1 h2) (pow_ne_zero 3 hq)

end L5

/-! ## L6: the `h = 0` shadow of the label is the cycle type of the closure permutation -/

section L6

open Equiv

/-- The permutation of a word on three strands (`σ₁ ↦ (0 1)`, `σ₂ ↦ (1 2)`, sign ignored). -/
def wordPerm : Word → Perm (Fin 3)
  | [] => 1
  | (i, _) :: w => (if i then swap 1 2 else swap 0 1) * wordPerm w

/-- Corpus words on three strands (`false` = `σ₁`, `true` = `σ₂`; second entry = sign). -/
def electronW : Word := [(false, true), (true, true), (false, true)]
def muonW : Word := [(false, true), (false, true), (false, true), (false, true), (true, false)]
def tauW : Word := List.replicate 6 (false, true) ++ [(true, false)]
def protonW : Word := [(false, true), (true, false), (false, true), (true, false),
  (false, true), (true, false)]
def fig8W : Word := [(false, true), (true, false), (false, true), (true, false)]

/-- **L6.** Cycle types (the `h = 0` shadow `A_μ` of the annular label, each cycle of length `m`
being a component winding `m` times around the axis): the three charged leptons give `(2,1)`
(their nontrivial cycle has length 2: `A₁A₂`), the Borromean proton gives `(1,1,1)` (`A₁³`), and
`4₁ = (σ₁σ₂⁻¹)²` gives `(3)` (`A₃`). -/
theorem lepton_cycleType :
    (wordPerm electronW).cycleType = {2} ∧ (wordPerm muonW).cycleType = {2} ∧
      (wordPerm tauW).cycleType = {2} := by
  decide +kernel

theorem proton_perm_one : wordPerm protonW = 1 := by decide +kernel

theorem fig8_cycleType : (wordPerm fig8W).cycleType = {3} := by decide +kernel

end L6

/-! ## L7–L9: the meson as quark + antiquark (one strand reversed) -/

section L7

/-- Linking number of the two-component closure of `σ₁^w` on two strands (`w` even): half the
sum of the signs of the inter-component crossings. With both strands upward every crossing
has sign `+1`; reversing one strand negates every inter-component crossing sign. -/
def lkTwoStrand (w : ℤ) (reversed : Bool) : ℤ := (if reversed then -w else w) / 2

/-- **L7.** The meson word `σ₁²` closes to the positive Hopf link (`lk = 1`) when both strands
point up, and to the negative Hopf link (`lk = −1`) when the antiquark strand is reversed.
(Two-component two-crossing links are classified by their linking number, so the reversed
closure is the negative Hopf link, the closure of `σ₁⁻²`.) -/
theorem meson_lk : lkTwoStrand 2 false = 1 ∧ lkTwoStrand 2 true = -1 := by decide

end L7

section L8

/-- **L8 (triality).** Let `ω` be a primitive cube root of unity, the centre of `SU(3)` acting on
`W` by `ω` and on `W̄` by `ω⁻¹`, hence on a word with `a` up-strands and `b` down-strands by
`ω^(a−b)`. A colour-singlet vector can exist only if `ω^(a−b) = 1`, i.e. `3 ∣ a − b`. -/
theorem singlet_needs_triality_zero {K : Type*} [Field K] {V : Type*} [AddCommGroup V]
    [Module K V] (ω : K) (k : ℕ) (v : V) (hv : v ≠ 0) (hfix : ω ^ k • v = v) : ω ^ k = 1 := by
  by_contra hne
  have : (ω ^ k - 1) • v = 0 := by rw [sub_smul, hfix, one_smul, sub_self]
  exact hv ((smul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hne))

/-- For a primitive cube root of unity, `ω^k = 1 ↔ 3 ∣ k`. -/
theorem cube_root_pow_eq_one_iff {K : Type*} [Field K] (ω : K) (hω : IsPrimitiveRoot ω 3)
    (k : ℕ) : ω ^ k = 1 ↔ 3 ∣ k :=
  hω.pow_eq_one_iff_dvd k

/-- Bidegrees `a − b`: meson `(1,1)` → 0, baryon `(3,0)` → 3, single quark `(1,0)` → 1,
diquark `(2,0)` → 2. Only the meson and the baryon have triality zero. -/
theorem triality_table : 3 ∣ (1 - 1 : ℕ) ∧ 3 ∣ (3 - 0 : ℕ) ∧ ¬ 3 ∣ (1 - 0 : ℕ) ∧
    ¬ 3 ∣ (2 - 0 : ℕ) := by decide

/-- Weights of `sl₃` in coordinates `ℤ³` (modulo `(1,1,1)`); the fundamental `W` has the weights
`e₀, e₁, e₂` and `W̄` has `−e₀, −e₁, −e₂`. Triality is the coordinate sum modulo 3, which is
well defined on `ℤ³/(1,1,1)ℤ`. -/
def triality (v : Fin 3 → ℤ) : ZMod 3 := ((v 0 + v 1 + v 2 : ℤ) : ZMod 3)

def eW (i : Fin 3) : Fin 3 → ℤ := fun j => if i = j then 1 else 0

theorem triality_add (u v : Fin 3 → ℤ) : triality (u + v) = triality u + triality v := by
  simp only [triality, Pi.add_apply]; push_cast; ring

theorem triality_W (i : Fin 3) : triality (eW i) = 1 := by fin_cases i <;> decide
theorem triality_Wbar (i : Fin 3) : triality (-eW i) = -1 := by fin_cases i <;> decide

/-- A weight of `W^{⊗a} ⊗ W̄^{⊗b}`: a choice of `a` fundamental weights and `b` dual weights. -/
def tensorWeight (ups downs : List (Fin 3)) : Fin 3 → ℤ :=
  (ups.map eW).sum - (downs.map eW).sum

/-- **L8′ (triality of every weight).** Every weight of `W^{⊗a} ⊗ W̄^{⊗b}` has triality `a − b`. -/
theorem triality_tensorWeight (ups downs : List (Fin 3)) :
    triality (tensorWeight ups downs) = (ups.length : ZMod 3) - downs.length := by
  have key : ∀ l : List (Fin 3), triality (l.map eW).sum = l.length := by
    intro l
    induction l with
    | nil => decide
    | cons i l ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, triality_add, ih, triality_W]
      push_cast; ring
  have hneg : ∀ v : Fin 3 → ℤ, triality (-v) = -triality v := by
    intro v; simp only [triality, Pi.neg_apply]; push_cast; ring
  rw [tensorWeight, sub_eq_add_neg, triality_add, hneg, key, key, sub_eq_add_neg]

/-- **Colour singlets need triality zero.** A singlet is an invariant vector, so it has weight `0`
(modulo `(1,1,1)`, i.e. triality `0`); hence `a ≡ b (mod 3)`. Mesons `(1,1)`, baryons `(3,0)`,
tetraquarks `(2,2)` and pentaquarks `(4,1)` qualify; single quarks `(1,0)` and diquarks `(2,0)`
do not. -/
theorem singlet_weight_needs (ups downs : List (Fin 3))
    (h0 : triality (tensorWeight ups downs) = 0) : (ups.length : ZMod 3) = downs.length := by
  rw [triality_tensorWeight, sub_eq_zero] at h0; exact h0

theorem exotic_table :
    ((2 : ℕ) : ZMod 3) = ((2 : ℕ) : ZMod 3) ∧ ((4 : ℕ) : ZMod 3) = ((1 : ℕ) : ZMod 3) ∧
      ((2 : ℕ) : ZMod 3) ≠ ((0 : ℕ) : ZMod 3) ∧ ((1 : ℕ) : ZMod 3) ≠ ((0 : ℕ) : ZMod 3) := by
  decide

end L8

section L9

variable {R : Type*} [Field R]

/-- Two-strand Ocneanu weights (convention D), as in `MesonElectronMassCoincidence`. -/
def y2 (q : R) : R := (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2
def y11 (q : R) : R := q ^ 2 / (q ^ 2 + 1) ^ 2

/-- Normalised two-strand trace of `σ₁^w`. -/
def trace2 (q : R) (w : ℤ) : R := y2 q * q ^ w + y11 q * (-q⁻¹) ^ w

/-- Framing-corrected two-strand mass of `σ₁^w`: `[2]² q^{−2w} tr₂(σ₁^w)` (def:mass-identity). -/
def mass2 (q : R) (w : ℤ) : R := (q + q⁻¹) ^ 2 * (q ^ (2 * w))⁻¹ * trace2 q w

/-- **L9.** The reversed-strand meson (negative Hopf link, writhe `−2`) has mass `q⁶` times the
same-orientation meson (positive Hopf link), which is the electron's mass. With the antiquark
strand read as the dual (reversed) strand this applies to `π⁺ = σ₁²`; for `π⁻ = σ₁⁻²` the
reversal gives the positive Hopf link and the electron's mass. So the reading swaps which pion
coincides with the electron; it does not remove the coincidence. -/
theorem mass2_reversed_meson (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass2 q (-2) = q ^ 6 * mass2 q 2 := by
  simp [mass2, trace2, y2, y11, zpow_neg] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, zpow_ofNat, zpow_neg, inv_neg, inv_inv])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^4*(q ^ 2 + 1)⁻¹^2*(q + q⁻¹)^2*(q*q⁻¹ + 1)*(q^6*q⁻¹^2 + q^4*q⁻¹^2 + q^4 + q^2*q⁻¹^4 + q^2*q⁻¹^2 + q⁻¹^2)) * (mul_inv_cancel₀ hq))

/-- The two-strand weights are invariant under `q ↦ q⁻¹`. -/
theorem y2_inv (q : R) (hq : q ≠ 0) : y2 q⁻¹ = y2 q := by
  have hu : q⁻¹ ^ 4 ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
  have e1 : q⁻¹ ^ 4 + q⁻¹ ^ 2 + 1 = (q ^ 4 + q ^ 2 + 1) * q⁻¹ ^ 4 := by linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  have e2 : (q⁻¹ ^ 2 + 1) ^ 2 = (q ^ 2 + 1) ^ 2 * q⁻¹ ^ 4 := by
    linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + 2*q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  rw [y2, y2, e1, e2, mul_div_mul_right _ _ hu]
theorem y11_inv (q : R) (hq : q ≠ 0) : y11 q⁻¹ = y11 q := by
  have hu : q⁻¹ ^ 4 ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
  have e1 : q⁻¹ ^ 2 = q ^ 2 * q⁻¹ ^ 4 := by linear_combination (-q⁻¹^2*(q*q⁻¹ + 1)) * mul_inv_cancel₀ hq
  have e2 : (q⁻¹ ^ 2 + 1) ^ 2 = (q ^ 2 + 1) ^ 2 * q⁻¹ ^ 4 := by
    linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + 2*q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  rw [y11, y11, e2, e1, mul_div_mul_right _ _ hu]

/-- **L9′ (two strands, every `w`).** The antiparticle `σ₁^{−w}` of `σ₁^w` has mass
`m(σ₁^w)(q⁻¹)`: on two strands too, crossing reversal acts on the mass as `q ↦ q⁻¹`
(pions `σ₁^{±2}`, `W = σ₁⁴`, `Z = σ₁⁶`). -/
theorem mass2_mirror (q : R) (hq : q ≠ 0) (w : ℤ) : mass2 q (-w) = mass2 q⁻¹ w := by
  simp only [mass2, trace2, y2_inv q hq, y11_inv q hq, inv_inv, inv_zpow', neg_inv]
  rw [show q + q⁻¹ = q⁻¹ + q by ring, neg_neg, mul_neg]

end L9

/-! ## L10: crossing reversal acts on the mass as `q ↦ q⁻¹` -/

section L10

variable {K : Type*} [Field K]

/-- `σ₁, σ₂` on the `(2,1)` block of `H₃` (`σ` has eigenvalues `q, −q⁻¹`). -/
def s1m (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 1, -q⁻¹]
def s2m (q : K) : Matrix (Fin 2) (Fin 2) K := !![-q⁻¹, 1; 0, q]

/-- The inverse of `σ` at `q` is `σ` at `q⁻¹`, on both generators. -/
theorem s1m_mul_inv (q : K) (hq : q ≠ 0) : s1m q * s1m q⁻¹ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s1m, Matrix.mul_apply, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))
theorem s2m_mul_inv (q : K) (hq : q ≠ 0) : s2m q * s2m q⁻¹ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s2m, Matrix.mul_apply, Fin.sum_univ_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (1) * (mul_inv_cancel₀ hq))

/-- Image of a three-strand word on the `(2,1)` block. -/
def evalM (q : K) : Word → Matrix (Fin 2) (Fin 2) K
  | [] => 1
  | (i, s) :: w => (if i then (if s then s2m q else s2m q⁻¹)
      else (if s then s1m q else s1m q⁻¹)) * evalM q w

/-- Crossing reversal (the corpus antiparticle map, `def:antiparticle`). -/
def mirror (w : Word) : Word := w.map (fun x => (x.1, !x.2))

theorem evalM_mirror (q : K) (w : Word) : evalM q (mirror w) = evalM q⁻¹ w := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    obtain ⟨i, s⟩ := x
    cases i <;> cases s <;> simp_all [evalM, mirror]

theorem writhe_mirror (w : Word) : writhe (mirror w) = -writhe w := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    obtain ⟨i, s⟩ := x
    cases s <;> simp_all [writhe, mirror] <;> ring

/-- Convention-D weights (no `(1,1,1)` block). -/
def y3 (q : K) : K := (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2
def y21 (q : K) : K := q ^ 2 / (q ^ 2 + 1) ^ 2

/-- Framing-corrected three-strand mass (`def:mass-identity`):
`[2]³ q^{−2w} (y₃ q^w + y₂₁ tr ρ₍₂,₁₎(β))`, `w` the writhe. -/
def mass3 (q : K) (w : Word) : K :=
  (q + q⁻¹) ^ 3 * q ^ (-2 * writhe w) * (y3 q * q ^ writhe w + y21 q * (evalM q w).trace)

theorem y3_inv (q : K) (hq : q ≠ 0) : y3 q⁻¹ = y3 q := by
  have hu : q⁻¹ ^ 4 ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
  have e1 : q⁻¹ ^ 4 + 1 = (q ^ 4 + 1) * q⁻¹ ^ 4 := by linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  have e2 : (q⁻¹ ^ 2 + 1) ^ 2 = (q ^ 2 + 1) ^ 2 * q⁻¹ ^ 4 := by
    linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + 2*q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  rw [y3, y3, e1, e2, mul_div_mul_right _ _ hu]
theorem y21_inv (q : K) (hq : q ≠ 0) : y21 q⁻¹ = y21 q := by
  have hu : q⁻¹ ^ 4 ≠ 0 := pow_ne_zero _ (inv_ne_zero hq)
  have e1 : q⁻¹ ^ 2 = q ^ 2 * q⁻¹ ^ 4 := by linear_combination (-q⁻¹^2*(q*q⁻¹ + 1)) * mul_inv_cancel₀ hq
  have e2 : (q⁻¹ ^ 2 + 1) ^ 2 = (q ^ 2 + 1) ^ 2 * q⁻¹ ^ 4 := by
    linear_combination (-(q*q⁻¹ + 1)*(q^2*q⁻¹^2 + 2*q⁻¹^2 + 1)) * mul_inv_cancel₀ hq
  rw [y21, y21, e2, e1, mul_div_mul_right _ _ hu]

/-- **L10.** For every three-strand word, the mass of its antiparticle (crossing reversal) is
its own mass with `q` replaced by `q⁻¹`. -/
theorem mass3_mirror (q : K) (hq : q ≠ 0) (w : Word) :
    mass3 q (mirror w) = mass3 q⁻¹ w := by
  simp only [mass3, evalM_mirror, writhe_mirror, y3_inv q hq, y21_inv q hq, inv_inv,
    inv_zpow']
  ring_nf

/-- The electron word `σ₁σ₂σ₁`. -/
def electronWord : Word := [(false, true), (true, true), (false, true)]

/-- **L10, electron.** `m(e⁻) = (q²+1)(q⁴+1)/q⁶` and `m(e⁺) = (q²+1)(q⁴+1)`: the positron is
`q⁶` times the electron. They agree only if `q⁶ = 1`. -/
theorem mass3_electron (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    mass3 q electronWord = (q ^ 2 + 1) * (q ^ 4 + 1) / q ^ 6 ∧
    mass3 q (mirror electronWord) = (q ^ 2 + 1) * (q ^ 4 + 1) := by
  constructor
  · simp [mass3, electronWord, evalM, writhe, s1m, s2m, y3, y21, Matrix.trace_fin_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, zpow_ofNat, zpow_neg, inv_neg, inv_inv])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q⁻¹^6*(q^20*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 + q^19*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 + 3*q^18*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 + q^18*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 + 3*q^17*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 + q^17*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 + 4*q^16*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 - q^16*q⁻¹^10 + 3*q^16*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 + q^16*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 + 4*q^15*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^15*q⁻¹^9 + 3*q^15*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 + q^15*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + 4*q^14*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 - q^14*q⁻¹^10 + 4*q^14*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^14*q⁻¹^8 + 3*q^14*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 + q^14*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + 4*q^13*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^9 + 4*q^13*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^7 + 3*q^13*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + q^13*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + 3*q^12*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 - q^12*q⁻¹^10 + 4*q^12*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^12*q⁻¹^8 + 4*q^12*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^12*q⁻¹^6 + 3*q^12*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + q^12*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + 3*q^11*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^11*q⁻¹^9 + 4*q^11*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^11*q⁻¹^7 + 4*q^11*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^11*q⁻¹^5 + 3*q^11*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + q^11*q⁻¹*(q ^ 2 + 1)⁻¹^2 + q^10*q⁻¹^10*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^10 + 3*q^10*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^8 + 4*q^10*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^6 + 4*q^10*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^4 + 3*q^10*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 + q^10*(q ^ 2 + 1)⁻¹^2 + q^9*q⁻¹^9*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^9 + 3*q^9*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^7 + 4*q^9*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^5 + 4*q^9*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^9*q⁻¹^3 + 3*q^9*q⁻¹*(q ^ 2 + 1)⁻¹^2 + q^8*q⁻¹^8*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^8 + 3*q^8*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^6 + 4*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^4 + 4*q^8*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^8*q⁻¹^2 + q^7*q⁻¹^7*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^7 + 3*q^7*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^5 + 4*q^7*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹^3 + q^7*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^7*q⁻¹ + q^6*q⁻¹^6*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^6 + 3*q^6*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^4 + 3*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^6*q⁻¹^2 + 2*q^6*(q ^ 2 + 1)⁻¹^2 - q^6 + q^5*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹^5 + 3*q^5*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹^3 + 5*q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹ + q^4*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - q^4*q⁻¹^4 + 3*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^4*q⁻¹^2 - q^4 - q^3*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - q^3*q⁻¹^3 - q^3*q⁻¹ - q^2*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^2 - q^2 - q*q⁻¹ - 1)) * (mul_inv_cancel₀ hq) + (q^11*q⁻¹^17*(q^2 + 1)*(q^4 + 1)*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ h2))
  · simp [mass3, electronWord, mirror, evalM, writhe, s1m, s2m, y3, y21, Matrix.trace_fin_two] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, zpow_ofNat, zpow_neg, inv_neg, inv_inv])
      <;> first | ring1 | (linear_combination (norm := ring1) (-q^15*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^14*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 - 3*q^13*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 - q^13*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 - 3*q^12*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + q^12*(q ^ 2 + 1)⁻¹^2 - 4*q^11*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + q^11*q⁻¹^5 + 2*q^11*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^10*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + q^10*q⁻¹^4 - 3*q^9*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + q^9*q⁻¹^5 - 3*q^9*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + q^9*q⁻¹^3 - 4*q^8*q⁻¹^4*(q ^ 2 + 1)⁻¹^2 + q^8*q⁻¹^4 + q^8*q⁻¹^2 - 3*q^7*q⁻¹^5*(q ^ 2 + 1)⁻¹^2 + q^7*q⁻¹^5 + q^7*q⁻¹^3 + q^7*q⁻¹ + q^6*q⁻¹^4 + q^6*q⁻¹^2 + q^6 + q^5*q⁻¹^5 + q^5*q⁻¹^3 + q^5*q⁻¹ + q^4*q⁻¹^4 + q^4*q⁻¹^2 + q^4 + q^3*q⁻¹^3 + q^3*q⁻¹ + q^2*q⁻¹^2 + q^2 + q*q⁻¹ + 1) * (mul_inv_cancel₀ hq) + (q^6*q⁻¹^6*(q^2 + 1)*(q^4 + 1)*(q^2*(q ^ 2 + 1)⁻¹ + (q ^ 2 + 1)⁻¹ + 1)) * (mul_inv_cancel₀ h2))

/-- **L11 (spin channels).** `V^{⊗3} = V_{3/2} ⊕ 2V_{1/2}`, and the convention-D weights are
`y₃ = [4]/[2]³`, `y₂₁ = [2]/[2]³`. So the mass splits as
`m(β) = [4] q^{−w} + [2] q^{−2w} tr ρ₍₂,₁₎(β)`: a spin-`3/2` part that reads only the writhe
`w`, plus a spin-`1/2` part that carries all the other braid data. Here
`[2] = q + q⁻¹` and `[4] = (q + q⁻¹)(q² + q⁻²)`. -/
theorem mass3_spin_split (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (w : Word) :
    mass3 q w = (q + q⁻¹) * (q ^ 2 + q⁻¹ ^ 2) * q ^ (-writhe w)
      + (q + q⁻¹) * q ^ (-2 * writhe w) * (evalM q w).trace := by
  have hz : q ^ (-2 * writhe w) * q ^ writhe w = q ^ (-writhe w) := by
    rw [← zpow_add₀ hq]; ring_nf
  simp only [mass3, y3, y21]
  rw [← hz]
  simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
  have e : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have ew : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ h2
  linear_combination ((q ^ (-2 * writhe w))*(3*(q ^ writhe w)*(q)^5*((q ^ 2 + 1)⁻¹)^2 + 3*(q ^ writhe w)*(q)^4*((q ^ 2 + 1)⁻¹)^2*(q⁻¹) + (q ^ writhe w)*(q)^3*((q ^ 2 + 1)⁻¹)^2*(q⁻¹)^2 + 3*(q ^ writhe w)*(q)^3*((q ^ 2 + 1)⁻¹)^2 + (q ^ writhe w)*(q)^2*((q ^ 2 + 1)⁻¹)^2*(q⁻¹) - (q ^ writhe w)*(q)*((q ^ 2 + 1)⁻¹)^2*(q⁻¹)^2 + 2*(q ^ writhe w)*(q)*((q ^ 2 + 1)⁻¹)^2 - (q ^ writhe w)*(q)*((q ^ 2 + 1)⁻¹)*(q⁻¹)^2 - (q ^ writhe w)*(q)*((q ^ 2 + 1)⁻¹) - (q ^ writhe w)*(q) + 2*(q ^ writhe w)*((q ^ 2 + 1)⁻¹)^2*(q⁻¹) - (q ^ writhe w)*((q ^ 2 + 1)⁻¹)*(q⁻¹) - (q ^ writhe w)*(q⁻¹) + 3*(q)^3*((q ^ 2 + 1)⁻¹)^2*((evalM q w).trace) + 3*(q)^2*((q ^ 2 + 1)⁻¹)^2*((evalM q w).trace)*(q⁻¹) + (q)*((q ^ 2 + 1)⁻¹)^2*((evalM q w).trace)*(q⁻¹)^2 + 2*(q)*((q ^ 2 + 1)⁻¹)^2*((evalM q w).trace) - (q)*((q ^ 2 + 1)⁻¹)*((evalM q w).trace) + ((q ^ 2 + 1)⁻¹)^2*((evalM q w).trace)*(q⁻¹))) * e + ((q ^ (-2 * writhe w))*((q ^ writhe w)*(q)^5*((q ^ 2 + 1)⁻¹) + 2*(q ^ writhe w)*(q)^3*((q ^ 2 + 1)⁻¹) + (q ^ writhe w)*(q)^3 + 2*(q ^ writhe w)*(q)*((q ^ 2 + 1)⁻¹) + (q ^ writhe w)*(q) + (q ^ writhe w)*((q ^ 2 + 1)⁻¹)*(q⁻¹)^3 + 2*(q ^ writhe w)*((q ^ 2 + 1)⁻¹)*(q⁻¹) + (q ^ writhe w)*(q⁻¹)^3 + (q ^ writhe w)*(q⁻¹) + (q)^3*((q ^ 2 + 1)⁻¹)*((evalM q w).trace) + 2*(q)*((q ^ 2 + 1)⁻¹)*((evalM q w).trace) + (q)*((evalM q w).trace) + ((q ^ 2 + 1)⁻¹)*((evalM q w).trace)*(q⁻¹) + ((evalM q w).trace)*(q⁻¹))) * ew

/-- Words with the same writhe have the same spin-`3/2` part; the electron (`σ₁σ₂σ₁`, `w = 3`)
and the muon (`σ₁⁴σ₂⁻¹`, `w = 3`) differ only in the spin-`1/2` channel. -/
def muonWord : Word := [(false, true), (false, true), (false, true), (false, true), (true, false)]

theorem electron_muon_same_writhe : writhe electronWord = 3 ∧ writhe muonWord = 3 := by decide

end L10

/-! ## N32: antiparticles are read at `q⁻¹` (named readout rule, conjecture class) -/

section N32

variable {K : Type*} [Field K]

/-- **The antiparticle readout** (conjecture class, no instance; owner tap 2026-12-04 21:54Z; named
choice N32 until the owner card of 2026-12-29). Since then the antiparticle is the dual process, and
the reading of its mirror picture at `q⁻¹` is a theorem
(`QOU.StandardModel.AntiparticleDual.massDual_eq_mirror_at_inverse`); this class is kept as a record. `matter` marks the particle words (the corpus words of N5, N9, N26, …).
The observed mass `mObs` reads a particle word at `q` and its antiparticle (crossing reversal,
`def:antiparticle`) at `q⁻¹`: crossing reversal is time reversal, and by L10 time reversal on
the word is `q ↦ q⁻¹` on the value. -/
class AntiparticleReadout (q : K) (matter : Word → Prop) (mObs : Word → K) : Prop where
  particle : ∀ w, matter w → mObs w = mass3 q w
  antiparticle : ∀ w, matter w → mObs (mirror w) = mass3 q⁻¹ (mirror w)

/-- **Given N32, every antiparticle has its particle's mass** (by L10). -/
theorem antiparticle_mass_eq (q : K) (hq : q ≠ 0) (matter : Word → Prop) (mObs : Word → K)
    [AntiparticleReadout q matter mObs] (w : Word) (hw : matter w) :
    mObs (mirror w) = mObs w := by
  rw [AntiparticleReadout.antiparticle (q := q) (matter := matter) (mObs := mObs) w hw,
    AntiparticleReadout.particle (q := q) (matter := matter) (mObs := mObs) w hw,
    mass3_mirror q⁻¹ (inv_ne_zero hq), inv_inv]

end N32

/-! ## L12. Bring's curve and the elliptic curve 50a1: point counts

Braden and Disney-Hogg (arXiv:2208.13692, Prop. "JB Q-isogeny class") prove that the
Jacobian of the `ℙ⁴` model of Bring's curve is `ℚ`-isogenous to `E⁴` with `E` in the isogeny
class 50a. An isogeny `Jac B ~ E⁴` forces `p + 1 − #B(𝔽_p) = 4·a_p(E)` at every prime of good
reduction. We check this by counting, at `p = 7` and `p = 11`.

Human statement: *Bring's curve has no points over 𝔽₇ and 24 over 𝔽₁₁, and the elliptic curve
50a1, `y² + xy + y = x³ − x − 2`, has trace of Frobenius 2 at 7 and −3 at 11; so
`p + 1 − #B(𝔽_p)` equals `4·a_p` at both primes.* This is a check, not a proof of the isogeny. -/
section L12

/-- Affine solutions over `𝔽_p` of `Σxᵢ = Σxᵢ² = Σxᵢ³ = 0` in five variables (the cone over
Bring's curve, the origin included). -/
def bringAffineCount (p : ℕ) : ℕ :=
  let r := List.range p
  r.foldl (fun acc a => r.foldl (fun acc b => r.foldl (fun acc c => r.foldl (fun acc d =>
    r.foldl (fun acc e =>
      if (a+b+c+d+e) % p = 0 ∧ (a^2+b^2+c^2+d^2+e^2) % p = 0 ∧
          (a^3+b^3+c^3+d^3+e^3) % p = 0
      then acc+1 else acc) acc) acc) acc) acc) 0

/-- Affine points over `𝔽_p` of the Weierstrass curve `[a₁,a₂,a₃,a₄,a₆]`. -/
def weierstrassAffineCount (p : ℕ) (a1 a2 a3 a4 a6 : ℤ) : ℕ :=
  let r := List.range p
  r.foldl (fun acc x => r.foldl (fun acc y =>
    if ((y:ℤ)^2 + a1*x*y + a3*y - (x^3 + a2*x^2 + a4*x + a6)) % p = 0 then acc+1 else acc)
    acc) 0

/-- Bring's curve has no `𝔽₇`-points: the cone is only the origin. -/
theorem bring_F7 : bringAffineCount 7 = 1 := by decide +kernel

/-- Bring's curve has `24` points over `𝔽₁₁`: the cone has `1 + 10·24` points. -/
theorem bring_F11 : bringAffineCount 11 = 1 + 10 * 24 := by decide +kernel

/-- 50a1 has `5` affine points over `𝔽₇`, so `a₇ = 7 − 5 = 2`. -/
theorem e50a1_F7 : weierstrassAffineCount 7 1 0 1 (-1) (-2) = 5 := by decide +kernel

/-- 50a1 has `14` affine points over `𝔽₁₁`, so `a₁₁ = 11 − 14 = −3`. -/
theorem e50a1_F11 : weierstrassAffineCount 11 1 0 1 (-1) (-2) = 14 := by decide +kernel

/-- The isogeny check: `p + 1 − #B(𝔽_p) = 4·a_p(50a1)` at `p = 7, 11`. -/
theorem bring_trace_eq_four_ap :
    ((7:ℤ) + 1 - 0 = 4 * (7 - 5)) ∧ ((11:ℤ) + 1 - 24 = 4 * (11 - 14)) := by norm_num

end L12

/-! ## L13. Lead 1: the transfer spectrum at three strands adds nothing beyond mass and writhe

Human statement: *on the two-dimensional Hecke block, every braid word acts by a matrix of
determinant `(−1)^length`, so its two eigenvalues are the roots of `x² − χ x + (−1)^length`,
`χ` its block character. The power traces `χ(βᵏ)` then obey
`χ(βᵏ⁺²) = χ(β)·χ(βᵏ⁺¹) − (−1)^length·χ(βᵏ)`. With the spin split (L11), the mass of every
iterate `βᵏ` is a function of the mass and the writhe of `β`.* -/
section L13

variable {K : Type*} [Field K]

theorem evalM_append (q : K) (u v : Word) : evalM q (u ++ v) = evalM q u * evalM q v := by
  induction u with
  | nil => simp [evalM]
  | cons x u ih => simp [evalM, ih, Matrix.mul_assoc]

theorem writhe_append (u v : Word) : writhe (u ++ v) = writhe u + writhe v := by
  induction u with
  | nil => simp [writhe]
  | cons x u ih => simp [writhe, ih]; ring

/-- `β` iterated `k` times. -/
def wpow (w : Word) (k : ℕ) : Word := (List.replicate k w).flatten

theorem evalM_wpow (q : K) (w : Word) (k : ℕ) : evalM q (wpow w k) = (evalM q w) ^ k := by
  induction k with
  | zero => simp [wpow, evalM]
  | succ k ih =>
    rw [pow_succ', ← ih, wpow, List.replicate_succ, List.flatten_cons, evalM_append]; rfl

theorem writhe_wpow (w : Word) (k : ℕ) : writhe (wpow w k) = k * writhe w := by
  induction k with
  | zero => simp [wpow, writhe]
  | succ k ih =>
    rw [wpow, List.replicate_succ, List.flatten_cons, writhe_append]
    rw [show writhe (List.replicate k w).flatten = writhe (wpow w k) from rfl, ih]; push_cast; ring

theorem det_evalM (q : K) (hq : q ≠ 0) (w : Word) :
    (evalM q w).det = (-1) ^ w.length := by
  induction w with
  | nil => simp [evalM]
  | cons x w ih =>
    obtain ⟨i, s⟩ := x
    have h1 : ∀ r : K, r ≠ 0 → (s1m r).det = -1 := fun r hr => by
      simp [s1m, Matrix.det_fin_two, hr]
    have h2 : ∀ r : K, r ≠ 0 → (s2m r).det = -1 := fun r hr => by
      simp [s2m, Matrix.det_fin_two, hr]
    have hq' : q⁻¹ ≠ 0 := inv_ne_zero hq
    cases i <;> cases s <;> simp [evalM, Matrix.det_mul, ih, h1, h2, hq, hq', pow_succ]

/-- Cayley–Hamilton on a `2 × 2` matrix, read on power traces. -/
theorem trace_pow_rec (M : Matrix (Fin 2) (Fin 2) K) (k : ℕ) :
    (M ^ (k + 2)).trace = M.trace * (M ^ (k + 1)).trace - M.det * (M ^ k).trace := by
  have hCH : M * M = M.trace • M - M.det • (1 : Matrix (Fin 2) (Fin 2) K) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two, Matrix.det_fin_two] <;> ring
  have : M ^ (k + 2) = M.trace • M ^ (k + 1) - M.det • M ^ k := by
    rw [show k + 2 = k + 1 + 1 from rfl, pow_succ, pow_succ, Matrix.mul_assoc, hCH]
    simp [Matrix.mul_sub]
  rw [this, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul, smul_eq_mul]

/-- **L13.** The block-character tower of the iterates of a three-strand word obeys a
two-term recurrence whose only inputs are `χ(β)` and the length parity. -/
theorem block_trace_tower (q : K) (hq : q ≠ 0) (w : Word) (k : ℕ) :
    (evalM q (wpow w (k + 2))).trace
      = (evalM q w).trace * (evalM q (wpow w (k + 1))).trace
        - (-1) ^ w.length * (evalM q (wpow w k)).trace := by
  rw [evalM_wpow, evalM_wpow, evalM_wpow, trace_pow_rec, det_evalM q hq]

/-- The writhe and the length have the same parity, so `(−1)^length = (−1)^writhe`. -/
theorem neg_one_pow_length (w : Word) : ((-1 : K) ^ w.length) = (-1) ^ writhe w := by
  induction w with
  | nil => simp [writhe]
  | cons x w ih =>
    obtain ⟨i, s⟩ := x
    cases s <;> simp [writhe, zpow_add₀ (show (-1 : K) ≠ 0 by norm_num), pow_succ, ih]

end L13

end QOU.MassTheory.InvariantsBeyondMassTrace

