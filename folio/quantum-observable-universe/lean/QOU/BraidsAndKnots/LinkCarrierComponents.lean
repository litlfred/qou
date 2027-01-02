import QOU.BraidsAndKnots.LinkCarrierHomfly
import HeckeTemperleyLieb.MarkovTraceAtOne

/-!
# Components of a closed braid, and the Jones value at `t = 1` on closed braids

A braid on `m + 1` strands permutes its endpoints (`permHom`, `σᵢ ↦ (i, i+1)`). The closed braid
has one component for each cycle of that permutation, fixed points included. The cycle count is
unchanged by the Markov moves: conjugating a braid conjugates its permutation, and stabilisation
extends the permutation by a fixed point and then splices that point into a cycle with the top
transposition (`cycleCount_extHom_mul_top`). So `components` is a function on `BraidClosure`.

Jones 1985, Theorem 15 (`V_L(1) = (−2)^{p−1}`), on closed braids: at `q = qi = 1` the Hecke
representation `heckeRep` sends a braid into `H_m(1)`, and for every Markov trace family with
`(−2) · z = 1` the normalised trace `(−2)^m · tr_m` of a braid on `m + 1` strands is
`(−2)^{p − 1}`, `p` the number of components of its closure (`jones_one_close`). At `q = 1` the
writhe factor of the normalisation is `1`, because `σᵢ⁻¹ = σᵢ`. That `BraidClosure` is the set of
links up to isotopy is Alexander's and Markov's theorems, built separately on the polygonal-link
layer.

Base ring: generic `[CommRing K]`. No `ℝ`, no division.

Cited result: s0273-0979-1985-15304-2#theorem:15 (closed-braid form)
-/

namespace QOU.LinkCarrier

open Equiv Equiv.Perm QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.MarkovTraceAtOne

/-- The permutation of a braid on `m + 1` strands. -/
def permHom (m : ℕ) : Braid m →* Perm (Fin (m + 1)) :=
  lift (fun i => genPerm i)
    (fun i j h => by
      obtain ⟨j, hj⟩ := j
      simp only at h
      subst h
      exact genPerm_braid i hj)
    (fun i j h => (genPerm_comm j i h).symm)

@[simp] theorem permHom_σ (m : ℕ) (i : Fin m) : permHom m (σ i) = genPerm i := lift_σ _ _ _ _

theorem permHom_stab (m : ℕ) (b : Braid m) :
    permHom (m + 1) (stab m b) = extHom m (permHom m b) := by
  have : (permHom (m + 1)).comp (stab m) = (extHom m).comp (permHom m) :=
    hom_ext fun i => by simp [extHom_genPerm]
  exact DFunLike.congr_fun this b

theorem permHom_σlast (m : ℕ) : permHom (m + 1) (σlast m) = genPerm (Fin.last m) := by
  simp [σlast]

theorem permHom_σlast_inv (m : ℕ) : permHom (m + 1) (σlast m)⁻¹ = genPerm (Fin.last m) := by
  rw [_root_.map_inv, permHom_σlast, inv_eq_of_mul_eq_one_left (genPerm_mul_self _)]

/-- The number of components of the closure of a braid: the cycles of its permutation. -/
noncomputable def braidComponents (a : AnyBraid) : ℕ := cycleCount (permHom a.1 a.2)

theorem braidComponents_step {a b : AnyBraid} (h : MarkovStep a b) :
    braidComponents a = braidComponents b := by
  cases h with
  | conj m g b =>
    simp only [braidComponents, _root_.map_mul, _root_.map_inv]
    exact cycleCount_conj _ _
  | stabPos m b =>
    simp only [braidComponents, _root_.map_mul, permHom_stab, permHom_σlast]
    exact cycleCount_extHom_mul_top m _
  | stabNeg m b =>
    simp only [braidComponents, _root_.map_mul, permHom_stab, permHom_σlast_inv]
    exact cycleCount_extHom_mul_top m _

/-- **The number of components of a closed braid.** -/
noncomputable def components : BraidClosure → ℕ :=
  Quot.lift braidComponents fun _ _ h => braidComponents_step h

theorem components_close (a : AnyBraid) : components (close a) = braidComponents a := rfl

theorem components_pos (x : BraidClosure) : 0 < components x := by
  induction x using Quot.ind with
  | mk a => exact cycleCount_pos _

/-! ## The Jones value at `t = 1` -/

variable {K : Type*} [CommRing K]

theorem one_mul_one : (1 : K) * 1 = 1 := mul_one 1

/-- At `q = 1` the Hecke image of a braid maps to the group element of its permutation. -/
theorem toPerm_heckeRep (m : ℕ) (b : Braid m) :
    toPerm (K := K) m (heckeRep (1 : K) 1 one_mul_one m b : Hecke K 1 1 m)
      = MonoidAlgebra.of K _ (permHom m b) := by
  have : (Units.map (toPerm (K := K) m).toMonoidHom).comp (heckeRep (1 : K) 1 one_mul_one m)
      = (Units.map (MonoidAlgebra.of K (Perm (Fin (m + 1))))).comp (toUnits.toMonoidHom.comp (permHom m)) :=
    hom_ext fun i => by
      ext
      simp [heckeRep_σ]
  exact congrArg Units.val (DFunLike.congr_fun this b)

/-- **Every Markov trace at `q = 1` on a braid is `z ^ (strands − cycles)`.** -/
theorem tr_heckeRep (z : K) (U : MarkovTraceFamily K 1 1 z) (m : ℕ) (b : Braid m) :
    U.tr m (heckeRep (1 : K) 1 one_mul_one m b : Hecke K 1 1 m)
      = z ^ ((m + 1) - braidComponents ⟨m, b⟩) := by
  rw [tr_eq_tf, toPerm_heckeRep, MonoidAlgebra.of_apply, tf_single, one_mul, wt]
  rfl

/-- **Jones 1985, Theorem 15, on closed braids.** With `(−2) · z = 1`, the normalised Markov trace
`(−2)^m · tr_m` at `q = 1` of a braid on `m + 1` strands is `(−2)^{p − 1}`, where `p` is the number
of components of its closure. In particular it depends only on the closure.

Cited result: s0273-0979-1985-15304-2#theorem:15 -/
theorem jones_one_close (z : K) (hz : (-2 : K) * z = 1) (U : MarkovTraceFamily K 1 1 z)
    (a : AnyBraid) :
    (-2 : K) ^ a.1 * U.tr a.1 (heckeRep (1 : K) 1 one_mul_one a.1 a.2 : Hecke K 1 1 a.1)
      = (-2 : K) ^ (components (close a) - 1) := by
  obtain ⟨m, b⟩ := a
  rw [tr_heckeRep, components_close]
  set c := braidComponents ⟨m, b⟩
  have hle : c ≤ m + 1 := (cycleCount_le (permHom m b)).trans_eq (Fintype.card_fin _)
  have hpos : 0 < c := cycleCount_pos _
  obtain ⟨k, hk⟩ : ∃ k, m = (c - 1) + k := ⟨m + 1 - c, by omega⟩
  have he : m + 1 - c = k := by omega
  simp only
  rw [he, hk, pow_add, mul_assoc, ← mul_pow, hz, one_pow, mul_one]

end QOU.LinkCarrier
