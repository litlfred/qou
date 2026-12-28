import BraidKnotOctonion.MassClassRingHom
import BraidKnotOctonion.BraidTraceWtrace

/-!
# The mass of a braid class is `1` at a primitive sixth root of unity, so it is never zero

The Hecke algebra has the one-dimensional representation `σ_a ↦ -q⁻¹`. It is multiplicative and it
does not see a strand without crossings, so it is a Markov trace, with parameter `-q⁻¹`. The Markov
trace of the mass has parameter `q³ (1 + q²)⁻¹`. If `q² - q + 1 = 0` then `1 + q² = q` and `q³ = -1`,
and the two parameters are both `q²`. A Markov trace is determined by its parameter, so there the
two traces agree (`braidTrace_eq_signRep`), and the framing factors turn the value into `1`
(`massClass_eq_one`).

A mass that is zero in the ground ring stays zero under every ring homomorphism. So a ground ring
that maps to a nontrivial ring with `q² - q + 1 = 0` contains no braid class of mass zero
(`massClass_ne_zero`) and no braid of trace zero (`braidTrace_ne_zero`).
-/

set_option autoImplicit false

namespace QOU.Torsion.BraidTraceNeverZero

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.JimboActionKernel QOU.IwahoriHecke.BraidTraceWtrace
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.Balanced
open QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.BraidGroup
open QOU.Torsion.MassTraceMarkov QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

section SignRep

variable {S : Type*} [CommRing S] (q qi : S)

/-- The one-dimensional representation `σ_a ↦ -q⁻¹` of the Hecke algebra. -/
noncomputable def signRep (n : ℕ) : Hecke S q qi n →ₐ[S] S :=
  Hecke.lift S q qi n (fun _ => -qi)
    (fun _ => by simp only [smul_eq_mul]; ring)
    (fun _ _ => rfl) (fun _ _ _ => rfl)

@[simp] theorem signRep_σ (n : ℕ) (i : Fin n) :
    signRep q qi n (Hecke.σ S q qi n i) = -qi :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

theorem signRep_heckeIncl (n : ℕ) (x : Hecke S q qi n) :
    signRep q qi (n + 1) (heckeIncl S q qi n x) = signRep q qi n x := by
  have h : (signRep q qi (n + 1)).comp (heckeIncl S q qi n) = signRep q qi n :=
    Hecke.hom_ext S q qi n fun i => by
      rw [AlgHom.comp_apply, heckeIncl_σ, signRep_σ, signRep_σ]
  exact DFunLike.congr_fun h x

/-- The representation `σ_a ↦ -q⁻¹` is a Markov trace, with parameter `z = -q⁻¹`. -/
noncomputable def signTrace {z : S} (hz : z = -qi) :
    MarkovTraceFamily S q qi z where
  tr n := (signRep q qi n).toLinearMap
  tr_one n := by simp
  tr_cyclic n x y := by simp [mul_comm]
  tr_incl n x := signRep_heckeIncl q qi n x
  tr_markov n x := by
    simp only [AlgHom.toLinearMap_apply, map_mul, signRep_heckeIncl]
    rw [signRep_σ, mul_comm, hz]

variable {q qi} {m : ℕ}

/-- If `q² - q + 1 = 0`, the trace of a braid is its image under `σ_a ↦ -q⁻¹`. -/
theorem braidTrace_eq_signRep (hqi : q * qi = 1) (h6 : q ^ 2 - q + 1 = 0) (β : BraidGroupN m) :
    braidTrace q qi hqi (wt q) (Ring.inverse (1 + q ^ 2)) β
      = signRep q qi m (heckeImageOf hqi β) := by
  have h1 : 1 + q ^ 2 = q := by linear_combination h6
  have hu : IsUnit (q ^ 2 + 1) := ⟨⟨q, qi, hqi, by rw [mul_comm, hqi]⟩, by rw [add_comm, h1]⟩
  have hinv : Ring.inverse (q ^ 2 + 1) * q = 1 := by
    have h := Ring.inverse_mul_cancel _ hu
    linear_combination h - Ring.inverse (q ^ 2 + 1) * h6
  have hz : q ^ 3 * Ring.inverse (q ^ 2 + 1) = -qi := by
    linear_combination q ^ 2 * hinv + qi * (q + 1) * h6 - q ^ 2 * hqi
  rw [braidTrace_eq_jimboTraceOf]
  exact markovTrace_unique (jimboMarkovOf q qi hqi hu) (signTrace q qi hz) m
    (heckeImageOf hqi β)

/-- The writhe factor times the image of a braid under `σ_a ↦ -q⁻¹`. -/
noncomputable def framedSign (hqi : q * qi = 1) (β : BraidGroupN m) : S :=
  ((writheFactor q qi hqi ^ braidWritheZ β : Sˣ) : S) * signRep q qi m (heckeImageOf hqi β)

theorem framedSign_mul (hqi : q * qi = 1) (β γ : BraidGroupN m) :
    framedSign hqi (β * γ) = framedSign hqi β * framedSign hqi γ := by
  simp only [framedSign, heckeImageOf, braidWritheZ_mul, zpow_add, map_mul, Units.val_mul]
  ring

theorem framedSign_one (hqi : q * qi = 1) : framedSign hqi (1 : BraidGroupN m) = 1 := by
  have h : braidWritheZ (1 : BraidGroupN m) = 0 := by simp [braidWritheZ]
  simp [framedSign, heckeImageOf, h]

/-- If `q² - q + 1 = 0`, every crossing contributes `q⁻² · (-q⁻¹) = -q⁻³ = 1`. -/
theorem framedSign_gen (hqi : q * qi = 1) (h6 : q ^ 2 - q + 1 = 0) (a : Fin m) :
    framedSign hqi (braidGen (coxA m) a) = 1 := by
  have h : heckeImageOf hqi (braidGen (coxA m) a) = Hecke.σ S q qi m a := by
    rw [heckeImageOf, heckeRep_braidGen_val, AlgEquiv.symm_apply_eq, skeinCoxAEquivOf_σ]
  rw [framedSign, h, signRep_σ, braidWritheZ_gen, zpow_one, val_writheFactor]
  linear_combination (-qi ^ 3) * (q + 1) * h6 + ((q * qi) ^ 2 + q * qi + 1) * hqi

theorem framedSign_eq_one (hqi : q * qi = 1) (h6 : q ^ 2 - q + 1 = 0) (β : BraidGroupN m) :
    framedSign hqi β = 1 := by
  obtain ⟨ℓs, rfl⟩ := exists_wordBraid β
  induction ℓs with
  | nil => simpa [wordBraid] using framedSign_one (m := m) hqi
  | cons ℓ ℓs ih =>
    have hw : wordBraid (ℓ :: ℓs) = letterBraid ℓ * wordBraid ℓs := by simp [wordBraid]
    rw [hw, framedSign_mul, ih, mul_one]
    have hg := framedSign_gen hqi h6 ℓ.1
    unfold letterBraid
    split_ifs
    · exact hg
    · have h := framedSign_mul hqi (braidGen (coxA m) ℓ.1)⁻¹ (braidGen (coxA m) ℓ.1)
      rwa [inv_mul_cancel, framedSign_one, hg, mul_one, eq_comm] at h

/-- **At a primitive sixth root of unity every braid class has mass `1`.** The ring is any
commutative ring in which `q² - q + 1 = 0`. -/
theorem massClass_eq_one {wi : S} (hqi : q * qi = 1) (h6 : q ^ 2 - q + 1 = 0) (w : Fin 2 → S)
    (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (c : BraidClass) :
    massClass q qi wi hqi w hw h0 h1 c = 1 := by
  obtain ⟨m, ℓs, rfl⟩ := exists_word_of_braidClass c
  have hwt : w = wt q := by
    funext i
    fin_cases i <;> simp [wt, h0, h1]
  have hwi : wi = Ring.inverse (1 + q ^ 2) := by
    have hu : IsUnit (1 + q ^ 2) := ⟨⟨_, wi, hw, by rw [mul_comm, hw]⟩, rfl⟩
    linear_combination (-wi) * Ring.inverse_mul_cancel _ hu + Ring.inverse (1 + q ^ 2) * hw
  have hs : strandFactor q qi wi hqi hw = 1 := by
    ext
    rw [val_strandFactor, Units.val_one]
    linear_combination qi * h6 + hqi
  rw [massClass_classOf, jonesFn, hs, one_pow, Units.val_one, one_mul, hwt, hwi,
    braidTrace_eq_signRep hqi h6]
  exact framedSign_eq_one hqi h6 _

end SignRep

variable {R S : Type*} [CommRing R] [CommRing S] [Nontrivial S] (q qi wi : R)

/-- **The mass of a braid class is never zero**, in any ground ring that maps to a nontrivial ring
in which `q² - q + 1 = 0`. -/
theorem massClass_ne_zero (φ : R →+* S) (hφ : φ q ^ 2 - φ q + 1 = 0) (hqi : q * qi = 1)
    (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    (c : BraidClass) : massClass q qi wi hqi w hw h0 h1 c ≠ 0 := by
  intro h
  have e := congrArg φ h
  rw [map_massClass, massClass_eq_one _ hφ, map_zero] at e
  exact one_ne_zero e

/-- **The trace of a braid is never zero**, under the same hypotheses. -/
theorem braidTrace_ne_zero {m : ℕ} (φ : R →+* S) (hφ : φ q ^ 2 - φ q + 1 = 0) (hqi : q * qi = 1)
    (w : Fin 2 → R) (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
    (β : BraidGroupN m) : braidTrace q qi hqi w wi β ≠ 0 := by
  intro h
  refine massClass_ne_zero q qi wi φ hφ hqi w hw h0 h1
    (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, β⟩) ?_
  rw [massClass_classOf, jonesFn, h, mul_zero]

end QOU.Torsion.BraidTraceNeverZero
