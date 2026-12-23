import QOU.Nuclear.BondNetworkFeedbackBound
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.GroupTheory.Perm.Fin

/-!
# The classical saturated bond network as a sum over octahedron points

Each nucleon is three two-state strands carrying the cell `P = Σ_{π ∈ S₃} π`, six times the
symmetriser. A bond is the cup–cap `e = u uᵀ`, `u = |01⟩ - |10⟩`, on one strand of each of two
nucleons, and each strand carries at most one bond. The trace `Z` of the bonded network satisfies
`2^A · Z = 2^(E+F) · N`, where `N` is the point sum of `BondNetworkFeedbackBound`, `E` counts bonds and
`F` the free strands. With the bound there, `Z` has a lower bound for every network.

`cell_of_odd` says why the cell is `P`: at `q = 1` the proton and the neutron word are both products
of eleven transpositions, and the average over conjugations of any odd permutation is `P`.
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

/-- `1 + Ω·σ` for the octahedron point `Ω`, over the Gaussian integers. -/
def proj (x : Oct) (i j : Fin 2) : GaussianInt :=
  let e : ℤ := if x.2 then 1 else -1
  match x.1 with
  | 0 => if i = j then 1 else ⟨e, 0⟩
  | 1 => if i = j then 1 else if i = 0 then ⟨0, -e⟩ else ⟨0, e⟩
  | 2 => if i = j then (if i = 0 then ⟨1 + e, 0⟩ else ⟨1 - e, 0⟩) else 0

lemma proj_cell_aux : ∀ s0 s1 s2 t0 t1 t2 : Fin 2,
    ∑ x : Oct, (proj x s0 t0 * (proj x s1 t1 * proj x s2 t2))
      = 2 * ((cell ![s0, s1, s2] ![t0, t1, t2] : ℤ) : GaussianInt) := by
  decide

/-- The cell is the sum of the product states over the six points. -/
lemma proj_cell (s t : Fin 3 → Fin 2) :
    ∑ x : Oct, ∏ k, proj x (s k) (t k) = 2 * ((cell s t : ℤ) : GaussianInt) := by
  have h := proj_cell_aux (s 0) (s 1) (s 2) (t 0) (t 1) (t 2)
  have hs : ![s 0, s 1, s 2] = s := by ext i; fin_cases i <;> rfl
  have ht : ![t 0, t 1, t 2] = t := by ext i; fin_cases i <;> rfl
  rw [hs, ht] at h
  simpa [Fin.prod_univ_three, mul_assoc] using h

lemma proj_bond : ∀ x y : Oct,
    ∑ p : Bool → Fin 2 × Fin 2, (proj x (p false).1 (p false).2 * proj y (p true).1 (p true).2
      * ((sing (p false).1 (p true).1 * sing (p false).2 (p true).2 : ℤ) : GaussianInt))
      = ((2 * (1 - dot x y) : ℤ) : GaussianInt) := by
  decide

lemma proj_free : ∀ x : Oct, ∑ p : Fin 2 × Fin 2, proj x p.1 p.2 * ((kd p.1 p.2 : ℤ) : GaussianInt)
    = 2 := by decide

variable {V E F : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F]
  [DecidableEq F]

/-- The trace of the bonded network over a commutative ring. The wiring `φ` lists the two strands of
each bond and the free strands, so each strand carries at most one bond. -/
def Z (R : Type*) [CommRing R] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) : R :=
  ∑ p : V × Fin 3 → Fin 2 × Fin 2,
    (∏ v, ((cell (fun k => (p (v, k)).1) (fun k => (p (v, k)).2) : ℤ) : R)) *
    ((∏ e : E, ((sing (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, true)))).1
        * sing (p (φ (.inl (e, false)))).2 (p (φ (.inl (e, true)))).2 : ℤ) : R)) *
      ∏ x : F, ((kd (p (φ (.inr x))).1 (p (φ (.inr x))).2 : ℤ) : R))

omit [DecidableEq E] [DecidableEq F] in
lemma Z_cast (R : Type*) [CommRing R] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    Z R φ = ((Z ℤ φ : ℤ) : R) := by
  simp [Z]

/-- The two nucleons joined by a bond. -/
def endA (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (e : E) : V := (φ (.inl (e, false))).1
/-- The two nucleons joined by a bond. -/
def endB (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (e : E) : V := (φ (.inl (e, true))).1

lemma trace_gauss (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * Z GaussianInt φ
      = 2 ^ (Fintype.card E + Fintype.card F) * ((N (endA φ) (endB φ) univ : ℤ) : GaussianInt) := by
  classical
  -- split a labelling of the strands along the wiring
  let W : ((V × Fin 3 → Fin 2 × Fin 2)) ≃
      (E → Bool → Fin 2 × Fin 2) × (F → Fin 2 × Fin 2) :=
    (Equiv.arrowCongr φ.symm (Equiv.refl _)).trans
      ((Equiv.sumArrowEquivProdArrow _ _ _).trans
        (Equiv.prodCongr (Equiv.curry _ _ _) (Equiv.refl _)))
  have key : ∀ f : V → Oct,
      ∑ p : V × Fin 3 → Fin 2 × Fin 2, (∏ v, ∏ k, proj (f v) (p (v, k)).1 (p (v, k)).2) *
        ((∏ e : E, ((sing (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, true)))).1
          * sing (p (φ (.inl (e, false)))).2 (p (φ (.inl (e, true)))).2 : ℤ) : GaussianInt)) *
        ∏ x : F, ((kd (p (φ (.inr x))).1 (p (φ (.inr x))).2 : ℤ) : GaussianInt))
      = (∏ e : E, ((2 * (1 - dot (f (endA φ e)) (f (endB φ e))) : ℤ) : GaussianInt)) *
          ∏ _x : F, (2 : GaussianInt) := by
    intro f
    have hstrand : ∀ p : V × Fin 3 → Fin 2 × Fin 2,
        (∏ v, ∏ k, proj (f v) (p (v, k)).1 (p (v, k)).2)
          = (∏ e : E, (proj (f (endA φ e)) (p (φ (.inl (e, false)))).1 (p (φ (.inl (e, false)))).2 *
              proj (f (endB φ e)) (p (φ (.inl (e, true)))).1 (p (φ (.inl (e, true)))).2)) *
            ∏ x : F, proj (f (φ (.inr x)).1) (p (φ (.inr x))).1 (p (φ (.inr x))).2 := by
      intro p
      rw [← Fintype.prod_prod_type' (fun v k => proj (f v) (p (v, k)).1 (p (v, k)).2),
        ← φ.prod_comp, Fintype.prod_sum_type, Fintype.prod_prod_type]
      refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun e _ => ?_) rfl
      rw [Fintype.prod_bool, mul_comm]; rfl
    have hE := Finset.prod_univ_sum (fun _ : E => (univ : Finset (Bool → Fin 2 × Fin 2)))
      (fun e q => proj (f (endA φ e)) (q false).1 (q false).2 *
        proj (f (endB φ e)) (q true).1 (q true).2 *
        ((sing (q false).1 (q true).1 * sing (q false).2 (q true).2 : ℤ) : GaussianInt))
    have hF := Finset.prod_univ_sum (fun _ : F => (univ : Finset (Fin 2 × Fin 2)))
      (fun x q => proj (f (φ (.inr x)).1) q.1 q.2 * ((kd q.1 q.2 : ℤ) : GaussianInt))
    simp only [proj_bond, Fintype.piFinset_univ] at hE
    simp only [proj_free, Fintype.piFinset_univ] at hF
    rw [hE, hF, Finset.sum_mul_sum, ← Fintype.sum_prod_type', ← W.symm.sum_comp]
    refine Finset.sum_congr rfl fun p _ => ?_
    have hl : ∀ e c, W.symm p (φ (.inl (e, c))) = p.1 e c := fun e c => by simp [W]; rfl
    have hr : ∀ x, W.symm p (φ (.inr x)) = p.2 x := fun x => by simp [W]; rfl
    simp only [hstrand, hl, hr, Finset.prod_mul_distrib]
    ring
  have h2 : ∀ p : V × Fin 3 → Fin 2 × Fin 2, (2 : GaussianInt) ^ Fintype.card V *
      ∏ v, ((cell (fun k => (p (v, k)).1) (fun k => (p (v, k)).2) : ℤ) : GaussianInt)
      = ∑ f : V → Oct, ∏ v, ∏ k, proj (f v) (p (v, k)).1 (p (v, k)).2 := by
    intro p
    have := Finset.prod_univ_sum (fun _ : V => (univ : Finset Oct))
      (fun v x => ∏ k, proj x (p (v, k)).1 (p (v, k)).2)
    simp only [Fintype.piFinset_univ] at this
    rw [← this, ← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun v _ => (proj_cell _ _).symm
  unfold Z
  rw [Finset.mul_sum]
  simp only [← mul_assoc (2 ^ Fintype.card V : GaussianInt), h2, Finset.sum_mul]
  rw [Finset.sum_comm]
  simp only [key]
  simp only [N, wt, Int.cast_sum, Finset.mul_sum, Int.cast_mul, Finset.prod_mul_distrib,
    Finset.prod_const, Finset.card_univ, Int.cast_prod]
  refine Finset.sum_congr rfl fun f _ => ?_
  push_cast
  ring

/-- **The network trace is the point sum**, over the integers. -/
theorem trace_eq_int (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * Z ℤ φ
      = 2 ^ (Fintype.card E + Fintype.card F) * N (endA φ) (endB φ) univ := by
  have h := trace_gauss φ
  rw [Z_cast] at h
  exact_mod_cast h

/-- **The network trace is the point sum**, over any commutative ring. -/
theorem trace_eq (R : Type*) [CommRing R] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * Z R φ
      = 2 ^ (Fintype.card E + Fintype.card F) * ((N (endA φ) (endB φ) univ : ℤ) : R) := by
  rw [Z_cast]
  exact_mod_cast congrArg (Int.cast : ℤ → R) (trace_eq_int φ)

omit [Fintype V] [DecidableEq E] [Fintype F] [DecidableEq F] in
/-- Each nucleon has three strands, so it carries at most three bonds. -/
lemma inc_card_le (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (v : V) :
    (inc (endA φ) (endB φ) univ v).card ≤ 3 := by
  classical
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
theorem trace_eq' (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card E * Z ℤ φ = 4 ^ Fintype.card V * N (endA φ) (endB φ) univ := by
  have h := trace_eq_int φ
  have hc : Fintype.card E * 2 + Fintype.card F = Fintype.card V * 3 := by
    simpa using Fintype.card_congr φ
  have h2 : (2 : ℤ) ^ Fintype.card V ≠ 0 := by positivity
  apply mul_left_cancel₀ h2
  calc (2 : ℤ) ^ Fintype.card V * (2 ^ Fintype.card E * Z ℤ φ)
      = 2 ^ Fintype.card E * (2 ^ Fintype.card V * Z ℤ φ) := by ring
    _ = 2 ^ (Fintype.card E * 2 + Fintype.card F) * N (endA φ) (endB φ) univ := by rw [h]; ring
    _ = 2 ^ Fintype.card V * (4 ^ Fintype.card V * N (endA φ) (endB φ) univ) := by
        rw [hc, show (4 : ℤ) = 2 ^ 2 by norm_num, ← pow_mul]; ring

/-- Without bonds the trace is `24^A`. -/
theorem trace_free [IsEmpty E] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    Z ℤ φ = 24 ^ Fintype.card V := by
  have h := trace_eq' φ
  have hE : (univ : Finset E) = ∅ := Finset.univ_eq_empty
  rw [hE, N_empty] at h
  rw [Fintype.card_eq_zero, pow_zero, one_mul] at h
  rw [h, ← mul_pow]; norm_num

/-- **Every bonded network keeps a definite share of the free trace.** With `E` bonds on `A`
nucleons, no bond joining a nucleon to itself: `Z ≥ 2^{-E} (2/3)^{⌊E/3⌋} 24^A`. -/
theorem trace_lower (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (hloop : ∀ e, endA φ e ≠ endB φ e) :
    2 ^ (Fintype.card E / 3) * 24 ^ Fintype.card V
      ≤ 3 ^ (Fintype.card E / 3) * (2 ^ Fintype.card E * Z ℤ φ) := by
  have h := point_sum_lower (endA φ) (endB φ) univ (fun e _ => hloop e) (inc_card_le φ)
  rw [Finset.card_univ] at h
  rw [trace_eq' φ, show (24 : ℤ) = 4 * 6 by norm_num, mul_pow]
  calc (2 : ℤ) ^ (Fintype.card E / 3) * (4 ^ Fintype.card V * 6 ^ Fintype.card V)
      = 4 ^ Fintype.card V * (2 ^ (Fintype.card E / 3) * 6 ^ Fintype.card V) := by ring
    _ ≤ 4 ^ Fintype.card V * (3 ^ (Fintype.card E / 3) * N (endA φ) (endB φ) univ) :=
        mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := by ring

omit [DecidableEq V] [DecidableEq E] [DecidableEq F] in
/-- At most three bonds end at each nucleon: `2E ≤ 3A`. -/
theorem two_mul_bonds_le (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 * Fintype.card E ≤ 3 * Fintype.card V := by
  have hc : Fintype.card E * 2 + Fintype.card F = Fintype.card V * 3 := by
    simpa using Fintype.card_congr φ
  omega

/-! ### The cell terms -/

/-- Three nucleons, all bonded: `N = 6³ · 8/9`, below `6³`, so a triangle adds binding. -/
theorem N_triangle : N ![(0 : Fin 3), 0, 1] ![1, 2, 2] univ = 192 := by decide +kernel

/-- Four nucleons in a square: `N = 6⁴ · 28/27`, above `6⁴`, so a square costs binding. -/
theorem N_square : N ![(0 : Fin 4), 1, 2, 3] ![1, 2, 3, 0] univ = 1344 := by decide +kernel

/-- Four nucleons, all bonded: `N = 6⁴ · 2/3`. -/
theorem N_tetrahedron : N ![(0 : Fin 4), 0, 0, 1, 1, 2] ![1, 2, 3, 2, 3, 3] univ = 864 := by
  decide +kernel

/-- **The tetrahedron's own term costs binding.** Its factor beyond the four triangles,
`(864/6⁴) / (192/6³)⁴`, is above one. -/
theorem tetrahedron_term :
    (6 ^ 4 : ℤ) * N ![(0 : Fin 3), 0, 1] ![1, 2, 2] univ ^ 4
      < N ![(0 : Fin 4), 0, 0, 1, 1, 2] ![1, 2, 3, 2, 3, 3] univ * (6 ^ 3) ^ 4 := by
  rw [N_triangle, N_tetrahedron]; norm_num

end QOU.Nuclear.BondNetwork
