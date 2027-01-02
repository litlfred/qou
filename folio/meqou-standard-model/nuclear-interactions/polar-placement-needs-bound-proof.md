The idea is that from any site one can step to a neighbour that is further along the axis and no further from it.

Take a site $(x,y,z)$. Move $z$ by one away from $\tfrac12$, which makes $(2z-1)^2$ strictly larger. Move $x$ by one towards $\tfrac12$ or across it: if $x \ge 1$ go to $x - 1$, if $x \le 0$ go to $x + 1$. In both cases $(2x-1)^2$ does not grow. The new point is again in the lattice, because $x + y + z$ changes by an even number, and it is a nearest neighbour. So every site has a neighbour with a strictly smaller $k$.

(a) Among the occupied sites take one with the least $k$. Its neighbour just found has a smaller $k$, so it is not occupied, and it is a candidate. The chosen site has $k$ at most that of this candidate, hence smaller than that of every occupied site. A least candidate exists because only finitely many sites touch a finite set. So the rule never stops.

(b) By (a) the values of $k$ along the added sites are strictly decreasing integers. After $n$ further steps the value has dropped by at least $n$. But $k \ge -2\bigl((2x-1)^2 + (2y-1)^2 + (2z-1)^2\bigr)$, so the distance grows without bound.

(c) Each of the three squares appears twice with coefficient $1$ and once with coefficient $-2$.
