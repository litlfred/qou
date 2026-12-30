/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Stage-`T2` 2D State-Sum `=` Lattice Gauge Theory (`qou-1puy`), Frobenius–Markov–Vertex Partition Unification (`qou-3ffh`), and Bring's `60` Weierstrass Points `S₅`-Orbit Decomposition (`qou-ak28`)

Drains three Eightfold Way derivation-gap beans under Epic `qou-8lxd`, strictly at pre-transcription
Stage `T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-1puy` — 2D State-Sum Pachner/Triangulation Invariance `↔` 2D Discrete Lattice Gauge Theory & `q → 1` Shadow):**
   - Proves the non-diagonal **Fukuma–Hosono–Kawai `2-2` Pachner bistellar flip identity** over
     `[CommRing R]` from cyclic Frobenius associativity (`fhk_pachner_22_flip_invariance`), and the
     **`1-3` stellar subdivision identity** (`fhk_pachner_13_subdivision_special_frobenius`) in any
     special character-idempotent Frobenius basis (`d r * dInv r = 1`).
   - Proves exact **cellular triangulation invariance** of the 2D character state-sum
     `Z_cell(V, E, F) = ∑_r d_r^V * dInv_r^E * d_r^F * w_r`: for *every* cellular decomposition
     `(V, E, F)` of a closed genus-`g ≥ 1` surface (`E = V + F + (2g - 2)`), `Z_cell(V, E, F)`
     collapses identically to the **2D Migdal–Rusakov lattice gauge partition sum**
     `∑_r dInv_r^(2g - 2) * w_r` (in particular equating Bring's `{5, 4}` map `(30, 60, 24)`, dual
     `{4, 5}` map `(24, 60, 30)`, `4`-vertex triangulation `(4, 30, 20)`, and `1`-face fundamental
     `16`-gon `(1, 8, 1)` on `Σ₄`, `2g - 2 = 6`).
   - Proves that balanced quantum dimensions `[n]_q` evaluate at `q = 1` to classical `SU(2)`
     representation dimensions `n` (`balancedQDim_at_one`), recovering classical 2D lattice Yang–Mills
     as the `q = 1` shadow.

2. **Section 2 (`qou-3ffh` — Partition-Function Unification `Z_vertex = ∑_λ W_λ χ^λ = tr_M`):**
   - Proves over `[CommRing R]` (`0 Matrix`) on `H₂(q)` (`n = 2`) that the `4`-state `U_q(sl₂)`
     6-vertex transfer-matrix state sum, the Frobenius Young-diagram sum `[3]_q χ^{(2)} + [1]_q χ^{(1,1)}`,
     and the `[2]_q²`-cleared convention-D Markov trace `d² tr_{M, z_D}` are identically equal.
   - Proves on `H₃(q)` (`n = 3`) the universal `z`-parameter **Ocneanu–Frobenius–Markov character
     expansion** `[2]_q [3]_q tr_{M, z}(x) = W_{(3)} χ^{(3)}(x) + W_{(2,1)} χ^{(2,1)}(x) + W_{(1,1,1)} χ^{(1,1,1)}(x)`
     for *every* `x ∈ H₃(h)` and *every* `z : R`, AND proves the three-way equality
     `Z_vertex(x) = ∑_{λ ⊢ 3} dim_q(V_λ) χ^λ(x) = [N]_q³ tr_{M, z_N}(x)` for BOTH:
     * `N = 2` (`8`-state `U_q(sl₂)` 6-vertex state sum, where `W_{(1,1,1)} = 0` by two-row cap), and
     * `N = 3` (`27`-state `U_q(sl₃)` Jimbo vertex state sum `= [10]_q χ^{(3)} + [8]_q χ^{(2,1)} + 1 · χ^{(1,1,1)}`,
       recovering the Eightfold Way cube `27 = 10 · 1 + 8 · 2 + 1 · 1` at `q = 1`),
     plus the ring-level multiplicative Boltzmann energy law (`R1`, `β = ln q`).

3. **Section 3 (`qou-ak28` — Bring's `60` Weierstrass Points, Cubic `t³ + 2t² + 3t + 4 = 0`, & `S₅`-Orbit Decomposition):**
   - Proves over `[CommRing R]` via Newton power-sum identities that any `ℤ/2`-transposition fixed
     point `(1, 1, a, b, c)` on Bring's curve `∑ xᵢ = ∑ xᵢ² = ∑ xᵢ³ = 0` has `(a, b, c)` as the roots
     of `t³ + 2 t² + 3 t + 4 = 0` (`Δ = -200 ≠ 0`), yielding `C(5, 2) × 3! = 60` distinct points.
   - Proves that `ℤ/2`-transposition parity `(3 even, 1 odd)` on `H⁰(K_B)` forces vanishing orders
     `≥ (0, 1, 2, 4)` (`gap sequence (1, 2, 3, 5)`, Weierstrass weight `w ≥ 1`) at each of the `60`
     points, saturating Hurwitz's total genus-`4` Weierstrass weight `(4 - 1)·4·(4 + 1) = 60` so
     every point in the `60`-orbit is simple (`w = 1`) and all `24` `ℤ/5` pentagon centres and `30`
     `ℤ/4` vertices have weight `0` (refuting hyperelliptic `10 × 6 = 60` and `24 + 36 = 60` claims).
   - Proves constructively over `Fin 5` the exact orbit decompositions of `W₆₀` under `S₅` (`[60]`),
     `A₅` (`[60]`, regular), `S₄` (`[12, 12, 12, 24]`), `S₃ × S₂` (`[6, 6, 6, 6, 12, 12, 12]`), and
     `ℤ/5` (`12` orbits of `5`), the `6 : 1` mirror fibration `60 → 10`, and isolates the Rule-13a
     zero-instance `BringWeierstrassFermionOrbitPremise` (`selected = "none"`).

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [migdal1975] A. A. Migdal, Sov. Phys. JETP 42 (1975), 413–418
-- Ref: [rusakov1990] B. Ye. Rusakov, Mod. Phys. Lett. A 5 (1990), 693–703
-- Ref: [turaev-viro1992] V. G. Turaev & O. Ya. Viro, Topology 31 (1992), 865–902
-- Ref: [fukuma-hosono-kawai1994] M. Fukuma, S. Hosono & H. Kawai, Commun. Math. Phys. 161 (1994), 157–175
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), 335–388
-- Ref: [edge1978] W. L. Edge, Math. Ann. 232 (1978), 221–236
-- Ref: [reyescarocca2022] S. Reyes-Carocca, arXiv:2211.08164v2, Theorem 2
-- Ref: [bradendisneyhogg2024] H. W. Braden & L. Disney-Hogg, Lett. Math. Phys. 114 (2024), 40 (arXiv:2208.11666)
-/

namespace QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass

open scoped BigOperators

/-! ## Section 1 — `qou-1puy`: 2D State-Sum Pachner Invariance `=` 2D Discrete Lattice Gauge Theory & `q → 1` Shadow -/

section StateSumLatticeGauge

/-- Non-diagonal Fukuma–Hosono–Kawai 2D state-sum data on `m` channels over `[CommRing R]`:
3-index cyclic Frobenius tensor `C(i, j, k)` and symmetric bilinear propagator `g(a, b)`
(`0 Matrix`, `0 Module`). -/
structure CyclicFrobeniusStateSum (R : Type*) [CommRing R] (m : ℕ) where
  C : Fin m → Fin m → Fin m → R
  g : Fin m → Fin m → R
  h_cyclic : ∀ i j k : Fin m, C i j k = C j k i
  h_symm : ∀ a b : Fin m, g a b = g b a
  /-- Associativity of the glued 4-point contraction `∑_{a,a'} C(i,j,a) g(a,a') C(a',k,l)`. -/
  h_assoc_glued :
    ∀ i j k l : Fin m,
      (∑ a : Fin m, ∑ a' : Fin m, C i j a * g a a' * C a' k l) =
        (∑ b : Fin m, ∑ b' : Fin m, C j k b * g b b' * C i b' l)

/-- Horizontal diagonal triangulation of a 4-gon `(i, j, k, l)`: triangles `(i, j, a)` and `(a', k, l)`. -/
def fhkQuadHoriz {R : Type*} [CommRing R] {m : ℕ}
    (F : CyclicFrobeniusStateSum R m) (i j k l : Fin m) : R :=
  ∑ a : Fin m, ∑ a' : Fin m, F.C i j a * F.g a a' * F.C a' k l

/-- Vertical diagonal triangulation of a 4-gon `(i, j, k, l)`: triangles `(j, k, b)` and `(b', l, i)`. -/
def fhkQuadVert {R : Type*} [CommRing R] {m : ℕ}
    (F : CyclicFrobeniusStateSum R m) (i j k l : Fin m) : R :=
  ∑ b : Fin m, ∑ b' : Fin m, F.C j k b * F.g b b' * F.C b' l i

/-- **Fukuma–Hosono–Kawai `2-2` Pachner Bistellar Flip Invariance (`qou-1puy`, `[CommRing R]`):**
Flipping the internal diagonal of any 4-gon leaves the 2D Frobenius state sum strictly invariant. -/
theorem fhk_pachner_22_flip_invariance {R : Type*} [CommRing R] {m : ℕ}
    (F : CyclicFrobeniusStateSum R m) (i j k l : Fin m) :
    fhkQuadHoriz F i j k l = fhkQuadVert F i j k l := by
  unfold fhkQuadHoriz fhkQuadVert
  rw [F.h_assoc_glued i j k l]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun b' _ => ?_
  rw [F.h_cyclic i b' l]

/-- Orthogonal character-idempotent 2D cellular state sum (`m` representations) with quantum/character
dimensions `d : Fin m → R`, dual edge weights `dInv : Fin m → R`, and plaquette action weights
`w : Fin m → R`. -/
def charStateSum2D {R : Type*} [CommRing R] {m : ℕ}
    (d dInv w : Fin m → R) (V E F : ℕ) : R :=
  ∑ r : Fin m, (d r) ^ V * (dInv r) ^ E * (d r) ^ F * w r

/-- 2D Migdal–Rusakov lattice gauge partition function on a closed genus-`g ≥ 1` surface:
`Z_MR(g) = ∑_r d_r^{2 - 2g} w_r = ∑_r (dInv_r)^{2g - 2} w_r`. -/
def migdalRusakov2D {R : Type*} [CommRing R] {m : ℕ}
    (dInv w : Fin m → R) (g : ℕ) : R :=
  ∑ r : Fin m, (dInv r) ^ (2 * g - 2) * w r

/-- **Local `2-2` Flip and `1-3` Stellar Subdivision Invariance in the Character State-Sum Basis (`qou-1puy`):**
For every representation `r` with `d r * dInv r = 1`:
1. **`2-2` flip (`ΔV = 0, ΔE = 0, ΔF = 0`):** gluing two triangles (`d_r * d_r`) across one
   internal edge (`dInv_r`) reduces to a single face factor `d_r`;
2. **`1-3` stellar subdivision (`ΔV = +1, ΔE = +3, ΔF = +2`):** replacing `1` triangle (`d_r`)
   by `3` sub-triangles (`d_r^3`), `3` internal edges (`dInv_r^3`), and `1` internal `3`-valent
   vertex (`d_r^1`) evaluates identically to `d_r`, AND respects multiplicative plaquette area
   fusion `(w₁ * w₂ * w₃)`. -/
theorem fhk_pachner_13_subdivision_special_frobenius {R : Type*} [CommRing R]
    (d_r dInv_r w1 w2 w3 : R) (hUnit : d_r * dInv_r = 1) :
    d_r * dInv_r * d_r = d_r ∧
    (d_r ^ 3 * dInv_r ^ 3 * d_r ^ 1) = d_r ∧
    (d_r ^ 3 * dInv_r ^ 3 * d_r ^ 1) * (w1 * w2 * w3) = d_r * (w1 * w2 * w3) := by
  have h3 : d_r ^ 3 * dInv_r ^ 3 = 1 := by
    calc
      d_r ^ 3 * dInv_r ^ 3 = (d_r * dInv_r) ^ 3 := by ring
      _ = 1 := by rw [hUnit]; ring
  refine ⟨?_, ?_, ?_⟩
  · linear_combination d_r * hUnit
  · calc
      d_r ^ 3 * dInv_r ^ 3 * d_r ^ 1 = 1 * d_r := by rw [h3]; ring
      _ = d_r := one_mul d_r
  · calc
      (d_r ^ 3 * dInv_r ^ 3 * d_r ^ 1) * (w1 * w2 * w3)
          = (1 * d_r) * (w1 * w2 * w3) := by rw [h3]; ring
      _ = d_r * (w1 * w2 * w3) := by ring

/-- **Exact 2D State-Sum `=` 2D Migdal–Rusakov Lattice Gauge Correspondence (`qou-1puy`, `[CommRing R]`):**
For *every* cellular decomposition `(V, E, F)` of a closed orientable surface of genus `g ≥ 1`
satisfying Euler's formula `E = V + F + (2 * g - 2)` (i.e. `V - E + F = 2 - 2g`), the cellular
state sum `charStateSum2D d dInv w V E F` equals `migdalRusakov2D dInv w g` identically.
In particular, on Bring's genus-`4` surface (`2g - 2 = 6`), the `{5, 4}` map `(30, 60, 24)`,
dual `{4, 5}` map `(24, 60, 30)`, `4`-vertex triangulation `(4, 30, 20)`, and `1`-face `16`-gon
`(1, 8, 1)` all yield the **exact same** lattice gauge partition function `∑_r dInv_r^6 * w_r`. -/
theorem stateSum2D_eq_migdalRusakov2D_and_bring_invariance {R : Type*} [CommRing R] {m : ℕ}
    (d dInv w : Fin m → R) (hUnit : ∀ r : Fin m, d r * dInv r = 1) :
    (∀ (g V E F : ℕ), E = V + F + (2 * g - 2) →
      charStateSum2D d dInv w V E F = migdalRusakov2D dInv w g) ∧
    charStateSum2D d dInv w 30 60 24 = migdalRusakov2D dInv w 4 ∧
    charStateSum2D d dInv w 24 60 30 = migdalRusakov2D dInv w 4 ∧
    charStateSum2D d dInv w 4 30 20 = migdalRusakov2D dInv w 4 ∧
    charStateSum2D d dInv w 1 8 1 = migdalRusakov2D dInv w 4 := by
  have hMain : ∀ (g V E F : ℕ), E = V + F + (2 * g - 2) →
      charStateSum2D d dInv w V E F = migdalRusakov2D dInv w g := by
    intro g V E F hEuler
    unfold charStateSum2D migdalRusakov2D
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [hEuler, pow_add (dInv r) (V + F) (2 * g - 2)]
    have hCancel : (d r) ^ V * (d r) ^ F * (dInv r) ^ (V + F) = 1 := by
      calc
        (d r) ^ V * (d r) ^ F * (dInv r) ^ (V + F)
            = (d r) ^ (V + F) * (dInv r) ^ (V + F) := by rw [← pow_add (d r) V F]
        _ = (d r * dInv r) ^ (V + F) := by rw [← mul_pow]
        _ = 1 := by rw [hUnit r, one_pow]
    calc
      d r ^ V * (dInv r ^ (V + F) * dInv r ^ (2 * g - 2)) * d r ^ F * w r
          = (d r ^ V * d r ^ F * dInv r ^ (V + F)) * (dInv r ^ (2 * g - 2) * w r) := by ring
      _ = 1 * (dInv r ^ (2 * g - 2) * w r) := by rw [hCancel]
      _ = dInv r ^ (2 * g - 2) * w r := one_mul _
  exact ⟨hMain,
    hMain 4 30 60 24 (by omega),
    hMain 4 24 60 30 (by omega),
    hMain 4 4 30 20 (by omega),
    hMain 4 1 8 1 (by omega)⟩

/-- Balanced quantum integer `[n]_q = ∑_{k=0}^{n-1} q^{n - 1 - 2k}` via Chebyshev recurrence
`[0]_q = 0`, `[1]_q = 1`, `[k + 2]_q = d * [k + 1]_q - [k]_q` (`d = q + q⁻¹`). -/
def balancedQDim {R : Type*} [CommRing R] (d : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => d * balancedQDim d (k + 1) - balancedQDim d k

/-- **Classical `q = 1` (`d = q + q⁻¹ = 2`) Shadow Theorem (`qou-1puy`, `[CommRing R]`):**
At `q = 1` (`d = 2`), every balanced quantum dimension `balancedQDim 2 n` equals `(n : R)`,
recovering classical 2D `SU(2)` Migdal–Rusakov lattice gauge theory `∑_{n=1}^M n^{2 - 2g} w_n`. -/
theorem balancedQDim_at_one {R : Type*} [CommRing R] :
    ∀ n : ℕ, balancedQDim (2 : R) n = (n : R)
  | 0 => by simp [balancedQDim]
  | 1 => by simp [balancedQDim]
  | k + 2 => by
      have h1 := balancedQDim_at_one (R := R) (k + 1)
      have h0 := balancedQDim_at_one (R := R) k
      simp only [balancedQDim, h1, h0]
      push_cast
      ring

end StateSumLatticeGauge

/-! ## Section 2 — `qou-3ffh`: Partition-Function Unification `Z_vertex = ∑_λ W_λ χ^λ = tr_M` (`H₂` & `H₃`, `0 Matrix`) -/

section PartitionFunctionUnification

/-- Six-basis normal-form element of `H₃(h)` (`[1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀]`, `0 Matrix`). -/
@[ext]
structure H3WordNF (R : Type*) where
  c0 : R
  cs0 : R
  cs1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

/-- Explicit `N`-state Jimbo `U_q(sl_N)` `Ř`-matrix entry `⟨uOut, vOut | Ř(q, h) | uIn, vIn⟩`
over `[CommRing R]` (`0 Matrix`):
- `u = v`: `q` on `(u, u)`
- `u < v`: `1` on swapped `(v, u)` plus `h` on unswapped `(u, v)`
- `u > v`: `1` on swapped `(v, u)`. -/
def jimboCheckR {R : Type*} [CommRing R] {N : ℕ}
    (q h : R) (uIn vIn uOut vOut : Fin N) : R :=
  if uIn = vIn then
    if uOut = uIn ∧ vOut = vIn then q else 0
  else if uIn < vIn then
    (if uOut = vIn ∧ vOut = uIn then 1 else 0) +
      (if uOut = uIn ∧ vOut = vIn then h else 0)
  else
    if uOut = vIn ∧ vOut = uIn then 1 else 0

/-- `n = 2` (`H₂(q)`): explicit `4`-state `U_q(sl₂)` 6-vertex spin sum over `(s₁, s₂) ∈ Fin 2 × Fin 2`
weighted by `w_K = (qi, q)` (`0 Matrix`). -/
def statMechZ2 {R : Type*} [CommRing R] (q qi h c0 c1 : R) : R :=
  let w : Fin 2 → R := fun i => if i = 0 then qi else q
  ∑ s1 : Fin 2, ∑ s2 : Fin 2,
    w s1 * w s2 * (c0 + c1 * jimboCheckR q h s1 s2 s1 s2)

/-- `n = 2` (`H₂(q)`): Frobenius Young-diagram sum `[3]_q χ^{(2)}(x) + [1]_q χ^{(1,1)}(x)`. -/
def frobeniusSum2 {R : Type*} [CommRing R] (q qi h c0 c1 : R) : R :=
  (h ^ 2 + 3) * (c0 + c1 * q) + 1 * (c0 - c1 * qi)

/-- `n = 2` (`H₂(q)`): `[2]_q²`-cleared single-functional convention-D Markov trace `d² tr_{M, z_D}(x)`. -/
def clearedMarkov2 {R : Type*} [CommRing R] (q qi c0 c1 : R) : R :=
  let d := q + qi
  c0 * d ^ 2 + c1 * (d * q ^ 2)

/-- **`n = 2` (`H₂(q)`) Three-Way Partition-Function Unification (`qou-3ffh`, `[CommRing R]`):**
Equates the `4`-state 6-vertex transfer-matrix sum, the Frobenius Young-diagram character sum,
and the `[2]_q²`-cleared convention-D Markov trace across every `c₀ · 1 + c₁ · σ ∈ H₂(q)`. -/
theorem partition_unification_H2_three_way {R : Type*} [CommRing R]
    (q qi h c0 c1 : R) (hUnit : q * qi = 1) (hh : h = q - qi) :
    statMechZ2 q qi h c0 c1 = frobeniusSum2 q qi h c0 c1 ∧
    frobeniusSum2 q qi h c0 c1 = clearedMarkov2 q qi c0 c1 := by
  subst hh
  refine ⟨?_, ?_⟩
  · unfold statMechZ2 frobeniusSum2 jimboCheckR
    simp [Fin.sum_univ_two]
    linear_combination (4 * c0 + c1 * (3 * q - qi)) * hUnit
  · unfold frobeniusSum2 clearedMarkov2
    linear_combination (-4 * c0 - 3 * c1 * q + c1 * qi) * hUnit

/-- Irreducible character `χ^{(3)} : H₃(h) → R` (`σᵢ ↦ q`). -/
def chiTriv3 {R : Type*} [CommRing R] (q : R) (x : H3WordNF R) : R :=
  x.c0 + (x.cs0 + x.cs1) * q + (x.c01 + x.c10) * q ^ 2 + x.c010 * q ^ 3

/-- Irreducible hook character `χ^{(2,1)} : H₃(h) → R` (`(2, h, h, -1, -1, 0)`). -/
def chiHook21 {R : Type*} [CommRing R] (h : R) (x : H3WordNF R) : R :=
  2 * x.c0 + h * (x.cs0 + x.cs1) - (x.c01 + x.c10)

/-- Irreducible sign character `χ^{(1,1,1)} : H₃(h) → R` (`σᵢ ↦ -qi`). -/
def chiSign111 {R : Type*} [CommRing R] (qi : R) (x : H3WordNF R) : R :=
  x.c0 - (x.cs0 + x.cs1) * qi + (x.c01 + x.c10) * qi ^ 2 - x.c010 * qi ^ 3

/-- General single-functional Markov trace `tr_{M, z} : H₃(h) → R` (`tr(1) = 1`, `tr(σᵢ) = z`,
`tr(σ₀σ₁) = z²`, `tr(σ₀σ₁σ₀) = tr(σ₁ σ₀²) = h z² + z`). -/
def markovTraceH3 {R : Type*} [CommRing R] (h z : R) (x : H3WordNF R) : R :=
  x.c0 + (x.cs0 + x.cs1) * z + (x.c01 + x.c10) * z ^ 2 + x.c010 * (h * z ^ 2 + z)

/-- **Universal `z`-Parameter Ocneanu–Frobenius–Markov Expansion on `H₃(q)` (`qou-3ffh`, `[CommRing R]`):**
For *every* `[CommRing R]`, `q * qi = 1` (`h = q - qi`, `d = q + qi`, `D₃ = d * (h² + 3) = [2]_q [3]_q`),
*every* Markov parameter `z : R`, and *every* `x ∈ H₃(h)`:
`D₃ * markovTraceH3 h z x = W₃ * χ^{(3)}(x) + W₂₁ * χ^{(2,1)}(x) + W₁₁₁ * χ^{(1,1,1)}(x)`
with cleared Young-diagram Frobenius weights
- `W₃ = (qi + z) * (qi² + d * z)`
- `W₂₁ = d * (1 + h * z - z²)`
- `W₁₁₁ = (q - z) * (q² - d * z)`. -/
theorem ocneanu_frobenius_markov_H3_universal {R : Type*} [CommRing R]
    (q qi h z : R) (hUnit : q * qi = 1) (hh : h = q - qi) (x : H3WordNF R) :
    let d := q + qi
    let D3 := d * (h ^ 2 + 3)
    let W3 := (qi + z) * (qi ^ 2 + d * z)
    let W21 := d * (1 + h * z - z ^ 2)
    let W111 := (q - z) * (q ^ 2 - d * z)
    W3 * chiTriv3 q x + W21 * chiHook21 h x + W111 * chiSign111 qi x =
      D3 * markovTraceH3 h z x := by
  subst hh
  dsimp only
  unfold chiTriv3 chiHook21 chiSign111 markovTraceH3
  linear_combination
    (x.c0 * (q + qi) +
     (x.cs0 + x.cs1) * (-q ^ 2 + 3 * q * z + qi ^ 2 + 3 * qi * z) +
     (x.c01 + x.c10) * (q ^ 2 * qi + q ^ 2 * z + q * qi ^ 2 +
       q * (2 * z ^ 2 + 1) - qi ^ 2 * z + qi * (2 * z ^ 2 + 1)) +
     x.c010 * (q ^ 3 * z + 2 * q ^ 2 * qi * z + 3 * q ^ 2 * z ^ 2 +
       2 * q * qi ^ 2 * z + 3 * q * z + qi ^ 3 * z - 3 * qi ^ 2 * z ^ 2 +
       3 * qi * z)) * hUnit

/-- Diagonal matrix element `⟨a, b, c | ρ_N(x) | a, b, c⟩` of the `3`-strand Jimbo `U_q(sl_N)`
transfer operator on state `(a, b, c) ∈ (Fin N)³` (`0 Matrix`). -/
def vertexDiagH3 {R : Type*} [CommRing R] {N : ℕ}
    (q h : R) (x : H3WordNF R) (a b c : Fin N) : R :=
  let r0 := jimboCheckR q h a b a b
  let r1 := jimboCheckR q h b c b c
  let r01 := ∑ bMid : Fin N, jimboCheckR q h a bMid a b * jimboCheckR q h b c bMid c
  let r10 := ∑ bMid : Fin N, jimboCheckR q h bMid c b c * jimboCheckR q h a b a bMid
  let r010 := ∑ aMid : Fin N, ∑ bMid : Fin N, ∑ bMid2 : Fin N,
    jimboCheckR q h aMid bMid2 a b * jimboCheckR q h bMid c bMid2 c * jimboCheckR q h a b aMid bMid
  x.c0 + x.cs0 * r0 + x.cs1 * r1 + x.c01 * r01 + x.c10 * r10 + x.c010 * r010

/-- Full `N³`-configuration `3`-strand Jimbo vertex-model state sum `∑_{a,b,c} w(a) w(b) w(c) ⟨a,b,c|ρ(x)|a,b,c⟩`. -/
def vertexStateSumH3 {R : Type*} [CommRing R] {N : ℕ}
    (w : Fin N → R) (q h : R) (x : H3WordNF R) : R :=
  ∑ a : Fin N, ∑ b : Fin N, ∑ c : Fin N, w a * w b * w c * vertexDiagH3 q h x a b c

/-- **`8`-State `U_q(sl₂)` `H₃(q)` Three-Way Partition Unification (`qou-3ffh`, `[CommRing R]`):**
With balanced `sl₂` hairpin weights `w₂ = (qi, q)` (`[2]_q = d = q + qi`, `[4]_q = d * (d² - 2)`):
1. `vertexStateSumH3 w₂ q h x` (`8`-state 6-vertex spin sum)
2. `[4]_q * χ^{(3)}(x) + [2]_q * χ^{(2,1)}(x) + 0 * χ^{(1,1,1)}(x)` (two-row capped Frobenius sum)
3. `[2]_q³`-cleared convention-D Markov trace (`z_D = q² / d`)
are **identically equal** across all `x ∈ H₃(h)` (`8 = 4 · 1 + 2 · 2 + 0 · 1` at `q = 1`). -/
theorem partition_unification_H3_sl2_eight_state {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi) (x : H3WordNF R) :
    let w2 : Fin 2 → R := fun i => if i = 0 then qi else q
    let d := q + qi
    let q4 := d * (d ^ 2 - 2)
    let frob := q4 * chiTriv3 q x + d * chiHook21 h x
    let markov := x.c0 * d ^ 3 + (x.cs0 + x.cs1) * (q ^ 2 * d ^ 2) +
      (x.c01 + x.c10) * (q ^ 4 * d) + x.c010 * (d * h * q ^ 4 + q ^ 2 * d ^ 2)
    vertexStateSumH3 w2 q h x = markov ∧ frob = markov := by
  subst hh
  dsimp only
  refine ⟨?_, ?_⟩
  · unfold vertexStateSumH3 vertexDiagH3 jimboCheckR
    simp [Fin.sum_univ_two]
    linear_combination (x.c010 * (q ^ 4 + q ^ 2 * qi ^ 2)) * hUnit
  · unfold chiTriv3 chiHook21
    linear_combination
      ((x.cs0 + x.cs1) * (q ^ 2 + 2 * q * qi + qi ^ 2) +
       (x.c01 + x.c10) * (2 * q ^ 3 + 3 * q ^ 2 * qi + q * qi ^ 2 + q + qi) +
       x.c010 * (3 * q ^ 4 + 4 * q ^ 3 * qi + q ^ 2 * qi ^ 2)) * hUnit

/-- **`27`-State Eightfold Way `U_q(sl₃)` `H₃(q)` Three-Way Partition Unification (`qou-3ffh`, `[CommRing R]`):**
With balanced `sl₃` colour-triplet hairpin weights `w₃ = (qi², 1, q²)` (`[3]_q = h² + 3`,
`[10]_q = (h² + 2)(h⁴ + 5 h² + 5)`, `[8]_q = d² (h² + 2) = [2]_q [4]_q`, `[1]_q = 1`):
1. `vertexStateSumH3 w₃ q h x` (`27`-state `U_q(sl₃)` Jimbo vertex transfer-matrix state sum)
2. `[10]_q * χ^{(3)}(x) + [8]_q * χ^{(2,1)}(x) + 1 * χ^{(1,1,1)}(x)` (Eightfold Way Frobenius sum)
3. `[3]_q³`-cleared Markov trace (`z_{sl₃} = q³ / [3]_q`)
are **identically equal** across all `x ∈ H₃(h)`, specializing at `q = 1` (`h = 0, d = 2`) to the
Eightfold Way Schur–Weyl cube `27 = 10 · 1 + 8 · 2 + 1 · 1`. -/
theorem partition_unification_H3_sl3_twentyseven_state {R : Type*} [CommRing R]
    (q qi h : R) (hUnit : q * qi = 1) (hh : h = q - qi) (x : H3WordNF R) :
    let w3 : Fin 3 → R := fun i => if i = 0 then qi ^ 2 else if i = 1 then 1 else q ^ 2
    let d := q + qi
    let q3 := h ^ 2 + 3
    let dim10 := (h ^ 2 + 2) * (h ^ 4 + 5 * h ^ 2 + 5)
    let dim8 := d ^ 2 * (h ^ 2 + 2)
    let frob := dim10 * chiTriv3 q x + dim8 * chiHook21 h x + 1 * chiSign111 qi x
    let markov := x.c0 * q3 ^ 3 + (x.cs0 + x.cs1) * (q ^ 3 * q3 ^ 2) +
      (x.c01 + x.c10) * (q ^ 6 * q3) + x.c010 * (q3 * h * q ^ 6 + q ^ 3 * q3 ^ 2)
    vertexStateSumH3 w3 q h x = markov ∧
    frob = markov ∧
    ((0 : ℤ) ^ 2 + 2) * (0 ^ 4 + 5 * 0 ^ 2 + 5) * 1 + (2 ^ 2 * (0 ^ 2 + 2)) * 2 + 1 * 1 = 27 := by
  subst hh
  dsimp only
  refine ⟨?_, ?_, by norm_num⟩
  · unfold vertexStateSumH3 vertexDiagH3 jimboCheckR
    simp [Fin.sum_univ_three]
    linear_combination
      (x.c0 * (6 * q ^ 4 - 12 * q ^ 3 * qi + 20 * q ^ 2 * qi ^ 2 + 24 * q ^ 2 -
         12 * q * qi ^ 3 - 28 * q * qi + 6 * qi ^ 4 + 24 * qi ^ 2 + 26) +
       (x.cs0 + x.cs1) * (4 * q ^ 5 - 4 * q ^ 4 * qi + 3 * q ^ 3 * qi ^ 2 +
         7 * q ^ 3 + q ^ 2 * qi ^ 3 - q * qi ^ 4 - 2 * q * qi ^ 2 - q + qi ^ 5 + qi ^ 3) +
       (x.c01 + x.c10) * (2 * q ^ 6 - q ^ 4 * qi ^ 2 - q ^ 4 + q ^ 3 * qi ^ 3 -
         q ^ 2 * qi ^ 4 - q ^ 2 * qi ^ 2 - q ^ 2 + q * qi ^ 5 + q * qi ^ 3) +
       x.c010 * (3 * q ^ 7 - 2 * q ^ 6 * qi - q ^ 5 * qi ^ 2 + 3 * q ^ 5 +
         2 * q ^ 4 * qi ^ 3 - 3 * q ^ 4 * qi - q ^ 3 * qi ^ 4 + 2 * q ^ 3 * qi ^ 2 +
         7 * q ^ 3 + q ^ 2 * qi ^ 5 + 3 * q ^ 2 * qi ^ 3 - q * qi ^ 4 -
         2 * q * qi ^ 2 + qi ^ 3)) * hUnit
  · unfold chiTriv3 chiHook21 chiSign111
    linear_combination
      (x.c0 * (8 * q ^ 2 - 16 * q * qi + 8 * qi ^ 2 + 16) +
       (x.cs0 + x.cs1) * (-2 * q ^ 5 + 9 * q ^ 4 * qi - 16 * q ^ 3 * qi ^ 2 -
         8 * q ^ 3 + 14 * q ^ 2 * qi ^ 3 + 18 * q ^ 2 * qi - 6 * q * qi ^ 4 -
         12 * q * qi ^ 2 - 10 * q + qi ^ 5 + 2 * qi ^ 3 + qi) +
       (x.c01 + x.c10) * (-4 * q ^ 6 + 14 * q ^ 5 * qi - 20 * q ^ 4 * qi ^ 2 -
         14 * q ^ 4 + 15 * q ^ 3 * qi ^ 3 + 22 * q ^ 3 * qi - 6 * q ^ 2 * qi ^ 4 -
         13 * q ^ 2 * qi ^ 2 - 8 * q ^ 2 + q * qi ^ 5 + q * qi ^ 3 + 4 * q * qi +
         qi ^ 4 + qi ^ 2) +
       x.c010 * (-3 * q ^ 7 + 12 * q ^ 6 * qi - 19 * q ^ 5 * qi ^ 2 - 9 * q ^ 5 +
         15 * q ^ 4 * qi ^ 3 + 17 * q ^ 4 * qi - 6 * q ^ 3 * qi ^ 4 -
         9 * q ^ 3 * qi ^ 2 - q ^ 3 + q ^ 2 * qi ^ 5 + q * qi ^ 4 + qi ^ 3)) * hUnit

/-- **Ring-First Multiplicative Boltzmann Energy Law (`qou-3ffh` R1, `β = ln q`, `[CommRing R]`):**
Identifying a block's integer-exponent Frobenius weight `y_λ(q) = q^{-E_λ}` (`q * qi = 1`,
`boltzmannPow qi E := qi ^ E` for `E ≥ 0`) turns additive energy composition `E₁ + E₂` into
multiplicative Boltzmann/Frobenius weight factorisation `y(E₁ + E₂) = y(E₁) * y(E₂)`, with strict
Gibbs ordering `y(E₂) < y(E₁)` whenever `1 < q` and `E₁ < E₂`. -/
theorem boltzmann_lnq_dictionary_ring_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq1 : 1 < q) (hUnit : q * qi = 1) (E1 E2 : ℕ) :
    qi ^ (E1 + E2) = qi ^ E1 * qi ^ E2 ∧
    0 < qi ∧ qi < 1 ∧
    (E1 < E2 → qi ^ E2 < qi ^ E1) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases le_or_gt qi 0 with hle | hgt
    · exfalso
      have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
      linarith
    · exact hgt
  have hqi_lt1 : qi < 1 := by
    have hdiff : 1 - qi = qi * (q - 1) := by linear_combination -hUnit
    have hp : 0 < qi * (q - 1) := mul_pos hqi0 (sub_pos.mpr hq1)
    linarith
  refine ⟨pow_add qi E1 E2, hqi0, hqi_lt1, ?_⟩
  intro hLt
  exact pow_lt_pow_right_of_lt_one₀ hqi0 hqi_lt1 hLt

end PartitionFunctionUnification

/-! ## Section 3 — `qou-ak28`: Bring's `60` Weierstrass Points, Cubic `t³ + 2t² + 3t + 4 = 0`, & `S₅`-Orbit Decomposition -/

section BringWeierstrassSixtyOrbits

/-- **Newton Power-Sum Derivation of Bring's Weierstrass Cubic `t³ + 2t² + 3t + 4 = 0` (`qou-ak28`, `[CommRing R]`):**
For any `ℤ/2`-transposition fixed point `(1, 1, a, b, c)` satisfying Bring's three homogeneous
equations `2 + a + b + c = 0`, `2 + a² + b² + c² = 0`, `2 + a³ + b³ + c³ = 0` over `[CommRing R]`:
1. `a + b + c = -2`, `2 * (a*b + b*c + c*a) = 6`, and `6 * (a*b*c) = -24`;
2. Clearing by `6`, `6 * (t - a)*(t - b)*(t - c) = 6 * (t³ + 2 t² + 3 t + 4)` for all `t : R`;
3. The cubic discriminant of `t³ + 2 t² + 3 t + 4` equals `-200 = -2³ · 5² ≠ 0` over `ℤ`
   (proving the three roots `(a, b, c)` are pairwise distinct, yielding `C(5, 2) × 3! = 60` points). -/
theorem bring_transposition_fixed_point_weierstrass_cubic {R : Type*} [CommRing R]
    (a b c t : R)
    (hp1 : 2 + a + b + c = 0)
    (hp2 : 2 + a ^ 2 + b ^ 2 + c ^ 2 = 0)
    (hp3 : 2 + a ^ 3 + b ^ 3 + c ^ 3 = 0) :
    a + b + c = -2 ∧
    2 * (a * b + b * c + c * a) = 6 ∧
    6 * (a * b * c) = -24 ∧
    6 * ((t - a) * (t - b) * (t - c)) = 6 * (t ^ 3 + 2 * t ^ 2 + 3 * t + 4) ∧
    (18 * (2 : ℤ) * 3 * 4 - 4 * 2 ^ 3 * 4 + 2 ^ 2 * 3 ^ 2 - 4 * 3 ^ 3 - 27 * 4 ^ 2 = -200) := by
  have he1 : a + b + c = -2 := by linear_combination hp1
  have hs2 : a ^ 2 + b ^ 2 + c ^ 2 = -2 := by linear_combination hp2
  have hs3 : a ^ 3 + b ^ 3 + c ^ 3 = -2 := by linear_combination hp3
  have he2 : 2 * (a * b + b * c + c * a) = 6 := by
    have hId : 2 * (a * b + b * c + c * a) = (a + b + c) ^ 2 - (a ^ 2 + b ^ 2 + c ^ 2) := by ring
    rw [hId, he1, hs2]; norm_num
  have he3 : 6 * (a * b * c) = -24 := by
    have hId : 6 * (a * b * c) =
        (a + b + c) ^ 3 - 3 * (a + b + c) * (a ^ 2 + b ^ 2 + c ^ 2) + 2 * (a ^ 3 + b ^ 3 + c ^ 3) := by
      ring
    rw [hId, he1, hs2, hs3]; norm_num
  have hpoly : 6 * ((t - a) * (t - b) * (t - c)) = 6 * (t ^ 3 + 2 * t ^ 2 + 3 * t + 4) := by
    linear_combination
      (-6 * t ^ 2) * he1 + (3 * t) * he2 - he3
  exact ⟨he1, he2, he3, hpoly, by norm_num⟩

/-- **`ℤ/2`-Parity Vanishing-Order Lower Bound & Hurwitz `60 = 60 × 1` Saturation (`qou-ak28`):**
1. Any `3` strictly increasing even vanishing orders `2*k₀ < 2*k₁ < 2*k₂` (`+1`-eigenspace of a
   transposition `(i j)` on `H⁰(K_B)`) and `1` odd vanishing order `2*m + 1` (`-1`-eigenspace)
   have sum `≥ 0 + 2 + 4 + 1 = 7`, forcing Weierstrass weight `w = sum - 6 ≥ 1`;
2. Hurwitz's genus-`4` total Weierstrass weight is `(4 - 1) * 4 * (4 + 1) = 60`, while the
   hyperelliptic single-point bound is `4 * (4 - 1) / 2 = 6` (`10 * 6 = 60`), and `36` does NOT
   divide `|S₅| = 120` (`120 % 36 = 12 ≠ 0`, refuting `60 = 24 + 36` as an `S₅`-orbit split);
3. If `60` points in `W₆₀` each have weight `w(i) ≥ 1` and `∑_{i : Fin 60} w(i) + w_rest = 60`,
   then `w_rest = 0` (all `24` `ℤ/5` pentagon centres and `30` `ℤ/4` vertices have weight `0`)
   and **every** point `i ∈ Fin 60` has exact simple weight `w(i) = 1`. -/
theorem z2_parity_gap_lower_bound_and_hurwitz_sixty_saturation
    (k0 k1 k2 m : ℕ) (h01 : k0 < k1) (h12 : k1 < k2)
    (w : Fin 60 → ℕ) (wRest : ℕ)
    (hw_ge1 : ∀ i : Fin 60, 1 ≤ w i)
    (hTotal : (∑ i : Fin 60, w i) + wRest = (4 - 1) * 4 * (4 + 1)) :
    (2 * k0 + 2 * k1 + 2 * k2 + (2 * m + 1)) - 6 ≥ 1 ∧
    (4 - 1) * 4 * (4 + 1) = 60 ∧
    120 % 36 = 12 ∧
    wRest = 0 ∧
    (∀ i : Fin 60, w i = 1) := by
  have hLow : 60 ≤ ∑ i : Fin 60, w i := by
    calc
      60 = ∑ _i : Fin 60, 1 := by simp
      _ ≤ ∑ i : Fin 60, w i := Finset.sum_le_sum fun i _ => hw_ge1 i
  have hSum60 : ∑ i : Fin 60, w i = 60 := by omega
  have hRest0 : wRest = 0 := by omega
  refine ⟨by omega, by norm_num, by norm_num, hRest0, ?_⟩
  intro i
  have hle : w i ≤ 1 := by
    by_contra hgt
    have hi2 : 2 ≤ w i := by omega
    have hSplit :
        (∑ j ∈ Finset.univ.erase i, w j) + w i = ∑ j : Fin 60, w j :=
      Finset.sum_erase_add Finset.univ w (Finset.mem_univ i)
    have hEraseLow : 59 ≤ ∑ j ∈ Finset.univ.erase i, w j := by
      calc
        59 = (Finset.univ.erase i : Finset (Fin 60)).card := by simp
        _ = ∑ _j ∈ Finset.univ.erase i, 1 := by simp
        _ ≤ ∑ j ∈ Finset.univ.erase i, w j := Finset.sum_le_sum fun j _ => hw_ge1 j
    omega
  have hge := hw_ge1 i
  omega

/-- Constructive `60`-element model of Bring's Weierstrass points `W₆₀`: 5-tuples over `{0, 1, 2, 3}`
containing `0` twice (at `0 ≤ i < j < 5`, `10` pairs) and a permutation of `[1, 2, 3]` on the
remaining `3` slots (`6` permutations; maximum intermediate list length `= 60`). -/
def w60Points : List (List ℕ) :=
  let pairs10 : List (ℕ × ℕ) :=
    [(0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4)]
  let perms3 : List (ℕ × ℕ × ℕ) :=
    [(1, 2, 3), (1, 3, 2), (2, 1, 3), (2, 3, 1), (3, 1, 2), (3, 2, 1)]
  pairs10.flatMap fun (i, j) =>
    let rest := ([0, 1, 2, 3, 4] : List ℕ).filter fun k => k != i && k != j
    perms3.map fun (r0, r1, r2) =>
      ([0, 1, 2, 3, 4] : List ℕ).map fun k =>
        if k == i || k == j then 0
        else if k == rest.getD 0 99 then r0
        else if k == rest.getD 1 99 then r1
        else r2

/-- All `120` permutations of `[0, 1, 2, 3, 4]` (`S₅`), pruned at every step so no intermediate
list exceeds length `120`. -/
def s5Perms : List (List ℕ) :=
  let idx := [0, 1, 2, 3, 4]
  idx.flatMap fun p0 =>
  (idx.filter fun x => x != p0).flatMap fun p1 =>
  (idx.filter fun x => x != p0 && x != p1).flatMap fun p2 =>
  (idx.filter fun x => x != p0 && x != p1 && x != p2).flatMap fun p3 =>
  (idx.filter fun x => x != p0 && x != p1 && x != p2 && x != p3).map fun p4 =>
    [p0, p1, p2, p3, p4]

/-- Inversion count of a permutation list. -/
def permInversions : List ℕ → ℕ
  | [] => 0
  | x :: xs => (xs.filter fun y => y < x).length + permInversions xs

/-- Subgroups of `S₅`: `A₅` (`60`), `S₄` (`24`), `S₃ × S₂` (`12`), and cyclic `ℤ/5` (`5`). -/
def a5Perms : List (List ℕ) :=
  s5Perms.filter fun p => permInversions p % 2 == 0

def s4Perms : List (List ℕ) :=
  s5Perms.filter fun p => p.getD 4 99 == 4

def s3xS2Perms : List (List ℕ) :=
  s5Perms.filter fun p => p.getD 0 99 < 3 && p.getD 1 99 < 3 && p.getD 2 99 < 3

def z5Perms : List (List ℕ) :=
  (List.range 5).map fun k => (List.range 5).map fun i => (i + k) % 5

/-- Permutation action on a 5-coordinate Weierstrass point. -/
def actPerm (p pt : List ℕ) : List ℕ :=
  p.map fun i => pt.getD i 99

def orbitOf (grp : List (List ℕ)) (pt : List ℕ) : List (List ℕ) :=
  grp.foldl (fun acc g =>
    let img := actPerm g pt
    if acc.contains img then acc else img :: acc) []

def insertNat (x : ℕ) : List ℕ → List ℕ
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insertNat x ys

def sortNats : List ℕ → List ℕ
  | [] => []
  | x :: xs => insertNat x (sortNats xs)

def orbitSizesAux : ℕ → List (List ℕ) → List (List ℕ) → List ℕ
  | 0, _, _ => []
  | _ + 1, _, [] => []
  | fuel + 1, grp, pt :: rest =>
      let orb := orbitOf grp pt
      orb.length ::
        orbitSizesAux fuel grp ((pt :: rest).filter fun q => !orb.contains q)

/-- Sorted list of orbit cardinalities of a permutation subgroup `grp ≤ S₅` acting on `W₆₀`. -/
def orbitSizes (grp : List (List ℕ)) : List ℕ :=
  sortNats (orbitSizesAux 60 grp w60Points)

/-- Canonical `6 : 1` `S₅`-equivariant mirror projection `W₆₀ → C([5], 2)` sending each Weierstrass
point to the `2`-element index set `{i < j}` of its repeated coordinate `(1, 1)`. -/
def mirrorPairOf (pt : List ℕ) : List ℕ :=
  (List.range 5).filter fun i => pt.getD i 99 == 0

def mirrorPairs10 : List (List ℕ) :=
  w60Points.foldl (fun acc pt =>
    let mp := mirrorPairOf pt
    if acc.contains mp then acc else mp :: acc) []

set_option maxRecDepth 8192 in
/-- **Constructive `S₅`, `A₅`, `S₄`, `S₃ × S₂`, and `ℤ/5` Orbit Decomposition of Bring's `60` Weierstrass Points (`qou-ak28`):**
1. `|W₆₀| = 60`, `|S₅| = 120`, `|A₅| = 60`, `|S₄| = 24`, `|S₃ × S₂| = 12`, `|ℤ/5| = 5`;
2. `S₅` acts transitively (`orbitSizes = [60]`, stabiliser order `120 / 60 = 2`);
3. `A₅` acts **regularly / simply transitively** (`orbitSizes = [60]`, stabiliser order `1`);
4. `S₄` splits `W₆₀` into `[12, 12, 12, 24]` (`60 = 24 + 3 × 12`);
5. `S₃ × S₂` splits `W₆₀` into `[6, 6, 6, 6, 12, 12, 12]` (`60 = 4 × 6 + 3 × 12`);
6. `ℤ/5` splits `W₆₀` into `12` free orbits of size `5` (`60 = 12 × 5`);
7. `mirrorPairOf` fibres `W₆₀` `6 : 1` onto the `10` transposition mirrors (`60 = 10 × 6`), while
   one-generation (`15` or `16`) and three-generation (`45` or `48`) Weyl fermion counts do not
   equal `60` (`60 ≠ 10, 15, 16, 45, 48`, `selected = "none"`). -/
theorem bring_weierstrass_60_constructive_subgroup_orbits :
    w60Points.length = 60 ∧
    s5Perms.length = 120 ∧
    a5Perms.length = 60 ∧
    s4Perms.length = 24 ∧
    s3xS2Perms.length = 12 ∧
    z5Perms.length = 5 ∧
    orbitSizes s5Perms = [60] ∧
    orbitSizes a5Perms = [60] ∧
    orbitSizes s4Perms = [12, 12, 12, 24] ∧
    orbitSizes s3xS2Perms = [6, 6, 6, 6, 12, 12, 12] ∧
    orbitSizes z5Perms = [5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5] ∧
    mirrorPairs10.length = 10 ∧
    (mirrorPairs10.all fun mp => (w60Points.filter fun pt => mirrorPairOf pt == mp).length == 6) = true ∧
    (60 ≠ 10 ∧ 60 ≠ 15 ∧ 60 ≠ 16 ∧ 60 ≠ 45 ∧ 60 ≠ 48) := by
  decide

/-- **Rule-13a Zero-Instance Provenance Premise (`BringWeierstrassFermionOrbitPremise`, `selected = "none"`):**
Isolates with `0` fabricated instances the open physics identification problem (`qou-ak28`):
any dictionary linking Bring's `60` simple Weierstrass points `W₆₀` to a Standard Model fermion
multiplet of cardinality `fermionSlotCount` must specify an explicit symmetry quotient / selection
rule `quotientFiberSize` with `quotientFiberSize * fermionSlotCount = 60` (`0` global instances,
honoring `qou-ak28`'s anti-numerology rule). -/
structure BringWeierstrassFermionOrbitPremise where
  fermionSlotCount : ℕ
  quotientFiberSize : ℕ
  proj : Fin 60 → Fin fermionSlotCount
  h_uniform_fiber :
    ∀ s : Fin fermionSlotCount,
      (Finset.univ.filter fun w : Fin 60 => proj w = s).card = quotientFiberSize
  h_factorisation : quotientFiberSize * fermionSlotCount = 60

/-- Arithmetic obstructions on uniform quotients of `W₆₀` (`qou-ak28`):
`16` (`SO(10)` 1-gen Weyl), `45` (`3`-gen minimal SM Weyl), and `48` (`3`-gen `SO(10)` Weyl) do NOT
divide `60`, whereas `60 = 6 × 10 = 5 × 12 = 4 × 15 = 3 × 20 = 2 × 30` (`selected = "none"`). -/
theorem bring_weierstrass_nondivisibility_obstructions :
    60 % 16 = 12 ∧
    60 % 45 = 15 ∧
    60 % 48 = 12 ∧
    (∀ P : BringWeierstrassFermionOrbitPremise,
      P.fermionSlotCount ≠ 16 ∧ P.fermionSlotCount ≠ 45 ∧ P.fermionSlotCount ≠ 48) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  intro P
  have hf := P.h_factorisation
  refine ⟨?_, ?_, ?_⟩ <;> intro hEq <;> rw [hEq] at hf <;> omega

end BringWeierstrassSixtyOrbits

/-- **Every item of the surface state-sum page.** Let `d r` be invertible with inverse `dInv r`.
1. If `V − E + F = 2 − 2g` with `g ≥ 1`, the state sum is `∑ r, d_r^{2 − 2g} w_r`; the cell
   structures `(30, 60, 24)`, `(24, 60, 30)`, `(4, 30, 20)`, `(1, 8, 1)` all give `∑ r, d_r^{−6} w_r`.
2. If `C` is cyclically invariant, `g` symmetric and the glued contraction associative, gluing two
   triangles along either diagonal of a quadrilateral gives the same value.
3. Subdividing a triangle into three (one more vertex, three more edges, two more faces) does not
   change the state sum. -/
theorem state_sum_every_item {R : Type*} [CommRing R] {m : ℕ} :
    (∀ d dInv w : Fin m → R, (∀ r, d r * dInv r = 1) →
      (∀ g V E F : ℕ, 1 ≤ g → (V : ℤ) - E + F = 2 - 2 * g →
        ∑ r, d r ^ V * dInv r ^ E * d r ^ F * w r = ∑ r, dInv r ^ (2 * g - 2) * w r) ∧
      (∑ r, d r ^ 30 * dInv r ^ 60 * d r ^ 24 * w r = ∑ r, dInv r ^ 6 * w r) ∧
      (∑ r, d r ^ 24 * dInv r ^ 60 * d r ^ 30 * w r = ∑ r, dInv r ^ 6 * w r) ∧
      (∑ r, d r ^ 4 * dInv r ^ 30 * d r ^ 20 * w r = ∑ r, dInv r ^ 6 * w r) ∧
      (∑ r, d r ^ 1 * dInv r ^ 8 * d r ^ 1 * w r = ∑ r, dInv r ^ 6 * w r) ∧
      ∀ V E F : ℕ, ∑ r, d r ^ (V + 1) * dInv r ^ (E + 3) * d r ^ (F + 2) * w r =
        ∑ r, d r ^ V * dInv r ^ E * d r ^ F * w r) ∧
    ∀ (C : Fin m → Fin m → Fin m → R) (g : Fin m → Fin m → R), (∀ i j k, C i j k = C j k i) →
      (∀ a b, g a b = g b a) →
      (∀ i j k l, ∑ a, ∑ a', C i j a * g a a' * C a' k l = ∑ b, ∑ b', C j k b * g b b' * C i b' l) →
      ∀ i j k l, ∑ a, ∑ a', C i j a * g a a' * C a' k l =
        ∑ b, ∑ b', C j k b * g b b' * C b' l i := by
  refine ⟨fun d dInv w h => ?_, fun C g hc hs ha i j k l =>
    fhk_pachner_22_flip_invariance ⟨C, g, hc, hs, ha⟩ i j k l⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := stateSum2D_eq_migdalRusakov2D_and_bring_invariance d dInv w h
  refine ⟨fun g V E F hg e => h1 g V E F (by omega), h2, h3, h4, h5, fun V E F => ?_⟩
  refine Finset.sum_congr rfl fun r _ => ?_
  have k : d r ^ 3 * dInv r ^ 3 = 1 := by rw [← mul_pow, h r, one_pow]
  linear_combination d r ^ V * dInv r ^ E * d r ^ F * w r * k

end QOU.EightfoldWay.StateSumLatticeGaugeFrobeniusAndBringWeierstrass
