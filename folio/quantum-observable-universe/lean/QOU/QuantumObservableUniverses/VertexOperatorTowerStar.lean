import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Data.Matrix.Basis
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators

/-!
# The joining statement on the tower graph: the star formula at every level

This file proves the joining statement `conj:vertex-operator-tower-graph` at every level `n`,
conditional on one named hypothesis about the level-`n` algebra, and ties the edge weights to
the Markov trace.

Read `B` as the level-`n` algebra `H_n`, `A` as `H_{n+1}`, `ι : B → A` as the inclusion and
`E : A → B` as the conditional expectation (a `k`-linear `B`-bimodule map). Let `e = e_μ` be a
central idempotent of `B`, and let `f λ` be the central idempotents of `A` (orthogonal blocks
summing to `1`). A pivot `α` commutes with `ι e` and with every `f λ`, and acts on the
`λ`-isotypic part `ι e · f λ` of the restriction of `μ` by the scalar `Δ λ`; it has an inverse `p`.

## Results

* `expect_central_commutes`: `E (f λ)` commutes with the whole of `B` (a central element of the
  big algebra is sent to the centre of the small one).
* `blockCentreScalar_of_matrixUnits`: `BlockCentreScalar` holds for a central idempotent whose
  corner is spanned by a system of matrix units (the Wedderburn form of a split simple block).
* `blockCentreScalar_of_endBlock`: if the block is the image of `End_k(V_μ)` on the path module
  (a multiplicative linear map from matrices onto the corner), the matrix units exist, so
  `BlockCentreScalar` holds.
* `blockCentreScalar_of_wedderburn`: the same for every block of a `k`-algebra given with an
  algebra isomorphism onto a product of matrix algebras (the Wedderburn split).
* `edge_weight_exists` (under `BlockCentreScalar`): `E (ι e · f λ) = w λ • e` for a scalar `w λ`.
* `pivot_on_block`: a pivot `a + b J`, with `J` commuting with the small algebra and acting on
  the block by `κ`, commutes with the block and acts on it by `Δ = a + b κ`.
* `block_pivot_inverse`: on each block `ι e · f λ · p = Δ λ⁻¹ • ι e · f λ`.
* `star_formula`: `E (ι e · p) = (∑ λ, Δ λ⁻¹ · w λ) • e`, the traced inverse of the pivot on the
  `μ`-block is the Kron reduction of the star at `μ` with leaf pivots `Δ λ` and conductances `w λ`.
* `newStrand_pivot_inverse`, `newStrand_traced_inverse`, `newStrand_star_defect`: for the
  new-strand pivot `a + b σ_n`, which does not commute with the small algebra, the traced inverse
  is block-independent, and it differs from the star value by `N⁻¹ b ((q + q⁻¹) w₊ − (z + q⁻¹))`:
  the star formula holds on a block exactly when its edge weight is the level-one weight.
* `edge_weight_trace`: for traces with `τ_B ∘ E = τ_A`, `w λ · τ_B e = τ_A (ι e · f λ)`.
* `edge_weight_mul_markov`: with the Markov values `τ_B e = d · y_μ` and
  `τ_A (ι e · f λ) = d · y_λ` (multiplicity-free branching), `w λ · y_μ = y_λ`.

## The named hypothesis

`BlockCentreScalar B e`: every central element of `B`, cut down by `e`, is a scalar multiple of
`e`. For `e` the central idempotent of a simple block of a split semisimple algebra this is the
statement that the centre of a full matrix algebra over `k` is `k`; for the generic Hecke tower
it holds by Wenzl's and Goodman–de la Harpe–Jones' semisimplicity of `H_n` at generic `q`.
`blockCentreScalar_of_matrixUnits` derives it from a matrix-unit system on the block, so what
remains assumed is the existence of those matrix units; nothing below depends on a choice of `q`.

Over a commutative ring `k`; the only inverses are the hypotheses `Δ λ · Δinv λ = 1` and `α p = 1`.
-/

namespace QOU.QuantumObservableUniverses.VertexOperatorTowerStar

open scoped BigOperators

variable {k A B : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]

/-- **Named hypothesis (block centre is scalar).** Every central element of `B` cut down by `e`
is a scalar multiple of `e`. For a simple block of a split semisimple algebra this is Schur's
lemma for the centre of a matrix algebra. -/
def BlockCentreScalar (B : Type*) [Ring B] [Algebra k B] (e : B) : Prop :=
  ∀ z : B, (∀ x : B, x * z = z * x) → ∃ w : k, e * z = w • e

/-- Sandwiching by diagonal matrix units reads off one coefficient. -/
theorem matrixUnit_sandwich {n : Type*} [Fintype n] [DecidableEq n] (u : n → n → B)
    (hmul : ∀ i j l m, u i j * u l m = if j = l then u i m else 0)
    (c : n → n → k) (a b : n) :
    u a a * (∑ i, ∑ j, c i j • u i j) * u b b = c a b • u a b := by
  simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc, hmul]
  simp [Finset.sum_ite_eq, eq_comm, hmul]

/-- **Discharging `BlockCentreScalar` from a matrix-unit system.** If `e` is a central idempotent
whose corner `e B e` is spanned by matrix units `u i j` (`u i j · u l n = δ_{jl} u i n`,
`e = Σ u i i`), then every central element cut down by `e` is a scalar multiple of `e`. This is
the Wedderburn form of a split simple block; no field and no linear independence are used. -/
theorem blockCentreScalar_of_matrixUnits {n : Type*} [Fintype n] [DecidableEq n] (i0 : n) (u : n → n → B)
    (hmul : ∀ i j l r, u i j * u l r = if j = l then u i r else 0)
    (e : B) (he : e = ∑ i, u i i) (heid : e * e = e) (hecent : ∀ x : B, x * e = e * x)
    (hspan : ∀ y : B, ∃ c : n → n → k, e * y * e = ∑ i, ∑ j, c i j • u i j) :
    BlockCentreScalar (k := k) B e := by
  intro z hz
  obtain ⟨c, hc⟩ := hspan z
  have hX : e * z = ∑ i, ∑ j, c i j • u i j := by
    rw [← hc, mul_assoc, ← hz e, ← mul_assoc, heid]
  have hcomm : ∀ y : B, y * (e * z) = (e * z) * y := by
    intro y; rw [← mul_assoc, hecent, mul_assoc, hz, ← mul_assoc]
  have hdiag : ∀ b, (e * z) * u b b = c b b • u b b := by
    intro b
    have h1 : u b b * u b b = u b b := by rw [hmul]; simp
    calc (e * z) * u b b = (e * z) * (u b b * u b b) := by rw [h1]
      _ = u b b * (e * z) * u b b := by rw [← mul_assoc, hcomm]
      _ = c b b • u b b := by rw [hX, matrixUnit_sandwich u hmul]
  have hconst : ∀ b, c b b • u b b = c i0 i0 • u b b := by
    intro b
    have h2 : c b b • u b i0 = c i0 i0 • u b i0 := by
      calc c b b • u b i0 = u b b * (e * z) * u b i0 := by
            rw [hX]; simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc,
              hmul]; simp [Finset.sum_ite_eq, eq_comm, hmul]
        _ = u b i0 * (e * z) * u i0 i0 := by
            have hbb : u b b * u b i0 = u b i0 := by rw [hmul]; simp
            have hb0 : u b i0 * u i0 i0 = u b i0 := by rw [hmul]; simp
            rw [hcomm (u b b), hcomm (u b i0)]; simp only [mul_assoc, hbb, hb0]
        _ = c i0 i0 • u b i0 := by
            rw [hX]; simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc,
              hmul]; simp [eq_comm, hmul]
    have h3 := congrArg (· * u i0 b) h2
    simp only [smul_mul_assoc, hmul] at h3
    exact h3
  refine ⟨c i0 i0, ?_⟩
  calc e * z = (e * z) * e := by rw [← hcomm e, ← mul_assoc, heid]
    _ = ∑ b, (e * z) * u b b := by rw [he, Finset.mul_sum]
    _ = ∑ b, c i0 i0 • u b b := by
        refine Finset.sum_congr rfl fun b _ => ?_; rw [hdiag, hconst]
    _ = c i0 i0 • e := by rw [he, Finset.smul_sum]

/-- **The block is `End(V_μ)`: matrix units come for free.** Suppose the `μ`-block is the image
of the endomorphism algebra of the path module `V_μ = k^n`, written as matrices (`Matrix.toLin'`
identifies `Matrix (Fin d) (Fin d) k` with `End_k(k^d)`): a `k`-linear, multiplicative map `φ`
with `φ 1 = e` whose image is the corner `e B e`. Then `BlockCentreScalar` holds: the matrix units
are the images of the elementary endomorphisms `E_ij`. -/
theorem blockCentreScalar_of_endBlock {n : Type*} [Fintype n] [DecidableEq n] (i0 : n)
    (φ : Matrix (n) (n) k →ₗ[k] B) (hφmul : ∀ M N, φ (M * N) = φ M * φ N)
    (e : B) (he1 : φ 1 = e) (heid : e * e = e) (hecent : ∀ x : B, x * e = e * x)
    (hsurj : ∀ y : B, ∃ M, e * y * e = φ M) : BlockCentreScalar (k := k) B e := by
  have hsingle : ∀ (i j : n) (c : k), φ (Matrix.single i j c) =
      c • φ (Matrix.single i j 1) := by
    intro i j c
    rw [← map_smul, Matrix.smul_single, smul_eq_mul, mul_one]
  have hexp : ∀ M : Matrix (n) (n) k,
      φ M = ∑ i, ∑ j, M i j • φ (Matrix.single i j 1) := by
    intro M
    conv_lhs => rw [Matrix.matrix_eq_sum_single M]
    simp only [map_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => hsingle i j _
  refine blockCentreScalar_of_matrixUnits i0 (fun i j => φ (Matrix.single i j 1)) ?_ e ?_ heid
    hecent ?_
  · intro i j l r
    rw [← hφmul]
    by_cases hjl : j = l
    · subst hjl; rw [Matrix.single_mul_single_same, mul_one, if_pos rfl]
    · rw [Matrix.single_mul_single_of_ne (h := hjl), map_zero, if_neg hjl]
  · rw [← he1, hexp]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hji; simp [Matrix.one_apply_ne' hji]
    · simp
  · intro y
    obtain ⟨M, hM⟩ := hsurj y
    exact ⟨M, by rw [hM, hexp]⟩

/-- **Every block of a split semisimple algebra has a scalar centre.** If `B ≅ ∏_λ End_k(k^(N λ))`
as `k`-algebras (the Wedderburn split, given as an algebra isomorphism `ψ` onto a product of matrix
algebras), then the central idempotent `e_λ = ψ⁻¹(single λ 1)` of each block satisfies
`BlockCentreScalar`. -/
theorem blockCentreScalar_of_wedderburn {Λ : Type*} [DecidableEq Λ] (N : Λ → Type*) [∀ l, Fintype (N l)] [∀ l, DecidableEq (N l)]
    (i0 : ∀ l, N l)
    (ψ : B ≃ₐ[k] ((l : Λ) → Matrix (N l) (N l) k)) (l : Λ) :
    BlockCentreScalar (k := k) B (ψ.symm (Pi.single l 1)) := by
  set P : (l : Λ) → Matrix (N l) (N l) k := Pi.single l 1 with hP
  have hPc : ∀ x : (l : Λ) → Matrix (N l) (N l) k, x * P = P * x := by
    intro x; funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]
  have hPP : P * P = P := by
    funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]
  refine blockCentreScalar_of_endBlock (i0 l)
    (ψ.symm.toLinearMap ∘ₗ LinearMap.single k (fun l => Matrix (N l) (N l) k) l)
    ?_ _ ?_ ?_ ?_ ?_
  · intro M N
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_single,
      AlgEquiv.toLinearMap_apply, ← map_mul, Pi.single_mul]
  · simp [hP]
  · rw [← map_mul, hPP]
  · intro x
    rw [← ψ.symm_apply_apply x, ← map_mul, ← map_mul, hPc]
  · intro y
    refine ⟨ψ y l, ?_⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_single,
      AlgEquiv.toLinearMap_apply]
    rw [← ψ.symm_apply_apply y, ← map_mul, ← map_mul, ψ.symm_apply_apply y]
    congr 1
    funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]

variable (ι : B →ₐ[k] A) (E : A →ₗ[k] B)

/-- A central element of the big algebra has central expectation. -/
theorem expect_central_commutes
    (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (c : A) (hc : ∀ a : A, a * c = c * a) (x : B) : x * E c = E c * x := by
  have h1 := hbim x 1 c
  have h2 := hbim 1 x c
  have hι : ι 1 = 1 := map_one ι
  rw [hι, mul_one, mul_one] at h1
  rw [hι, one_mul, one_mul] at h2
  rw [← h1, ← h2, hc]

/-- **Edge weights exist.** Under `BlockCentreScalar`, `E (ι e · c) = w • e` for every central
`c` of the big algebra. -/
theorem edge_weight_exists (e : B)
    (hscalar : BlockCentreScalar (k := k) B e)
    (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (c : A) (hc : ∀ a : A, a * c = c * a) : ∃ w : k, E (ι e * c) = w • e := by
  obtain ⟨w, hw⟩ := hscalar (E c) (expect_central_commutes ι E hbim c hc)
  refine ⟨w, ?_⟩
  have := hbim e 1 c
  simp only [map_one, mul_one] at this
  rw [this, hw]

/-- **The pivot inverse on one block.** If `α` commutes with `u` and acts on it by the unit `Δ`,
and `α p = 1`, then `u p = Δ⁻¹ • u`. -/
theorem block_pivot_inverse (α p u : A) (Δ Δinv : k) (hΔ : Δ * Δinv = 1)
    (hαp : α * p = 1) (hcomm : u * α = α * u) (heig : α * u = Δ • u) :
    u * p = Δinv • u := by
  have h : u = Δ • (u * p) := by
    calc u = u * (α * p) := by rw [hαp, mul_one]
      _ = (α * u) * p := by rw [← mul_assoc, hcomm]
      _ = Δ • (u * p) := by rw [heig, smul_mul_assoc]
  calc u * p = (Δinv * Δ) • (u * p) := by rw [mul_comm Δinv, hΔ, one_smul]
    _ = Δinv • u := by rw [mul_smul, ← h]

/-- **The pivot `a + b J` commutes with each block and acts on it by `a + b κ`.** If `J` commutes
with the image of `B`, `c` is central in `A`, and `J (ι e · c) = κ • ι e · c`, then
`α = a • 1 + b • J` commutes with `ι e · c` and acts on it by `Δ = a + b κ`. -/
theorem pivot_on_block (J c : A) (e : B) (a b κ : k) (hJ : ∀ x : B, J * ι x = ι x * J)
    (hc : ∀ y : A, y * c = c * y) (hκ : J * (ι e * c) = κ • (ι e * c)) :
    (ι e * c) * (a • (1 : A) + b • J) = (a • (1 : A) + b • J) * (ι e * c) ∧
      (a • (1 : A) + b • J) * (ι e * c) = (a + b * κ) • (ι e * c) := by
  have hcomm : (ι e * c) * J = J * (ι e * c) := by
    rw [mul_assoc, ← hc J, ← mul_assoc, ← hJ e, mul_assoc]
  constructor
  · rw [mul_add, add_mul, mul_smul_comm, mul_smul_comm, smul_mul_assoc, smul_mul_assoc, hcomm,
      mul_one, one_mul]
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hκ, smul_smul, add_smul]

/-- **The new-strand pivot `a + b σ` has an explicit inverse.** With the Hecke relation
`σ² = h σ + 1` and `N = a² + a b h − b²` a unit, `(a + b σ)⁻¹ = N⁻¹ ((a + b h) − b σ)`. -/
theorem newStrand_pivot_inverse (σ : A) (h a b Ninv : k) (hσ : σ * σ = h • σ + 1)
    (hN : (a ^ 2 + a * b * h - b ^ 2) * Ninv = 1) :
    (a • (1 : A) + b • σ) * (Ninv • ((a + b * h) • (1 : A) - b • σ)) = 1 := by
  have key : (a • (1 : A) + b • σ) * ((a + b * h) • (1 : A) - b • σ) =
      (a ^ 2 + a * b * h - b ^ 2) • (1 : A) := by
    simp only [add_mul, mul_sub, smul_mul_smul_comm, one_mul, mul_one, hσ, smul_add, smul_smul]
    simp only [sub_smul, add_smul]
    module
  rw [mul_smul_comm, key, smul_smul, mul_comm, hN, one_smul]

/-- **The traced inverse of a new-strand pivot is block-independent.** If `E (ι x) = x` and
`E (ι x · σ) = z • x` (the Markov property of the new strand), then
`E (ι x · (a + b σ)⁻¹) = N⁻¹ (a + b h − b z) • x` for every `x` of the small algebra. -/
theorem newStrand_traced_inverse (ι : B →ₐ[k] A) (E : A →ₗ[k] B) (σ : A) (h a b z Ninv : k)
    (hret : ∀ x, E (ι x) = x) (hmk : ∀ x, E (ι x * σ) = z • x) (x : B) :
    E (ι x * (Ninv • ((a + b * h) • (1 : A) - b • σ))) = (Ninv * (a + b * h - b * z)) • x := by
  rw [mul_smul_comm, map_smul, mul_sub, mul_smul_comm, mul_smul_comm, mul_one, map_sub, map_smul,
    map_smul, hret, hmk, smul_smul, ← sub_smul, smul_smul]

/-- **The star formula for a new-strand pivot holds exactly when the edge weight is the level-one
weight.** Leaf pivots `Δ₊ = a + b q`, `Δ₋ = a − b q⁻¹` (the eigenvalues `q`, `−q⁻¹` of `σ`),
`N = Δ₊ Δ₋`, edge weights `w₊ + w₋ = 1`: the block-independent traced inverse
`N⁻¹ (a + b h − b z)` (with `h = q − q⁻¹`) minus the star value `w₊ Δ₊⁻¹ + w₋ Δ₋⁻¹` is
`N⁻¹ b ((q + q⁻¹) w₊ − (z + q⁻¹))`. So the defect vanishes (for `b`, `N` regular) iff
`(q + q⁻¹) w₊ = z + q⁻¹`, the level-one edge weight of `bratteli_edge_weights`. -/
theorem newStrand_star_defect (q qi a b z wp wm Ninv : k) (hw : wp + wm = 1) :
    Ninv * (a + b * (q - qi) - b * z) - (wp * ((a - b * qi) * Ninv) + wm * ((a + b * q) * Ninv)) =
      Ninv * b * ((q + qi) * wp - (z + qi)) := by
  have hm : wm = 1 - wp := by linear_combination hw
  subst hm
  ring

/-- **The star formula (joining statement at level `n`).** Blocks `f λ` summing to `1`, a pivot
`α` with inverse `p` commuting with each `ι e · f λ` and acting on it by the unit `Δ λ`, and edge
weights `E (ι e · f λ) = w λ • e` give
`E (ι e · p) = (∑ λ, Δinv λ · w λ) • e`. -/
theorem star_formula {Λ : Type*} (S : Finset Λ) (f : Λ → A) (hsum : ∑ l ∈ S, f l = 1)
    (e : B) (α p : A) (Δ Δinv w : Λ → k) (hΔ : ∀ l ∈ S, Δ l * Δinv l = 1) (hαp : α * p = 1)
    (hcomm : ∀ l ∈ S, (ι e * f l) * α = α * (ι e * f l))
    (heig : ∀ l ∈ S, α * (ι e * f l) = Δ l • (ι e * f l))
    (hw : ∀ l ∈ S, E (ι e * f l) = w l • e) :
    E (ι e * p) = (∑ l ∈ S, Δinv l * w l) • e := by
  have hsplit : ι e * p = ∑ l ∈ S, Δinv l • (ι e * f l) := by
    calc ι e * p = ι e * (∑ l ∈ S, f l) * p := by rw [hsum, mul_one]
      _ = ∑ l ∈ S, (ι e * f l) * p := by rw [Finset.mul_sum, Finset.sum_mul]
      _ = ∑ l ∈ S, Δinv l • (ι e * f l) := by
        refine Finset.sum_congr rfl fun l hl => ?_
        exact block_pivot_inverse _ p _ (Δ l) (Δinv l) (hΔ l hl) hαp (hcomm l hl) (heig l hl)
  rw [hsplit, map_sum, Finset.sum_smul]
  refine Finset.sum_congr rfl fun l hl => ?_
  rw [map_smul, hw l hl, smul_smul]

/-- **Edge weights from the trace.** If `τB ∘ E = τA` and `E (ι e · c) = w • e`, then
`w · τB e = τA (ι e · c)`. -/
theorem edge_weight_trace (τA : A →ₗ[k] k) (τB : B →ₗ[k] k) (hτ : ∀ a, τB (E a) = τA a)
    (e : B) (c : A) (w : k) (hw : E (ι e * c) = w • e) : w * τB e = τA (ι e * c) := by
  rw [← hτ, hw, map_smul, smul_eq_mul]

/-- **Edge weights are Markov-weight ratios.** With the Markov values `τB e = d · ym` and
`τA (ι e · c) = d · yl` (the block of `μ` meets the block of `λ` once) and `d` not a zero
divisor, the edge weight satisfies `w · ym = yl`: it is the ratio `yl / ym` whenever `ym` is a
unit. No division is taken. -/
theorem edge_weight_mul_markov (τA : A →ₗ[k] k) (τB : B →ₗ[k] k) (hτ : ∀ a, τB (E a) = τA a)
    (e : B) (c : A) (w d ym yl : k) (hd : ∀ x : k, d * x = 0 → x = 0)
    (he : τB e = d * ym) (hc : τA (ι e * c) = d * yl) (hw : E (ι e * c) = w • e) :
    w * ym = yl := by
  have h := edge_weight_trace ι E τA τB hτ e c w hw
  rw [he, hc] at h
  exact sub_eq_zero.mp (hd _ (by linear_combination h))

end QOU.QuantumObservableUniverses.VertexOperatorTowerStar
