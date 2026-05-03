import Prelude hiding (cycle)

import Asserts (assert)

data Graph a = Graph [a] [(a, a)]
  deriving (Eq, Show)

data Adjacency a = Adj [(a, [a])]
  deriving (Eq, Show)

data Friendly a = Edge [(a, a)]
  deriving (Eq, Show)

k4 :: Graph Char
k4 = Graph ['a', 'b', 'c', 'd'] [('a', 'b'), ('b', 'c'), ('c', 'd'), ('d', 'a'), ('a', 'c'), ('b', 'd')]

graphG1 :: Graph Int
graphG1 =
  Graph
    [1,2,3,4,5,6,7,8]
    [(1,5),(1,6),(1,7),(2,5),(2,6),(2,8),(3,5),(3,7),(3,8),(4,6),(4,7),(4,8)]

graphH1 :: Graph Int
graphH1 =
  Graph
    [1,2,3,4,5,6,7,8]
    [(1,2),(1,4),(1,5),(6,2),(6,5),(6,7),(8,4),(8,5),(8,7),(3,2),(3,4),(3,7)]

-- problem 80
-- Convert a graph-term representation to an adjacency-list representation.
graphToAdj = undefined

-- problem 80
-- Convert an adjacency-list representation to a graph-term representation.
adjToGraph = undefined

-- problem 80
-- Convert a graph-term representation to a human-friendly representation.
graphToFri = undefined

-- problem 80
-- Convert a human-friendly representation to a graph-term representation.
friToGraph = undefined

-- problem 80
-- Convert an adjacency-list representation to a human-friendly representation.
adjToFri = undefined

-- problem 80
-- Convert a human-friendly representation to an adjacency-list representation.
friToAdj = undefined

-- problem 81
-- Find all acyclic paths between two given nodes.
paths = undefined

-- problem 82
-- Find all cycles starting at a given node.
cycle = undefined

-- problem 83
-- Construct all spanning trees of a graph.
spanningTree = undefined

-- problem 83
-- Determine whether a graph is a tree.
isTree = undefined

-- problem 83
-- Determine whether a graph is connected.
isConnected = undefined

-- problem 84
-- Construct a minimal spanning tree using Prim's algorithm.
prim = undefined

-- problem 85
-- Determine whether two graphs are isomorphic.
iso = undefined

-- problem 86
-- Determine the degree of a given node.
degree = undefined

-- problem 86
-- Sort the nodes of a graph according to decreasing degree.
sortByDegree = undefined

-- problem 86
-- Color the nodes of a graph so adjacent nodes have different colors.
kColor = undefined

-- problem 87
-- Generate a depth-first order graph traversal sequence.
depthFirst = undefined

-- problem 88
-- Split a graph into its connected components.
connectedComponents = undefined

-- problem 89
-- Determine whether a graph is bipartite.
bipartite = undefined

main :: IO ()
main = do
  assert
    "graphToAdj example"
    (Adj [('b', "cf"), ('c', "bf"), ('d', ""), ('f', "bck"), ('g', "h"), ('h', "g"), ('k', "f")])
    (graphToAdj (Graph ['b','c','d','f','g','h','k'] [('b','c'),('b','f'),('c','f'),('f','k'),('g','h')]))

  assert "paths 1 4" [[1,2,3,4],[1,3,4]] (paths 1 4 [(1,2),(2,3),(1,3),(3,4),(4,2),(5,6)])
  assert "paths 2 6" ([] :: [[Int]]) (paths 2 6 [(1,2),(2,3),(1,3),(3,4),(4,2),(5,6)])

  assert "cycle 2" [[2,3,4,2]] (cycle 2 [(1,2),(2,3),(1,3),(3,4),(4,2),(5,6)])
  assert "cycle 1" ([] :: [[Int]]) (cycle 1 [(1,2),(2,3),(1,3),(3,4),(4,2),(5,6)])

  assert "spanningTree k4 count" 16 (length (spanningTree k4 :: [Graph Char]))

  assert
    "prim example"
    [(1,2,12),(1,3,34),(2,4,55),(2,5,32)]
    (prim [1,2,3,4,5] [(1,2,12),(1,3,34),(1,5,78),(2,4,55),(2,5,32),(3,4,61),(3,5,44),(4,5,93)])

  assert "iso graphG1 graphH1" True (iso graphG1 graphH1)

  assert
    "kColor example"
    [('a',1),('b',2),('c',1),('d',2),('e',3),('f',2),('g',1),('h',3),('i',3),('j',2)]
    (kColor ['a','b','c','d','e','f','g','h','i','j'] [('a','b'),('a','e'),('a','f'),('b','c'),('b','g'),('c','d'),('c','h'),('d','e'),('d','i'),('e','j'),('f','h'),('f','i'),('g','i'),('g','j'),('h','j')])

  assert
    "depthFirst example"
    [1,2,3,4,5]
    (depthFirst ([1,2,3,4,5,6,7], [(1,2),(2,3),(1,4),(3,4),(5,2),(5,4),(6,7)]) 1)

  assert
    "connectedComponents example"
    [[1,2,3,4,5],[6,7]]
    (connectedComponents ([1,2,3,4,5,6,7], [(1,2),(2,3),(1,4),(3,4),(5,2),(5,4),(6,7)]))

  assert
    "bipartite true"
    True
    (bipartite ([1,2,3,4,5],[(1,2),(2,3),(1,4),(3,4),(5,2),(5,4)]))

  assert
    "bipartite false"
    False
    (bipartite ([1,2,3,4,5],[(1,2),(2,3),(1,4),(3,4),(5,2),(5,4),(1,3)]))
