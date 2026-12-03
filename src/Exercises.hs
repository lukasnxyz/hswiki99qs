-- Implement the exercises here. The data types below are shared with the runner.
module Exercises where

import Prelude hiding (cycle, undefined)
import ExerciseStub (undefined)

data NestedList a = Elem a | List [NestedList a]
  deriving (Eq, Show)

data ListItem a = Single a | Multiple Int a
  deriving (Eq, Show)

data Tree a = Empty | Branch a (Tree a) (Tree a)
  deriving (Eq, Ord, Show)

data MultiwayTree a = Node a [MultiwayTree a]
  deriving (Eq, Show)

data Lisp = Atom Char | SList [Lisp]
  deriving (Eq, Show)

data Graph a = Graph [a] [(a, a)]
  deriving (Eq, Show)

newtype Adjacency a = Adj [(a, [a])]
  deriving (Eq, Show)

data Friendly a = Edge a a | Isolated a
  deriving (Eq, Ord, Show)

type Coord = (Int, Int)
data Site = Site { siteCoords :: [Coord], siteLen :: Int }
  deriving (Eq, Show)

data Crossword = Crossword
  { cwWords :: [String]
  , cwSites :: [Site]
  , cwFixed :: [(Coord, Char)]
  }
  deriving (Eq, Show)

-- https://wiki.haskell.org/index.php?title=99_questions/1_to_10

-- 1. Find the last element of a nonempty list.
myLast :: [a] -> a
myLast [x] = x
myLast (x:xs) = myLast xs
myLast [] = error "Empyt list!"

-- 2. Find the penultimate element of a list with at least two elements.
myButLast = undefined

-- 3. Find the element at a valid one-based list index.
elementAt = undefined

-- 4. Count the elements of a list.
myLength = undefined

-- 5. Reverse a list.
myReverse = undefined

-- 6. Check whether a list reads the same in both directions.
isPalindrome = undefined

-- 7. Flatten a nested list in left-to-right order.
flatten = undefined

-- 8. Collapse each run of equal consecutive elements to one element.
compress = undefined

-- 9. Group consecutive equal elements into sublists.
pack = undefined

-- 10. Encode each run as its length and element.
encode = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/11_to_20

-- 11. Run-length encode a list using Single for one element and Multiple otherwise.
encodeModified = undefined

-- 12. Expand a list encoded using Single and Multiple.
decodeModified = undefined

-- 13. Produce the modified run-length encoding without first grouping the elements.
encodeDirect = undefined

-- 14. Duplicate every element of a list.
dupli = undefined

-- 15. Repeat each element of a list the given number of times.
repli = undefined

-- 16. Remove every Nth element, counting from one.
dropEvery = undefined

-- 17. Split a list after the given number of elements.
split = undefined

-- 18. Extract the inclusive slice between two one-based indices.
slice = undefined

-- 19. Rotate a list left by N places, or right when N is negative.
rotate = undefined

-- 20. Return the element at a one-based index and the remaining list. Index comes first.
removeAt = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/21_to_28

-- 21. Insert an element at a one-based position in a list.
insertAt = undefined

-- 22. List the integers between the two inclusive endpoints.
range = undefined

-- 23. In IO, draw the given number of elements without replacement.
rnd_select = undefined

-- 24. In IO, draw N distinct integers from 1 through M.
diff_select = undefined

-- 25. In IO, shuffle the elements of a list.
rnd_permu = undefined

-- 26. Choose K elements in input order in every possible way.
combinations = undefined

-- 27. Partition into groups of the requested sizes. Equal-sized group positions are distinct.
group = undefined

-- 28. Sort sublists by increasing length.
lsort = undefined

-- 28. Sort sublists by increasing frequency of their length.
lfsort = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/31_to_41

-- 31. Determine whether an integer is prime.
isPrime = undefined

-- 32. Find the nonnegative greatest common divisor using Euclid's algorithm.
myGCD = undefined

-- 33. Check whether two integers have greatest common divisor one.
coprime = undefined

-- 34. Count positive integers below M that are coprime to M. Use phi(1) = 1.
totient = undefined

-- 35. List the prime factors of a positive integer in ascending order, with repeats.
primeFactors = undefined

-- 36. List each prime factor and its multiplicity in ascending prime order.
prime_factors_mult = undefined

-- 37. Calculate the totient using prime factors and their multiplicities.
phi = undefined

-- 38 Compare the two totient algorithms. The wiki calls for a manual comparison.

-- 39. List the primes from the lower to the upper bound, inclusive.
primesR = undefined

-- 40. Find the prime pair summing to an even integer greater than two. Try the smallest prime first.
goldbach = undefined

-- 41. Find Goldbach pairs for the eligible even integers in an inclusive range.
goldbachList = undefined

-- 41. Filter those pairs to primes strictly above the supplied limit.
goldbachList' = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/46_to_50

-- 46. Compute logical conjunction.
and' = undefined

-- 46. Compute logical disjunction.
or' = undefined

-- 46. Negate logical conjunction.
nand' = undefined

-- 46. Negate logical disjunction.
nor' = undefined

-- 46. Check whether exactly one operand is true.
xor' = undefined

-- 46. Compute logical implication from the first operand to the second.
impl' = undefined

-- 46. Check whether the two operands have equal truth values.
equ' = undefined

-- 46. Return the two-variable truth table as triples, with True before False.
table = undefined

-- 47. Return the same truth table for an expression using infix operators.
table2 = undefined

-- 48. Return (inputs, result) rows for an N-variable truth table, with True before False.
tablen = undefined

-- 49. Generate the reflected binary Gray code of the given width.
gray = undefined

-- 50. Return (symbol, bit string) pairs for a minimum-cost Huffman code.
huffman = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/54A_to_60

-- 54A The Tree data type guarantees that its values have binary tree structure.

-- 55. Generate all completely balanced trees of the given node count, labeled x.
cbalTree = undefined

-- 56. Check whether the left and right tree shapes mirror one another.
symmetric = undefined

-- 57. Build a binary search tree by inserting keys in the given order.
construct = undefined

-- 58. Generate all symmetric, completely balanced trees of the given size, labeled x.
symCbalTrees = undefined

-- 59. Generate all height-balanced trees given a node label and height. Empty has height zero.
hbalTree = undefined

-- 60. Find the minimum node count for a height-balanced tree of the given height.
minNodes = undefined

-- 60. Find the maximum height of a height-balanced tree with the given node count.
maxHeight = undefined

-- 60. Generate all height-balanced trees given a node label and node count.
hbalTreeNodes = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/61_to_69

-- 61. Count leaves in a binary tree.
countLeaves = undefined

-- 61A. Collect leaves from left to right.
leaves = undefined

-- 62. Collect internal nodes in preorder.
internals = undefined

-- 62B. Collect the nodes at a given level from left to right. The root is at level one.
atLevel = undefined

-- 63. Build a complete tree of the given size, labeled x, filling the last level from the left.
completeBinaryTree = undefined

-- 63. Check whether a tree is complete.
isCompleteBinaryTree = undefined

-- 64. Assign (column, row) coordinates with columns in inorder and rows from depth, starting at one.
layout = undefined

-- 65. Lay out a binary tree with equal horizontal steps at each depth, halving at each level.
layout65 = undefined

-- 66. Lay out a binary tree compactly by bringing subtrees as close as possible without overlap.
layout66 = undefined

-- 67A. Write a binary tree as a string such as x(y,a(,b)). Empty is the empty string.
treeToString = undefined

-- 67A. Parse the parenthesized tree notation, returning a tree in Maybe.
stringToTree = undefined

-- 68. Return node labels in preorder.
treeToPreorder = undefined

-- 68. Return node labels in inorder.
treeToInorder = undefined

-- 68. Reconstruct a tree with distinct labels from preorder and inorder, returning it in Maybe.
preInTree = undefined

-- 69. Read one binary tree from a dotstring and return it with the unconsumed suffix.
ds2tree = undefined

-- 69. Write a binary tree in preorder using dots for empty children.
tree2ds = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/70B_to_73

-- 70B The MultiwayTree data type guarantees that its values have multiway tree structure.

-- 70C. Count nodes in a multiway tree.
nnodes = undefined

-- 70. Parse a multiway tree from preorder text with ^ marking each return to the parent.
stringToMultiwayTree = undefined

-- 70. Write a multiway tree in the caret notation.
multiwayTreeToString = undefined

-- 71. Sum the depths of all nodes in a multiway tree, with the root at depth zero.
ipl = undefined

-- 72. Return multiway tree labels in left-to-right postorder.
bottom_up = undefined

-- 73. Represent a multiway tree as a Lisp expression with bare atoms for leaves.
lisp = undefined

-- 73. Render the result of a tree-to-Lisp conversion as a string, as in display lisp tree.
display = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/80_to_89

-- 80. Convert an undirected Graph to an Adjacency list, retaining isolated vertices.
graphToAdj = undefined

-- 80. Convert an Adjacency list to an undirected Graph with one copy of each edge.
adjToGraph = undefined

-- 80. Convert an undirected Graph to Friendly items representing edges and isolated vertices.
graphToFri = undefined

-- 80. Convert Friendly items to an undirected Graph, deduplicating edges.
friToGraph = undefined

-- 80. Convert an Adjacency list to Friendly items.
adjToFri = undefined

-- 80. Convert Friendly items to an Adjacency list, deduplicating neighbors.
friToAdj = undefined

-- 81. Find all simple directed paths between two nodes from a list of arcs.
paths = undefined

-- 82. Find all simple directed cycles beginning and ending at the specified node.
cycle = undefined

-- 83. Generate all spanning trees of an undirected Graph.
spanningTree = undefined

-- 83. Check whether an undirected Graph is a tree.
isTree = undefined

-- 83. Check whether every vertex in an undirected Graph is reachable from every other vertex.
isConnected = undefined

-- 84. Given vertices and weighted edge triples, find a minimum spanning tree using Prim's algorithm.
prim = undefined

-- 85. Check whether two undirected graphs are isomorphic.
iso = undefined

-- 86. Given a Graph followed by a vertex, count its incident edges.
degree = undefined

-- 86. Return vertices of a Graph in descending degree order.
sortByDegree = undefined

-- 86. Given vertices and edges, return (vertex, color) pairs using Welsh-Powell coloring.
kColor = undefined

-- 87. Traverse from a vertex depth first, trying neighbors in the supplied edge order.
-- The first argument is a (vertices, edges) pair.
depthFirst = undefined

-- 88. Partition a (vertices, edges) pair into connected components.
connectedComponents = undefined

-- 89. Check whether a (vertices, edges) pair can be colored with two colors.
bipartite = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/90_to_94

-- 90. List all non-attacking placements as one-based row positions in column order.
queens = undefined

-- 91. Given board size followed by two coordinates, check if the knight move is legal.
jump = undefined

-- 91. Find knight tours of an N by N board ending at the given coordinate.
knightsTo = undefined

-- 91. Find knight tours of an N by N board that can return to their starting square.
closedKnights = undefined

-- 92. Given edges on vertices numbered 1 to N, return graceful labelings in vertex order.
-- A graceful labeling uses labels 1 to N and distinct edge differences.
vonKoch = undefined

-- 93. Insert arithmetic operators and one equals sign without reordering numbers. Use rational division.
puzzle = undefined

-- 94. Generate one representative per isomorphism class of K-regular simple graphs with N vertices.
regular = undefined

-- https://wiki.haskell.org/index.php?title=99_questions/95_to_99

-- 95. Spell the digits of a nonnegative integer as hyphen-separated words.
fullWords = undefined

-- 96. Check identifier syntax. Start with a letter, then letters/digits or single internal hyphens.
identifier = undefined

-- 97. Solve a 9 by 9 Sudoku given as rows of digits with zero for blanks.
sudoku = undefined

-- 98. Solve a nonogram from row and column clues and render it in the wiki's text format.
nonogram = undefined

-- 99. Read crossword words, sites and fixed letters with one-based (row, column) coordinates.
readCrossword = undefined

-- 99. Fill crossword sites, returning each solution as a list of (coordinate, letter) placements.
solve = undefined
