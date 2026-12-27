import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.Exact
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.Module.FinitePresentation
import QOU.BraidsAndKnots.CupRingPiece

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

/-- The ideal is finitely generated in each degree. -/
theorem I_fg (E : Fin n → Fin n → R) : ∀ d, (I E d).FG
  | 0 => by rw [I]; exact Submodule.fg_bot
  | 1 => by rw [I]; exact Submodule.fg_bot
  | d + 2 => by
    rw [I_succ_succ, LinearMap.range_eq_map]
    exact (Submodule.fg_iSup _ fun j => (I_fg E (d + 1)).map _).sup
      ((Module.Finite.fg_top).map _)

/-- Each piece is finitely presented. -/
instance (E : Fin n → Fin n → R) (d : ℕ) : Module.FinitePresentation R (Q E d) :=
  Module.finitePresentation_of_free_of_surjective (I E d).mkQ (Submodule.mkQ_surjective _)
    (by rw [Submodule.ker_mkQ]; exact I_fg E d)

/-! ## The bridge to the cup algebra

`toMA d` sends a word `w : Fin d → Fin n` to `ofW (List.ofFn w)` in the free algebra. It is
injective with image `degW d`, and it carries `I E d` onto `degW d ⊓ cupIdeal E`. So
`Q E d` is the degree-`d` piece `CupRingPiece.piece E d` (`qEquivPiece`) of the cup algebra. -/

section Bridge

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.BraidsAndKnots.CupAlgebraHilbertInstance QOU.BraidsAndKnots.CupCongruence
  QOU.BraidsAndKnots.CupRingPiece

/-- A word of length `d`, as an element of the free algebra. -/
noncomputable def toMA (d : ℕ) : T n R d →ₗ[R] MA (Fin n) R :=
  Finsupp.lmapDomain R R fun w => FreeMonoid.ofList (List.ofFn w)

theorem toMA_single (d : ℕ) (w : Fin d → Fin n) (c : R) :
    toMA d (Finsupp.single w c) = c • ofW (List.ofFn w) := by
  show Finsupp.mapDomain _ _ = _
  rw [Finsupp.mapDomain_single, ofW, MonoidAlgebra.smul_single', mul_one]

theorem toMA_injective (d : ℕ) : Function.Injective (toMA (n := n) (R := R) d) :=
  Finsupp.mapDomain_injective fun _ _ h => List.ofFn_injective (FreeMonoid.ofList.injective h)

theorem toMA_snocMap (j : Fin n) (d : ℕ) (t : T n R d) :
    toMA (d + 1) (snocMap j d t) = toMA d t * ofW [j] := by
  induction t using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, add_mul]
  | single w c =>
    rw [snocMap, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, toMA_single, toMA_single,
      smul_mul_assoc, ← ofW_append, List.ofFn_succ', Fin.snoc_last, List.concat_eq_append]
    congr 4
    funext i
    exact Fin.snoc_castSucc (α := fun _ => Fin n) ..

theorem toMA_ellMap (E : Fin n → Fin n → R) (j : Fin n) (d : ℕ) (t : T n R d) :
    toMA (d + 1) (ellMap E j d t) = ∑ i, E i j • (toMA d t * ofW [i]) := by
  simp [ellMap, toMA_snocMap]

theorem toMA_cupMap (E : Fin n → Fin n → R) (d : ℕ) (t : T n R d) :
    toMA (d + 2) (cupMap E d t) = toMA d t * cup E := by
  rw [cupMap, LinearMap.coeFn_sum, Finset.sum_apply, map_sum, cup, Finset.mul_sum,
    Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [LinearMap.comp_apply, toMA_snocMap, toMA_ellMap, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [smul_mul_assoc, mul_assoc, ← ofW_append, mul_smul_comm]
  rfl

theorem range_toMA (d : ℕ) : LinearMap.range (toMA (n := n) (R := R) d) = degW d := by
  apply le_antisymm
  · rintro _ ⟨t, rfl⟩
    induction t using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add]; exact add_mem hx hy
    | single w c =>
      rw [toMA_single]
      exact Submodule.smul_mem _ _ (by simpa using ofW_mem_degW (R := R) (List.ofFn w))
  · refine Submodule.span_le.2 ?_
    rintro _ ⟨⟨w, hw⟩, rfl⟩
    refine ⟨Finsupp.single (fun i => w.get (Fin.cast hw.symm i)) 1, ?_⟩
    rw [toMA_single, one_smul]
    congr 1
    subst hw
    exact List.ofFn_get w

theorem I_le (E : Fin n → Fin n → R) (d : ℕ) :
    (I E d).map (toMA d) ≤ cupIdeal E := by
  match d with
  | 0 => simp [I]
  | 1 => simp [I]
  | d + 2 =>
    rw [I_succ_succ, Submodule.map_sup, sup_le_iff, Submodule.map_iSup, iSup_le_iff]
    refine ⟨fun j => ?_, ?_⟩
    · rintro _ ⟨_, ⟨s, hs, rfl⟩, rfl⟩
      rw [toMA_snocMap]
      exact ctxSpan_mul_right _ (I_le E (d + 1) ⟨s, hs, rfl⟩) _
    · rintro _ ⟨_, ⟨c, rfl⟩, rfl⟩
      rw [toMA_cupMap]
      exact ctxSpan_mul_left _ (Submodule.subset_span ⟨cup E, Set.mem_singleton _, [], [], by simp [ofW_nil]⟩) _

theorem ctx_mem (E : Fin n → Fin n → R) (m : ℕ) {x : MA (Fin n) R} (hx : x ∈ degW m)
    (b : List (Fin n)) : x * cup E * ofW b ∈ (I E (m + 2 + b.length)).map (toMA _) := by
  induction b using List.reverseRecOn with
  | nil =>
    simp only [List.length_nil]
    rw [← range_toMA] at hx
    obtain ⟨t, rfl⟩ := hx
    refine ⟨cupMap E m t, ?_, ?_⟩
    · rw [I_succ_succ]; exact le_sup_right (b := LinearMap.range (cupMap E m)) ⟨t, rfl⟩
    · rw [toMA_cupMap, ofW_nil, mul_one]
  | append_singleton b j ih =>
    obtain ⟨s, hs, hs'⟩ := ih
    have h : m + 2 + (b ++ [j]).length = m + 2 + b.length + 1 := by simp; omega
    rw [h]
    refine ⟨snocMap j _ s, snocMap_I E j _ ⟨s, hs, rfl⟩, ?_⟩
    rw [toMA_snocMap, hs', ofW_append, mul_assoc]

/-- **`toMA` carries `I E d` onto the degree-`d` part of the cup ideal.** -/
theorem map_I (E : Fin n → Fin n → R) (d : ℕ) :
    (I E d).map (toMA d) = degW d ⊓ cupIdeal E := by
  apply le_antisymm
  · refine le_inf ?_ (I_le E d)
    rw [← range_toMA]
    exact LinearMap.map_le_range
  · rw [degW_inf_cupIdeal, Submodule.span_le]
    rintro _ ⟨a, b, h, rfl⟩
    have := ctx_mem E a.length (ofW_mem_degW a) b
    rwa [show a.length + 2 + b.length = d by omega] at this

theorem comap_cupIdeal (E : Fin n → Fin n → R) (d : ℕ) :
    (cupIdeal E).comap (toMA d) = I E d := by
  apply le_antisymm
  · intro t ht
    have : toMA d t ∈ (I E d).map (toMA d) := by
      rw [map_I]; exact ⟨by rw [← range_toMA]; exact ⟨t, rfl⟩, ht⟩
    obtain ⟨s, hs, hst⟩ := this
    rwa [← toMA_injective d hst]
  · exact Submodule.map_le_iff_le_comap.1 (I_le E d)

/-- The map onto the degree-`d` piece. -/
noncomputable def toPiece (E : Fin n → Fin n → R) (d : ℕ) : T n R d →ₗ[R] piece E d :=
  ((cupIdeal E).mkQ ∘ₗ toMA d).codRestrict (piece E d) fun t =>
    ⟨toMA d t, by rw [← range_toMA]; exact ⟨t, rfl⟩, rfl⟩

theorem toPiece_surjective (E : Fin n → Fin n → R) (d : ℕ) :
    Function.Surjective (toPiece E d) := by
  rintro ⟨_, x, hx, rfl⟩
  rw [← range_toMA] at hx
  obtain ⟨t, rfl⟩ := hx
  exact ⟨t, rfl⟩

theorem ker_toPiece (E : Fin n → Fin n → R) (d : ℕ) : LinearMap.ker (toPiece E d) = I E d := by
  rw [toPiece, LinearMap.ker_codRestrict, LinearMap.ker_comp, Submodule.ker_mkQ, comap_cupIdeal]

/-- **`Q E d` is the degree-`d` piece of the cup algebra.** -/
noncomputable def qEquivPiece (E : Fin n → Fin n → R) (d : ℕ) : Q E d ≃ₗ[R] piece E d :=
  (Submodule.quotEquivOfEq _ _ (ker_toPiece E d).symm).trans
    ((toPiece E d).quotKerEquivOfSurjective (toPiece_surjective E d))

end Bridge

/-! ## Base change

For an `R`-algebra `S`, the pieces over `S` of the pushed-forward relation are
`S ⊗[R] Q E d` (`baseChangeEquiv`). -/

section BaseChange

open TensorProduct

variable {S : Type*} [CommRing S] [Algebra R S]

/-- Pushing the coefficients into `S`. -/
noncomputable def push (d : ℕ) : T n R d →ₗ[R] T n S d :=
  Finsupp.mapRange.linearMap (Algebra.linearMap R S)

theorem push_single (d : ℕ) (w : Fin d → Fin n) (c : R) :
    push (S := S) d (Finsupp.single w c) = Finsupp.single w (algebraMap R S c) :=
  Finsupp.mapRange_single (hf := map_zero _)

theorem push_snocMap (j : Fin n) (d : ℕ) (t : T n R d) :
    push (S := S) (d + 1) (snocMap j d t) = snocMap j d (push d t) := by
  induction t using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single w c =>
    simp [push_single, snocMap, Finsupp.mapDomain_single]

theorem push_ellMap (E : Fin n → Fin n → R) (j : Fin n) (d : ℕ) (t : T n R d) :
    push (S := S) (d + 1) (ellMap E j d t) =
      ellMap (fun i j => algebraMap R S (E i j)) j d (push d t) := by
  simp only [ellMap, LinearMap.coeFn_sum, Finset.sum_apply, map_sum, LinearMap.smul_apply,
    map_smul, push_snocMap, algebraMap_smul]

theorem push_cupMap (E : Fin n → Fin n → R) (d : ℕ) (t : T n R d) :
    push (S := S) (d + 2) (cupMap E d t) =
      cupMap (fun i j => algebraMap R S (E i j)) d (push d t) := by
  simp only [cupMap, LinearMap.coeFn_sum, Finset.sum_apply, map_sum, LinearMap.comp_apply,
    push_snocMap, push_ellMap]

theorem push_I (E : Fin n → Fin n → R) (d : ℕ) {t : T n R d} (ht : t ∈ I E d) :
    push (S := S) d t ∈ I (fun i j => algebraMap R S (E i j)) d := by
  match d with
  | 0 => simp only [I, Submodule.mem_bot] at ht ⊢; rw [ht, map_zero]
  | 1 => simp only [I, Submodule.mem_bot] at ht ⊢; rw [ht, map_zero]
  | d + 2 =>
    rw [I_succ_succ, Submodule.mem_sup] at ht
    obtain ⟨y, hy, z, ⟨c, rfl⟩, rfl⟩ := ht
    rw [map_add, I_succ_succ]
    refine add_mem (Submodule.mem_sup_left ?_)
      (Submodule.mem_sup_right ⟨push d c, (push_cupMap E d c).symm⟩)
    have key : (⨆ j, (I E (d + 1)).map (snocMap j (d + 1))) ≤
        ((⨆ j, (I (fun i j => algebraMap R S (E i j)) (d + 1)).map (snocMap j (d + 1))).restrictScalars
          R).comap (push (d + 2)) := by
      refine iSup_le fun j => ?_
      rintro _ ⟨s, hs, rfl⟩
      rw [Submodule.mem_comap, Submodule.restrictScalars_mem, push_snocMap]
      exact Submodule.mem_iSup_of_mem j ⟨_, push_I E (d + 1) hs, rfl⟩
    exact key hy

/-- **Over `S` the ideal is spanned by the pushed ideal over `R`.** -/
theorem I_le_span_push (E : Fin n → Fin n → R) (d : ℕ) :
    I (fun i j => algebraMap R S (E i j)) d ≤ Submodule.span S (push d '' (I E d : Set (T n R d))) := by
  match d with
  | 0 => simp [I]
  | 1 => simp [I]
  | d + 2 =>
    rw [I_succ_succ, sup_le_iff, iSup_le_iff]
    refine ⟨fun j => ?_, ?_⟩
    · rw [Submodule.map_le_iff_le_comap]
      refine (I_le_span_push E (d + 1)).trans ?_
      rw [Submodule.span_le]
      rintro _ ⟨s, hs, rfl⟩
      rw [SetLike.mem_coe, Submodule.mem_comap, ← push_snocMap]
      exact Submodule.subset_span ⟨_, snocMap_I E j (d + 1) ⟨s, hs, rfl⟩, rfl⟩
    · rintro _ ⟨c, rfl⟩
      induction c using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => rw [map_add]; exact add_mem hx hy
      | single w c =>
        have : (Finsupp.single w c : T n S d) = c • push d (Finsupp.single w (1 : R)) := by
          rw [push_single, map_one, Finsupp.smul_single, smul_eq_mul, mul_one]
        rw [this, map_smul, ← push_cupMap]
        refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ?_, rfl⟩)
        rw [I_succ_succ]
        exact le_sup_right (a := ⨆ j, (I E (d + 1)).map (snocMap j (d + 1)))
          ⟨Finsupp.single w (1 : R), rfl⟩

/-- The comparison map `T_S d → S ⊗ Q_R d`, `single w c ↦ c ⊗ [w]`. -/
noncomputable def cmp (E : Fin n → Fin n → R) (d : ℕ) : T n S d →ₗ[S] S ⊗[R] Q E d :=
  Finsupp.linearCombination S fun w => (1 : S) ⊗ₜ Submodule.Quotient.mk (Finsupp.single w 1)

theorem cmp_push (E : Fin n → Fin n → R) (d : ℕ) (t : T n R d) :
    cmp (S := S) E d (push d t) = (1 : S) ⊗ₜ Submodule.Quotient.mk t := by
  induction t using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, Submodule.Quotient.mk_add, tmul_add]
  | single w c =>
    rw [push_single, cmp, Finsupp.linearCombination_single, algebraMap_smul, ← tmul_smul,
      ← Submodule.Quotient.mk_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- **The pieces over `S` map onto `S ⊗[R] Q E d`.** -/
noncomputable def baseChange (E : Fin n → Fin n → R) (d : ℕ) :
    Q (fun i j => algebraMap R S (E i j)) d →ₗ[S] S ⊗[R] Q E d :=
  (I _ d).liftQ (cmp E d) <| (I_le_span_push E d).trans <| Submodule.span_le.2 <| by
    rintro _ ⟨t, ht, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, cmp_push,
      (Submodule.Quotient.mk_eq_zero _).2 ht, tmul_zero]

theorem baseChange_surjective (E : Fin n → Fin n → R) (d : ℕ) :
    Function.Surjective (baseChange (S := S) E d) := by
  intro x
  induction x using TensorProduct.induction_on with
  | zero => exact ⟨0, map_zero _⟩
  | tmul s x =>
    obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ x
    refine ⟨s • Submodule.Quotient.mk (push d t), ?_⟩
    rw [map_smul, baseChange, Submodule.liftQ_apply, cmp_push, smul_tmul', smul_eq_mul, mul_one]
  | add x y hx hy =>
    obtain ⟨a, rfl⟩ := hx
    obtain ⟨b, rfl⟩ := hy
    exact ⟨a + b, map_add _ _ _⟩

/-- `Q_R → Q_S`, `[t] ↦ [push t]`. -/
noncomputable def pushQ (E : Fin n → Fin n → R) (d : ℕ) :
    Q E d →ₗ[R] Q (fun i j => algebraMap R S (E i j)) d :=
  (I E d).liftQ ((I _ d).mkQ.restrictScalars R ∘ₗ push d) fun _ ht =>
    (Submodule.Quotient.mk_eq_zero _).2 (push_I E d ht)

/-- The inverse of `baseChange`, `s ⊗ [t] ↦ s • [push t]`. -/
noncomputable def baseChangeInv (E : Fin n → Fin n → R) (d : ℕ) :
    S ⊗[R] Q E d →ₗ[S] Q (fun i j => algebraMap R S (E i j)) d :=
  (pushQ E d).liftBaseChange S

theorem baseChange_baseChangeInv (E : Fin n → Fin n → R) (d : ℕ) (x : S ⊗[R] Q E d) :
    baseChange E d (baseChangeInv E d x) = x := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul s x =>
    obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ x
    rw [baseChangeInv, LinearMap.liftBaseChange_tmul, map_smul]
    change s • cmp E d (push d t) = _
    rw [cmp_push, smul_tmul', smul_eq_mul, mul_one]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem baseChangeInv_baseChange (E : Fin n → Fin n → R) (d : ℕ)
    (x : Q (fun i j => algebraMap R S (E i j)) d) :
    baseChangeInv E d (baseChange E d x) = x := by
  obtain ⟨t, rfl⟩ := Submodule.Quotient.mk_surjective _ x
  induction t using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [Submodule.Quotient.mk_add, map_add, map_add, hx, hy]
  | single w c =>
    rw [baseChange, Submodule.liftQ_apply, cmp, Finsupp.linearCombination_single, map_smul,
      baseChangeInv, LinearMap.liftBaseChange_tmul, one_smul]
    change c • Submodule.Quotient.mk (push d (Finsupp.single w (1 : R))) = _
    rw [push_single, map_one, ← Submodule.Quotient.mk_smul, Finsupp.smul_single, smul_eq_mul,
      mul_one]

/-- **Base change.** The pieces over an `R`-algebra `S` are `S ⊗[R]` the pieces over `R`. -/
noncomputable def baseChangeEquiv (E : Fin n → Fin n → R) (d : ℕ) :
    Q (fun i j => algebraMap R S (E i j)) d ≃ₗ[S] S ⊗[R] Q E d :=
  LinearEquiv.ofLinear (baseChange E d) (baseChangeInv E d)
    (LinearMap.ext (baseChange_baseChangeInv E d)) (LinearMap.ext (baseChangeInv_baseChange E d))

end BaseChange

end QOU.BraidsAndKnots.CupRingKoszulTail
