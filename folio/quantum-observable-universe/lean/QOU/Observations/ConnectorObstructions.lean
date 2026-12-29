import QOU.Observations.ConnectorVol41Chain

/-!
# Connector words in `B₃`: commutator form, conjugacy to the inverse, exponent sums,
# `SL(2, ℤ)` invariants, and the obstruction to conjugation-invariant mass rules

Words (generators `σ₀ σ₁` of `B₃`, as in `ConnectorVol41Chain`):
`e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, the Whitehead word `C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹`, `V = σ₀σ₁⁻¹`
(`V` is the fourth term of the photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`), `g = μ e⁻¹`.

Everything here is proved in `B₃` itself (the presented group of `ConnectorVol41Chain`),
or at its image under `ρ : B₃ →* SL(2, ℤ)`, or generically over a group.

* `V_eq_commutator`: `V = ⁅σ₀, σ₀σ₁⁆ = σ₀(σ₀σ₁)σ₀⁻¹(σ₀σ₁)⁻¹`.
* `V_conj_V_inv`: `(σ₀²σ₁) V (σ₀²σ₁)⁻¹ = V⁻¹` in `B₃`; hence `g` is conjugate to `g⁻¹`.
  Since the identity holds in `B₃`, it holds in every representation (`map_conj_V_inv`):
  no faithfulness result (e.g. of Burau) is needed.
* `c0_eq`, `c0_V_inv_cube`: `C0 = σ₀ V²` and `C0 V⁻³ = σ₀σ₁σ₀⁻¹`.
* `expSum`: the exponent sum `B₃ →* Multiplicative ℤ`; values on the words.
* `hom_eq_expSum`: every homomorphism from `B₃` to a commutative group factors through
  the exponent sum.
* Obstructions (generic group `G`): a conjugation-invariant, inversion-odd function into a
  2-torsion-free abelian group vanishes on any element conjugate to its inverse; this covers
  homomorphisms to abelian groups and homogeneous quasimorphisms.
* `ratio_rule_mass_eq`: a mass rule `m a / m b = exp f(a b⁻¹)` with `f` satisfying the
  triangle rule is a homomorphism rule, and forces `m μ = m e`.
* `SL(2, ℤ)` facts: traces, characteristic polynomials (`det (t·1 − M)`), and the order 6
  of `ρ(C0 μ⁻¹)`.
* `hecke_trace_V_add_two`: on the standard 2-dimensional Hecke block,
  `tr(σ₀σ₁⁻¹) + 2 = −q² + 3 − q⁻²`, the Alexander polynomial `Δ_{4₁}(t) = −t + 3 − t⁻¹`
  at `t = q²`.

## Prior work this file builds on

* **SL(2, ℤ)-level precedent.** `QOU.Knot.RademacherReversible.rademacher_eq_zero_of_homogeneous`
  (`lean/BraidKnotOctonion/RademacherReversible.lean`, bean `qou-aspz`) proves that a
  conjugation-invariant homogeneous `Φ : SL(2, ℤ) → ℝ` vanishes on `(RL)ⁿ`, because `RL` is
  reversible (conjugate to its inverse) in `SL(2, ℤ)`. This file lifts that argument to `B₃`
  (`V_conj_V_inv` is the reversibility of `V = σ₀σ₁⁻¹` in `B₃` itself, not only of its
  image), states it for any group and any 2-torsion-free abelian target
  (`homogeneous_vanish_of_isConj_inv`), and applies it to the connecting braid `μ e⁻¹`
  (`g_isConj_g_inv`).
* **`C0 = σ₀ L²` as a word.** `QOU.Observations.LeptonWordsCatMap.c0_word_eq`
  (`LeptonWordsCatMap.lean`, words of `LeptonChargeClassTrace.lean`) already records
  `C0 = σ₀ · L²` with `L = σ₀σ₁⁻¹`, as an identity of letter lists. `c0_eq` below is the same
  identity in the group `B₃` of `ConnectorVol41Chain`; the two files use different carriers
  (lists vs. the presented group), so it is restated here rather than imported.

No real number enters anywhere in this file; no measured value, no `q₀`.
-/

namespace QOU.Observations.ConnectorObstructions

open Matrix QOU.Observations.ConnectorVol41Chain
open scoped commutatorElement

/-! ### Word identities in `B₃` -/

/-- `σ₁⁻¹ σ₀ σ₁ = σ₀ σ₁ σ₀⁻¹`, from the braid relation. -/
theorem braid_conj₁ : σ1⁻¹ * σ0 * σ1 = σ0 * σ1 * σ0⁻¹ := by
  calc σ1⁻¹ * σ0 * σ1 = σ1⁻¹ * (σ0 * σ1 * σ0) * σ0⁻¹ := by group
    _ = σ1⁻¹ * (σ1 * σ0 * σ1) * σ0⁻¹ := by rw [braid_relation]
    _ = σ0 * σ1 * σ0⁻¹ := by group

/-- `σ₁ σ₀ σ₁⁻¹ = σ₀⁻¹ σ₁ σ₀`, from the braid relation. -/
theorem braid_conj₂ : σ1 * σ0 * σ1⁻¹ = σ0⁻¹ * σ1 * σ0 := by
  calc σ1 * σ0 * σ1⁻¹ = σ0⁻¹ * (σ0 * σ1 * σ0) * σ1⁻¹ := by group
    _ = σ0⁻¹ * (σ1 * σ0 * σ1) * σ1⁻¹ := by rw [braid_relation]
    _ = σ0⁻¹ * σ1 * σ0 := by group

/-- **Item 1.** `V = ⁅σ₀, σ₀σ₁⁆ = σ₀ (σ₀σ₁) σ₀⁻¹ (σ₀σ₁)⁻¹` in `B₃`. -/
theorem V_eq_commutator : V = ⁅σ0, σ0 * σ1⁆ := by
  rw [commutatorElement_def]
  symm
  calc σ0 * (σ0 * σ1) * σ0⁻¹ * (σ0 * σ1)⁻¹ = σ0 * (σ0 * σ1 * σ0⁻¹) * σ1⁻¹ * σ0⁻¹ := by group
    _ = σ0 * (σ1⁻¹ * σ0 * σ1) * σ1⁻¹ * σ0⁻¹ := by rw [braid_conj₁]
    _ = V := by simp only [V]; group

/-- The conjugator `σ₀²σ₁`. -/
def w : B3 := σ0 ^ 2 * σ1

/-- **Item 4.** `(σ₀²σ₁) V (σ₀²σ₁)⁻¹ = V⁻¹ = σ₁σ₀⁻¹` in `B₃`. -/
theorem V_conj_V_inv : w * V * w⁻¹ = V⁻¹ := by
  calc w * V * w⁻¹ = σ0 ^ 2 * (σ1 * σ0 * σ1⁻¹) * σ1⁻¹ * (σ0 ^ 2)⁻¹ := by
        simp only [w, V]; group
    _ = σ0 ^ 2 * (σ0⁻¹ * σ1 * σ0) * σ1⁻¹ * (σ0 ^ 2)⁻¹ := by rw [braid_conj₂]
    _ = σ0 * (σ1 * σ0 * σ1⁻¹) * (σ0 ^ 2)⁻¹ := by group
    _ = σ0 * (σ0⁻¹ * σ1 * σ0) * (σ0 ^ 2)⁻¹ := by rw [braid_conj₂]
    _ = V⁻¹ := by simp only [V]; group

theorem V_isConj_V_inv : IsConj V V⁻¹ := isConj_iff.mpr ⟨w, V_conj_V_inv⟩

/-- The identity holds in every representation of `B₃` (in particular at `ρ` and at the
reduced Burau image), with no faithfulness hypothesis. -/
theorem map_conj_V_inv {H : Type*} [Group H] (φ : B3 →* H) :
    φ w * φ V * (φ w)⁻¹ = (φ V)⁻¹ := by
  rw [← map_inv, ← map_mul, ← map_mul, ← map_inv, V_conj_V_inv]

/-- `g = μ e⁻¹ = σ₀² V σ₀⁻²` is conjugate to its inverse, via `σ₀² (σ₀²σ₁) σ₀⁻²`. -/
theorem g_isConj_g_inv : IsConj g g⁻¹ :=
  ((g_isConj_V.symm).trans V_isConj_V_inv).trans g_inv_isConj_V_inv

/-- `Vⁿ` is conjugate to `V⁻ⁿ` in `B₃` for every `n`, by the same `σ₀²σ₁`. With `n = 2, 3`
these are the braid words of `4₁` and of the Borromean rings, `(σ₀σ₁⁻¹)ⁿ`. -/
theorem V_pow_isConj_inv (n : ℕ) : IsConj (V ^ n) (V ^ n)⁻¹ :=
  isConj_iff.mpr ⟨w, by rw [← conj_pow, V_conj_V_inv, inv_pow]⟩

/-- **Item 8.** `C0 = σ₀ V²` in `B₃` (the word form is `LeptonWordsCatMap.c0_word_eq`). -/
theorem c0_eq : c0 = σ0 * V ^ 2 := by simp only [c0, V, pow_two]; group

/-- **Item 8.** `C0 V⁻³ = σ₀σ₁σ₀⁻¹`, a conjugate of the generator `σ₁`. -/
theorem c0_V_inv_cube : c0 * (V ^ 3)⁻¹ = σ0 * σ1 * σ0⁻¹ := by
  simp only [c0, V, pow_succ, pow_zero, one_mul]; group

/-! ### The exponent sum -/

/-- Both generators to `1`; the braid relation is respected. -/
def expGen : Gen → Multiplicative ℤ := fun _ => Multiplicative.ofAdd 1

theorem expGen_rel : ∀ r ∈ braidRel, FreeGroup.lift expGen r = 1 := by
  intro r hr
  simp only [braidRel, Set.mem_singleton_iff] at hr
  subst hr
  simp only [map_mul, map_inv, FreeGroup.lift_apply_of, expGen]
  group

/-- The exponent sum (writhe of the closure) `B₃ →* Multiplicative ℤ`. -/
def expSum : B3 →* Multiplicative ℤ := PresentedGroup.toGroup expGen_rel

@[simp] theorem expSum_σ0 : expSum σ0 = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of expGen_rel
@[simp] theorem expSum_σ1 : expSum σ1 = Multiplicative.ofAdd 1 := PresentedGroup.toGroup.of expGen_rel

/-- **Items 5c, 9.** Exponent sums. -/
theorem expSum_e : (expSum e).toAdd = 3 := by
  simp [e, ← ofAdd_add]
theorem expSum_μ : (expSum μ).toAdd = 3 := by
  simp [μ, ← ofAdd_nsmul, ← ofAdd_neg, ← ofAdd_add]
theorem expSum_c0 : (expSum c0).toAdd = 1 := by
  simp [c0, ← ofAdd_nsmul, ← ofAdd_neg, ← ofAdd_add]
theorem expSum_V : (expSum V).toAdd = 0 := by
  simp [V, ← ofAdd_neg, ← ofAdd_add]
theorem expSum_V_cube : (expSum (V ^ 3)).toAdd = 0 := by
  rw [map_pow, toAdd_pow, expSum_V, smul_zero]
theorem expSum_g : (expSum g).toAdd = 0 := by
  rw [g, map_mul, map_inv, toAdd_mul, toAdd_inv, expSum_μ, expSum_e]; norm_num
theorem expSum_c0_e_inv : (expSum (c0 * e⁻¹)).toAdd = -2 := by
  rw [map_mul, map_inv, toAdd_mul, toAdd_inv, expSum_c0, expSum_e]; norm_num
theorem expSum_c0_μ_inv : (expSum (c0 * μ⁻¹)).toAdd = -2 := by
  rw [map_mul, map_inv, toAdd_mul, toAdd_inv, expSum_c0, expSum_μ]; norm_num

/-- `σ₁ = (σ₀σ₁) σ₀ (σ₀σ₁)⁻¹`: the generators are conjugate. -/
theorem σ1_conj_σ0 : σ1 = (σ0 * σ1) * σ0 * (σ0 * σ1)⁻¹ := by
  calc σ1 = (σ1 * σ0 * σ1) * (σ0 * σ1)⁻¹ := by group
    _ = (σ0 * σ1 * σ0) * (σ0 * σ1)⁻¹ := by rw [braid_relation]
    _ = (σ0 * σ1) * σ0 * (σ0 * σ1)⁻¹ := by group

/-- **Item 5c.** Every homomorphism from `B₃` to a commutative group factors through the
exponent sum: `φ x = (φ σ₀) ^ expSum x`. -/
theorem hom_eq_expSum {H : Type*} [CommGroup H] (φ : B3 →* H) (x : B3) :
    φ x = φ σ0 ^ (expSum x).toAdd := by
  have h1 : φ σ1 = φ σ0 := by
    rw [σ1_conj_σ0, map_mul, map_mul, map_inv]
    rw [mul_comm (φ (σ0 * σ1)) (φ σ0), mul_assoc, mul_inv_cancel, mul_one]
  let ψ : B3 →* H := (zpowersHom H (φ σ0)).comp expSum
  have hψ : φ = ψ := by
    apply PresentedGroup.ext
    intro x
    cases x
    · show φ σ0 = ψ σ0
      simp [ψ]
    · show φ σ1 = ψ σ1
      simp [ψ, h1]
  rw [hψ]
  simp [ψ]

/-- Every homomorphism from `B₃` to a commutative group kills `g = μ e⁻¹`
(exponent sum `0`). -/
theorem hom_g_eq_one {H : Type*} [CommGroup H] (φ : B3 →* H) : φ g = 1 := by
  rw [hom_eq_expSum φ g, expSum_g, zpow_zero]

/-! ### Obstructions, generic over a group -/

section Obstruction
variable {G A : Type*} [Group G] [AddCommGroup A] [NoZeroSMulDivisors ℕ A]

/-- **Item 5b.** A conjugation-invariant function that is odd under inversion vanishes on
every element conjugate to its own inverse (target 2-torsion-free). -/
theorem vanish_of_isConj_inv (φ : G → A) (hconj : ∀ c x : G, φ (c * x * c⁻¹) = φ x)
    (hodd : ∀ x : G, φ x⁻¹ = -φ x) {x : G} (hx : IsConj x x⁻¹) : φ x = 0 := by
  obtain ⟨c, hc⟩ := isConj_iff.mp hx
  have h : φ x = -φ x := by rw [← hodd, ← hc, hconj]
  have h2 : (2 : ℕ) • φ x = 0 := by rw [two_nsmul]; nth_rewrite 2 [h]; exact add_neg_cancel _
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left (by norm_num)

/-- **Item 5a.** A homomorphism `G →* Multiplicative A` is conjugation invariant and odd, so
it vanishes on every element conjugate to its inverse. -/
theorem hom_vanish_of_isConj_inv (f : G →* Multiplicative A) {x : G} (hx : IsConj x x⁻¹) :
    (f x).toAdd = 0 :=
  vanish_of_isConj_inv (fun y => (f y).toAdd)
    (fun c y => by simp [mul_comm (f c)])
    (fun y => by simp) hx

omit [NoZeroSMulDivisors ℕ A] in
/-- Homogeneity `φ (x ^ n) = n • φ x` (`n : ℤ`) implies oddness. -/
theorem odd_of_homogeneous (φ : G → A) (hhom : ∀ (x : G) (n : ℤ), φ (x ^ n) = n • φ x)
    (x : G) : φ x⁻¹ = -φ x := by
  have := hhom x (-1)
  rwa [zpow_neg_one, neg_one_zsmul] at this

/-- **Item 5b, quasimorphism form.** A conjugation-invariant homogeneous function (e.g. a
homogeneous quasimorphism; the defect bound is not needed) vanishes on every element
conjugate to its inverse. Generalises `RademacherReversible.rademacher_eq_zero_of_homogeneous`
(`qou-aspz`, `SL(2, ℤ)`, `ℝ`-valued) to any group and target. -/
theorem homogeneous_vanish_of_isConj_inv (φ : G → A)
    (hconj : ∀ c x : G, φ (c * x * c⁻¹) = φ x)
    (hhom : ∀ (x : G) (n : ℤ), φ (x ^ n) = n • φ x) {x : G} (hx : IsConj x x⁻¹) :
    φ x = 0 :=
  vanish_of_isConj_inv φ hconj (odd_of_homogeneous φ hhom) hx

omit [NoZeroSMulDivisors ℕ A] in
/-- **Item 5c.** The triangle rule `f(ab⁻¹) + f(bc⁻¹) = f(ac⁻¹)` makes `f` additive. -/
theorem additive_of_triangle (f : G → A)
    (htri : ∀ a b c : G, f (a * b⁻¹) + f (b * c⁻¹) = f (a * c⁻¹)) (x y : G) :
    f (x * y) = f x + f y := by
  have h := htri (x * y) y 1
  simp only [mul_inv_cancel_right, inv_one, mul_one] at h
  exact h.symm

omit [NoZeroSMulDivisors ℕ A] in
/-- The triangle-rule function as a homomorphism `G →* Multiplicative A`. -/
def homOfTriangle (f : G → A)
    (htri : ∀ a b c : G, f (a * b⁻¹) + f (b * c⁻¹) = f (a * c⁻¹)) : G →* Multiplicative A where
  toFun x := Multiplicative.ofAdd (f x)
  map_one' := by
    have h := htri 1 1 1
    simp only [mul_one, inv_one] at h
    have : f 1 = 0 := by
      have h' : f 1 + f 1 = f 1 + 0 := by rw [add_zero]; exact h
      exact add_left_cancel h'
    simp [this]
  map_mul' x y := by simp [additive_of_triangle f htri x y, ofAdd_add]

end Obstruction

/-- Every conjugation-invariant homogeneous function on `B₃` (2-torsion-free target) vanishes
on `(σ₀σ₁⁻¹)ⁿ` for all `n` and on `μ e⁻¹`. -/
theorem homogeneous_vanish_V_pow_and_g {A : Type*} [AddCommGroup A] [NoZeroSMulDivisors ℕ A]
    (φ : B3 → A) (hconj : ∀ c x : B3, φ (c * x * c⁻¹) = φ x)
    (hhom : ∀ (x : B3) (n : ℤ), φ (x ^ n) = n • φ x) :
    (∀ n : ℕ, φ (V ^ n) = 0) ∧ φ g = 0 :=
  ⟨fun n => homogeneous_vanish_of_isConj_inv φ hconj hhom (V_pow_isConj_inv n),
    homogeneous_vanish_of_isConj_inv φ hconj hhom g_isConj_g_inv⟩

/-- **Corollary (Item 5).** Any triangle-consistent rule `f : B₃ → A` is
`f x = (expSum x) • f σ₀`, hence `f g = 0`. -/
theorem triangle_rule_factors {A : Type*} [AddCommGroup A] [NoZeroSMulDivisors ℕ A]
    (f : B3 → A) (htri : ∀ a b c : B3, f (a * b⁻¹) + f (b * c⁻¹) = f (a * c⁻¹)) (x : B3) :
    f x = (expSum x).toAdd • f σ0 := by
  have h := congrArg Multiplicative.toAdd (hom_eq_expSum (homOfTriangle f htri) x)
  simpa [homOfTriangle] using h

/-- **Corollary (Item 5, generic ring & exponential-like map).** Over any commutative ring `K`
and 2-torsion-free abelian group `A`, any mass rule `m a / m b = E (f (a b⁻¹))` (with `/` read
as `* Ring.inverse`, the quotient over a field) with `E 0 = 1` and `f : B₃ → A`
triangle-consistent forces `m μ = m e`, once `m e` is a unit (over a field: `m e ≠ 0`).
Conjugation invariance of `f` is not even needed. -/
theorem ratio_rule_mass_eq {K A : Type*} [CommRing K] [AddCommGroup A] [NoZeroSMulDivisors ℕ A]
    (m : B3 → K) (f : B3 → A) (E : A → K) (hE0 : E 0 = 1)
    (htri : ∀ a b c : B3, f (a * b⁻¹) + f (b * c⁻¹) = f (a * c⁻¹))
    (hm : ∀ a b : B3, m a * Ring.inverse (m b) = E (f (a * b⁻¹))) (he : IsUnit (m e)) :
    m μ = m e := by
  have hg : f (μ * e⁻¹) = 0 := by
    rw [triangle_rule_factors f htri, ← g, expSum_g, zero_smul]
  have := hm μ e
  rw [hg, hE0] at this
  have h1 : m e * Ring.inverse (m e) = 1 := Ring.mul_inverse_cancel _ he
  linear_combination m e * this - m μ * h1

/-! ### `SL(2, ℤ)` invariants -/

theorem coe_ρ_V_inv : (ρ V⁻¹ : Matrix (Fin 2) (Fin 2) ℤ) = !![1, -1; -1, 2] := by
  rw [map_inv, SpecialLinearGroup.coe_inv, coe_ρ_V, adjugate_fin_two_of]

/-- `tr ρ(C0 V⁻¹) = 4`. -/
theorem trace_ρ_c0_V_inv : trace (ρ (c0 * V⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 4 := by
  rw [map_mul, SpecialLinearGroup.coe_mul, coe_ρ_c0, coe_ρ_V_inv]
  simp [trace_fin_two]

/-- `ρ(C0 V⁻²) = R`, trace 2 (parabolic). -/
theorem ρ_c0_V_inv_sq : ρ (c0 * (V ^ 2)⁻¹) = R := by
  have : c0 * (V ^ 2)⁻¹ = σ0 := by rw [c0_eq]; group
  rw [this, ρ_σ0]

theorem trace_ρ_c0_V_inv_sq : trace (ρ (c0 * (V ^ 2)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [ρ_c0_V_inv_sq, coe_R]; simp [trace_fin_two]

/-- `tr ρ(C0 V⁻³) = 2` (parabolic): `ρ(σ₀σ₁σ₀⁻¹) = [[0,1],[-1,2]]`. -/
theorem coe_ρ_c0_V_inv_cube :
    (ρ (c0 * (V ^ 3)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 2] := by
  rw [c0_V_inv_cube]
  have : ρ (σ0 * σ1 * σ0⁻¹) = R * Li * R⁻¹ := by simp
  rw [this]; sl2_compute

theorem trace_ρ_c0_V_inv_cube : trace (ρ (c0 * (V ^ 3)⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [coe_ρ_c0_V_inv_cube]; simp [trace_fin_two]

/-- `ρ(μ V⁻¹) = [[1,3],[0,1]]`, trace 2. -/
theorem coe_ρ_μ_V_inv : (ρ (μ * V⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 3; 0, 1] := by
  rw [map_mul, SpecialLinearGroup.coe_mul, coe_ρ_μ, coe_ρ_V_inv]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem trace_ρ_μ_V_inv : trace (ρ (μ * V⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 2 := by
  rw [coe_ρ_μ_V_inv]; simp [trace_fin_two]

/-- Commutator traces: `tr ρ⁅μ,e⁆ = 43`, `tr ρ⁅C0,e⁆ = 102`, `tr ρ⁅C0,μ⁆ = 75`. -/
theorem trace_ρ_comm_μ_e : trace (ρ ⁅μ, e⁆ : Matrix (Fin 2) (Fin 2) ℤ) = 43 := by
  rw [commutatorElement_def]
  simp only [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
    coe_ρ_μ, coe_ρ_e, adjugate_fin_two_of]
  simp [trace_fin_two]

theorem trace_ρ_comm_c0_e : trace (ρ ⁅c0, e⁆ : Matrix (Fin 2) (Fin 2) ℤ) = 102 := by
  rw [commutatorElement_def]
  simp only [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
    coe_ρ_c0, coe_ρ_e, adjugate_fin_two_of]
  simp [trace_fin_two]

theorem trace_ρ_comm_c0_μ : trace (ρ ⁅c0, μ⁆ : Matrix (Fin 2) (Fin 2) ℤ) = 75 := by
  rw [commutatorElement_def]
  simp only [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv,
    coe_ρ_c0, coe_ρ_μ, adjugate_fin_two_of]
  simp [trace_fin_two]

/-! ### Characteristic polynomials `det (t·1 − M)` (Alexander orders), any `CommRing` -/

section CharPoly
variable {K : Type*} [CommRing K]

/-- `det (t − M)` for an integer `2 × 2` matrix, read in `K`. -/
def charAt (M : Matrix (Fin 2) (Fin 2) ℤ) (t : K) : K :=
  det (t • (1 : Matrix (Fin 2) (Fin 2) K) - M.map (Int.cast : ℤ → K))

theorem charAt_eq (M : Matrix (Fin 2) (Fin 2) ℤ) (t : K) :
    charAt M t = t ^ 2 - (M 0 0 + M 1 1 : ℤ) * t + (M 0 0 * M 1 1 - M 0 1 * M 1 0 : ℤ) := by
  simp only [charAt, det_fin_two, Matrix.sub_apply, Matrix.smul_apply, Matrix.map_apply,
    Matrix.one_apply_eq, Matrix.one_apply_ne (show (0 : Fin 2) ≠ 1 by decide),
    Matrix.one_apply_ne (show (1 : Fin 2) ≠ 0 by decide), smul_eq_mul, mul_one, mul_zero]
  push_cast; ring

/-- `g`: `t² − 3t + 1`. -/
theorem charAt_g (t : K) : charAt (ρ g : Matrix (Fin 2) (Fin 2) ℤ) t = t ^ 2 - 3 * t + 1 := by
  rw [charAt_eq, coe_ρ_g]; simp

/-- `V`: `t² − 3t + 1`. -/
theorem charAt_V (t : K) : charAt (ρ V : Matrix (Fin 2) (Fin 2) ℤ) t = t ^ 2 - 3 * t + 1 := by
  rw [charAt_eq, coe_ρ_V]; simp

/-- `C0 e⁻¹`: `(t − 1)²`. -/
theorem charAt_c0_e_inv (t : K) :
    charAt (ρ (c0 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) t = (t - 1) ^ 2 := by
  rw [charAt_eq, coe_ρ_c0_einv]; simp; ring

/-- `C0 μ⁻¹`: `t² − t + 1 = Φ₆(t)`. -/
theorem charAt_c0_μ_inv (t : K) :
    charAt (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) t = t ^ 2 - t + 1 := by
  rw [charAt_eq, coe_ρ_c0_muinv]; simp

end CharPoly

/-! ### `ρ(C0 μ⁻¹)` has order 6 -/

theorem ρ_c0_μ_inv_cube : (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) ^ 3 = -1 := by
  rw [coe_ρ_c0_muinv]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two]

theorem ρ_c0_μ_inv_pow_six : (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) ^ 6 = 1 := by
  rw [show (6 : ℕ) = 3 * 2 from rfl, pow_mul, ρ_c0_μ_inv_cube]; simp

theorem ρ_c0_μ_inv_pow_ne_one (k : ℕ) (hk0 : 0 < k) (hk : k < 6) :
    (ρ (c0 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) ^ k ≠ 1 := by
  rw [coe_ρ_c0_muinv]
  intro h
  have h00 := congrFun (congrFun h 0) 0
  interval_cases k <;> simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two] at h00

theorem orderOf_ρ_c0_μ_inv : orderOf (ρ (c0 * μ⁻¹)) = 6 := by
  rw [orderOf_eq_iff (by norm_num)]
  refine ⟨?_, fun k hk hk0 h => ?_⟩
  · ext1; rw [SpecialLinearGroup.coe_pow, ρ_c0_μ_inv_pow_six]; rfl
  · apply ρ_c0_μ_inv_pow_ne_one k hk0 hk
    rw [← SpecialLinearGroup.coe_pow, h]; rfl

/-! ### Hecke `(2,1)`-block: `tr(σ₀σ₁⁻¹) + 2 = Δ_{4₁}(q²)` -/

section Hecke
open QOU.Observations.ConnectingBraidCatMap
variable {F : Type*} [CommRing F]

/-- `Δ_{4₁}(t) = −t + 3 − t⁻¹` (`t⁻¹` is `Ring.inverse t`, the inverse over a field). -/
noncomputable def alexFig8 (t : F) : F := -t + 3 - Ring.inverse t

/-- **Item 6.** On the standard 2-dimensional Hecke block (`T0`, `T1inv` of
`ConnectingBraidCatMap`, eigenvalues `q`, `−q⁻¹`), `tr(σ₀σ₁⁻¹) + 2 = Δ_{4₁}(q²)`. -/
theorem hecke_trace_V_add_two {q : F} (hq : IsUnit q) :
    Matrix.trace (T0 q * T1inv q) + 2 = alexFig8 (q ^ 2) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  rw [hecke_trace_L hq, alexFig8, ← Ring.inverse_pow]
  linear_combination (-(Ring.inverse q)*q^3 + (Ring.inverse q)*q - q^2 + 1) * h1

end Hecke

end QOU.Observations.ConnectorObstructions
