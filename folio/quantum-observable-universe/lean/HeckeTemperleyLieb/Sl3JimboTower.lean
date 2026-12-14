import QOU.MassTheory.BridgeASl3Tower

/-!
# The `𝔰𝔩₃` Jimbo realisation of the `A₂` tower, and its Markov trace

Coordinate (stage T4) companion of `QOU.MassTheory.BridgeASl3Tower`: it instantiates the
matrix-free column argument `alt4_eq_zero_of_columns` with the Jimbo representation
`GeneralNOcneanuMarkovTraceTower.jimboHeckeHom` at `d = 3` (the only `𝔰𝔩₃` realisation in the corpus,
a coordinate one), and reads the rank-3 Ocneanu trace on the quotient. Ring-first, no division.

* `jimbo_alt4_eq_zero`: `ρ₃(Alt₄) = 0` on `(R³)^{⊗4}`; `jimbo_altAt_eq_zero` at every level.
* `a2Jimbo`, `a2Trace`, **`a2Trace_axioms`**: on `H_{m+4}/⟨Alt₄⟩`, `τ̄(1) = (1+q²+q⁴)^{m+4}`,
  `τ̄(xy) = τ̄(yx)`, `τ̄(ι x) = (1+q²+q⁴)τ̄(x)`, `τ̄(ι x·σ) = q⁵τ̄(x)`, `τ̄(ι x·σ⁻¹) = qi τ̄(x)`.
* `ocneanuRankTrace_alt4`: the four-box column has weight zero.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace HeckeTemperleyLieb.Sl3JimboTower

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower

section Columns

variable {R : Type*} [CommRing R] (q qi : R) {n d : ℕ}

/-- Right multiplication by a Jimbo generator, entrywise: a sum over the two-strand states. -/
theorem mul_jimboGen_apply (k : Fin n) (X : Matrix (ColorConfig n d) (ColorConfig n d) R)
    (r c : ColorConfig n d) :
    (X * jimboGen R q qi d n k) r c =
      ∑ p : Fin d × Fin d, X r (updatePair k c p) *
        jimboLocal2 R q qi d p (c k.castSucc, c k.succ) := by
  rw [Matrix.mul_apply]
  let emb : (Fin d × Fin d) ↪ ColorConfig n d :=
    ⟨updatePair k c, fun p p' h => by
      rw [← updatePair_pair k c p, ← updatePair_pair k c p', h]⟩
  have hsub : ∀ u ∈ (Finset.univ : Finset (ColorConfig n d)), u ∉ Finset.univ.map emb →
      X r u * jimboGen R q qi d n k u c = 0 := by
    intro u _ hu
    have hnot : ¬ AgreeOffPair k u c := fun h => hu (Finset.mem_map.mpr
      ⟨(u k.castSucc, u k.succ), Finset.mem_univ _,
        eq_updatePair_of_agreeOffPair k (fun m h1 h2 => (h m h1 h2).symm)⟩)
    simp only [jimboGen, liftLocal2AlgHom, AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk,
      OneHom.coe_mk, Matrix.of_apply]
    simp [hnot]
  rw [← Finset.sum_subset (Finset.subset_univ _) hsub, Finset.sum_map]
  refine Finset.sum_congr rfl fun p _ => ?_
  have hag : AgreeOffPair k (updatePair k c p) c := fun m h1 h2 =>
    (agreeOffPair_updatePair k c p m h1 h2).symm
  simp only [emb, Function.Embedding.coeFn_mk, jimboGen, liftLocal2AlgHom, AlgHom.coe_mk,
    RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, Matrix.of_apply]
  simp [hag, updatePair_pair]

theorem mul_jimboGen_apply_of_eq (k : Fin n) (X : Matrix (ColorConfig n d) (ColorConfig n d) R)
    (r c : ColorConfig n d) (h : c k.castSucc = c k.succ) :
    (X * jimboGen R q qi d n k) r c = q * X r c := by
  rw [mul_jimboGen_apply, Fintype.sum_eq_single (c k.castSucc, c k.succ)]
  · rw [updatePair_self]
    simp [jimboLocal2, h, mul_comm]
  · intro p hp
    have : jimboLocal2 R q qi d p (c k.castSucc, c k.succ) = 0 := by
      simp only [jimboLocal2, Matrix.of_apply]
      rw [if_neg (Ne.symm hp), if_neg]
      intro hs
      apply hp
      rcases p with ⟨a, b⟩
      simp only [Prod.swap_prod_mk, Prod.mk.injEq] at hs
      rw [← hs.1, ← hs.2, h]
    rw [this, mul_zero]

theorem mul_jimboGen_apply_of_ne (k : Fin n) (X : Matrix (ColorConfig n d) (ColorConfig n d) R)
    (r c : ColorConfig n d) (h : c k.castSucc ≠ c k.succ) :
    (X * jimboGen R q qi d n k) r c =
      jimboDiag q qi (c k.castSucc) (c k.succ) * X r c + X r (swapAt k c) := by
  have hne : (c k.castSucc, c k.succ) ≠ (c k.succ, c k.castSucc) := by
    intro he; exact h (Prod.mk.inj he).1
  rw [mul_jimboGen_apply, Fintype.sum_eq_add _ _ hne]
  · rw [updatePair_self]
    simp only [jimboLocal2, Matrix.of_apply, if_true, swapAt]
    rw [if_neg hne, if_pos (by simp)]
    ring
  · intro p ⟨h1, h2⟩
    have : jimboLocal2 R q qi d p (c k.castSucc, c k.succ) = 0 := by
      simp only [jimboLocal2, Matrix.of_apply]
      rw [if_neg (Ne.symm h1), if_neg]
      intro hs
      apply h2
      rw [← Prod.swap_swap p, ← hs]; rfl
    rw [this, mul_zero]



/-- The column of a Jimbo generator at a colouring with equal neighbours. -/
theorem jimboGen_apply_of_eq (k : Fin n) (r c : ColorConfig n d) (h : c k.castSucc = c k.succ) :
    jimboGen R q qi d n k r c = q * (1 : Matrix (ColorConfig n d) (ColorConfig n d) R) r c := by
  simpa using mul_jimboGen_apply_of_eq q qi k 1 r c h

/-- The column of a Jimbo generator at a colouring with different neighbours. -/
theorem jimboGen_apply_of_ne (k : Fin n) (r c : ColorConfig n d) (h : c k.castSucc ≠ c k.succ) :
    jimboGen R q qi d n k r c =
      jimboDiag q qi (c k.castSucc) (c k.succ) * (1 : Matrix (ColorConfig n d) (ColorConfig n d) R) r c +
        (1 : Matrix (ColorConfig n d) (ColorConfig n d) R) r (swapAt k c) := by
  simpa using mul_jimboGen_apply_of_ne q qi k 1 r c h

end Columns

section Vanishing

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- The base column index. -/
def c0 : ColorConfig 3 3 := fun _ => 0

/-- **The `𝔰𝔩₃` Jimbo representation kills `Alt₄`.** -/
theorem jimbo_alt4_eq_zero : jimboHeckeHom R hqi 3 3 (alt4 q qi) = 0 := by
  refine alt4_eq_zero_of_columns hqi (jimboHeckeHom R hqi 3 3)
    (fun c => Matrix.single c c0 1) (fun i c => jimboDiag q qi (c i.castSucc) (c i.succ))
    ?_ ?_ ?_
  · intro i c h
    ext r b
    dsimp only
    rw [jimboHeckeHom_σ]
    by_cases hb : b = c0
    · subst hb
      rw [Matrix.mul_single_apply_same, jimboGen_apply_of_eq q qi i r c h]
      simp [Matrix.single, Matrix.one_apply, eq_comm]
    · rw [Matrix.mul_single_apply_of_ne (hbj := hb)]
      have hb' : c0 ≠ b := Ne.symm hb
      simp [Matrix.single, hb']
  · intro i c h
    ext r b
    dsimp only
    rw [jimboHeckeHom_σ]
    by_cases hb : b = c0
    · subst hb
      rw [Matrix.mul_single_apply_same, jimboGen_apply_of_ne q qi i r c h]
      simp [Matrix.single, Matrix.one_apply, eq_comm]
    · rw [Matrix.mul_single_apply_of_ne (hbj := hb)]
      have hb' : c0 ≠ b := Ne.symm hb
      simp [Matrix.single, hb']
  · intro x hx
    ext r c
    have := congrArg (fun M => M r c0) (hx c)
    simpa using this

end Vanishing

section Tower

variable (R : Type*) [CommRing R] {q qi : R} (hqi : q * qi = 1)

/-- `ρ₃` kills the antisymmetriser at every level of the tower. -/
theorem jimbo_altAt_eq_zero (m : ℕ) : jimboHeckeHom R hqi 3 (m + 3) (altAt R q qi m) = 0 := by
  induction m with
  | zero => exact jimbo_alt4_eq_zero hqi
  | succ m ih =>
    show jimboHeckeHom R hqi 3 (m + 3 + 1) (heckeEmbed R q qi (m + 3) (altAt R q qi m)) = 0
    rw [jimboHeckeHom_embed, ih, map_zero]

/-- The Jimbo representation factors through the `A₂` quotient. -/
noncomputable def a2Jimbo (m : ℕ) :
    A2Quot R q qi m →ₐ[R] Matrix (ColorConfig (m + 3) 3) (ColorConfig (m + 3) 3) R :=
  RingQuot.liftAlgHom R ⟨jimboHeckeHom R hqi 3 (m + 3), by
    rintro _ _ ⟨⟩
    rw [jimbo_altAt_eq_zero R hqi, map_zero]⟩

@[simp] theorem a2Jimbo_toA2 (m : ℕ) (x : Hecke R q qi (m + 3)) :
    a2Jimbo R hqi m (toA2 R q qi m x) = jimboHeckeHom R hqi 3 (m + 3) x := by
  unfold a2Jimbo toA2
  rw [RingQuot.liftAlgHom_mkAlgHom_apply]

/-- **The Markov trace on the `A₂` tower:** `τ̄(x) = tr(D · ρ̄₃(x))`, `D = diag(q^{2c})`. -/
noncomputable def a2Trace (m : ℕ) : A2Quot R q qi m →ₗ[R] R where
  toFun x := (weightDiagMatrix q (m + 3) 3 * a2Jimbo R hqi m x).trace
  map_add' x y := by rw [map_add, Matrix.mul_add, Matrix.trace_add]
  map_smul' r x := by rw [map_smul, Matrix.mul_smul, Matrix.trace_smul, RingHom.id_apply]

/-- The `A₂` trace is the Ocneanu trace of rank 3 read on the quotient. -/
@[simp] theorem a2Trace_toA2 (m : ℕ) (x : Hecke R q qi (m + 3)) :
    a2Trace R hqi m (toA2 R q qi m x) = ocneanuRankTrace R hqi 3 (m + 3) x := by
  simp only [a2Trace, LinearMap.coe_mk, AddHom.coe_mk, a2Jimbo_toA2]
  rfl

/-- The trace of `Alt₄` is zero: the weight of the four-row column vanishes. -/
theorem ocneanuRankTrace_alt4 : ocneanuRankTrace R hqi 3 3 (alt4 q qi) = 0 := by
  rw [ocneanuRankTrace_apply, jimbo_alt4_eq_zero hqi]; simp

/-- **Markov trace axioms on the `A₂` tower** (rank 3, unnormalised): normalisation, trace
property, stabilisation under the inclusion, and both Markov moves, with loop value
`1 + q² + q⁴ = q²[3]` and Markov parameters `q⁵`, `qi`. -/
theorem a2Trace_axioms (m : ℕ) (x y : A2Quot R q qi m) :
    a2Trace R hqi m 1 = qDimPoly q 3 ^ (m + 4) ∧
      a2Trace R hqi m (x * y) = a2Trace R hqi m (y * x) ∧
      a2Trace R hqi (m + 1) (a2Embed R m x) = qDimPoly q 3 * a2Trace R hqi m x ∧
      a2Trace R hqi (m + 1)
          (a2Embed R m x * toA2 R q qi (m + 1) (Hecke.σ R q qi (m + 3 + 1) (Fin.last (m + 3)))) =
        q ^ 5 * a2Trace R hqi m x ∧
      a2Trace R hqi (m + 1)
          (a2Embed R m x * toA2 R q qi (m + 1) (Hecke.σInv R q qi (m + 3 + 1) (Fin.last (m + 3)))) =
        qi * a2Trace R hqi m x := by
  obtain ⟨x, rfl⟩ := toA2_surjective R m x
  obtain ⟨y, rfl⟩ := toA2_surjective R m y
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [← map_one (toA2 R q qi m), a2Trace_toA2, ocneanuRankTrace_one]
  · rw [← map_mul, ← map_mul, a2Trace_toA2, a2Trace_toA2, ocneanuRankTrace_symm]
  · rw [a2Embed_toA2, a2Trace_toA2, a2Trace_toA2]
    exact ocneanuRankTrace_embed R hqi 3 (m + 3) x
  · rw [a2Embed_toA2, ← map_mul, a2Trace_toA2, a2Trace_toA2]
    exact ocneanuRankTrace_markov_pos R hqi (by norm_num) (m + 3) x
  · rw [a2Embed_toA2, ← map_mul, a2Trace_toA2, a2Trace_toA2]
    exact ocneanuRankTrace_markov_neg R hqi (by norm_num) (m + 3) x

end Tower

end HeckeTemperleyLieb.Sl3JimboTower
