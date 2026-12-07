import QOU.Information.QuantumPressureWellFormed
import QOU.FluidDynamics.FieldSumPressure
import Mathlib.RingTheory.DividedPowers.Basic

/-!
# The interacting quantum partition function and its link to the field-sum pressure

`def:quantum-pressure`, as made well formed in `QOU.Information.QuantumPressureWellFormed`,
has independent knots: `Z_N(U) = γ_N(|U| z)`, which gives nothing beyond `PV = NT`. This file
adds the pair energy `Jᵀ G J` of the field-sum pressure (`QOU.FluidDynamics.FieldSumPressure`,
`G = (−Δ + m²)⁻¹`) and proves, with no Gaussian hypothesis, that the one-site volume step of
the interacting partition function is governed by the field-sum pressure at the added site.

Everything is ring-first. Data, over a commutative ring `R` with divided powers `γ` on an ideal
`I` (owner rulings 2026-11-29, 2026-12-03: divided powers until the archimedean layer):

* a finite set `V` of sites and a finite set `S` of one-fibre knot states;
* a traced weight `w s = tr_M(b_s) ∈ I` and a charge `e s ∈ R` for each state;
* a symmetric propagator `G : Matrix V V R` with entries in `I` (in the network, the Green's
  function of `−Δ + m²`).

A configuration of `N` knots is an element of `Sym (V × S) N`, a multiset of `N` (site, state)
labels: this is `Conf_N(U) = (U × S)^N` up to permutation of the knots. Its source is
`J_k(x) = Σ_s (number of knots at (x, s)) · e s`, its pair energy is `E(k) = J_kᵀ G J_k`, and its
Boltzmann weight is the divided-power exponential series `exp_γ(−E(k)) = Σ_n γ_n(−E(k)) Xⁿ`
in the coupling `X` (at the archimedean layer `X = β/2`, since the physical energy is `½ JᵀGJ`).

The interacting partition function is
`Z_N = Σ_{k ∈ Conf_N} (Π_{(x,s)} γ_{k(x,s)}(w s)) · exp_γ(−E(k))`,
a divided-power sum: no factorial is inverted.

Proved (sorry-free):
* `boltz_add`, `boltz_sum` — the Boltzmann series is multiplicative, so the weight of a
  configuration is the product over pairs of sites of `exp_γ(−J_x G_{xy} J_y)`.
* `interactingZ_free`, `interactingZ_free_eq_partitionZ`, `pairZ_zero` — with zero pair energy,
  `Z_N = γ_N(|V| z)`: the independent-knot partition function `partitionZ` of
  `def:quantum-pressure` is recovered.
* `pairEnergy_of_solve` — if `L X = J` and `G L = 1`, then `Jᵀ G J = J·X`: source times
  field-sum pressure.
* `pairEnergy_add_single` — the field-sum pressure `P = G J` is the source derivative of the
  pair energy: adding charge `a` at `y` adds `2a P_y + a² G_yy`.
* `insertion_energy` — **the exact link.** Add one site `v` with coupling `b`, diagonal `d` and
  charge `J_v`. With `A φ = J`, `A w = b`, the Schur pivot `s = d − b·w`, and `(X, x_v)` the
  field-sum pressure of the enlarged network, `s x_v = J_v − b·φ` and
  `J·X + J_v x_v = J·φ + s x_v²`. Division-free, and no Gaussian integral enters.
* `insertion_boltz` — hence the Boltzmann weight of every configuration on the enlarged region
  is its weight on the old region times `exp_γ(−s x_v²)`.
* `interactingZ_step` — and the partition function on the enlarged region is the sum over its
  configurations of the old-region weight times `exp_γ(−s x_v²)`, `x_v` the field-sum pressure
  of that configuration at the added site.

What is NOT claimed: no value of any weight, charge, temperature or propagator; no logarithm
(the free energy and the volume derivative are archimedean, as in `IdealGasFreeEnergy.lean`).
-/

set_option autoImplicit false

namespace QOU.Information.InteractingQuantumPressure

open Finset Matrix PowerSeries

/-! ## §1 The Boltzmann series -/

section Boltz

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)

/-- The Boltzmann series of an energy `E`: the divided-power exponential `exp_γ(−E X)`. -/
noncomputable def boltz (E : R) : PowerSeries R := hI.exp (-E)

/-- The Boltzmann series of zero energy is `1`. -/
theorem boltz_zero : boltz hI 0 = 1 := by
  ext n
  by_cases h : n = 0
  · subst h; simp [boltz, DividedPowers.exp, hI.dpow_zero I.zero_mem]
  · simp [boltz, DividedPowers.exp, coeff_one, h, hI.dpow_eval_zero h]

/-- Energies add, Boltzmann weights multiply. -/
theorem boltz_add {E E' : R} (hE : E ∈ I) (hE' : E' ∈ I) :
    boltz hI (E + E') = boltz hI E * boltz hI E' := by
  rw [boltz, neg_add, hI.exp_add (I.neg_mem hE) (I.neg_mem hE')]
  rfl

/-- The Boltzmann series of a finite sum of energies is the product of their series. -/
theorem boltz_sum {ι : Type*} (s : Finset ι) (E : ι → R) (hE : ∀ i ∈ s, E i ∈ I) :
    boltz hI (∑ i ∈ s, E i) = ∏ i ∈ s, boltz hI (E i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [boltz_zero]
  | insert a s ha ih =>
    rw [sum_insert ha, prod_insert ha,
      boltz_add hI (hE a (mem_insert_self a s))
        (I.sum_mem fun i hi => hE i (mem_insert_of_mem hi)),
      ih fun i hi => hE i (mem_insert_of_mem hi)]

end Boltz

/-! ## §2 Sources and the pair energy -/

section Energy

variable {R : Type*} [CommRing R] {V : Type*} [Fintype V] [DecidableEq V]

/-- The pair energy `Jᵀ G J` of a source `J`. -/
def pairEnergy (G : Matrix V V R) (J : V → R) : R := J ⬝ᵥ (G *ᵥ J)

omit [DecidableEq V] in
/-- The pair energy is the sum over ordered pairs of sites of `J_x G_xy J_y`. -/
theorem pairEnergy_eq_sum (G : Matrix V V R) (J : V → R) :
    pairEnergy G J = ∑ x, ∑ y, J x * G x y * J y := by
  simp only [pairEnergy, dotProduct, mulVec, mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-- **The field-sum pressure is the source derivative of the pair energy.** For symmetric `G`,
adding charge `a` at `y` adds `2 a (G J)_y + a² G_yy`. -/
theorem pairEnergy_add_single (G : Matrix V V R) (hG : Gᵀ = G) (J : V → R) (y : V) (a : R) :
    pairEnergy G (J + Pi.single y a) =
      pairEnergy G J + 2 * a * (G *ᵥ J) y + a ^ 2 * G y y := by
  have hsym : Pi.single y a ⬝ᵥ (G *ᵥ J) = J ⬝ᵥ (G *ᵥ Pi.single y a) := by
    rw [dotProduct_comm J, dotProduct_mulVec, ← mulVec_transpose, hG]
  have h1 : Pi.single y a ⬝ᵥ (G *ᵥ J) = a * (G *ᵥ J) y := by
    simp [single_dotProduct]
  have h2 : Pi.single y a ⬝ᵥ (G *ᵥ Pi.single y a) = a ^ 2 * G y y := by
    simp [single_dotProduct, mulVec_single, pow_two, mul_comm, mul_left_comm]
  simp only [pairEnergy, mulVec_add, add_dotProduct, dotProduct_add] at *
  rw [← hsym, h1, h2]
  ring

/-- If `X` is the field-sum pressure of `J`, `L X = J`, and `G` is a left inverse of `L`, the
pair energy is `J·X`: source times field-sum pressure. -/
theorem pairEnergy_of_solve (G L : Matrix V V R) (hGL : G * L = 1) (J X : V → R)
    (hX : L *ᵥ X = J) : pairEnergy G J = J ⬝ᵥ X := by
  rw [pairEnergy, ← hX, mulVec_mulVec, hGL, one_mulVec]

omit [DecidableEq V] in
/-- If the propagator has entries in `I`, every pair energy lies in `I`. -/
theorem pairEnergy_mem {I : Ideal R} (G : Matrix V V R) (hG : ∀ x y, G x y ∈ I) (J : V → R) :
    pairEnergy G J ∈ I := by
  rw [pairEnergy_eq_sum]
  exact I.sum_mem fun x _ => I.sum_mem fun y _ =>
    I.mul_mem_right _ (I.mul_mem_left _ (hG x y))

end Energy

/-! ## §3 The interacting partition function -/

section Partition

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)
variable {V : Type*} [Fintype V] [DecidableEq V] {S : Type*} [Fintype S] [DecidableEq S]

/-- The source of a configuration: at each site, the sum of the charges of the knots there. -/
def source (e : S → R) (k : Multiset (V × S)) (x : V) : R :=
  ∑ s, (Multiset.count (x, s) k : R) * e s

/-- The divided-power multiplicity weight `Π_{(x,s)} γ_{k(x,s)}(w s)` of a configuration. -/
def dpWeight (w : S → R) (k : Multiset (V × S)) : R :=
  ∏ i : V × S, hI.dpow (Multiset.count i k) (w i.2)

/-- **The interacting partition function** on `Conf_N(V)`: the divided-power sum over
configurations of `N` knots of the multiplicity weight times the Boltzmann series of an energy
`E` of the configuration. For the pair energy, `E k = pairEnergy G (source e k)`. -/
noncomputable def interactingZ (w : S → R) (E : Multiset (V × S) → R) (N : ℕ) : PowerSeries R :=
  ∑ k ∈ (univ : Finset (V × S)).sym N,
    PowerSeries.C (dpWeight hI w (k : Multiset (V × S))) * boltz hI (E k)

/-- The interacting partition function of the pair energy `Jᵀ G J`. -/
noncomputable def pairZ (w : S → R) (e : S → R) (G : Matrix V V R) (N : ℕ) : PowerSeries R :=
  interactingZ hI w (fun k => pairEnergy G (source e k)) N

/-- **Independent knots are recovered.** With zero energy, the interacting partition function
is `γ_N(|V| z)`, `z = Σ_s w s`: the partition function `partitionZ` of `def:quantum-pressure`. -/
theorem interactingZ_free (w : S → R) (hw : ∀ s, w s ∈ I) (N : ℕ) :
    interactingZ (V := V) hI w (fun _ => 0) N =
      PowerSeries.C (hI.dpow N ((Fintype.card V : R) * ∑ s, w s)) := by
  have hsum : (Fintype.card V : R) * ∑ s, w s = ∑ i ∈ (univ : Finset (V × S)), w i.2 := by
    rw [Fintype.sum_prod_type]; simp [Finset.sum_const, nsmul_eq_mul]
  rw [hsum, hI.dpow_sum (fun i _ => hw i.2), map_sum]
  simp only [interactingZ, boltz_zero, mul_one, dpWeight]

/-- **Agreement with `def:quantum-pressure`.** On `U` sites with traced weights `tr(b s)`, the
interacting partition function with zero energy is `partitionZ` of
`QOU.Information.QuantumPressureWellFormed`. -/
theorem interactingZ_free_eq_partitionZ {H : Type*} [AddCommGroup H] [Module R H]
    (tr : H →ₗ[R] R) (b : S → H) (hw : ∀ s, tr (b s) ∈ I) (N U : ℕ) :
    interactingZ (V := Fin U) hI (fun s => tr (b s)) (fun _ => 0) N =
      PowerSeries.C (QuantumPressureWellFormed.partitionZ hI tr b N U) := by
  rw [interactingZ_free hI _ hw, QuantumPressureWellFormed.partitionZ,
    IdealGasSiteCounting.dpPartition, QuantumPressureWellFormed.tracedFugacity_eq_sum,
    Fintype.card_fin]
  rfl

/-- With zero propagator the pair-energy partition function is the independent-knot one. -/
theorem pairZ_zero (w e : S → R) (hw : ∀ s, w s ∈ I) (N : ℕ) :
    pairZ hI w e (0 : Matrix V V R) N =
      PowerSeries.C (hI.dpow N ((Fintype.card V : R) * ∑ s, w s)) := by
  have : (fun k : Multiset (V × S) => pairEnergy (0 : Matrix V V R) (source e k)) =
      fun _ => 0 := by
    funext k; simp [pairEnergy]
  rw [pairZ, this, interactingZ_free hI w hw]

end Partition

/-! ## §4 The exact link: adding one site -/

section Insertion

variable {R : Type*} [CommRing R] {U : Type*} [Fintype U] [DecidableEq U]

/-- **The insertion identity.** Region block `A` (symmetric, with left inverse `M`), coupling `b`
of the new site `v`, diagonal `d`, charge `J_v` at `v`. Let `A φ = J`, `A w = b`, and let
`(X, x_v)` be the field-sum pressure of the enlarged network:
`A X + x_v b = J`, `b·X + d x_v = J_v`. With the Schur pivot `s = d − b·w`,
`s x_v = J_v − b·φ` and the pair energy of the enlarged source is
`J·X + J_v x_v = J·φ + s x_v²`. Division-free; no Gaussian integral enters. -/
theorem insertion_energy (A M : Matrix U U R) (hM : M * A = 1) (hA : Aᵀ = A)
    (b J φ w X : U → R) (d xv Jv : R)
    (hφ : A *ᵥ φ = J) (hw : A *ᵥ w = b)
    (h1 : A *ᵥ X + xv • b = J) (h2 : b ⬝ᵥ X + d * xv = Jv) :
    (d - b ⬝ᵥ w) * xv = Jv - b ⬝ᵥ φ ∧
      J ⬝ᵥ X + Jv * xv = J ⬝ᵥ φ + (d - b ⬝ᵥ w) * xv ^ 2 := by
  have hX : X = φ - xv • w := by
    have e : A *ᵥ X = A *ᵥ (φ - xv • w) := by
      rw [mulVec_sub, mulVec_smul, hφ, hw]; exact eq_sub_of_add_eq h1
    have := congrArg (M *ᵥ ·) e
    simpa [mulVec_mulVec, hM] using this
  have hJw : J ⬝ᵥ w = b ⬝ᵥ φ := by
    rw [← hφ, ← hw, dotProduct_comm (A *ᵥ w), dotProduct_mulVec, ← mulVec_transpose, hA,
      dotProduct_comm]
  have hs : (d - b ⬝ᵥ w) * xv = Jv - b ⬝ᵥ φ := by
    rw [hX, dotProduct_sub, dotProduct_smul, smul_eq_mul] at h2
    linear_combination h2
  refine ⟨hs, ?_⟩
  rw [hX, dotProduct_sub, dotProduct_smul, smul_eq_mul, hJw]
  linear_combination (-xv) * hs

variable {I : Ideal R} (hI : DividedPowers I)

/-- **The Boltzmann weight of the enlarged source** is the old weight times `exp_γ(−s x_v²)`. -/
theorem insertion_boltz (A M : Matrix U U R) (hM : M * A = 1) (hA : Aᵀ = A)
    (b J φ w X : U → R) (d xv Jv : R)
    (hφ : A *ᵥ φ = J) (hw : A *ᵥ w = b)
    (h1 : A *ᵥ X + xv • b = J) (h2 : b ⬝ᵥ X + d * xv = Jv)
    (hE : J ⬝ᵥ φ ∈ I) (hs : d - b ⬝ᵥ w ∈ I) :
    boltz hI (J ⬝ᵥ X + Jv * xv) = boltz hI (J ⬝ᵥ φ) * boltz hI ((d - b ⬝ᵥ w) * xv ^ 2) := by
  rw [(insertion_energy A M hM hA b J φ w X d xv Jv hφ hw h1 h2).2,
    boltz_add hI hE (I.mul_mem_right _ hs)]

end Insertion

/-! ## §5 The one-site step of the interacting partition function -/

section Step

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)
variable {U : Type*} [Fintype U] [DecidableEq U] {S : Type*} [Fintype S] [DecidableEq S]

/-- **The one-site volume step, exactly.** Let `A` be the region block of `U` (symmetric, with a
left inverse) and `A'` that of `U ∪ {v}` = `Option U`, given by `b` and `d`. For each
configuration `k` on the enlarged region, let `J_k` and `J_k(v)` be its sources on `U` and at
`v`, `φ_k = A⁻¹ J_k` its field-sum pressure on the old region, and `(X_k, x_v(k))` the field-sum
pressure of the enlarged network. Then the interacting partition function on `U ∪ {v}` is the
sum over its configurations of the old-region Boltzmann series of `J_k·φ_k` times
`exp_γ(−s x_v(k)²)`: a function of the field-sum pressure at the added site alone. -/
theorem interactingZ_step (A M : Matrix U U R) (hM : M * A = 1) (hA : Aᵀ = A)
    (b w : U → R) (d : R) (hw : A *ᵥ w = b) (hs : d - b ⬝ᵥ w ∈ I)
    (wt : S → R) (J : Multiset (Option U × S) → U → R) (Jv : Multiset (Option U × S) → R)
    (φ X : Multiset (Option U × S) → U → R) (xv : Multiset (Option U × S) → R)
    (hφ : ∀ k, A *ᵥ φ k = J k)
    (h1 : ∀ k, A *ᵥ X k + xv k • b = J k) (h2 : ∀ k, b ⬝ᵥ X k + d * xv k = Jv k)
    (hE : ∀ k, J k ⬝ᵥ φ k ∈ I) (N : ℕ) :
    interactingZ hI wt (fun k => J k ⬝ᵥ X k + Jv k * xv k) N =
      ∑ k ∈ (univ : Finset (Option U × S)).sym N,
        PowerSeries.C (dpWeight hI wt (k : Multiset (Option U × S))) *
          (boltz hI (J k ⬝ᵥ φ k) * boltz hI ((d - b ⬝ᵥ w) * xv k ^ 2)) := by
  unfold interactingZ
  refine sum_congr rfl fun k _ => ?_
  rw [insertion_boltz hI A M hM hA b (J k) (φ k) w (X k) d (xv k) (Jv k) (hφ k) hw (h1 k) (h2 k)
    (hE k) hs]

end Step

end QOU.Information.InteractingQuantumPressure
