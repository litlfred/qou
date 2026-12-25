import QOU.BraidsAndKnots.RationalAssociator.KZLevelSix
import QOU.BraidsAndKnots.RationalAssociator.PentagonObstructionClass

/-!
# The general degree step on the per-level tower: what it reduces to

Bean `qou-3fdg`, audit §17r.

Target: for every `d ≥ 3`, lift a rational associator modulo `d` for `expHalfTrunc d`,
group-like modulo `FF2 d`, to one modulo `d + 1` for `expHalfTrunc (d + 1)`. That fills the
tower `RationalTower : ∀ N, ∃ Φ, AssocU4 N (expHalfTrunc N) Φ ∧ GL N Φ`.

**Result: the step is not proved here for `d ≥ 6`.** (`KZLevelTen.lean` proves it for `d ≤ 9`
from an explicit associator modulo `10`; for `d ≥ 10` it is open.) This file proves the reduction, stated with
the two open statements as explicit hypotheses, and its converse.

* `exists_lift_expHalfTrunc`: at `d ≥ 2`, `PentagonLiftVanishes (E (d + 1)) d` and
  `FurushoGroupStep (E (d + 1)) d` lift every associator modulo `d` for `E d`. Here
  `E = expHalfTrunc`.
* `compatible_tower_of_steps`: the two statements for every `d ≥ 6` give a compatible rational
  tower `Φ N`, seeded at level `6` by the explicit `phi5Poly` (§17q; `assocU4_six` shows it is
  already an associator modulo `6`), with `AssocU4 N (E N) (Φ N)` and `GL N (Φ N)` for
  **every** `N`.
* `steps_of_rationalTower`: conversely, the tower gives both statements at every `d ≥ 3`.
* `rationalTower_iff_steps`, `rationalTower_iff_class`: hence the tower is equivalent to the
  two statements for `d ≥ 6`. In class form, the pentagon part is vanishing of `pentClass`.
* `steps_expHalfTrunc_three`, `_four`, `_five` (and the named projections at `3, 4`): the two
  statements at `d = 3, 4, 5` for the per-level `E`, **unconditionally**, from the explicit
  associators modulo `4`, `5` and `6`. These are the first `μ ≠ 0` instances of
  the group-level Furusho step in the repository that hold with no hypothesis.
* `lift_all_of_lift_one`: at each degree the lifting question is one yes/no question. If one
  associator modulo `d` lifts, all do.
* `pentagonLiftVanishes_of_class_one`: given the Furusho step at `d`, vanishing of the
  pentagon class at **one** associator gives `PentagonLiftVanishes` at all of them.

## Why the step does not close here

The two hypotheses are equivalent to the step (`rationalTower_iff_steps`), so no weaker
algebraic input is hidden in them. The mathematics is not open; the bridge to it is not built.

* Existence of rational associators is classical: Drinfeld 1991 (KZ over `ℂ` plus a descent
  argument), and Bar-Natan 1997, *Non-associative tangles*, §5 (held:
  `library/bar-natan-1997-non-associative-tangles`), which solves the pentagon and hexagons
  degree by degree, using `H⁴_Harr(A^P) = 0` (his Thm 5) and `H^n_sym(A^P) = 0` for even `n`
  (his Prop. 4.4). Drinfeld 1991, p. 14, had left `H⁴ = 0` open; Bar-Natan's §4 settles it for
  the chord-diagram complex `A^P`.
* What is not proved here is that Bar-Natan's step gives `PentagonLiftVanishes` and
  `FurushoGroupStep` **as stated**. Three differences: his induction also corrects `R` at each
  degree, while here `R` is fixed by `expHalfTrunc`; his corrections live in `A^P_3`, while
  `Φ` here lives in the two-generator free algebra `F2` and must be primitive and homogeneous;
  and his cohomology is that of `A^P`, not of the `U4` presentation used by `AssocU4`.
  Formalising that comparison is the open work.
* The two steps themselves, for `expHalfTrunc` in every degree, are proved in `AllLevels.lean`
  (`pentagonLiftVanishes_expHalfTrunc`, `furushoGroupStep_expHalfTrunc`) through the KZ associator
  over `ℂ`. Only the algebraic proof described above is still missing.
* **Correction (audit §17s, 2026-12-04).** The third difference is not only a formalisation
  gap. Bar-Natan proves `H⁴_Harr = 0` for his `A^P`, whose diagrams need not be horizontal. For
  horizontal chords (`A^P_hor`, the setting of `U4`) he states the same vanishing as his
  **Conjecture 1** (§6.1, pp. 32–33), checked by computer for degrees `m ≤ 5` only; the Lie
  version (`A^P_lie`) is likewise conditional there. Existence of the tower is still classical
  (Drinfeld, KZ plus descent); what the held literature does not supply is a purely algebraic
  degree-by-degree proof in the horizontal setting. The first difference (`R` fixed) is
  settled at the level of `R` in `HexagonRigidity.lean`.
* `FurushoGroupStep` for `μ ≠ 0`: Furusho 2010, Thm 10, imports `[F06, Thm 6.2.2]`, which is
  not held.

No `axiom`, no `sorry`, no analysis.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct

local notation "F2" => FreeAlgebra ℚ (Fin 2)

/-- **The rational per-level tower.** For every `N`, a rational associator modulo `N` for the
level-`N` exponential `expHalfTrunc N`, group-like modulo `FF2 N`. -/
def RationalTower : Prop :=
  ∀ N : ℕ, ∃ Φ : F2, AssocU4 N (expHalfTrunc N) Φ ∧ GL N Φ

theorem algebraMapInv_expHalfTrunc_succ (d : ℕ) :
    FreeAlgebra.algebraMapInv (expHalfTrunc (d + 1)) = 1 :=
  algebraMapInv_expHalfTrunc (by omega)

/-- An associator modulo `d` for `E d` is one for `E (d + 1)`. -/
theorem assocU4_expHalfTrunc_succ {d : ℕ} {Φ : F2} (h : AssocU4 d (expHalfTrunc d) Φ) :
    AssocU4 d (expHalfTrunc (d + 1)) Φ :=
  (expFamily_expHalfTrunc.assocU4_iff (by omega)).2 h

/-! ### 1. The step from the two statements -/

/-- **The one-degree lift on the per-level tower, from the two open statements.** -/
theorem exists_lift_expHalfTrunc {d : ℕ} (hd : 2 ≤ d)
    (hP : PentagonLiftVanishes (expHalfTrunc (d + 1)) d)
    (hF : FurushoGroupStep (expHalfTrunc (d + 1)) d) {Φ : F2}
    (hA : AssocU4 d (expHalfTrunc d) Φ) (hG : GL d Φ) :
    ∃ y ∈ FF d, AssocU4 (d + 1) (expHalfTrunc (d + 1)) (Φ + y) ∧ GL (d + 1) (Φ + y) := by
  have hE := algebraMapInv_expHalfTrunc_succ d
  have hA' := assocU4_expHalfTrunc_succ hA
  obtain ⟨x, hx, hl⟩ := obstructionVanishesAt_of_pentagon hE hd hP hF Φ hA' hG
  exact (lift_iff_obsLin (by omega) hE hA'.const).2 ⟨x, hx, hl⟩

/-- **The levels up to `6`**, from the explicit `Φ₅`, which is an associator modulo `6`
(`assocU4_six`, `KZLevelSix.lean`). -/
theorem assoc_GL_le_six {N : ℕ} (hN : N ≤ 6) :
    AssocU4 N (expHalfTrunc N) phi5Poly ∧ GL N phi5Poly :=
  ⟨(expFamily_expHalfTrunc.assocU4_iff hN).1 (assocU4_six.trunc hN), FF2_anti hN GL_six⟩

/-- **A compatible rational tower from the two statements at every `d ≥ 5`.** The seed is the
explicit `phi5Poly`; every level `N` is covered (levels below `5` by truncation). -/
theorem compatible_tower_of_steps
    (hP : ∀ d, 6 ≤ d → PentagonLiftVanishes (expHalfTrunc (d + 1)) d)
    (hF : ∀ d, 6 ≤ d → FurushoGroupStep (expHalfTrunc (d + 1)) d) :
    ∃ Φ : ℕ → F2, Φ 6 = phi5Poly ∧
      (∀ N, AssocU4 N (expHalfTrunc N) (Φ N) ∧ GL N (Φ N)) ∧
      ∀ N, 6 ≤ N → Φ (N + 1) - Φ N ∈ FF N := by
  obtain ⟨f, hf0, hf⟩ := exists_seq_of_step (α := F2)
    (fun k a => AssocU4 (k + 6) (expHalfTrunc (k + 6)) a ∧ GL (k + 6) a)
    (fun k a b => b - a ∈ FF (k + 6))
    (a₀ := phi5Poly) ⟨assocU4_six, GL_six⟩ (fun k a ha => by
      obtain ⟨y, hy, hA, hG⟩ := exists_lift_expHalfTrunc (by omega) (hP (k + 6) (by omega))
        (hF (k + 6) (by omega)) ha.1 ha.2
      refine ⟨a + y, ?_, by simpa using hy⟩
      show AssocU4 (k + 1 + 6) _ _ ∧ GL (k + 1 + 6) _
      rw [show k + 1 + 6 = k + 6 + 1 by omega]
      exact ⟨hA, hG⟩)
  refine ⟨fun N => if 6 ≤ N then f (N - 6) else phi5Poly, by simp [hf0], fun N => ?_,
    fun N hN => ?_⟩
  · by_cases hN : 6 ≤ N
    · obtain ⟨k, rfl⟩ : ∃ k, N = k + 6 := ⟨N - 6, by omega⟩
      simpa [hN] using (hf k).1
    · simpa [hN] using assoc_GL_le_six (N := N) (by omega)
  · obtain ⟨k, rfl⟩ : ∃ k, N = k + 6 := ⟨N - 6, by omega⟩
    have := (hf k).2
    simpa [show 6 ≤ k + 6 + 1 by omega, show k + 6 + 1 - 6 = k + 1 by omega] using this

/-- The tower from the two statements. -/
theorem rationalTower_of_steps
    (hP : ∀ d, 6 ≤ d → PentagonLiftVanishes (expHalfTrunc (d + 1)) d)
    (hF : ∀ d, 6 ≤ d → FurushoGroupStep (expHalfTrunc (d + 1)) d) : RationalTower := by
  obtain ⟨Φ, -, h, -⟩ := compatible_tower_of_steps hP hF
  exact fun N => ⟨Φ N, h N⟩

/-! ### 2. The converse: the tower gives both statements -/

/-- **One associator modulo `d + 1` gives both statements at `d ≥ 3`.** -/
theorem steps_of_exists {d : ℕ} (hd : 3 ≤ d) {Ψ : F2}
    (hA : AssocU4 (d + 1) (expHalfTrunc (d + 1)) Ψ) (hG : GL (d + 1) Ψ) :
    PentagonLiftVanishes (expHalfTrunc (d + 1)) d ∧
      FurushoGroupStep (expHalfTrunc (d + 1)) d :=
  ⟨pentagonLiftVanishes_of_exists (algebraMapInv_expHalfTrunc_succ d) (by omega) hA hG,
    furushoGroupStep_of_exists_assocK (K := ℚ) (algebraMapInv_expHalfTrunc_succ d) hd
      (assocK_of_assocU4 hA) (GLK_of_GL hG)⟩

theorem steps_of_rationalTower (hT : RationalTower) {d : ℕ} (hd : 3 ≤ d) :
    PentagonLiftVanishes (expHalfTrunc (d + 1)) d ∧
      FurushoGroupStep (expHalfTrunc (d + 1)) d := by
  obtain ⟨Ψ, hA, hG⟩ := hT (d + 1)
  exact steps_of_exists hd hA hG

/-- **The tower is exactly the two statements at every `d ≥ 5`.** -/
theorem rationalTower_iff_steps :
    RationalTower ↔ ∀ d, 6 ≤ d →
      PentagonLiftVanishes (expHalfTrunc (d + 1)) d ∧
        FurushoGroupStep (expHalfTrunc (d + 1)) d :=
  ⟨fun hT d hd => steps_of_rationalTower hT (by omega),
    fun h => rationalTower_of_steps (fun d hd => (h d hd).1) (fun d hd => (h d hd).2)⟩

/-- **Class form.** The tower is equivalent to: for every `d ≥ 5`, the pentagon obstruction
class vanishes on the hypothesis set, and the group-level Furusho step holds. -/
theorem rationalTower_iff_class :
    RationalTower ↔ ∀ d, 6 ≤ d →
      (∀ Φ : F2, AssocU4 d (expHalfTrunc (d + 1)) Φ → GL (d + 1) Φ →
        pentClass d (expHalfTrunc (d + 1)) Φ = 0) ∧
        FurushoGroupStep (expHalfTrunc (d + 1)) d := by
  rw [rationalTower_iff_steps]
  refine forall₂_congr fun d hd => and_congr_left fun _ => ?_
  exact pentagonLiftVanishes_iff_class (algebraMapInv_expHalfTrunc_succ d) (by omega)

/-! ### 3. Degrees 3 and 4, unconditionally -/

theorem steps_expHalfTrunc_three :
    PentagonLiftVanishes (expHalfTrunc 4) 3 ∧ FurushoGroupStep (expHalfTrunc 4) 3 := by
  obtain ⟨Ψ, hA, hG⟩ := exists_assoc_GL_four
  exact steps_of_exists (d := 3) le_rfl hA hG

theorem steps_expHalfTrunc_four :
    PentagonLiftVanishes (expHalfTrunc 5) 4 ∧ FurushoGroupStep (expHalfTrunc 5) 4 := by
  obtain ⟨Ψ, hA, hG⟩ := exists_assoc_GL_five
  exact steps_of_exists (d := 4) (by norm_num) hA hG

/-- **Pentagon part at `d = 3`, per-level `E`, unconditionally.** -/
theorem pentagonLiftVanishes_expHalfTrunc_three : PentagonLiftVanishes (expHalfTrunc 4) 3 :=
  steps_expHalfTrunc_three.1

/-- **Furusho's group-level step at `d = 3` for `μ ≠ 0` (per-level `E`), unconditionally.** -/
theorem furushoGroupStep_expHalfTrunc_three : FurushoGroupStep (expHalfTrunc 4) 3 :=
  steps_expHalfTrunc_three.2

theorem pentagonLiftVanishes_expHalfTrunc_four : PentagonLiftVanishes (expHalfTrunc 5) 4 :=
  steps_expHalfTrunc_four.1

theorem furushoGroupStep_expHalfTrunc_four : FurushoGroupStep (expHalfTrunc 5) 4 :=
  steps_expHalfTrunc_four.2

/-- Degree `5`, from `Φ₅` modulo `6` (`assocU4_six`). -/
theorem steps_expHalfTrunc_five :
    PentagonLiftVanishes (expHalfTrunc 6) 5 ∧ FurushoGroupStep (expHalfTrunc 6) 5 :=
  steps_of_exists (d := 5) (by norm_num) assocU4_six GL_six

/-! ### 4. One associator decides the degree -/

/-- **If one associator modulo `d` lifts, every one does.** At each degree `d ≥ 1` the lifting
question on the per-level tower has one answer for the whole hypothesis set. -/
theorem lift_all_of_lift_one {d : ℕ} (hd : 1 ≤ d) {Φ₀ y₀ : F2}
    (hA₀ : AssocU4 (d + 1) (expHalfTrunc (d + 1)) (Φ₀ + y₀)) (hG₀ : GL (d + 1) (Φ₀ + y₀))
    {Φ : F2} (hA : AssocU4 d (expHalfTrunc d) Φ) (hG : GL d Φ) :
    ∃ y ∈ FF d, AssocU4 (d + 1) (expHalfTrunc (d + 1)) (Φ + y) ∧ GL (d + 1) (Φ + y) := by
  have hE := algebraMapInv_expHalfTrunc_succ d
  have hA' := assocU4_expHalfTrunc_succ hA
  obtain ⟨x, hx, hl⟩ := obstructionVanishesAt_of_exists hE hd hA₀ hG₀ Φ hA' hG
  exact (lift_iff_obsLin hd hE hA'.const).2 ⟨x, hx, hl⟩

/-- **Given the Furusho step at `d ≥ 2`, the pentagon class vanishes everywhere once it vanishes
at one associator.** -/
theorem pentagonLiftVanishes_of_class_one {d : ℕ} (hd : 2 ≤ d)
    (hF : FurushoGroupStep (expHalfTrunc (d + 1)) d) {Φ₀ : F2}
    (hA₀ : AssocU4 d (expHalfTrunc (d + 1)) Φ₀) (hG₀ : GL (d + 1) Φ₀)
    (h0 : pentClass d (expHalfTrunc (d + 1)) Φ₀ = 0) :
    PentagonLiftVanishes (expHalfTrunc (d + 1)) d := by
  have hE := algebraMapInv_expHalfTrunc_succ d
  rw [pentClass, Submodule.Quotient.mk_eq_zero] at h0
  obtain ⟨h, ⟨hhF, hh, hhp⟩, he⟩ := h0
  have hn : -h ∈ lieLayer d := neg_mem ⟨hhF, hh, hhp⟩
  obtain ⟨hnF, -, hnp⟩ := hn
  have hpent := (pentagon_add_iff (by omega) hE hA₀.const hnF).2
    (by rw [map_neg, he, add_neg_cancel])
  have hAs := hA₀.add_FF hd hE hnF
  have hGs := GL.add_primitive (by omega) hA₀.const hG₀ hnF hnp
  exact pentagonLiftVanishes_of_exists hE (by omega) (hF _ hAs hGs hpent) hGs

end QOU.BraidsAndKnots.RationalAssociator
