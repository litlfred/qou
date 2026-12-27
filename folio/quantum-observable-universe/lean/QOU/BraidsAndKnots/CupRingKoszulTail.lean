import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.Exact

/-!
# The tail of Zhang's sequence for the cup algebra, over a commutative ring

`A = R⟨x₁,…,xₙ⟩ / (f)`, `f = Σ E_ij x_i x_j`, over a commutative ring `R`. Words of length `d` are
`Fin d → Fin n`; `T d` is the free module on them, `I E d ≤ T d` the degree-`d` part of the ideal
of `f`, built by appending letters on the right:

`I (d+2) = Σ_j (I (d+1)) x_j + T d · f`,

and `Q E d = T d ⧸ I E d` is the degree-`d` piece. With `ℓ_j = Σ_i E_ij x_i`, the maps

`Q d --ψ--> (Q (d+1))ⁿ --φ--> Q (d+2) --> 0`,  `ψ c = (c ℓ_j)_j`,  `φ a = Σ_j a_j x_j`,

form an exact sequence with `φ` onto (`exact_ψ_φ`, `φ_surjective`), over every commutative ring.
-/

namespace QOU.BraidsAndKnots.CupRingKoszulTail

variable {n : ℕ} {R : Type*} [CommRing R]

/-- The free module on the words of length `d`. -/
abbrev T (n : ℕ) (R : Type*) [CommRing R] (d : ℕ) := (Fin d → Fin n) →₀ R

/-- Appending the letter `j` on the right. -/
noncomputable def snocMap (j : Fin n) (d : ℕ) : T n R d →ₗ[R] T n R (d + 1) :=
  Finsupp.lmapDomain R R (fun w => Fin.snoc (α := fun _ => Fin n) w j)

/-- Right multiplication by `ℓ_j = Σ_i E_ij x_i`. -/
noncomputable def ellMap (E : Fin n → Fin n → R) (j : Fin n) (d : ℕ) : T n R d →ₗ[R] T n R (d + 1) :=
  ∑ i, E i j • snocMap i d

/-- Right multiplication by the cup `f = Σ_j ℓ_j x_j`. -/
noncomputable def cupMap (E : Fin n → Fin n → R) (d : ℕ) : T n R d →ₗ[R] T n R (d + 2) :=
  ∑ j, snocMap j (d + 1) ∘ₗ ellMap E j d

/-- The degree-`d` part of the two-sided ideal of the cup. -/
noncomputable def I (E : Fin n → Fin n → R) : (d : ℕ) → Submodule R (T n R d)
  | 0 => ⊥
  | 1 => ⊥
  | d + 2 => (⨆ j, (I E (d + 1)).map (snocMap j (d + 1))) ⊔ LinearMap.range (cupMap E d)

/-- The degree-`d` piece of the cup algebra. -/
abbrev Q (E : Fin n → Fin n → R) (d : ℕ) := T n R d ⧸ I E d

theorem I_succ_succ (E : Fin n → Fin n → R) (d : ℕ) :
    I E (d + 2) = (⨆ j, (I E (d + 1)).map (snocMap j (d + 1))) ⊔ LinearMap.range (cupMap E d) :=
  by rw [I]

theorem snocMap_I (E : Fin n → Fin n → R) (j : Fin n) (d : ℕ) :
    (I E d).map (snocMap j d) ≤ I E (d + 1) := by
  cases d with
  | zero => simp [I]
  | succ d =>
    rw [I_succ_succ]
    exact le_sup_of_le_left (le_iSup (fun j => (I E (d + 1)).map (snocMap j (d + 1))) j)

theorem ellMap_I (E : Fin n → Fin n → R) (j : Fin n) (d : ℕ) :
    (I E d).map (ellMap E j d) ≤ I E (d + 1) := by
  rw [Submodule.map_le_iff_le_comap]
  intro x hx
  rw [Submodule.mem_comap, ellMap, LinearMap.coeFn_sum, Finset.sum_apply]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [LinearMap.smul_apply]
  exact Submodule.smul_mem _ _ (snocMap_I E i d ⟨x, hx, rfl⟩)

/-! ## Splitting a word at its last letter -/

/-- `T (d+1) ≅ (T d)ⁿ`, by the last letter. -/
noncomputable def splitEquiv (d : ℕ) : (Fin n → T n R d) ≃ₗ[R] T n R (d + 1) :=
  (Finsupp.linearEquivFunOnFinite R (T n R d) (Fin n)).symm ≪≫ₗ
    (Finsupp.finsuppProdLEquiv R).symm ≪≫ₗ
    Finsupp.domLCongr (Fin.snocEquiv fun _ => Fin n)

theorem splitEquiv_single (d : ℕ) (k : Fin n) (b : T n R d) :
    splitEquiv d (Pi.single k b) = snocMap k d b := by
  induction b using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [Pi.single_add, map_add, hx, hy, map_add]
  | single w r =>
    rw [show (Pi.single k (Finsupp.single w r) : Fin n → T n R d) =
      Finsupp.linearEquivFunOnFinite R (T n R d) (Fin n) (Finsupp.single k (Finsupp.single w r)) by
        ext j : 1; simp [Finsupp.single_apply, Pi.single_apply, eq_comm]]
    simp only [splitEquiv, LinearEquiv.trans_apply, LinearEquiv.symm_apply_apply]
    rw [show (Finsupp.finsuppProdLEquiv R).symm (Finsupp.single k (Finsupp.single w r)) =
      Finsupp.single (k, w) r from (Finsupp.finsuppProdLEquiv R).symm_apply_eq.2 (by
        simp [Finsupp.finsuppProdLEquiv, Finsupp.finsuppProdEquiv])]
    simp [snocMap, Fin.snocEquiv]

theorem splitEquiv_apply (d : ℕ) (a : Fin n → T n R d) :
    splitEquiv d a = ∑ k, snocMap k d (a k) := by
  conv_lhs => rw [← Finset.univ_sum_single a]
  rw [map_sum]
  exact Finset.sum_congr rfl fun k _ => splitEquiv_single d k (a k)

theorem splitEquiv_symm_snocMap (d : ℕ) (k : Fin n) (b : T n R d) :
    (splitEquiv d).symm (snocMap k d b) = Pi.single k b := by
  rw [← splitEquiv_single, LinearEquiv.symm_apply_apply]

/-- `φ`: `(a_j)_j ↦ Σ_j a_j x_j`. -/
noncomputable def φ (E : Fin n → Fin n → R) (d : ℕ) : (Fin n → Q E (d + 1)) →ₗ[R] Q E (d + 2) :=
  ∑ j, ((I E (d + 1)).mapQ (I E (d + 2)) (snocMap j (d + 1))
    (Submodule.map_le_iff_le_comap.1 (snocMap_I E j (d + 1)))) ∘ₗ LinearMap.proj j

/-- `ψ`: `c ↦ (c ℓ_j)_j`. -/
noncomputable def ψ (E : Fin n → Fin n → R) (d : ℕ) : Q E d →ₗ[R] (Fin n → Q E (d + 1)) :=
  LinearMap.pi fun j => (I E d).mapQ (I E (d + 1)) (ellMap E j d)
    (Submodule.map_le_iff_le_comap.1 (ellMap_I E j d))

theorem cupMap_eq (E : Fin n → Fin n → R) (d : ℕ) (c : T n R d) :
    cupMap E d c = splitEquiv (d + 1) (fun j => ellMap E j d c) := by
  rw [splitEquiv_apply, cupMap, LinearMap.coeFn_sum, Finset.sum_apply]
  rfl

/-- **Membership in `I (d+2)`, letter by letter.** `Σ_j a_j x_j` lies in the ideal iff there is
one `c` with `a_j − c ℓ_j` in the ideal for every `j`. -/
theorem split_mem_I_iff (E : Fin n → Fin n → R) (d : ℕ) (a : Fin n → T n R (d + 1)) :
    splitEquiv (d + 1) a ∈ I E (d + 2) ↔ ∃ c, ∀ j, a j - ellMap E j d c ∈ I E (d + 1) := by
  set S : Submodule R (T n R (d + 2)) :=
    (Submodule.pi Set.univ fun _ : Fin n => I E (d + 1)).comap (splitEquiv (d + 1)).symm.toLinearMap
  have hS : (⨆ j, (I E (d + 1)).map (snocMap j (d + 1))) ≤ S := by
    refine iSup_le fun k => ?_
    rintro _ ⟨b, hb, rfl⟩
    rw [Submodule.mem_comap, LinearEquiv.coe_coe, splitEquiv_symm_snocMap]
    intro j _
    by_cases hj : j = k
    · subst hj; simpa using hb
    · simp [hj]
  constructor
  · intro h
    rw [I_succ_succ, Submodule.mem_sup] at h
    obtain ⟨y, hy, z, ⟨c, rfl⟩, hyz⟩ := h
    refine ⟨c, fun j => ?_⟩
    have hy' := hS hy
    rw [Submodule.mem_comap, LinearEquiv.coe_coe] at hy'
    have : a = (splitEquiv (d + 1)).symm y + fun j => ellMap E j d c := by
      rw [← LinearEquiv.symm_apply_apply (splitEquiv (d + 1)) a, ← hyz, map_add, cupMap_eq,
        LinearEquiv.symm_apply_apply]
    rw [this, Pi.add_apply, add_sub_cancel_right]
    exact hy' j (Set.mem_univ _)
  · rintro ⟨c, hc⟩
    have : splitEquiv (d + 1) a =
        splitEquiv (d + 1) (fun j => a j - ellMap E j d c) + cupMap E d c := by
      rw [cupMap_eq, ← map_add]
      congr 1
      funext j
      simp
    rw [this, I_succ_succ]
    refine Submodule.add_mem_sup ?_ ⟨c, rfl⟩
    rw [splitEquiv_apply]
    refine Submodule.sum_mem _ fun j _ => ?_
    exact Submodule.mem_iSup_of_mem j ⟨_, hc j, rfl⟩

theorem φ_mk (E : Fin n → Fin n → R) (d : ℕ) (a : Fin n → T n R (d + 1)) :
    φ E d (fun j => Submodule.Quotient.mk (a j)) = Submodule.Quotient.mk (splitEquiv (d + 1) a) := by
  rw [splitEquiv_apply, φ, LinearMap.coeFn_sum, Finset.sum_apply, ← Submodule.mkQ_apply, map_sum]
  rfl

theorem ψ_mk (E : Fin n → Fin n → R) (d : ℕ) (c : T n R d) :
    ψ E d (Submodule.Quotient.mk c) = fun j => Submodule.Quotient.mk (ellMap E j d c) :=
  rfl

theorem mk_surjective_pi (E : Fin n → Fin n → R) (d : ℕ) :
    Function.Surjective fun (a : Fin n → T n R d) j => (Submodule.Quotient.mk (a j) : Q E d) :=
  Function.Surjective.piMap fun _ => Submodule.Quotient.mk_surjective _

/-- **Zhang's sequence is exact at `(Q (d+1))ⁿ`**, over every commutative ring. -/
theorem exact_ψ_φ (E : Fin n → Fin n → R) (d : ℕ) : Function.Exact (ψ E d) (φ E d) := by
  intro y
  obtain ⟨a, rfl⟩ := mk_surjective_pi E (d + 1) y
  rw [φ_mk, Submodule.Quotient.mk_eq_zero, split_mem_I_iff]
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨Submodule.Quotient.mk c, ?_⟩
    rw [ψ_mk]
    funext j
    exact ((Submodule.Quotient.eq _).2 (hc j)).symm
  · rintro ⟨c, hc⟩
    obtain ⟨c, rfl⟩ := Submodule.Quotient.mk_surjective _ c
    refine ⟨c, fun j => ?_⟩
    rw [ψ_mk] at hc
    exact (Submodule.Quotient.eq _).1 (congrFun hc j).symm

/-- **`φ` is onto**: every word of length `d+2` ends in a letter. -/
theorem φ_surjective (E : Fin n → Fin n → R) (d : ℕ) : Function.Surjective (φ E d) := by
  intro z
  obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ z
  refine ⟨fun j => Submodule.Quotient.mk ((splitEquiv (d + 1)).symm t j), ?_⟩
  rw [φ_mk, LinearEquiv.apply_symm_apply]

end QOU.BraidsAndKnots.CupRingKoszulTail
