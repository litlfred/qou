import MathlibExt.ConfigurationSequence
import MathlibExt.ConfigurationClass

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Alternating cocycles on configurations

Let `X` be a family of configurations in general position for a group `G`. A function `ψ` on configurations of
`n + 1` points with values in a module `M` over a `ℚ`-algebra `k`, that is alternating, invariant under `G`,
and zero on boundaries, gives a linear map `H_0(G; Z_n) → M`.

* `AlternatingChains.Config.IsCocycle`: these conditions.
* `AlternatingChains.Config.value`: the linear map.
* `AlternatingChains.Config.value_toZ`: its value on the boundary of a configuration.
-/

open CategoryTheory groupHomology KTheory Finsupp

universe u

namespace AlternatingChains

namespace Config

variable (k : Type u) {G V : Type u} [CommRing k] [Group G] [MulAction G V] (X : Config G V)
  {M : Type u} [AddCommGroup M] [Module k M]

/-- An alternating function on configurations of `n + 1` points that is invariant and zero on boundaries. -/
structure IsCocycle (n : ℕ) (ψ : (Fin (n + 1) → V) → M) : Prop where
  perm (σ : Equiv.Perm (Fin (n + 1))) (x) : x ∈ X.S (n + 1) → ψ (x ∘ σ) = Equiv.Perm.sign σ • ψ x
  smul (g : G) (x) : x ∈ X.S (n + 1) → ψ (g • x) = ψ x
  bdry (x) : x ∈ X.S (n + 2) → ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • ψ (x ∘ i.succAbove) = 0

noncomputable section

variable {X} {n : ℕ} {ψ : (Fin (n + 1) → V) → M}

theorem exists_linear [Algebra ℚ k] (h : X.IsCocycle k n ψ) : ∃ χ : X.chains k (n + 1) →ₗ[k] M,
    ∀ x (hx : x ∈ X.S (n + 1)), χ ⟨wedge k x, wedge_mem k hx⟩ = ψ x := by
  have hu := (IsUnit.mk0 ((n + 1).factorial : ℚ) (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))).map (algebraMap ℚ k)
  rw [map_natCast] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  refine ⟨c • (linearCombination k fun x : X.S (n + 1) => ψ x.1) ∘ₗ X.orderedLinear k (n + 1), fun x hx => ?_⟩
  rw [LinearMap.smul_apply, LinearMap.comp_apply, orderedLinear_wedge k hx, map_sum]
  have e (σ : Equiv.Perm (Fin (n + 1))) : (linearCombination k fun x : X.S (n + 1) => ψ x.1)
      (Equiv.Perm.sign σ • single ⟨x ∘ σ, X.perm_mem σ hx⟩ 1) = ψ x := by
    rw [LinearMap.map_smul_of_tower, linearCombination_single, one_smul, h.perm σ x hx, smul_smul,
      Int.units_mul_self, one_smul]
  rw [Finset.sum_congr rfl fun σ _ => e σ, Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul k, smul_smul, hc, one_smul]

theorem exists_value [Algebra ℚ k] (hX : X.GeneralPosition) (h : X.IsCocycle k n ψ) :
    ∃ φ : X.Z k n ⟶ Rep.trivial k G M, ∀ x (hx : x ∈ X.S (n + 1)),
      φ.hom ((X.toZ k n).hom ⟨wedge k x, wedge_mem k hx⟩) = ψ x := by
  obtain ⟨χ, hχ⟩ := exists_linear k h
  let χ' : X.C k (n + 1) ⟶ Rep.trivial k G M :=
    Rep.ofHom ⟨χ, fun g => X.chains_ext k fun x hx => by
      have e : (⟨rep k G V g (wedge k x), X.rep_mem k (n + 1) g _ (wedge_mem k hx)⟩ : X.chains k (n + 1)) =
        ⟨wedge k (g • x), wedge_mem k (X.smul_mem g hx)⟩ := Subtype.ext (rep_wedge g x)
      change χ ⟨rep k G V g (wedge k x), _⟩ = χ ⟨wedge k x, _⟩
      rw [e, hχ _ (X.smul_mem g hx), hχ _ hx, h.smul g x hx]⟩
  have hz (z : X.chains k (n + 1)) (hz : bd k z.1 = 0) : χ z = 0 := by
    obtain ⟨w, hw, hwz⟩ := exists_bd_eq k hX (z := z.1) ⟨z.2, hz⟩
    have h₀ : χ ∘ₗ (bd k).restrict (X.bd_mem k (n + 1)) = 0 := X.chains_ext k fun x hx => by
      have e : (bd k).restrict (X.bd_mem k (n + 1)) ⟨wedge k x, wedge_mem k hx⟩ =
          ∑ i : Fin (n + 2), (-1 : k) ^ (i : ℕ) • (⟨wedge k (x ∘ i.succAbove), wedge_mem k (X.face_mem i hx)⟩ :
            X.chains k (n + 1)) := Subtype.ext (by
        rw [Submodule.coe_sum]; exact bd_wedge k x)
      rw [LinearMap.comp_apply, e, map_sum, LinearMap.zero_apply, ← h.bdry x hx]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, hχ _ (X.face_mem i hx)]
    have h₁ := LinearMap.congr_fun h₀ ⟨w, hw⟩
    rw [← show (bd k).restrict (X.bd_mem k (n + 1)) ⟨w, hw⟩ = z from Subtype.ext hwz]
    exact h₁
  have hS := sequence_shortExact k hX n
  have := hS.mono_f
  have := hS.epi_g
  have hw : X.incl k (n + 1) ≫ χ' = 0 :=
    Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z =>
      hz ⟨z.1, z.2.1⟩ z.2.2))
  refine ⟨hS.exact.desc χ' hw, fun x hx => ?_⟩
  have e := hS.exact.g_desc χ' hw
  exact (congrArg (fun F => F.hom ⟨wedge k x, wedge_mem k hx⟩) e).trans (hχ x hx)

/-- **The linear map `H_0(G; Z_n) → M`** given by an alternating cocycle. -/
def value [Algebra ℚ k] (hX : X.GeneralPosition) (h : X.IsCocycle k n ψ) : groupHomology (X.Z k n) 0 →ₗ[k] M :=
  OrderedClique.coinv k _ (exists_value k hX h).choose

/-- The class in `H_0(G; Z_n)` of the boundary of a configuration. -/
def bdClass (X : Config G V) {x : Fin (n + 1) → V} (hx : x ∈ X.S (n + 1)) : groupHomology (X.Z k n) 0 :=
  (H0π (X.Z k n)).hom ((X.toZ k n).hom ⟨wedge k x, wedge_mem k hx⟩)

theorem value_bdClass [Algebra ℚ k] (hX : X.GeneralPosition) (h : X.IsCocycle k n ψ) {x : Fin (n + 1) → V}
    (hx : x ∈ X.S (n + 1)) : value k hX h (bdClass k X hx) = ψ x :=
  (OrderedClique.coinv_π k _ _ _).trans ((exists_value k hX h).choose_spec x hx)

/-- The classes of the boundaries of configurations span `H_0(G; Z_n)`. -/
theorem bdClass_induction (hX : X.GeneralPosition) {P : groupHomology (X.Z k n) 0 → Prop} (h0 : P 0)
    (hadd : ∀ x y, P x → P y → P (x + y)) (hsmul : ∀ (c : k) x, P x → P (c • x))
    (h : ∀ x (hx : x ∈ X.S (n + 1)), P (bdClass k X hx)) (y) : P y := by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective (H0π (X.Z k n))).1 inferInstance y
  obtain ⟨w, hw, hwz⟩ := exists_bd_eq k hX z.2
  let F : X.chains k (n + 1) →ₗ[k] groupHomology (X.Z k n) 0 := (H0π (X.Z k n)).hom ∘ₗ (X.toZ k n).hom.toLinearMap
  have e : (H0π (X.Z k n)).hom z = F ⟨w, hw⟩ := congrArg _ (Subtype.ext hwz).symm
  rw [e]
  clear e hwz
  induction hw using Submodule.span_induction with
  | mem w hw => obtain ⟨x, hx, rfl⟩ := hw; exact h x hx
  | zero => exact (map_zero F).symm ▸ h0
  | add a b ha hb h₁ h₂ => exact (map_add F ⟨a, ha⟩ ⟨b, hb⟩) ▸ hadd _ _ h₁ h₂
  | smul c a ha h₁ => exact (map_smul F c ⟨a, ha⟩) ▸ hsmul c _ h₁

theorem bdClass_smul (g : G) {x : Fin (n + 1) → V} (hx : x ∈ X.S (n + 1)) :
    bdClass k X (X.smul_mem g hx) = bdClass k X hx := by
  refine Eq.trans (congrArg (H0π (X.Z k n)).hom (Subtype.ext ?_)) (proj_rho (X.Z k n) g _)
  change bd k (wedge k (g • x)) = rep k G V g (bd k (wedge k x))
  rw [← bd_rep, rep_wedge]

end

end Config

end AlternatingChains
