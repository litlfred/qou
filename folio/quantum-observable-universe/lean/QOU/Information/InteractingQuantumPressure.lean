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
* a symmetric propagator kernel `G : V → V → R` with entries in `I` (in the network, the Green's
  function of `−Δ + m²`).

A configuration of `N` knots is an element of `Sym (V × S) N`, a multiset of `N` (site, state)
labels: this is `Conf_N(U) = (U × S)^N` up to permutation of the knots. Its source is
`J_k(x) = Σ_s (number of knots at (x, s)) · e s`, its pair energy is `E(k) = Σ_{x,y} J_k(x) G(x,y) J_k(y)`, and its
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
* `pairEnergy_of_solve` — if `Σ_z L(y,z) X(z) = J(y)` and `Σ_y G(x,y) L(y,z) = δ_{xz}`, then
  the pair energy is `J·X`: source times field-sum pressure.
* `pairEnergy_add_single` — the field-sum pressure `P = G J` is the source derivative of the
  pair energy: adding charge `a` at `y` adds `2a P_y + a² G_yy`.
* `insertion_energy` — **the exact link.** Add one site `v` with coupling `b`, diagonal `d` and
  charge `J_v`. The region block `A` is an additive operator on sources, self-adjoint for the
  dot product, `R`-homogeneous and with a left inverse. With `A φ = J`, `A w = b`, the Schur pivot `s = d − b·w`, and `(X, x_v)` the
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

open Finset PowerSeries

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
theorem boltz_sum {ι : Type*} [DecidableEq ι] (s : Finset ι) (E : ι → R)
    (hE : ∀ i ∈ s, E i ∈ I) :
    boltz hI (∑ i ∈ s, E i) = ∏ i ∈ s, boltz hI (E i) := by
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

variable {R : Type*} [CommRing R] {V : Type*} [Fintype V]

/-- The dot product `u·v = Σ_x u x v x` of two sources. -/
def dot (u v : V → R) : R := ∑ x, u x * v x

/-- The field `(G J)_y = Σ_x G(y,x) J(x)` of a source `J` under a kernel `G`. -/
def field (G : V → V → R) (J : V → R) (y : V) : R := ∑ x, G y x * J x

/-- The pair energy `Σ_{x,y} J x G(x,y) J y` of a source `J`. -/
def pairEnergy (G : V → V → R) (J : V → R) : R := ∑ x, ∑ y, J x * G x y * J y

/-- The pair energy is the source dotted with its field. -/
theorem pairEnergy_eq_dot (G : V → V → R) (J : V → R) :
    pairEnergy G J = dot J (field G J) := by
  simp only [pairEnergy, dot, field, mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

theorem dot_comm (u v : V → R) : dot u v = dot v u := by
  simp only [dot]; exact sum_congr rfl fun _ _ => mul_comm _ _

theorem dot_add (u v v' : V → R) : dot u (v + v') = dot u v + dot u v' := by
  simp only [dot, Pi.add_apply, mul_add, sum_add_distrib]

theorem dot_sub (u v v' : V → R) : dot u (v - v') = dot u v - dot u v' := by
  simp only [dot, Pi.sub_apply, mul_sub, sum_sub_distrib]

theorem dot_smul (u v : V → R) (c : R) : dot u (c • v) = c * dot u v := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, mul_sum]
  exact sum_congr rfl fun _ _ => by ring

/-- **The field-sum pressure is the source derivative of the pair energy.** For a symmetric
kernel `G`, adding charge `a` at `y` adds `2 a (G J)_y + a² G(y,y)`. -/
theorem pairEnergy_add_single [DecidableEq V] (G : V → V → R) (hG : ∀ x y, G x y = G y x)
    (J : V → R) (y : V) (a : R) :
    pairEnergy G (fun x => J x + if x = y then a else 0) =
      pairEnergy G J + 2 * a * field G J y + a ^ 2 * G y y := by
  have hexp : ∀ x z, (J x + if x = y then a else 0) * G x z * (J z + if z = y then a else 0) =
      J x * G x z * J z + (if x = y then a * G y z * J z else 0) +
        (if z = y then a * G y x * J x else 0) +
        (if x = y then (if z = y then a ^ 2 * G y y else 0) else 0) := by
    intro x z
    by_cases hx : x = y <;> by_cases hz : z = y
    · subst hx; subst hz; simp only [if_true]; ring
    · subst hx; simp only [if_true, hz, if_false]; ring
    · subst hz; simp only [if_true, hx, if_false]; rw [hG x]; ring
    · simp only [hx, hz, if_false]; ring
  simp only [pairEnergy, hexp, sum_add_distrib, sum_ite_eq', mem_univ, if_true, field]
  have h2 : (∑ x, ∑ z, if x = y then a * G y z * J z else 0) = ∑ z, a * G y z * J z := by
    rw [sum_comm]; simp
  have h3 : (∑ x, ∑ z, if x = y then (if z = y then a ^ 2 * G y y else 0) else 0) =
      a ^ 2 * G y y := by
    rw [sum_comm]; simp
  have hs : ∑ z, a * G y z * J z = a * ∑ z, G y z * J z := by
    rw [mul_sum]; exact sum_congr rfl fun _ _ => mul_assoc _ _ _
  rw [h2, h3, hs]
  ring

/-- If `X` is the field-sum pressure of `J`, `Σ_z L(y,z) X z = J y`, and `G` is a left inverse
of `L`, `Σ_y G(x,y) L(y,z) = δ_{xz}`, the pair energy is `J·X`: source times field-sum
pressure. -/
theorem pairEnergy_of_solve [DecidableEq V] (G L : V → V → R)
    (hGL : ∀ x z, ∑ y, G x y * L y z = if x = z then 1 else 0)
    (J X : V → R) (hX : ∀ y, ∑ z, L y z * X z = J y) : pairEnergy G J = dot J X := by
  rw [pairEnergy_eq_dot]
  -- `field G J x = Σ_y G x y J y = Σ_y G x y Σ_z L y z X z = Σ_z δ_{xz} X z = X x`
  have hf : ∀ x, field G J x = X x := by
    intro x
    simp only [field, ← hX, mul_sum]
    rw [sum_comm]
    have : ∀ z, ∑ y, G x y * (L y z * X z) = (if x = z then 1 else 0) * X z := by
      intro z; rw [← hGL x z, sum_mul]; exact sum_congr rfl fun _ _ => by ring
    simp only [this, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
  simp only [dot, hf]

/-- If the propagator has entries in `I`, every pair energy lies in `I`. -/
theorem pairEnergy_mem {I : Ideal R} (G : V → V → R) (hG : ∀ x y, G x y ∈ I) (J : V → R) :
    pairEnergy G J ∈ I := by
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

/-- The interacting partition function of the pair energy. -/
noncomputable def pairZ (w : S → R) (e : S → R) (G : V → V → R) (N : ℕ) : PowerSeries R :=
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
theorem interactingZ_free_eq_partitionZ {H : Type*} [AddCommGroup H]
    (tr : H →+ R) (b : S → H) (hw : ∀ s, tr (b s) ∈ I) (N U : ℕ) :
    interactingZ (V := Fin U) hI (fun s => tr (b s)) (fun _ => 0) N =
      PowerSeries.C (QuantumPressureWellFormed.partitionZ hI tr b N U) := by
  rw [interactingZ_free hI _ hw, QuantumPressureWellFormed.partitionZ,
    IdealGasSiteCounting.dpPartition, QuantumPressureWellFormed.tracedFugacity_eq_sum,
    Fintype.card_fin]
  rfl

/-- With zero propagator the pair-energy partition function is the independent-knot one. -/
theorem pairZ_zero (w e : S → R) (hw : ∀ s, w s ∈ I) (N : ℕ) :
    pairZ hI w e (fun _ _ : V => (0 : R)) N =
      PowerSeries.C (hI.dpow N ((Fintype.card V : R) * ∑ s, w s)) := by
  have : (fun k : Multiset (V × S) => pairEnergy (fun _ _ : V => (0 : R)) (source e k)) =
      fun _ => 0 := by
    funext k; simp [pairEnergy]
  rw [pairZ, this, interactingZ_free hI w hw]

end Partition

/-! ## §4 The exact link: adding one site -/

section Insertion

variable {R : Type*} [CommRing R] {U : Type*} [Fintype U]

/-- **The insertion identity.** The region block is an additive operator `A` on sources,
`R`-homogeneous, self-adjoint for the dot product, with a left inverse `M`; `b` is the coupling
of the new site `v`, `d` its diagonal, `J_v` its charge. Let `A φ = J`, `A w = b`, and let
`(X, x_v)` be the field-sum pressure of the enlarged network:
`A X + x_v b = J`, `b·X + d x_v = J_v`. With the Schur pivot `s = d − b·w`,
`s x_v = J_v − b·φ` and the pair energy of the enlarged source is
`J·X + J_v x_v = J·φ + s x_v²`. Division-free; no Gaussian integral enters. -/
theorem insertion_energy (A : (U → R) →+ (U → R)) (M : (U → R) → (U → R))
    (hM : ∀ v, M (A v) = v) (hAs : ∀ (c : R) v, A (c • v) = c • A v)
    (hA : ∀ u v, dot u (A v) = dot (A u) v)
    (b J φ w X : U → R) (d xv Jv : R)
    (hφ : A φ = J) (hw : A w = b)
    (h1 : A X + xv • b = J) (h2 : dot b X + d * xv = Jv) :
    (d - dot b w) * xv = Jv - dot b φ ∧
      dot J X + Jv * xv = dot J φ + (d - dot b w) * xv ^ 2 := by
  have hX : X = φ - xv • w := by
    have e : A X = A (φ - xv • w) := by
      rw [map_sub, hAs, hφ, hw]; exact eq_sub_of_add_eq h1
    have := congrArg M e
    rwa [hM, hM] at this
  have hJw : dot J w = dot b φ := by
    rw [← hφ, ← hw, ← hA, dot_comm]
  have hs : (d - dot b w) * xv = Jv - dot b φ := by
    rw [hX, dot_sub, dot_smul] at h2
    linear_combination h2
  refine ⟨hs, ?_⟩
  rw [hX, dot_sub, dot_smul, hJw]
  linear_combination (-xv) * hs

variable {I : Ideal R} (hI : DividedPowers I)

/-- **The Boltzmann weight of the enlarged source** is the old weight times `exp_γ(−s x_v²)`. -/
theorem insertion_boltz (A : (U → R) →+ (U → R)) (M : (U → R) → (U → R))
    (hM : ∀ v, M (A v) = v) (hAs : ∀ (c : R) v, A (c • v) = c • A v)
    (hA : ∀ u v, dot u (A v) = dot (A u) v)
    (b J φ w X : U → R) (d xv Jv : R)
    (hφ : A φ = J) (hw : A w = b)
    (h1 : A X + xv • b = J) (h2 : dot b X + d * xv = Jv)
    (hE : dot J φ ∈ I) (hs : d - dot b w ∈ I) :
    boltz hI (dot J X + Jv * xv) = boltz hI (dot J φ) * boltz hI ((d - dot b w) * xv ^ 2) := by
  rw [(insertion_energy A M hM hAs hA b J φ w X d xv Jv hφ hw h1 h2).2,
    boltz_add hI hE (I.mul_mem_right _ hs)]

end Insertion

/-! ## §5 The one-site step of the interacting partition function -/

section Step

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)
variable {U : Type*} [Fintype U] [DecidableEq U] {S : Type*} [Fintype S] [DecidableEq S]

/-- **The one-site volume step, exactly.** Let `A` be the region block of `U` (an additive,
`R`-homogeneous, self-adjoint operator on sources with a left inverse) and `A'` that of
`U ∪ {v}` = `Option U`, given by `b` and `d`. For each configuration `k` on the enlarged
region, let `J_k` and `J_k(v)` be its sources on `U` and at `v`, `φ_k` with `A φ_k = J_k` its
field-sum pressure on the old region, and `(X_k, x_v(k))` the field-sum pressure of the
enlarged network. Then the interacting partition function on `U ∪ {v}` is the sum over its
configurations of the old-region Boltzmann series of `J_k·φ_k` times `exp_γ(−s x_v(k)²)`: a
function of the field-sum pressure at the added site alone. -/
theorem interactingZ_step (A : (U → R) →+ (U → R)) (M : (U → R) → (U → R))
    (hM : ∀ v, M (A v) = v) (hAs : ∀ (c : R) v, A (c • v) = c • A v)
    (hA : ∀ u v, dot u (A v) = dot (A u) v)
    (b w : U → R) (d : R) (hw : A w = b) (hs : d - dot b w ∈ I)
    (wt : S → R) (J : Multiset (Option U × S) → U → R) (Jv : Multiset (Option U × S) → R)
    (φ X : Multiset (Option U × S) → U → R) (xv : Multiset (Option U × S) → R)
    (hφ : ∀ k, A (φ k) = J k)
    (h1 : ∀ k, A (X k) + xv k • b = J k) (h2 : ∀ k, dot b (X k) + d * xv k = Jv k)
    (hE : ∀ k, dot (J k) (φ k) ∈ I) (N : ℕ) :
    interactingZ hI wt (fun k => dot (J k) (X k) + Jv k * xv k) N =
      ∑ k ∈ (univ : Finset (Option U × S)).sym N,
        PowerSeries.C (dpWeight hI wt (k : Multiset (Option U × S))) *
          (boltz hI (dot (J k) (φ k)) * boltz hI ((d - dot b w) * xv k ^ 2)) := by
  unfold interactingZ
  refine sum_congr rfl fun k _ => ?_
  rw [insertion_boltz hI A M hM hAs hA b (J k) (φ k) w (X k) d (xv k) (Jv k) (hφ k) hw (h1 k)
    (h2 k) (hE k) hs]

end Step
section EveryItem

variable {R : Type*} [CommRing R] {I : Ideal R} (hI : DividedPowers I)
variable {V U S : Type*} [Fintype V] [DecidableEq V] [Fintype U] [DecidableEq U] [Fintype S]
  [DecidableEq S]

/-- The field of a source under a right inverse `G` of a kernel `L` solves `L X = J`. -/
theorem solve_field (L G : V → V → R) (h : ∀ x z, ∑ y, L x y * G y z = if x = z then 1 else 0)
    (J : V → R) (x : V) : ∑ y, L x y * field G J y = J x := by
  simp only [field, mul_sum]
  rw [sum_comm]
  calc ∑ z, ∑ y, L x y * (G y z * J z) = ∑ z, (if x = z then 1 else 0) * J z :=
        sum_congr rfl fun z _ => by
          rw [← h x z, sum_mul]; exact sum_congr rfl fun _ _ => by ring
    _ = J x := by simp

/-- A kernel as an additive operator on sources. -/
def kernelOp (L : U → U → R) : (U → R) →+ (U → R) where
  toFun v := field L v
  map_zero' := by funext x; simp [field]
  map_add' u v := by funext x; simp [field, mul_add, sum_add_distrib]

/-- **Adding one site to the network, for the pair energy itself.** `L` is the symmetric kernel of
the region and `G` its two-sided inverse; `b` and `d` border it, and `G'` is a right inverse of the
bordered kernel. The partition function of `G'` on `U ∪ {v}` is the sum over configurations of the
Boltzmann series of the old region times that of `s x_v²`. -/
theorem pairZ_add_site (L G : U → U → R) (hL : ∀ x y, L x y = L y x)
    (hLG : ∀ x z, ∑ y, L x y * G y z = if x = z then 1 else 0)
    (hGL : ∀ x z, ∑ y, G x y * L y z = if x = z then 1 else 0)
    (b : U → R) (d : R) (G' : Option U → Option U → R)
    (h1 : ∀ x z, ∑ y, L x y * G' (some y) z + G' none z * b x = if some x = z then 1 else 0)
    (h2 : ∀ z, ∑ y, b y * G' (some y) z + d * G' none z = if none = z then 1 else 0)
    (hG : ∀ x y, G x y ∈ I) (hs : d - pairEnergy G b ∈ I) (wt e : S → R) (N : ℕ) :
    pairZ hI wt e G' N =
      ∑ k ∈ (univ : Finset (Option U × S)).sym N,
        PowerSeries.C (dpWeight hI wt (k : Multiset (Option U × S))) *
          (boltz hI (pairEnergy G (fun u => source e (k : Multiset (Option U × S)) (some u))) *
            boltz hI ((d - pairEnergy G b) *
              field G' (source e (k : Multiset (Option U × S))) none ^ 2)) := by
  have hinv : ∀ v : U → R, field G (field L v) = v := fun v => by
    funext x
    exact solve_field G L hGL v x
  have hsm : ∀ (c : R) (v : U → R), field L (c • v) = c • field L v := fun c v => by
    funext x
    simp only [field, Pi.smul_apply, smul_eq_mul, mul_sum]
    exact sum_congr rfl fun _ _ => by ring
  have hsa : ∀ u v : U → R, dot u (field L v) = dot (field L u) v := fun u v => by
    simp only [dot, field, mul_sum, sum_mul]
    rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by rw [hL y x]; ring
  have hsol : ∀ v : U → R, field L (field G v) = v := fun v => by
    funext x
    exact solve_field L G hLG v x
  have key := interactingZ_step hI (kernelOp L) (field G) hinv hsm hsa b (field G b) d (hsol b)
    (by rw [← pairEnergy_eq_dot]; exact hs) wt (fun k u => source e k (some u))
    (fun k => source e k none) (fun k => field G fun u => source e k (some u))
    (fun k u => field G' (source e k) (some u)) (fun k => field G' (source e k) none)
    (fun k => hsol _)
    (fun k => by
      funext x
      change ∑ y, L x y * field G' (source e k) (some y) + field G' (source e k) none * b x = _
      simp only [field, mul_sum, sum_mul]
      rw [sum_comm, ← sum_add_distrib]
      calc _ = ∑ z, (if some x = z then 1 else 0) * source e k z :=
            sum_congr rfl fun z _ => by
              rw [← h1 x z, add_mul, sum_mul]
              congr 1
              · exact sum_congr rfl fun _ _ => by ring
              · ring
        _ = _ := by simp)
    (fun k => by
      simp only [dot, field, mul_sum]
      rw [sum_comm, ← sum_add_distrib]
      calc _ = ∑ z, (if none = z then 1 else 0) * source e k z :=
            sum_congr rfl fun z _ => by
              rw [← h2 z, add_mul, sum_mul]
              congr 1
              · exact sum_congr rfl fun _ _ => by ring
              · ring
        _ = _ := by simp)
    (fun k => by rw [← pairEnergy_eq_dot]; exact pairEnergy_mem G hG _) N
  simp only [← pairEnergy_eq_dot] at key
  rw [← key, pairZ]
  congr 1
  funext k
  rw [pairEnergy_eq_dot, dot, Fintype.sum_option]
  exact add_comm _ _

/-- **Every item of the proposition on the interacting quantum pressure.** -/
theorem pressure_every_item :
    ((∀ E ∈ I, ∀ E' ∈ I, boltz hI (E + E') = boltz hI E * boltz hI E') ∧
      ∀ (G : V → V → R), (∀ x y, G x y ∈ I) → ∀ J : V → R,
        boltz hI (pairEnergy G J) = ∏ p : V × V, boltz hI (J p.1 * G p.1 p.2 * J p.2)) ∧
    ((∀ (w e : S → R), (∀ s, w s ∈ I) → ∀ N : ℕ,
        pairZ hI w e (fun _ _ : V => (0 : R)) N =
          PowerSeries.C (hI.dpow N ((Fintype.card V : R) * ∑ s, w s))) ∧
      ∀ {H : Type*} [AddCommGroup H] (tr : H →+ R) (b : S → H) (e : S → R),
        (∀ s, tr (b s) ∈ I) → ∀ N n : ℕ,
        pairZ hI (fun s => tr (b s)) e (fun _ _ : Fin n => (0 : R)) N =
          PowerSeries.C (QuantumPressureWellFormed.partitionZ hI tr b N n)) ∧
    ((∀ (G : V → V → R), (∀ x y, G x y = G y x) → ∀ (J : V → R) (y : V) (a : R),
        pairEnergy G (fun x => J x + if x = y then a else 0) =
          pairEnergy G J + 2 * a * field G J y + a ^ 2 * G y y) ∧
      ∀ (G L : V → V → R), (∀ x z, ∑ y, G x y * L y z = if x = z then 1 else 0) →
        ∀ J X : V → R, (∀ y, ∑ z, L y z * X z = J y) → pairEnergy G J = dot J X) ∧
    ((∀ (A : (U → R) →+ (U → R)) (M : (U → R) → (U → R)), (∀ v, M (A v) = v) →
        (∀ (c : R) v, A (c • v) = c • A v) → (∀ u v, dot u (A v) = dot (A u) v) →
        ∀ (b J φ w X : U → R) (d xv Jv : R), A φ = J → A w = b → A X + xv • b = J →
          dot b X + d * xv = Jv →
          (d - dot b w) * xv = Jv - dot b φ ∧
          dot J X + Jv * xv = dot J φ + (d - dot b w) * xv ^ 2 ∧
          (dot J φ ∈ I → d - dot b w ∈ I →
            boltz hI (dot J X + Jv * xv) =
              boltz hI (dot J φ) * boltz hI ((d - dot b w) * xv ^ 2))) ∧
      ∀ (L G : U → U → R), (∀ x y, L x y = L y x) →
        (∀ x z, ∑ y, L x y * G y z = if x = z then 1 else 0) →
        (∀ x z, ∑ y, G x y * L y z = if x = z then 1 else 0) →
        ∀ (b : U → R) (d : R) (G' : Option U → Option U → R),
        (∀ x z, ∑ y, L x y * G' (some y) z + G' none z * b x = if some x = z then 1 else 0) →
        (∀ z, ∑ y, b y * G' (some y) z + d * G' none z = if none = z then 1 else 0) →
        (∀ x y, G x y ∈ I) → d - pairEnergy G b ∈ I → ∀ (wt e : S → R) (N : ℕ),
        pairZ hI wt e G' N =
          ∑ k ∈ (univ : Finset (Option U × S)).sym N,
            PowerSeries.C (dpWeight hI wt (k : Multiset (Option U × S))) *
              (boltz hI (pairEnergy G
                  (fun u => source e (k : Multiset (Option U × S)) (some u))) *
                boltz hI ((d - pairEnergy G b) *
                  field G' (source e (k : Multiset (Option U × S))) none ^ 2))) ∧
    ∀ (A : (U → R) →+ (U → R)) (M : (U → R) → (U → R)), (∀ v, M (A v) = v) →
      (∀ (c : R) v, A (c • v) = c • A v) → (∀ u v, dot u (A v) = dot (A u) v) →
      ∀ (b w : U → R) (d : R), A w = b → d - dot b w ∈ I →
      ∀ (wt : S → R) (J : Multiset (Option U × S) → U → R) (Jv : Multiset (Option U × S) → R)
        (φ X : Multiset (Option U × S) → U → R) (xv : Multiset (Option U × S) → R),
      (∀ k, A (φ k) = J k) → (∀ k, A (X k) + xv k • b = J k) →
      (∀ k, dot b (X k) + d * xv k = Jv k) → (∀ k, dot (J k) (φ k) ∈ I) → ∀ N : ℕ,
      interactingZ hI wt (fun k => dot (J k) (X k) + Jv k * xv k) N =
        ∑ k ∈ (univ : Finset (Option U × S)).sym N,
          PowerSeries.C (dpWeight hI wt (k : Multiset (Option U × S))) *
            (boltz hI (dot (J k) (φ k)) * boltz hI ((d - dot b w) * xv k ^ 2)) := by
  refine ⟨⟨fun E hE E' hE' => boltz_add hI hE hE', fun G hG J => ?_⟩,
    ⟨fun w e hw N => pairZ_zero hI w e hw N, fun tr b e hw N n => ?_⟩,
    ⟨fun G hG J y a => pairEnergy_add_single G hG J y a,
      fun G L h J X hX => pairEnergy_of_solve G L h J X hX⟩,
    ⟨fun A M hM hAs hA b J φ w X d xv Jv hφ hw h1 h2 => ?_,
      fun L G hL hLG hGL b d G' h1 h2 hG hs wt e N =>
        pairZ_add_site hI L G hL hLG hGL b d G' h1 h2 hG hs wt e N⟩,
    fun A M hM hAs hA b w d hw hs wt J Jv φ X xv hφ h1 h2 hE N =>
      interactingZ_step hI A M hM hAs hA b w d hw hs wt J Jv φ X xv hφ h1 h2 hE N⟩
  · rw [pairEnergy, ← Fintype.sum_prod_type']
    exact boltz_sum hI _ _ fun p _ => I.mul_mem_right _ (I.mul_mem_left _ (hG _ _))
  · rw [pairZ_zero hI _ e hw, ← interactingZ_free hI (V := Fin n) _ hw,
      interactingZ_free_eq_partitionZ hI tr b hw N n]
  · have h := insertion_energy A M hM hAs hA b J φ w X d xv Jv hφ hw h1 h2
    exact ⟨h.1, h.2, fun hE hs => insertion_boltz hI A M hM hAs hA b J φ w X d xv Jv hφ hw h1 h2 hE hs⟩

end EveryItem


end QOU.Information.InteractingQuantumPressure
