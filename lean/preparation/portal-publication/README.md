# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Graphs versus random walks (Kaygorodov–Martín González–Viruel, Question 26)

## Original statement

    Let $G=(V,E)$ be a finite connected simple undirected graph with at least two vertices. Write $a_{ij}$ for its adjacency matrix entries and $d_i=\deg_G(i)$ for its vertex degrees. On the real vector space with basis $(e_i)_{i\in V}$, define the two evolution algebras by
    $$e_i e_j=0\quad(i\ne j),\qquad e_i^2=\sum_{j\in V}a_{ij}e_j\quad\text{in }A(G),$$
    $$e_i e_j=0\quad(i\ne j),\qquad e_i^2=\sum_{j\in V}\frac{a_{ij}}{d_i}e_j\quad\text{in }A_{RW}(G).$$
    Both products extend bilinearly. Prove that
    $$A(G)\cong A_{RW}(G)\quad\Longleftrightarrow\quad G\text{ is regular or biregular}.$$
    Isomorphism means a real linear bijection preserving multiplication. Regularity means all vertices have the same degree. Biregularity means that the vertex set is partitioned into two nonempty disjoint sets, every edge joins the two sets, and the degree is constant on each of the sets.

## Source or original work

    Ivan Kaygorodov, Cándido Martín González and Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (15 October 2026), §2.2.4, Question 26, printed p. 24. This restates the isomorphism equivalence in Cadavid, Rodiño Montoya and Rodríguez, arXiv:1710.10516v2 (30 December 2018), Conjecture 1, in the real simple connected graph setting of §§1.1–1.2.

## Definitions and assumptions

    Real coefficients; finite, connected, nontrivial, simple undirected graphs. In the source of the conjecture, connectivity is defined using paths of positive length between any pair of vertices, including a vertex and itself. The explicit nontriviality condition ensures that all degrees are positive, as required by the random-walk product. Adjacency matrices of arbitrary rank are allowed.
