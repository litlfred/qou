The blocks of the word hang together by single crossings. We colour the blocks one after the
other, and each new block gets one of its three colours for free from the block before it.

**One block.** Suppose that at some level of a block all three strands are coloured. At the next
crossing below, the overstrand keeps its colour, and the understrand arrives coloured, so by the rule
it leaves coloured. The third strand does not change. So all three strands are coloured at the next
level, and in the same way at the level above. Three coloured strands at one level therefore
colour the whole block.

**From one block to the next.** Block $k$ acts on the places $3k, 3k+1, 3k+2$, and the crossing between
the blocks $k$ and $k+1$ acts on $3k+2$ and $3k+3$. Let block $k$ be coloured. Apart from the
block itself, this crossing is the only one that touches the place $3k+2$. So we can follow the strand
at this place from the bottom of block $k$ down to the crossing, and from the top of the block
upwards, around the closure, and to the crossing from below. On both ways it is coloured.

- If the crossing is $\sigma$, its overstrand arrives from above at the place $3k+2$ and leaves at the
  place $3k+3$. So it is coloured, and it enters block $k+1$ at the top.
- If the crossing is $\sigma^{-1}$, its overstrand comes from above at the place $3k+3$ and leaves
  at the place $3k+2$, where we have just coloured it from below. Follow it upwards from the
  crossing, around the closure and to the bottom of block $k+1$. Nothing else touches the place
  $3k+3$ on this way.

In both cases one strand of block $k+1$ is coloured at the top or at the bottom of the block. Colour the
other two strands at the same level as well. Then the whole block is coloured.

**Count.** The first block takes three arcs and each further block takes at most two more, which is
at most $3 + 2(A-1) = 2A+1$. Outside its block a strand runs, around the closure, from the bottom or the top of the
block to the crossings next to the block, and it keeps its colour. So the whole diagram is coloured. This proves part 1.

**Part 2.** The least number of arcs from which the rule colours a diagram, over all diagrams of a
link, is its Wirtinger number. It is equal to the bridge number, by a theorem of Blair, Kjuchukova,
Velazquez and Villanueva \cite[Thm. 1.3]{blair-kjuchukova-velazquez-villanueva2020}. The idea is to read the order in which the arcs
are coloured as a height: an arc that is coloured later lies lower, so only the first arcs carry a maximum.
With part 1, $b(L) \le 2A+1$. $\square$
