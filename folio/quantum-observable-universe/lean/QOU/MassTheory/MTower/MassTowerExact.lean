import QOU.BringsSurface.AtomWordCutTrace
import Mathlib.GroupTheory.Perm.Sign

/-!
# M_tower fronts F2 / F2b / F2c / F2d — the exact statements, proved

Probe-side Lean (epic `qou-mtwr`, PR #10489); owner 2026-11-30: "prove all assertions you can".
It builds on the corpus cut laws `QOU.Brings.AtomWordCut.chain_tr` (a word cut at increasing
levels has trace the product of its piece traces) and `letter_sq_trace` (τ(L²) for a bond letter).

* `bond_ratio` — the bond piece's R is a single-letter ratio:
  `τ(L L) / τ(L)² = (a² + 2abz + b²(1 + hz)) / (a + bz)²` (F2b/F2c: `R_bond = τ(l²)/τ(l)²`).
* `colour_one_connected_sum` — at colour 1 the framed value `d^n · θ · τ` of a word cut into
  pieces is the product of the piece values divided by `d^c` (`d` a unit; `Ring.inverse`), `c` = number of cuts
  (`d = [2]`; F6b's `J_k(nucleus) = ∏ J_k(pieces)/[k+1]^cuts` at `k = 1`).
* `ursell_pair_coefficient_one` — the pair-truncated Möbius (Ursell) expansion of any set
  function on a pair carries the pair term with coefficient `1` (F2b: the derived coefficient).
* `piecewise_binding_is_bond_sum` — if the atom's mass is a sum over pieces whose first piece is
  the first nucleon and whose other pieces are the bond-fused nucleons, the binding against
  separate nucleon towers is a sum over bonds (F2c P4).
* `vertex_word_even`, `vertex_word_ne_swap` — every γγ vertex word `∏ σ_s σ_{s+1}⁻¹` induces an
  even permutation of the strands, so none induces a transposition (F2d: the A₃ root bonds
  `e_i − e_j`, i.e. transpositions, are not γγ words).

Numeric only, with reasons: see the file's last section.
-/

namespace QOU.MTower.F2Exact

open QOU.Brings.AtomWordCut Finset

/-! ## Bond ratio -/

section Bond

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : QOU.MathlibExt.OcneanuTrace.MarkovTrace R A)

/-- `τ(a + b g) = a + b z`. -/
theorem letter_trace (n : ℕ) (a b : R) :
    T.tr (a • (1 : A) + b • T.g n) = a + b * T.z := by
  rw [map_add, map_smul, map_smul, T.tr_one, T.tr_gen, smul_eq_mul, smul_eq_mul, mul_one]

/-- **The bond ratio** `R_bond = τ(L²)/τ(L)²` in closed form. -/
theorem bond_ratio (n : ℕ) (h a b : R) (hq : T.g n * T.g n = h • T.g n + 1) :
    T.tr ((a • (1 : A) + b • T.g n) * (a • (1 : A) + b • T.g n)) *
        Ring.inverse (T.tr (a • (1 : A) + b • T.g n) ^ 2) =
      (a ^ 2 + 2 * a * b * T.z + b ^ 2 * (1 + h * T.z)) * Ring.inverse ((a + b * T.z) ^ 2) := by
  rw [letter_sq_trace T n h a b hq, letter_trace T n a b]

end Bond

/-! ## Colour-one connected sum -/

/-- **Colour-one connected sum.** If the trace of a word is the product of its piece traces, the
framing factors multiply, and the strand counts satisfy `n + c = Σ nᵢ` (`c` cuts, one shared
strand each), then the framed value `dⁿ θ τ` equals `∏ (d^{nᵢ} θᵢ τᵢ) / d^c`. -/
theorem colour_one_connected_sum {K : Type*} [CommRing K] {ι : Type*} (s : Finset ι)
    (d : K) (hd : IsUnit d) (n c : ℕ) (ni : ι → ℕ) (θ τ : K) (θi τi : ι → K)
    (hτ : τ = ∏ i ∈ s, τi i) (hθ : θ = ∏ i ∈ s, θi i) (hn : n + c = ∑ i ∈ s, ni i) :
    d ^ n * θ * τ = (∏ i ∈ s, (d ^ ni i * θi i * τi i)) * Ring.inverse (d ^ c) := by
  have e : d ^ c * Ring.inverse (d ^ c) = 1 := Ring.mul_inverse_cancel _ (hd.pow c)
  rw [prod_mul_distrib, prod_mul_distrib, prod_pow_eq_pow_sum, ← hn, ← hθ, ← hτ, pow_add]
  linear_combination -(d ^ n * θ * τ) * e

/-! ## Pair Ursell coefficient -/

/-- **The pair Ursell (Möbius) term enters with coefficient one.** For any set function `G`,
`G {i,j} = G ∅ + (G{i} − G∅) + (G{j} − G∅) + u_ij` with `u_ij = G{i,j} − G{i} − G{j} + G∅`. -/
theorem ursell_pair_coefficient_one {K : Type*} [CommRing K] {ι : Type*} [DecidableEq ι]
    (G : Finset ι → K) (i j : ι) :
    G {i, j} = G ∅ + (G {i} - G ∅) + (G {j} - G ∅)
      + 1 * (G {i, j} - G {i} - G {j} + G ∅) := by
  ring

/-- With `g = f − f(1)` (`G ∅ = g(1) = 0`) and slot values `Vᵢ`, the pair term is
`g(τ(x_ij)) − g(Vᵢ) − g(Vⱼ)`; it vanishes on an identity slot (`Vⱼ = 1`, `τ(x_ij) = Vᵢ`). -/
theorem ursell_identity_slot {K : Type*} [CommRing K] (g : K → K) (hg : g 1 = 0) (Vi : K) :
    g (Vi * 1) - g Vi - g 1 = 0 := by
  rw [mul_one, hg]; ring

/-! ## Piece-by-piece binding is a sum over bonds -/

/-- **Bond additivity.** Atom mass `S₀ + Σ_{j<m} F j` (first nucleon, then `m` bond-fused pieces),
free mass `S₀ + Σ_{j<m} N j` (separate nucleon towers): the binding is `Σ_j (N j − F j)`. -/
theorem piecewise_binding_is_bond_sum {K : Type*} [CommRing K] (S0 : K) (N F : ℕ → K) (m : ℕ) :
    (S0 + ∑ j ∈ range m, N j) - (S0 + ∑ j ∈ range m, F j) = ∑ j ∈ range m, (N j - F j) := by
  rw [sum_sub_distrib]; ring

/-! ## γγ vertex words are even permutations -/

section Parity

variable {α : Type*} [DecidableEq α] [Fintype α]

/-- One vertex `σ_s σ_{s+1}⁻¹` acts on strands as `swap a b * swap b c`: even. -/
theorem vertex_sign {a b c : α} (hab : a ≠ b) (hbc : b ≠ c) :
    Equiv.Perm.sign (Equiv.swap a b * Equiv.swap b c) = 1 := by
  rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hab, Equiv.Perm.sign_swap hbc]; decide

/-- **Every γγ vertex word induces an even permutation.** -/
theorem vertex_word_even (l : List (α × α × α)) (hl : ∀ t ∈ l, t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2) :
    Equiv.Perm.sign (l.map fun t => Equiv.swap t.1 t.2.1 * Equiv.swap t.2.1 t.2.2).prod = 1 := by
  induction l with
  | nil => simp
  | cons t l ih =>
    simp only [List.map_cons, List.prod_cons, Equiv.Perm.sign_mul]
    rw [Equiv.Perm.sign_swap (hl t (by simp)).1, Equiv.Perm.sign_swap (hl t (by simp)).2,
      ih (fun u hu => hl u (by simp [hu]))]
    decide

/-- **No γγ vertex word induces a transposition** (an A₃ root `e_i − e_j` acts as `swap i j`). -/
theorem vertex_word_ne_swap (l : List (α × α × α)) (hl : ∀ t ∈ l, t.1 ≠ t.2.1 ∧ t.2.1 ≠ t.2.2)
    {i j : α} (hij : i ≠ j) :
    (l.map fun t => Equiv.swap t.1 t.2.1 * Equiv.swap t.2.1 t.2.2).prod ≠ Equiv.swap i j := by
  intro he
  have h1 := vertex_word_even l hl
  rw [he, Equiv.Perm.sign_swap hij] at h1
  exact absurd h1 (by decide)

end Parity

/-! ## Numeric only, and why

* `β_k(V(s)³) ≈ [k+1]` and the Borromean non-factorisation ratio (0.498, 0.344, 0.331): colour
  `k ≥ 2` needs the Jones–Wenzl colour-`k` representation of `H_4`, and no concrete `H_4` Markov
  trace instance exists in the Lean tree (only `n ≤ 3`: `HeckeMarkov3`). Colour 1 on `H_4` would
  need the Ocneanu weights of `H_4`, also absent.
* The colour-tower binding columns (`f = −Li₂^q(−·)`): `f` is a q-series with no closed form;
  the corpus Lean dilogarithm (`QCalculus/BraidKnot/QuantumDilogarithm.lean`) has the product
  identity but no evaluation, so binding values stay numeric.
* Non-extensivity of `Σ f(1/r)` on a split union: a statement about values of `f`, as above.
* The def framing check (def value = link-chart `J₁` to 7e-71): an equality of `mpmath` numbers
  for two specific words; the general statement is `def:mass-identity`'s own definition.
-/

end QOU.MTower.F2Exact
