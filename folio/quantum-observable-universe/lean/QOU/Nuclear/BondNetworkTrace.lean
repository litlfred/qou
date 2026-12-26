import QOU.Nuclear.BondNetworkCellTrace

/-!
# The classical saturated bond network of nucleons, and cells without a limit

At `q = 1` the proton and the neutron word are both products of eleven transpositions, and the average
over conjugations of any odd permutation is `P` (`cell_of_odd`). So the nucleon cell is the case `t = 1`
of `BondNetworkCellTrace`: `2^A · Z = 2^(E+F) · N`, and `Z` has a lower bound for every network.

For other cells the tetrahedron decides. Its point sum is `144 (9 - 4 t³ + t⁴)`, which is negative at
`t = 39/25`, that is `β/α = -7/32`. For such a cell the trace of a network can be negative, its logarithm
does not exist, and no bound on the binding can hold for all networks.
-/

namespace QOU.Nuclear.BondNetwork

open Finset

variable {V E F : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F]
  [DecidableEq F]

/-- The trace of the bonded network of nucleons, with the cell `P` at each nucleon. -/
def Z (R : Type*) [CommRing R] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) : R := ZT 1 φ

omit [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F] [DecidableEq F] in
/-- At `t = 1` the cell is `P`. -/
lemma cellT_one (R : Type*) [CommRing R] (x y : Fin 3 → Fin 2) :
    cellT (1 : R) x y = (cell x y : R) := by simp [cellT]

/-- **The network trace is the point sum**, over any commutative ring. -/
theorem trace_eq (R : Type*) [CommRing R] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    2 ^ Fintype.card V * Z R φ
      = 2 ^ (Fintype.card E + Fintype.card F) * N (1 : R) (endA φ) (endB φ) univ :=
  traceT_eq 1 φ

/-- Without bonds the trace is `24^A`. -/
theorem trace_free [IsEmpty E] (φ : (E × Bool) ⊕ F ≃ V × Fin 3) :
    Z ℤ φ = 24 ^ Fintype.card V := traceT_free 1 φ

/-- **Every bonded network keeps a definite share of the free trace**: `Z ≥ 2^{-E} (2/3)^{⌊E/3⌋} 24^A`. -/
theorem trace_lower (φ : (E × Bool) ⊕ F ≃ V × Fin 3) (hloop : ∀ e, endA φ e ≠ endB φ e) :
    2 ^ (Fintype.card E / 3) * 24 ^ Fintype.card V
      ≤ 3 ^ (Fintype.card E / 3) * (2 ^ Fintype.card E * Z ℤ φ) :=
  traceT_lower (by norm_num) φ hloop

/-! ### The cell terms -/

/-- Three nucleons, all bonded: `N = 6³ · 8/9`, below `6³`, so a triangle adds binding. -/
theorem N_triangle : N (1 : ℤ) ![(0 : Fin 3), 0, 1] ![1, 2, 2] univ = 192 := by decide +kernel

/-- Four nucleons in a square: `N = 6⁴ · 28/27`, above `6⁴`, so a square costs binding. -/
theorem N_square : N (1 : ℤ) ![(0 : Fin 4), 1, 2, 3] ![1, 2, 3, 0] univ = 1344 := by decide +kernel

/-- Four nucleons, all bonded: `N = 6⁴ · 2/3`. -/
theorem N_tetrahedron : N (1 : ℤ) ![(0 : Fin 4), 0, 0, 1, 1, 2] ![1, 2, 3, 2, 3, 3] univ = 864 := by
  decide +kernel

/-- **The tetrahedron's own term costs binding.** Its factor beyond the four triangles,
`(864/6⁴) / (192/6³)⁴`, is above one. -/
theorem tetrahedron_term :
    (6 ^ 4 : ℤ) * N (1 : ℤ) ![(0 : Fin 3), 0, 1] ![1, 2, 2] univ ^ 4
      < N (1 : ℤ) ![(0 : Fin 4), 0, 0, 1, 1, 2] ![1, 2, 3, 2, 3, 3] univ * (6 ^ 3) ^ 4 := by
  rw [N_triangle, N_tetrahedron]; norm_num

/-! ### The tetrahedron with a general cell -/

/-- The bonds of the tetrahedron. -/
abbrev tA : Fin 6 → Fin 4 := ![0, 0, 0, 1, 1, 2]
/-- The bonds of the tetrahedron. -/
abbrev tB : Fin 6 → Fin 4 := ![1, 2, 3, 2, 3, 3]

/-- The bonds of the tetrahedron whose two points have inner product `d`. -/
def nd (d : ℤ) (f : Fin 4 → Oct) : ℕ := (univ.filter fun i => dot (f (tA i)) (f (tB i)) = d).card

/-- How many assignments have `i` bonds with inner product `1` and `j` with `-1`. -/
lemma tetra_count : ∀ i j : Fin 7,
    (univ.filter fun f : Fin 4 → Oct => (nd 1 f, nd (-1) f) = (i.val, j.val)).card
      = (![![0, 288, 72, 0, 0, 0, 0], ![288, 144, 288, 0, 0, 0, 0], ![72, 0, 0, 0, 18, 0, 0], ![96, 0, 0, 24, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0], ![6, 0, 0, 0, 0, 0, 0]] : Fin 7 → Fin 7 → ℕ) i j := by
  decide +kernel

/-- **The tetrahedron with a general cell**, over any commutative ring. -/
theorem N_tetra {R : Type*} [CommRing R] (t : R) :
    N t tA tB univ = 144 * (9 - 4 * t ^ 3 + t ^ 4) := by
  have h1 : ∀ f : Fin 4 → Oct, wt t tA tB univ f = (1 - t) ^ nd 1 f * (1 + t) ^ nd (-1) f := by
    intro f
    have e : ∀ x y : Oct, bw t x y
        = (if dot x y = 1 then 1 - t else 1) * (if dot x y = -1 then 1 + t else 1) := by
      intro x y
      unfold bw
      rcases dot_range x y with h | h | h <;> rw [h] <;> norm_num
    simp only [wt, e, Finset.prod_mul_distrib, Finset.prod_ite, Finset.prod_const, one_pow, mul_one,
      nd]
  have h2 : ∀ f ∈ (univ : Finset (Fin 4 → Oct)),
      (nd 1 f, nd (-1) f) ∈ range 7 ×ˢ range 7 := by
    intro f _
    have : ∀ d, nd d f < 7 := fun d => Nat.lt_succ_of_le ((card_filter_le _ _).trans (by simp))
    simp [this]
  unfold N
  rw [← Finset.sum_fiberwise_of_maps_to h2, Finset.sum_product, Finset.sum_range]
  simp only [Finset.sum_range]
  have h3 : ∀ i j : Fin 7,
      ∑ f ∈ univ.filter (fun f : Fin 4 → Oct => (nd 1 f, nd (-1) f) = (i.val, j.val)),
        wt t tA tB univ f
      = ((![![0, 288, 72, 0, 0, 0, 0], ![288, 144, 288, 0, 0, 0, 0], ![72, 0, 0, 0, 18, 0, 0], ![96, 0, 0, 24, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0, 0], ![6, 0, 0, 0, 0, 0, 0]] : Fin 7 → Fin 7 → ℕ) i j : R) * ((1 - t) ^ i.val * (1 + t) ^ j.val) := by
    intro i j
    rw [← tetra_count i j, ← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_congr rfl fun f hf => ?_
    have := (mem_filter.1 hf).2
    rw [Prod.mk.injEq] at this
    rw [h1, this.1, this.2]
  simp only [h3]
  simp [Fin.sum_univ_succ]
  ring

/-- The wiring of the tetrahedron: bond `i` uses one strand of `tA i` and one of `tB i`. -/
noncomputable def tetraWire : (Fin 6 × Bool) ⊕ Fin 0 ≃ Fin 4 × Fin 3 :=
  Equiv.ofBijective
    (Sum.elim (fun p => if p.2 then (tB p.1, ![0, 0, 0, 1, 1, 2] p.1)
      else (tA p.1, ![0, 1, 2, 1, 2, 2] p.1)) Fin.elim0) (by decide)

/-- **A cell without a limit.** At `t = 39/25` the trace of the tetrahedron is negative. -/
theorem tetra_trace_neg : ZT (39 / 25 : ℚ) tetraWire < 0 := by
  have h := traceT_eq' (39 / 25 : ℚ) tetraWire
  have ha : endA tetraWire = tA := by decide
  have hb : endB tetraWire = tB := by decide
  rw [ha, hb, N_tetra] at h
  norm_num at h
  linarith

end QOU.Nuclear.BondNetwork
