/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.Kron
import MathlibExt.Electrical.KronTrans
import MathlibExt.Electrical.KronSchur
import MathlibExt.Electrical.StarMesh
import MathlibExt.Electrical.StellarMany
import MathlibExt.Electrical.Pushforward
import MathlibExt.Electrical.NonabelianKron

/-!
# Content-Block Formalisation: `prop:kron-reduction`

One statement for the six items of the block and its closing paragraph on rings, each
discharged by the library lemma that proves it: the Dirichlet problem (`hext_eq`, `hext_harm`,
`hext_unique`, `hext_nonneg`, `hext_le_one`), the Kron reduction and its response map
(`kronC_symm`, `kronC_nonneg`, `kron_lap`, `kron_schur`), resistance (`kron_connected`,
`kron_effRes`, `kron_ge`), transitivity (`kron_trans`), star–mesh (`kron_erase`,
`kron_independent_loops`), monotonicity (`effRes_map_le`, `rayleigh`, `effRes_embed_le`,
`effRes_le_restrict`), and elimination over rings (`starMesh_map`, `map_inv_degree`,
`isUnit_degree_of_constantCoeff`, `elim_map`, `elim_comm'`).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Finset MathlibExt.Electrical MathlibExt.Electrical.Network

/-- **Kron reduction (`prop:kron-reduction`), items 1–6 and elimination over rings.** -/
theorem kron_reduction_full :
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (hN : N.Connected) {S : Finset V} (hS : S.Nonempty),
      -- A connected network is Liouville, so `hext` and `kron` below are defined.
      N.Liouville ∧
      ∀ hL : N.Liouville,
      -- Item 1: the Dirichlet problem has exactly one solution, with the maximum principle.
      (∀ f : V → K, (∀ x ∈ S, N.hext hL hS f x = f x) ∧ N.HarmonicOff S (N.hext hL hS f) ∧
          ∀ φ : V → K, (∀ x ∈ S, φ x = f x) → N.HarmonicOff S φ → φ = N.hext hL hS f) ∧
      (∀ f : V → K, (∀ x ∈ S, 0 ≤ f x) → ∀ x, 0 ≤ N.hext hL hS f x) ∧
      (∀ f : V → K, (∀ x ∈ S, f x ≤ 1) → ∀ x, N.hext hL hS f x ≤ 1) ∧
      -- Item 2: `c_S` is a network whose Laplacian is the response map and the Schur
      -- complement, with any left inverse of the `U U` block.
      (∀ a b : S, N.kronC hL hS a b = N.kronC hL hS b a ∧ 0 ≤ N.kronC hL hS a b) ∧
      (∀ (g : S → K) (a : S), (N.kron hL hS hN).lap g a =
          N.lap (N.hext hL hS (fun x => if h : x ∈ S then g ⟨x, h⟩ else 0)) a) ∧
      (∀ M : V → V → K, (∀ u w, u ∉ S → w ∉ S →
          ∑ v ∈ univ.filter (fun v => v ∉ S), M u v * N.lapM v w = if u = w then 1 else 0) →
        ∀ a b : S, (N.kron hL hS hN).lapM a b = N.lapM a b -
          ∑ u ∈ univ.filter (fun u => u ∉ S),
            ∑ v ∈ univ.filter (fun v => v ∉ S), N.lapM a u * M u v * N.lapM v b) ∧
      -- Item 3: connected, same effective resistance, conductance only added.
      (N.kron hL hS hN).Connected ∧
      (∀ [Nonempty V] (a b : S), (N.kron hL hS hN).effRes a b = N.effRes a b) ∧
      (∀ {a b : S}, a ≠ b → N.c a b ≤ (N.kron hL hS hN).c a b) ∧
      -- Item 4: transitivity.
      (∀ {S' : Finset S} (hS' : S'.Nonempty) (a b : S'),
        ((N.kron hL hS hN).kron (N.kron_liouville hL hS hN) hS' (N.kron_connected hL hS hN)).c a b
          = (N.kron hL (hS'.map (f := Function.Embedding.subtype _)) hN).c
              ⟨a.1.1, mem_map_of_mem _ a.2⟩ ⟨b.1.1, mem_map_of_mem _ b.2⟩) ∧
      -- Item 5: independent star–mesh eliminations.
      ((∀ u v, u ∉ S → v ∉ S → u ≠ v → N.c u v = 0) → (∀ u, u ∉ S → 0 < ∑ y ∈ univ.erase u, N.c u y) →
        ∀ a b : S, a ≠ b → (N.kron hL hS hN).c a b
          = N.c a b + ∑ u ∈ univ.filter (fun u => u ∉ S), N.c a u * N.c u b / ∑ y ∈ univ.erase u, N.c u y)) ∧
    -- Item 5: eliminating one vertex.
    (∀ {V : Type*} [Fintype V] [DecidableEq V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (hL : N.Liouville) (hN : N.Connected) (u : V)
       (hS : (univ.erase u).Nonempty), 0 < ∑ y ∈ univ.erase u, N.c u y →
      ∀ a b : (univ.erase u : Finset V), a ≠ b →
        (N.kron hL hS hN).c a b = N.c a b + N.c a u * N.c u b / ∑ y ∈ univ.erase u, N.c u y) ∧
    -- Item 6: monotonicity under maps, Rayleigh, embeddings, induced subnetworks.
    (∀ {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (N' : Network W K) (π : V → W),
      (∀ u v, u ≠ v → ∑ x ∈ univ with π x = u, ∑ y ∈ univ with π y = v, N.c x y ≤ N'.c u v) →
      N.Liouville → N'.Liouville → ∀ a b : V, N'.effRes (π a) (π b) ≤ N.effRes a b) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {N N' : Network V K},
      (∀ x y, N.c x y ≤ N'.c x y) → N.Liouville → N'.Liouville →
        ∀ a b : V, N'.effRes a b ≤ N.effRes a b) ∧
    (∀ {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) (N' : Network W K) (e : V → W), Function.Injective e →
      (∀ x y, x ≠ y → N.c x y ≤ N'.c (e x) (e y)) → N.Liouville → N'.Liouville →
        ∀ a b : V, N'.effRes (e a) (e b) ≤ N.effRes a b) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {S : Finset V} (_hS : S.Nonempty), N.Connected →
      (N.restrict S).Liouville → ∀ a b : S, N.effRes a b ≤ (N.restrict S).effRes a b) ∧
    -- Over rings: the one-vertex step commutes with ring maps; over `A⟦t⟧` the degree is a
    -- unit when its constant term is; over a noncommutative ring, three invertible pivots
    -- make the fourth invertible and the two orders of elimination agree.
    (∀ {V : Type*} [Fintype V] [DecidableEq V] {R R' : Type*} [CommRing R] [CommRing R']
       (f : R →+* R') (c : V → V → R) (u : V) (dinv : R),
      (∀ a b, f (starMesh c u dinv a b) = starMesh (fun x y => f (c x y)) u (f dinv) a b) ∧
      (degree c u * dinv = 1 → degree (fun x y => f (c x y)) u * f dinv = 1)) ∧
    (∀ {V : Type*} [Fintype V] [DecidableEq V] {A : Type*} [CommRing A]
       (c : V → V → PowerSeries A) (u : V),
      IsUnit (PowerSeries.constantCoeff (degree c u)) → IsUnit (degree c u)) ∧
    (∀ {V : Type*} [DecidableEq V] {R R' : Type*} [Ring R] [Ring R']
       (f : R →+* R') (L : V → V → R) (u : V) (p : R) (a b : V),
      f (elim L u p a b) = elim (fun x y => f (L x y)) u (f p) a b) ∧
    (∀ {V : Type*} [DecidableEq V] {R : Type*} [Ring R] (L : V → V → R) (u v : V) {p p' q : R},
      L u u * p = 1 → p * L u u = 1 → L v v * p' = 1 → p' * L v v = 1 →
      elim L u p v v * q = 1 → q * elim L u p v v = 1 →
        elim L v p' u u * (p + p * L u v * q * L v u * p) = 1 ∧
        (p + p * L u v * q * L v u * p) * elim L v p' u u = 1 ∧
        elim (elim L u p) v q = elim (elim L v p') u (p + p * L u v * q * L v u * p)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro V _ _ K _ _ _ N hN S hS
    refine ⟨N.liouville_of_connected hN, fun hL => ⟨fun f => ⟨N.hext_eq hL hS f,
      N.hext_harm hL hS f, fun φ h1 h2 => (N.hext_unique hL hS h1 h2).symm⟩,
      fun f hf x => N.hext_nonneg hL hS hN hf x, fun f hf x => N.hext_le_one hL hS hN hf x,
      fun a b => ⟨N.kronC_symm hL hS a b, N.kronC_nonneg hL hS hN a b⟩,
      fun g a => N.kron_lap hL hS hN g a,
      fun M hM a b => N.kron_schur hL hS hN M hM a b,
      N.kron_connected hL hS hN,
      fun a b => N.kron_effRes hL hS hN a b,
      fun hab => N.kron_ge hL hS hN hab,
      fun hS' a b => N.kron_trans hL hS hN hS' a b,
      fun hind hd a b hab => N.kron_independent_loops hL hS hN hind hd a b hab⟩⟩
  · intro V _ _ K _ _ _ N hL hN u hS hd a b hab
    exact N.kron_erase hL hN u hS hd a b hab
  · intro V W _ _ _ _ _ K _ _ _ N N' π hc hL hL' a b
    exact effRes_map_le N N' π hc hL hL' a b
  · intro V _ _ _ K _ _ _ N N' hc hL hL' a b
    exact rayleigh hc hL hL' a b
  · intro V W _ _ _ _ _ K _ _ _ N N' e he hc hL hL' a b
    exact effRes_embed_le N N' e he hc hL hL' a b
  · intro V _ _ _ K _ _ _ N S hS hN hR a b
    exact effRes_le_restrict N hS hN hR a b
  · intro V _ _ R R' _ _ f c u dinv
    exact ⟨fun a b => starMesh_map f c u dinv a b, fun h => map_inv_degree f c u h⟩
  · intro V _ _ A _ c u h
    exact isUnit_degree_of_constantCoeff c u h
  · intro V _ R R' _ _ f L u p a b
    exact elim_map f L u p a b
  · intro V _ R _ L u v p p' q hαp hpα hδp' hp'δ hsq hqs
    have hsq' := hsq; have hqs' := hqs
    simp only [elim] at hsq' hqs'
    refine ⟨?_, ?_, elim_comm' L u v hαp hpα hδp' hp'δ hsq hqs⟩
    · simp only [elim]; exact pivot_swap_mul_inv hαp hp'δ hsq'
    · simp only [elim]; exact pivot_swap_inv_mul hpα hδp' hqs'

end QOU.QuantumNetworks
