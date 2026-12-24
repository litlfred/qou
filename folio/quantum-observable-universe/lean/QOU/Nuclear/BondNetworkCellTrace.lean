import QOU.Nuclear.BondNetworkFeedbackBound
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.Polynomial.Expand

/-!
# The classical saturated bond network with a general central cell

Each nucleon is three two-state strands. At `q = 1` a central cell acts by `α` on spin 3/2 and by `β`
on spin 1/2. Up to the factor `(α + β)/6` it is `t P + 3 (1 - t)`, where `P = Σ_{π ∈ S₃} π` is six
times the symmetriser and `t = (α - β)/(α + β)`. A bond is the cup–cap `e = u uᵀ`, `u = |01⟩ - |10⟩`,
on one strand of each of two nucleons, and each strand carries at most one bond.

Over every commutative ring and for every `t`, the trace `Z` of the bonded network satisfies
`2^A · Z = 2^(E+F) · N`, where `N` is the point sum of `BondNetworkFeedbackBound` with the weights
`1 - t⟨x, y⟩`, `E` counts bonds and `F` the free strands.

The proof writes the cell as a sum of six product operators `1 + s Ω·σ` with `s² = t`. This needs a
square root of `t` and `i`, so it is done over `ℤ[i][s]`; both sides are polynomials in `t = s²` with
integer coefficients, so the identity descends to `ℤ[t]` and from there to every ring.
-/

namespace QOU.Nuclear.BondNetwork

open Finset

/-- Kronecker delta on the two states of a strand. -/
def kd (i j : Fin 2) : ℤ := if i = j then 1 else 0

/-- The singlet vector `|01⟩ - |10⟩`. -/
def sing (i j : Fin 2) : ℤ := if i = j then 0 else if i = 0 then 1 else -1

/-- A permutation of the three strands, as an operator on their states. -/
def permOp (π : Equiv.Perm (Fin 3)) (s t : Fin 3 → Fin 2) : ℤ := ∏ k, kd (s (π k)) (t k)

/-- The nucleon cell: the sum of all six permutations. -/
def cell (s t : Fin 3 → Fin 2) : ℤ := ∑ π : Equiv.Perm (Fin 3), permOp π s t

set_option maxRecDepth 100000 in
/-- Averaged over conjugation, every odd permutation of the strands acts as the cell. -/
theorem cell_of_odd (π : Equiv.Perm (Fin 3)) (hπ : Equiv.Perm.sign π = -1)
    (s t : Fin 3 → Fin 2) :
    ∑ g : Equiv.Perm (Fin 3), permOp (g * π * g⁻¹) s t = cell s t := by
  revert π s t; decide

/-- The central cell with parameter `t`: it acts by `3 (1 + t)` on spin 3/2, `3 (1 - t)` on spin 1/2. -/
def cellT {R : Type*} [CommRing R] (t : R) (x y : Fin 3 → Fin 2) : R :=
  t * (cell x y : R) + 3 * (1 - t) * (permOp 1 x y : R)

/-- Every central cell `α p₃ + β (1 - p₃)`, times six, is a multiple of some `cellT`: with
`α + β = 6 c` and `α - β = 6 c t` it is `c · cellT t`. -/
theorem central_eq_cellT {R : Type*} [CommRing R] {α β c t : R} (h1 : α + β = 6 * c)
    (h2 : α - β = 6 * c * t) (x y : Fin 3 → Fin 2) :
    α * (cell x y : R) + β * (6 * (permOp 1 x y : R) - (cell x y : R)) = 6 * c * cellT t x y := by
  unfold cellT
  linear_combination (cell x y : R) * h2 + 3 * (permOp 1 x y : R) * (h1 - h2)

/-- `Ω·σ` for the octahedron point `Ω`, over the Gaussian integers. -/
def pauli (x : Oct) (i j : Fin 2) : GaussianInt :=
  let e : ℤ := if x.2 then 1 else -1
  match x.1 with
  | 0 => if i = j then 0 else ⟨e, 0⟩
  | 1 => if i = j then 0 else if i = 0 then ⟨0, -e⟩ else ⟨0, e⟩
  | 2 => if i = j then (if i = 0 then ⟨e, 0⟩ else ⟨-e, 0⟩) else 0

section Local

variable {K : Type*} [CommRing K] (c : GaussianInt →+* K) (s : K)

/-- `1 + s Ω·σ`. -/
def proj (x : Oct) (i j : Fin 2) : K := (kd i j : K) + s * c (pauli x i j)

lemma pauli_one : ∀ a b : Fin 2, ∑ x : Oct, pauli x a b = 0 := by decide

lemma pauli_two : ∀ a0 a1 a2 b0 b1 b2 : Fin 2,
    (kd a0 b0 : GaussianInt) * ∑ x : Oct, pauli x a1 b1 * pauli x a2 b2
      + (kd a1 b1 : GaussianInt) * ∑ x : Oct, pauli x a0 b0 * pauli x a2 b2
      + (kd a2 b2 : GaussianInt) * ∑ x : Oct, pauli x a0 b0 * pauli x a1 b1
      = ((2 * (cell ![a0, a1, a2] ![b0, b1, b2] - 3 * permOp 1 ![a0, a1, a2] ![b0, b1, b2]) : ℤ) :
        GaussianInt) := by
  decide

lemma pauli_three : ∀ a0 a1 a2 b0 b1 b2 : Fin 2,
    ∑ x : Oct, pauli x a0 b0 * (pauli x a1 b1 * pauli x a2 b2) = 0 := by decide

/-- The cell is the sum of the product operators over the six points. -/
lemma proj_cell {t : K} (ht : s ^ 2 = t) (x y : Fin 3 → Fin 2) :
    ∑ o : Oct, ∏ k, proj c s o (x k) (y k) = 2 * cellT t x y := by
  have hx : ![x 0, x 1, x 2] = x := by ext i; fin_cases i <;> rfl
  have hy : ![y 0, y 1, y 2] = y := by ext i; fin_cases i <;> rfl
  have h1 : ∀ a b, ∑ o : Oct, c (pauli o a b) = 0 := fun a b => by
    rw [← map_sum, pauli_one, map_zero]
  have h2 := congrArg c (pauli_two (x 0) (x 1) (x 2) (y 0) (y 1) (y 2))
  have h3 := congrArg c (pauli_three (x 0) (x 1) (x 2) (y 0) (y 1) (y 2))
  rw [hx, hy] at h2
  simp only [map_add, map_mul, map_sum, map_intCast, map_zero] at h2 h3
  have hp : (permOp 1 x y : K) = kd (x 0) (y 0) * kd (x 1) (y 1) * kd (x 2) (y 2) := by
    simp [permOp, Fin.prod_univ_three]
  have e : ∀ o : Oct, ∏ k, proj c s o (x k) (y k)
      = kd (x 0) (y 0) * kd (x 1) (y 1) * kd (x 2) (y 2)
        + s * (kd (x 1) (y 1) * kd (x 2) (y 2) * c (pauli o (x 0) (y 0))
          + kd (x 0) (y 0) * kd (x 2) (y 2) * c (pauli o (x 1) (y 1))
          + kd (x 0) (y 0) * kd (x 1) (y 1) * c (pauli o (x 2) (y 2)))
        + s ^ 2 * (kd (x 0) (y 0) * (c (pauli o (x 1) (y 1)) * c (pauli o (x 2) (y 2)))
          + kd (x 1) (y 1) * (c (pauli o (x 0) (y 0)) * c (pauli o (x 2) (y 2)))
          + kd (x 2) (y 2) * (c (pauli o (x 0) (y 0)) * c (pauli o (x 1) (y 1))))
        + s ^ 3 * (c (pauli o (x 0) (y 0)) * (c (pauli o (x 1) (y 1)) * c (pauli o (x 2) (y 2)))) := by
    intro o; simp only [Fin.prod_univ_three, proj]; ring
  simp only [e, Finset.sum_add_distrib, ← Finset.mul_sum, h1, h2, h3, cellT, ← ht]
  push_cast
  rw [hp]
  simp; ring

lemma bond_aux : ∀ o o' : Oct,
    (∑ p : Bool → Fin 2 × Fin 2, kd (p false).1 (p false).2 * kd (p true).1 (p true).2
      * (sing (p false).1 (p true).1 * sing (p false).2 (p true).2) = 2) ∧
    (∑ p : Bool → Fin 2 × Fin 2, pauli o (p false).1 (p false).2 * (kd (p true).1 (p true).2 : ℤ)
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : GaussianInt) = 0) ∧
    (∑ p : Bool → Fin 2 × Fin 2, (kd (p false).1 (p false).2 : ℤ) * pauli o' (p true).1 (p true).2
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : GaussianInt) = 0) ∧
    (∑ p : Bool → Fin 2 × Fin 2, pauli o (p false).1 (p false).2 * pauli o' (p true).1 (p true).2
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : GaussianInt)
      = ((-2 * dot o o' : ℤ) : GaussianInt)) := by
  decide

lemma proj_bond {t : K} (ht : s ^ 2 = t) (o o' : Oct) :
    ∑ p : Bool → Fin 2 × Fin 2, (proj c s o (p false).1 (p false).2 *
      proj c s o' (p true).1 (p true).2
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : K))
      = 2 * bw t o o' := by
  obtain ⟨h0, h1, h2, h3⟩ := bond_aux o o'
  replace h0 := congrArg (Int.cast : ℤ → K) h0
  replace h1 := congrArg c h1
  replace h2 := congrArg c h2
  replace h3 := congrArg c h3
  simp only [map_mul, map_sum, map_intCast, map_zero] at h1 h2 h3
  push_cast at h0 h1 h2 h3
  have e : ∀ p : Bool → Fin 2 × Fin 2, proj c s o (p false).1 (p false).2 *
      proj c s o' (p true).1 (p true).2
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : K)
      = (kd (p false).1 (p false).2 : K) * kd (p true).1 (p true).2
          * (sing (p false).1 (p true).1 * sing (p false).2 (p true).2)
        + s * (c (pauli o (p false).1 (p false).2) * kd (p true).1 (p true).2
          * (sing (p false).1 (p true).1 * sing (p false).2 (p true).2))
        + s * (kd (p false).1 (p false).2 * c (pauli o' (p true).1 (p true).2)
          * (sing (p false).1 (p true).1 * sing (p false).2 (p true).2))
        + s ^ 2 * (c (pauli o (p false).1 (p false).2) * c (pauli o' (p true).1 (p true).2)
          * (sing (p false).1 (p true).1 * sing (p false).2 (p true).2)) := by
    intro p; simp only [proj]; push_cast; ring
  simp only [e, Finset.sum_add_distrib, ← Finset.mul_sum, h0, h1, h2, h3, bw, ← ht]
  ring

lemma free_aux : ∀ o : Oct, (∑ p : Fin 2 × Fin 2, kd p.1 p.2 * kd p.1 p.2 = 2) ∧
    (∑ p : Fin 2 × Fin 2, pauli o p.1 p.2 * ((kd p.1 p.2 : ℤ) : GaussianInt) = 0) := by decide

lemma proj_free (o : Oct) : ∑ p : Fin 2 × Fin 2, proj c s o p.1 p.2 * ((kd p.1 p.2 : ℤ) : K) = 2 := by
  obtain ⟨h0, h1⟩ := free_aux o
  replace h0 := congrArg (Int.cast : ℤ → K) h0
  replace h1 := congrArg c h1
  simp only [map_mul, map_sum, map_intCast, map_zero] at h1
  push_cast at h0
  simp only [proj, add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, h0, h1]
  ring

end Local

variable {V E F : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F]
  [DecidableEq F]

/-- The trace of the bonded network over a commutative ring, with the cell `cellT t` at each nucleon.
The wiring `φ` lists the two strands of each bond and the free strands, so each strand carries at most
one bond. -/
def ZT {R : Type*} [CommRing R] (t : R) (φ : (E × Bool) ⊕ F ≃ V × Fin 3) : R :=
  ∑ p : V × Fin 3 → Fin 2 × Fin 2,
    (∏ v, cellT t (fun k => (p (v, k)).1) (fun k => (p (v, k)).2)) *
    ((∏ e : E, ((sing (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, true)))).1
        * sing (p (φ (.inl (e, false)))).2 (p (φ (.inl (e, true)))).2 : ℤ) : R)) *
      ∏ x : F, ((kd (p (φ (.inr x))).1 (p (φ (.inr x))).2 : ℤ) : R))

omit [DecidableEq E] [DecidableEq F] in
lemma ZT_map {R R' : Type*} [CommRing R] [CommRing R'] (h : R →+* R') (t : R)
    (φ : (E × Bool) ⊕ F ≃ V × Fin 3) : h (ZT t φ) = ZT (h t) φ := by
  have h3 : h 3 = 3 := map_ofNat h 3
  simp [ZT, cellT, map_sum, map_prod, h3]

omit [Fintype E] [DecidableEq E] in
lemma N_map {R R' : Type*} [CommRing R] [CommRing R'] (h : R →+* R') (t : R) (a b : E → V)
    (S : Finset E) : h (N t a b S) = N (h t) a b S := by
  simp [N, wt, bw, map_sum, map_prod]

/-- The two nucleons joined by a bond. -/
def endA (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (e : E) : V := (φ (.inl (e, false))).1
/-- The two nucleons joined by a bond. -/
def endB (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (e : E) : V := (φ (.inl (e, true))).1

/-- The identity where `i` and a square root `s` of `t` exist. -/
lemma trace_root {K : Type*} [CommRing K] (c : GaussianInt →+* K) (s : K) {t : K} (ht : s ^ 2 = t)
    (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * ZT t φ
      = 2 ^ (Fintype.card E + Fintype.card F) * N t (endA φ) (endB φ) univ := by
  -- split a labelling of the strands along the wiring
  let W : ((V × Fin 3 → Fin 2 × Fin 2)) ≃
      (E → Bool → Fin 2 × Fin 2) × (F → Fin 2 × Fin 2) :=
    (Equiv.arrowCongr φ.symm (Equiv.refl _)).trans
      ((Equiv.sumArrowEquivProdArrow _ _ _).trans
        (Equiv.prodCongr (Equiv.curry _ _ _) (Equiv.refl _)))
  have key : ∀ f : V → Oct,
      ∑ p : V × Fin 3 → Fin 2 × Fin 2, (∏ v, ∏ k, proj c s (f v) (p (v, k)).1 (p (v, k)).2) *
        ((∏ e : E, ((sing (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, true)))).1
          * sing (p (φ (.inl (e, false)))).2 (p (φ (.inl (e, true)))).2 : ℤ) : K)) *
        ∏ x : F, ((kd (p (φ (.inr x))).1 (p (φ (.inr x))).2 : ℤ) : K))
      = (∏ e : E, (2 * bw t (f (endA φ e)) (f (endB φ e)))) *
          ∏ _x : F, (2 : K) := by
    intro f
    have hstrand : ∀ p : V × Fin 3 → Fin 2 × Fin 2,
        (∏ v, ∏ k, proj c s (f v) (p (v, k)).1 (p (v, k)).2)
          = (∏ e : E, (proj c s (f (endA φ e)) (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, false)))).2 *
              proj c s (f (endB φ e)) (p (φ (.inl (e, true)))).1 (p (φ (.inl (e, true)))).2)) *
            ∏ x : F, proj c s (f (φ (.inr x)).1) (p (φ (.inr x))).1 (p (φ (.inr x))).2 := by
      intro p
      rw [← Fintype.prod_prod_type' (fun v k => proj c s (f v) (p (v, k)).1 (p (v, k)).2),
        ← φ.prod_comp, Fintype.prod_sum_type, Fintype.prod_prod_type]
      refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun e _ => ?_) rfl
      rw [Fintype.prod_bool, mul_comm]; rfl
    have hE := Finset.prod_univ_sum (fun _ : E => (univ : Finset (Bool → Fin 2 × Fin 2)))
      (fun e q => proj c s (f (endA φ e)) (q false).1 (q false).2 *
        proj c s (f (endB φ e)) (q true).1 (q true).2 *
        ((sing (q false).1 (q true).1 * sing (q false).2 (q true).2 : ℤ) : K))
    have hF := Finset.prod_univ_sum (fun _ : F => (univ : Finset (Fin 2 × Fin 2)))
      (fun x q => proj c s (f (φ (.inr x)).1) q.1 q.2 * ((kd q.1 q.2 : ℤ) : K))
    simp only [proj_bond c s ht, Fintype.piFinset_univ] at hE
    simp only [proj_free c s, Fintype.piFinset_univ] at hF
    rw [hE, hF, Finset.sum_mul_sum, ← Fintype.sum_prod_type', ← W.symm.sum_comp]
    refine Finset.sum_congr rfl fun p _ => ?_
    have hl : ∀ e c, W.symm p (φ (.inl (e, c))) = p.1 e c := fun e c => by simp [W]; rfl
    have hr : ∀ x, W.symm p (φ (.inr x)) = p.2 x := fun x => by simp [W]; rfl
    simp only [hstrand, hl, hr, Finset.prod_mul_distrib]
    ring
  have h2 : ∀ p : V × Fin 3 → Fin 2 × Fin 2, (2 : K) ^ Fintype.card V *
      ∏ v, cellT t (fun k => (p (v, k)).1) (fun k => (p (v, k)).2)
      = ∑ f : V → Oct, ∏ v, ∏ k, proj c s (f v) (p (v, k)).1 (p (v, k)).2 := by
    intro p
    have := Finset.prod_univ_sum (fun _ : V => (univ : Finset Oct))
      (fun v x => ∏ k, proj c s x (p (v, k)).1 (p (v, k)).2)
    simp only [Fintype.piFinset_univ] at this
    rw [← this, ← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun v _ => (proj_cell c s ht _ _).symm
  unfold ZT
  rw [Finset.mul_sum]
  simp only [← mul_assoc (2 ^ Fintype.card V : K), h2, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [key]
  simp only [N, wt, Finset.mul_sum, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
  refine Finset.sum_congr rfl fun f _ => ?_
  ring

open Polynomial in
/-- **The network trace is the point sum**, over any commutative ring and for any central cell. -/
theorem traceT_eq {R : Type*} [CommRing R] (t : R) (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * ZT t φ
      = 2 ^ (Fintype.card E + Fintype.card F) * N t (endA φ) (endB φ) univ := by
  -- the universal case, over `ℤ[X]` with `t = X`
  have huniv : 2 ^ Fintype.card V * ZT (X : ℤ[X]) φ
      = 2 ^ (Fintype.card E + Fintype.card F) * N (X : ℤ[X]) (endA φ) (endB φ) univ := by
    let g : ℤ[X] →+* GaussianInt[X] :=
      (expand GaussianInt 2 : GaussianInt[X] →+* GaussianInt[X]).comp
        (mapRingHom (Int.castRingHom GaussianInt))
    have hg : Function.Injective g :=
      (expand_injective (R := GaussianInt) (n := 2) (by norm_num)).comp
        (map_injective _ (RingHom.injective_int _))
    apply hg
    have hX : g X = (X : GaussianInt[X]) ^ 2 := by simp [g]
    rw [map_mul, map_mul, ZT_map, N_map, hX, map_pow, map_pow, map_ofNat]
    exact trace_root C X rfl φ
  have h := congrArg (eval₂RingHom (Int.castRingHom R) t) huniv
  rw [map_mul, map_mul, ZT_map, N_map, map_pow, map_pow, map_ofNat] at h
  simpa using h

omit [Fintype V] [DecidableEq E] [Fintype F] [DecidableEq F] in
/-- Each nucleon has three strands, so it carries at most three bonds. -/
lemma inc_card_le (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (v : V) :
    (inc (endA φ) (endB φ) univ v).card ≤ 3 := by
  let port : E → V × Fin 3 := fun e =>
    if endA φ e = v then φ (.inl (e, false)) else φ (.inl (e, true))
  have hinj : Function.Injective port := by
    intro e e' h
    simp only [port] at h
    split_ifs at h <;> simpa using φ.injective h
  have hfst : ∀ e ∈ inc (endA φ) (endB φ) univ v, (port e).1 = v := by
    intro e he
    have h := ((mem_inc _ _).1 he).2
    simp only [port]
    split_ifs with h1
    · exact h1
    · exact h.resolve_left h1
  have : (inc (endA φ) (endB φ) univ v).card ≤ (univ : Finset (Fin 3)).card := by
    refine Finset.card_le_card_of_injOn (fun e => (port e).2) (fun _ _ => by simp) ?_
    intro e he e' he' h
    exact hinj (Prod.ext ((hfst e he).trans (hfst e' he').symm) h)
  simpa using this

/-- `2^E · Z = 4^A · N`. -/
theorem traceT_eq' {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (t : R)
    (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card E * ZT t φ = 4 ^ Fintype.card V * N t (endA φ) (endB φ) univ := by
  have h := traceT_eq t φ
  have hc : Fintype.card E * 2 + Fintype.card F = Fintype.card V * 3 := by
    simpa using Fintype.card_congr φ
  have h2 : (2 : R) ^ Fintype.card V ≠ 0 := pow_ne_zero _ two_ne_zero
  apply mul_left_cancel₀ h2
  calc (2 : R) ^ Fintype.card V * (2 ^ Fintype.card E * ZT t φ)
      = 2 ^ Fintype.card E * (2 ^ Fintype.card V * ZT t φ) := by ring
    _ = 2 ^ (Fintype.card E * 2 + Fintype.card F) * N t (endA φ) (endB φ) univ := by rw [h]; ring
    _ = 2 ^ Fintype.card V * (4 ^ Fintype.card V * N t (endA φ) (endB φ) univ) := by
        rw [hc, show (4 : R) = 2 ^ 2 by norm_num, ← pow_mul]; ring

/-- Without bonds the trace is `24^A`, whatever the cell. -/
theorem traceT_free {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (t : R) [IsEmpty E]
    (φ : (E × Bool) ⊕ F ≃ V × Fin 3) : ZT t φ = 24 ^ Fintype.card V := by
  have h := traceT_eq' t φ
  have hE : (univ : Finset E) = ∅ := Finset.univ_eq_empty
  rw [hE, N_empty] at h
  rw [Fintype.card_eq_zero, pow_zero, one_mul] at h
  rw [h, ← mul_pow]; norm_num

/-- **Every bonded network keeps a definite share of the free trace, for every nonnegative cell**
(`-1 ≤ t ≤ 1`). With `E` bonds on `A` nucleons, no bond joining a nucleon to itself:
`Z ≥ 2^{-E} (2/3)^{⌊E/3⌋} 24^A`. -/
theorem traceT_lower {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {t : R}
    (ht : |t| ≤ 1) (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (hloop : ∀ e, endA φ e ≠ endB φ e) :
    2 ^ (Fintype.card E / 3) * 24 ^ Fintype.card V
      ≤ 3 ^ (Fintype.card E / 3) * (2 ^ Fintype.card E * ZT t φ) := by
  have h := point_sum_lower t (endA φ) (endB φ) ht univ (fun e _ => hloop e) (inc_card_le φ)
  rw [Finset.card_univ] at h
  rw [traceT_eq' t φ, show (24 : R) = 4 * 6 by norm_num, mul_pow]
  calc (2 : R) ^ (Fintype.card E / 3) * (4 ^ Fintype.card V * 6 ^ Fintype.card V)
      = 4 ^ Fintype.card V * (2 ^ (Fintype.card E / 3) * 6 ^ Fintype.card V) := by ring
    _ ≤ 4 ^ Fintype.card V * (3 ^ (Fintype.card E / 3) * N t (endA φ) (endB φ) univ) :=
        mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := by ring

omit [DecidableEq V] [DecidableEq E] [DecidableEq F] in
/-- At most three bonds end at each nucleon: `2E ≤ 3A`. -/
theorem two_mul_bonds_le (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 * Fintype.card E ≤ 3 * Fintype.card V := by
  have hc : Fintype.card E * 2 + Fintype.card F = Fintype.card V * 3 := by
    simpa using Fintype.card_congr φ
  omega

end QOU.Nuclear.BondNetwork
