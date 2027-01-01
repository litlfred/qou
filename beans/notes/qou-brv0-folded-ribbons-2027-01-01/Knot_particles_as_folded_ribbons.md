# Knot particles as ribbons on Bring's surface

Take a triangle and walk in through one edge. There are two ways out, left and right. Let σ₀ be the left turn and σ₁⁻¹ the right turn. Then a braid word on three strands is a walk, and the triangles it crosses are its ribbon.

Closed: 25 triangles, 5 rounds of the word.

## Muon

σ₀⁴σ₁⁻¹, four left turns and a right turn.\
Five rounds of the word close into a ring of 25 triangles, one round for each side of the pentagon. The hole in the ring is exactly one pentagon with its 5 triangles. This is the ring with a central hole that you described.

**Figure 1.** Bring's surface unrolled into the hyperbolic plane. Its 24 right-angled pentagons (grey) are each cut into 5 triangles with angles 72°, 45° and 45°, so five of them close exactly. The walk crosses one edge per crossing of the braid word. A blue triangle is a left turn, σ₀, and a red one is a right turn, σ₁⁻¹. An open dot marks the end of each round of the word. Two thick end edges are the same edge of the surface.

## The knot on the level 0 triangles

Level 0 cuts each triangle into four, so each pentagon has 5 × 4 facets. Three strands run along the ribbon. A left turn crosses the left two strands, and a right turn crosses the right two. So every crossing sits in the one facet at the corner the ribbon turns round.

(a) σ₀ crosses strands 1 and 2.

(b) σ₁⁻¹ crosses strands 2 and 3, the other way over.

(c) Cap and cup for σ₀.

(d) Cap and cup for σ₁⁻¹.

**Figure 2.** One step of the ribbon. The facet at the turning corner is shaded in two halves: the dark half is the cap, where two strands come in, and the pale half is the cup, where two go out. Left and right are as you walk, seen from outside the surface. In the Temperley–Lieb form of the skein relation a crossing is a mix of two pictures: cap then cup, as in (c) and (d), and three strands that run straight on. Placing the crossing in this facet is my choice.

**q = q₀ ≈ 1.110**

Smooth solid. All 24 pentagons as the skin of a solid with four tunnels. It never cuts itself, but the triangles are stretched.

Muon: 5 rounds of the word, 25 triangles. The ribbon closes on its first edge.

**Figure 3.** The same ribbon on four pictures of Bring's surface. Dark grey lines are the pentagons, pale lines the level 0 cut. The thick black bar is the starting edge, thin bars start the later rounds, and arrowheads show the direction. Strands of one colour are one closed curve. Press Fold it to watch the tetrahedra rise one step at a time, and Tetrahedra to switch them off and see the strands. The star solid shows the strands only. On the hyperboloid and the flat disc each triangle carries two lids: the cap above, and the paler cup below. The surface is see-through there so that both can be seen. Drag to turn it, or press and hold an arrow. Pinch with two fingers to change the size. The electron stays on one edge, so it has no ribbon here.

**What q changes.** The triangles on the surface are the tiling triangle, which is the same for every q. The tetrahedra take their shape from the paper’s q-tetrahedron, whose four faces are all the q-triangle: its cotangents are in the ratio 1 : q : 1/q. The three spirals on it have equal pitch and meet at the red point. As q grows, the top moves away from the middle and gets lower. Right turns use the mirror image. The cup is the mirror image of the cap in its triangle, and that is the tetrahedron for 1/q. This matches the paper, where the upper lid carries q and the lower lid 1/q.

**What is my choice.** The paper gives the q-triangle and its spirals. Standing its tetrahedron on the tiling triangle is my choice: I keep the position of the top relative to the three corners, and draw every height at half the full height so that they do not hide each other. The spirals are carried over the same way, so on the surface they are stretched. Putting the two lids on one triangle, instead of over a whole pentagon as in the paper, is also my choice. On the hyperboloid they stand straight up. In the flat disc they stand in true hyperbolic space, seen in its ball picture. Above q ≈ 1.618 the top leans out past the edge of its triangle.

**Figure 4.** One round of the word, laid flat. The angles are changed so that it fits without overlap. The numbers are the three strand positions. To close it into the knot, three cups open the strands before the start and three caps close them after the end, as in the pairing. Inside a crossing the order is the other way round: a cap closes two strands and then a cup opens two new ones. On the surface the ribbon may need several rounds to close, and then its strands close up the word repeated that many times.

## Can the folding be proved now?

### Yes: the word decides the strip

On any closed surface cut into triangles, these turns obey the braid relation. Both σ₀σ₁σ₀ and σ₁σ₀σ₁ simply turn an edge round. So two words for the same braid end on the same edge, with no cost to minimise and no centre to choose. This is proved in Lean, for every such surface.

### Few strips per particle

Up to the 120 rotations of the surface there are only three kinds of first edge. The photon letter and the proton have one strip each. The muon and the tau have two. The muon's other strip needs 12 rounds, crosses itself, and goes round a handle.

### Antiparticle: the same strip, backwards

Taking the mirror image of a word and walking the other way exchanges left and right turns. For every particle here that gives the same strip with the colours exchanged.

**The volume.** Thicken a closed strip and it becomes a solid ring with one hole, or a ball when the hole closes up. So each strip drawn here has at most one hole, where the flat version below had up to 9.

**What the strip does not see.** A full twist moves nothing. So the neutrino's twist and the electron have to be carried by the framing, not by the path. The strip also does not show the knot itself: you read that from the word, not from the picture.

## Why 5 rounds for the muon and 2 for the proton

### Muon: the sides of the pentagon

Four pentagons meet at each corner. Because of that, one round of the muon word is a turn of a pentagon by one fifth, seen from another place. So it closes after exactly 5 rounds. With polygons of any other number of sides, still four at a corner, it would be that number.

### Tau: a half-turn

Two more left turns make one round a half-turn about a side. So the tau closes after 2 rounds, whatever the polygon.

### Proton: Bring's surface itself

In the hyperbolic plane two proton words do not close. On Bring's surface they do. Asking for this one closure turns the endless tiling into Bring's surface, or a smaller surface that Bring's covers.

### The muon's five rounds

(a) One round: four left turns, then one right turn. From dot to dot the ribbon has gone one fifth of the way round.

(b) Five rounds, numbered. Each round has one red triangle, and it lies on one side of the pentagon in the middle. Five sides, so five rounds.

**Figure 5.** The muon's five rounds in the hyperbolic plane. Blue is a left turn, red a right turn, and the black line is the path of the strip. Light and dark only tell one round from the next. After round 5 the strip is back on its first edge, facing the same way.

**How sure this is.** All three are proved in Lean with no gaps, for the strips drawn in Figure 1. The proofs are not in the paper. The names muon, tau and proton for these words are the paper's choice, so this explains the words and not yet the particles.

**Cap and cup on the tetrahedra.** A lid over a pentagon is five tetrahedra round one upright axis. Each tetrahedron has three pairs of opposite edges that could be the cap and the cup. Only one pair looks the same in a mirror: the axis and the rim edge opposite it. The axis is also the only edge that all five share. The other two pairs are mirror images, so choosing one also chooses a hand. This much is proved. That the axis really is the cap is still a reading. One path from lid to lid through a corner has the loop value q + 1/q as its resistance, but the six paths of a whole lid run side by side, so five tetrahedra do not multiply like five loops.

## The earlier flat version

These ribbons are folded in ordinary flat space, on regular tetrahedra. There the knot and the twist are real shapes, but the folding needs a cost that I chose.

Finished ribbon. Drag to turn it, or press “Fold it” to watch the choices one by one.

## Electron

The Hopf link, the closure of σ₀σ₁σ₀: two rings linked once.

16

triangles (8 + 8)

2

folds take the farther edge

6

folds are ties

10

tetrahedra: 3 right-hand, 4 left-hand, 3 both

4

holes in the volume

0, −1

half twists, ring by ring

**Figure 6.** The closed ribbon. Each triangle is lightly shaded, and its middle third is solid, from the edge where the ribbon folds in to the edge where it folds out. Follow the solid band to see the knot. A white gap marks the band that passes behind. The dark and medium tints are its two sides, so a change of tint shows it has turned over. Blue, red and grey only tell the rings apart. Press “Tetrahedra” to colour each triangle by its tetrahedron instead: blue for the right-hand rule, red for the left-hand rule. A black dot marks a fold that had to take the farther edge, and an open dot marks a tie. The small grey tetrahedron is the centre. While it folds, red shows the chosen exit.

## The volume in the flat version

### Vacuum: yes

With no knot imposed, the ribbon stays on one tetrahedron. That volume has no hole, so it shrinks to a point.

### Neutrino: yes

Its smallest ribbon sits on four tetrahedra hinged in a ring. The volume has one hole, and the ribbon goes round it once. The central tetrahedron is one of the four, so the hole is beside the centre, not at it.

### The others: not yet

Their volumes have 4 to 9 holes here, not one. In a single ring at level 0 there is no room for two strands side by side.

**Why twist needs a hole.** Two of these tetrahedra can only meet along an edge, and a ribbon uses each edge once. To cross a hinge and come back it must return another way, so there is a loop of tetrahedra. If there is no loop, the ribbon stays on one tetrahedron, where it is unknotted and untwisted. So every knotted or twisted ring needs at least one hole.

**Why more strands need subdivision.** In one unknotted ring of tetrahedra, each hinge has a single lane, so only one strand can go round. A closed braid with 2 strands (electron, trefoil, muon) needs each edge cut at least once, and one with 3 strands (figure-eight, proton) at least twice. Cutting every edge in half turns a tetrahedron into four smaller ones round a gap, which is the first step of the Sierpinski tetrahedron. Whether that is enough room is not checked.

Holes are counted with tetrahedra joined along edges, not at single corners. Reversing the direction of travel also exchanges the two hands, so the hand belongs to a ribbon with a direction.

## From Bring's surface to the sphere

**(a)** The central pentagon.

**(b)** Level 0, laid flat: 5 × 4 triangles.

**(c)** The band on Bring's surface.

**Figure 7.** Bring's surface over the sphere of an icosahedron. (a) One pentagon of the surface covers the five triangles round one corner of the icosahedron, once each. All five have the same orientation (grey arrows), so each spoke is the σ₀ edge of one triangle and the σ₁ edge of the next. (b) The whole sphere has 20 triangles: a cap of 5, a band of 10 and a cup of 5. Each fifth has 4 of them (shaded). (c) Bring's surface covers the sphere three times. Over the band the three sheets join into a single strip of 30 triangles that goes round three times before it closes (drawn as one line; the crossings belong to the drawing). That strip is the photon letter σ₀σ₁⁻¹ repeated 15 times.

**Two cuts of one surface.** This figure uses the coarser cut into 12 larger pentagons, with 60 triangles of angles 72°, 36° and 36°. It is the one that lies over the icosahedron. Figure 1 uses the finer cut into 24 right-angled pentagons, with 120 triangles. Walks work on both.

**Still a reading.** The paper notes that blowing up a point of a smooth curve changes nothing, so calling the pentagon's centre a blow-up point is not a result. Flat regular tetrahedra leave a gap of about 7.4° when five meet round an edge. The gap belongs to them, not to the surface.

## Right-hand and left-hand tetrahedra

**(a)** Right-hand rule: σ₁ sits on two opposite edges.

**(b)** Left-hand rule: σ₀ sits on two opposite edges.

**Figure 8.** The photon has four terms, 1, σ₀, σ₁ and σ₀σ₁⁻¹, so they can label the four corners of a tetrahedron. An edge is a single crossing when one corner is the other times that crossing. (a) With the photon's own fourth term, the edges from 1 to σ₁ and from σ₀σ₁⁻¹ to σ₀ are both σ₁. (b) Exchanging σ₀ and σ₁ gives the mirror image, and its fourth corner is the inverse σ₁σ₀⁻¹. Now the two opposite edges are both σ₀. These pairs are the candidates for the cup and the cap.

## Why the flat folding cannot be proved

### What follows

For any knot and twist that can be folded at all, a cheapest folding exists, because only finitely many ribbons lie below any given cost. The vacuum and hole statements above also have short proofs.

### What does not

The category sees only the knot and its twist. I found 17 different small ribbons that are all the neutrino's unknot with one full twist, so it gives all of them the same value. Picking one needs an extra cost. With distance from the centre as the cost, the smallest is unique up to rotation, but that cost is my choice.

## The rule alone tied no knot

I started it from 1,176 edges around the centre, always taking the nearest edge any fold offers. Every run ended circling the central tetrahedron, in a ring of 3 to 5 triangles. Random folds gave longer rings, none knotted.

## So the knot is a constraint

I fixed the knot type by hand, then searched for the closed ribbon whose fold edges are nearest the centre in total (sum of squared distances).

## The black dots are the price

A knotted ribbon must sometimes turn away from the centre to get around itself. Those are the steps where the rule and the knot disagree.

## What is chosen and what is checked

**Chosen for Figure 1:** σ₀ is the left turn and σ₁⁻¹ the right turn. The other choice gives the mirror picture. This is the classical map from three-strand braids to the modular group, used on Bring's triangles. The words for the muon, tau and Higgs boson are the paper's named choices.

**Chosen for the flat version:** the hand of a tetrahedron: curl from the edge the ribbon enters to the edge it leaves, and the thumb points into the tetrahedron for the right hand. The conjugate is the mirror image with the same direction. Triangles are the faces of the tetrahedron–octahedron packing (FCC). The centre is the middle of one tetrahedron. The ribbon may continue flat or fold by 70.5° or 109.5°, because your rule fixes the edge but not the fold. Distance stands in for the categorical action.

**Checked by computer:** the counts of tetrahedra and holes, the 60 triangles and the threefold band of Bring's surface, and the edge labels in Figure 8. No two triangles overlap, and SnapPy or linking numbers confirm each knot or link type. Right- and left-handedness match the paper's braid words.

**Not proved:** except for the neutrino, these are the best ribbons a random search found, not proven minima. Other ribbons may tie with them, so the twist counts are not predictions. "Near" and "far" also depend on which way round you travel.

**No photon here:** in the paper the photon is a sum of four braid words, not one knot, so it has no single ribbon.