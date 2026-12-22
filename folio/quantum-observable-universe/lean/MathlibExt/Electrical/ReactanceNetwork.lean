import MathlibExt.Electrical.Reactance
import MathlibExt.LinearAlgebra.SimultaneousDiagonal
import Mathlib.Data.Real.Sqrt

/-!
# The driving-point impedance of a network of inductances and capacitances

Between two vertices `x, y` of a finite network there is a capacitance `Cap.c x y` and a reciprocal
inductance `Ind.c x y`; a value `0` means that the branch is absent. At the real frequency `ω ≠ 0` the
branch has the admittance `iω C + 1/(iω L)`. `admittance Cap Ind ω φ` is the current that leaves each
vertex when the potentials are `φ`.

* `exists_reactance_network`: if the network is connected and `a ≠ b`, there is a reactance function
  `D` such that, for every `ω ≠ 0`: a unit current from `a` to `b` can be driven exactly when `ω` is
  not a pole of `D`, and then the voltage from `a` to `b`, which is the driving-point impedance, is
  `i · D.X ω`.

The proof diagonalises the capacitive form together with the sum of both forms, which is positive
definite on the potentials that vanish at `b`.

## References

* R. M. Foster, *A reactance theorem*, Bell System Tech. J. 3 (1924) 259–267. [foster1924]
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

namespace Network

/-- Two networks on the same vertices, side by side: the conductances add. -/
def superpose {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (N N' : Network V K) :
    Network V K where
  c x y := N.c x y + N'.c x y
  symm x y := by rw [N.symm, N'.symm]
  nonneg x y := add_nonneg (N.nonneg x y) (N'.nonneg x y)

theorem superpose_lap {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (N N' : Network V K) (φ : V → K) : (N.superpose N').lap φ = N.lap φ + N'.lap φ := by
  funext x; simp [lap, superpose, add_mul, sum_add_distrib]

end Network

/-- The currents that leave the vertices of a network of capacitances `Cap.c` and reciprocal
inductances `Ind.c`, at the frequency `ω` and with the complex potentials `φ`. -/
noncomputable def admittance (Cap Ind : Network V ℝ) (ω : ℝ) (φ : V → ℂ) (x : V) : ℂ :=
  ∑ y, (Complex.I * ω * Cap.c x y + Ind.c x y / (Complex.I * ω)) * (φ x - φ y)

/-- The real operator `ω C - Γ / ω`. -/
noncomputable def reactOp (Cap Ind : Network V ℝ) (ω : ℝ) (q : V → ℝ) (x : V) : ℝ :=
  ω * Cap.lap q x - Ind.lap q x / ω

variable (Cap Ind : Network V ℝ)

theorem admittance_eq (ω : ℝ) (φ : V → ℂ) (x : V) :
    admittance Cap Ind ω φ x = Complex.I * reactOp Cap Ind ω (fun y => (φ y).re) x
      - reactOp Cap Ind ω (fun y => (φ y).im) x := by
  have hI : ∀ y, (Complex.I * ω * Cap.c x y + Ind.c x y / (Complex.I * ω)) * (φ x - φ y)
      = Complex.I * ((ω * (Cap.c x y * ((φ x).re - (φ y).re))
          - Ind.c x y * ((φ x).re - (φ y).re) / ω : ℝ) : ℂ)
        - ((ω * (Cap.c x y * ((φ x).im - (φ y).im))
          - Ind.c x y * ((φ x).im - (φ y).im) / ω : ℝ) : ℂ) := by
    intro y
    have h1 : φ x - φ y = (((φ x).re - (φ y).re : ℝ) : ℂ)
        + (((φ x).im - (φ y).im : ℝ) : ℂ) * Complex.I := by
      apply Complex.ext <;> simp
    have h2 : (Ind.c x y : ℂ) / (Complex.I * ω) = - Complex.I * (Ind.c x y / ω) := by
      rw [div_mul_eq_div_div_swap, div_eq_mul_inv _ Complex.I, Complex.inv_I]; ring
    rw [h1, h2]
    push_cast
    linear_combination ((ω : ℂ) * Cap.c x y - Ind.c x y / ω)
      * ((φ x).im - (φ y).im) * Complex.I_mul_I
  rw [admittance, sum_congr rfl fun y _ => hI y, sum_sub_distrib, ← mul_sum]
  simp only [reactOp, Network.lap, mul_sum, sum_div, ← sum_sub_distrib, Complex.ofReal_sum]

/-- The equation for a unit current, split into real and imaginary parts. -/
theorem admittance_eq_unitSrc_iff (ω : ℝ) (a b : V) (φ : V → ℂ) :
    (∀ x, admittance Cap Ind ω φ x = ((unitSrc a b x : ℝ) : ℂ)) ↔
      (∀ x, reactOp Cap Ind ω (fun y => (φ y).re) x = 0) ∧
        ∀ x, reactOp Cap Ind ω (fun y => (φ y).im) x = - unitSrc a b x := by
  simp only [admittance_eq, ← forall_and]
  refine forall_congr' fun x => ?_
  rw [Complex.ext_iff]
  simp only [Complex.sub_re, Complex.mul_re, Complex.I_re, Complex.ofReal_re, Complex.I_im,
    Complex.ofReal_im, Complex.sub_im, Complex.mul_im]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨h1, h2⟩; constructor <;> linarith

theorem reactOp_symm (ω : ℝ) (p q : V → ℝ) :
    ∑ x, p x * reactOp Cap Ind ω q x = ∑ x, q x * reactOp Cap Ind ω p x := by
  have h1 := Cap.green_symm p q
  have h2 := Ind.green_symm p q
  have e : ∀ p q : V → ℝ, ∑ x, p x * reactOp Cap Ind ω q x
      = ω * ∑ x, p x * Cap.lap q x - (∑ x, p x * Ind.lap q x) / ω := by
    intro p q
    rw [mul_sum, sum_div, ← sum_sub_distrib]
    exact sum_congr rfl fun x _ => by rw [reactOp]; ring
  rw [e, e, h1, h2]

/-- The potentials that vanish at `b`. -/
noncomputable abbrev Grounded (b : V) : Submodule ℝ (V → ℝ) :=
  LinearMap.ker (LinearMap.proj b : (V → ℝ) →ₗ[ℝ] ℝ)

/-- The energy form of a network on the potentials that vanish at `b`. -/
noncomputable def energyForm (N : Network V ℝ) (b : V) : LinearMap.BilinForm ℝ (Grounded b) :=
  LinearMap.mk₂ ℝ (fun φ ψ => ∑ x, φ.1 x * N.lap ψ.1 x)
    (fun φ φ' ψ => by simp [add_mul, sum_add_distrib])
    (fun r φ ψ => by simp [mul_sum, mul_assoc])
    (fun φ ψ ψ' => by simp [N.lap_add, mul_add, sum_add_distrib])
    (fun r φ ψ => by simp [N.lap_smul, mul_sum, mul_left_comm])

theorem energyForm_apply (N : Network V ℝ) (b : V) (φ ψ : Grounded b) :
    energyForm N b φ ψ = ∑ x, φ.1 x * N.lap ψ.1 x := rfl

/-- **The driving-point impedance of a connected network of inductances and capacitances is a
reactance function.** -/
theorem exists_reactance_network (hN : (Cap.superpose Ind).Connected) {a b : V} (hab : a ≠ b) :
    ∃ D : Reactance ℝ, ∀ ω : ℝ, ω ≠ 0 →
      ((∃ φ : V → ℂ, ∀ x, admittance Cap Ind ω φ x = ((unitSrc a b x : ℝ) : ℂ)) ↔ ¬ D.IsPole ω) ∧
      ∀ φ : V → ℂ, (∀ x, admittance Cap Ind ω φ x = ((unitSrc a b x : ℝ) : ℂ)) →
        φ a - φ b = Complex.I * (D.X ω : ℂ) := by
  set M := energyForm (Cap.superpose Ind) b with hM
  set C := energyForm Cap b with hC
  have hLv := (Cap.superpose Ind).liouville_of_connected hN
  have hMpos : ∀ φ, φ ≠ 0 → 0 < M φ φ := by
    intro φ hφ
    refine lt_of_le_of_ne ((Cap.superpose Ind).green_self_nonneg φ.1) fun h => hφ ?_
    have h1 := hLv φ.1 ((Cap.superpose Ind).lap_eq_zero_of_energy_zero φ.1 h.symm)
    have h2 : φ.1 b = 0 := φ.2
    exact Subtype.ext (funext fun x => (h1 x b).trans h2)
  obtain ⟨v, t, hvM, hvC⟩ := LinearAlgebra.exists_basis_diagonal M C
    (fun φ ψ => (Cap.superpose Ind).green_symm φ.1 ψ.1) hMpos (fun φ ψ => Cap.green_symm φ.1 ψ.1)
  have hMC : ∀ φ ψ : Grounded b, ∑ x, φ.1 x * Ind.lap ψ.1 x = M φ ψ - C φ ψ := by
    intro φ ψ
    rw [hM, hC, energyForm_apply, energyForm_apply, ← sum_sub_distrib]
    refine sum_congr rfl fun x _ => ?_
    rw [Network.superpose_lap, Pi.add_apply]; ring
  have ht0 : ∀ j, 0 ≤ t j := fun j => by
    have h := hvC j j
    rw [if_pos rfl] at h
    rw [← h]; exact Cap.green_self_nonneg (v j).1
  have ht1 : ∀ j, t j ≤ 1 := fun j => by
    have h := hMC (v j) (v j)
    rw [hvM, hvC, if_pos rfl, if_pos rfl] at h
    have := Ind.green_self_nonneg (v j).1
    linarith
  have hev : ∀ (ψ : Grounded b) x, ψ.1 x = ∑ i, v.repr ψ i * (v i).1 x := by
    intro ψ x
    have h := congrArg (fun θ : Grounded b => θ.1 x) (v.sum_repr ψ)
    simp only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul] at h
    exact h.symm
  -- the pairing of the operator with a basis vector
  have hpair : ∀ (ω : ℝ) (z : Fin (Module.finrank ℝ (Grounded b)) → ℝ) j,
      ∑ x, (v j).1 x * reactOp Cap Ind ω (∑ i, z i • v i : Grounded b).1 x
        = ω * (z j * t j) - (z j - z j * t j) / ω := by
    intro ω z j
    have h1 : C (v j) (∑ i, z i • v i) = z j * t j := by
      simp [hvC]
    have h2 : M (v j) (∑ i, z i • v i) = z j := by
      simp [hvM]
    rw [← h1, show z j - C (v j) (∑ i, z i • v i) = M (v j) (∑ i, z i • v i)
      - C (v j) (∑ i, z i • v i) by rw [h2], ← hMC, hC, energyForm_apply, mul_sum, sum_div, ← sum_sub_distrib]
    exact sum_congr rfl fun x _ => by rw [reactOp]; ring
  have hsrc : ∀ φ : Grounded b, ∑ x, φ.1 x * unitSrc a b x = φ.1 a := by
    intro φ
    have h2 : φ.1 b = 0 := φ.2
    rw [Network.pairing_unitSrc, h2, sub_zero]
  have hne : ∃ j, ((v j).1 a) ^ 2 ≠ 0 := by
    by_contra h
    push_neg at h
    let φ : Grounded b := ⟨Pi.single a 1, by simp [hab.symm]⟩
    have h1 := hev φ a
    have h2 : φ.1 a = 1 := by simp [φ]
    rw [h2, sum_eq_zero fun i _ => by rw [pow_eq_zero_iff two_ne_zero |>.1 (h i), mul_zero]] at h1
    exact one_ne_zero h1
  obtain ⟨D, hD⟩ := Reactance.exists_reactance (fun x hx => by
    obtain ⟨r, hr⟩ := Real.isSquare_iff.2 hx
    exact ⟨|r|, abs_nonneg r, by rw [sq_abs, hr, sq]⟩) (fun j => ((v j).1 a) ^ 2) t (fun j => sq_nonneg _) ht0 ht1 hne
  refine ⟨D, fun ω hω => ?_⟩
  obtain ⟨hpole, hX⟩ := hD ω hω
  -- coordinates of a solution
  have hcoord : ∀ q : V → ℝ, (∀ x, reactOp Cap Ind ω q x = - unitSrc a b x) →
      ∃ z : Fin (Module.finrank ℝ (Grounded b)) → ℝ, q a - q b = ∑ j, z j * (v j).1 a ∧
        ∀ j, z j * ((1 - t j) - t j * ω ^ 2) = ω * (v j).1 a := by
    intro q hq
    let q' : Grounded b := ⟨fun x => q x - q b, by simp⟩
    have hq' : ∀ x, reactOp Cap Ind ω q'.1 x = - unitSrc a b x := by
      intro x
      rw [← hq x]
      simp [reactOp, Network.lap, q']
    refine ⟨v.repr q', ?_, fun j => ?_⟩
    · exact hev q' a
    · have h := hpair ω (v.repr q') j
      rw [v.sum_repr q'] at h
      simp_rw [hq', mul_neg] at h
      rw [sum_neg_distrib, hsrc] at h
      have h3 : (v.repr q' j - v.repr q' j * t j) / ω * ω = v.repr q' j - v.repr q' j * t j :=
        div_mul_cancel₀ _ hω
      linear_combination ω * h - h3
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro ⟨φ, hφ⟩ hp
    obtain ⟨j, hj, h0⟩ := hpole.1 hp
    obtain ⟨z, -, hz⟩ := hcoord _ ((admittance_eq_unitSrc_iff Cap Ind ω a b φ).1 hφ).2
    have := hz j
    rw [h0, mul_zero] at this
    exact hj (pow_eq_zero_iff two_ne_zero |>.2 ((mul_eq_zero.1 this.symm).resolve_left hω))
  · intro hp
    have hden : ∀ j, (v j).1 a ≠ 0 → (1 - t j) - t j * ω ^ 2 ≠ 0 := fun j hj h0 =>
      hp (hpole.2 ⟨j, pow_ne_zero 2 hj, h0⟩)
    set z : Fin (Module.finrank ℝ (Grounded b)) → ℝ :=
      fun j => ω * (v j).1 a / ((1 - t j) - t j * ω ^ 2)
    have hz : ∀ j, z j * ((1 - t j) - t j * ω ^ 2) = ω * (v j).1 a := by
      intro j
      by_cases hj : (v j).1 a = 0
      · simp [z, hj]
      · exact div_mul_cancel₀ _ (hden j hj)
    set q : Grounded b := ∑ i, z i • v i with hq
    -- the residual is orthogonal to every potential that vanishes at `b`
    have hres : ∀ ψ : Grounded b, ∑ x, ψ.1 x * (reactOp Cap Ind ω q.1 x + unitSrc a b x) = 0 := by
      intro ψ
      have hv : ∀ j, ∑ x, (v j).1 x * (reactOp Cap Ind ω q.1 x + unitSrc a b x) = 0 := by
        intro j
        simp_rw [mul_add]
        rw [sum_add_distrib, hsrc, hq, hpair]
        have h3 : (z j - z j * t j) / ω * ω = z j - z j * t j := div_mul_cancel₀ _ hω
        have h4 : ω * (ω * (z j * t j) - (z j - z j * t j) / ω + (v j).1 a) = 0 := by
          linear_combination -(hz j) - h3
        exact (mul_eq_zero.1 h4).resolve_left hω
      simp_rw [hev ψ, sum_mul]
      rw [sum_comm]
      refine sum_eq_zero fun i _ => ?_
      simp_rw [mul_assoc]
      rw [← mul_sum, hv, mul_zero]
    have hoff : ∀ x, x ≠ b → reactOp Cap Ind ω q.1 x + unitSrc a b x = 0 := by
      intro x hx
      have := hres ⟨Pi.single x 1, by simp [hx.symm]⟩
      simpa [Pi.single_apply] using this
    have htot : ∑ x, (reactOp Cap Ind ω q.1 x + unitSrc a b x) = 0 := by
      rw [sum_add_distrib, sum_unitSrc, add_zero]
      simp only [reactOp]
      rw [sum_sub_distrib, ← mul_sum, ← sum_div, Cap.sum_lap, Ind.sum_lap]; simp
    have hall : ∀ x, reactOp Cap Ind ω q.1 x = - unitSrc a b x := by
      intro x
      refine eq_neg_of_add_eq_zero_left ?_
      by_cases hx : x = b
      · subst hx
        rwa [sum_eq_single x (fun y _ hy => hoff y hy) (by simp)] at htot
      · exact hoff x hx
    refine ⟨fun x => Complex.I * (q.1 x : ℂ), (admittance_eq_unitSrc_iff Cap Ind ω a b _).2 ⟨?_, ?_⟩⟩
    · intro x; simp [reactOp, Network.lap]
    · intro x
      rw [← hall x]
      simp
  · intro φ hφ
    obtain ⟨hre, him⟩ := (admittance_eq_unitSrc_iff Cap Ind ω a b φ).1 hφ
    have hre0 : (φ a).re - (φ b).re = 0 := by
      have h := reactOp_symm Cap Ind ω (fun y => (φ y).re) (fun y => (φ y).im)
      simp_rw [hre, him, mul_neg, mul_zero] at h
      rw [sum_neg_distrib, Network.pairing_unitSrc, sum_const_zero] at h
      linarith
    obtain ⟨z, hz1, hz2⟩ := hcoord _ him
    have hp : ¬ D.IsPole ω := by
      intro hp
      obtain ⟨j, hj, h0⟩ := hpole.1 hp
      have := hz2 j
      rw [h0, mul_zero] at this
      exact hj (pow_eq_zero_iff two_ne_zero |>.2 ((mul_eq_zero.1 this.symm).resolve_left hω))
    have him0 : (φ a).im - (φ b).im = D.X ω := by
      rw [hz1, hX]
      refine sum_congr rfl fun j _ => ?_
      by_cases hj : (v j).1 a = 0
      · simp [hj]
      · have hd : (1 - t j) - t j * ω ^ 2 ≠ 0 := fun h0 =>
          hp (hpole.2 ⟨j, pow_ne_zero 2 hj, h0⟩)
        rw [eq_div_iff hd]
        linear_combination (v j).1 a * hz2 j
    apply Complex.ext
    · simpa using hre0
    · simpa using him0

end MathlibExt.Electrical
