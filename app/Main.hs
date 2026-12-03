{-# OPTIONS_GHC -F -pgmF scripts/enable-type-checks #-}
module Main (main) where

import Checks (Exercise, awaitingType, equal, equalIO, exercise, runExercises)
import Data.Char (isDigit, isSpace)
import Data.List (group, isPrefixOf, nub, permutations, sort, sortOn, tails)
import qualified Exercises as E
-- @requires NestedList
import Exercises (NestedList(..))
-- @end
-- @requires ListItem
import Exercises (ListItem(..))
-- @end
-- @requires Tree
import Exercises (Tree(..))
-- @end
-- @requires MultiwayTree
import Exercises (MultiwayTree(..))
-- @end
-- @requires Lisp
import Exercises (Lisp(..))
-- @end
-- @requires Graph
import Exercises (Graph(..))
-- @end
-- @requires Adjacency
import Exercises (Adjacency(..))
-- @end
-- @requires Friendly
import Exercises (Friendly(..))
-- @end
-- @requires Crossword Site
import Exercises (Crossword(..), Site(..))
-- @end
import Text.ParserCombinators.ReadP
  (ReadP, between, chainl1, char, eof, munch1, readP_to_S, skipSpaces, string, (+++))

default (Int)

main :: IO ()
main = runExercises (lists ++ arithmetic ++ logic ++ binaryTrees ++ multiwayTrees ++ graphs ++ puzzles)

lists :: [Exercise]
lists =
  [ exercise "1 myLast" E.myLast $ \f ->
      [equal "list and singleton" ('d', 'x') (f "abcd", f "x")]
  , exercise "2 myButLast" E.myButLast $ \f ->
      [equal "alphabet and pair" ('y', 'a') (f ['a'..'z'], f "ab")]
  , exercise "3 elementAt" E.elementAt $ \f ->
      [equal "one-based positions" "hel" [f "haskell" 1, f "haskell" 5, f "haskell" 7]]
  , exercise "4 myLength" E.myLength $ \f ->
      [equal "empty and nonempty" [0, 13] (map f ["", "Hello, world!"])]
  , exercise "5 myReverse" E.myReverse $ \f ->
      [equal "empty and nonempty" ["", "dcba"] (map f ["", "abcd"])]
  , exercise "6 isPalindrome" E.isPalindrome $ \f ->
      [equal "positive and negative cases" [True, True, True, False]
        (map f ["", "abba", "madamimadam", "abca"])]
-- @requires NestedList
  , exercise "7 flatten" E.flatten $ \f ->
      [equal "nested and empty sublists" "abcd"
        (f (List [Elem 'a', List [], List [Elem 'b', List [Elem 'c']], Elem 'd']))]
-- @end
  , exercise "8 compress" E.compress $ \f ->
      [equal "consecutive runs" ["abcade", ""] (map f [runsInput, ""])]
  , exercise "9 pack" E.pack $ \f ->
      [equal "consecutive runs" ["aaaa", "b", "cc", "aa", "d", "eeee"] (f runsInput)]
  , exercise "10 encode" E.encode $ \f ->
      [equal "run lengths and elements" [(4,'a'),(1,'b'),(2,'c'),(2,'a'),(1,'d'),(4,'e')] (f runsInput)]
-- @requires ListItem
  , exercise "11 encodeModified" E.encodeModified $ \f ->
      [equal "singletons and runs" encodedRuns (f runsInput)]
-- @end
-- @requires ListItem
  , exercise "12 decodeModified" E.decodeModified $ \f ->
      [equal "decode a mixture of runs" runsInput (f encodedRuns)]
-- @end
-- @requires ListItem
  , exercise "13 encodeDirect" E.encodeDirect $ \f ->
      [equal "singletons and runs" encodedRuns (f runsInput)]
-- @end
  , exercise "14 dupli" E.dupli $ \f ->
      [equal "duplicate each element" "aabbcc" (f "abc")]
  , exercise "15 repli" E.repli $ \f ->
      [equal "repeat each element" ("aaabbbccc", "") (f "abc" 3, f "abc" 0)]
  , exercise "16 dropEvery" E.dropEvery $ \f ->
      [equal "drop third and drop all" ("abdeghk", "") (f "abcdefghik" 3, f "abc" 1)]
  , exercise "17 split" E.split $ \f ->
      [equal "split inside the list and at its start" (("abc","defghik"),("","abc"))
        (f "abcdefghik" 3, f "abc" 0)]
  , exercise "18 slice" E.slice $ \f ->
      [equal "inclusive endpoints" ("cdefg", "a") (f "abcdefghik" 3 7, f "abc" 1 1)]
  , exercise "19 rotate" E.rotate $ \f ->
      [equal "left, right and wrapped" ["defghabc","ghabcdef","bcda"]
        [f "abcdefgh" 3, f "abcdefgh" (-2), f "abcd" 5]]
  , exercise "20 removeAt" E.removeAt $ \f ->
      [equal "remove at the middle and end" (('b',"acd"),('c',"ab")) (f 2 "abcd", f 3 "abc")]
  , exercise "21 insertAt" E.insertAt $ \f ->
      [equal "insert in the middle and at the end" ("aXbcd","abcX")
        (f 'X' "abcd" 2, f 'X' "abc" 4)]
  , exercise "22 range" E.range $ \f ->
      [equal "inclusive endpoints and singleton" ([4..9], [4]) (f 4 9, f 4 4)]
  , exercise "23 rnd_select" E.rnd_select $ \f ->
      [ equalIO "draw three distinct input elements" True (validSelection 3 "abcdefgh" <$> f "abcdefgh" 3)
      , equalIO "all positions are reachable, preserving repeated values" "aabc" (sort <$> f "abca" 4)
      ]
  , exercise "24 diff_select" E.diff_select $ \f ->
      [ equalIO "draw six distinct numbers in range" True (validSelection 6 [1..49] <$> f 6 49)
      , equalIO "drawing the whole population" [1..8] (sort <$> f 8 8)
      ]
  , exercise "25 rnd_permu" E.rnd_permu $ \f ->
      [equalIO "preserve all occurrences" "aabcdf" (sort <$> f "fabacd")]
  , exercise "26 combinations" E.combinations $ \f ->
      [ equal "all three-element combinations"
          ["abc","abd","abe","abf","acd","ace","acf","ade","adf","aef",
           "bcd","bce","bcf","bde","bdf","bef","cde","cdf","cef","def"]
          (sort (f 3 "abcdef"))
      , equal "zero elements" [""] (f 0 "abc")
      ]
  , exercise "27 group" E.group $ \f ->
      [equal "all 2+3+4 partitions" True (validGrouping 1260 [2,3,4] names (f [2,3,4] names))
      ,equal "all 2+2+5 partitions" True (validGrouping 756 [2,2,5] names (f [2,2,5] names))]
  , exercise "28 lsort" E.lsort $ \f ->
      [equal "length order and contents" True (orderedPermutation length wordsByLength (f wordsByLength))]
  , exercise "28 lfsort" E.lfsort $ \f ->
      [equal "length frequency order and contents" True
        (orderedPermutation (\word -> length (filter ((== length word) . length) wordsByLength))
          wordsByLength (f wordsByLength))]
  ]
  where
    names = ["aldo","beat","carla","david","evi","flip","gary","hugo","ida"]
    wordsByLength = ["abc","de","fgh","de","ijkl","mn","o"]

runsInput :: String
runsInput = "aaaabccaadeeee"

-- @requires ListItem
encodedRuns :: [ListItem Char]
encodedRuns = [Multiple 4 'a',Single 'b',Multiple 2 'c',Multiple 2 'a',Single 'd',Multiple 4 'e']

-- @end
validSelection :: Eq a => Int -> [a] -> [a] -> Bool
validSelection n population draw = length draw == n && length (nub draw) == n && all (`elem` population) draw

validGrouping :: Ord a => Int -> [Int] -> [a] -> [[[a]]] -> Bool
validGrouping count sizes population partitions =
  length partitions == count
    && all (\groups -> map length groups == sizes && sort (concat groups) == sort population) partitions
    && length (nub (map (map sort) partitions)) == count

orderedPermutation :: (Ord a, Ord b) => (a -> b) -> [a] -> [a] -> Bool
orderedPermutation key before after = sort before == sort after && map key after == sort (map key after)

arithmetic :: [Exercise]
arithmetic =
  [ exercise "31 isPrime" E.isPrime $ \f ->
      [equal "nonprimes, small primes and composites" [False,False,True,True,False,True]
        (map f [-5,1,2,7,49,97])]
  , exercise "32 myGCD" E.myGCD $ \f ->
      [equal "positive, negative and zero" [9,3,3,8] [f 36 63, f (-3) (-6), f (-3) 6, f 0 8]]
  , exercise "33 coprime" E.coprime $ \f ->
      [equal "coprime and common divisor" (True,False) (f 35 64, f 21 35)]
  , exercise "34 totient" E.totient $ \f ->
      [equal "one, composite and prime" [1,4,12] (map f [1,10,13])]
  , exercise "35 primeFactors" E.primeFactors $ \f ->
      [equal "repeated factors and prime" [[3,3,5,7],[13]] (map f [315,13])]
  , exercise "36 prime_factors_mult" E.prime_factors_mult $ \f ->
      [equal "multiplicities" [[(3,2),(5,1),(7,1)],[(2,4)]] (map f [315,16])]
  , exercise "37 phi" E.phi $ \f ->
      [equal "one, prime power and mixed factors" [1,8,144] (map f [1,16,315])]
  , exercise "39 primesR" E.primesR $ \f ->
      [equal "range and inclusive prime endpoints" ([11,13,17,19],[2,3])
        (f 10 20, f 2 3)]
  , exercise "40 goldbach" E.goldbach $ \f ->
      [equal "smallest-prime pair" [(5,23),(2,2),(3,3)] (map f [28,4,6])]
  , exercise "41 goldbachList" E.goldbachList $ \f ->
      [equal "even integers in the range" [(3,7),(5,7),(3,11),(3,13),(5,13),(3,17)] (f 9 20)]
  , exercise "41 goldbachList'" E.goldbachList' $ \f ->
      [ equal "wiki lower bound" [(73,919),(61,1321),(67,1789),(61,1867)] (f 4 2000 50)
      , equal "strict lower bound" [(5,7)] (f 10 14 3)
      ]
  ]

logic :: [Exercise]
logic =
  [ exercise "46 and'" E.and' $ \f -> operatorChecks [True,False,False,False] f
  , exercise "46 or'" E.or' $ \f -> operatorChecks [True,True,True,False] f
  , exercise "46 nand'" E.nand' $ \f -> operatorChecks [False,True,True,True] f
  , exercise "46 nor'" E.nor' $ \f -> operatorChecks [False,False,False,True] f
  , exercise "46 xor'" E.xor' $ \f -> operatorChecks [False,True,True,False] f
  , exercise "46 impl'" E.impl' $ \f -> operatorChecks [True,False,True,True] f
  , exercise "46 equ'" E.equ' $ \f -> operatorChecks [True,False,False,True] f
  , exercise "46 table" E.table $ \f ->
      [equal "conjunction table" [(a,b,a && b) | (a,b) <- booleanPairs] (f (&&))]
  , exercise "47 table2" E.table2 $ \f ->
      [equal "implication table" [(a,b,not a || b) | (a,b) <- booleanPairs] (f (\a b -> not a || b))]
  , exercise "48 tablen" E.tablen $ \f ->
      [equal "three variables" [(bs, or bs) | bs <- sequence (replicate 3 [True,False])] (f 3 (or :: [Bool] -> Bool))]
  , exercise "49 gray" E.gray $ \f ->
      [equal "one and three bits" (["0","1"],["000","001","011","010","110","111","101","100"])
        (f 1, f 3)]
  , exercise "50 huffman" E.huffman $ \f ->
      [equal "prefix-free binary code with optimal cost" True (validHuffman weights (f weights))]
  ]
  where
    operatorChecks expected f = [equal "all four boolean pairs" expected (map (uncurry f) booleanPairs)]
    weights = [('a',45),('b',13),('c',12),('d',16),('e',9),('f',5)]

booleanPairs :: [(Bool, Bool)]
booleanPairs = [(a,b) | a <- [True,False], b <- [True,False]]

validHuffman :: (Ord a, Num n, Eq n) => [(a,n)] -> [(a,String)] -> Bool
validHuffman weights codes =
  map fst (sortOn fst weights) == map fst (sortOn fst codes)
    && all (all (`elem` "01")) bitStrings
    && and [not (a `isPrefixOf` b || b `isPrefixOf` a) | a:bs <- tails bitStrings, b <- bs]
    && sum (zipWith (\(_,w) (_,bits) -> w * fromIntegral (length bits))
      (sortOn fst weights) (sortOn fst codes)) == 224
  where
    bitStrings = map snd codes

binaryTrees :: [Exercise]
binaryTrees =
-- @requires Tree
  [ exercise "55 cbalTree" E.cbalTree $ \f ->
      [ equal "zero nodes" [Empty] (f 0)
      , equal "all four layouts" (sort balancedFour) (sort (f 4))
      ]
-- @end
-- @requires Tree
  , exercise "56 symmetric" E.symmetric $ \f ->
      [equal "compare shapes, regardless of labels" [True,False,True]
        (map f [Empty, Branch 'x' (leaf 'y') Empty, Branch 'x' (leaf 'y') (leaf 'z')])]
-- @end
-- @requires Tree
  , exercise "57 construct" E.construct $ \f ->
      [equal "binary search insertion order" (Branch 3 (Branch 2 (leaf 1) Empty) (Branch 5 Empty (leaf 7)))
        (f [3,2,5,7,1])]
-- @end
-- @requires Tree
  , exercise "58 symCbalTrees" E.symCbalTrees $ \f ->
      [equal "the two symmetric five-node trees and no two-node tree" (sort symmetricFive, [])
        (sort (f 5), f 2)]
-- @end
-- @requires Tree
  , exercise "59 hbalTree" E.hbalTree $ \f ->
      [equal "all height-three shapes" (sort heightThree) (sort (f 'x' 3))]
-- @end
  , exercise "60 minNodes" E.minNodes $ \f ->
      [equal "minimum nodes for heights zero through six" [0,1,2,4,7,12,20] (map f [0..6])]
  , exercise "60 maxHeight" E.maxHeight $ \f ->
      [equal "heights at both sides of node-count boundaries" [0,1,2,2,3,3,4,5]
        (map f [0,1,2,3,4,6,7,12])]
-- @requires Tree
  , exercise "60 hbalTreeNodes" E.hbalTreeNodes $ \f ->
      [ equal "the complete sets for up to three nodes"
          (map sort [[Empty],[leaf 'x'],[Branch 'x' Empty (leaf 'x'),Branch 'x' (leaf 'x') Empty],
            [Branch 'x' (leaf 'x') (leaf 'x')]])
          (map (sort . f 'x') [0..3])
      , equal "1,553 distinct balanced trees of exactly 15 nodes" True
          (let result = f 'x' 15 in length result == 1553 && length (group (sort result)) == 1553
            && all (\tree -> size tree == 15 && balancedHeight tree /= Nothing
                 && all ((== 'x') . fst) (nodesWithDepth 1 tree)) result)
      ]
-- @end
-- @requires Tree
  , exercise "61 countLeaves" E.countLeaves $ \f ->
      [equal "asymmetric tree and empty tree" [2,0] (map f [tree4, Empty])]
-- @end
-- @requires Tree
  , exercise "61A leaves" E.leaves $ \f ->
      [equal "left-to-right order" [[4,2],[]] (map f [tree4, Empty])]
-- @end
-- @requires Tree
  , exercise "62 internals" E.internals $ \f ->
      [equal "internal nodes in preorder" [[1,2],[]] (map f [tree4, leaf 2])]
-- @end
-- @requires Tree
  , exercise "62B atLevel" E.atLevel $ \f ->
      [equal "root first, and missing level" [[1],[2,2],[4],[]] (map (f tree4) [1..4])]
-- @end
-- @requires Tree
  , exercise "63 completeBinaryTree" E.completeBinaryTree $ \f ->
      [equal "four nodes filled from the left" [Empty,Branch 'x' (Branch 'x' (leaf 'x') Empty) (leaf 'x')]
        (map f [0,4])]
-- @end
-- @requires Tree
  , exercise "63 isCompleteBinaryTree" E.isCompleteBinaryTree $ \f ->
      [equal "complete and gapped trees" [True,True,False,False]
        (map f [Empty, Branch 'x' (leaf 'x') Empty, Branch 'x' Empty (leaf 'x'),
          Branch 'x' (Branch 'x' (leaf 'x') Empty) Empty])]
-- @end
-- @requires Tree
  , exercise "64 layout" E.layout $ \f ->
      [equal "inorder column positions on the wiki tree" True
        (validLayout tree64 (f tree64) && map (fst . snd) (inorder (f tree64)) == [1..size tree64])]
-- @end
-- @requires Tree
  , exercise "65 layout65" E.layout65 $ \f ->
      [equal "wiki coordinates, depth, and spacing by level" True
        (let result = f tree65 in validLayout tree65 result
          && take 3 (preorder result) == [('n',(15,1)),('k',(7,2)),('c',(3,3))]
          && powerSpacing 8 result)]
-- @end
-- @requires Tree
  , exercise "66 layout66" E.layout66 $ \f ->
      [ equal "wiki compact layout" True
          (let result = f tree65 in validLayout tree65 result
            && take 3 (preorder result) == [('n',(5,1)),('k',(3,2)),('c',(2,3))])
      , equal "compact layout of a three-node tree"
          (Branch ('b',(2,1)) (leaf ('a',(1,2))) (leaf ('c',(3,2))))
          (f (Branch 'b' (leaf 'a') (leaf 'c')))
      ]
-- @end
-- @requires Tree
  , exercise "67A treeToString" E.treeToString $ \f ->
      [equal "parenthesized form and empty tree" ["x(y,a(,b))",""] (map f [treeStringExample, Empty])]
-- @end
-- @requires Tree
  , exercise "67A stringToTree" E.stringToTree $ \f ->
      [equal "parse parenthesized form or reject malformed input" [Just treeStringExample,Nothing]
        (map f ["x(y,a(,b))","x("])]
-- @end
-- @requires Tree
  , exercise "68 treeToPreorder" E.treeToPreorder $ \f ->
      [equal "root before children" ["abdecfg",""] (map f [tree67, Empty])]
-- @end
-- @requires Tree
  , exercise "68 treeToInorder" E.treeToInorder $ \f ->
      [equal "root between children" ["dbeacgf",""] (map f [tree67, Empty])]
-- @end
-- @requires Tree
  , exercise "68 preInTree" E.preInTree $ \f ->
      [equal "reconstruct by traversals" (Just tree67) (f "abdecfg" "dbeacgf")]
-- @end
-- @requires Tree
  , exercise "69 ds2tree" E.ds2tree $ \f ->
      [equal "parse one tree and retain trailing text" (tree67,"tail") (f "abd..e..c.fg...tail")]
-- @end
-- @requires Tree
  , exercise "69 tree2ds" E.tree2ds $ \f ->
      [equal "encode leaves and empty branches" "xy..z0..." (f (Branch 'x' (leaf 'y') (Branch 'z' (leaf '0') Empty)))]
-- @end
  ]
-- @requires Tree
  where
    x = leaf 'x'
    asymmetric = [Branch 'x' Empty x, Branch 'x' x Empty]
    balancedFour = [Branch 'x' x t | t <- asymmetric] ++ [Branch 'x' t x | t <- asymmetric]
    symmetricFive = [Branch 'x' a b | (a,b) <- zip asymmetric (reverse asymmetric)]
    heightTwo = asymmetric ++ [Branch 'x' x x]
    heightThree = [Branch 'x' a b | a <- x : heightTwo, b <- x : heightTwo, (a,b) /= (x,x)]

leaf :: a -> Tree a
leaf x = Branch x Empty Empty

tree4 :: Num a => Tree a
tree4 = Branch 1 (Branch 2 Empty (leaf 4)) (leaf 2)

tree64, tree65, tree67, treeStringExample :: Tree Char
tree64 = Branch 'n'
  (Branch 'k' (Branch 'c' (leaf 'a') (Branch 'h' (Branch 'g' (leaf 'e') Empty) Empty)) (leaf 'm'))
  (Branch 'u' (Branch 'p' Empty (Branch 's' (leaf 'q') Empty)) Empty)
tree65 = Branch 'n'
  (Branch 'k' (Branch 'c' (leaf 'a') (Branch 'e' (leaf 'd') (leaf 'g'))) (leaf 'm'))
  (Branch 'u' (Branch 'p' Empty (leaf 'q')) Empty)
tree67 = Branch 'a' (Branch 'b' (leaf 'd') (leaf 'e')) (Branch 'c' Empty (Branch 'f' (leaf 'g') Empty))
treeStringExample = Branch 'x' (leaf 'y') (Branch 'a' Empty (leaf 'b'))

size :: Tree a -> Int
size Empty = 0
size (Branch _ left right) = 1 + size left + size right

balancedHeight :: Tree a -> Maybe Int
balancedHeight Empty = Just 0
balancedHeight (Branch _ left right) = do
  l <- balancedHeight left
  r <- balancedHeight right
  if abs (l - r) <= 1 then Just (1 + max l r) else Nothing

preorder, inorder :: Tree a -> [a]
preorder Empty = []
preorder (Branch x left right) = x : preorder left ++ preorder right
inorder Empty = []
inorder (Branch x left right) = inorder left ++ [x] ++ inorder right

nodesWithDepth :: Num d => d -> Tree a -> [(a, d)]
nodesWithDepth _ Empty = []
nodesWithDepth depth (Branch x left right) =
  (x, depth) : nodesWithDepth (depth + 1) left ++ nodesWithDepth (depth + 1) right

validLayout :: (Eq a, Ord x, Num x, Ord y, Num y) => Tree a -> Tree (a,(x,y)) -> Bool
validLayout original result =
  withoutPositions result == original
    && map (snd . snd) positioned == map snd (nodesWithDepth 1 original)
    && length (nub coordinates) == size original
    && minimum (map fst coordinates) == 1
    && correctSides result
  where
    positioned = preorder result
    coordinates = map snd positioned
    withoutPositions Empty = Empty
    withoutPositions (Branch (value,_) left right) =
      Branch value (withoutPositions left) (withoutPositions right)
    correctSides Empty = True
    correctSides (Branch (_, (x,_)) left right) =
      rootOnSide (< x) left && rootOnSide (> x) right && correctSides left && correctSides right
    rootOnSide _ Empty = True
    rootOnSide predicate (Branch (_, (x,_)) _ _) = predicate x

powerSpacing :: Integral n => n -> Tree (a,(n,y)) -> Bool
powerSpacing _ Empty = True
powerSpacing gap (Branch (_, (x,_)) left right) =
  rootAt (x-gap) left && rootAt (x+gap) right
    && powerSpacing (gap `div` 2) left && powerSpacing (gap `div` 2) right
  where
    rootAt _ Empty = True
    rootAt expected (Branch (_, (actual,_)) _ _) = actual == expected

-- @end
multiwayTrees :: [Exercise]
multiwayTrees =
-- @requires MultiwayTree
  [ exercise "70C nnodes" E.nnodes $ \f ->
      [equal "single node and nested tree" [1,7] (map f [Node 'a' [], multiwayExample])]
-- @end
-- @requires MultiwayTree
  , exercise "70 stringToMultiwayTree" E.stringToMultiwayTree $ \f ->
      [equal "caret notation and single node" [multiwayExample,Node 'a' []] (map f [multiwayText,"a^"])]
-- @end
-- @requires MultiwayTree
  , exercise "70 multiwayTreeToString" E.multiwayTreeToString $ \f ->
      [equal "caret notation and single node" [multiwayText,"a^"] (map f [multiwayExample,Node 'a' []])]
-- @end
-- @requires MultiwayTree
  , exercise "71 ipl" E.ipl $ \f ->
      [equal "sum of nonzero depths" [9,0] (map f [multiwayExample,Node 'a' []])]
-- @end
-- @requires MultiwayTree
  , exercise "72 bottom_up" E.bottom_up $ \f ->
      [equal "children before their parents" "gfcdeba" (f multiwayExample)]
-- @end
-- @requires MultiwayTree Lisp
  , exercise "73 lisp" E.lisp $ \f ->
      [equal "atoms and nested lists" (SList [Atom 'a',SList [Atom 'f',Atom 'g'],Atom 'c',SList [Atom 'b',Atom 'd',Atom 'e']])
        (f multiwayExample)]
-- @end
-- @requires MultiwayTree Lisp
  , exercise "73 display" E.display $ \f ->
      [equal "render atoms and nested lists" ["a","(a (b c))"]
        [f (const (Atom 'a')) multiwayExample,
         f (const (SList [Atom 'a',SList [Atom 'b',Atom 'c']])) multiwayExample]]
-- @end
  ]

-- @requires MultiwayTree
multiwayExample :: MultiwayTree Char
multiwayExample =
  Node 'a' [Node 'f' [Node 'g' []],Node 'c' [],Node 'b' [Node 'd' [],Node 'e' []]]

-- @end
-- @requires MultiwayTree
multiwayText :: String
multiwayText = "afg^^c^bd^e^^^"

-- @end
graphs :: [Exercise]
graphs =
-- @requires Graph Adjacency
  [ exercise "80 graphToAdj" E.graphToAdj $ \f ->
      [equal "undirected neighbors including isolates" (adjKey graphAdj) (adjKey (f graphExample))]
-- @end
-- @requires Graph Adjacency
  , exercise "80 adjToGraph" E.adjToGraph $ \f ->
      [equal "one edge per neighbor pair" (graphKey graphExample) (graphKey (f graphAdj))]
-- @end
-- @requires Graph Friendly
  , exercise "80 graphToFri" E.graphToFri $ \f ->
      [equal "edges and isolated vertices" (friendlyKey graphFriendly) (friendlyKey (f graphExample))]
-- @end
-- @requires Graph Friendly
  , exercise "80 friToGraph" E.friToGraph $ \f ->
      [equal "deduplicate reversed edges" (graphKey graphExample) (graphKey (f friendlyWithDuplicate))]
-- @end
-- @requires Adjacency Friendly
  , exercise "80 adjToFri" E.adjToFri $ \f ->
      [equal "neighbors to edges and isolated vertices" (friendlyKey graphFriendly) (friendlyKey (f graphAdj))]
-- @end
-- @requires Adjacency Friendly
  , exercise "80 friToAdj" E.friToAdj $ \f ->
      [equal "friendly notation to unique neighbors" (adjKey graphAdj) (adjKey (f friendlyWithDuplicate))]
-- @end
  , exercise "81 paths" E.paths $ \f ->
      [equal "two paths and an unreachable node" ([[1,2,3,4],[1,3,4]],[])
        (sort (f 1 4 directedEdges), f 2 6 directedEdges)]
  , exercise "82 cycle" E.cycle $ \f ->
      [equal "directed cycle and no cycle from node 1" ([[2,3,4,2]],[])
        (f 2 directedEdges, f 1 directedEdges)]
-- @requires Graph
  , exercise "83 spanningTree" E.spanningTree $ \f ->
      [equal "all 16 spanning trees of K4" True
        (let keys = map graphKey (f k4)
         in length keys == 16 && length (nub keys) == 16
           && all (\(nodes, edges) -> nodes == "abcd" && length edges == 3
              && all (`elem` k4Edges) edges && sort (reachable edges 'a') == nodes) keys)]
-- @end
-- @requires Graph
  , exercise "83 isTree" E.isTree $ \f ->
      [equal "tree, cycle and disconnected graph" [True,False,False]
        (map f [Graph "abc" [('a','b'),('b','c')], k4, Graph "abc" [('a','b')]])]
-- @end
-- @requires Graph
  , exercise "83 isConnected" E.isConnected $ \f ->
      [equal "connected cycle, disconnection, and singleton" [True,False,True]
        (map f [k4, Graph "abc" [('a','b')], Graph "a" []])]
-- @end
  , exercise "84 prim" E.prim $ \f ->
      [equal "minimum-weight edges" [(1,2,12),(1,3,34),(2,4,55),(2,5,32)]
        (sort [(min a b,max a b,w) | (a,b,w) <- f [1..5]
          [(1,2,12),(1,3,34),(1,5,78),(2,4,55),(2,5,32),(3,4,61),(3,5,44),(4,5,93)]])]
-- @requires Graph
  , exercise "85 iso" E.iso $ \f ->
      [ equal "relabeling preserves structure" True
          (f (Graph "abcd" [('a','b'),('b','c'),('c','d')]) (Graph "pqrs" [('r','p'),('p','s'),('s','q')]))
      , equal "equal vertex and edge counts do not imply isomorphism" False
          (f (Graph "abcd" [('a','b'),('b','c'),('c','d')]) (Graph "pqrs" [('p','q'),('p','r'),('p','s')]))
      ]
-- @end
-- @requires Graph
  , exercise "86 degree" E.degree $ \f ->
      [equal "count edges incident on either side" [2,0,3]
        (map (f graphExample) "bdf")]
-- @end
-- @requires Graph
  , exercise "86 sortByDegree" E.sortByDegree $ \f ->
      [equal "descending degrees, with arbitrary ties" True
        (orderedPermutation (negate . degreeIn edges) nodes (f graphExample))]
-- @end
  , exercise "86 kColor" E.kColor $ \f ->
      [equal "triangle gets three colors, attached leaf respects its neighbor" True
        (let coloring = f "abcd" [('a','b'),('b','c'),('c','a'),('c','d')] :: [(Char,Int)]
         in sort (map fst coloring) == "abcd" && length (nub (map snd coloring)) == 3
           && all (\(a,b) -> lookup a coloring /= lookup b coloring)
                  [('a','b'),('b','c'),('c','a'),('c','d')])]
  , exercise "87 depthFirst" E.depthFirst $ \f ->
      [equal "visit the first neighbor's descendants before the next neighbor" ("abdc","ef")
        (f traversalGraph 'a', f traversalGraph 'e')]
  , exercise "88 connectedComponents" E.connectedComponents $ \f ->
      [equal "two components plus an isolated vertex" ["abcd","ef","g"]
        (sort (map sort (f traversalGraph)))]
  , exercise "89 bipartite" E.bipartite $ \f ->
      [equal "even and odd cycles, including a disconnected graph" (True,False)
        (f ("abcdefg",[('a','b'),('b','c'),('c','d'),('d','a'),('e','f')]),
         f ("abcdefg",[('a','b'),('e','f'),('f','g'),('g','e')]))]
  ]
  where
-- @requires Friendly
    friendlyWithDuplicate = graphFriendly ++ [Edge 'f' 'c']
-- @end
    directedEdges = [(1,2),(2,3),(1,3),(3,4),(4,2),(5,6)]
-- @requires Graph
    Graph nodes edges = graphExample
-- @end
    traversalGraph = ("abcdefg",[('a','b'),('a','c'),('b','d'),('e','f')])

-- @requires Graph
graphExample :: Graph Char
graphExample = Graph "bcdfghk" [('b','c'),('b','f'),('c','f'),('f','k'),('g','h')]

-- @end
-- @requires Adjacency
graphAdj :: Adjacency Char
graphAdj = Adj [('b',"cf"),('c',"bf"),('d',""),('f',"bck"),('g',"h"),('h',"g"),('k',"f")]

-- @end
-- @requires Friendly
graphFriendly :: [Friendly Char]
graphFriendly = [Edge 'b' 'c',Edge 'b' 'f',Edge 'c' 'f',Edge 'f' 'k',Edge 'g' 'h',Isolated 'd']

-- @end
undirected :: Ord a => (a,a) -> (a,a)
undirected (a,b) = (min a b,max a b)

-- @requires Graph
graphKey :: Ord a => Graph a -> ([a],[(a,a)])
graphKey (Graph nodes edges) = (sort nodes,sort (map undirected edges))

-- @end
-- @requires Adjacency
adjKey :: Ord a => Adjacency a -> [(a,[a])]
adjKey (Adj entries) = sort [(node,sort neighbors) | (node,neighbors) <- entries]

-- @end
-- @requires Friendly
friendlyKey :: Ord a => [Friendly a] -> [Friendly a]
friendlyKey = sort . map normalize
  where
    normalize (Edge a b) = Edge (min a b) (max a b)
    normalize (Isolated a) = Isolated a

-- @end
-- @requires Graph
k4 :: Graph Char
k4 = Graph "abcd" k4Edges

k4Edges :: [(Char,Char)]
k4Edges = [('a','b'),('a','c'),('a','d'),('b','c'),('b','d'),('c','d')]

-- @end
degreeIn :: Eq a => [(a,a)] -> a -> Int
degreeIn edges vertex = length [(a,b) | (a,b) <- edges, vertex == a || vertex == b]

reachable :: Eq a => [(a,a)] -> a -> [a]
reachable edges start = visit [] [start]
  where
    visit seen [] = seen
    visit seen (node:remaining)
      | node `elem` seen = visit seen remaining
      | otherwise = visit (node:seen)
          ([b | (a,b) <- edges, a == node] ++ [a | (a,b) <- edges, b == node] ++ remaining)

puzzles :: [Exercise]
puzzles =
  [ exercise "90 queens" E.queens $ \f ->
      [ equal "both four-queen boards" [[2,4,1,3],[3,1,4,2]] (sort (f 4))
      , equal "92 distinct legal eight-queen boards" True (validQueens 8 92 (f 8))
      ]
  , exercise "91 jump" E.jump $ \f ->
      [equal "legal move, wrong shape, and off the board" [True,False,False]
        [f 8 (1,1) (2,3), f 8 (1,1) (2,2), f 8 (1,1) (0,3)]]
  , exercise "91 knightsTo" E.knightsTo $ \f ->
      [equal "a full legal 5x5 tour ending at the center" True
        (case f 5 (3,3) of
          first:_ -> validTour 5 first && last first == (3,3)
          [] -> False)]
  , exercise "91 closedKnights" E.closedKnights $ \f ->
      [equal "first 8x8 tour is full and closes" True
        (case f 8 of
          first@(start:_):_ -> validTour 8 first && knightMove start (last first)
          _ -> False)]
  , exercise "92 vonKoch" E.vonKoch $ \f ->
      [equal "a graceful labeling of a branching tree" True
        (let edges = [(1,2),(1,3),(1,4),(2,5)]
         in case f edges of
              labels:_ -> graceful edges labels
              [] -> False)]
  , exercise "93 puzzle" E.puzzle $ \f ->
      [ equal "simple equation and impossible input" (True, [])
          (case f [1,2,3] of
             [equation] -> validEquation [1,2,3] equation
             _ -> False,
           f [2,3])
      , equal "wiki example has at least ten distinct valid equations" True
          (let equations = f [2,3,5,7,11]
           in length (nub (map (filter (not . isSpace)) equations)) >= 10
             && all (validEquation [2,3,5,7,11]) equations)
      ]
-- @requires Graph
  , exercise "94 regular" E.regular $ \f ->
      [equal "two distinct simple cubic graphs on six vertices" True
        (case f 6 3 :: [Graph Int] of
          [g1,g2] -> all (validRegular 6 3) [g1,g2] && not (sameGraph g1 g2)
          _ -> False)]
-- @end
  , exercise "95 fullWords" E.fullWords $ \f ->
      [equal "digits, zero, and embedded zeros" ["one-seven-five","zero","one-zero-one"]
        (map f [175,0,101])]
  , exercise "96 identifier" E.identifier $ \f ->
      [equal "valid identifiers and malformed forms" [True,True,False,False,False,False]
        (map f ["this-is-a-long-identifier","a9","this-ends-in-","two--hyphens","9a",""])]
  , exercise "97 sudoku" E.sudoku $ \f ->
      [equal "wiki Sudoku and a nearly full board" (sudokuSolution,sudokuSolution)
        (f sudokuProblem, f (case sudokuSolution of
          (_:row):rows -> (0:row):rows
          rows -> rows))]
  , exercise "98 nonogram" E.nonogram $ \f ->
      [equal "wiki nonogram grid and labels" (map words (lines nonogramSolution))
        (map words (lines (f nonogramRows nonogramCols)))]
-- @requires Crossword Site
  , exercise "99 readCrossword" E.readCrossword $ \f ->
      [ equal "words, intersecting sites and coordinates" (crosswordKey crossword) (crosswordKey (f crosswordInput))
      , equal "pre-filled character is also part of a site"
          (crosswordKey (Crossword ["AT"] [Site [(1,1),(1,2)] 2] [((1,1),'A')]))
          (crosswordKey (f "AT\n\nA.\n"))
      ]
-- @end
-- @requires Crossword Site
  , exercise "99 solve" E.solve $ \f ->
      [ equal "consistent crossword solution" [sort (nub crosswordSolution)]
          (sort (map (sort . nub) (f crossword)))
      , equal "reject a word that conflicts with a pre-filled character" []
          (f (Crossword ["AT"] [Site [(1,1),(1,2)] 2] [((1,1),'B')]))
      ]
-- @end
  ]

validQueens :: (Enum a, Integral a) => a -> Int -> [[a]] -> Bool
validQueens n count boards =
  length boards == count && length (nub boards) == count && all valid boards
  where
    valid rows = sort rows == [1..n] && all distinct [zipWith (+) [1..] rows, zipWith (-) [1..] rows]
    distinct values = length (nub values) == fromIntegral n

knightMove :: (Ord a, Num a) => (a,a) -> (a,a) -> Bool
knightMove (a,b) (c,d) = sort [abs (a-c),abs (b-d)] == [1,2]

validTour :: Integral a => a -> [(a,a)] -> Bool
validTour n squares =
  sort squares == [(x,y) | x <- [1..n], y <- [1..n]]
    && and (zipWith knightMove squares (drop 1 squares))

validEquation :: [Integer] -> String -> Bool
validEquation input equation =
  or [numbersLeft ++ numbersRight == input && left == right
     | (((numbersLeft,left),(numbersRight,right)), "") <- readP_to_S parseEquation equation]
  where
    parseEquation = do
      left <- arithmeticExpression
      skipSpaces >> char '=' >> skipSpaces
      right <- arithmeticExpression
      skipSpaces >> eof
      pure (left,right)

arithmeticExpression :: ReadP ([Integer], Rational)
arithmeticExpression = do
  (numbers, value) <- expression
  case value of
    Just result -> pure (numbers, result)
    Nothing -> fail "division by zero"
  where
    expression = chainl1 term (binary "+" (\a b -> Just (a+b)) +++ binary "-" (\a b -> Just (a-b)))
    term = chainl1 factor (binary "*" (\a b -> Just (a*b)) +++ binary "/" divide)
    factor = skipSpaces >> (between (char '(') (skipSpaces >> char ')') expression +++ literal)
    literal = do
      n <- read <$> munch1 isDigit
      pure ([n], Just (fromInteger n))
    binary symbol op = do
      _ <- skipSpaces >> string symbol
      pure (combine op)
    combine op (ns,x) (ms,y) = (ns ++ ms, value)
      where
        value = do
          a <- x
          b <- y
          op a b
    divide _ 0 = Nothing
    divide a b = Just (a/b)

graceful :: (Integral a, Num b, Ord b, Enum b) => [(a,a)] -> [b] -> Bool
graceful edges labels =
  sort labels == [1..fromIntegral (length edges + 1)]
    && sort [abs (label a - label b) | (a,b) <- edges] == [1..fromIntegral (length edges)]
  where
    label vertex = labels !! (fromIntegral vertex - 1)

-- @requires Graph
validRegular :: Ord a => Int -> Int -> Graph a -> Bool
validRegular n k (Graph nodes edges) =
  length nodes == n && length (nub nodes) == n
    && length (nub (map undirected edges)) == length edges
    && all (\(a,b) -> a /= b && a `elem` nodes && b `elem` nodes) edges
    && all ((== k) . degreeIn edges) nodes

sameGraph :: Ord a => Graph a -> Graph a -> Bool
sameGraph (Graph nodes edges) (Graph otherNodes otherEdges) =
  any matches (permutations otherNodes)
  where
    expected = sort (map undirected otherEdges)
    matches order =
      sort [undirected (lookup a mapping,lookup b mapping) | (a,b) <- edges]
        == [(Just a,Just b) | (a,b) <- expected]
      where mapping = zip nodes order

-- @end
-- @requires Crossword Site
crosswordKey :: Crossword -> ([String], [([(Int,Int)], Int)], [((Int,Int),Char)])
crosswordKey (Crossword wordsToPlace sites fixed) =
  (sort wordsToPlace, sort [(siteCoords site, siteLen site) | site <- sites], sort fixed)

crossword :: Crossword
crossword = Crossword ["ALPHA","ARES","POPPY"]
  [ Site [(3,c) | c <- [1..5]] 5
  , Site [(r,3) | r <- [1..5]] 5
  , Site [(r,5) | r <- [3..6]] 4
  ]
  []

crosswordSolution :: [((Int,Int),Char)]
crosswordSolution = concat
  [ zip [(3,c) | c <- [1..5]] "ALPHA"
  , zip [(r,3) | r <- [1..5]] "POPPY"
  , zip [(r,5) | r <- [3..6]] "ARES"
  ]
-- @end
sudokuProblem :: Num a => [[a]]
sudokuProblem =
  [ [0,0,4,8,0,0,0,1,7]
  , [6,7,0,9,0,0,0,0,0]
  , [5,0,8,0,3,0,0,0,4]
  , [3,0,0,7,4,0,1,0,0]
  , [0,6,9,0,0,0,7,8,0]
  , [0,0,1,0,6,9,0,0,5]
  , [1,0,0,0,8,0,3,0,6]
  , [0,0,0,0,0,6,0,9,1]
  , [2,4,0,0,0,1,5,0,0]
  ]

sudokuSolution :: Num a => [[a]]
sudokuSolution =
  [ [9,3,4,8,2,5,6,1,7]
  , [6,7,2,9,1,4,8,5,3]
  , [5,1,8,6,3,7,9,2,4]
  , [3,2,5,7,4,8,1,6,9]
  , [4,6,9,1,5,3,7,8,2]
  , [7,8,1,2,6,9,4,3,5]
  , [1,9,7,5,8,2,3,4,6]
  , [8,5,3,4,7,6,2,9,1]
  , [2,4,6,3,9,1,5,7,8]
  ]

nonogramRows :: Num a => [[a]]
nonogramRows = [[3],[2,1],[3,2],[2,2],[6],[1,5],[6],[1],[2]]

nonogramCols :: Num a => [[a]]
nonogramCols = [[1,2],[3,1],[1,5],[7,1],[5],[3],[4],[3]]

nonogramSolution :: String
nonogramSolution = unlines
  [ "|_|X|X|X|_|_|_|_| 3"
  , "|X|X|_|X|_|_|_|_| 2 1"
  , "|_|X|X|X|_|_|X|X| 3 2"
  , "|_|_|X|X|_|_|X|X| 2 2"
  , "|_|_|X|X|X|X|X|X| 6"
  , "|X|_|X|X|X|X|X|_| 1 5"
  , "|X|X|X|X|X|X|_|_| 6"
  , "|_|_|_|_|X|_|_|_| 1"
  , "|_|_|_|X|X|_|_|_| 2"
  , " 1 3 1 7 5 3 4 3"
  , " 2 1 5 1"
  ]

-- @requires Crossword Site
crosswordInput :: String
crosswordInput = "ALPHA\nARES\nPOPPY\n\n  .  \n  .  \n.....\n  . .\n  . .\n    .\n"
-- @end
