import MathlibExt.SmallSingularChains

/-!
# Cocycles that vanish on small simplices

Let `A` be an affine simplicial set (for instance the singular simplices of a space) and let
`I : C_{m+1} → G` be a linear functional on chains that vanishes on boundaries.

* If `∂ e` lies in a submodule `Q` stable under subdivision with `I ∘ T = 0` on `Q`, then `I` takes
  the same value on `e` and on each iterated barycentric subdivision of `e` (`apply_sS_pow`).
  The case used is `Q = ` chains on a sieve `D` where `I` vanishes, plus the multiples of a scalar
  `a` that acts as `0` on `G` (`Qmod`).
* If moreover `I` vanishes on the simplices of a sieve `V`, and every simplex of `e` becomes
  `V`-small after enough subdivisions, then `I e = 0` (`apply_eq_zero`).

**Why.** `e - S e = ∂ T e + T ∂ e`; `I` kills the first term because it kills boundaries, and the
second by the choice of `Q`. After enough subdivisions every simplex is in `V`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SubdivisionDetection

open Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains

universe u

variable {k : Type*} [CommRing k] {A : AffineSimplicial.{u}} {G : Type*} [AddCommGroup G]
  [Module k G]

/-- A functional that vanishes on the simplices of a sieve vanishes on its chains. -/
theorem apply_of_mem {n : ℕ} {I : SC A k n →ₗ[k] G} {V : Sieve A}
    (hV : ∀ σ : A.S n, V.P σ → I (single σ 1) = 0) {y : SC A k n} (hy : y ∈ Csm V k n) :
    I y = 0 :=
  (Submodule.mem_bot k).1 (map_mem_Csm_gen hV hy)
where
  map_mem_Csm_gen {n : ℕ} {I : SC A k n →ₗ[k] G} {V : Sieve A}
      (hV : ∀ σ : A.S n, V.P σ → I (single σ 1) = 0) {y : SC A k n} (hy : y ∈ Csm V k n) :
      I y ∈ (⊥ : Submodule k G) := by
    rw [Csm, supported_eq_span_single] at hy
    refine (Submodule.span_le (p := (⊥ : Submodule k G).comap I)).2 ?_ hy
    rintro _ ⟨σ, hσ, rfl⟩
    exact (Submodule.mem_bot k).2 (hV σ hσ)

variable {m : ℕ} {I : SC A k (m + 1) →ₗ[k] G} (hI : ∀ y, I (sbd (m + 1) y) = 0)
  {Q : Submodule k (SC A k m)} (hQS : ∀ y ∈ Q, sS m y ∈ Q) (hQT : ∀ y ∈ Q, I (sT m y) = 0)

include hI hQS hQT in
/-- `I` is invariant under subdivision of chains whose boundary lies in `Q`, a submodule that is
stable under subdivision and on which `I ∘ T = 0`. -/
theorem apply_sS_pow (r : ℕ) {e : SC A k (m + 1)} (he : sbd m e ∈ Q) :
    I ((sS (m + 1) ^ r) e) = I e ∧ sbd m ((sS (m + 1) ^ r) e) ∈ Q := by
  induction r with
  | zero => simpa using he
  | succ r ih =>
    rw [pow_succ', Module.End.mul_apply]
    set e' := (sS (m + 1) ^ r) e
    refine ⟨?_, by rw [sbd_sS]; exact hQS _ ih.2⟩
    have h := congrArg I (sbd_sT_add_sT_sbd m e')
    rw [map_add, hI, zero_add, hQT _ ih.2, map_sub] at h
    rw [← ih.1]
    exact (sub_eq_zero.1 h.symm).symm

/-- The chains on a sieve `D` plus the multiples of `a`. -/
def Qmod (k : Type*) [CommRing k] (D : Sieve A) (a : k) (m : ℕ) : Submodule k (SC A k m) :=
  Csm D k m ⊔ LinearMap.range (LinearMap.lsmul k (SC A k m) a)

theorem sS_mem_Qmod {D : Sieve A} {a : k} : ∀ y ∈ Qmod k D a m, sS m y ∈ Qmod k D a m := by
  intro y hy
  obtain ⟨y₁, h₁, _, ⟨y₂, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hy
  refine Submodule.mem_sup.2 ⟨_, sS_mem_Csm h₁, _, ⟨sS m y₂, rfl⟩, ?_⟩
  rw [map_add, LinearMap.lsmul_apply, LinearMap.lsmul_apply, map_smul]

theorem apply_sT_Qmod {D : Sieve A} (hD : ∀ σ : A.S (m + 1), D.P σ → I (single σ 1) = 0) {a : k}
    (ha : ∀ g : G, a • g = 0) : ∀ y ∈ Qmod k D a m, I (sT m y) = 0 := by
  intro y hy
  obtain ⟨y₁, h₁, _, ⟨y₂, rfl⟩, rfl⟩ := Submodule.mem_sup.1 hy
  rw [map_add, map_add, apply_of_mem hD (sT_mem_Csm h₁), LinearMap.lsmul_apply, map_smul, map_smul,
    ha, add_zero]

/-- Every chain whose simplices satisfy the Lebesgue condition becomes `V`-small after enough
subdivisions. -/
theorem exists_sS_pow_mem {n : ℕ} {P V : Sieve A} (hPV : ∀ σ : A.S n, P.P σ → ∃ r, Leb V σ r)
    {e : SC A k n} (he : e ∈ Csm P k n) : ∃ R, ∀ r, R ≤ r → (sS n ^ r) e ∈ Csm V k n := by
  rw [Csm, supported_eq_span_single] at he
  induction he using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨σ, hσ, rfl⟩ := hx
    obtain ⟨R, hR⟩ := hPV σ hσ
    exact ⟨R, fun r hr => sS_pow_mem (hR.mono hr)⟩
  | zero => exact ⟨0, fun r _ => by rw [map_zero]; exact Submodule.zero_mem _⟩
  | add x y _ _ hx hy =>
    obtain ⟨R, hR⟩ := hx
    obtain ⟨R', hR'⟩ := hy
    refine ⟨max R R', fun r hr => ?_⟩
    rw [map_add]
    exact Submodule.add_mem _ (hR r ((le_max_left _ _).trans hr))
      (hR' r ((le_max_right _ _).trans hr))
  | smul c x _ hx =>
    obtain ⟨R, hR⟩ := hx
    exact ⟨R, fun r hr => by rw [map_smul]; exact Submodule.smul_mem _ c (hR r hr)⟩

include hI in
/-- **Detection.** Let `I` vanish on boundaries, on the simplices of `D` and on the simplices of
`V`, and let `a` act as `0` on the values of `I`. Then `I` vanishes on every chain that becomes
`V`-small under subdivision and whose boundary is a chain on `D` plus a multiple of `a`. -/
theorem apply_eq_zero {D P V : Sieve A} (hD : ∀ σ : A.S (m + 1), D.P σ → I (single σ 1) = 0)
    (hV : ∀ σ : A.S (m + 1), V.P σ → I (single σ 1) = 0)
    (hPV : ∀ σ : A.S (m + 1), P.P σ → ∃ r, Leb V σ r) {a : k} (ha : ∀ g : G, a • g = 0)
    {e : SC A k (m + 1)} (he : e ∈ Csm P k (m + 1)) (hbd : sbd m e ∈ Qmod k D a m) : I e = 0 := by
  obtain ⟨R, hR⟩ := exists_sS_pow_mem hPV he
  rw [← (apply_sS_pow hI sS_mem_Qmod (apply_sT_Qmod hD ha) R hbd).1]
  exact apply_of_mem hV (hR R le_rfl)

end MathlibExt.SubdivisionDetection
