import BraidKnotOctonion.TensorColourReversal
import BraidKnotOctonion.GhostWeightModule
import BraidKnotOctonion.RowsBaseChange
import MathlibExt.GenericIntertwiner

/-!
# Tensor space of the quantum group and change of rings

Let `φ : A → B` be a homomorphism of commutative rings, `q ∈ A` a unit, and `mapEnd φ` the application of `φ` to the entries of an operator.

* `mapEnd_tensRev`: `mapEnd φ` carries the action `tensRev r q n` of `U_q(𝔰𝔩_{r+1})` to `tensRev r (φ q) n`.
* `mapEnd_lusztigT`: hence it carries Lusztig's operators to Lusztig's operators, when the quantum factorials are invertible.
* `mapEnd_braidRev`: it carries the opposite braidings for `q` to those for `φ q`.
* `braidWeyl`, `exists_weyl_bound`: the same for the braidings and Lusztig's operators as one family.

*Proof.* The operators are given by formulas in `q`, `q⁻¹`, letter by letter. ∎

Base ring: any commutative rings.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open GenericSolution QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL QOU.Mass.QuantumSl2

variable {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) {r n : ℕ}

/-- An operator over `B` is `mapEnd φ T` if it agrees with `T` on the vectors with entries in the image of `φ`. -/
theorem mapEnd_eq {ι : Type*} [Fintype ι] [DecidableEq ι] {T : Module.End A (ι → A)} {T' : Module.End B (ι → B)}
    (h : ∀ v a, T' (fun b => φ (v b)) a = φ (T v a)) : mapEnd φ T = T' := ext_ent fun a b => by
  rw [ent_mapEnd, ent, ent, ← h]
  exact congrArg (fun w => T' w a) (funext fun c => by rw [Pi.single_apply, Pi.single_apply]; split_ifs <;> simp)

theorem mapEnd_intertwine {ι : Type*} [Fintype ι] [DecidableEq ι] {Y S T : Module.End A (ι → A)} (h : Y * S = T * Y) :
    mapEnd φ Y * mapEnd φ S = mapEnd φ T * mapEnd φ Y := by rw [← map_mul, h, map_mul]

theorem raise_map (q qi : A) (i j : Fin r) : ∀ (n : ℕ) (v : Tensor A r n) (a : Fin n → Fin r),
    raiseEnd (φ q) (φ qi) n i j (fun b => φ (v b)) a = φ (raiseEnd q qi n i j v a)
  | 0, v, a => by
      refine (endOf_apply _ _ _).trans (Eq.trans ?_ (congrArg φ (endOf_apply _ _ _).symm))
      simp only [raiseOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
      rw [Finset.sum_eq_zero fun b _ => zero_mul _, Finset.sum_eq_zero fun b _ => zero_mul _, map_zero]
  | n + 1, v, a => by
      rw [← Fin.snoc_init_self a, raiseEnd_snoc, raiseEnd_snoc, map_add, map_mul, ← raise_map q qi i j n]
      refine congrArg₂ _ (congrArg₂ _ ?_ rfl) ?_
      · rw [QuantumGL.kap, QuantumGL.kap]; split_ifs <;> simp
      · split_ifs
        · rfl
        · exact (map_zero φ).symm

theorem lower_map (q qi : A) (i j : Fin r) : ∀ (n : ℕ) (v : Tensor A r n) (a : Fin n → Fin r),
    lowerEnd (φ q) (φ qi) n i j (fun b => φ (v b)) a = φ (lowerEnd q qi n i j v a)
  | 0, v, a => by
      refine (endOf_apply _ _ _).trans (Eq.trans ?_ (congrArg φ (endOf_apply _ _ _).symm))
      simp only [lowerOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
      rw [Finset.sum_eq_zero fun b _ => zero_mul _, Finset.sum_eq_zero fun b _ => zero_mul _, map_zero]
  | n + 1, v, a => by
      rw [← Fin.snoc_init_self a, lowerEnd_snoc, lowerEnd_snoc, map_add, map_mul, ← lower_map q qi i j n]
      refine congrArg₂ _ (congrArg₂ _ ?_ rfl) ?_
      · rw [QuantumGL.kap, QuantumGL.kap]; split_ifs <;> simp
      · split_ifs
        · rfl
        · exact (map_zero φ).symm

variable (q : Aˣ)

theorem tens_E_map (i : Fin r) (v : Tensor A (r + 1) n) (a) :
    (tens r (Units.map φ.toMonoidHom q) n).E i (fun b => φ (v b)) a = φ ((tens r q n).E i v a) := by
  rw [tens_E, tens_E, ← map_inv]
  exact raise_map φ (q : A) ((q⁻¹ : Aˣ) : A) i.castSucc i.succ n v a

theorem tens_F_map (i : Fin r) (v : Tensor A (r + 1) n) (a) :
    (tens r (Units.map φ.toMonoidHom q) n).F i (fun b => φ (v b)) a = φ ((tens r q n).F i v a) := by
  rw [tens_F, tens_F, LinearMap.smul_apply, LinearMap.smul_apply, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, map_mul, Module.End.mul_apply,
    Module.End.mul_apply, show (tens r (Units.map φ.toMonoidHom q) n).Kz i (-1) (fun b => φ (v b)) = fun b => φ ((tens r q n).Kz i (-1) v b) from funext fun b => by
      rw [tens_Kz, tens_Kz, map_mul, ← map_zpow]; rfl, ← map_inv]
  exact congrArg (φ (q : A) * ·) (lower_map φ (q : A) ((q⁻¹ : Aˣ) : A) i.castSucc i.succ n _ a)

theorem tens_P_map (μ : Fin r → ℤ) (v : Tensor A (r + 1) n) (a) :
    (tens r (Units.map φ.toMonoidHom q) n).P μ (fun b => φ (v b)) a = φ ((tens r q n).P μ v a) := by
  rw [tens_P, tens_P]
  split_ifs
  · rfl
  · exact (map_zero φ).symm

theorem mapEnd_tensRev (i : Fin r) (μ : Fin r → ℤ) : mapEnd φ ((tensRev r q n).E i) = (tensRev r (Units.map φ.toMonoidHom q) n).E i ∧
    mapEnd φ ((tensRev r q n).F i) = (tensRev r (Units.map φ.toMonoidHom q) n).F i ∧
      mapEnd φ ((tensRev r q n).P μ) = (tensRev r (Units.map φ.toMonoidHom q) n).P μ :=
  ⟨mapEnd_eq φ fun v _ => tens_E_map φ q (Fin.revPerm.symm i) (revL A r n v) _, mapEnd_eq φ fun v _ => tens_F_map φ q (Fin.revPerm.symm i) (revL A r n v) _,
    mapEnd_eq φ fun v _ => tens_P_map φ q (μ ∘ Fin.revPerm.symm) (revL A r n v) _⟩

/-- The list of weights does not depend on the ring. -/
theorem tens_S (q' : Bˣ) : ∀ n, (tens r q n).S = (tens r q' n).S
  | 0 => rfl
  | n + 1 => by
      have ih := tens_S q' n
      change Finset.image _ _ = Finset.image _ _
      rw [ih]
      rfl

theorem tensRev_S (q' : Bˣ) (n : ℕ) : (tensRev r q n).S = (tensRev r q' n).S := by
  change Finset.image _ (tens r q n).S = Finset.image _ (tens r q' n).S
  rw [tens_S q q']

theorem mapEnd_lusztigT (N : ℕ) (i : Fin r) (hu : ∀ μ ∈ (tensRev r q n).S, ∀ k ≤ 2 * N + (μ i).toNat, IsUnit (qfactOf (q : A) ((q⁻¹ : Aˣ) : A) k)) :
    mapEnd φ ((tensRev r q n).lusztigT N i) = (tensRev r (Units.map φ.toMonoidHom q) n).lusztigT N i := by
  rw [lusztigT, lusztigT, map_sum]
  refine Finset.sum_congr (tensRev_S q _ n) fun μ hμ => ?_
  obtain ⟨h1, h2, h3⟩ := mapEnd_tensRev (n := n) φ q i μ
  rw [← tensRev_S q] at hμ
  rw [map_mul, MatrixFock.map_wop φ (mapEnd φ) (mapEnd_smul φ) (by simpa only [pow_one] using hu μ hμ), h1, h2, h3, pow_one, pow_one, ← map_inv]
  rfl

/-- The opposite braidings. -/
noncomputable def braidRev (r : ℕ) (q qi : A) (j : Fin n) : Module.End A (Tensor A (r + 1) (n + 1)) :=
  (revL A r (n + 1) : Module.End A (Tensor A (r + 1) (n + 1))) * braidEnd q qi j * (revL A r (n + 1) : Module.End A (Tensor A (r + 1) (n + 1)))

theorem mapEnd_braidRev (q qi : A) (j : Fin n) : mapEnd φ (braidRev r q qi j) = braidRev r (φ q) (φ qi) j := mapEnd_eq φ fun v a => by
  change braidEnd (φ q) (φ qi) j (fun b => φ (revL A r (n + 1) v b)) (fun x => (a x).rev) = φ (braidEnd q qi j (revL A r (n + 1) v) fun x => (a x).rev)
  rw [SiteRMatrix.braidEnd_apply, SiteRMatrix.braidEnd_apply]
  split_ifs <;> simp

/-- The opposite braidings of neighbouring factors, and Lusztig's operators, as one family. -/
noncomputable def braidWeyl (r n N : ℕ) : Fin n ⊕ Fin r → Module.End A ((Fin (n + 1) → Fin (r + 1)) → A) :=
  Sum.elim (fun j => braidRev r (q : A) ((q⁻¹ : Aˣ) : A) j) fun j => (tensRev r q (n + 1)).lusztigT N j

/-- The quantum factorials that occur in Lusztig's operators are invertible, if this holds up to a bound `b` that does not depend on the ring. -/
theorem exists_weyl_bound (r n N : ℕ) : ∃ b, ∀ {A B : Type} [CommRing A] [CommRing B] (φ : A →+* B) (q : Aˣ), (∀ k ≤ b, IsUnit (qfactOf (q : A) ((q⁻¹ : Aˣ) : A) k)) →
    ∀ j, mapEnd φ (braidWeyl q r n N j) = braidWeyl (Units.map φ.toMonoidHom q) r n N j := by
  obtain ⟨b, hb⟩ := ((tensRev r (1 : ℤˣ) (n + 1)).S.biUnion fun μ => Finset.univ.image fun j => 2 * N + (μ j).toNat).exists_le
  refine ⟨b, fun {A B} _ _ φ q hu j => ?_⟩
  rcases j with j | j
  · refine (mapEnd_braidRev φ _ _ j).trans ?_
    rw [braidWeyl, ← map_inv]; rfl
  · exact mapEnd_lusztigT φ q N j fun μ hμ k hk => hu k (hk.trans (hb _ (Finset.mem_biUnion.2 ⟨μ, by rwa [tensRev_S _ q], Finset.mem_image_of_mem _ (Finset.mem_univ j)⟩)))

end QuantumWeight.QWt
