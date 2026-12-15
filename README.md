# The arithmetic centroid stays on the original line during a vertex move

## Original statement

Let $v$ be a vertex of a labelled planar polygon with $n\ge3$ vertices and $m$ its arithmetic centroid, with $v\ne m$. Move $v$ to $v+ts(m-v)$, where $s$ is any real number and $0\le t\le1$, keeping every other vertex fixed. At every such time the new arithmetic centroid lies on the original line through $v$ and $m$.

## Source or original work

The Open Problems Project records this observation in Steve Gray’s problem. Joseph O’Rourke and Gray revised the entry in August 2005.

## Definitions and assumptions

The centroid is the arithmetic mean of all labelled vertices. The motion may extend beyond the initial centroid. No simplicity or orientation condition is imposed.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Transforming Polygons via Vertex-Centroid Moves

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000060

File SHA-256: de6c9393805a731038c2c9741f842c07c0da5f3eead719076bd38199c377426b

Problem 60, Partial and Related Results, motion of the arithmetic centroid

Let $v(t)$ and $m(t)$ be the positions of
the moving vertex and centroid as a function of time $t$,
where $t$ runs from $0$ to $1$ during the vertex translation.
Let $L$ be the line containing $v(0) m(0)$.
As $v(t)$ moves on $L$, $m(t)$ remains on $L$.
