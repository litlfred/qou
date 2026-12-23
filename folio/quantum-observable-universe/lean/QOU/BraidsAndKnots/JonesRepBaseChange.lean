import QOU.BraidsAndKnots.JonesTraceKernel
import QOU.FluidDynamics.AetherTLCellMarkovTower
import HeckeTemperleyLieb.TLRectBridge

/-!
# Change of the base ring for Jones's representation and its trace

For a ring homomorphism `φ : R → S` the Temperley–Lieb algebra over `R` maps to the one over `S`
(`mapTL`). The map takes the representation of a braid at `√t = s` to the one at `√t = φ s`
(`mapTL_jonesRep`) and is compatible with the unnormalised Markov trace, which exists over every
commutative ring (`tau_mapTL`). An element is determined by its images: if a family of homomorphisms
`φ_k` has no common nonzero kernel element, then an element of the Temperley–Lieb algebra that every
`mapTL φ_k` kills is zero (`eq_zero_of_mapTL`), because the normal words are a basis over every
ring.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov QOU.FluidDynamics.AetherTLCell
open QOU.MathlibExt.TemperleyLiebNormalForm

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)

/-- The Temperley–Lieb algebra over `R` maps to the one over `S`. -/
noncomputable def mapTL {δ : R} {δ' : S} (h : φ δ = δ') (n : ℕ) : TLFin R δ n →+* TLFin S δ' n :=
  letI : Algebra R (TLFin S δ' n) := Algebra.compHom _ φ
  (QOU.MathlibExt.TemperleyLieb.lift R δ adjFin (fun i => e S δ' adjFin i)
    (fun i => by subst h; rw [e_sq]; rfl) (fun _ _ h => e_adjacent h) (fun _ _ h => e_farCommute h)).toRingHom

variable {φ} {δ : R} {δ' : S} (h : φ δ = δ')

@[simp] theorem mapTL_e {n : ℕ} (i : Fin n) : mapTL φ h n (e R δ adjFin i) = e S δ' adjFin i :=
  letI : Algebra R (TLFin S δ' n) := Algebra.compHom _ φ
  lift_e R δ adjFin _ _ _ _ i

theorem mapTL_smul {n : ℕ} (c : R) (x : TLFin R δ n) : mapTL φ h n (c • x) = φ c • mapTL φ h n x :=
  letI : Algebra R (TLFin S δ' n) := Algebra.compHom _ φ
  map_smul (QOU.MathlibExt.TemperleyLieb.lift R δ adjFin (fun i => e S δ' adjFin i)
    (fun i => by subst h; rw [e_sq]; rfl) (fun _ _ h => e_adjacent h) (fun _ _ h => e_farCommute h)) c x

theorem mapTL_incl (n : ℕ) (x : TLFin R δ n) : mapTL φ h (n + 1) (incl δ n x) = incl δ' n (mapTL φ h n x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [incl_e, mapTL_e, mapTL_e, incl_e]
  | algebraMap r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul, mapTL_smul, mapTL_smul, map_smul, map_one, map_one, map_one, map_one]
  | add y z _ _ hy hz => simp only [map_add, hy, hz]
  | mul y z _ _ hy hz => simp only [map_mul, hy, hz]

theorem map_loop (s : Rˣ) : φ (loop s) = loop (Units.map φ.toMonoidHom s) := by
  rw [loop, loop, map_add, ← map_inv]; rfl

/-- The representation of a braid at `√t = s` goes to the one at `√t = φ s`. -/
theorem mapTL_jonesRep {s : Rˣ} {s' : Sˣ} (hs : Units.map φ.toMonoidHom s = s') (h : φ (loop s) = loop s') {m : ℕ}
    (b : Braid m) : mapTL φ h m (jonesRep s m b) = jonesRep s' m b := by
  subst hs
  have H : (Units.map (mapTL φ h m).toMonoidHom).comp (jonesRep s m) = jonesRep (Units.map φ.toMonoidHom s) m :=
    hom_ext fun i => Units.ext (by
      rw [MonoidHom.comp_apply, Units.coe_map, jonesRep_σ]
      change mapTL φ h m _ = _
      rw [jonesRep_σ, map_sub, mapTL_smul, mapTL_smul, map_one, mapTL_e, map_pow]; rfl)
  exact congrArg Units.val (DFunLike.congr_fun H b)

/-- The normalised trace over `S` of an element from `R` is `ε^{n+1}` times the image of the
unnormalised trace over `R`, for which no inverse of the loop value is needed. -/
theorem tau_mapTL {ε : S} (T : MarkovTower δ' ε) (hε : δ' * ε = 1) {q t : R} (hqt : q * t = 1) (hδ : δ = q + t) :
    ∀ (n : ℕ) (x : TLFin R δ n), T.τ n (mapTL φ h n x) = ε ^ (n + 1) * φ (markovTr δ q t n x)
  | 0, x => by
    have hx := mul_eq_aug_smul (p := (1 : TLFin R δ 0)) (fun i => i.elim0) x
    rw [one_mul] at hx
    rw [hx, mapTL_smul, map_one, map_smul, T.tr_one, markovTr_smul, markovTr_zero_one, ← hδ, map_mul, h, smul_eq_mul]
    linear_combination -(φ (augmentation R δ adjFin x)) * hε
  | n + 1, x => by
    have hinc (y : TLFin R δ n) : markovTr δ q t (n + 1) (incl δ n y) = δ * markovTr δ q t n y := by
      exact (markovTr_incl δ hqt n y).trans (congrArg (· * markovTr δ q t n y) hδ.symm)
    have hmar (y : TLFin R δ n) : markovTr δ q t (n + 1) (incl δ n y * e R δ adjFin (Fin.last n)) = markovTr δ q t n y :=
      tl_markov δ hqt hδ n y
    refine tau_mem_jones n (fun x => T.τ (n + 1) (mapTL φ h (n + 1) x) = ε ^ (n + 1 + 1) * φ (markovTr δ q t (n + 1) x))
      (fun x y hx hy => ?_) (fun c x hx => ?_) (fun x => ?_) (fun a b => ?_) x <;> beta_reduce at *
    · rw [map_add, map_add, markovTr_add, map_add, hx, hy, mul_add]
    · rw [mapTL_smul, map_smul, markovTr_smul, map_mul, hx, smul_eq_mul]; ring
    · rw [mapTL_incl, T.tr_incl, tau_mapTL T hε hqt hδ n, hinc, map_mul, h]
      linear_combination -(ε ^ (n + 1) * φ (markovTr δ q t n x)) * hε
    · rw [map_mul (mapTL φ h (n + 1)), map_mul (mapTL φ h (n + 1)), mapTL_e, mapTL_incl, mapTL_incl,
        tau_incl_last_incl, ← map_mul, tau_mapTL T hε hqt hδ n,
        markovTr_comm δ q t (n + 1) (incl δ n a * e R δ adjFin (Fin.last n)), ← mul_assoc (incl δ n b), ← map_mul,
        hmar, pow_succ' ε (n + 1), mul_assoc]

theorem mapTL_elt {n : ℕ} (p : NormalIdx n) : mapTL φ h n (p.elt δ) = p.elt δ' := by
  rw [NormalIdx.elt, NormalIdx.elt, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun i _ => mapTL_e h i

/-- An element of the Temperley–Lieb algebra over `R` is zero as soon as its images under a family
of ring homomorphisms with no common nonzero kernel element are zero. -/
theorem eq_zero_of_mapTL {ι : Type*} {S : ι → Type*} [∀ k, CommRing (S k)] (φ : ∀ k, R →+* S k) {δ' : ∀ k, S k}
    (h : ∀ k, φ k δ = δ' k) (hφ : ∀ c : R, (∀ k, φ k c = 0) → c = 0) {n : ℕ} {x : TLFin R δ n}
    (hx : ∀ k, mapTL (φ k) (h k) n x = 0) : x = 0 := by
  let B := HeckeTemperleyLieb.TLRect.normalBasis δ n
  have hB (p : NormalIdx n) : B p = p.elt δ := by simp [B, HeckeTemperleyLieb.TLRect.normalBasis]
  refine B.repr.map_eq_zero_iff.1 (Finsupp.ext fun p => hφ _ fun k => ?_)
  have e := hx k
  rw [← B.sum_repr x, map_sum] at e
  simp only [mapTL_smul, hB, mapTL_elt] at e
  exact Fintype.linearIndependent_iff.1 (HeckeTemperleyLieb.TLRect.linearIndependent_elt (δ' k) n) _ e p

end QOU.LinkCarrier
