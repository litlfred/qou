/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.VevDoubletLoopClosure

/-!
# The vev loop sign as a pivotal twist, compatible with hypercharge

`VevDoubletLoopClosure` shows that the ε closure of the doublet loop has value `-[2]`, the pivotal
(ev) closure `+[2]`, and that an ε pairing `V ⊗ V → R` is not invariant under a hypercharge
scalar `u` with `u * u ≠ 1` (`eps_closure_hypercharge`). So if the vev loop is the Higgs field, an
ε closure contradicts `y_H ≠ 0`.

This file moves the sign out of the pairing and into the pivotal structure. Pivotal structures on
`Rep(G)` form a torsor under `Aut_⊗(id) ≅ Z(G)` (Bartlett, *Fusion categories via string diagrams*,
arXiv:1502.02882, §5.2, citing Müger). The centre of the weak doublet group contains `-1`, which
acts on `V` by `ζ = -id`. The ev closure taken with the pivotal element `K ζ` instead of `K`:

* `twisted_loop_eq_eps`: has value `-[2]`, equal to the ε loop;
* `twisted_ev_hypercharge`: is invariant under any scalar `u` on `V` (with `ui` on `V^∨`), because
  it is still an ev closure and `ζ` commutes with scalars;
* `zeta_sq`, `zetaVV_eq_id`: `ζ` has order two and acts on `V ⊗ V` trivially, so it is a grading
  character (the parity `(-1)^{2j}`) and the twisted dimension is multiplicative:
  `twisted_dim_VV` gives `(-[2])^2 = [2]^2` on `V ⊗ V`;
* `twisted_trace_V`, `twisted_trace_VV`: the twist multiplies the trace of any operator on `V` by
  `-1` and on `V ⊗ V` by `+1`. So it is global: every closure of an odd number of `V` strands
  flips sign, including the N13 Markov trace on `V` (the Kauffman `δ = -A² - A⁻²` convention against
  the Jones `+[2]` one).

What this does and does not settle. It removes the hypercharge tension: `σ = -1` no longer needs
an ε pairing on a hypercharged loop. It does not derive `σ = -1`: choosing the twisted pivotal
structure is a premise, as choosing the ε closure was. Its cost is now explicit: the same choice
flips every odd-strand trace in the corpus.

Over a commutative ring, inverses as explicit witnesses, no `sorry`, no empirical input.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VevPivotalTwist

open QOU.StandardModel.VevDoubletLoopClosure

variable {R : Type*} [CommRing R]

/-- The central element `-1` of the doublet group, acting on `V`. -/
def zeta : V R → V R := fun v => -v

/-- The twisted pivotal element `K ζ`. -/
def Ktw (q qi : R) : V R → V R := Kpiv q qi ∘ zeta

/-- Trace of an operator on `V` in the standard basis. -/
def trV (f : V R → V R) : R := ∑ i, entry f i i

/-- `ζ` has order two. -/
theorem zeta_sq : (zeta ∘ zeta : V R → V R) = id := by
  funext v; simp [zeta]

/-- `ζ` commutes with every scalar, in particular with hypercharge. -/
theorem zeta_smul (u : R) (v : V R) : zeta (u • v) = u • zeta v := by
  funext i; simp [zeta]

/-- **The twisted closure of `V` is the ε loop:** `trV (K ζ) = -[2] = loopEps`. -/
theorem twisted_loop_eq_eps (q qi : R) : trV (Ktw q qi) = loopEps q qi := by
  rw [eps_loop]
  simp [trV, entry, Ktw, Kpiv, zeta, Fin.sum_univ_two, Pi.single_apply]
  ring

/-- The twist multiplies the trace of any operator on `V` by `-1`. -/
theorem twisted_trace_V (f : V R → V R) (hf : ∀ v, f (-v) = -f v) :
    trV (f ∘ zeta) = -trV f := by
  simp only [trV, entry, Function.comp, zeta]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have : (-(Pi.single i (1 : R)) : V R) = -Pi.single i 1 := rfl
  rw [hf]; rfl

/-- The ev closure of an operator `f` on `V`, taken with a pivotal element `P`, conjugated by a
hypercharge scalar `u` on `V` and its inverse `ui` on `V^∨`. -/
def evClosure (P f : V R → V R) (u ui : R) : R :=
  trV (fun v => u • P (f (ui • v)))

/-- **The twisted ev closure is hypercharge invariant.** For any pivotal element commuting with
scalars, conjugating by `u` and `ui = u⁻¹` leaves the closure unchanged. Applies to `K ζ`. -/
theorem twisted_ev_hypercharge (q qi u ui : R) (hu : u * ui = 1)
    (f : V R → V R) (hf : ∀ (c : R) v, f (c • v) = c • f v) :
    evClosure (Ktw q qi) f u ui = trV (Ktw q qi ∘ f) := by
  simp only [evClosure, trV, entry, Function.comp, hf]
  refine Finset.sum_congr rfl fun i _ => ?_
  have hK : ∀ (c : R) v, Ktw q qi (c • v) = c • Ktw q qi v := by
    intro c v; funext j; fin_cases j <;> simp [Ktw, Kpiv, zeta] <;> ring
  rw [hK]
  simp only [Pi.smul_apply, smul_eq_mul]
  linear_combination (Ktw q qi (f (Pi.single i 1)) i) * hu

/-- `ζ ⊗ ζ` on `V ⊗ V`. -/
def zetaVV : VV R → VV R := fun w ab => (-1 : R) * (-1) * w ab

/-- **`ζ` acts trivially on `V ⊗ V`**, so the twist is a grading character. -/
theorem zetaVV_eq_id : (zetaVV : VV R → VV R) = id := by
  funext w ab; simp [zetaVV]

/-- Trace of an operator on `V ⊗ V` in the basis `11, 12, 21, 22`. -/
def trVV (g : VV R → VV R) : R := ∑ a, ∑ b, g (Pi.single (a, b) 1) (a, b)

/-- The twist leaves the trace of any operator on `V ⊗ V` unchanged. -/
theorem twisted_trace_VV (g : VV R → VV R) : trVV (g ∘ zetaVV) = trVV g := by
  rw [zetaVV_eq_id]; rfl

/-- `K ⊗ K` on `V ⊗ V`. -/
def KK (q qi : R) : VV R → VV R := fun w ab =>
  (if ab.1 = 0 then q else qi) * (if ab.2 = 0 then q else qi) * w ab

/-- **The twisted dimension is multiplicative:** the twisted closure of `V ⊗ V` is
`[2]^2 = (-[2])^2`. -/
theorem twisted_dim_VV (q qi : R) :
    trVV (KK q qi ∘ zetaVV) = (-(q + qi)) ^ 2 := by
  rw [twisted_trace_VV]
  simp [trVV, KK, Fin.sum_univ_two]
  ring

/-! ## Can the twist be scoped to the Higgs?

A pivotal twist is an element of `Aut_⊗(id)`: a natural family of scalars `c_X`, one per object. -/

/-- **Naturality pins the twist on an object.** If a nonzero vector of `X` is sent by a natural
map into `Y`, and the twist acts on `X` and `Y` by scalars `cX`, `cY` that commute with the map,
then `cX = cY` (given cancellation by that image vector). So the Higgs loop and the N13 strand
receive the same sign whenever they are the same object: a twist cannot be restricted to a sector
of one object. -/
theorem natural_twist_same_object (cX cY : R) (f : V R → V R)
    (hf : ∀ (c : R) v, f (c • v) = c • f v) (v : V R) (i : Fin 2)
    (hreg : ∀ x : R, x * f v i = 0 → x = 0)
    (hnat : cY • f v = f (cX • v)) : cX = cY := by
  rw [hf] at hnat
  have h := congrFun hnat i
  simp only [Pi.smul_apply, smul_eq_mul] at h
  have := hreg (cX - cY) (by linear_combination -h)
  linear_combination this

/-- **A hypercharge twist separates objects only through their hypercharge ratio.** A twist by a
hypercharge element acts on an object of hypercharge `y` by `u ^ y`. If it gives the Higgs
(`y_H`) the sign `-1`, it gives an object of hypercharge `m * y_H` the sign `(-1) ^ m`. -/
theorem hypercharge_twist_sign (u : R) (yH m : ℕ) (hH : u ^ yH = -1) :
    u ^ (m * yH) = (-1) ^ m := by
  rw [mul_comm, pow_mul, hH]

/-- So the N13 strand keeps its `+` sign under a twist that gives the Higgs `-1` exactly when its
hypercharge is an even multiple of `y_H` (including `0`). -/
theorem hypercharge_twist_keeps_even (u : R) (yH k : ℕ) (hH : u ^ yH = -1) :
    u ^ ((2 * k) * yH) = 1 := by
  rw [hypercharge_twist_sign u yH (2 * k) hH, pow_mul]; norm_num

/-- An odd multiple, in particular the same hypercharge, gets the Higgs sign. -/
theorem hypercharge_twist_odd (u : R) (yH k : ℕ) (hH : u ^ yH = -1) :
    u ^ ((2 * k + 1) * yH) = -1 := by
  rw [hypercharge_twist_sign u yH (2 * k + 1) hH, pow_succ, pow_mul]; norm_num

/-- **With the corpus hypercharges the Higgs and the doublet strand have the same hypercharge.**
The anomaly relation `2 y_V + 3 y_W = 0` and the N12 assignment `y_H = 3 (y_V + y_W)` give
`y_H = y_V`. Both are doublets, so every central element of the doublet-times-hypercharge group
acts on them by the same scalar, and no pivotal twist gives the Higgs loop `-[2]` while leaving the
N13 trace on `V` at `+[2]`. -/
theorem corpus_yH_eq_yV (yV yW yH : R) (hanom : 2 * yV + 3 * yW = 0)
    (hH : yH = 3 * (yV + yW)) : yH = yV := by
  linear_combination hH + hanom


/-! ## The quark strand `Q = V ⊗ W`

A pivotal twist is monoidal, so on `V ⊗ W` it acts by `c_V · c_W` and cannot be chosen separately on
the tensor. The Higgs is a summand of `Q ⊗ Q ⊗ Q` (doublet part from `V^⊗3 ⊇ V`, colour part from
`Λ³W = 1`, hypercharge `y_H = 3 y_Q`, N12), so naturality gives it the scalar of `Q ⊗ Q ⊗ Q`. -/

/-- **Monoidality plus naturality: `c_H = c_Q ^ 3`.** If the twist is monoidal on `Q ⊗ Q ⊗ Q` and
the Higgs is a summand of it, the Higgs gets the cube of the quark scalar. -/
theorem higgs_twist_eq_quark_cube (cQ cQQQ cH : R) (hmon : cQQQ = cQ * cQ * cQ)
    (hsummand : cH = cQQQ) : cH = cQ ^ 3 := by
  rw [hsummand, hmon]; ring

/-- **No twist separates the Higgs from the quark strand.** If the quark strand `Q = V ⊗ W` keeps
its `+` sign, so does the Higgs loop. So the vev loop cannot be `-[2]` while quark-strand traces
stay `+[2]`. -/
theorem higgs_twist_one_of_quark_one (cQ cH : R) (h : cH = cQ ^ 3) (hQ : cQ = 1) : cH = 1 := by
  rw [h, hQ]; ring

/-- **The same, for an explicit central element** `(a, ω, t)` of doublet centre, colour centre and
hypercharge phase per `y_Q`: it acts on `H` (doublet, colour singlet, hypercharge `3 y_Q`) by
`a · t³` and on `Q` by `a · ω · t`. With `a² = 1` and `ω³ = 1` these satisfy `c_H = c_Q³`; the
colour centre drops out. -/
theorem central_element_higgs_eq_quark_cube (a ω t : R) (ha : a ^ 2 = 1) (hω : ω ^ 3 = 1) :
    a * t ^ 3 = (a * ω * t) ^ 3 := by
  have : (a * ω * t) ^ 3 = (a ^ 2) * a * ω ^ 3 * t ^ 3 := by ring
  rw [this, ha, hω]; ring


/-- **No summand needed (any commutative `R`).** Over a ring where `2` or `6` (or `[3]_q!`) is not a
unit, `H` need not be a summand of `Q ⊗ Q ⊗ Q`; only a morphism `f : Q^⊗3 → H` exists (built from
the `ε` contraction and the determinant contraction `W^⊗3 → R`, both division-free). The determinant
contraction lands in `R`, so evaluating naturality `c_H · f x = f (c_{Q³} · x)` at one vector `x₀`
gives the ring equation `c_H · v = c_Q³ · v` for the value `v = f x₀ ∈ R`, with `c_{Q³} = c_Q³` by
monoidality. If `v` is not a zero divisor (the determinant contraction hits `1`), this forces
`c_H = c_Q ^ 3`. Stated over the ring, after the evaluation. -/
theorem higgs_twist_eq_quark_cube_of_map (cQ cH v : R)
    (hnat : cH * v = cQ ^ 3 * v) (hreg : ∀ r : R, r * v = 0 → r = 0) : cH = cQ ^ 3 := by
  have : (cH - cQ ^ 3) * v = 0 := by rw [sub_mul, hnat, sub_self]
  exact sub_eq_zero.mp (hreg _ this)

end QOU.StandardModel.VevPivotalTwist
