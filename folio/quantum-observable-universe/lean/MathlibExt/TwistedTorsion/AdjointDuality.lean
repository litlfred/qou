import MathlibExt.PermCycleCountSign
import MathlibExt.TwistedTorsion.BurauDet
import MathlibExt.TwistedTorsion.Duality

/-!
# The duality of the adjoint torsion of a link, with sign

Let `L` be a link in the three-sphere, written as the closure of a braid word `w`, with `b` components. Let `ρ` be a
representation of the link group in `SL₂` over an integral domain in which `2 ≠ 0`, and `φ` a homomorphism to the
integers that is positive on the meridians. The torsion `τ` of the exterior with coefficients in `Ad ρ` twisted by `t
^ φ` satisfies

  `τ(t⁻¹) = (-1) ^ b · t ^ m · τ(t)`,

which is `twistedTorsionDuality`, the theorem of Dubois and Yamaguchi with the sign.

The sign has three sources. The duality of the reduced determinant gives `(-1) ^ (3 n)` for a braid on `n + 1` strands,
the closing loop gives `(-1) ^ 3`, and each crossing gives `(-1) ^ 3`, the determinant of a swap of two copies of `sl₂`.
So the sign is `(-1) ^ (n + 1 + c)` for `c` crossings. The permutation of the strands has the sign `(-1) ^ c` and `b`
cycles, so `n + 1 + c` and `b` have the same parity.

-- Ref: [dubois-yamaguchi2012-multivariable-torsion] J. Dubois, Y. Yamaguchi, arXiv:0906.1500, Theorem 14 and
equations (32), (33).
-- Ref: [milnor1962-duality-torsion] J. Milnor, Ann. of Math. 76 (1962), 137–147.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid OneLoopTorsion

section Words

variable {G H : Type*} [Group G] [Group H] {n m : ℕ}

theorem map_put {X Y : Type*} (f : X → Y) (i : Fin n) (a b : X) (Z : Fin (n + 1) → X) :
    (fun k => f (put i a b Z k)) = put i (f a) (f b) fun k => f (Z k) := by
  refine funext fun k => ?_
  by_cases h2 : k = i.succ
  · subst h2; simp only [put_succ]
  by_cases h1 : k = i.castSucc
  · subst h1; simp only [put_castSucc]
  · simp only [put_of_ne h1 h2]

theorem map_acts (f : G →* H) (w : Word n) (Y : Fin (n + 1) → G) :
    (acts w fun k => f (Y k)) = fun k => f (acts w Y k) := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    rw [acts, ih, acts]
    obtain ⟨i, _ | _⟩ := g <;> simp only [act, map_put, map_mul, map_inv]

theorem map_final {X Y : Type*} (f : X → Y) (w : Word n) (c : Fin (n + 1) → X) :
    (final w fun k => f (c k)) = fun k => f (final w c k) := by
  induction w generalizing c with
  | nil => rfl
  | cons g w ih =>
    rw [final, final, ← ih]
    exact congrArg (final w) (map_put f g.1 _ _ _).symm

theorem map_total (f : G →* H) (Y : Fin m → G) : total (fun k => f (Y k)) = f (total Y) := by
  induction m with
  | zero => simp [total]
  | succ m ih => rw [total_succ, total_succ, map_mul, ih fun k => Y k.succ]

theorem total_mem {S : Subgroup G} {Y : Fin m → G} (h : ∀ k, Y k ∈ S) : total Y ∈ S := by
  induction m with
  | zero => simp [total]
  | succ m ih => rw [total_succ]; exact S.mul_mem (h 0) (ih fun k => h k.succ)

theorem acts_mem {S : Subgroup G} {Y : Fin (n + 1) → G} (h : ∀ k, Y k ∈ S) (w : Word n) : ∀ k, acts w Y k ∈ S := by
  induction w with
  | nil => exact h
  | cons g w ih =>
    intro k
    obtain ⟨i, _ | _⟩ := g <;> by_cases h2 : k = i.succ <;> by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ (i := _)).ne)
      | (subst h1; simp only [acts, act, put_castSucc]
         first | exact ih _ | exact S.mul_mem (S.mul_mem (ih _) (ih _)) (S.inv_mem (ih _)))
      | (subst h2; simp only [acts, act, put_succ]
         first | exact ih _ | exact S.mul_mem (S.mul_mem (S.inv_mem (ih _)) (ih _)) (ih _))
      | (simp only [acts, act, put_of_ne h1 h2]; exact ih k)

/-- **The number of components has the parity of the strands plus the crossings.** -/
theorem neg_one_pow_components {R : Type*} [CommRing R] (w : Word n) :
    (-1 : R) ^ components w = (-1) ^ (n + 1) * (-1) ^ w.length := by
  have h1 : (Equiv.Perm.sign (perm w) : ℤ) = (-1) ^ w.length := by
    induction w with
    | nil => simp [perm]
    | cons g w ih =>
      have hs : Equiv.Perm.sign (Equiv.swap g.1.castSucc g.1.succ) = -1 :=
        Equiv.Perm.sign_swap (Fin.castSucc_lt_succ (i := _)).ne
      have hp : perm (g :: w) = Equiv.swap g.1.castSucc g.1.succ * perm w := by simp [perm]
      rw [hp, Equiv.Perm.sign_mul, hs, Units.val_mul, ih, List.length_cons, pow_succ]
      simp
  have h2 : (Equiv.Perm.sign (perm w) : ℤ) * (-1) ^ components w = (-1) ^ (n + 1) := by
    have := Equiv.Perm.sign_mul_neg_one_pow_cycleCount (perm w)
    rwa [Fintype.card_fin] at this
  rw [h1] at h2
  have hsq : ((-1 : ℤ) ^ w.length) * (-1) ^ w.length = 1 := by rw [← mul_pow]; simp
  have h3 : (-1 : ℤ) ^ components w = (-1) ^ (n + 1) * (-1) ^ w.length := by
    linear_combination (-1 : ℤ) ^ w.length * h2 - (-1 : ℤ) ^ components w * hsq
  exact_mod_cast congrArg (Int.cast : ℤ → R) h3

end Words

section Ring

variable {S : Type*} [CommRing S]

theorem scaledAd_val (c : Sˣ) (g : SL2 S) :
    ((scaledAd c g : (Module.End S (Fin 3 → S))ˣ) : Module.End S (Fin 3 → S)) = (c : S) • Ad g := by
  refine LinearMap.ext fun v => ?_
  simp [scaledAd, Module.algebraMap_end_apply]

/-- `(c, g) ↦ c Ad g` as a homomorphism. -/
noncomputable def scaledAdHom : Sˣ × SL2 S →* (Module.End S (Fin 3 → S))ˣ where
  toFun p := scaledAd p.1 p.2
  map_one' := Units.ext (by rw [scaledAd_val]; simp)
  map_mul' p q := Units.ext (by
    rw [Units.val_mul, scaledAd_val, scaledAd_val, scaledAd_val, Prod.snd_mul, map_mul, smul_mul_smul_comm]; rfl)

theorem det_scaledAd (c : Sˣ) (g : SL2 S) :
    LinearMap.det ((scaledAd c g : (Module.End S (Fin 3 → S))ˣ) : Module.End S (Fin 3 → S)) = (c : S) ^ 3 := by
  rw [scaledAd_val, LinearMap.det_smul, det_Ad, mul_one]
  rcases subsingleton_or_nontrivial S with h | h
  · exact Subsingleton.elim _ _
  · simp

/-- The value `det (1 - c Ad g) = (1 - c) (1 - (tr g ^ 2 - 2) c + c ^ 2)`. -/
theorem det_one_sub_scaledAd (c : Sˣ) (g : SL2 S) :
    LinearMap.det (1 - ((scaledAd c g : (Module.End S (Fin 3 → S))ˣ) : Module.End S (Fin 3 → S))) =
      (1 - (c : S)) * (1 - ((g.a + g.d) ^ 2 - 2) * c + (c : S) ^ 2) := by
  have h : LinearMap.det (1 - (c : S) • Ad g) = (1 - (c : S) * (g.a * g.d - g.b * g.c)) *
      (1 - ((g.a + g.d) ^ 2 - 2 * (g.a * g.d - g.b * g.c)) * c + (g.a * g.d - g.b * g.c) ^ 2 * (c : S) ^ 2) := by
    rw [← famDet_single, famDet_three]
    simp [Ad_apply]; ring
  rw [scaledAd_val, h, g.det_eq]; ring

/-- The trace form of `sl₂` in the coordinates `![e, h, f]`. -/
def traceForm (S : Type*) [CommRing S] : (Fin 3 → S) →ₗ[S] (Fin 3 → S) →ₗ[S] S :=
  LinearMap.mk₂ S (fun x y => x 0 * y 2 + 2 * (x 1 * y 1) + x 2 * y 0) (fun x x' y => by simp; ring)
    (fun c x y => by simp; ring) (fun x y y' => by simp; ring) (fun c x y => by simp; ring)

theorem traceForm_apply (x y : Fin 3 → S) : traceForm S x y = x 0 * y 2 + 2 * (x 1 * y 1) + x 2 * y 0 := rfl

theorem traceForm_scaledAd (c : Sˣ) (g : SL2 S) (x y : Fin 3 → S) :
    traceForm S (scaledAd c⁻¹ g • x) (scaledAd c g • y) = traceForm S x y := by
  have e : ∀ (u : Sˣ) v, scaledAd u g • v = (u : S) • Ad g v := fun u v => LinearMap.congr_fun (scaledAd_val u g) v
  have h : traceForm S (Ad g x) (Ad g y) = (g.a * g.d - g.b * g.c) ^ 2 * traceForm S x y := by
    simp only [traceForm_apply, Ad_apply]
    simp; ring
  rw [e, e, map_smul, LinearMap.map_smul₂, h, g.det_eq, smul_smul, Units.mul_inv]
  simp

theorem traceForm_flip_surjective (h2 : IsUnit (2 : S)) : Function.Surjective (traceForm S).flip := fun l => by
  obtain ⟨u, hu⟩ := h2
  refine ⟨![l (Pi.single 2 1), (↑u⁻¹ : S) * l (Pi.single 1 1), l (Pi.single 0 1)], ?_⟩
  refine LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_
  have hi : (2 : S) * (↑u⁻¹ * l (Pi.single 1 1)) = l (Pi.single 1 1) := by
    rw [← mul_assoc, ← hu, Units.mul_inv, one_mul]
  fin_cases i <;> simp [traceForm_apply, hi]

end Ring

section RationalFunctions

variable {k : Type*} [CommRing k] [IsDomain k]

theorem one_sub_ne_zero {j : ℕ} (hj : 0 < j) (s : k) :
    (1 - (RatFunc.X : RatFunc k) ^ j) * (1 - algebraMap k (RatFunc k) s * RatFunc.X ^ j + (RatFunc.X ^ j) ^ 2) ≠ 0 := by
  let p : Polynomial k :=
    (1 - Polynomial.X ^ j) * (1 - Polynomial.C s * Polynomial.X ^ j + (Polynomial.X ^ j) ^ 2)
  have hp : p ≠ 0 := fun h => by
    have := congrArg (Polynomial.eval 0) h
    simp [p, hj.ne'] at this
  have := (map_ne_zero_iff (algebraMap (Polynomial k) (RatFunc k)) (RatFunc.algebraMap_injective k)).2 hp
  simpa [p, RatFunc.algebraMap_X, RatFunc.algebraMap_C, RatFunc.algebraMap_eq_C] using this

theorem det_twistedBurau_scaled {S : Type*} [CommRing S] [Nontrivial S] {n : ℕ} (t : Sˣ) (w : Word n)
    {X : Fin (n + 1) → (Module.End S (Fin 3 → S))ˣ}
    (hX : ∀ i, ∃ j : ℤ, LinearMap.det (X i : Module.End S (Fin 3 → S)) = ((t ^ j : Sˣ) : S)) :
    ∃ j : ℤ, LinearMap.det (twistedBurau w X) = (-1) ^ w.length * ((t ^ j : Sˣ) : S) := by
  have hf : Module.finrank S (Fin 3 → S) = 3 := by simp
  have hmem : ∀ v : Word n, ∀ i, ∃ j : ℤ,
      LinearMap.det ((acts v X i : (Module.End S (Fin 3 → S))ˣ) : Module.End S (Fin 3 → S)) = ((t ^ j : Sˣ) : S) := by
    intro v i
    let χ : (Module.End S (Fin 3 → S))ˣ →* Sˣ := Units.map (LinearMap.det : Module.End S (Fin 3 → S) →* S)
    have h := acts_mem (S := (Subgroup.zpowers t).comap χ) (Y := X) (fun i => by
      obtain ⟨j, hj⟩ := hX i
      exact ⟨j, Units.ext hj.symm⟩) v i
    obtain ⟨j, hj⟩ := h
    exact ⟨j, (congrArg Units.val hj).symm⟩
  induction w with
  | nil => exact ⟨0, by simp [twistedBurau]⟩
  | cons g w ih =>
    obtain ⟨j, hj⟩ := ih
    obtain ⟨i, _ | _⟩ := g
    · obtain ⟨l, hl⟩ := hmem w i.succ
      have h := det_stepLin_false i (acts w X)
      rw [hf, hl] at h
      have hu : ((t ^ l : Sˣ) : S) * ((t ^ (-l) : Sˣ) : S) = 1 := by rw [← Units.val_mul, ← zpow_add]; simp
      refine ⟨-l + j, ?_⟩
      rw [twistedBurau, LinearMap.det_comp, hj, List.length_cons, zpow_add, Units.val_mul, pow_succ]
      have hD : LinearMap.det (stepLin (i, false) (acts w X)) = -((t ^ (-l) : Sˣ) : S) := by
        linear_combination (-((t ^ (-l) : Sˣ) : S)) * h - LinearMap.det (stepLin (i, false) (acts w X)) * hu
      rw [hD]; ring
    · obtain ⟨l, hl⟩ := hmem w i.castSucc
      refine ⟨l + j, ?_⟩
      rw [twistedBurau, LinearMap.det_comp, hj, det_stepLin_true, hf, hl, List.length_cons, zpow_add, Units.val_mul,
        pow_succ]
      ring

/-- The last step: cancel the closing loop `s` in the duality identity. -/
private theorem final_step {F : Type*} [CommRing F] [IsDomain F] {N N' d d' s s' u T : F} {n c : ℕ}
    (hs : s ≠ 0) (h1 : N' * s' * d * ((-1) ^ c * u) = (-1) ^ (n * 3) * (N * s) * d')
    (h2 : s' * T = (-1) ^ 3 * s) : N' * d * u = (-1) ^ (n + 1) * (-1) ^ c * T * N * d' := by
  have hc : ((-1 : F) ^ c) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul]; simp
  have hn : (-1 : F) ^ (n * 3) = (-1) ^ n := by rw [mul_comm, pow_mul]; norm_num
  rw [hn] at h1
  rw [pow_succ]
  generalize (-1 : F) ^ c = e at *
  generalize (-1 : F) ^ n = r at *
  refine mul_right_cancel₀ hs ?_
  linear_combination (-e * T) * h1 + (e ^ 2 * N' * d * u) * h2 + (-(N' * d * u * s)) * hc

/-- The endomorphisms of `sl₂` over the rational functions. -/
private abbrev EndRat (k : Type*) [CommRing k] [IsDomain k] := Module.End (RatFunc k) (Fin 3 → RatFunc k)

/-- **The duality of the adjoint torsion of a link, with sign** (Dubois–Yamaguchi, Theorem 14 with equation (32)):
`τ(t⁻¹) = (-1) ^ b t ^ m τ(t)` for a link with `b` components. For a knot the sign is `-1`, equation (33).

Cited result: arxiv-0906.1500v4#theorem:14 (part; missing: the three-manifolds that are not exteriors of links in the
three-sphere) -/
theorem twistedTorsionDuality (k : Type*) [CommRing k] [IsDomain k] : TwistedTorsionDuality k := by
  intro h2 n w ρ e hρ he hpos
  set t : (RatFunc k)ˣ := tUnit k with ht
  have ht0 : (t : RatFunc k) ≠ 0 := t.ne_zero
  have htX : (t : RatFunc k) = RatFunc.X := rfl
  let g : Fin (n + 1) → SL2 (RatFunc k) := fun i => SL2.map (algebraMap k (RatFunc k)) (ρ i)
  let X : (Fin (n + 1) → ℤ) → Fin (n + 1) → (EndRat k)ˣ := adjointTuple ρ
  have hg : acts w g = g := by rw [show g = fun i => SL2.map (algebraMap k (RatFunc k)) (ρ i) from rfl, map_acts, hρ]
  have hfix : ∀ e : Fin (n + 1) → ℤ, final w e = e → acts w (X e) = X e := fun e he => by
    have h1 : acts w (fun i => t ^ e i) = fun i => t ^ e i := funext fun i =>
      colour_acts (MonoidHom.id (RatFunc k)ˣ) w (fun i => t ^ e i) (fun i => t ^ e i)
        (fun i => by rw [map_final (fun j : ℤ => t ^ j) w e, he]; rfl) i
    have h3 : acts w (fun i => (t ^ e i, g i)) = fun i => (t ^ e i, g i) := funext fun i => Prod.ext
      ((congrFun (map_acts (MonoidHom.fst (RatFunc k)ˣ (SL2 (RatFunc k))) w fun i => (t ^ e i, g i)) i).symm.trans
        (congrFun h1 i))
      ((congrFun (map_acts (MonoidHom.snd (RatFunc k)ˣ (SL2 (RatFunc k))) w fun i => (t ^ e i, g i)) i).symm.trans
        (congrFun hg i))
    have h4 := map_acts scaledAdHom w fun i => (t ^ e i, g i)
    rw [h3] at h4
    exact h4
  have he' : final w (-e) = -e := by
    have := map_final (fun j : ℤ => -j) w e
    rw [he] at this; exact this
  have hdual : IsDualTuple (traceForm (RatFunc k)) (X e) (X (-e)) := fun i a b => by
    have := traceForm_scaledAd (t ^ e i) (g i) a b
    rwa [← zpow_neg] at this
  have hne : ∀ (j : ℤ) (s : SL2 k), 0 < j →
      LinearMap.det (1 - ((scaledAd (t ^ j) (SL2.map (algebraMap k (RatFunc k)) s) : (EndRat k)ˣ) :
        EndRat k)) ≠ 0 := fun j s hj => by
    obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hj.le
    have h := one_sub_ne_zero (k := k) (j := m) (by omega) ((s.a + s.d) ^ 2 - 2)
    rw [det_one_sub_scaledAd]
    simpa [SL2.map, htX, RatFunc.algebraMap_eq_C, map_ofNat] using h
  have htot : total (X e) = scaledAd (t ^ ∑ i, e i) (SL2.map (algebraMap k (RatFunc k)) (total ρ)) := by
    have h1 := map_total scaledAdHom fun i => (t ^ e i, g i)
    have h3 : total (fun i => (t ^ e i, g i)) = (t ^ ∑ i, e i, SL2.map (algebraMap k (RatFunc k)) (total ρ)) := by
      refine Prod.ext ?_ ?_
      · refine (map_total (MonoidHom.fst (RatFunc k)ˣ (SL2 (RatFunc k))) fun i => (t ^ e i, g i)).symm.trans ?_
        show total (fun i => t ^ e i) = t ^ ∑ i, e i
        rw [total, List.prod_ofFn]; exact (map_sum (zpowersHom (RatFunc k)ˣ t).toAdditive _ _).symm
      · refine (map_total (MonoidHom.snd (RatFunc k)ˣ (SL2 (RatFunc k))) fun i => (t ^ e i, g i)).symm.trans ?_
        exact map_total (SL2.map (algebraMap k (RatFunc k))) ρ
    rw [h3] at h1
    exact h1
  have hB := traceForm_flip_surjective (S := RatFunc k) (isUnit_iff_ne_zero.2 (by
    have h := RatFunc.algebraMap_ne_zero (K := k) (Polynomial.C_ne_zero.2 h2)
    rwa [show Polynomial.C (2 : k) = 2 from map_ofNat _ 2, map_ofNat] at h))
  have hs0 : LinearMap.det (1 - ((total (X e) : (EndRat k)ˣ) : EndRat k)) ≠ 0 := by
    rw [htot]; exact hne _ _ (Finset.sum_pos (fun i _ => hpos i) Finset.univ_nonempty)
  have hD0 : LinearMap.det (1 - (X e 0 : EndRat k)) ≠ 0 := hne _ _ (hpos 0)
  have hf : Module.finrank (RatFunc k) (Fin 3 → RatFunc k) = 3 := by simp
  have key := reducedDet_dual hB hdual (hfix e he) (hfix (-e) he') fun i => isUnit_iff_ne_zero.2 (hne _ _ (hpos i))
  have hD0' : LinearMap.det (1 - (X (-e) 0 : EndRat k)) ≠ 0 := fun h => by
    have h1 := det_one_sub_dual hB (hdual 0)
    rw [h, zero_mul] at h1
    exact mul_ne_zero (pow_ne_zero _ (by simp)) hD0 h1.symm
  have htotdual : ∀ a b, traceForm (RatFunc k) (total (X (-e)) • a) (total (X e) • b) = traceForm (RatFunc k) a b := by
    have : ∀ (m : ℕ) (Y Y' : Fin m → (EndRat k)ˣ), IsDualTuple (traceForm (RatFunc k)) Y Y' →
        ∀ a b, traceForm (RatFunc k) (total Y' • a) (total Y • b) = traceForm (RatFunc k) a b := by
      intro m
      induction m with
      | zero => intro Y Y' _ a b; simp [total]
      | succ m ih =>
        intro Y Y' h a b
        rw [total_succ, total_succ, mul_smul, mul_smul, h 0, ih _ _ fun i => h i.succ]
    exact this _ _ _ hdual
  have hs' := det_one_sub_dual hB htotdual
  obtain ⟨j, hj⟩ := det_twistedBurau_scaled t w (X := X e) fun i => ⟨e i * 3, by
    rw [show X e i = scaledAd (t ^ e i) (g i) from rfl, det_scaledAd, zpow_mul]; push_cast; rfl⟩
  have hT : LinearMap.det ((total (X e) : (EndRat k)ˣ) : EndRat k) = (((t ^ ((∑ i, e i) * 3) : (RatFunc k)ˣ)) :
      RatFunc k) := by
    rw [htot, det_scaledAd, zpow_mul]; push_cast; rfl
  refine ⟨(∑ i, e i) * 3 - j, ?_⟩
  rw [hj, hf] at key
  rw [hT, hf] at hs'
  have h := final_step hs0 key hs'
  have hu : ((t ^ j : (RatFunc k)ˣ) : RatFunc k) * ((t ^ (-j) : (RatFunc k)ˣ) : RatFunc k) = 1 := by
    rw [← Units.val_mul, ← zpow_add]; simp
  have hX : (RatFunc.X : RatFunc k) ^ ((∑ i, e i) * 3 - j) =
      ((t ^ ((∑ i, e i) * 3) : (RatFunc k)ˣ) : RatFunc k) * ((t ^ (-j) : (RatFunc k)ˣ) : RatFunc k) := by
    rw [← Units.val_mul, ← zpow_add, ← sub_eq_add_neg, Units.val_zpow_eq_zpow_val]; rfl
  rw [neg_one_pow_components, hX]
  show reducedDet w (X (-e)) / LinearMap.det (1 - (X (-e) 0 : EndRat k)) =
    _ * (reducedDet w (X e) / LinearMap.det (1 - (X e 0 : EndRat k)))
  have hd := mul_inv_cancel₀ hD0
  rw [div_eq_iff hD0', div_eq_mul_inv]
  linear_combination ((LinearMap.det (1 - (X e 0 : EndRat k)))⁻¹ * ((t ^ (-j) : (RatFunc k)ˣ) : RatFunc k)) * h -
    reducedDet w (X (-e)) * hd - reducedDet w (X (-e)) * LinearMap.det (1 - (X e 0 : EndRat k)) *
      (LinearMap.det (1 - (X e 0 : EndRat k)))⁻¹ * hu

/-- **Equation (33)**: for a knot the sign is `-1`. -/
theorem adjointTorsion_neg_knot (h2 : (2 : k) ≠ 0) {n : ℕ} {w : Word n} (hw : components w = 1)
    {ρ : Fin (n + 1) → SL2 k} (hρ : acts w ρ = ρ) :
    ∃ m : ℤ, adjointTorsion w ρ (-1) = -(RatFunc.X ^ m * adjointTorsion w ρ 1) := by
  have h1 : final w (1 : Fin (n + 1) → ℤ) = 1 := map_final (fun _ : ℤ => (1 : ℤ)) w 1
  obtain ⟨m, hm⟩ := twistedTorsionDuality k h2 n w ρ 1 hρ h1 fun _ => one_pos
  exact ⟨m, by rw [hm, hw]; ring⟩

end RationalFunctions

end TwistedTorsion
