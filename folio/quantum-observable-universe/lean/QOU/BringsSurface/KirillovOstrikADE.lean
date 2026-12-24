import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic

/-!
# Kirillov–Ostrik: commutative algebras in `SU(2)_k`, the `q`-McKay correspondence, and the
# exact data that ties them to Bring's icosahedral symmetry and to Fibonacci

**Source.** A. Kirillov Jr. and V. Ostrik, *On a `q`-analogue of the McKay correspondence and the
ADE classification of `\widehat{sl}_2` conformal field theories*, Adv. Math. 171 (2002) 183–227,
arXiv math/0101219 (`kirillov-ostrik2002` in `references.bib`).

**The theorem (KO, Thm. 6.1).** Proved in `HeckeTemperleyLieb`: the list in
`KirillovOstrikEveryLevel`, the algebras of type `E₆` and `E₈` in `TLExceptionalSix` and
`TLExceptionalEight`, their modules in `TLExceptionalModules`. Let `C_k` be the semisimple
level-`k` category of `U_q 𝔰𝔩₂`, `q = e^{πi/(k+2)}`, with simples `L_0, …, L_k` (`L_j` of spin
`j/2`). The connected commutative separable ("étale", rigid, trivial-twist) algebras `A ∈ C_k`
are, up to isomorphism:
* `A_{k+1}`: `A = L_0`, every `k`;
* `D_{2n}`: `A = L_0 ⊕ L_k`, `k = 4n − 4`;
* `E₆`: `A = L_0 ⊕ L_6`, `k = 10`;
* `E₈`: `A = L_0 ⊕ L_{10} ⊕ L_{18} ⊕ L_{28}`, `k = 28`.
The category of `A`-modules is a module category over `C_k` whose simples form the Dynkin graph
of that type, and `k + 2` is its Coxeter number (`12` for `E₆`, `30` for `E₈`). `D_odd` and `E₇`
occur only as module categories, not as commutative algebras (type II). This is the
`q`-analogue of McKay: at `q = 1`, finite subgroups `Γ ⊂ SU(2)` give affine ADE graphs via
`Rep Γ`; at `q = e^{πi/h}` the "finite quantum subgroups" are the algebras above.

This file does not use the category `C_k`. What it proves are the **exact,
decidable shadows** of the theorem, each over `ℕ`, `ℤ`, `ℚ`, or an arbitrary commutative ring:

## 1. The twist test (`T`-condition)
The twist of `L_j` is `θ_j = e^{2πi h_j}`, `h_j = j(j+2)/(4(k+2))`; QOU keeps only the exponent
`h_j ∈ ℚ` (roots of unity are algebraic, `exp` is a label). Every summand of an étale algebra
has `θ_j = 1`, i.e. `4(k+2) ∣ j(j+2)`. The trivial-twist labels are exactly `{0, 6}` at `k = 10`,
`{0, 10, 18, 28}` at `k = 28`, and `{0, 16}` at `k = 16` (`trivialTwist_E6`, `_E8`, `_level16`):
so there is no `E₇`-shaped algebra at the `E₇` Coxeter level, only `D_{10}`. `L_k` has
`h_k = k/4` (`confWeight_top`), so `L_0 ⊕ L_k` passes iff `4 ∣ k`.

The twist test is **necessary, not sufficient**: at `k = 13`, `L_{10}` has trivial twist
(`trivialTwist_13`), yet `L_0 ⊕ L_{10}` is not an algebra; `L_{10} ⊗ L_{10}` does not even contain
`L_{10}` (`fusion_13_10_10_10`). KO exclude such candidates with the `S`-matrix (modular
invariance), which needs the trigonometric `S`-entries; `KirillovOstrikEveryLevel` excludes them
through integer vectors on the graph instead.

## 2. Local modules: `E₈` at level 28 gives Fibonacci, `E₆` at level 10 gives Ising-type data
The `E₈` algebra's local modules are `A` and `L_6 ⊕ L_{12} ⊕ L_{16} ⊕ L_{22}` (`modules_eight` in
`HeckeTemperleyLieb/TLExceptionalModules.lean`). All four summands of the second have
`h ≡ 2/5 (mod 1)` (`E8_local_twist`), and the central charge
`c = 3k/(k+2)` is `14/5` (`centralCharge_28`). These are the twist and central charge of the
Fibonacci category `(G₂)₁`. The **same** Fibonacci twist `2/5` is that of `L_2` at level `3`
(`confWeight_3_2`), the root-of-unity Fibonacci of `FibonacciAtRootOfUnity`
(`fib_pentagon_of_primitive_five`), and `c(3) + 1 = c(28)` (`centralCharge_3_add_one`): the
level-3 category is Fibonacci times one `SU(2)_1`-type factor. So two routes reach one Fibonacci:
the fifth root of unity (`k = 3`) and the `E₈` algebra at the icosahedral level `k = 28`.
For `E₆`: local modules `A`, `L_3 ⊕ L_7`, `L_4 ⊕ L_{10}` (`modules_six`) with
`h ≡ 5/16, 1/2` and `c = 5/2`
(`E6_local_twist`, `centralCharge_10`): the data of `so(5)_1`, an Ising-type category.

## 3. Coxeter spectra at roots of unity (exact, over any commutative ring)
With `x = q + q⁻¹ = [2]_q`: `q^4 P_{E₆}(x) = Φ₂₄(q)`, `q^6 P_{E₇}(x) = Φ₃₆(q)`,
`q^8 P_{E₈}(x) = Φ₆₀(q)`, where `P_{E₈}(x) = x⁸ − 7x⁶ + 14x⁴ − 8x² + 1` and `P_{E₆}, P_{E₇}` are
the irreducible factors (`coxeter_cyclotomic_E6/E7/E8`). And the Dynkin adjacency matrices satisfy
them: `P_{E₈}(E₈) = 0` (it is the characteristic polynomial), `(E₆² − 1) P_{E₆}(E₆) = 0`,
`E₇ · P_{E₇}(E₇) = 0` (`E8_adj_annihilated` etc.). So whenever `q` is a primitive `60`th root of
unity in a commutative ring, `[2]_q` is a root of `E₈`'s characteristic polynomial
(`qint2_root_E8`): the spectrum of the `E₈` graph is the set of `[2]_q` at `q = e^{πi m/30}`,
`m` an exponent, the `q`-McKay statement on spectra.

## 4. The classical McKay data
The affine graphs `Ẽ₆, Ẽ₇, Ẽ₈` carry the dimension vectors of the irreducible representations of
the binary tetrahedral, octahedral and icosahedral groups `2T, 2O, 2I`: each vector `d` satisfies
`Ã d = 2 d` (tensoring with the defining 2-dim representation), `Σ d_i² = |Γ| = 24, 48, 120`,
and `Σ d_i = h = 12, 18, 30` (`mcKay_E6/E7/E8`). So the `E₈` level `k = 28 = h − 2` is fixed by
`2I`, the double cover of Bring's `A₅` (`IcosahedralBringIndexTwo`): this is the exact content
behind R11 of `docs/audits/2026-12-04-bring-su2-weyl-deformation-duality.md` (`A₅` survives
`q`-deformation only at `q = e^{πi/30}`, as the `E₈` algebra).

No empirical value enters. Nothing here is wired into compute.
-/

namespace QOU.BringsSurface.KirillovOstrikADE

open Matrix

/-! ## 1. Conformal weights and the twist test -/

/-- Conformal weight `h_j = j(j+2)/(4(k+2))` of the spin-`j/2` simple `L_j` at level `k`;
its twist is `e^{2πi h_j}` (the exponent is the exact datum). -/
def confWeight (k j : ℕ) : ℚ := ((j : ℚ) * (j + 2)) / (4 * ((k : ℚ) + 2))

/-- Central charge `c = 3k/(k+2)` of `SU(2)_k`. -/
def centralCharge (k : ℕ) : ℚ := 3 * (k : ℚ) / ((k : ℚ) + 2)

/-- `L_j` has trivial twist at level `k` (`h_j ∈ ℤ`), in decidable form. -/
def TrivialTwist (k j : ℕ) : Prop := 4 * (k + 2) ∣ j * (j + 2)

instance (k j : ℕ) : Decidable (TrivialTwist k j) := by unfold TrivialTwist; infer_instance

/-- The trivial-twist labels `0 ≤ j ≤ k`. -/
def trivialTwistLabels (k : ℕ) : Finset ℕ := (Finset.range (k + 1)).filter (TrivialTwist k)

/-- Truncated Clebsch–Gordan (level-`k` fusion) rule: `L_c ⊂ L_a ⊗ L_b`. -/
def Fuses (k a b c : ℕ) : Prop :=
  (a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b) ∧ (a + b + c) % 2 = 0 ∧ a + b + c ≤ 2 * k

instance (k a b c : ℕ) : Decidable (Fuses k a b c) := by unfold Fuses; infer_instance

/-- `TrivialTwist` says exactly that the conformal weight is an integer. -/
theorem trivialTwist_iff (k j : ℕ) :
    TrivialTwist k j ↔ ∃ n : ℕ, confWeight k j = n := by
  unfold TrivialTwist confWeight
  have hk : (4 * ((k : ℚ) + 2)) ≠ 0 := by positivity
  constructor
  · rintro ⟨n, hn⟩
    refine ⟨n, ?_⟩
    rw [div_eq_iff hk]
    have : ((j * (j + 2) : ℕ) : ℚ) = ((4 * (k + 2) * n : ℕ) : ℚ) := by rw [hn]
    push_cast at this
    linarith
  · rintro ⟨n, hn⟩
    rw [div_eq_iff hk] at hn
    refine ⟨n, ?_⟩
    have : ((j * (j + 2) : ℕ) : ℚ) = ((4 * (k + 2) * n : ℕ) : ℚ) := by push_cast; linarith
    exact_mod_cast this

/-- `E₆` level: the trivial-twist labels at `k = 10` are `{0, 6}`. -/
theorem trivialTwist_E6 : trivialTwistLabels 10 = {0, 6} := by decide

/-- `E₈` level: the trivial-twist labels at `k = 28` are `{0, 10, 18, 28}`. -/
theorem trivialTwist_E8 : trivialTwistLabels 28 = {0, 10, 18, 28} := by decide

/-- `E₇` Coxeter level `k = 16`: only `{0, 16}`, the `D_{10}` algebra. No commutative algebra of
`E₇` shape exists (`E₇` is type II). -/
theorem trivialTwist_level16 : trivialTwistLabels 16 = {0, 16} := by decide

/-- The top simple current `L_k` has `h_k = k/4`: `L_0 ⊕ L_k` passes the twist test iff `4 ∣ k`
(the `D_{2n}` series, `k = 4n − 4`). -/
theorem confWeight_top (k : ℕ) : confWeight k k = (k : ℚ) / 4 := by
  unfold confWeight
  have : ((k : ℚ) + 2) ≠ 0 := by positivity
  rw [div_eq_div_iff (by positivity) (by norm_num)]
  ring

theorem trivialTwist_top_iff (k : ℕ) : TrivialTwist k k ↔ 4 ∣ k := by
  unfold TrivialTwist
  exact Nat.mul_dvd_mul_iff_right (by omega : 0 < k + 2)

/-- The twist test alone is not enough: at `k = 13` the label `10` has trivial twist … -/
theorem trivialTwist_13 : trivialTwistLabels 13 = {0, 10} := by decide

/-- … but `L_{10} ⊗ L_{10}` at level `13` does not contain `L_{10}` (KO rule it out by the
`S`-matrix; cited). -/
theorem fusion_13_10_10_10 : ¬ Fuses 13 10 10 10 := by decide

/-- At the `E₆` and `E₈` levels the nontrivial summands do square into themselves. -/
theorem fusion_E6 : Fuses 10 6 6 6 := by decide
theorem fusion_E8 : Fuses 28 10 10 10 ∧ Fuses 28 10 10 18 ∧ Fuses 28 18 18 18 ∧
    Fuses 28 10 18 28 := by decide

/-! ## 2. Local-module twists and central charges -/

theorem centralCharge_28 : centralCharge 28 = 14 / 5 := by norm_num [centralCharge]
theorem centralCharge_3 : centralCharge 3 = 9 / 5 := by norm_num [centralCharge]
theorem centralCharge_10 : centralCharge 10 = 5 / 2 := by norm_num [centralCharge]

/-- Level 3 is Fibonacci times one unit of central charge: `c(3) + 1 = c(28)`. -/
theorem centralCharge_3_add_one : centralCharge 3 + 1 = centralCharge 28 := by
  norm_num [centralCharge]

/-- The Fibonacci twist exponent `2/5` of `L_2` at level `3`. -/
theorem confWeight_3_2 : confWeight 3 2 = 2 / 5 := by norm_num [confWeight]

/-- The `E₈` algebra's summands have integer weights `0, 1, 3, 7`. -/
theorem E8_algebra_weights :
    confWeight 28 0 = 0 ∧ confWeight 28 10 = 1 ∧ confWeight 28 18 = 3 ∧ confWeight 28 28 = 7 := by
  norm_num [confWeight]

/-- The second local `E₈` block `L_6 ⊕ L_{12} ⊕ L_{16} ⊕ L_{22}`: weights `2/5 + {0, 1, 2, 4}`,
all `≡ 2/5`, the Fibonacci twist. -/
theorem E8_local_twist :
    confWeight 28 6 = 2 / 5 ∧ confWeight 28 12 = 2 / 5 + 1 ∧
    confWeight 28 16 = 2 / 5 + 2 ∧ confWeight 28 22 = 2 / 5 + 4 := by
  norm_num [confWeight]

/-- `E₆` at level 10: algebra weights `0, 1`; local blocks `L_3 ⊕ L_7` (`≡ 5/16`) and
`L_4 ⊕ L_{10}` (`≡ 1/2`). -/
theorem E6_local_twist :
    confWeight 10 6 = 1 ∧ confWeight 10 3 = 5 / 16 ∧ confWeight 10 7 = 5 / 16 + 1 ∧
    confWeight 10 4 = 1 / 2 ∧ confWeight 10 10 = 1 / 2 + 2 := by
  norm_num [confWeight]

/-! ## 3. Coxeter spectra at roots of unity -/

/-- Minimal polynomial of `2 cos(π/12)`, the `E₆` Coxeter factor. -/
def PE6 {R : Type*} [Ring R] (x : R) : R := x ^ 4 - 4 * x ^ 2 + 1
/-- Minimal polynomial of `2 cos(π/18)`, the `E₇` Coxeter factor. -/
def PE7 {R : Type*} [Ring R] (x : R) : R := x ^ 6 - 6 * x ^ 4 + 9 * x ^ 2 - 3
/-- Minimal polynomial of `2 cos(π/30)`, equal to the characteristic polynomial of `E₈`. -/
def PE8 {R : Type*} [Ring R] (x : R) : R := x ^ 8 - 7 * x ^ 6 + 14 * x ^ 4 - 8 * x ^ 2 + 1

section Cyclotomic

variable {R : Type*} [CommRing R]

/-- `q⁴ P_{E₆}(q + q⁻¹) = Φ₂₄(q)`, written with an explicit inverse `qi`, `q · qi = 1`. -/
theorem coxeter_cyclotomic_E6 (q qi : R) (h : q * qi = 1) :
    q ^ 4 * PE6 (q + qi) = q ^ 8 - q ^ 4 + 1 := by
  unfold PE6
  linear_combination (4*q^6 + 6*q^5*qi + 4*q^4*qi^2 - 2*q^4 + q^3*qi^3 + q^2*qi^2 + q*qi + 1) * h

/-- `q⁶ P_{E₇}(q + q⁻¹) = Φ₃₆(q)`. -/
theorem coxeter_cyclotomic_E7 (q qi : R) (h : q * qi = 1) :
    q ^ 6 * PE7 (q + qi) = q ^ 12 - q ^ 6 + 1 := by
  unfold PE7
  linear_combination (6*q^10 + 15*q^9*qi + 20*q^8*qi^2 - 9*q^8 + 15*q^7*qi^3 - 16*q^7*qi
    + 6*q^6*qi^4 - 9*q^6*qi^2 + 2*q^6 + q^5*qi^5 + q^4*qi^4 + q^3*qi^3 + q^2*qi^2 + q*qi + 1) * h

/-- `q⁸ P_{E₈}(q + q⁻¹) = Φ₆₀(q)`. -/
theorem coxeter_cyclotomic_E8 (q qi : R) (h : q * qi = 1) :
    q ^ 8 * PE8 (q + qi) = q ^ 16 + q ^ 14 - q ^ 10 - q ^ 8 - q ^ 6 + q ^ 2 + 1 := by
  unfold PE8
  linear_combination (8*q^14 + 28*q^13*qi + 56*q^12*qi^2 - 14*q^12 + 70*q^11*qi^3 - 49*q^11*qi
    + 56*q^10*qi^4 - 70*q^10*qi^2 + 7*q^10 + 28*q^9*qi^5 - 49*q^9*qi^3 + 14*q^9*qi
    + 8*q^8*qi^6 - 14*q^8*qi^4 + 7*q^8*qi^2 - 2*q^8 + q^7*qi^7 + q^7*qi^5 - q^7*qi
    + q^6*qi^6 + q^6*qi^4 - q^6 + q^5*qi^5 + q^5*qi^3 + q^4*qi^4 + q^4*qi^2 + q^3*qi^3
    + q^3*qi + q^2*qi^2 + q^2 + q*qi + 1) * h

/-- If `q` is a root of `Φ₆₀` (e.g. a primitive 60th root of unity, `q = e^{πi/30}`), then
`[2]_q = q + q⁻¹` is a root of the characteristic polynomial of `E₈`. -/
theorem qint2_root_E8 (q qi : R) (h : q * qi = 1)
    (hq : q ^ 16 + q ^ 14 - q ^ 10 - q ^ 8 - q ^ 6 + q ^ 2 + 1 = 0) : PE8 (q + qi) = 0 := by
  have h1 := coxeter_cyclotomic_E8 q qi h
  rw [hq] at h1
  have : qi ^ 8 * (q ^ 8 * PE8 (q + qi)) = PE8 (q + qi) := by
    rw [← mul_assoc, ← mul_pow, mul_comm qi q, h, one_pow, one_mul]
  rw [← this, h1, mul_zero]

end Cyclotomic

/-- Adjacency matrix of the `E₈` Dynkin graph: chain `0–1–2–3–4–5–6`, node `7` on node `4`. -/
def adjE8 : Matrix (Fin 8) (Fin 8) ℤ :=
  !![0,1,0,0,0,0,0,0;
     1,0,1,0,0,0,0,0;
     0,1,0,1,0,0,0,0;
     0,0,1,0,1,0,0,0;
     0,0,0,1,0,1,0,1;
     0,0,0,0,1,0,1,0;
     0,0,0,0,0,1,0,0;
     0,0,0,0,1,0,0,0]

/-- Adjacency matrix of `E₇`: chain `0–…–5`, node `6` on node `2`. -/
def adjE7 : Matrix (Fin 7) (Fin 7) ℤ :=
  !![0,1,0,0,0,0,0;
     1,0,1,0,0,0,0;
     0,1,0,1,0,0,1;
     0,0,1,0,1,0,0;
     0,0,0,1,0,1,0;
     0,0,0,0,1,0,0;
     0,0,1,0,0,0,0]

/-- Adjacency matrix of `E₆`: chain `0–…–4`, node `5` on node `2`. -/
def adjE6 : Matrix (Fin 6) (Fin 6) ℤ :=
  !![0,1,0,0,0,0;
     1,0,1,0,0,0;
     0,1,0,1,0,1;
     0,0,1,0,1,0;
     0,0,0,1,0,0;
     0,0,1,0,0,0]

/-- Cayley–Hamilton for `E₈`, checked entrywise: `P_{E₈}(E₈) = 0`. -/
theorem E8_adj_annihilated : PE8 adjE8 = 0 := by
  unfold PE8 adjE8; decide

/-- `E₇ · P_{E₇}(E₇) = 0` (the exponent `9 = h/2` gives the eigenvalue `0`). -/
theorem E7_adj_annihilated : adjE7 * PE7 adjE7 = 0 := by
  unfold PE7 adjE7; decide

/-- `(E₆² − 1) P_{E₆}(E₆) = 0` (exponents `4, 8` give eigenvalues `±1`). -/
theorem E6_adj_annihilated : (adjE6 ^ 2 - 1) * PE6 adjE6 = 0 := by
  unfold PE6 adjE6; decide

/-! ## 4. Classical McKay: affine graphs and binary polyhedral groups -/

/-- Affine `Ẽ₈`: chain `0–1–2–3–4–5–6–7`, node `8` on node `5`. -/
def adjAffE8 : Matrix (Fin 9) (Fin 9) ℤ :=
  !![0,1,0,0,0,0,0,0,0;
     1,0,1,0,0,0,0,0,0;
     0,1,0,1,0,0,0,0,0;
     0,0,1,0,1,0,0,0,0;
     0,0,0,1,0,1,0,0,0;
     0,0,0,0,1,0,1,0,1;
     0,0,0,0,0,1,0,1,0;
     0,0,0,0,0,0,1,0,0;
     0,0,0,0,0,1,0,0,0]

/-- Dimensions of the nine irreducible representations of the binary icosahedral group `2I`. -/
def dimE8 : Fin 9 → ℤ := ![1, 2, 3, 4, 5, 6, 4, 2, 3]

/-- Affine `Ẽ₇`: chain `0–…–6`, node `7` on node `3`. -/
def adjAffE7 : Matrix (Fin 8) (Fin 8) ℤ :=
  !![0,1,0,0,0,0,0,0;
     1,0,1,0,0,0,0,0;
     0,1,0,1,0,0,0,0;
     0,0,1,0,1,0,0,1;
     0,0,0,1,0,1,0,0;
     0,0,0,0,1,0,1,0;
     0,0,0,0,0,1,0,0;
     0,0,0,1,0,0,0,0]

/-- Dimensions of the irreducible representations of the binary octahedral group `2O`. -/
def dimE7 : Fin 8 → ℤ := ![1, 2, 3, 4, 3, 2, 1, 2]

/-- Affine `Ẽ₆`: centre `0`, arms `0–1–2`, `0–3–4`, `0–5–6`. -/
def adjAffE6 : Matrix (Fin 7) (Fin 7) ℤ :=
  !![0,1,0,1,0,1,0;
     1,0,1,0,0,0,0;
     0,1,0,0,0,0,0;
     1,0,0,0,1,0,0;
     0,0,0,1,0,0,0;
     1,0,0,0,0,0,1;
     0,0,0,0,0,1,0]

/-- Dimensions of the irreducible representations of the binary tetrahedral group `2T`. -/
def dimE6 : Fin 7 → ℤ := ![3, 2, 1, 2, 1, 2, 1]

/-- McKay for `2I`: `Ẽ₈ d = 2 d`, `Σ d² = 120 = |2I|`, `Σ d = 30 = h(E₈) = 28 + 2`. -/
theorem mcKay_E8 :
    adjAffE8.mulVec dimE8 = 2 • dimE8 ∧ ∑ i, dimE8 i ^ 2 = 120 ∧ ∑ i, dimE8 i = 28 + 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold adjAffE8 dimE8; decide
  · simp [dimE8, Fin.sum_univ_succ]
  · simp [dimE8, Fin.sum_univ_succ]

/-- McKay for `2O`: `Ẽ₇ d = 2 d`, `Σ d² = 48`, `Σ d = 18 = h(E₇) = 16 + 2`. -/
theorem mcKay_E7 :
    adjAffE7.mulVec dimE7 = 2 • dimE7 ∧ ∑ i, dimE7 i ^ 2 = 48 ∧ ∑ i, dimE7 i = 16 + 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold adjAffE7 dimE7; decide
  · simp [dimE7, Fin.sum_univ_succ]
  · simp [dimE7, Fin.sum_univ_succ]

/-- McKay for `2T`: `Ẽ₆ d = 2 d`, `Σ d² = 24`, `Σ d = 12 = h(E₆) = 10 + 2`. -/
theorem mcKay_E6 :
    adjAffE6.mulVec dimE6 = 2 • dimE6 ∧ ∑ i, dimE6 i ^ 2 = 24 ∧ ∑ i, dimE6 i = 10 + 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold adjAffE6 dimE6; decide
  · simp [dimE6, Fin.sum_univ_succ]
  · simp [dimE6, Fin.sum_univ_succ]

/-! ## 5. The `S`-positivity test on two-label candidates (combinatorial half)

KO's modular-invariance step (cited): an étale `A = ⊕ a_j L_j` gives a modular invariant `Z`
with nonnegative integer entries, `Z_{0j} = a_j`, `SZ = ZS`. Comparing the `(0, l)` entries,
`(S a)_l = Σ_j S_{0j} Z_{jl} ≥ 0`, since every `S_{0j} > 0`. For `a = e_0 + e_j` the sum
`S_{l0} + S_{lj} ∝ sin(πn/N) + sin(πn(j+1)/N)` (`n = l + 1`, `N = k + 2`) factors by
sum-to-product as `2 sin(πn(j+2)/(2N)) · cos(πnj/(2N))`, so its sign is the product of two signs
of sines at rational multiples of `π`. `sinSign M m` is that sign, `sign sin(πm/M)`, read off
`m mod 2M` with no analysis; the identification with the real sine is the one archimedean step,
in `QOU/Transcendental/HeckeTemperleyLieb/KirillovOstrikSPositivityReal.lean`. -/

/-- The sign of `sin(π m / M)`, combinatorially: `0` if `M ∣ m`, `+1` if `m mod 2M < M`, else `−1`. -/
def sinSign (M m : ℕ) : ℤ :=
  if m % M = 0 then 0 else if m % (2 * M) < M then 1 else -1

/-- `S`-positivity of `e_0 + e_j` at level `k`, in sign form: for every `n = 1, …, k+1`,
`sign sin(πn(j+2)/(2N)) · sign cos(πnj/(2N)) ≥ 0`, `N = k + 2`
(`cos x = sin(x + π/2)`). -/
def PairPositive (k j : ℕ) : Prop :=
  ∀ n ∈ Finset.Icc 1 (k + 1),
    0 ≤ sinSign (2 * (k + 2)) (n * (j + 2)) * sinSign (2 * (k + 2)) (n * j + (k + 2))

instance (k j : ℕ) : Decidable (PairPositive k j) := by unfold PairPositive; infer_instance

/-- The labels `j ≥ 1` for which `L_0 ⊕ L_j` passes both the twist test and `S`-positivity. -/
def pairAlgebraLabels (k : ℕ) : Finset ℕ :=
  (Finset.Icc 1 k).filter (fun j => TrivialTwist k j ∧ PairPositive k j)

/-- The `k = 13` twist-only candidate `L_0 ⊕ L_{10}` fails `S`-positivity. -/
theorem pairAlgebraLabels_13 : pairAlgebraLabels 13 = ∅ := by decide

set_option maxRecDepth 100000 in
/-- **Two-label classification up to level 120:** `L_0 ⊕ L_j` passes the twist test and
`S`-positivity iff it is `D_{2n}` (`j = k`, `4 ∣ k`) or `E₆` (`k = 10`, `j = 6`). Every twist-only
candidate of §1 (levels `13, 18, 19, 22, 26, 28, 31, …`) is removed. (Checked numerically to
level `399` in the audit; the Lean range is what `decide` covers in seconds.) -/
theorem pairAlgebraLabels_upto_120 : ∀ k ∈ Finset.range 121, pairAlgebraLabels k =
    if 4 ∣ k ∧ 0 < k then {k} else if k = 10 then {6} else ∅ := by decide

/-! ## 6. Summary statement (the content block `prop:kirillov-ostrik-ade-bring`) -/

/-- **Kirillov–Ostrik at the icosahedral level, exact shadow.** (i) At `k = 28` the trivial-twist
labels are `{0, 10, 18, 28}` (the `E₈` algebra) and at the `E₇` level `k = 16` only `{0, 16}`;
(ii) the second local `E₈` block has every weight `≡ 2/5`, `c(28) = 14/5`, and the level-3 Fibonacci
weight is also `2/5`; (iii) the `2I` dimension vector satisfies `Ẽ₈ d = 2d`, `Σ d² = 120`,
`Σ d = 30 = 28 + 2`; (iv) the twist-only candidate at `k = 13` fails `S`-positivity. -/
theorem kirillovOstrik_icosahedral_level :
    (trivialTwistLabels 28 = {0, 10, 18, 28} ∧ trivialTwistLabels 16 = {0, 16}) ∧
    (confWeight 28 6 = 2 / 5 ∧ confWeight 28 12 = 2 / 5 + 1 ∧
      confWeight 28 16 = 2 / 5 + 2 ∧ confWeight 28 22 = 2 / 5 + 4 ∧
      centralCharge 28 = 14 / 5 ∧ confWeight 3 2 = 2 / 5) ∧
    (adjAffE8.mulVec dimE8 = 2 • dimE8 ∧ ∑ i, dimE8 i ^ 2 = 120 ∧ ∑ i, dimE8 i = 28 + 2) ∧
    pairAlgebraLabels 13 = ∅ :=
  ⟨⟨trivialTwist_E8, trivialTwist_level16⟩,
    ⟨E8_local_twist.1, E8_local_twist.2.1, E8_local_twist.2.2.1, E8_local_twist.2.2.2,
      centralCharge_28, confWeight_3_2⟩,
    mcKay_E8, pairAlgebraLabels_13⟩

end QOU.BringsSurface.KirillovOstrikADE
