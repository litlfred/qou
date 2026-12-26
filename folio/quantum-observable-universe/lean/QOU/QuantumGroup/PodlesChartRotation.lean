/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesSpinorModule
import CompactQuantumMetrics.OqSU2PBW

/-!
# Chart rotations, the torus and the Reeb flow on `O_q(SU(2))/T` are the same circle

`conj:reeb-u1-chart-swap`, for `G_q = SU_q(2)`. `R` is a commutative ring and `q` any unit of `R`.
The functions on `ℙ(V) = G_q / T_q` are the subalgebra `sphere q` of the elements of weight `0`
under the right torus (`F q 0`), and automorphisms of `ℙ(V)` are `R`-algebra automorphisms of it.

* `leftTorus t`: left translation by the torus point `diag(t, t⁻¹)`, restricted to `sphere q`.
* `chartRot v`: the rotation `Z ↦ v Z` of the chart coordinate `Z = γ α⁻¹ = (γδ)(αδ)⁻¹`.
  `chartRot_chart` proves the scaling in every algebra in which `αδ` becomes invertible, and
  `chartRot_unique` shows that it is the only algebra endomorphism with these values on
  `αβ`, `βγ`, `γδ`, since these generate (`sphere_eq_adjoin`).
* `leftTorus_eq_chartRot`: `leftTorus t = chartRot (t⁻¹)²`. The coordinate has weight `-2`.
* `chartRot_injective`: distinct phases are distinct automorphisms.
* `map_chartRot_eq_map_leftTorus_iff` (H1): for a subgroup `U` of `Rˣ`, the rotations by `U` and
  the torus points in `U` give the same automorphisms exactly when every element of `U` is the square
  of an element of `U`. This holds for the circle and fails for `U = {1, -1}` in `ℤ`.
* `range_flow_eq_map_leftTorus` (H2): a one-parameter family of torus points that covers `U` gives
  the same automorphisms as `U`.
* `chartRot_eq_flow`: the two together.

No `sorry`, no axiom, no empirical input, no hypothesis on `q`.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.PodlesChartRotation

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ### The functions on `ℙ(V)` -/

/-- The coordinate algebra of `ℙ(V) = G_q / T_q`: the elements of weight `0`. -/
noncomputable def sphere : Subalgebra R (OqSU2 R q) :=
  (F q 0).toSubalgebra (Submodule.subset_span ⟨[], by simp [wordWt], by simp [mono]⟩)
    fun x y hx hy => by simpa using wtSpan_mul_le q 0 0 (Submodule.mul_mem_mul hx hy)

theorem mem_sphere {x : OqSU2 R q} : x ∈ sphere q ↔ x ∈ F q 0 := Iff.rfl

theorem mul_mem_sphere {m : ℤ} {x y : OqSU2 R q} (hx : x ∈ F q m) (hy : y ∈ F q (-m)) :
    x * y ∈ sphere q := by
  simpa [mem_sphere] using wtSpan_mul_le q m (-m) (Submodule.mul_mem_mul hx hy)

/-- `αβ`, `βγ`, `γδ`, `αδ` as functions on `ℙ(V)`. -/
noncomputable def ab : sphere (R := R) q := ⟨α q * β q, mul_mem_sphere q (alpha_mem q) (beta_mem q)⟩
noncomputable def bg : sphere (R := R) q :=
  ⟨β q * γ q, mul_mem_sphere q (beta_mem q) (by simpa using gamma_mem q)⟩
noncomputable def gd : sphere (R := R) q := ⟨γ q * δ q, mul_mem_sphere q (gamma_mem q) (delta_mem q)⟩
noncomputable def ad : sphere (R := R) q := ⟨α q * δ q, mul_mem_sphere q (alpha_mem q) (delta_mem q)⟩

/-! ### Diagonal automorphisms -/

theorem scale_gen (u b : Rˣ) (i : Fin 4) :
    torusScaleAlgHom q u b (gen q i) = ((![u, b, b⁻¹, u⁻¹] i : Rˣ) : R) • gen (R := R) q i := by
  fin_cases i
  · exact liftQuadruple_alpha ..
  · exact liftQuadruple_beta ..
  · exact liftQuadruple_gamma ..
  · exact liftQuadruple_delta ..

theorem scale_mono (u b : Rˣ) (l : List (Fin 4)) :
    ∃ r : R, torusScaleAlgHom q u b (mono q l) = r • mono (R := R) q l := by
  induction l with
  | nil => exact ⟨1, by simp [mono]⟩
  | cons i l ih =>
    obtain ⟨r, hr⟩ := ih
    have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
    exact ⟨_, by rw [hm, map_mul, scale_gen, hr, smul_mul_smul_comm]⟩

theorem scale_mem (u b : Rˣ) {n : ℤ} {x : OqSU2 R q} (hx : x ∈ F q n) :
    torusScaleAlgHom q u b x ∈ F q n := by
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨l, hl, rfl⟩ := hy
    obtain ⟨r, hr⟩ := scale_mono q u b l
    rw [hr]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l, hl, rfl⟩)
  | zero => simp
  | add y z _ _ hy hz => rw [map_add]; exact Submodule.add_mem _ hy hz
  | smul r y _ hy => rw [map_smul]; exact Submodule.smul_mem _ _ hy

theorem scale_comp (u b u' b' : Rˣ) :
    (torusScaleAlgHom q u b).comp (torusScaleAlgHom q u' b') =
      torusScaleAlgHom (R := R) q (u * u') (b * b') := by
  apply algHom_ext <;> simp [torusScaleAlgHom, smul_smul, mul_comm]

theorem scale_one : torusScaleAlgHom q 1 1 = AlgHom.id R (OqSU2 R q) := by
  apply algHom_ext <;> simp [torusScaleAlgHom]

/-- The diagonal scaling `(uα, bβ, b⁻¹γ, u⁻¹δ)` restricted to the functions on `ℙ(V)`. -/
noncomputable def actHom (u b : Rˣ) : sphere (R := R) q →ₐ[R] sphere (R := R) q :=
  ((torusScaleAlgHom q u b).comp (sphere q).val).codRestrict (sphere q)
    fun x => scale_mem q u b x.2

@[simp] theorem actHom_coe (u b : Rˣ) (x : sphere (R := R) q) :
    (actHom q u b x : OqSU2 R q) = torusScaleAlgHom q u b x := rfl

theorem actHom_mul (u b u' b' : Rˣ) (x : sphere (R := R) q) :
    actHom q u b (actHom q u' b' x) = actHom q (u * u') (b * b') x :=
  Subtype.ext <| by simpa using DFunLike.congr_fun (scale_comp (R := R) q u b u' b') (x : OqSU2 R q)

theorem actHom_one (x : sphere (R := R) q) : actHom q 1 1 x = x :=
  Subtype.ext <| by simpa using DFunLike.congr_fun (scale_one (R := R) q) (x : OqSU2 R q)

/-- The diagonal scalings as a group of automorphisms of `ℙ(V)`. -/
noncomputable def act : Rˣ × Rˣ →* (sphere (R := R) q ≃ₐ[R] sphere (R := R) q) where
  toFun p := AlgEquiv.ofAlgHom (actHom q p.1 p.2) (actHom q p.1⁻¹ p.2⁻¹)
    (AlgHom.ext fun x => by simp [actHom_mul, actHom_one])
    (AlgHom.ext fun x => by simp [actHom_mul, actHom_one])
  map_one' := AlgEquiv.ext fun x => actHom_one q x
  map_mul' p p' := AlgEquiv.ext fun x => (actHom_mul q p.1 p.2 p'.1 p'.2 x).symm

@[simp] theorem act_coe (p : Rˣ × Rˣ) (x : sphere (R := R) q) :
    (act q p x : OqSU2 R q) = torusScaleAlgHom q p.1 p.2 x := rfl

/-- The right torus acts trivially on `ℙ(V)`. -/
theorem act_right (u : Rˣ) : act (R := R) q (u, u⁻¹) = 1 :=
  AlgEquiv.ext fun x => Subtype.ext <| by simpa using torus_F q u 0 x.2

/-- **The torus on `ℙ(V)`**: left translation by `diag(t, t⁻¹)`. -/
noncomputable def leftTorus : Rˣ →* (sphere (R := R) q ≃ₐ[R] sphere (R := R) q) :=
  (act q).comp ((MonoidHom.id _).prod (MonoidHom.id _))

/-- `leftTorus t` is the left translation of the quantum group by the character `diag(t, t⁻¹)`. -/
theorem leftTorus_coe (t : Rˣ) (x : sphere (R := R) q) :
    (leftTorus q t x : OqSU2 R q) = leftTrans q (diagCharAlgHom q t) x := by
  rw [leftTrans_diagChar]; rfl

/-- **The chart rotation** `Z ↦ v Z`. -/
noncomputable def chartRot : Rˣ →* (sphere (R := R) q ≃ₐ[R] sphere (R := R) q) :=
  (act q).comp ((invMonoidHom).prod 1)

theorem chartRot_ab (v : Rˣ) : chartRot q v (ab q) = ((v⁻¹ : Rˣ) : R) • ab (R := R) q :=
  Subtype.ext <| by simp [chartRot, ab, torusScaleAlgHom]

theorem chartRot_bg (v : Rˣ) : chartRot q v (bg q) = bg (R := R) q :=
  Subtype.ext <| by simp [chartRot, bg, torusScaleAlgHom]

theorem chartRot_gd (v : Rˣ) : chartRot q v (gd q) = (v : R) • gd (R := R) q :=
  Subtype.ext <| by simp [chartRot, gd, torusScaleAlgHom]

theorem chartRot_ad (v : Rˣ) : chartRot q v (ad q) = ad (R := R) q :=
  Subtype.ext <| by simp [chartRot, ad, torusScaleAlgHom, smul_smul]

/-- **The chart coordinate is multiplied by `v`.** In any algebra `B` receiving the functions on
`ℙ(V)` in which `αδ` becomes a unit `e`, the coordinate is `Z = (γδ) e⁻¹`. -/
theorem chartRot_chart {B : Type*} [Ring B] [Algebra R B] (ι : sphere (R := R) q →ₐ[R] B) (v : Rˣ)
    (e : Bˣ) (he : ι (ad q) = e) :
    ι (chartRot q v (ad q)) = e ∧
      ι (chartRot q v (gd q)) * ((e⁻¹ : Bˣ) : B) = (v : R) • (ι (gd q) * ((e⁻¹ : Bˣ) : B)) := by
  rw [chartRot_ad, chartRot_gd, map_smul, smul_mul_assoc]
  exact ⟨he, rfl⟩

/-- The coordinate `(γδ)(αδ)⁻¹` is `γ α⁻¹` wherever `α` and `δ` are invertible. -/
theorem chart_eq {B : Type*} [Ring B] [Algebra R B] (ι : OqSU2 R q →ₐ[R] B) (a d : Bˣ)
    (ha : ι (α q) = a) (hd : ι (δ q) = d) :
    ι (ad (R := R) q) = (a * d : Bˣ) ∧
      ι (gd (R := R) q) * (((a * d)⁻¹ : Bˣ) : B) = ι (γ q) * ((a⁻¹ : Bˣ) : B) := by
  constructor
  · simp [ad, ha, hd]
  · simp [gd, hd, mul_assoc]

/-! ### `αβ`, `βγ`, `γδ` generate -/

/-- Weight of a basis monomial. -/
def pwt (i : MonoIdx) : ℤ := i.1 - i.2.1 + i.2.2

theorem monoRep_gen_supported (i : Fin 4) (j : MonoIdx) :
    monoRep (R := R) q (gen q i) (Finsupp.single j 1) ∈
      Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt j} := by
  obtain ⟨a, b, c⟩ := j
  have key : ∀ (r : R) (k : MonoIdx), pwt k = wt i + pwt (a, b, c) →
      r • (Finsupp.single k 1 : MonoMod R) ∈
        Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt (a, b, c)} := fun r k hk =>
    Submodule.smul_mem _ _ (Finsupp.single_mem_supported R _ hk)
  have key1 : ∀ k : MonoIdx, pwt k = wt i + pwt (a, b, c) →
      (Finsupp.single k 1 : MonoMod R) ∈
        Finsupp.supported R R {k : MonoIdx | pwt k = wt i + pwt (a, b, c)} := fun k hk =>
    Finsupp.single_mem_supported R _ hk
  fin_cases i
  · change monoRep q (α q) (eb R a b c) ∈ _
    rw [monoRep_alpha, mA_e]
    split_ifs
    · exact key1 _ (by simp [pwt, wt]; ring)
    · exact Submodule.add_mem _ (key1 _ (by simp [pwt, wt]; ring))
        (key _ _ (by simp [pwt, wt]; ring))
  · change monoRep q (β q) (eb R a b c) ∈ _
    rw [monoRep_beta, mB_e]
    exact key _ _ (by simp [pwt, wt]; ring)
  · change monoRep q (γ q) (eb R a b c) ∈ _
    rw [monoRep_gamma, mG_e]
    exact key _ _ (by simp [pwt, wt]; ring)
  · change monoRep q (δ q) (eb R a b c) ∈ _
    rw [monoRep_delta, mD_e]
    split_ifs
    · exact key1 _ (by simp [pwt, wt]; ring)
    · exact Submodule.add_mem _ (key1 _ (by simp [pwt, wt]; ring))
        (key _ _ (by simp [pwt, wt]; ring))

theorem monoRep_gen_maps (i : Fin 4) (n : ℤ) {w : MonoMod R}
    (hw : w ∈ Finsupp.supported R R {k : MonoIdx | pwt k = n}) :
    monoRep q (gen q i) w ∈ Finsupp.supported R R {k : MonoIdx | pwt k = wt i + n} := by
  rw [Finsupp.supported_eq_span_single] at hw
  induction hw using Submodule.span_induction with
  | mem y hy => obtain ⟨j, hj, rfl⟩ := hy; subst hj; exact monoRep_gen_supported q i j
  | zero => simp
  | add y z _ _ hy hz => rw [map_add]; exact Submodule.add_mem _ hy hz
  | smul r y _ hy => rw [map_smul]; exact Submodule.smul_mem _ _ hy

theorem monoRep_mono_supported (l : List (Fin 4)) :
    monoRep (R := R) q (mono q l) (eb R 0 0 0) ∈
      Finsupp.supported R R {k : MonoIdx | pwt k = wordWt l} := by
  induction l with
  | nil => simpa [mono, wordWt] using Finsupp.single_mem_supported R (1 : R) (by simp [pwt])
  | cons i l ih =>
    have hm : mono (R := R) q (i :: l) = gen q i * mono q l := by simp [mono]
    have hw : wordWt (i :: l) = wt i + wordWt l := by simp [wordWt]
    rw [hm, map_mul, hw]
    exact monoRep_gen_maps q i _ ih

/-- An element of weight `0` is a combination of basis monomials of weight `0`. -/
theorem weightZero_le_span :
    F (R := R) q 0 ≤ Submodule.span R (pbwMono q '' {k : MonoIdx | pwt k = 0}) := by
  refine Submodule.span_le.mpr ?_
  rintro _ ⟨l, hl, rfl⟩
  have h := monoRep_mono_supported (R := R) q l
  rw [hl, ← pbwEquiv_apply, Finsupp.supported_eq_span_single] at h
  have h2 := Submodule.mem_map_of_mem (f := (pbwEquiv (R := R) q).symm.toLinearMap) h
  rw [Submodule.map_span, ← Set.image_comp] at h2
  have hc : (⇑(pbwEquiv (R := R) q).symm.toLinearMap ∘ fun k : MonoIdx => Finsupp.single k (1 : R)) =
      pbwMono q := by
    funext k
    simp [pbwEquiv]
  rw [hc] at h2
  simpa using h2

theorem alpha_beta_pow_mem {S : Subalgebra R (OqSU2 R q)} (h : α q * β q ∈ S) (n : ℕ) :
    α q ^ n * β q ^ n ∈ S := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : α (R := R) q ^ (n + 1) * β q ^ (n + 1) =
        ((q : R) ^ n) • ((α q ^ n * β q ^ n) * (α q * β q)) := by
      rw [pow_succ, pow_succ, mul_assoc, ← mul_assoc (α q) (β q ^ n),
        skew_pow_right (rel_ab q) n]
      simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    rw [e]; exact S.smul_mem (S.mul_mem ih h) _

theorem delta_gamma_pow_mem {S : Subalgebra R (OqSU2 R q)} (h : γ q * δ q ∈ S) (n : ℕ) :
    δ q ^ n * γ q ^ n ∈ S := by
  have hs : δ (R := R) q * γ q = ((q⁻¹ : Rˣ) : R) • (γ q * δ q) := by
    rw [rel_gd, smul_smul, Units.inv_mul, one_smul]
  induction n with
  | zero => simp
  | succ n ih =>
    have e : δ (R := R) q ^ (n + 1) * γ q ^ (n + 1) =
        (((q⁻¹ : Rˣ) : R) ^ n) • ((δ q ^ n * γ q ^ n) * (δ q * γ q)) := by
      rw [pow_succ, pow_succ, mul_assoc, ← mul_assoc (δ q) (γ q ^ n), skew_pow_right hs n]
      simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]
    rw [e, hs]; exact S.smul_mem (S.mul_mem ih (S.smul_mem h _)) _

/-- **`αβ`, `βγ`, `γδ` generate the functions on `ℙ(V)`.** -/
theorem sphere_eq_adjoin :
    sphere (R := R) q = Algebra.adjoin R {α q * β q, β q * γ q, γ q * δ q} := by
  apply le_antisymm
  · intro x hx
    set S := Algebra.adjoin R {α (R := R) q * β q, β q * γ q, γ q * δ q}
    have h1 : α q * β q ∈ S := Algebra.subset_adjoin (by simp)
    have h2 : β q * γ q ∈ S := Algebra.subset_adjoin (by simp)
    have h3 : γ q * δ q ∈ S := Algebra.subset_adjoin (by simp)
    have hbg : ∀ n : ℕ, β (R := R) q ^ n * γ q ^ n ∈ S := fun n => by
      have hc : Commute (β (R := R) q) (γ q) := rel_bg q
      rw [← hc.mul_pow]; exact S.pow_mem h2 n
    have hle : Submodule.span R (pbwMono (R := R) q '' {k : MonoIdx | pwt k = 0}) ≤
        Subalgebra.toSubmodule S := by
      refine Submodule.span_le.mpr ?_
      rintro _ ⟨⟨a, b, c⟩, hk, rfl⟩
      simp only [pwt, Set.mem_setOf_eq] at hk
      obtain ⟨n, rfl | rfl⟩ := a.eq_nat_or_neg
      · obtain rfl : b = n + c := by omega
        change pbwMono q ((n : ℤ), n + c, c) ∈ S
        rw [pbwMono_nat, monoA, monoY, pow_add, mul_assoc, ← mul_assoc]
        exact S.mul_mem (alpha_beta_pow_mem q h1 n) (hbg c)
      · obtain rfl : c = n + b := by omega
        change pbwMono q (-(n : ℤ), b, n + b) ∈ S
        have hc : Commute (β (R := R) q ^ b) (γ q ^ n) :=
          Commute.pow_pow (rel_bg q) b n
        rw [pbwMono_neg_nat, monoD, monoY, pow_add, ← mul_assoc (β q ^ b), hc.eq, mul_assoc,
          ← mul_assoc]
        exact S.mul_mem (delta_gamma_pow_mem q h3 n) (hbg b)
    exact hle (weightZero_le_span q hx)
  · refine Algebra.adjoin_le ?_
    rintro x (rfl | rfl | rfl)
    exacts [(ab q).2, (bg q).2, (gd q).2]

/-- Algebra maps out of the functions on `ℙ(V)` are determined by `αβ`, `βγ`, `γδ`. -/
theorem sphere_hom_ext {B : Type*} [Ring B] [Algebra R B] {f g : sphere (R := R) q →ₐ[R] B}
    (h1 : f (ab q) = g (ab q)) (h2 : f (bg q) = g (bg q)) (h3 : f (gd q) = g (gd q)) : f = g := by
  have key : ∀ (x : OqSU2 R q) (hx : x ∈ Algebra.adjoin R {α q * β q, β q * γ q, γ q * δ q}),
      ∀ h' : x ∈ sphere q, f ⟨x, h'⟩ = g ⟨x, h'⟩ := by
    intro x hx
    induction hx using Algebra.adjoin_induction with
    | mem x hx =>
      intro h'
      rcases hx with rfl | rfl | rfl
      exacts [h1, h2, h3]
    | algebraMap r => intro h'; exact (f.commutes r).trans (g.commutes r).symm
    | add x y hx hy ihx ihy =>
      intro h'
      rw [← sphere_eq_adjoin] at hx hy
      have := congrArg₂ (· + ·) (ihx hx) (ihy hy)
      simpa only [← map_add] using this
    | mul x y hx hy ihx ihy =>
      intro h'
      rw [← sphere_eq_adjoin] at hx hy
      have := congrArg₂ (· * ·) (ihx hx) (ihy hy)
      simpa only [← map_mul] using this
  exact AlgHom.ext fun x => key x (sphere_eq_adjoin q ▸ x.2) x.2

/-- **The chart rotation is the only one**: an algebra endomorphism that fixes `βγ`, multiplies
`γδ` by `v` and `αβ` by `v⁻¹` is `chartRot v`. -/
theorem chartRot_unique (v : Rˣ) (f : sphere (R := R) q →ₐ[R] sphere (R := R) q)
    (h1 : f (ab q) = ((v⁻¹ : Rˣ) : R) • ab q) (h2 : f (bg q) = bg q)
    (h3 : f (gd q) = (v : R) • gd q) : f = (chartRot q v : _ →ₐ[R] _) :=
  sphere_hom_ext (B := sphere (R := R) q) q (h1.trans (chartRot_ab q v).symm) (h2.trans (chartRot_bg q v).symm)
    (h3.trans (chartRot_gd q v).symm)

/-! ### The two circles -/

/-- **The torus point `t` rotates the chart by `t⁻²`.** -/
theorem leftTorus_eq_chartRot (t : Rˣ) : leftTorus (R := R) q t = chartRot q (t⁻¹ ^ 2) := by
  have h : ((t, t) : Rˣ × Rˣ) = ((t⁻¹ ^ 2)⁻¹, 1) * (t⁻¹, t⁻¹⁻¹) := by
    ext <;> simp [pow_two]
  calc leftTorus q t = act q (((t⁻¹ ^ 2)⁻¹, 1) * (t⁻¹, t⁻¹⁻¹)) := by rw [← h]; rfl
    _ = chartRot q (t⁻¹ ^ 2) := by rw [map_mul, act_right, mul_one]; rfl

/-- **Distinct phases give distinct chart rotations.** -/
theorem chartRot_injective : Function.Injective (chartRot (R := R) q) := by
  intro v w h
  have h1 := congrArg (Subtype.val) (DFunLike.congr_fun h (ab q))
  rw [chartRot_ab, chartRot_ab] at h1
  have hab : ((ab q : sphere (R := R) q) : OqSU2 R q) = pbwBasis q (1, 1, 0) := by
    rw [pbwBasis_apply, show ((1 : ℤ), 1, 0) = (((1 : ℕ) : ℤ), 1, 0) from rfl, pbwMono_nat]
    simp [ab, monoA, monoY]
  have h2 := congrArg (fun x => (pbwBasis (R := R) q).repr x (1, 1, 0)) h1
  simp only [Subalgebra.coe_smul, hab, map_smul, Module.Basis.repr_self, Finsupp.smul_apply,
    Finsupp.single_eq_same, smul_eq_mul, mul_one] at h2
  exact inv_injective (Units.ext h2)

/-- **(H1).** The chart rotations by the phases in `U` and the torus points in `U` are the same
automorphisms of `ℙ(V)` if and only if every phase in `U` is the square of one in `U`. -/
theorem map_chartRot_eq_map_leftTorus_iff (U : Subgroup Rˣ) :
    U.map (chartRot (R := R) q) = U.map (leftTorus q) ↔ ∀ u ∈ U, ∃ t ∈ U, t ^ 2 = u := by
  constructor
  · intro h u hu
    obtain ⟨t, ht, e⟩ := h ▸ Subgroup.mem_map_of_mem (chartRot (R := R) q) hu
    rw [leftTorus_eq_chartRot] at e
    exact ⟨t⁻¹, U.inv_mem ht, chartRot_injective q e⟩
  · intro h
    ext φ
    constructor
    · rintro ⟨u, hu, rfl⟩
      obtain ⟨t, ht, rfl⟩ := h u hu
      exact ⟨t⁻¹, U.inv_mem ht, by rw [leftTorus_eq_chartRot, inv_inv]⟩
    · rintro ⟨t, ht, rfl⟩
      exact ⟨t⁻¹ ^ 2, U.pow_mem (U.inv_mem ht) 2, (leftTorus_eq_chartRot q t).symm⟩

/-- **(H2).** A one-parameter family `e` of torus points with image `U` generates the same
automorphisms of `ℙ(V)` as `U`. -/
theorem range_flow_eq_map_leftTorus {P : Type*} [AddGroup P] (e : Multiplicative P →* Rˣ)
    (U : Subgroup Rˣ) (he : e.range = U) :
    ((leftTorus (R := R) q).comp e).range = U.map (leftTorus q) := by
  rw [MonoidHom.range_comp, he]

/-- **The two circles coincide**, as subgroups of the automorphisms of `ℙ(V)`. -/
theorem chartRot_eq_flow {P : Type*} [AddGroup P] (e : Multiplicative P →* Rˣ) (U : Subgroup Rˣ)
    (he : e.range = U) (hU : ∀ u ∈ U, ∃ t ∈ U, t ^ 2 = u) :
    U.map (chartRot (R := R) q) = ((leftTorus q).comp e).range := by
  rw [range_flow_eq_map_leftTorus q e U he, (map_chartRot_eq_map_leftTorus_iff q U).mpr hU]

/-- Over `ℤ`, where the only phases are `±1`, the chart rotation by `-1` is not a torus point: the
square roots in (H1) are needed. -/
theorem map_chartRot_ne_int (q : ℤˣ) :
    (⊤ : Subgroup ℤˣ).map (chartRot q) ≠ (⊤ : Subgroup ℤˣ).map (leftTorus q) := by
  intro h
  obtain ⟨t, -, ht⟩ := (map_chartRot_eq_map_leftTorus_iff q ⊤).mp h (-1) trivial
  rcases Int.units_eq_one_or t with rfl | rfl <;> exact absurd ht (by decide)

end QOU.QuantumGroup.PodlesChartRotation
