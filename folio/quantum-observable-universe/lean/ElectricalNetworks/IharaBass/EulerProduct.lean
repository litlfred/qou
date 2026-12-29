/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.CharP.Algebra
import Mathlib.Algebra.MvPolynomial.Basic
import ElectricalNetworks.IharaBass.KernelNewton
import ElectricalNetworks.IharaBass.Newton
import ElectricalNetworks.IharaBass.PeriodicOrbits

/-!
# The Euler product of `det(1 − uK)` and of the Ihara zeta function

Let `b : ι → ι → R` be weights on a finite set, with values in a commutative ring, and let `K = kerEnd b`. A closed walk is a periodic
sequence `x : ℕ → ι`, and its rotations are its images under the shift. So a primitive closed walk up to rotation is a periodic orbit `c`
of the shift, its length is the number of points of the orbit, and its weight `w(c)` is the product of `b (x i) (x (i+1))` over one period.

* `det_kernel_eq_prod`: `det(1 − uK) = ∏_c (1 − w(c) u^{|c|})`, up to any power of `u`: the coefficients of `u^m` agree for `m ≤ N` when the
  product runs over a finite set of primitive walks that contains all those of length at most `N`.
* `Graph.ihara_euler_product`: for the Hashimoto operator `B` of a graph, `det(1 − uB) = ∏_P (1 − u^{|P|})`, the product over the primitive
  closed non-backtracking tailless walks up to rotation. This is the theorem of Ihara and Bass that `det(1 − uB)⁻¹` is the Ihara zeta
  function. No walk of the graph is excluded, and loops and multiple edges are allowed.

**Why.** `tr(K^n)` is the sum of the weights of all closed walks of length `n`. Sorted by primitive walks it is `Σ_{|c| ∣ n} |c| w(c)^{n/|c|}`.
So both sides satisfy the same recursion of Newton. For the generic weights, the variables of a polynomial ring over `ℤ`, this recursion
determines the coefficients. A change of ring gives the theorem for every `R`.

-- Ref: [ihara1966] Y. Ihara, On discrete subgroups of the two by two projective linear group over p-adic fields, J. Math. Soc. Japan 18 (1966).
-- Ref: [bass1992] H. Bass, The Ihara–Selberg zeta function of a tree lattice, Internat. J. Math. 3 (1992) 717–797.
-/

set_option autoImplicit false

namespace IharaBass

open Function PeriodicOrbits

variable {ι : Type*} {R : Type*} [CommRing R]

/-- The shift of a sequence. -/
def shift (x : ℕ → ι) : ℕ → ι := fun n => x (n + 1)

theorem shift_iterate (n : ℕ) (x : ℕ → ι) : shift^[n] x = fun i => x (i + n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih]; funext i; exact congrArg x (by omega)

/-- The weight of the first step of a sequence. -/
def step (b : ι → ι → R) (x : ℕ → ι) : R := b (x 0) (x 1)

/-- The periodic sequence with the given period. -/
def ofFin {n : ℕ} (v : Fin (n + 1) → ι) : ℕ → ι := fun i => v ⟨i % (n + 1), Nat.mod_lt _ n.succ_pos⟩

theorem isPeriodicPt_ofFin {n : ℕ} (v : Fin (n + 1) → ι) : IsPeriodicPt shift (n + 1) (ofFin v) := by
  refine (shift_iterate _ _).trans (funext fun i => ?_)
  simp [ofFin]

theorem ofFin_injective {n : ℕ} : Injective (ofFin (ι := ι) (n := n)) := fun v w h => funext fun i => by
  have := congrFun h i
  simpa [ofFin, Nat.mod_eq_of_lt i.2] using this

theorem range_ofFin (n : ℕ) : Set.range (ofFin (ι := ι) (n := n)) = {x | IsPeriodicPt shift (n + 1) x} := by
  refine Set.Subset.antisymm (Set.range_subset_iff.2 isPeriodicPt_ofFin) fun x hx => ⟨fun i => x i, funext fun i => ?_⟩
  have h : ∀ q r, x (r + (n + 1) * q) = x r := fun q r => by
    have := congrFun ((shift_iterate _ x).symm.trans (hx.mul_const q)) r
    exact this
  have := h (i / (n + 1)) (i % (n + 1))
  rw [Nat.mod_add_div] at this
  exact this.symm

variable [Fintype ι]

theorem finite_periodic {n : ℕ} (hn : n ≠ 0) : {x : ℕ → ι | IsPeriodicPt shift n x}.Finite := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  exact range_ofFin (ι := ι) n ▸ Set.finite_range _

variable [DecidableEq ι]

omit [DecidableEq ι] in
/-- The entries of a power are sums over walks. -/
theorem kerEnd_pow_apply (b : ι → ι → R) (n : ℕ) (x : ι → R) (i : ι) :
    (kerEnd b ^ n) x i = ∑ w : Fin n → ι, (∏ j : Fin n, b ((Fin.cons i w : Fin (n + 1) → ι) j.castSucc) (w j)) *
      x ((Fin.cons i w : Fin (n + 1) → ι) (Fin.last n)) := by
  induction n generalizing i with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, kerEnd_apply, ← (Fin.consEquiv fun _ => ι).sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [ih, Finset.mul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [Fin.prod_univ_succ, ← mul_assoc]
    rfl

/-- **The trace of a power is the sum over the closed walks.** -/
theorem trace_kerEnd_pow (b : ι → ι → R) (n : ℕ) :
    LinearMap.trace R (ι → R) (kerEnd b ^ (n + 1)) = ∑ᶠ x ∈ {x | IsPeriodicPt shift (n + 1) x}, wt shift (step b) (n + 1) x := by
  rw [← range_ofFin, finsum_mem_range ofFin_injective, finsum_eq_sum_of_fintype, trace_eq_sum_diag]
  simp only [kerEnd_pow_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun w _ => ?_
  have h1 : ∀ i : ι, (Fin.cons i w : Fin (n + 1 + 1) → ι) (Fin.last (n + 1)) = w (Fin.last n) := fun i => rfl
  simp only [h1, Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [wt, Finset.prod_range_succ, Fin.prod_univ_succ, mul_comm, Finset.prod_range]
  have h2 : ∀ i : Fin (n + 1), ofFin w i = w i := fun i => congrArg w (Fin.ext (Nat.mod_eq_of_lt i.2))
  refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun j _ => ?_) ?_
  · rw [shift_iterate]
    simp only [step, zero_add, Nat.add_comm 1]
    exact (congrArg₂ b (h2 j.castSucc) (h2 j.succ)).symm
  · rw [shift_iterate]
    simp only [step, zero_add, Nat.add_comm 1]
    refine (congrArg₂ b (h2 (Fin.last n)) ?_).symm
    exact congrArg w (Fin.ext (Nat.mod_self _))

/-! ## The Euler product -/

omit [Fintype ι] [DecidableEq ι] in
theorem map_orbitWt {R' : Type*} [CommRing R'] (ψ : R →+* R') (b : ι → ι → R) (c : Cycle (ℕ → ι)) :
    ψ (orbitWt (step b) c) = orbitWt (step fun i j => ψ (b i j)) c := by
  rw [orbitWt, map_multiset_prod, Multiset.map_map]; rfl

theorem mem_toMultiset {Ω : Type*} {c : Cycle Ω} {x : Ω} : x ∈ c.toMultiset ↔ x ∈ c := Quotient.inductionOn' c fun _ => Iff.rfl

omit [Fintype ι] [DecidableEq ι] in
theorem length_ne_zero {c : Cycle (ℕ → ι)} (hc : c ∈ orbits shift) : c.length ≠ 0 := by
  obtain ⟨x, hx, rfl⟩ := hc
  rw [periodicOrbit_length]
  exact (minimalPeriod_pos_of_mem_periodicPts hx).ne'

omit [DecidableEq ι] in
/-- There are finitely many primitive closed walks of bounded length. -/
theorem finite_orbits (N : ℕ) : {c : Cycle (ℕ → ι) | c ∈ orbits shift ∧ c.length ≤ N}.Finite := by
  refine Set.Finite.subset (Set.Finite.image (periodicOrbit shift)
    (Set.Finite.biUnion (Set.finite_Iic N) fun n _ => (finite_periodic (ι := ι) n.succ_ne_zero))) ?_
  rintro _ ⟨⟨x, hx, rfl⟩, h⟩
  have hp := minimalPeriod_pos_of_mem_periodicPts hx
  rw [periodicOrbit_length] at h
  refine ⟨x, Set.mem_biUnion (show minimalPeriod shift x - 1 ∈ Set.Iic N from (Nat.sub_le _ _).trans h) ?_, rfl⟩
  have := isPeriodicPt_minimalPeriod shift x
  rwa [← Nat.sub_add_cancel hp] at this

/-- `det(1 − uK)`, a polynomial in `u`. -/
noncomputable def detPoly (b : ι → ι → R) : Polynomial R :=
  LinearMap.det (1 - (Polynomial.X : Polynomial R) • kerEnd fun i j => Polynomial.C (b i j))

theorem detPoly_map {R' : Type*} [CommRing R'] (ψ : R →+* R') (b : ι → ι → R) :
    detPoly (fun i j => ψ (b i j)) = (detPoly b).map ψ := by
  have h : Intertwines (Polynomial.mapRingHom ψ) (kerEnd fun i j => Polynomial.C (b i j)) (kerEnd fun i j => Polynomial.C (ψ (b i j))) :=
    intertwines_kerEnd fun i j => by simp
  have := det_intertwines ((intertwines_one (ι := ι)).sub (h.smul (Polynomial.X : Polynomial R)))
  simpa [detPoly] using this

theorem detPoly_coeff_zero (b : ι → ι → R) : (detPoly b).coeff 0 = 1 := by
  have h : Intertwines (Polynomial.evalRingHom (0 : R)) (kerEnd fun i j => Polynomial.C (b i j)) (kerEnd b) :=
    intertwines_kerEnd fun i j => by simp
  have := det_intertwines ((intertwines_one (ι := ι)).sub (h.smul (Polynomial.X : Polynomial R)))
  rw [Polynomial.coe_evalRingHom, Polynomial.eval_X, zero_smul, sub_zero, map_one, ← Polynomial.coeff_zero_eq_eval_zero] at this
  exact this.symm

/-- **The Euler product.** `det(1 − uK) = ∏_c (1 − w(c) u^{|c|})`, the product over the primitive closed walks up to rotation: the
coefficients of `u^m` agree for `m ≤ N`, if `S` is a finite set of primitive walks that contains all those of length at most `N`. -/
theorem det_kernel_eq_prod (b : ι → ι → R) {N : ℕ} {S : Finset (Cycle (ℕ → ι))} (hS : ∀ c ∈ S, c ∈ orbits shift)
    (hN : ∀ c ∈ orbits shift, c.length ≤ N → c ∈ S) {m : ℕ} (hm : m ≤ N) :
    (detPoly b).coeff m =
      (∏ c ∈ S, (1 - Polynomial.C (orbitWt (step b) c) * Polynomial.X ^ c.length : Polynomial R)).coeff m := by
  -- the generic weights
  have : CharZero (MvPolynomial (ι × ι) ℤ) := charZero_of_injective_algebraMap (MvPolynomial.C_injective (ι × ι) ℤ)
  let b₀ : ι → ι → MvPolynomial (ι × ι) ℤ := fun i j => MvPolynomial.X (i, j)
  let ψ : MvPolynomial (ι × ι) ℤ →+* R := MvPolynomial.eval₂Hom (Int.castRingHom R) fun p => b p.1 p.2
  have hb : (fun i j => ψ (b₀ i j)) = b := by funext i j; simp [ψ, b₀]
  have key : (detPoly b₀).coeff m =
      (∏ c ∈ S, (1 - Polynomial.C (orbitWt (step b₀) c) * Polynomial.X ^ c.length : Polynomial (MvPolynomial (ι × ι) ℤ))).coeff m := by
    refine coeff_eq_of_newton (N := N) (q := (detPoly b₀).coeff)
      (q' := (∏ c ∈ S, (1 - Polynomial.C (orbitWt (step b₀) c) * Polynomial.X ^ c.length : Polynomial (MvPolynomial (ι × ι) ℤ))).coeff)
      (z := fun k => ∑ᶠ x ∈ {x | IsPeriodicPt shift (k + 1) x}, wt shift (step b₀) (k + 1) x)
      (fun n r hn h => (mul_eq_zero.1 h).resolve_left (Nat.cast_ne_zero.2 hn)) ?_ (fun m _ => ?_) (fun m hm => ?_) hm
    · rw [detPoly_coeff_zero, Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_prod]
      exact (Finset.prod_eq_one fun c hc => by simp [length_ne_zero (hS c hc)]).symm
    · have h := kernel_newton b₀ m
      simp only [trace_kerEnd_pow] at h
      exact h
    · have h := euler_newton (step b₀) hS hN (fun n hn => finite_periodic hn) hm
      have e : (∏ c ∈ S, (1 - PowerSeries.C (orbitWt (step b₀) c) * PowerSeries.X ^ c.length)) =
          ((∏ c ∈ S, (1 - Polynomial.C (orbitWt (step b₀) c) * Polynomial.X ^ c.length : Polynomial (MvPolynomial (ι × ι) ℤ)) :
            Polynomial (MvPolynomial (ι × ι) ℤ)) : PowerSeries (MvPolynomial (ι × ι) ℤ)) := by
        rw [← Polynomial.coeToPowerSeries.ringHom_apply, map_prod]
        exact Finset.prod_congr rfl fun c _ => by simp
      rw [e] at h
      simpa only [Polynomial.coeff_coe] using h
  have h := congrArg ψ key
  rw [← Polynomial.coeff_map, ← detPoly_map, hb, ← Polynomial.coeff_map, Polynomial.map_prod] at h
  rw [h]
  refine congrArg (Polynomial.coeff · m) (Finset.prod_congr rfl fun c _ => ?_)
  rw [Polynomial.map_sub, Polynomial.map_one, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_pow, Polynomial.map_X, map_orbitWt, hb]

namespace Graph

variable {V : Type*} [Fintype V] [DecidableEq V] (G : Graph V ι)

/-- The primitive closed non-backtracking tailless walks, up to rotation: the periodic orbits of the shift on the sequences in which each
edge may follow the one before it. -/
def primes : Set (Cycle (ℕ → ι)) := {c | c ∈ orbits shift ∧ ∀ x ∈ c, G.Follows (x 0) (x 1)}

omit [Fintype V] [Fintype ι] in
/-- The weight of an orbit is 1 for a non-backtracking walk, and 0 otherwise. -/
theorem orbitWt_of_mem {c : Cycle (ℕ → ι)} (hc : c ∈ G.primes) : orbitWt (step fun e f => if G.Follows e f then (1 : R) else 0) c = 1 :=
  Multiset.prod_eq_one fun r hr => by
    obtain ⟨x, hx, rfl⟩ := Multiset.mem_map.1 hr
    exact if_pos (hc.2 x (mem_toMultiset.1 hx))

omit [Fintype V] in
/-- **The theorem of Ihara and Bass.** Let `B` be the Hashimoto operator of a finite graph. Then `det(1 − uB) = ∏_P (1 − u^{|P|})`, the
product over the primitive closed non-backtracking tailless walks `P` up to rotation: the coefficients of `u^m` agree for `m ≤ N`, if `S`
is a finite set of such walks that contains all those of length at most `N`. -/
theorem ihara_euler_product {N : ℕ} {S : Finset (Cycle (ℕ → ι))} (hS : ∀ c ∈ S, c ∈ G.primes)
    (hN : ∀ c ∈ G.primes, c.length ≤ N → c ∈ S) {m : ℕ} (hm : m ≤ N) :
    (LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff m =
      (∏ c ∈ S, (1 - Polynomial.X ^ c.length : Polynomial R)).coeff m := by
  let b : ι → ι → R := fun e f => if G.Follows e f then 1 else 0
  let S' : Finset (Cycle (ℕ → ι)) := (S.finite_toSet.union (finite_orbits (ι := ι) N)).toFinset
  have hS' : ∀ c, c ∈ S' ↔ c ∈ S ∨ c ∈ orbits shift ∧ c.length ≤ N := fun c => by simp [S']
  rw [G.hashimoto_eq_kerEnd]
  refine (det_kernel_eq_prod b (S := S') (fun c hc => ((hS' c).1 hc).elim (fun h => (hS c h).1) And.left)
    (fun c h1 h2 => (hS' c).2 (.inr ⟨h1, h2⟩)) hm).trans (congrArg (Polynomial.coeff · m) ?_)
  rw [← Finset.prod_subset (s₁ := S) (fun c hc => (hS' c).2 (.inl hc)) fun c hc hcS => ?_]
  · exact Finset.prod_congr rfl fun c hc => by rw [G.orbitWt_of_mem (hS c hc), map_one, one_mul]
  · obtain ⟨h1, h2⟩ := ((hS' c).1 hc).resolve_left hcS
    have h3 : ¬ ∀ x ∈ c, G.Follows (x 0) (x 1) := fun h => hcS (hN c ⟨h1, h⟩ h2)
    push_neg at h3
    obtain ⟨x, hx, h4⟩ := h3
    have h0 : orbitWt (step b) c = 0 :=
      Multiset.prod_eq_zero (Multiset.mem_map.2 ⟨x, mem_toMultiset.2 hx, if_neg h4⟩)
    rw [h0, map_zero, zero_mul, sub_zero]

end Graph

end IharaBass
