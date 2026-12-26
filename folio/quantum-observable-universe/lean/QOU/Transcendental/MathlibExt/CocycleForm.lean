import QOU.Transcendental.MathlibExt.CocycleForm.ExistsEqFillAdd

/-!
# The form of a cocycle, and its growth

Let a group `Γ` act by linear maps on a convex open set `U`, with a cutoff function `χ`.  A closed
`Γ`-invariant form `η` of degree `q` has a homogeneous cocycle `b`, given by the integrals of `η`
over the straight simplices with vertices in an orbit.  Then `η` is the sum of the differential of
a `Γ`-invariant form and of the form `∑ b(γ₀, …, γ_q) χ_{γ₀} dχ_{γ₁} ∧ … ∧ dχ_{γ_q}`, up to a sign.
The second form depends on `b` and `χ` only, so its growth is that of the derivatives of `χ`.

* `SmoothForms.Cutoff.exists_eq_fill_add`: the decomposition, with a further property.
* `SmoothForms.Cutoff.exists_eq_growth_add`: each class has a representative of growth `q`.

Archimedean step: T3 `SmoothForms.Cutoff.exists_eq_growth_add`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

/-- **The growth of the form of a cocycle.**  If only finitely many translates of the cutoff
function are not zero near a point `a(x) o`, and their derivatives have growth zero, then a closed
invariant form of degree `q` is a form of growth `q` up to the differential of an invariant form.
The form of growth `q` is invariant under each map that leaves the translates of the cutoff function
invariant.
-/
theorem exists_eq_growth_add (hU : Convex ℝ (U : Set E)) (hH : ∀ x, 1 ≤ H x) (T : Finset Γ)
    (hT : ∀ x, ∀ᶠ y in 𝓝 (a x o), ∀ g ∉ T, c.χ (A.act g⁻¹ y) = 0)
    (hχ : ∀ g ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
      ‖iteratedFDeriv ℝ j (fun y => c.χ (A.act g⁻¹ (a x y))) o‖ ≤ C * H x ^ j)
    (ho : o ∈ U) (L : Γ → E →L[ℝ] E) (hL : ∀ g, A.act g = L g) (x : Γ → U)
    (hx : ∀ g γ, (x (g * γ) : E) = A.act g (x γ)) (q : ℕ) (η : smoothForms F U q) (hη : d η = 0)
    (hηΓ : η ∈ (A.formsρ σ q).invariants) :
    ∃ ζ ∈ (A.formsρ σ q).invariants, Growth a ha o H q ζ ∧
      (∀ (z : E → E) (hz : ContDiffOn ℝ ∞ z U) (hzU : MapsTo z U U),
        (∀ g, ∀ y ∈ U, c.χ (A.act g⁻¹ (z y)) = c.χ (A.act g⁻¹ y)) → pull z hz hzU ζ = ζ) ∧
      ∃ ξ : TotalForms F U, (∀ g, A.totalRho σ g ξ = ξ) ∧ η = ζ + totalD ξ q := by
  have hA {e k : ℕ} (w : (Fin (k + 1) → Γ) → TotalForms F U)
      (hw : ∀ γ n, Growth a ha o H e (w γ n)) (γ : Fin k → Γ) (n : ℕ) :
      Growth a ha o H e (fill (c.totalAvg σ) k w γ n) :=
    c.growth_average σ ho hH T hT hχ _ n fun g => hw (Fin.cons g γ) n
  have hD {e : ℕ} (t : TotalForms F U) (ht : ∀ n, Growth a ha o H e (t n)) (n : ℕ) :
      Growth a ha o H (e + 1) (totalD t n) :=
    match n with
    | 0 => Growth.zero
    | n + 1 => (ht n).d ho
  let Z : Set (TotalForms F U) := {t | ∀ (z : E → E) (hz : ContDiffOn ℝ ∞ z U) (hzU : MapsTo z U U),
    (∀ g, ∀ y ∈ U, c.χ (A.act g⁻¹ (z y)) = c.χ (A.act g⁻¹ y)) → ∀ n, pull z hz hzU (t n) = t n}
  have hZ {k : ℕ} (w : (Fin (k + 1) → Γ) → TotalForms F U) (hw : ∀ γ, w γ ∈ Z) (γ : Fin k → Γ) :
      fill (c.totalAvg σ) k w γ ∈ Z := fun z hz hzU h n =>
    c.pull_totalAvg σ hz hzU h n _ fun g => hw (Fin.cons g γ) z hz hzU h n
  obtain ⟨w, hw, hwΓ, ξ, hξ, h⟩ := c.exists_eq_fill_add σ hU L hL x hx q η hη hηΓ
    (fun k => {w | k ≤ q + 1 ∧ (∀ γ n, Growth a ha o H (q + 1 - k) (w γ n)) ∧ ∀ γ, w γ ∈ Z})
    (fun k w ⟨hk, hw, hwZ⟩ => ⟨Nat.le_of_succ_le hk, fun γ n =>
      (hD _ (hA w hw γ) n).mono hH (by omega), fun γ z hz hzU h =>
        pull_totalD hz hzU _ (hZ w hwZ γ z hz hzU h)⟩)
    fun b => ⟨le_rfl, fun γ n => (growth_constTotal ho hH (b γ) n).mono hH (Nat.zero_le _),
      fun γ z hz hzU _ => pull_constTotal hz hzU (b γ)⟩
  exact ⟨_, hwΓ, (hA w hw.2.1 Fin.elim0 q).mono hH (by omega),
    fun z hz hzU h => hZ w hw.2.2 Fin.elim0 z hz hzU h q, ξ, hξ, h⟩

end Cutoff

end MathlibExt.SmoothForms
