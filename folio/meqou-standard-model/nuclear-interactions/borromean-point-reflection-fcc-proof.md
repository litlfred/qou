The reflection is a half turn inside each coordinate plane, which only slides an ellipse along itself. And it looks the same from every direction, so turning a copy changes nothing.

*Item 1.* Let $a$ and $b$ be the half-axes. In its own plane a point of an ellipse is $(a\cos t, b\sin t)$, and it travels in the direction $(-a\sin t, b\cos t)$. Changing the sign of both coordinates replaces $t$ by $t + \pi$. This is again a point of the same ellipse, and the direction there is the reflected direction. So each ellipse goes onto itself with its direction kept.

A half turn about a coordinate axis acts on the plane perpendicular to that axis in the same way, so that ellipse keeps its direction. In each of the other two planes it changes the sign of one coordinate only. This replaces $t$ by $-t$ or by $\pi - t$, and the ellipse is run through backwards. The third turn renames the coordinates cyclically, and the ellipses were placed in the same cyclic order, so it moves them on.

*Item 2.* Let $v$ touch $u$, and let $A$ be the turn of the copy at $u$. The reflection of that copy turns back, reflects, and turns again: it sends $v - u$ to $A(-A^{-1}(v - u))$. Since $A$ respects sums, this is $-(v - u)$, whatever $A$ is. So the image of $v$ is $u - (v - u) = 2u - v$, the opposite contact, and the assumption says that it lies in $S$. Every contact is therefore matched by the opposite one, and [contacts that run straight on put $S$ on $\Lambda$](#prop:straight-contacts-force-fcc).

*Item 3.* If $u, v \in \Lambda$ then $2u - v \in \Lambda$, and by the computation in item 2 this is the image of $v$ for every turn $A$. $\square$
