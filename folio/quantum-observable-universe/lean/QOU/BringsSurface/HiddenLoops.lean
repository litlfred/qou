import QOU.MassTheory.BorromeanWordForcing

/-!
# The particle words are loops of the hidden coordinates of Bring's surface

On Bring's surface `x₃, x₄, x₅` are the roots of a cubic whose coefficients depend on `[x₁ : x₂]`. Two roots meet over six points of that sphere.
`sixLoop` gives the braid of the three roots round each of the six points, for one path to each
(all paths start at one base point). That these are the braids is a numerical computation, not proved here. What follows from them is proved.

* `product_sixLoop`: the product of the six is the full twist.
* `sixLoop_surjective`: every braid of three strands comes from a loop, so every particle word does.
* `photon_loop`, `muon_loop`, `tau_loop`, `electron_loop`, `nucleon_loop`: the loops. The photon letter goes once round one point and once back round another.
* `photon_closes_iff`, `muon_closes_iff`, …: after how many turns the loop also closes on Bring's surface, that is, the three roots return in order.
* `trace_*`: the trace of each word, acting on pairs of integers through `SL(2, ℤ)`. `|trace| > 2` is the case with a closed geodesic on the modular surface.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.HiddenLoops

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing

/-- The braid of the hidden coordinates round each of the six special points (computed). -/
def sixLoop : Fin 6 → BraidGroup 2
  | 0 => σ 1
  | 1 => (σ 1)⁻¹ * σ 0 * σ 1 * σ 0 * σ 1 * (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹ * σ 1
  | 2 => (σ 1)⁻¹ * σ 0 * σ 1
  | 3 => σ 0
  | 4 => (σ 1)⁻¹ * σ 0 * σ 1
  | 5 => (σ 1)⁻¹ * (σ 0)⁻¹ * σ 1 * σ 0 * σ 1

section
variable {G : Type*} [Group G] {a b : G}

theorem word_one (h : a * b * a = b * a * b) : b⁻¹ * a * b * a * b * a⁻¹ * b⁻¹ * a⁻¹ * b = b⁻¹ * a * b := by
  calc b⁻¹ * a * b * a * b * a⁻¹ * b⁻¹ * a⁻¹ * b = b⁻¹ * (a * b * a) * b * (a * b * a)⁻¹ * b := by group
    _ = b⁻¹ * (b * a * b) * b * (b * a * b)⁻¹ * b := by rw [h]
    _ = a * b * a⁻¹ := by group
    _ = b⁻¹ * (b * a * b) * a⁻¹ := by group
    _ = b⁻¹ * (a * b * a) * a⁻¹ := by rw [h]
    _ = b⁻¹ * a * b := by group

theorem word_five (h : a * b * a = b * a * b) : b⁻¹ * a⁻¹ * b * a * b = a := by
  calc b⁻¹ * a⁻¹ * b * a * b = b⁻¹ * a⁻¹ * (b * a * b) := by group
    _ = b⁻¹ * a⁻¹ * (a * b * a) := by rw [h]
    _ = a := by group

theorem word_product (h : a * b * a = b * a * b) :
    b * (b⁻¹ * a * b) * (b⁻¹ * a * b) * a * (b⁻¹ * a * b) * a = (a * b) ^ 3 := by
  calc b * (b⁻¹ * a * b) * (b⁻¹ * a * b) * a * (b⁻¹ * a * b) * a = a * (a * b * a) * b⁻¹ * (a * b * a) := by group
    _ = a * (b * a * b) * b⁻¹ * (a * b * a) := by rw [h]
    _ = a * b * a * (a * b * a) := by group
    _ = a * b * a * (b * a * b) := congrArg (a * b * a * ·) h
    _ = (a * b) ^ 3 := by simp [pow_succ, mul_assoc]
end

/-- **Round all six points the hidden coordinates make one full twist.** -/
theorem product_sixLoop : sixLoop 0 * sixLoop 1 * sixLoop 2 * sixLoop 3 * sixLoop 4 * sixLoop 5 = (σ 0 * σ 1) ^ 3 := by
  simp only [sixLoop]
  rw [word_one braid_rel, word_five braid_rel]
  exact word_product braid_rel

/-- The braid of a loop, given as a word in the six standard loops. -/
def loopBraid : FreeGroup (Fin 6) →* BraidGroup 2 := FreeGroup.lift sixLoop

/-- **Every braid of three strands is the braid of the hidden coordinates along some loop.** -/
theorem sixLoop_surjective : Function.Surjective loopBraid := by
  rw [← MonoidHom.range_eq_top, eq_top_iff]
  have hg : (⊤ : Subgroup (BraidGroup 2)) = Subgroup.closure (Set.range (σ (n := 2))) :=
    (PresentedGroup.closure_range_of (braidRelators 2)).symm
  rw [hg, Subgroup.closure_le]
  rintro _ ⟨i, rfl⟩
  fin_cases i
  · exact ⟨FreeGroup.of 3, by simp [loopBraid, sixLoop]⟩
  · exact ⟨FreeGroup.of 0, by simp [loopBraid, sixLoop]⟩

/-- The photon letter. -/
def photon : BraidGroup 2 := σ 0 * (σ 1)⁻¹
/-- The muon word. -/
def muon : BraidGroup 2 := σ 0 ^ 4 * (σ 1)⁻¹
/-- The tau word. -/
def tau : BraidGroup 2 := σ 0 ^ 6 * (σ 1)⁻¹
/-- The electron word. -/
def electron : BraidGroup 2 := σ 0 * σ 1 * σ 0

open FreeGroup in
theorem photon_loop : loopBraid (of 3 * (of 0)⁻¹) = photon := by simp [loopBraid, sixLoop, photon]
open FreeGroup in
theorem nucleon_loop : loopBraid ((of 3 * (of 0)⁻¹) ^ 3) = photon ^ 3 := by rw [map_pow, photon_loop]
open FreeGroup in
theorem muon_loop : loopBraid (of 3 ^ 4 * (of 0)⁻¹) = muon := by simp [loopBraid, sixLoop, muon]
open FreeGroup in
theorem tau_loop : loopBraid (of 3 ^ 6 * (of 0)⁻¹) = tau := by simp [loopBraid, sixLoop, tau]
open FreeGroup in
theorem electron_loop : loopBraid (of 3 * of 0 * of 3) = electron := by simp [loopBraid, sixLoop, electron]

/-- The two swaps of neighbours. -/
def swapAt : Fin 2 → Equiv.Perm (Fin 3)
  | 0 => Equiv.swap 0 1
  | 1 => Equiv.swap 1 2

theorem swap_rels : ∀ r ∈ braidRelators 2, FreeGroup.lift swapAt r = 1 := by
  rintro r (⟨i, j, hij, -⟩ | ⟨i, hi, rfl⟩)
  · omega
  · obtain rfl : i = 0 := by ext; simp; omega
    have e : (⟨((0 : Fin 2) : ℕ) + 1, hi⟩ : Fin 2) = 1 := rfl
    simp only [e, map_mul, map_inv, FreeGroup.lift_apply_of, swapAt]
    decide

/-- **The order in which the three hidden coordinates return.** The six sheets of Bring's surface over the sphere are the six orders. -/
def sheet : BraidGroup 2 →* Equiv.Perm (Fin 3) := PresentedGroup.toGroup swap_rels

theorem sheet_σ (i : Fin 2) : sheet (σ i) = swapAt i := PresentedGroup.toGroup.of swap_rels

theorem closes_iff {g : BraidGroup 2} {k : ℕ} (h : orderOf (sheet g) = k) (n : ℕ) : sheet (g ^ n) = 1 ↔ k ∣ n := by
  rw [map_pow, ← h, orderOf_dvd_iff_pow_eq_one]

/-- **The photon letter closes on Bring's surface only after three turns, and three turns are the nucleon word.** -/
theorem photon_closes_iff (n : ℕ) : sheet (photon ^ n) = 1 ↔ 3 ∣ n :=
  closes_iff (orderOf_eq_prime (by simp only [photon, map_mul, map_inv, sheet_σ, swapAt]; decide)
    (by simp only [photon, map_mul, map_inv, sheet_σ, swapAt]; decide)) n

theorem electron_closes_iff (n : ℕ) : sheet (electron ^ n) = 1 ↔ 2 ∣ n :=
  closes_iff (orderOf_eq_prime (by simp only [electron, map_mul, sheet_σ, swapAt]; decide)
    (by simp only [electron, map_mul, sheet_σ, swapAt]; decide)) n

theorem muon_closes_iff (n : ℕ) : sheet (muon ^ n) = 1 ↔ 2 ∣ n :=
  closes_iff (orderOf_eq_prime (by simp only [muon, map_mul, map_pow, map_inv, sheet_σ, swapAt]; decide)
    (by simp only [muon, map_mul, map_pow, map_inv, sheet_σ, swapAt]; decide)) n

theorem tau_closes_iff (n : ℕ) : sheet (tau ^ n) = 1 ↔ 2 ∣ n :=
  closes_iff (orderOf_eq_prime (by simp only [tau, map_mul, map_pow, map_inv, sheet_σ, swapAt]; decide)
    (by simp only [tau, map_mul, map_pow, map_inv, sheet_σ, swapAt]; decide)) n

/-- The shear `(x, y) ↦ (x + y, y)`. -/
def shearA : AddAut (ℤ × ℤ) where
  toFun v := (v.1 + v.2, v.2)
  invFun v := (v.1 - v.2, v.2)
  left_inv v := by simp
  right_inv v := by simp
  map_add' v w := by ext <;> simp; ring

/-- The shear `(x, y) ↦ (x, y - x)`. -/
def shearB : AddAut (ℤ × ℤ) where
  toFun v := (v.1, v.2 - v.1)
  invFun v := (v.1, v.2 + v.1)
  left_inv v := by simp
  right_inv v := by simp
  map_add' v w := by ext <;> simp; ring

/-- The two shears. -/
def shear : Fin 2 → Multiplicative (AddAut (ℤ × ℤ))
  | 0 => Multiplicative.ofAdd shearA
  | 1 => Multiplicative.ofAdd shearB

theorem shear_rels : ∀ r ∈ braidRelators 2, FreeGroup.lift shear r = 1 := by
  rintro r (⟨i, j, hij, -⟩ | ⟨i, hi, rfl⟩)
  · omega
  · obtain rfl : i = 0 := by ext; simp; omega
    have e : (⟨((0 : Fin 2) : ℕ) + 1, hi⟩ : Fin 2) = 1 := rfl
    simp only [e, map_mul, map_inv, FreeGroup.lift_apply_of, shear, mul_inv_eq_one]
    apply Multiplicative.toAdd.injective
    refine AddEquiv.ext fun v => Prod.ext ?_ ?_ <;>
      simp [toAdd_mul, AddAut.add_apply, shearA, shearB]

/-- **The braid group acts on pairs of integers by the two shears**, the action of `SL(2, ℤ)`. -/
def pairs : BraidGroup 2 →* Multiplicative (AddAut (ℤ × ℤ)) := PresentedGroup.toGroup shear_rels

theorem pairs_σ (i : Fin 2) : pairs (σ i) = shear i := PresentedGroup.toGroup.of shear_rels

/-- The trace of that action. -/
def tr (g : BraidGroup 2) : ℤ :=
  (Multiplicative.toAdd (pairs g) (1, 0)).1 + (Multiplicative.toAdd (pairs g) (0, 1)).2

theorem pairs_run (n : ℕ) (v : ℤ × ℤ) :
    Multiplicative.toAdd (pairs (σ 0 ^ n)) v = (v.1 + n * v.2, v.2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', map_mul, toAdd_mul, AddAut.add_apply, ih, pairs_σ]
    ext <;> simp [shear, shearA]; ring

theorem pairs_inv (v : ℤ × ℤ) :
    Multiplicative.toAdd (pairs (σ 1)⁻¹) v = (v.1, v.2 + v.1) := by
  rw [map_inv, pairs_σ]; rfl

/-- **A run of `n` crossings alone has trace 2** (parabolic). -/
theorem trace_run (n : ℕ) : tr (σ 0 ^ n) = 2 := by simp only [tr, pairs_run]; norm_num

/-- **With one letter `σ₁⁻¹` added the trace is `n + 2`** (hyperbolic for `n > 0`): 3 for the photon letter, 6 for the muon, 8 for the tau. -/
theorem trace_run_photon (n : ℕ) : tr (σ 0 ^ n * (σ 1)⁻¹) = n + 2 := by
  simp only [tr, map_mul, toAdd_mul, AddAut.add_apply, pairs_inv, pairs_run]; ring

theorem trace_photon : tr photon = 3 := by simpa [photon] using trace_run_photon 1
theorem trace_muon : tr muon = 6 := trace_run_photon 4
theorem trace_tau : tr tau = 8 := trace_run_photon 6

/-- The electron word has trace 0 (elliptic). -/
theorem trace_electron : tr electron = 0 := by
  simp [tr, electron, map_mul, toAdd_mul, AddAut.add_apply, pairs_σ, shear, shearA, shearB]

end QOU.BringsSurface.HiddenLoops
