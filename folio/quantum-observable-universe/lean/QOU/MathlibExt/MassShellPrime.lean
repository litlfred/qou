/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.MathlibExt.MassShellRegular

/-!
# The mass shell of `n` massless particles is a prime ideal

Write every null momentum in spinor-helicity form, `P_{i, α α̇} = λ_{i,α} λ̃_{i,α̇}`.  On
polynomial rings this is the ring map `shellMap univ`, which applies `segre` to each particle's
four momentum variables.  Its kernel is the mass-shell ideal `(P_1², …, P_n²)`
(`shellMap_eq_zero_iff`): add one particle at a time with `map_segre_eq_zero_iff`, through the
splitting `splitEquiv` of the variables into one particle's and the rest.  The target is a
polynomial ring over a domain, so the mass shell is prime (`massShell_isPrime`).

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

variable {K : Type*} [CommRing K] {n : ℕ}

/-- The spinor-helicity image of `P_μ`, placed in the variables named by `f`. -/
noncomputable def segreAt {σ : Type*} (f : Fin 4 → σ) (μ : Fin 4) : MvPolynomial σ K :=
  rename f (segre (X μ))

/-- Spinor-helicity form for the particles in `s`; the other momenta are left alone. -/
noncomputable def shellMap (s : Finset (Fin n)) :
    MvPolynomial (Fin n × Fin 4) K →ₐ[K] MvPolynomial (Fin n × Fin 4) K :=
  aeval fun p => if p.1 ∈ s then segreAt (fun ν => (p.1, ν)) p.2 else X p

/-- `shellMap s` on the momenta of the particles other than `k`. -/
noncomputable def shellMapOff (k : Fin n) (s : Finset (Fin n)) :
    MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K →ₐ[K]
      MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K :=
  aeval fun p => if p.1.1 ∈ s then
    segreAt (fun ν => (⟨(p.1.1, ν), p.2⟩ : {p : Fin n × Fin 4 // p.1 ≠ k})) p.1.2 else X p

theorem rename_shellMapOff (k : Fin n) (s : Finset (Fin n))
    (a : MvPolynomial {p : Fin n × Fin 4 // p.1 ≠ k} K) :
    rename Subtype.val (shellMapOff k s a) = shellMap s (rename Subtype.val a) := by
  have : (rename Subtype.val).comp (shellMapOff (K := K) k s) =
      (shellMap s).comp (rename Subtype.val) := by
    ext ⟨⟨i, μ⟩, h⟩
    simp only [AlgHom.comp_apply, shellMapOff, shellMap, aeval_X, rename_X]
    split_ifs <;> simp [segreAt, rename_rename, Function.comp_def]
  exact DFunLike.congr_fun this a

theorem splitEquiv_C (k : Fin n) (r : K) : splitEquiv k (C r) = C (C r) := by
  rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes, MvPolynomial.algebraMap_apply,
    MvPolynomial.algebraMap_eq]

theorem splitEquiv_rename_self (k : Fin n) (q : MvPolynomial (Fin 4) K) :
    splitEquiv k (rename (fun ν => (k, ν)) q) = map C q := by
  have : (splitEquiv (K := K) k).toRingHom.comp (rename fun ν => (k, ν)).toRingHom =
      map C := by
    refine MvPolynomial.ringHom_ext (fun r => ?_) (fun μ => ?_)
    · show splitEquiv k (rename _ (C r)) = map C (C r)
      rw [rename_C, splitEquiv_C, map_C]
    · simp [splitEquiv_X_self]
  exact DFunLike.congr_fun this q

theorem shellMapOff_C (k : Fin n) (s : Finset (Fin n)) (r : K) :
    shellMapOff k s (C r) = C r :=
  (shellMapOff k s).commutes r

theorem shellMap_C (s : Finset (Fin n)) (r : K) :
    shellMap s (C r : MvPolynomial (Fin n × Fin 4) K) = C r :=
  (shellMap s).commutes r

set_option maxHeartbeats 800000 in
theorem splitEquiv_shellMap (k : Fin n) {s : Finset (Fin n)} (hk : k ∉ s)
    (g : MvPolynomial (Fin n × Fin 4) K) :
    splitEquiv k (shellMap s g) =
      map (shellMapOff (K := K) k s).toRingHom (splitEquiv k g) := by
  have : (splitEquiv (K := K) k).toRingHom.comp (shellMap s).toRingHom =
      (map (shellMapOff (K := K) k s).toRingHom).comp (splitEquiv k).toRingHom := by
    refine MvPolynomial.ringHom_ext (fun r => ?_) (fun ⟨i, μ⟩ => ?_)
    · show splitEquiv k (shellMap s (C r)) = map _ (splitEquiv k (C r))
      rw [shellMap_C, splitEquiv_C, map_C]
      exact congrArg C (shellMapOff_C k s r).symm
    · show splitEquiv k (shellMap s (X (i, μ))) = map _ (splitEquiv k (X (i, μ)))
      by_cases hi : i = k
      · subst hi
        simp [shellMap, hk, splitEquiv_X_self]
      · have hX : (X (i, μ) : MvPolynomial (Fin n × Fin 4) K) =
            rename Subtype.val (X (⟨(i, μ), hi⟩ : {p : Fin n × Fin 4 // p.1 ≠ k})) := by simp
        rw [hX, ← rename_shellMapOff, splitEquiv_rename, splitEquiv_rename, map_C]
        rfl
  exact DFunLike.congr_fun this g

set_option maxHeartbeats 800000 in
theorem splitEquiv_shellMap_insert (k : Fin n) {s : Finset (Fin n)} (hk : k ∉ s)
    (g : MvPolynomial (Fin n × Fin 4) K) :
    splitEquiv k (shellMap (insert k s) g) =
      map (shellMapOff (K := K) k s).toRingHom (segre (splitEquiv k g)) := by
  have : (splitEquiv (K := K) k).toRingHom.comp (shellMap (insert k s)).toRingHom =
      ((map (shellMapOff (K := K) k s).toRingHom).comp segre).comp
        (splitEquiv k).toRingHom := by
    refine MvPolynomial.ringHom_ext (fun r => ?_) (fun ⟨i, μ⟩ => ?_)
    · show splitEquiv k (shellMap (insert k s) (C r)) = map _ (segre (splitEquiv k (C r)))
      rw [shellMap_C, splitEquiv_C, segre_C, map_C]
      exact congrArg C (shellMapOff_C k s r).symm
    · show splitEquiv k (shellMap (insert k s) (X (i, μ))) =
        map _ (segre (splitEquiv k (X (i, μ))))
      by_cases hi : i = k
      · subst hi
        have h1 : shellMap (insert i s) (X (i, μ)) =
            (segreAt (fun ν => (i, ν)) μ : MvPolynomial (Fin n × Fin 4) K) := by
          simp [shellMap]
        rw [h1, segreAt, splitEquiv_rename_self, splitEquiv_X_self, ← segre_map, map_X,
          ← segre_map, map_X]
      · have hX : (X (i, μ) : MvPolynomial (Fin n × Fin 4) K) =
            rename Subtype.val (X (⟨(i, μ), hi⟩ : {p : Fin n × Fin 4 // p.1 ≠ k})) := by simp
        have hs : shellMap (insert k s) (X (i, μ)) = shellMap (K := K) s (X (i, μ)) := by
          simp [shellMap, hi]
        rw [hs, hX, ← rename_shellMapOff, splitEquiv_rename, splitEquiv_rename, segre_C,
          map_C]
        rfl
  exact DFunLike.congr_fun this g

section Kernel

variable [IsDomain K]

omit [IsDomain K] in
theorem map_splitEquiv_span_pSq (k : Fin n) :
    Ideal.map (splitEquiv (K := K) k) (Ideal.span {pSq n k}) =
      Ideal.span {(transSq : MvPolynomial (Fin 4) _)} := by
  rw [Ideal.map_span, Set.image_singleton, splitEquiv_pSq]

/-- **The kernel of the spinor-helicity map is the mass shell of its particles.** -/
theorem shellMap_eq_zero_iff (s : Finset (Fin n)) (g : MvPolynomial (Fin n × Fin 4) K) :
    shellMap s g = 0 ↔ g ∈ Ideal.span (pSq n '' (s : Set (Fin n))) := by
  induction s using Finset.induction_on generalizing g with
  | empty =>
    have h : shellMap (K := K) (∅ : Finset (Fin n)) = AlgHom.id K _ := by
      ext p
      simp [shellMap]
    simp [h]
  | insert k s hk ih =>
    set e := splitEquiv (K := K) k
    set φ := (shellMapOff (K := K) k s).toRingHom
    have hker : Ideal.map C (RingHom.ker φ) =
        Ideal.map e (Ideal.span (pSq n '' (s : Set (Fin n)))) := by
      apply le_antisymm
      · rw [Ideal.map_le_iff_le_comap]
        intro a ha
        rw [Ideal.mem_comap, ← splitEquiv_rename]
        apply Ideal.mem_map_of_mem
        rw [← ih, ← rename_shellMapOff]
        rw [RingHom.mem_ker] at ha
        rw [show shellMapOff k s a = 0 from ha, map_zero]
      · rw [Ideal.map_span, Ideal.span_le]
        rintro _ ⟨_, ⟨i, hi, rfl⟩, rfl⟩
        have hik : i ≠ k := fun h => hk (h ▸ hi)
        obtain ⟨g', hg'⟩ := pSq_eq_rename (K := K) hik
        rw [SetLike.mem_coe, hg', splitEquiv_rename]
        apply Ideal.mem_map_of_mem
        rw [RingHom.mem_ker]
        show shellMapOff k s g' = 0
        apply rename_injective _ Subtype.val_injective
        rw [rename_shellMapOff, ← hg', map_zero, ih]
        exact Ideal.subset_span ⟨i, hi, rfl⟩
    rw [← map_eq_zero_iff e e.injective, splitEquiv_shellMap_insert k hk,
      map_segre_eq_zero_iff, hker, ← map_splitEquiv_span_pSq, ← Ideal.map_sup,
      Ideal.mem_map_of_equiv, Finset.coe_insert, Set.image_insert_eq, Ideal.span_insert]
    exact ⟨fun ⟨x, hx, hxe⟩ => e.injective hxe ▸ hx, fun h => ⟨g, h, rfl⟩⟩

omit [IsDomain K] in
theorem massShell_eq_span (n : ℕ) :
    massShell (K := K) n = Ideal.span (Set.range (pSq n)) := by
  refine le_antisymm (seqIdeal_le _ bot_le fun p hp => ?_) (Ideal.span_le.2 ?_)
  · obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp
    exact Ideal.subset_span ⟨i, rfl⟩
  · rintro _ ⟨i, rfl⟩
    exact mem_seqIdeal (pSqSeq n) ⊥ (p := (pSq n i, (2, (0, 0))))
      (List.mem_map.2 ⟨i, List.mem_finRange i, rfl⟩)

/-- The mass shell is the kernel of the spinor-helicity map on all particles. -/
theorem massShell_eq_ker (n : ℕ) :
    massShell (K := K) n = RingHom.ker (shellMap (K := K) (Finset.univ : Finset (Fin n))) := by
  ext g
  rw [RingHom.mem_ker, shellMap_eq_zero_iff, Finset.coe_univ, Set.image_univ,
    massShell_eq_span]

/-- **The mass shell of `n` massless particles is prime.** -/
theorem massShell_isPrime (n : ℕ) : (massShell (K := K) n).IsPrime := by
  rw [massShell_eq_ker]
  exact RingHom.ker_isPrime _

end Kernel

end ConformalEOM
