# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Intrinsic recognition of Koprowski–Lewis hyperrook placements (§5.3)

## Original statement

    For every integer $k\ge 1$ and every ordered pair $(A,B)$ of binary $(k+1)\times k$ faces, is $(A,B)$ a hyperrook placement if and only if each face has exactly one $1$ in every column and at most one $1$ in every row, and the directed graph on the rows defined below is acyclic?

## Source or original work

    Brandon Koprowski and Joel Brewster Lewis ask for an intrinsic description of hyperrook placements in §5.3 of Enumeration of Nondegenerate 2 × (k + 1) × k Hypermatrices, arXiv:2602.22129v1, p. 29. The question is recalled here in the form of an acyclicity criterion.

## Definitions and assumptions

    Index the rows by $1,\ldots,k+1$ and the columns by $1,\ldots,k$. In the standard pair $(E_1,E_2)$, column $j$ contains a $1$ in row $j$ of $E_1$ and a $1$ in row $j+1$ of $E_2$. All other entries are zero. A hyperrook placement is obtained from this pair by applying the same row permutation to both faces and the same column permutation to both faces, with the order of the faces fixed.
    
    The graph has one vertex for each row. It has an arc $r\to s$ when some column $j$ satisfies $A_{rj}=B_{sj}=1$. Acyclicity excludes every nonempty closed directed walk, including a loop $r\to r$.
