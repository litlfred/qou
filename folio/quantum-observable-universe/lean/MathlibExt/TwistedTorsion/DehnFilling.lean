import MathlibExt.TwistedTorsion.RingDuality

/-!
# The torsion of a Dehn surgery on a closed braid, and its duality with sign

A compact orientable three-manifold whose boundary consists of tori is the result of a Dehn surgery: take the exterior
of a link in the three-sphere and glue a solid torus to some of the boundary tori (Lickorish, Wallace). By Alexander's
theorem the link is a closed braid. This file has the duality of the torsion polynomial for these manifolds, stated for
the surgery description.

**The group.** Let `x₀, …, xₙ` be the meridians of the strands, so `acts w x = x`. The strand `k` continues in the strand
`(perm w)⁻¹ k`, and `x k = h_k x_{(perm w)⁻¹ k} h_k⁻¹`, where `h_k` is the product of the strands that `k` passes under
(`acts_eq_under`). The product of the `h_k` along the component is the longitude `λ_k` with the blackboard framing. It
commutes with the meridian `x k` (`longitude_comm`).

**The surgery.** A `Filling` selects some components, and for each of them a slope `μ ^ p λ ^ q` that becomes trivial.
With `p s - q r = 1`, the core of the solid torus is `μ ^ r λ ^ s`.

The surgery theorem gives integral slopes, `q = 1`, and then the core is `μ⁻¹`. A homomorphism `φ` to the integers that is
not trivial is not trivial on some meridian. If it is trivial on the meridian of a filled component, slide a component on
which it is not trivial over this one. The manifold stays the same, and the new meridian has a nonzero value. So the
condition of `surgeryTorsion_inv` that `φ` is not trivial on the cores holds for a suitable description. This paragraph is
an explanation, not a part of the formal proof.

**The torsion.** The solid torus has one cell of dimension two and one of dimension three outside its boundary torus. The
boundary map between them is `1 - c`, for the core `c`. So the torsion of the surgery is

  `det (1 - B)₀₀ / (det (1 - X₀) ∏ⱼ det (1 - cⱼ))`.

The file `SurgeryComplex` has the chain complex and proves that this quotient is its torsion.

**The sign.** Each `det (1 - cⱼ)` changes by the sign `(-1) ^ d` under duality, where `d` is the rank of the module. A
component of the link gives the same sign. So the filled components cancel, and `((-1) ^ d) ^ b` is left, where `b` is
the number of boundary tori.

* `surgery_duality`: the duality over a commutative ring, for dual representations of the group.
* `surgery_duality_adjoint`: the case of `c Ad ρ`, for `ρ` in `SL₂` over a commutative ring in which `2` is not a zero
  divisor.
* `surgeryTorsion_inv`: the statement of Dubois and Yamaguchi, `τ(t⁻¹) = (-1) ^ b t ^ m τ(t)`.
* `sphereCircle_duality`: the example of the product of the two-sphere and the circle.

-- Ref: [dubois-yamaguchi2012] J. Dubois, Y. Yamaguchi, arXiv:0906.1500, Theorem 14 and
equations (32), (33).
-- Ref: [milnor1962-duality-torsion] J. Milnor, Ann. of Math. 76 (1962), 137–147.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid OneLoopTorsion

section Longitude

variable {G : Type*} [Group G] {n : ℕ}

/-- The product of the strands that each strand passes under, with signs. -/
def under : Word n → (Fin (n + 1) → G) → Fin (n + 1) → G
  | [], _ => fun _ => 1
  | (i, true) :: w, x => put i (acts w x i.castSucc * under w x i.succ) (under w x i.castSucc) (under w x)
  | (i, false) :: w, x => put i (under w x i.succ) ((acts w x i.succ)⁻¹ * under w x i.castSucc) (under w x)

/-- **Artin's action by conjugation**: the meridian of a strand after the word is a conjugate of a meridian before. -/
theorem acts_eq_under (w : Word n) (x : Fin (n + 1) → G) (k : Fin (n + 1)) :
    acts w x k = under w x k * x ((perm w)⁻¹ k) * (under w x k)⁻¹ := by
  induction w generalizing k with
  | nil => simp [acts, under, perm]
  | cons g w ih =>
    have hp : ∀ k, (perm (g :: w))⁻¹ k = (perm w)⁻¹ (Equiv.swap g.1.castSucc g.1.succ k) := fun k => by
      have : perm (g :: w) = Equiv.swap g.1.castSucc g.1.succ * perm w := by simp [perm]
      rw [this, mul_inv_rev, Equiv.Perm.mul_apply, Equiv.swap_inv]
    rw [hp]
    obtain ⟨i, _ | _⟩ := g <;> by_cases h2 : k = i.succ <;> by_cases h1 : k = i.castSucc
    all_goals first
      | (exact absurd (h1.symm.trans h2) (Fin.castSucc_lt_succ _).ne)
      | (subst h1; simp only [acts, act, under, put_castSucc, Equiv.swap_apply_left]
         first | exact ih _ | (rw [ih i.succ]; group))
      | (subst h2; simp only [acts, act, under, put_succ, Equiv.swap_apply_right]
         first | exact ih _ | (conv_lhs => rw [ih i.castSucc]
                               group))
      | (rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
         simp only [acts, act, under, put_of_ne h1 h2]; exact ih k)

/-- The product of `h` along `m` steps of the permutation `π`, from `k`. -/
def along (π : Equiv.Perm (Fin (n + 1))) (h : Fin (n + 1) → G) : ℕ → Fin (n + 1) → G
  | 0, _ => 1
  | m + 1, k => h k * along π h m (π k)

theorem along_conj {π : Equiv.Perm (Fin (n + 1))} {h x : Fin (n + 1) → G} (H : ∀ k, x k = h k * x (π k) * (h k)⁻¹)
    (m : ℕ) (k : Fin (n + 1)) : x k = along π h m k * x (π^[m] k) * (along π h m k)⁻¹ := by
  induction m generalizing k with
  | zero => simp [along]
  | succ m ih =>
    rw [along, Function.iterate_succ_apply, H k]
    conv_lhs => rw [ih (π k)]
    group

/-- **The longitude** of the component of the strand `k`, with the blackboard framing. -/
noncomputable def longitude (w : Word n) (x : Fin (n + 1) → G) (k : Fin (n + 1)) : G :=
  along (perm w)⁻¹ (under w x) (Function.minimalPeriod (⇑(perm w)⁻¹) k) k

/-- **The longitude commutes with the meridian.** -/
theorem longitude_comm {w : Word n} {x : Fin (n + 1) → G} (hx : acts w x = x) (k : Fin (n + 1)) :
    x k * longitude w x k = longitude w x k * x k := by
  have h := along_conj (fun k => (congrFun hx k).symm.trans (acts_eq_under w x k))
    (Function.minimalPeriod (⇑(perm w)⁻¹) k) k
  rw [Function.iterate_minimalPeriod] at h
  exact eq_mul_inv_iff_mul_eq.1 h

variable (w : Word n) (x : Fin (n + 1) → G)

/-- **A Dehn surgery** on some components of the closed braid: in the group `G` the slopes `μ ^ p λ ^ q` are trivial. -/
structure Filling (J : Type*) where
  /-- A strand of each filled component. -/
  strand : J → Fin (n + 1)
  /-- The components are different. -/
  strand_inj : ∀ i j, (perm w).SameCycle (strand i) (strand j) → i = j
  /-- The slope is `μ ^ p λ ^ q`. -/
  p : J → ℤ
  /-- The slope is `μ ^ p λ ^ q`. -/
  q : J → ℤ
  /-- The core is `μ ^ r λ ^ s`. -/
  r : J → ℤ
  /-- The core is `μ ^ r λ ^ s`. -/
  s : J → ℤ
  /-- The slope and the core are a basis of the group of the torus. -/
  det_eq : ∀ j, p j * s j - q j * r j = 1
  /-- The slope is trivial in the group. -/
  slope_eq : ∀ j, x (strand j) ^ p j * longitude w x (strand j) ^ q j = 1

variable {w x} {J : Type*} (F : Filling w x J)

/-- The core of the solid torus. -/
noncomputable def Filling.core (j : J) : G := x (F.strand j) ^ F.r j * longitude w x (F.strand j) ^ F.s j

/-- **The number of boundary tori** of the surgery: the components of the closed braid that are not filled. -/
noncomputable def Filling.boundaryTori : ℕ :=
  Nat.card {c : Quotient (Equiv.Perm.SameCycle.setoid (perm w)) // ∀ j, c ≠ Quotient.mk _ (F.strand j)}

/-- The filled components and the boundary tori are all the components. -/
theorem Filling.boundaryTori_add [Fintype J] : F.boundaryTori + Fintype.card J = components w := by
  let Q := Quotient (Equiv.Perm.SameCycle.setoid (perm w))
  let m : J → Q := fun j => Quotient.mk _ (F.strand j)
  have hm : Function.Injective m := fun i j h => F.strand_inj i j (Quotient.exact h)
  have h1 : (Set.range m).ncard = Fintype.card J := by
    rw [← Set.image_univ, Set.ncard_image_of_injective _ hm, Set.ncard_univ, Nat.card_eq_fintype_card]
  have h2 : (Set.range m)ᶜ.ncard = F.boundaryTori :=
    Nat.card_congr (Equiv.subtypeEquivRight fun c => by simp [m, eq_comm])
  rw [← h1, ← h2, add_comm]
  exact Set.ncard_add_ncard_compl _

end Longitude

section Duality

variable {R A G : Type*} [CommRing R] [AddCommGroup A] [Module R A] [Module.Free R A] [Module.Finite R A] [Group G]
  {n : ℕ}

/-- The determinant of the twisted Burau map is, up to sign, the determinant of an element of the group. -/
theorem exists_det_twistedBurau (r : G →* (Module.End R A)ˣ) (w : Word n) (x : Fin (n + 1) → G) :
    ∃ g : G, LinearMap.det (twistedBurau w fun k => r (x k)) =
      ((-1) ^ Module.finrank R A) ^ w.length * LinearMap.det (r g : Module.End R A) := by
  induction w with
  | nil => exact ⟨1, by simp [twistedBurau]⟩
  | cons g w ih =>
    obtain ⟨a, ha⟩ := ih
    obtain ⟨i, _ | _⟩ := g
    · refine ⟨(acts w x i.succ)⁻¹ * a, ?_⟩
      have h := det_stepLin_false i (acts w fun k => r (x k))
      rw [map_acts r w x] at h
      have hu : LinearMap.det (r (acts w x i.succ) : Module.End R A) *
          LinearMap.det (r (acts w x i.succ)⁻¹ : Module.End R A) = 1 := by
        rw [← map_mul, ← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one, map_one]
      have he : ((-1 : R) ^ Module.finrank R A) * (-1) ^ Module.finrank R A = 1 := by rw [← mul_pow]; simp
      rw [twistedBurau, LinearMap.det_comp, ha, List.length_cons, map_mul, Units.val_mul, map_mul, map_acts r w x]
      generalize LinearMap.det (stepLin (i, false) fun k => r (acts w x k)) = D at *
      generalize LinearMap.det (r (acts w x i.succ) : Module.End R A) = u at *
      generalize LinearMap.det (r (acts w x i.succ)⁻¹ : Module.End R A) = v at *
      generalize (-1 : R) ^ Module.finrank R A = e at *
      have hD : D = e * v := by linear_combination e * v * h - D * hu - u * v * D * he
      rw [hD]; ring
    · refine ⟨acts w x i.castSucc * a, ?_⟩
      rw [twistedBurau, LinearMap.det_comp, ha, det_stepLin_true, List.length_cons, map_mul, Units.val_mul, map_mul,
        map_acts r w x]
      ring

/-- **Duality with sign for the exterior of a closed braid**, over a commutative ring. -/
theorem closedBraid_duality {B : A →ₗ[R] A →ₗ[R] R} (hB : Function.Surjective B.flip) {w : Word n}
    {x : Fin (n + 1) → G} (hx : acts w x = x) (r r' : G →* (Module.End R A)ˣ)
    (h : ∀ g a b, B (r' g • a) (r g • b) = B a b) :
    ∃ g : G, reducedDet w (fun k => r' (x k)) * LinearMap.det (1 - (r (x 0) : Module.End R A)) *
        LinearMap.det (r g : Module.End R A) =
      ((-1) ^ Module.finrank R A) ^ components w *
        (reducedDet w (fun k => r (x k)) * LinearMap.det (1 - (r' (x 0) : Module.End R A))) := by
  have key := dualityIdentity hB (w := w) (X := fun k => r (x k)) (X' := fun k => r' (x k)) (fun k => h (x k))
    (by rw [map_acts r w x, hx]) (by rw [map_acts r' w x, hx])
  obtain ⟨a, ha⟩ := exists_det_twistedBurau r w x
  refine ⟨(total x)⁻¹ * a, ?_⟩
  rw [DualityIdentity, ha, map_total r x] at key
  have hu : LinearMap.det (r (total x)⁻¹ : Module.End R A) * LinearMap.det (r (total x) : Module.End R A) = 1 := by
    rw [← map_mul, ← Units.val_mul, ← map_mul, inv_mul_cancel, map_one, Units.val_one, map_one]
  have hs : ((-1 : R) ^ Module.finrank R A) ^ components w =
      ((-1) ^ Module.finrank R A) ^ (n + 1) * ((-1) ^ Module.finrank R A) ^ w.length := by
    rw [← pow_mul, mul_comm, pow_mul, neg_one_pow_components, mul_pow, ← pow_mul, ← pow_mul, ← pow_mul, ← pow_mul,
      mul_comm (n + 1), mul_comm w.length]
  have he : ((-1 : R) ^ Module.finrank R A) * (-1) ^ Module.finrank R A = 1 := by rw [← mul_pow]; simp
  have hl : (((-1 : R) ^ Module.finrank R A) ^ w.length) * ((-1) ^ Module.finrank R A) ^ w.length = 1 := by
    rw [← mul_pow, he, one_pow]
  rw [mul_comm n, pow_mul] at key
  rw [hs, map_mul, Units.val_mul, map_mul, pow_succ]
  generalize reducedDet w (fun k => r' (x k)) = N' at *
  generalize reducedDet w (fun k => r (x k)) = N at *
  generalize LinearMap.det (r (total x) : Module.End R A) = T at *
  generalize LinearMap.det (r (total x)⁻¹ : Module.End R A) = V at *
  generalize LinearMap.det (r a : Module.End R A) = a' at *
  generalize LinearMap.det (1 - (r (x 0) : Module.End R A)) = d at *
  generalize LinearMap.det (1 - (r' (x 0) : Module.End R A)) = d' at *
  generalize ((-1 : R) ^ Module.finrank R A) ^ w.length = l at *
  generalize ((-1 : R) ^ Module.finrank R A) ^ n = m at *
  generalize (-1 : R) ^ Module.finrank R A = e at *
  linear_combination (e * l * V) * key - (N' * d * V * a' * l ^ 2) * he - (N' * d * V * a') * hl +
    (m * e * l * N * d') * hu

variable {J : Type*} [Fintype J]

/-- **Duality with sign for a Dehn surgery on a closed braid**, over a commutative ring. The representations `r` and
`r'` are dual for a perfect form. The numbers `det (1 - cⱼ)` for the cores and `det (1 - X₀)` may be zero divisors. -/
theorem surgery_duality {B : A →ₗ[R] A →ₗ[R] R} (hB : Function.Surjective B.flip) {w : Word n}
    {x : Fin (n + 1) → G} (hx : acts w x = x) (F : Filling w x J) (r r' : G →* (Module.End R A)ˣ)
    (h : ∀ g a b, B (r' g • a) (r g • b) = B a b) :
    ∃ g : G, reducedDet w (fun k => r' (x k)) * (LinearMap.det (1 - (r (x 0) : Module.End R A)) *
        ∏ j, LinearMap.det (1 - (r (F.core j) : Module.End R A))) * LinearMap.det (r g : Module.End R A) =
      ((-1) ^ Module.finrank R A) ^ F.boundaryTori *
        (reducedDet w (fun k => r (x k)) * (LinearMap.det (1 - (r' (x 0) : Module.End R A)) *
          ∏ j, LinearMap.det (1 - (r' (F.core j) : Module.End R A)))) := by
  obtain ⟨a, ha⟩ := closedBraid_duality hB hx r r' h
  let c : G := (Finset.univ.toList.map F.core).prod
  have hc : LinearMap.det (r c : Module.End R A) = ∏ j, LinearMap.det (r (F.core j) : Module.End R A) := by
    have := map_list_prod (((LinearMap.det : Module.End R A →* R).comp (Units.coeHom _)).comp r)
      (Finset.univ.toList.map F.core)
    rw [List.map_map, Finset.prod_map_toList] at this
    exact this
  have hcu : LinearMap.det (r c⁻¹ : Module.End R A) * LinearMap.det (r c : Module.End R A) = 1 := by
    rw [← map_mul, ← Units.val_mul, ← map_mul, inv_mul_cancel, map_one, Units.val_one, map_one]
  have hP : (∏ j, LinearMap.det (1 - (r' (F.core j) : Module.End R A))) * LinearMap.det (r c : Module.End R A) =
      ((-1) ^ Module.finrank R A) ^ Fintype.card J * ∏ j, LinearMap.det (1 - (r (F.core j) : Module.End R A)) := by
    rw [hc, ← Finset.prod_mul_distrib, Finset.prod_congr rfl fun j _ => det_one_sub_dual hB (h (F.core j)),
      Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ]
  have he : (((-1 : R) ^ Module.finrank R A) ^ Fintype.card J) * ((-1) ^ Module.finrank R A) ^ Fintype.card J = 1 := by
    rw [← mul_pow, ← mul_pow]; simp
  refine ⟨a * c⁻¹, ?_⟩
  rw [← F.boundaryTori_add, pow_add] at ha
  rw [map_mul, Units.val_mul, map_mul]
  generalize reducedDet w (fun k => r' (x k)) = N' at *
  generalize reducedDet w (fun k => r (x k)) = N at *
  generalize LinearMap.det (r c : Module.End R A) = T at *
  generalize LinearMap.det (r c⁻¹ : Module.End R A) = V at *
  generalize LinearMap.det (r a : Module.End R A) = a' at *
  generalize LinearMap.det (1 - (r (x 0) : Module.End R A)) = d at *
  generalize LinearMap.det (1 - (r' (x 0) : Module.End R A)) = d' at *
  generalize (∏ j, LinearMap.det (1 - (r (F.core j) : Module.End R A))) = P at *
  generalize (∏ j, LinearMap.det (1 - (r' (F.core j) : Module.End R A))) = P' at *
  generalize ((-1 : R) ^ Module.finrank R A) ^ Fintype.card J = l at *
  generalize ((-1 : R) ^ Module.finrank R A) ^ F.boundaryTori = m at *
  linear_combination (P * V) * ha - (m * N * d' * V) * hP + (m * N * d' * P') * hcu

end Duality

section Adjoint

variable {S G : Type*} [CommRing S] [Group G] {n : ℕ} {J : Type*} [Fintype J]

/-- The representation `g ↦ χ(g) Ad ρ(g)` on `sl₂`. -/
noncomputable def adjointRep (χ : G →* Sˣ) (ρ : G →* SL2 S) : G →* (Module.End S (Fin 3 → S))ˣ :=
  scaledAdHom.comp (χ.prod ρ)

theorem adjointRep_apply (χ : G →* Sˣ) (ρ : G →* SL2 S) (g : G) : adjointRep χ ρ g = scaledAd (χ g) (ρ g) := rfl

/-- The numerator `det (1 - B)₀₀` for the coefficients `χ Ad ρ`. -/
noncomputable def surgeryNumerator (w : Word n) (x : Fin (n + 1) → G) (χ : G →* Sˣ) (ρ : G →* SL2 S) : S :=
  reducedDet w fun k => adjointRep χ ρ (x k)

/-- The denominator `det (1 - X₀) ∏ⱼ det (1 - cⱼ)` for the coefficients `χ Ad ρ`. -/
noncomputable def surgeryDenominator {w : Word n} {x : Fin (n + 1) → G} (F : Filling w x J) (χ : G →* Sˣ)
    (ρ : G →* SL2 S) : S :=
  LinearMap.det (1 - (adjointRep χ ρ (x 0) : Module.End S (Fin 3 → S))) *
    ∏ j, LinearMap.det (1 - (adjointRep χ ρ (F.core j) : Module.End S (Fin 3 → S)))

private theorem surgery_duality_adjoint_unit (h2 : IsUnit (2 : S)) {w : Word n} {x : Fin (n + 1) → G}
    (hx : acts w x = x) (F : Filling w x J) (χ : G →* Sˣ) (ρ : G →* SL2 S) :
    ∃ g : G, surgeryNumerator w x χ⁻¹ ρ * surgeryDenominator F χ ρ * (χ g : S) ^ 3 =
      (-1) ^ F.boundaryTori * (surgeryNumerator w x χ ρ * surgeryDenominator F χ⁻¹ ρ) := by
  rcases subsingleton_or_nontrivial S with hS | hS
  · exact ⟨1, Subsingleton.elim _ _⟩
  obtain ⟨g, hg⟩ := surgery_duality (traceForm_flip_surjective h2) hx F (adjointRep χ ρ) (adjointRep χ⁻¹ ρ)
    fun g a b => traceForm_scaledAd (χ g) (ρ g) a b
  refine ⟨g, ?_⟩
  rw [adjointRep_apply χ ρ g, det_scaledAd, show Module.finrank S (Fin 3 → S) = 3 by simp,
    show (-1 : S) ^ 3 = -1 by norm_num] at hg
  exact hg

/-- The map of coordinates along a homomorphism. -/
private def coords {S' : Type*} [CommRing S'] (f : S →+* S') : (Fin 3 → S) →ₛₗ[f] Fin 3 → S' where
  toFun v i := f (v i)
  map_add' _ _ := funext fun _ => map_add f _ _
  map_smul' _ _ := funext fun _ => map_mul f _ _

private theorem scaledAd_smul (c : Sˣ) (g : SL2 S) (v : Fin 3 → S) : scaledAd c g • v = (c : S) • Ad g v :=
  LinearMap.congr_fun (scaledAd_val c g) v

private theorem coords_along {S' : Type*} [CommRing S'] (f : S →+* S') (c : Sˣ) (g : SL2 S) :
    Along (coords f) (scaledAd c g) (scaledAd (Units.map (f : S →* S') c) (SL2.map f g)) := fun v => by
  rw [scaledAd_smul, scaledAd_smul]
  refine funext fun i => ?_
  show f (((c : S) • Ad g v) i) = ((f c) • Ad (SL2.map f g) fun i => f (v i)) i
  have h2 : f 2 = 2 := map_ofNat f 2
  fin_cases i <;> simp [Ad_apply, SL2.map, h2]

/-- **Duality with sign for the adjoint torsion of a Dehn surgery**, over a commutative ring in which `2` is not a zero
divisor. The coefficients are `χ Ad ρ`, for a homomorphism `χ` to the units and a representation `ρ` in `SL₂`. -/
theorem surgery_duality_adjoint (h2 : (2 : S) ∈ nonZeroDivisors S) {w : Word n} {x : Fin (n + 1) → G}
    (hx : acts w x = x) (F : Filling w x J) (χ : G →* Sˣ) (ρ : G →* SL2 S) :
    ∃ g : G, surgeryNumerator w x χ⁻¹ ρ * surgeryDenominator F χ ρ * (χ g : S) ^ 3 =
      (-1) ^ F.boundaryTori * (surgeryNumerator w x χ ρ * surgeryDenominator F χ⁻¹ ρ) := by
  let S' := Localization.Away (2 : S)
  let f : S →+* S' := algebraMap S S'
  have hf : Function.Injective f := IsLocalization.injective S' (M := Submonoid.powers (2 : S))
    (Submonoid.powers_le.2 h2)
  have hu : IsUnit (2 : S') := by
    have := IsLocalization.Away.algebraMap_isUnit (S := S') (2 : S)
    rwa [map_ofNat] at this
  let χ' : G →* S'ˣ := (Units.map (f : S →* S')).comp χ
  let ρ' : G →* SL2 S' := (SL2.map f).comp ρ
  obtain ⟨g, hg⟩ := surgery_duality_adjoint_unit hu hx F χ' ρ'
  have hb : ∀ i, coords f (Pi.basisFun S (Fin 3) i) = Pi.basisFun S' (Fin 3) i := fun i => funext fun k => by
    rw [Pi.basisFun_apply, Pi.basisFun_apply]
    show f ((Pi.single i 1 : Fin 3 → S) k) = (Pi.single i 1 : Fin 3 → S') k
    by_cases h : k = i
    · subst h; simp
    · simp [Pi.single_eq_of_ne h]
  have h1 : ∀ g, Along (coords f) (adjointRep χ ρ g) (adjointRep χ' ρ' g) := fun g => coords_along f _ _
  have h3 : ∀ g, Along (coords f) (adjointRep χ⁻¹ ρ g) (adjointRep χ'⁻¹ ρ' g) := fun g => by
    have := coords_along f (χ g)⁻¹ (ρ g)
    rwa [map_inv] at this
  have hN : ∀ {r : G →* (Module.End S (Fin 3 → S))ˣ} {r' : G →* (Module.End S' (Fin 3 → S'))ˣ},
      (∀ g, Along (coords f) (r g) (r' g)) →
      reducedDet w (fun k => r' (x k)) = f (reducedDet w fun k => r (x k)) := fun h =>
    reducedDet_along _ _ hb (fun k => h (x k)) w
  have hD : ∀ {r : G →* (Module.End S (Fin 3 → S))ˣ} {r' : G →* (Module.End S' (Fin 3 → S'))ˣ},
      (∀ g, Along (coords f) (r g) (r' g)) → ∀ g, LinearMap.det (1 - (r' g : Module.End S' (Fin 3 → S'))) =
        f (LinearMap.det (1 - (r g : Module.End S (Fin 3 → S)))) := fun h g => det_one_sub_along _ _ hb (h g)
  refine ⟨g, hf ?_⟩
  simp only [surgeryNumerator, surgeryDenominator, hN h1, hN h3, hD h1, hD h3] at hg
  simp only [surgeryNumerator, surgeryDenominator, map_mul, map_pow, map_prod, map_neg, map_one]
  exact hg

end Adjoint

section RationalFunctions

variable {k G : Type*} [CommRing k] [IsDomain k] [Group G] {n : ℕ} {J : Type*} [Fintype J]

/-- **The torsion polynomial of the Dehn surgery** for the representation `ρ` of its group in `SL₂` and the homomorphism
`φ` to the integers: the torsion of the exterior of the closed braid, divided by `det (1 - t ^ φ(cⱼ) Ad ρ(cⱼ))` for the
core `cⱼ` of each solid torus. -/
noncomputable def surgeryTorsion {w : Word n} {x : Fin (n + 1) → G} (F : Filling w x J) (ρ : G →* SL2 k)
    (φ : G →* Multiplicative ℤ) : RatFunc k :=
  adjointTorsion w (fun i => ρ (x i)) (fun i => (φ (x i)).toAdd) /
    ∏ j, LinearMap.det (1 - (scaledAd (tUnit k ^ (φ (F.core j)).toAdd)
      (SL2.map (algebraMap k (RatFunc k)) (ρ (F.core j))) : Module.End (RatFunc k) (Fin 3 → RatFunc k)))

/-- The powers `t ^ φ(g)` of the variable. -/
noncomputable def tPower (φ : G →* Multiplicative ℤ) : G →* (RatFunc k)ˣ := (zpowersHom _ (tUnit k)).comp φ

theorem tPower_inv (φ : G →* Multiplicative ℤ) : (tPower φ⁻¹ : G →* (RatFunc k)ˣ) = (tPower φ)⁻¹ :=
  MonoidHom.ext fun g => by simp [tPower, zpowersHom_apply]

/-- The torsion as a quotient. -/
theorem surgeryTorsion_eq {w : Word n} {x : Fin (n + 1) → G} (F : Filling w x J) (ρ : G →* SL2 k)
    (φ : G →* Multiplicative ℤ) : surgeryTorsion F ρ φ =
      surgeryNumerator w x (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ) /
        surgeryDenominator F (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ) := by
  rw [surgeryTorsion, adjointTorsion, div_div]
  rfl

private theorem flip_step {F : Type*} [CommRing F] {y z c : F} (hu : y * z = 1)
    (h : (1 - z) * (1 - c * z + z ^ 2) = 0) : (1 - y) * (1 - c * y + y ^ 2) = 0 := by
  linear_combination (-y ^ 3) * h - (1 + y * z + y ^ 2 * z ^ 2 - (1 + c) * y * (1 + y * z) + (1 + c) * y ^ 2) * hu

private theorem unit_cancel {F : Type*} [CommRing F] (t : Fˣ) (m : ℤ) :
    ((t ^ m : Fˣ) : F) * ((t ^ (-m) : Fˣ) : F) = 1 := by rw [← Units.val_mul, ← zpow_add]; simp

private theorem factor_ne_zero {m : ℕ} (hm : 0 < m) (g : SL2 k) :
    (1 - ((tUnit k ^ (m : ℤ) : (RatFunc k)ˣ) : RatFunc k)) *
      (1 - (((SL2.map (algebraMap k (RatFunc k)) g).a + (SL2.map (algebraMap k (RatFunc k)) g).d) ^ 2 - 2) *
        ((tUnit k ^ (m : ℤ) : (RatFunc k)ˣ) : RatFunc k) + ((tUnit k ^ (m : ℤ) : (RatFunc k)ˣ) : RatFunc k) ^ 2) ≠ 0 := by
  have h := one_sub_ne_zero (k := k) hm ((g.a + g.d) ^ 2 - 2)
  rw [map_sub, map_pow, map_add, map_ofNat] at h
  exact h

theorem det_tPower_ne_zero {φ : G →* Multiplicative ℤ} {g : G} (hg : φ g ≠ 1) (ρ : G →* SL2 k) :
    LinearMap.det (1 - (adjointRep (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ) g :
      Module.End (RatFunc k) (Fin 3 → RatFunc k))) ≠ 0 := by
  have hj0 : (φ g).toAdd ≠ 0 := fun h => hg (Multiplicative.toAdd.injective h)
  show LinearMap.det (1 - ((scaledAd (tUnit k ^ (φ g).toAdd) (SL2.map (algebraMap k (RatFunc k)) (ρ g)) :
    (Module.End (RatFunc k) (Fin 3 → RatFunc k))ˣ) : Module.End (RatFunc k) (Fin 3 → RatFunc k))) ≠ 0
  rw [det_one_sub_scaledAd]
  generalize (φ g).toAdd = j at *
  obtain ⟨m, rfl | rfl⟩ := j.eq_nat_or_neg
  · exact factor_ne_zero (by omega) (ρ g)
  · exact fun h => factor_ne_zero (by omega) (ρ g) (flip_step (unit_cancel (tUnit k) m) h)

private theorem power_cancel (φ : G →* Multiplicative ℤ) (g : G) :
    (RatFunc.X : RatFunc k) ^ (-((φ g).toAdd * 3)) * ((tPower φ g : (RatFunc k)ˣ) : RatFunc k) ^ 3 = 1 := by
  have h1 : ((tUnit k ^ (-((φ g).toAdd * 3)) : (RatFunc k)ˣ) : RatFunc k) = RatFunc.X ^ (-((φ g).toAdd * 3)) :=
    Units.val_zpow_eq_zpow_val (tUnit k) _
  have h2 : (tPower φ g : (RatFunc k)ˣ) ^ 3 = tUnit k ^ ((φ g).toAdd * 3) := (zpow_mul (tUnit k) (φ g).toAdd 3).symm
  rw [← h1, ← Units.val_pow_eq_pow_val, h2, mul_comm]
  exact unit_cancel (tUnit k) _

private theorem div_step {F : Type*} [CommRing F] {N N' D D' E E' u s X : F} (h : N' * D * u = s * (N * D'))
    (hX : X * u = 1) (hD : D * E = 1) (hD' : D' * E' = 1) : N' * E' = s * X * (N * E) := by
  linear_combination (X * E' * E) * h - (N' * D * E' * E) * hX - (N' * E') * hD + (s * X * N * E) * hD'

/-- **The duality with sign of the torsion polynomial** (Dubois–Yamaguchi, Theorem 14), for the three-manifold that a
Dehn surgery on a closed braid gives: `τ(t⁻¹) = (-1) ^ b t ^ m τ(t)`, where `b` is the number of boundary tori. The
homomorphism `φ` to the integers is not trivial on the meridian of the first strand and on the cores of the solid tori.
For `b = 0` the manifold is closed and the sign is `1`.

Cited result: arxiv-0906.1500v4#theorem:14 (part; missing: that every three-manifold with toral boundary is a surgery on a
closed braid, with the cell structure of `SurgeryComplex`) -/
theorem surgeryTorsion_inv (h2 : (2 : k) ≠ 0) {w : Word n} {x : Fin (n + 1) → G} (hx : acts w x = x)
    (F : Filling w x J) (ρ : G →* SL2 k) (φ : G →* Multiplicative ℤ) (h0 : φ (x 0) ≠ 1)
    (hc : ∀ j, φ (F.core j) ≠ 1) :
    ∃ m : ℤ, surgeryTorsion F ρ φ⁻¹ = (-1) ^ F.boundaryTori * RatFunc.X ^ m * surgeryTorsion F ρ φ := by
  have h2' : (2 : RatFunc k) ∈ nonZeroDivisors (RatFunc k) := mem_nonZeroDivisors_of_ne_zero (by
    have h := RatFunc.algebraMap_ne_zero (K := k) (Polynomial.C_ne_zero.2 h2)
    rwa [show Polynomial.C (2 : k) = 2 from map_ofNat _ 2, map_ofNat] at h)
  obtain ⟨g, hg⟩ := surgery_duality_adjoint h2' hx F (tPower φ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ)
  have hD : ∀ {ψ : G →* Multiplicative ℤ}, ψ (x 0) ≠ 1 → (∀ j, ψ (F.core j) ≠ 1) →
      surgeryDenominator F (tPower ψ) ((SL2.map (algebraMap k (RatFunc k))).comp ρ) ≠ 0 := fun h0 hc =>
    mul_ne_zero (det_tPower_ne_zero h0 ρ) (Finset.prod_ne_zero_iff.2 fun j _ => det_tPower_ne_zero (hc j) ρ)
  have hD1 := hD h0 hc
  have hD2 := hD (ψ := φ⁻¹) (by simpa using h0) fun j => by simpa using hc j
  refine ⟨-((φ g).toAdd * 3), ?_⟩
  rw [surgeryTorsion_eq, surgeryTorsion_eq, tPower_inv]
  rw [tPower_inv] at hD2
  rw [div_eq_mul_inv, div_eq_mul_inv]
  exact div_step hg (power_cancel φ g) (mul_inv_cancel₀ hD1) (mul_inv_cancel₀ hD2)

end RationalFunctions

section Example

/-- **The product of the two-sphere and the circle**: the surgery on the circle, the closed braid on one strand, along its
longitude. The group is `ℤ`, and the core is the inverse of the meridian. -/
noncomputable def sphereCircle : Filling ([] : Word 0) (fun _ => Multiplicative.ofAdd (1 : ℤ)) Unit where
  strand _ := 0
  strand_inj _ _ _ := rfl
  p _ := 0
  q _ := 1
  r _ := -1
  s _ := 0
  det_eq _ := by norm_num
  slope_eq _ := by
    have h : ∀ m k, along (n := 0) (perm [])⁻¹ (under [] fun _ => Multiplicative.ofAdd (1 : ℤ)) m k = 1 := fun m => by
      induction m with
      | zero => exact fun _ => rfl
      | succ m ih => exact fun k => (one_mul _).trans (ih _)
    rw [longitude, h]; simp

theorem sphereCircle_core (j : Unit) : sphereCircle.core j = (Multiplicative.ofAdd (1 : ℤ))⁻¹ := by
  simp [Filling.core, sphereCircle]

/-- The manifold is closed. -/
theorem sphereCircle_boundaryTori : sphereCircle.boundaryTori = 0 := by
  have h := sphereCircle.boundaryTori_add
  have hc : components ([] : Word 0) = 1 := by
    have : Subsingleton (Quotient (Equiv.Perm.SameCycle.setoid (perm ([] : Word 0)))) :=
      ⟨fun a b => Quotient.inductionOn₂ a b fun i j => congrArg _ (Subsingleton.elim (α := Fin 1) i j)⟩
    have : Nonempty (Quotient (Equiv.Perm.SameCycle.setoid (perm ([] : Word 0)))) := ⟨Quotient.mk _ 0⟩
    exact Nat.card_eq_one_iff_unique.2 ⟨inferInstance, inferInstance⟩
  rw [hc, Fintype.card_unit] at h
  omega

/-- The torsion of the product of the two-sphere and the circle for the trivial representation. It does not change
under `t ↦ t⁻¹`, up to a power of `t`. -/
theorem sphereCircle_duality {k : Type*} [CommRing k] [IsDomain k] (h2 : (2 : k) ≠ 0) : ∃ m : ℤ,
    surgeryTorsion (k := k) sphereCircle 1 (MonoidHom.id _)⁻¹ =
      RatFunc.X ^ m * surgeryTorsion (k := k) sphereCircle 1 (MonoidHom.id _) := by
  obtain ⟨m, hm⟩ := surgeryTorsion_inv (k := k) h2 rfl sphereCircle 1 (MonoidHom.id _) (by decide) fun j => by
    rw [sphereCircle_core]; decide
  exact ⟨m, by rw [hm, sphereCircle_boundaryTori, pow_zero, one_mul]⟩

end Example

end TwistedTorsion
