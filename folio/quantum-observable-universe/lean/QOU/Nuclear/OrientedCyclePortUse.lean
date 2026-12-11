/-!
# Port use of an oriented face: additive, shared, or replacing the edge ports

Issue #12112, PR #12113. A node has `3` outgoing and `3` incoming ports (`BondPortNeutrality`). An oriented
face (cycle) passing through a node uses one outgoing and one incoming strand there. The question
"does a face spend ports of its own, share the edge strands already at the node, or replace them" is
three accounting rules. Each is a class with no instance; none is asserted. Core Lean only (no Mathlib),
`Nat` port counts.

Proved here (no data, scope (b), invariant = the 3 + 3 port count):
* `additive_edges_full_leaves_no_face`: if edges already use all three ports each way, an additive face
  cannot fit.
* `share_additive_incompatible`: the share rule and the additive rule disagree at every node that carries a face.
* `additive_preserves_balance`: an additive face keeps `out = in`, so the mod-3 neutrality of the node is unchanged.
-/

namespace QOU.Nuclear.OrientedCyclePortUse

/-- Ports used at a node as `(outgoing, incoming)`, given edge outgoing `oe`, edge incoming `ie`
and number of faces `f` through the node. -/
abbrev Used := Nat → Nat → Nat → Nat × Nat

/-- Conjecture (additive, no instance): each face spends its own out and in port. -/
class FacesAreAdditive (used : Used) : Prop where
  add : ∀ oe ie f, used oe ie f = (oe + f, ie + f)

/-- Conjecture (share, no instance): a face runs along strands already present, so it costs no port,
whenever it fits among them (`f ≤ min oe ie`). -/
class FacesShareEdgePorts (used : Used) : Prop where
  share : ∀ oe ie f, f ≤ min oe ie → used oe ie f = (oe, ie)

/-- Conjecture (replace, no instance): when a face is present it is carried by face ports alone. -/
class FacesReplaceEdgePorts (used : Used) : Prop where
  replace : ∀ oe ie f, 0 < f → used oe ie f = (f, f)

/-- Additive faces do not fit on a node whose edges already use all `3 + 3` ports. -/
theorem additive_edges_full_leaves_no_face (used : Used) [h : FacesAreAdditive used]
    (f : Nat) (hf : 0 < f) : ¬ ((used 3 3 f).1 ≤ 3 ∧ (used 3 3 f).2 ≤ 3) := by
  rw [h.add]; simp only; omega

/-- The share and additive rules disagree wherever a face fits and is present. -/
theorem share_additive_incompatible (used : Used) [hs : FacesShareEdgePorts used]
    [ha : FacesAreAdditive used] (oe ie f : Nat) (hf : 0 < f) (hfit : f ≤ min oe ie) : False := by
  have h1 := hs.share oe ie f hfit
  have h2 := ha.add oe ie f
  rw [h1] at h2
  have := congrArg Prod.fst h2
  simp only at this
  omega

/-- An additive face adds equally to out and in, so out = in is preserved. -/
theorem additive_preserves_balance (used : Used) [h : FacesAreAdditive used] (oe ie f : Nat)
    (hb : oe = ie) : (used oe ie f).1 = (used oe ie f).2 := by
  rw [h.add]; simp only; omega

end QOU.Nuclear.OrientedCyclePortUse
