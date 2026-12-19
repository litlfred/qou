import QOU.Core.HeckeNormalFormBasis
import QOU.BraidsAndKnots.SeminormalGeneral
import HeckeTemperleyLieb.OcneanuWeight

/-!
# Wedderburn data of `H_{n+1}(q)` from the seminormal form

The stability check (`prop:stable-atom-decidable`) reads an element `T_w` of `H_{n+1}(q)`
through three pieces of data besides its normal form: the change of basis from the standard
basis `{T_v}` to coordinates on the primitive operators, the energies `E(λ, q)`
(`def:knot-operator-energy`) and the Frobenius Gram matrix `G(q)`. This file computes them
from Hoefsmit's seminormal form (`QOU.BraidKnot.SeminormalGeneral`).

**Coordinates.** For each shape `μ ⊢ n+1` and standard tableau `T` of shape `μ`, the seminormal
representation `ρ_μ` of `H_{n+1}(q)` (`seminormal`, built here from the proved relations
`gen_sq`, `gen_braid`, `gen_comm`) has a basis vector `v_T`. The coordinate `x_{μ,T}` of an
element `x` is the diagonal matrix entry `(ρ_μ x)_{T,T}`, the coefficient of the primitive
idempotent `E_T` in `E_T x E_T` (Ram 1997, §3). It is linear in `x`, so in the standard basis
it is `x_{μ,T} = Σ_v toPrim μ T v · (coefficient of T_v in x)` with
`toPrim μ T v = (ρ_μ T_v)_{T,T}`.

* `seminormal`, `seminormal_word`: the algebra map `H_{n+1}(q) → End(K^{SYT μ})`, and its value
  on a braid word, computed letter by letter (`genWord`).
* `redWord`, `ascends`: a computable word for each `v ∈ S_{n+1}` (descent-first), with a
  certificate checked by `decide` for `n + 1 = 3, 4` (`redWord_ok3`, `redWord_ok4`); then
  `ev_redWord`: the word is `T_v`, and `expand`: every `x` is `Σ_v x_v T_v`.
* `toPrim_spec`: for every braid word `l`, `Σ_v toPrim μ T v · nf(l)_v = (ρ_μ T_l)_{T,T}`, so
  the coordinates computed from the normal form are the seminormal diagonal entries.
* `energyQ`, `gramQ`: over `ℚ`, the energy `E(λ, q) = |d_q(λ) − 1| / [k]_q!` with
  `d_q(λ) = [k]_q! / ∏ [h(c)]_q` (balanced `q`-integers, `[m]_q = (q^m − q^{−m})/(q − q^{−1})`),
  and the Gram entry `tr_M(E_T E_{T'}) = δ_{TT'} · w_λ(q, z_D)`, the Ocneanu weight at the
  convention-D Markov parameter `z_D = q³/(q² + 1)` (`ocneanuQ_eq` identifies it with
  `QOU.SchurWeyl.ocneanuWeight`). The Gram matrix is diagonal because the `E_T` are orthogonal
  idempotents and `tr_M = Σ_λ w_λ χ_λ`.

The quantum dimension convention for `E(λ, q)` is the balanced one, matching the Hecke
normalisation `σ² = (q − q⁻¹)σ + 1` used throughout; it is the convention in which
`E((k)) = E((1^k)) = 0`, as `def:knot-operator-energy` states.

Refs: [hoefsmit1974], [ram1997], [jones1987], [wenzl1988].
-/

set_option autoImplicit false

namespace QOU.Core.HeckeWedderburnData

open QOU.Core.HeckeNormalForm QOU.Core.HeckeNormalFormBasis QOU.MassTheory.HeckeSectorRep
open QOU.BraidKnot.SeminormalGeneral (SYT SeminormalData gen gen_sq gen_braid gen_comm gen_add
  gen_smul vec)

/-! ## The seminormal representation of the presented algebra -/

section Rep

variable {K : Type*} [CommRing K] (D : SeminormalData K) (μ : YoungDiagram) (n : ℕ)

/-- Coefficient vectors on standard tableaux of shape `μ` with `n + 1` entries. -/
abbrev W := SYT μ (n + 1) → K

/-- Hoefsmit's operator for `σᵢ` (entries `i, i + 1`). -/
def genL (i : Fin n) : Module.End K (W (K := K) μ n) where
  toFun := gen μ D i.castSucc i.succ
  map_add' f g := gen_add D _ _ f g
  map_smul' c f := gen_smul D _ _ c f

theorem genL_apply (i : Fin n) (f : W (K := K) μ n) :
    genL D μ n i f = gen μ D i.castSucc i.succ f := rfl

/-- The seminormal representation `ρ_μ : H_{n+1}(q) → End(K^{SYT μ})`, `σᵢ ↦ genL i`. -/
def seminormal : Hn (n + 1) D.q D.qi →ₐ[K] Module.End K (W (K := K) μ n) :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (fun i => genL D μ n ⟨i.1, by have := i.2; omega⟩), by
    intro x y hxy
    cases hxy with
    | quad i =>
      simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
      apply LinearMap.ext; intro f
      simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
        Module.End.one_apply, genL_apply]
      exact gen_sq D (by simp) f
    | braid i j hj =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply]
      apply LinearMap.ext; intro f
      simp only [Module.End.mul_apply, genL_apply]
      have e1 : (⟨j.1, by have := j.2; omega⟩ : Fin n).castSucc =
          (⟨i.1, by have := i.2; omega⟩ : Fin n).succ := by
        ext; simpa using hj
      rw [e1]
      exact gen_braid D (by simp) (by simp [hj]) f
    | comm i k hik =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply]
      apply LinearMap.ext; intro f
      simp only [Module.End.mul_apply, genL_apply]
      exact gen_comm D (by simp) (by simp) (Or.inl (by simpa using hik)) f⟩

theorem seminormal_g (i : ℕ) (hi : i < n) :
    seminormal D μ n (g D.q D.qi n i) = genL D μ n ⟨i, hi⟩ := by
  simp [seminormal, g, Hn.gen, show i + 1 < n + 1 by omega]

/-- A braid word acting on `K^{SYT μ}`, letter by letter: the first letter acts last. -/
def genWord : List (Fin n) → W (K := K) μ n → W (K := K) μ n
  | [], f => f
  | i :: l, f => gen μ D i.castSucc i.succ (genWord l f)

theorem seminormal_word (l : List (Fin n)) (f : W (K := K) μ n) :
    seminormal D μ n (word D.q D.qi n l) f = genWord D μ n l f := by
  induction l generalizing f with
  | nil => simp [word, genWord]
  | cons i l ih =>
    simp only [word, List.map_cons, List.prod_cons, map_mul, Module.End.mul_apply] at ih ⊢
    rw [ih, seminormal_g D μ n i.val i.isLt]
    rfl

end Rep

/-! ## A computable word for every permutation -/

section Words

variable (n : ℕ)

/-- The permutation reached from `u` along the word `l` (right multiplication by `sᵢ`). -/
def endPerm : Equiv.Perm (Fin (n + 1)) → List (Fin n) → Equiv.Perm (Fin (n + 1))
  | u, [] => u
  | u, i :: l => endPerm (u * s i) l

/-- Every letter of `l`, read from `u`, is an ascent. -/
def ascends : Equiv.Perm (Fin (n + 1)) → List (Fin n) → Bool
  | _, [] => true
  | u, i :: l => !decide (desc i u) && ascends (u * s i) l

/-- A word for `v`: strip a right descent and recurse (`fuel` bounds the length). -/
def redWord : ℕ → Equiv.Perm (Fin (n + 1)) → List (Fin n)
  | 0, _ => []
  | fuel + 1, v =>
    match (List.finRange n).find? (fun i => decide (desc i v)) with
    | some i => redWord fuel (v * s i) ++ [i]
    | none => []

theorem act_e_of_ascends {K : Type*} [CommRing K] (h : K) :
    ∀ (l : List (Fin n)) (u : Equiv.Perm (Fin (n + 1))), ascends n u l = true →
      act h (e (K := K) n u) l = e n (endPerm n u l)
  | [], _, _ => rfl
  | i :: l, u, hu => by
    simp only [ascends, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not] at hu
    simp only [act, endPerm]
    rw [ms_e, if_neg hu.1, zero_smul, add_zero]
    exact act_e_of_ascends h l _ hu.2

/-- `redWord fuel` is a certified word for every permutation. -/
def RedWordOk (fuel : ℕ) : Prop :=
  ∀ v : Equiv.Perm (Fin (n + 1)),
    ascends n 1 (redWord n fuel v) = true ∧ endPerm n 1 (redWord n fuel v) = v

instance (fuel : ℕ) : Decidable (RedWordOk n fuel) := by unfold RedWordOk; infer_instance

theorem redWord_ok3 : RedWordOk 2 3 := by decide

theorem redWord_ok4 : RedWordOk 3 6 := by decide

end Words

/-! ## Every element is a combination of the `T_v` -/

section Expand

variable {K : Type*} [CommRing K] (q qi : K) (n fuel : ℕ) (hok : RedWordOk n fuel)
include hok

/-- `word (redWord v)` is the standard basis element `T_v`. -/
theorem ev_redWord (v : Equiv.Perm (Fin (n + 1))) :
    ev q qi n (word q qi n (redWord n fuel v)) = e n v := by
  rw [ev_word, nf, one_eq_e, act_e_of_ascends n _ _ _ (hok v).1, (hok v).2]

/-- Every element of `H_{n+1}(q)` is the combination of the `T_v` with its normal-form
    coordinates. -/
theorem expand (x : Hn (n + 1) q qi) :
    x = ∑ v, ev q qi n x v • word q qi n (redWord n fuel v) := by
  apply ev_injective q qi n
  rw [map_sum]
  simp only [map_smul, ev_redWord q qi n fuel hok]
  funext u
  simp [e, Finset.sum_apply]

end Expand

/-! ## The coordinates on the primitive operators -/

section Coord

variable {K : Type*} [CommRing K] (D : SeminormalData K) (μ : YoungDiagram) (n fuel : ℕ)

/-- `toPrim μ T v = (ρ_μ T_v)_{T,T}`, computed from the word `redWord v`. -/
def toPrim (T : SYT μ (n + 1)) (v : Equiv.Perm (Fin (n + 1))) : K :=
  genWord D μ n (redWord n fuel v) (vec K T) T

/-- **The coordinates from the normal form are the seminormal diagonal entries.** For every
    braid word `l`, `Σ_v toPrim μ T v · nf(l)_v = (ρ_μ T_l)_{T,T}`. -/
theorem toPrim_spec (hok : RedWordOk n fuel) (l : List (Fin n)) (T : SYT μ (n + 1)) :
    ∑ v, toPrim D μ n fuel T v * nf (D.q - D.qi) l v = genWord D μ n l (vec K T) T := by
  have hx := expand D.q D.qi n fuel hok (word D.q D.qi n l)
  rw [ev_word] at hx
  rw [← seminormal_word, hx, map_sum, LinearMap.sum_apply, Finset.sum_apply]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [map_smul, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, mul_comm, toPrim,
    seminormal_word]

end Coord

/-! ## Energies and the Gram matrix over `ℚ` -/

section Rat

/-- Balanced `q`-integer `[m]_q = q^{m−1} + q^{m−3} + ⋯ + q^{1−m}`. -/
def qintQ (q : ℚ) (m : ℕ) : ℚ := ∑ j ∈ Finset.range m, q ^ (m - 1 - 2 * j : ℤ)

/-- Balanced `q`-factorial. -/
def qfactQ (q : ℚ) : ℕ → ℚ
  | 0 => 1
  | m + 1 => qfactQ q m * qintQ q (m + 1)

/-- Quantum dimension by the `q`-hook formula, `d_q(λ) = [k]_q! / ∏_c [h(c)]_q`. -/
def qdimQ (q : ℚ) (lam : YoungDiagram) : ℚ :=
  qfactQ q lam.cells.card / ∏ c ∈ lam.cells, qintQ q (QOU.SchurWeyl.hookLength lam c)

/-- **Knot operator energy** `E(λ, q) = |d_q(λ)/[k]_q! − 1/[k]_q!|` (`def:knot-operator-energy`). -/
def energyQ (q : ℚ) (lam : YoungDiagram) : ℚ :=
  |qdimQ q lam - 1| / qfactQ q lam.cells.card

/-- The convention-D Markov parameter. -/
def zD (q : ℚ) : ℚ := q ^ 3 / (q ^ 2 + 1)

/-- The Ocneanu weight over `ℚ`, as a quotient (computable). -/
def ocneanuQ (q z : ℚ) (lam : YoungDiagram) : ℚ :=
  (∏ c ∈ lam.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z))
    / (∏ c ∈ lam.cells, (q ^ (2 * QOU.SchurWeyl.hookLength lam c) - 1))

theorem ocneanuQ_eq (q z : ℚ) (lam : YoungDiagram) :
    ocneanuQ q z lam = QOU.SchurWeyl.ocneanuWeight q z lam :=
  (QOU.SchurWeyl.ocneanuWeight_eq_div q z lam).symm

end Rat

/-! ## Concrete data: `H_3(q)` and `H_4(q)` at `q = 2` over `ℚ` -/

/-- The partitions of `3`. -/
def shapes3 : Fin 3 → YoungDiagram :=
  ![YoungDiagram.ofRowLens [3] (by decide), YoungDiagram.ofRowLens [2, 1] (by decide),
    YoungDiagram.ofRowLens [1, 1, 1] (by decide)]

/-- The partitions of `4`. -/
def shapes4 : Fin 5 → YoungDiagram :=
  ![YoungDiagram.ofRowLens [4] (by decide), YoungDiagram.ofRowLens [3, 1] (by decide),
    YoungDiagram.ofRowLens [2, 2] (by decide), YoungDiagram.ofRowLens [2, 1, 1] (by decide),
    YoungDiagram.ofRowLens [1, 1, 1, 1] (by decide)]

/-- Index set of the primitive operators of `H_3(q)`: a shape and a standard tableau. -/
abbrev Prim3 := Σ k : Fin 3, SYT (shapes3 k) 3

/-- Index set of the primitive operators of `H_4(q)`. -/
abbrev Prim4 := Σ k : Fin 5, SYT (shapes4 k) 4

open QOU.BraidKnot.SeminormalGeneral (ratData)

/-- Change of basis for `H_3(2)`. -/
def toPrim3 (l : Prim3) (v : Equiv.Perm (Fin 3)) : ℚ := toPrim ratData (shapes3 l.1) 2 3 l.2 v

/-- Change of basis for `H_4(2)`. -/
def toPrim4 (l : Prim4) (v : Equiv.Perm (Fin 4)) : ℚ := toPrim ratData (shapes4 l.1) 3 6 l.2 v

/-- Energies for `H_3(2)`. -/
def energy3 (l : Prim3) : ℚ := energyQ 2 (shapes3 l.1)

/-- Energies for `H_4(2)`. -/
def energy4 (l : Prim4) : ℚ := energyQ 2 (shapes4 l.1)

/-- Gram matrix for `H_3(2)`, convention D. -/
def gram3 (l m : Prim3) : ℚ := if l = m then ocneanuQ 2 (zD 2) (shapes3 l.1) else 0

/-- Gram matrix for `H_4(2)`, convention D. -/
def gram4 (l m : Prim4) : ℚ := if l = m then ocneanuQ 2 (zD 2) (shapes4 l.1) else 0

/-! Evaluated checks (`#guard` runs the computation; these are checks, not proofs). The
identity has coordinate `1` on every primitive operator; the trace of `1` is `Σ_λ f^λ w_λ = 1`;
at convention D the weight of the shape `(1,1,1)` vanishes; `E((3)) = E((1,1,1)) = 0`. -/

#guard decide (∀ l : Prim3, toPrim3 l 1 = 1)

#guard decide (∀ l : Prim4, toPrim4 l 1 = 1)

#guard ∑ l : Prim3, gram3 l l == 1

#guard ∑ l : Prim4, gram4 l l == 1

#guard ocneanuQ 2 (zD 2) (shapes3 2) == 0

#guard energyQ 2 (shapes3 0) == 0 && energyQ 2 (shapes3 2) == 0

-- The diagonal entries of `σ₀²` on `H_3(2)`: `q² = 4` on `(3)`, `q⁻² = 1/4` on `(1,1,1)`, and on
-- the two tableaux of `(2,1)` one of each (the eigenvalues of `σ₀` are `q` and `−q⁻¹`).
#guard (∑ l : Prim3, ∑ v, toPrim3 l v * nf (2 - 1/2 : ℚ) [(0 : Fin 2), 0] v) == 4 + 1/4 + 4 + 1/4

end QOU.Core.HeckeWedderburnData
